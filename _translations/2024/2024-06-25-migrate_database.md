---
title: "Moving My Databases When My Free Student Benefits Ran Out"
date: 2024-06-25T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- Azure
- MySQL
- PostgresSQL
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-06-25-migrate_database.md'
---

![img_ttrss.png](/images/2024/2024-06-25-migrate_database/img_ttrss.png)

Here's how I moved my self-hosted services, including one-api and Tiny Tiny RSS, and their databases over the past few days.

Thanks to the online master's program I'm enrolled in, I'd been using Microsoft Azure's student services for free. The virtual machines, databases and AI services were a joy to use. Who knew the free ride would end this year? Renewal kept failing and suddenly the bills were scary, several hundred yuan a month! The previously free 30 GB burstable MySQL and Postgres instances were the worst. Each cost $20 a month plus backup storage. Together they came to over 400 yuan. That bill hurt!
<!--more-->
I had to move to save money. After weighing a few options I settled on running the services in Docker on a virtual machine. It's a lot cheaper, but a big step down in backups, security and ease of use. After all, [I was hit by a ransom attack too](https://lmmsoft.github.io/hacked_for_ransom/), and that was MariaDB running in Docker. I've got to be especially careful about that.

## Moving the MySQL data

MySQL held the data for one-api and trojan-web. PostgreSQL held my Tiny Tiny RSS data.

trojan-web was straightforward. Just a few rows of unimportant data, so I followed the official guide to set up MariaDB first and reinstall the service.

one-api held all my LLM API keys, call history and so on. Valuable data that needed moving. And the service was live, so ideally I'd migrate it without downtime.
![img.png](/images/2024/2024-06-25-migrate_database/img_1panel.png)
First I used the 1Panel dashboard on the VM to set up a new MySQL service. (I avoided the default port to reduce exposure to automated scans and attacks on the public internet.) Then I backed up the relevant database on the old MySQL instance through the dashboard, generating an xxx.sql.gz file. I imported that into the new database, created a new one-api service on a different port and verified it worked.

For a zero-downtime migration the next step would be to shift calls to the new service before taking the old one offline. I picked a quiet time at night when no calls were coming in, stopped the old service, changed its database connection and started it again. Done. Essentially the new service just proved the approach worked. I switched the old one over with a brief outage.

With MySQL migrated I deleted the corresponding Azure instance and started saving money.

## Moving the PostgreSQL data

I planned to move the ttrss data in PostgreSQL the same way, but at 2 GB it was too big and I ran into trouble repeating those steps.

So I set up a new Postgres database and pgAdmin, a web client for managing Postgres much like phpMyAdmin for MySQL.

I learned to use pgAdmin on the fly from Bilibili and got it done with a few clicks.

![img.png](/images/2024/2024-06-25-migrate_database/img_pgadmin.png)

Here's how I moved ttrss and its database.
1. Right-click Servers and choose Register to add connections to both the old and new servers. Enter the domain or IP address, port, username, password and so on.
2. Backup. Click Backup on the old ttrss database to create a backup file. I named mine backup-ttrss-2024-06. The Processes panel shows the job status. How long it takes depends on data volume and connection speed. Mine took two minutes.
3. Restore. Create a ttrss database on the new server, click Restore on it and select the backup file you just made. Again you can watch the job under Processes. Mine finished in five minutes. It reported a failure, but the log showed it was the Azure admin user that failed to restore. My database doesn't have Azure's special users. No harm done. I compared row counts in the relevant tables and they all matched.
4. I configured docker-compose.yml on the new machine and created a new ttrss service. When it started, the database and the entire machine practically froze for about an hour. Monitoring showed I/O was maxed out. I suspect the sheer volume of data, index updates and the like. It cleared up on its own after a while.

Since the move ttrss starts and runs much faster. Maybe it's because ttrss and Postgres now share a machine. They used to be separate, Postgres on Azure in Japan and ttrss on my NAS at home. Network latency may have been what made the web pages unbearably slow to open.

## Looking back
There were a few bumps in the migration but I'm delighted to have it sorted! I hope my experience gives you a few ideas and helps you out.
