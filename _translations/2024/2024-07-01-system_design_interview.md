---
title: "Reading Notes on System Design Interview (Ongoing)"
date: 2024-07-01T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- 系统设计
- 面试
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-07-01-system_design_interview.md'
---

I've been reading Alex Xu's System Design Interview to study the kinds of questions that come up in these interviews systematically. I realized I should keep notes so I can “review what I've learned from time to time.” I'll keep updating them here~

I'm reading the English edition to prepare for interviews in English. A Chinese translation is out too, rated 8.3 on Douban, [Mastering System Design: Interviewing Your Way into Big Tech](https://book.douban.com/subject/36661336/). You might like to try it.
<!--more-->
## Chapter 5. Consistent hashing

## Chapter 6. Key-value (KV) storage
- A KV store is also called a KV database.
- Keys are unique and can be strings or hash values.
- Values are transparent objects.
- Design: no perfect solution. Trade-offs to consider include
  - Reads, writes and memory usage
  - Consistency and availability
- Features to consider
  - Size of key-value pairs
  - Ability to store large volumes of data
  - High availability
  - High scalability
  - Automatic scaling
  - Tunable consistency
  - Low latency

### Single-machine KV store
- A hash table will do. Keep all the data in memory.
- When space runs short
  - Compress data.
  - Keep only hot data in memory and store the rest on disk.
- Drawback
  - Even with optimization it's easy to hit one machine's storage limit. At scale you need big data techniques.

### Distributed KV store
- A distributed key-value store is also called a distributed hash table.
- CAP theorem
  - Consistency: all clients get the same data at the same time.
  - Availability: clients get data back whichever node they connect to.
  - Partition tolerance: the system keeps running through network partitions (communications failures caused by network outages).
- At most two of the three CAP properties can be guaranteed simultaneously. You have to give up at least one.
  - CA: network failures are unavoidable in the real world, so giving up P to choose CA isn't practical.
  - CP: choose consistency and sacrifice availability. Banks, for instance, need accurate balances. If something goes wrong they can return an error but mustn't return stale data.
  - AP: choose availability and sacrifice consistency. To stay highly available when network failures interrupt synchronization, the system may return stale data from an out-of-date node. It synchronizes once the network recovers.

### System components
- Data partitioning
  - Design goals
    - Distribute data across nodes.
    - Move as little data as possible when adding or removing nodes.
  - Consistent hashing from Chapter 5 solves this. Benefits
    - Automatic scaling
    - Even distribution (assign more virtual nodes to higher-capacity servers)
- Data replication
  - High availability requires copies on different nodes.
  - Typically use the next N nodes clockwise on the hash ring. With virtual nodes, skip some as needed to choose distinct physical nodes.
  - Machines in one data center can all suffer the same power failure, network outage or natural disaster. Ideally spread copies among data centers linked by high-speed networks.
- Consistency
  - Configuring consistency strength
    - N = total replicas
    - Q = minimum nodes required to acknowledge a write
    - R = minimum nodes required to acknowledge a read
    - W + R > N gives strong consistency. Typically N = 3, W = R = 2.
    - R = 1, W = N favors fast reads.
    - W = 1, R = N favors fast writes.
  - Consistency models
    - Strong consistency: reads and writes always use the latest data, no stale data (lower availability).
    - Weak consistency: no such guarantee.
    - Eventual consistency: given enough time to synchronize, all copies agree. Common in highly available services like Dynamo and Cassandra.
- Inconsistency resolution
- Handling failures
- System architecture diagram
- Write path
- Read path

### Vocabulary
- tradeoff — balancing competing goals
- opaque — impossible to see through
- sacrificing availability — giving up availability
- unavoidable — inevitable
- immutable — unable to change
- replica — a copy
- high

## ChangeLog
- 2024-07-01 Created these notes and published part of Chapter 6, KV storage.


## Appendix. Contents of the Chinese edition (from Douban)
```
1 Scaling from zero to a million users 1
1.1 Single-server setup 1
1.2 Databases 3
1.2.1 Choosing a database 4
1.3 Vertical vs. horizontal scaling 5
1.4 Load balancers 5
1.5 Database replication 7
1.6 Caching 10
1.6.1 Cache tier 10
1.6.2 Caching considerations 11
1.7 Content delivery networks 12
1.7.1 CDN considerations 14
1.8 Stateless web tier 15
1.8.1 Stateful architecture 15
1.8.2 Stateless architecture 16
1.9 Data centers 18
1.10 Message queues 20
1.11 Logging, metrics and automation 21
1.11.1 Adding message queues and tools 21
1.12 Scaling databases 23
1.12.1 Vertical scaling 23
1.12.2 Horizontal scaling 23
1.13 Reaching a million users and beyond 27
2 Back-of-the-envelope estimates 28
2.1 Powers of two 28
2.2 Operation latencies every programmer should know 29
2.3 Availability numbers 31
2.4 Example: estimating Twitter's QPS and storage needs 31
2.5 Tips 32
3 A framework for system design interviews 33
3.1 Four steps to an effective system design interview 34
3.1.1 Step 1. Understand the problem and define the scope 34
3.1.2 Step 2. Propose a high-level design and get agreement 36
3.1.3 Step 3. Explore the design in depth 38
3.1.4 Step 4. Wrap up 41
3.2 Allocating time to each interview step 43
4 Designing a rate limiter 44
4.1 Step 1. Understand the problem and define the scope 45
4.2 Step 2. Propose a high-level design and get agreement 46
4.2.1 Where to implement rate limiting 46
4.2.2 Rate limiting algorithms 48
4.2.3 High-level architecture 56
4.3 Step 3. Explore the design in depth 57
4.3.1 Rate limiting rules 57
4.3.2 Exceeding the rate limit 58
4.3.3 Detailed design 58
4.3.4 Rate limiting in distributed systems 59
4.3.5 Performance optimization 61
4.3.6 Monitoring 62
4.4 Step 4. Wrap up 63
5 Designing a consistent hashing system 64
5.1 Problems with rehashing 64
5.2 Consistent hashing 66
5.2.1 Hash space and hash ring 66
5.2.2 Hashing servers 67
5.2.3 Hashing keys 68
5.2.4 Looking up servers 68
5.2.5 Adding a server 69
5.2.6 Removing a server 70
5.2.7 Two problems 71
5.2.8 Virtual nodes 73
5.2.9 Identifying affected keys 74
5.3 Summary 76
6 Designing a key-value store 77
6.1 Understand the problem and define the scope 78
6.2 Single-server key-value store 78
6.3 Distributed key-value store 79
6.3.1 CAP theorem 79
6.3.2 System components 81
6.3.3 Data partitioning 82
6.3.4 Data replication 83
6.3.5 Consistency 84
6.3.6 Resolving inconsistency with versioning 86
6.3.7 Handling failures 89
6.3.8 System architecture diagram 94
6.3.9 Write path 96
6.3.10 Read path 97
6.4 Summary 98
7 Designing a unique ID generator for distributed systems 100
7.1 Step 1. Understand the problem and define the scope 101
7.2 Step 2. Propose a high-level design and get agreement 101
7.2.1 Multi-leader replication 102
7.2.2 UUID 102
7.2.3 Ticket servers 103
7.2.4 Twitter's Snowflake system 104
7.3 Step 3. Explore the design in depth 105
7.4 Step 4. Wrap up 106
8 Designing a URL shortener 108
8.1 Step 1. Understand the problem and define the scope 108
8.1.1 Back-of-the-envelope estimates 109
8.2 Step 2. Propose a high-level design and get agreement 109
8.2.1 API endpoints 109
8.2.2 URL redirection 110
8.2.3 Shortening URLs 112
8.3 Step 3. Explore the design in depth 112
8.3.1 Data model 112
8.3.2 Hash functions 113
8.3.3 The URL shortening process in depth 116
8.3.4 The URL redirection process in depth 117
8.4 Step 4. Wrap up 118
9 Designing a web crawler 119
9.1 Step 1. Understand the problem and define the scope 121
9.2 Step 2. Propose a high-level design and get agreement 122
9.3 Step 3. Explore the design in depth 127
9.3.1 DFS vs. BFS 128
9.3.2 URL frontier 129
9.3.3 HTML downloader 134
9.3.4 Robustness 135
9.3.5 Scalability 136
9.3.6 Detecting and avoiding problematic content 137
9.4 Step 4. Wrap up 137
10 Designing a notification system 139
10.1 Step 1. Understand the problem and define the scope 140
10.2 Step 2. Propose a high-level design and get agreement 140
10.2.1 Types of notifications 141
10.2.2 Collecting contact details 143
10.2.3 Sending and receiving notifications 144
10.3 Step 3. Explore the design in depth 148
10.3.1 Reliability 148
10.3.2 Other components and considerations 149
10.3.3 Updated design 151
10.4 Step 4. Wrap up 152
11 Designing a news feed system 153
11.1 Step 1. Understand the problem and define the scope 154
11.2 Step 2. Propose a high-level design and get agreement 154
11.2.1 news feed API 155
11.2.2 Publishing to the feed 155
11.2.3 Building the news feed 156
11.3 Step 3. Explore the design in depth 157
11.3.1 Feed publishing in depth 158
11.3.2 News feed retrieval in depth 161
11.3.3 Cache architecture 162
11.4 Step 4. Wrap up 163
12 Designing a chat system 165
12.1 Step 1. Understand the problem and define the scope 165
12.2 Step 2. Propose a high-level design and get agreement 167
12.2.1 Polling 168
12.2.2 Long polling 169
12.2.3 WebSocket 170
12.2.4 High-level design 171
12.2.5 Data model 175
12.3 Step 3. Explore the design in depth 177
12.3.1 Service discovery 177
12.3.2 Message flow 178
12.3.3 Displaying online status 182
12.4 Step 4. Wrap up 185
13 Designing search autocomplete 187
13.1 Step 1. Understand the problem and define the scope 188
13.1.1 Back-of-the-envelope estimates 189
13.2 Step 2. Propose a high-level design and get agreement 189
13.2.1 Data collection service 190
13.2.2 Query service 190
13.3 Step 3. Explore the design in depth 191
13.3.1 Trie data structure 192
13.3.2 Data collection service 197
13.3.3 Query service 200
13.3.4 Trie operations 202
13.3.5 Scaling storage 204
13.4 Step 4. Wrap up 205
14 Designing a video sharing system 207
14.1 Step 1. Understand the problem and define the scope 208
14.1.1 Back-of-the-envelope estimates 209
14.2 Step 2. Propose a high-level design and get agreement 210
14.2.1 Uploading video 211
14.2.2 Streaming video 216
14.3 Step 3. Explore the design in depth 217
14.3.1 Video transcoding 217
14.3.2 Directed acyclic graph model 217
14.3.3 Video transcoding architecture 219
14.3.4 System optimization 225
14.3.5 Error handling 230
14.4 Step 4. Wrap up 231
15 Designing a cloud drive 232
15.1 Step 1. Understand the problem and define the scope 233
15.1.1 Back-of-the-envelope estimates 235
15.2 Step 2. Propose a high-level design and get agreement 235
15.2.1 API 236
15.2.2 Moving beyond a single server 237
15.2.3 Sync conflicts 240
15.2.4 High-level design 241
15.3 Step 3. Explore the design in depth 243
15.3.1 Block servers 243
15.3.2 Strong consistency requirements 245
15.3.3 Metadata database 245
15.3.4 Uploads 246
15.3.5 Downloads 247
15.3.6 Notification service 249
15.3.7 Saving storage space 249
15.3.8 Failure handling 250
15.4 Step 4. Wrap up 251
16 Designing a payment system 253
16.1 Step 1. Understand the problem and define the scope 254
16.2 Step 2. Propose a high-level design and get agreement 256
16.2.1 Collecting payments 256
16.2.2 Double-entry bookkeeping system 258
16.2.3 Hosted payment page 259
16.2.4 Paying out funds 265
16.2.5 Real-time seller dashboard 265
16.3 Step 3. Explore the design in depth 266
16.3.1 Retries and idempotency 267
16.3.2 Synchronous vs. asynchronous payments 271
16.3.3 Consistency 276
16.3.4 Handling payment failures 282
16.3.5 Payment security 284
16.4 Step 4. Wrap up 285
17 Designing a metrics monitoring and alerting system 287
17.1 Step 1. Understand the problem and define the scope 287
17.1.1 High-level requirements 288
17.2 Step 2. Propose a high-level design and get agreement 289
17.2.1 Basic principles 290
17.2.2 Data model 290
17.2.3 High-level design 293
17.3 Step 3. Explore the design in depth 294
17.3.1 Collecting metrics 295
17.3.2 Scaling the system 300
17.3.3 Query service 303
17.3.4 Storage layer 304
17.3.5 Alerting system 307
17.3.6 Visualization system 309
17.4 Step 4. Wrap up 310
18 Further study 311
Afterword 313
```
