Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D29AD606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=IbAI0Tf4
Received: by kanga.kvack.org (Postfix)
	id CBA946B05B4; Thu, 17 Dec 2026 03:31:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6BD66B05B9; Thu, 17 Dec 2026 03:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5A936B05BA; Thu, 17 Dec 2026 03:31:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4963B6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:31:43 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C761C1A0254
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:31:42 +0000 (UTC)
X-FDA: 85552806444.18.8D7FEC5
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	by imf28.hostedemail.com (Postfix) with ESMTP id B7442C000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:31:38 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=IbAI0Tf4;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf28.hostedemail.com: domain of lizhe.67@bytedance.com designates 209.127.231.113 as permitted sender) smtp.mailfrom=lizhe.67@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797496301;
	b=6xzypHg7Ig2GQPKmDhYQfmZ/nyJJK+3akEL8kGWR3ua6+nM4ISAN57r/yu+xLwVKAT5p8L
	5uBahYQj1P04CI+ULVm/hYbDKvfwDKdmb07MfehVZX6UVTuEvU3lCepErOFhwhd4+zHAQf
	tbhfIzPjZnLv8vz/WEzAjxVJ299Clrg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797496301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tpUURhlGaDUe9tQvl43mWjZEZMO3B1bI3SYGW2lJyp0=;
	b=n53VzGg1mdLkUDWAzP+WrBK4/lTCYgpnlIfiZYU9PAQ+OMof0GPBrNXyaFYSjSLJquEg9O
	zf2GAETGYXDAlJXqyfbfQg8I4ts6wF5JNSns3hBFZGLtNd9c4bZNdiMl3G3L59Nz3XuOHF
	2w4nh40iZ/2k1ne4JtngzuTiviDuo7Q=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=IbAI0Tf4;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf28.hostedemail.com: domain of lizhe.67@bytedance.com designates 209.127.231.113 as permitted sender) smtp.mailfrom=lizhe.67@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797496292; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=tpUURhlGaDUe9tQvl43mWjZEZMO3B1bI3SYGW2lJyp0=;
 b=IbAI0Tf4w/IoV8nq8uA3ztCj5CDA6TTnQ+LmUKPEhWhOXqQ6SGDz9UIzEK2wWQIIkGKZvK
 KetQxNrvKA8t6GNp0077JCQny3PgETbTN73+2ed4g5id7vjGj/aZRkI8WApS2YIY/qV5VI
 t+QNt3gI8ATHBIRSylMAzmms1Pt9nCOylSn2rR44Ip5+3cqkJ7KmmOxmpX+G+xB+XuvbIb
 cjXUovQ4Zox20Gdekh17IxL/maxP65g3CyMaeb6KBIlCs5QmvL5EXJ2V/epLBmbMfofnts
 EWe8+OE3x7lGYHOg5Lc7wcwO6Chs+dNRYZ0NXBE0G7ZKIQo4zYOXhyE9lYK9/g==
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b239de2+f8210d+kvack.org+lizhe.67@bytedance.com>
X-Original-From: Li Zhe <lizhe.67@bytedance.com>
To: "Bharata B Rao" <bharata@amd.com>
Date: Thu, 17 Dec 2026 16:31:11 +0800
In-Reply-To: <0c3a2f27-c4de-4771-83cb-42b89cc0ddfe@amd.com>
From: "Li Zhe" <lizhe.67@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Cc: <dave@stgolabs.net>, <gourry@gourry.net>, <jic23@kernel.org>, 
	<joshua.hahnjy@gmail.com>, <kinseyho@google.com>, 
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linyongting@bytedance.com>, <rientjes@google.com>, <weixugc@google.com>, 
	<yiannis@zptcorp.com>, <ying.huang@linux.alibaba.com>, 
	<yuanchu@google.com>
Message-Id: <1dddfbc0-fce3-4e24-a57d-892a8b028579@bytedance.com>
References: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com> <20261216093729.36087-1-lizhe.67@bytedance.com> <0c3a2f27-c4de-4771-83cb-42b89cc0ddfe@amd.com>
X-Rspamd-Queue-Id: B7442C000B
X-Stat-Signature: 3abnoso75ckr8cy5oiyf9hcbe7e41omo
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797496298-227137
X-HE-Meta: U2FsdGVkX19NutmKUPjeDLbZvraJ8AgZQZg80xQpKwOBPOic35JNZ62MV8N1PQrwcwF7PHlj0g5VmccOj8ruqyDUDzY3hgoBy1ZGuoW950drOflmFdNp227P4OTW9eHFhverq/l7e8rr7W+QbYtH1v/bn79emuGzRc8vixp97KqSvvt/LEnn/O2aR8x8aPq8x5IpEOwbLjI2r4wQL64I0n/PbxJWTsoptGSm12Mv55LPGfrxIKcEPDKqDINxFPmIg9WH7L7+4FHhDhjzebICcrTSYFzuFxIuwO63E1l4bq2H5jJvUs9rp+Vjsc191bamGH8q/vt4G/6c2SyA1mZwELyZcTYUwfWFF3SMIzEUBqlTkIyHgg9IPxmbzmjQmFMJRIJ6TBHHu7KE0NDh+ApTI8jmVr9bYzzdBPo5C5/qJy0qcU/wW7rm/w9DxAWZNKbdBMJsOIxbvOR11Q/2rQjJt69xCX/vlxYtvmoYiKQohrmlqP+Rb7ql1WINv6q87TQa2GfVeV+OtsJpuOEsfrDm93xK+vlZkx2hEE2BTgPgeLFSfZ0OEzPCqIbo+G3zJ4vwCNQx1kMH506hMzkkjweGz+77TvRCQEBbF2ZvyI7a5zvNEVl6Gn8TEIReILROhwZBMNE05f/SMUkBDliiSQnx50skJ3PI9PSCgeFY89+JPNAUPKj3K2M2cMaJ8oY3+Qqsyjkh31ztMjia8Z/t5wn/JCW9LXNHAtNahDuwvMF8JV6e85FM2hQArUhFs9FMxS2zWKXQYyNuy4nFWTqvJ5x2I78a+koCdWdSO2RJKr/tYHG8X9RMvKVt12bfbassYVsLbzBtAo4dMSof50v+P/foM4x2tPGPZLk8HFGFnZ/zdrSKx1TrCglpLs1AWpc7+kpH86ba3QgA1na9IycUb+yjxAE5alOWEYjc5vMbpC8TuiC/kk38DSpEKigQmXl5b1CPXIEhu8V6yOb4/jXm3uf
 Yyghluwi
 oFib1lwiycnQPHSqARqFXW8MUZdf5LY4aZgvzZuPzxOuRT8KSAeQQnHkSA7Q1hq4aXwYuvHsbhr7E3aiPdMaeUnXO4O/OhO6sG3pT+cmX8Lhx8mwDYi59p+/ATkdENRM0bT64NV88MsGUjyY09EEe04gduqG/9YQtPhmiApW3o29JSvcwSBeAyhULvmDtZaDjABNJbcGCCjGvrNdCHis6gc10ivv7rw5qqNzObq3lV8SHr2Gnp1Yl0+3NhTT8Hsr8lM3ys9SqVTXakalEaBTqycddEJZpn2BKrznyOL9sjStqB8rVl5oEJCY5ifWVZ+MZTKHXDlK8Bvwg2AWV28RfLqKmYjeIWHjFn2mdX1trxyrlKpHF90+KnmEjT49BfQ439GOoqQ4c8krLcFNskTmMhL/hhJoQk/mCwWkvxLQMapmESBwM1hyy9vSTsuCjPUwtkvxc8mJlpOlnehmGd4vr4iClkWdyOuUgr6CAOJ6yLfydnqUhyDpC2/KRmU9AgqZ3SpepeFi1oV0JByAaHA4cavL0UaQqa3x31hnrE0lSOTDLhUYcd2Bv+KTgPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:36 PM, Bharata B Rao wrote:
> On 16-Dec-26 3:07 PM, Li Zhe wrote:
>> On Mon, 7 Dec 2026 11:18:21 +0530, bharata@amd.com wrote:
>>> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
>>> over the whole dataset, 8 connections x 12,500 req/s =3D 100K GET/s
>>> fixed, pipeline 1, 900 s. Redis is ~35% busy at this rate, so the
>>> server is not saturated.
>> With the client rate limit removed, do you have any data comparing
>> Redis GET throughput with and without this patchset before the
>> workload reaches its post-promotion steady state?
>>
>> I'd be interested to see whether the patchset improves throughput as
>> well as tail latency.
> With the client rate limit removed, the patchset raises the saturated Red=
is GET
> throughput by 22=E2=80=9326% over no tiering once promotion finishes, mat=
ching the
> synchronous path at steady state. During the first two minutes for 4K it
> delivers about 14% more GETs than sync. The full results are below; they =
are for
> the currently unposted v1 series rather than the RFC v0 kernel, and the b=
ase
> kernel sync runs are included as the direct comparison.
>
> Redis GET throughput at saturation: NUMAB0 vs NUMAB2 (sync) vs async-mig
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Machine:  AMD EPYC 9756, nodes 0/1 DRAM (with CPUs), node 2 CXL
>            (memory only, lower tier).
> Kernels:  7.4.0-rc3-base+         hint fault migrates the folio itself
>            7.4.0-rc3-asyn-mig-v1+  hint fault records the PFN, kmigrated2
>                                    promotes; kmigrated_batch_nr 64,
>                                    kmigrated_sleep_ms 100 (defaults)
>            All NUMA balancing tunables at defaults (scan_size_mb 256).
>
> Workload
> --------
> redis-server 8.8 (jemalloc, io-threads 1) on CPU 64 (node 1), memory
> policy MPOL_BIND nodes 1,2 with MPOL_F_NUMA_BALANCING. 62.2M keys with
> 1 KiB values are loaded with numa_balancing=3D0 (77 GB used_memory,
> 81 GB RSS), then the whole process is moved to the CXL node with
> migratepages. numa_balancing is set to 0 or 2 when the measurement
> starts. Node 1 has ~256 GB free, so every lower-tier hint fault is a
> promotion candidate (no hot threshold, no demotion).
>
> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
> over the whole dataset, 8 connections, pipeline 1, no rate limit,
> 900 s. memtier is closed loop, so the delivered rate is whatever the
> server sustains. Redis' main thread is at 100% of one CPU in every
> run, so throughput here is the saturated capacity of one Redis
> thread.
>
> Two pageable-memory variants:
>    4K   redis default (disable-thp yes): 20.3M base pages
>    THP  THP=3Dalways, disable-thp no: 39.7K 2 MiB folios (100% of anon)
>
> Results, 4K pages
> -----------------
> Whole 900 s run:
>
>                           base     base     async
>                           NUMAB0   NUMAB2   NUMAB2
>                                    (sync)   b=3D64
>    delivered GET/s        272.2K   315.0K   323.0K
>    pages promoted         0        20.15M   20.15M
>    GiB in DRAM at 60 s    -        32.4     32.9
>    GiB in DRAM at 120 s   -        59.6     61.9
>    GET/s, first 120 s     272.2K   229.6K   262.0K
>    GET/s, first 300 s     272.2K   278.1K   299.8K
>    GET/s, last 300 s      272.2K   333.4K   334.9K
>    client p50 (us)        31       23       23
>    client p99 (us)        47       47       47
>    client p99.9 (us)      55       63       55
>    client p99.99 (us)     71       543      63
>    client max (us)        239      23,423   22,271
>    server GET mean (us)   1.54     1.02     0.94
>    server p99.9, worst
>      10 s window (us)     4        9        6
>    server p99.99, worst
>      10 s window (us)     12       528      13
>
> Throughput in the promotion phase. Hint faults peak at 181K/s (sync)
> and 190K/s (async) in the second 30 s window. NUMAB0 is flat at
> 271-273K for the whole run:
>
>                             NUMAB0    sync     async
>    GET/s     0-30 s         271.4K    227.5K   251.3K
>              30-60 s        272.2K    205.5K   243.7K
>              60-90 s        272.7K    229.6K   263.4K
>              90-120 s       272.4K    255.8K   289.6K
>              120-150 s      272.1K    280.2K   307.3K
>              150-180 s      272.2K    298.8K   319.3K
>              180-210 s      272.1K    312.4K   327.6K
>    client p99.9 (us)
>              0-120 s        55        320-510  48-61
>    server GET mean (us)
>              0-120 s        1.54      1.86-2.64  1.40-1.92
>
> Results, THP
> ------------
> Whole 900 s run:
>
>                           base     base     async
>                           NUMAB0   NUMAB2   NUMAB2
>                                    (sync)   b=3D64
>    delivered GET/s        289.0K   360.6K   362.0K
>    THP migrated           0        39,365   39,366
>    GiB in DRAM at 60 s    -        76.9     76.9
>    GET/s, first 60 s      289.0K   314.3K   341.9K
>    GET/s, first 300 s     289.0K   354.6K   359.3K
>    GET/s, last 300 s      289.1K   363.5K   363.4K
>    client p50 (us)        31       23       23
>    client p99 (us)        47       31       31
>    client p99.9 (us)      47       55       39
>    client p99.99 (us)     63       271      55
>    client max (us)        287      1,135    423
>    server GET mean (us)   1.34     0.67     0.65
>    server p99.9, worst
>      10 s window (us)     4        134      4
>    server p99.99, worst
>      10 s window (us)     12       258      12
>
> Promotion phase (~620K pages/s in the first 30 s, ~1.2K PMD hint
> faults/s). NUMAB0 is flat at ~289K for the whole run:
>
>                             NUMAB0    sync     async
>    GET/s     0-30 s         ~289K     269.5K   320.2K
>              30-60 s        ~289K     359.0K   363.6K
>              60-90 s        ~289K     365.5K   363.9K
>    client p99 (us)
>              0-30 s         47        163      40
>              30-60 s        47        42       31
>    client p99.9 (us)
>              0-30 s         47        292      48
>              30-60 s        47        60       39
>    server GET mean (us)
>              0-30 s         1.34      1.71     1.13
>              30-60 s        1.34      0.88     0.69
>
> Observations
> ------------
> 1. Once promotion is done, sync and async reach the same throughput,
>     and both beat NUMAB0. In the last 300 s the two tiering configs are
>     within 0.5% of each other: +22-23% over NUMAB0 at 4K and +26% with
>     THP. Server GET time falls from 1.54 to ~0.84 us (4K) and from
>     1.34 to ~0.65 us (THP).
>
> 2. While promotion runs, async-mig delivers more than sync and keeps
>     the tail latency down.
>     - At 4K, over the first 120 s, sync is 16% below NUMAB0 and async
>       4% below, so async delivers 14% more GETs than sync in that
>       window. Throughput passes NUMAB0 at ~80-90 s for async and
>       ~120-130 s for sync. Client p99.9 in this window is 320-510 us
>       for sync and 48-61 us for async.
>     - With THP, promotion finishes by ~40 s. In the first 30 s sync is
>       7% below NUMAB0 and async 11% above, and sync client p99.9 is
>       292 us against 48 us for async.
>     Over the full run the gap shrinks to 2.5% at 4K and 0.4% with THP,
>     since it only exists while promotion runs.
>
> 3. The two kernels promote at the same pace, so the throughput
>     difference is not from one of them moving pages sooner. Both
>     promote all 20.15M pages at 4K and all 76.9 GiB within 60 s with
>     THP, and DRAM occupancy tracks within a couple of GiB throughout.
>
> Caveats
> -------
> - One run per config. p99.99 and max are single-run values.
> - The async kernel is the current v1 series, not the RFC v0 kernel
>    used for the fixed-rate results.
> - kmigrated2 runs on another CPU, so its time is not part of the
>    Redis thread's 100%. It was not measured in this set. Fixed-rate
>    runs showed 25.9 s (4K) and 5.6 s (THP) over 900 s.
> - No memory pressure: node 1 never fills, so demotion, the hot
>    threshold and the promotion rate limit are not exercised.

Thanks for sharing the results. The gains during promotion look promising.

Thanks,

Zhe

