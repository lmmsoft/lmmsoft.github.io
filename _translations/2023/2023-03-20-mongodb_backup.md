---
title: "Automating MongoDB Backups and Restores"
date: 2023-03-20T00:00:00+08:00
author: lmm333
comments: true
published: false
categories:
- 挨踢生涯
tags:
- mongodb
- 备份
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-03-20-mongodb_backup.md'
---
Over the past couple of days I’ve been learning how to back up and restore MongoDB data using mongoexport, mongoimport, mongodump, and mongorestore in a container. I’ve also set up a scheduled GitHub Actions workflow to commit the backup to a private repository every day. Here are my notes.

<!--more-->

## Backup Commands
```shell
# mongoexport and mongoimport export and import individual collections as JSON or CSV
mongoexport  --host HOST:PORT --authenticationDatabase admin -u USERNAME -p PASSWORD --db db_name --collection collection_name --out edx.json
mongoimport  --host HOST:PORT --authenticationDatabase admin -u USERNAME -p PASSWORD --db db_name --collection collection_name --file edx.json

# mongodump and mongorestore can handle a whole database or individual collections
mongodump    --host HOST:PORT --authenticationDatabase admin -u USERNAME -p PASSWORD --db db_name --collection collection_name --out edx-dump
mongorestore --host HOST:PORT --authenticationDatabase admin -u USERNAME -p PASSWORD --db db_name --collection collection_name --writeConcern="{w:0}" -edx-dump/edx/collection_name.bson

# Omit --db db_name --collection collection_name to export all collections in all databases
mongodump    --host HOST:PORT --authenticationDatabase admin -u USERNAME -p PASSWORD --out .
# When restoring, specify at least -db db_name or you’ll get an error
mongorestore --host HOST:PORT --authenticationDatabase admin -u USERNAME -p PASSWORD --db db_name .

```
## Backing Up Inside a Container
```shell
# Pull the container image
docker pull mongo:4.4

# Start the container in the background with a local directory mounted. Otherwise the files stay inside the container. You can restore them, but committing them to Git is awkward.
docker run --name mongo4 -d -v `pwd`:/backup mongo:4.4

# Back up every collection in the container’s database to the current directory
docer exec -w /backup mongo4 mongodump  -u USERNAME -p PASSWORD --port 27017 --authenticationDatabase admin --out .
# Back up every collection in a remote database to the current directory
docer exec -w /backup mongo4 mongodump  --uri "mongodb://USERNAME:PASSWORD@domain.com:27017" --authenticationDatabase admin --out .

# Remove the container
docker rm -rf mongo4
```

- I tried MongoDB in GitHub Actions, but it didn’t seem to include mongodump.
  - https://github.com/marketplace/actions/mongodb-in-github-actions
- So I switched to Docker. See here for how to run Docker in GitHub Actions.
  - https://github.com/marketplace/actions/docker-run-action

## Problems I Ran Into
I’m using Azure Cosmos DB for MongoDB. Underneath it’s Azure Cosmos DB, with a MongoDB API on top, so you can use MongoDB commands. There are limitations, though, including no support for retryWrites. Here’s what tripped me up.

1. Restoring local data to Azure Cosmos DB for MongoDB gave me this error: ```MongoError: Retryable writes are not supported. Please disable retryable writes by specifying "retrywrites=false" in the connection string or an equivalent driver specific config. ``` Azure Cosmos doesn’t support retryable writes. [The solution I found online](https://stackoverflow.com/questions/68201298/cosmos-db-retryable-writes-are-not-supported-please-disable-retryable-writes-b) was to add ```retryWrites=false``` to the connection string. That didn’t help because Azure’s default connection string already included ```retryWrites=false```. After some experimenting I got it working by downgrading my local MongoDB container from 5.x to 4.x. Here’s the command I used: ```docker run --name mongo4 -d mongo:4.4```.
2. Restoring local data to Azure Cosmos DB for MongoDB also gave me a ```limit-total-account-throughput``` error. The free tier has a [limit of 1,000 RU/s](https://learn.microsoft.com/zh-cn/azure/cosmos-db/limit-total-account-throughput). I tried adding ```--maintainInsertionOrder --numParallelCollections=1 --numInsertionWorkersPerCollection=1``` to ```mongorestore``` to limit concurrency. That still wasn’t enough, so I raised the total throughput limit in the dashboard. Backups may incur a small charge now.

## References
- Azure’s MongoDB backup documentation https://learn.microsoft.com/zh-cn/azure/cosmos-db/mongodb/tutorial-mongotools-cosmos-db#choose-the-proper-mongodb-native-tool
