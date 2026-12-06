Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B462B606A689
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sPeb1soR
Received: by kanga.kvack.org (Postfix)
	id DB6866B05B2; Sun,  6 Dec 2026 06:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8E9D6B05B3; Sun,  6 Dec 2026 06:38:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCADD6B05B4; Sun,  6 Dec 2026 06:38:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9B6E46B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:38:51 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D7D59A05C5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:38:50 +0000 (UTC)
X-FDA: 85513361220.29.954168A
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	by imf02.hostedemail.com (Postfix) with ESMTP id BAC3180007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:38:48 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sPeb1soR;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.87 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557129;
	b=M/HBLCEcdyaGc1AVTQXkLw+qHquUKyWktLXQn3HkhDrkriJ5K56N+xWHWrT4mJExncoKM7
	HkHQ/I0csXHnPNuWWOXRUVu+7Y6m3Ij5AGTATxI+KhZwuwCPILrbQFCE3FMQ0Ercq9ip/B
	T4ytTwb2ml8M+m0+MWibHuoVlrtZ7lM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YS1evtXL3xBMMj+WXEbCHu02RxmkZTyVHliDYPaBUpI=;
	b=kjWPAD3/KYzER5Q6HwAPGw6M7DojCLF5hlAyJeyoP6B54MskNgXWXZE49T9D97Wkb1KhUe
	cv998HMmf2fQEAy+3FuZBtXut60o82gHmhEPqiJqRL6M58IBCn75gZR1MoV5LJhGopXJpG
	eGrdJhs1tgNueuft7Mjb2JqjSUSpMr4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=sPeb1soR;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.87 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ze8a8We7eFl4LSH9eWauSsj2Dj+C7kXvcvloAH4MJWs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796557126; v=1; x=1797161926;
 b=sPeb1soRToyRmjttMfbyInL2Upfxv128uPejYX7RDHcT0FCkCpGKpxqIGNiGnLKngxdvq9i2
 70/GygoF/PPBLSsxdHKBpYdH/2h/tC3s+nWFRto8dwtwEEsptEp5yE037PZBiEQ8nr5/JuQxO1A
 HeFW7nje2zD7tTp+hjrxVkF8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 661171ca58590d01;
	Sun, 06 Dec 2026 11:38:46 +0000
X-Mizu-Trace-ID: 661171ca58590d01
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
Date: Sun, 06 Dec 2026 06:38:37 -0500
Message-Id: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD1JFWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3bTUxBLdvNLcxCRdiFZdU7MkSxPjtDQjgzRTJaC+gqLUtMwKsJn
 RsbW1ANEuVbtjAAAA
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, Zi Yan <ziy@nvidia.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BAC3180007
X-Stat-Signature: i5td31dhcb167bb1xp4jbgzqez6pok17
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796557128-710055
X-HE-Meta: U2FsdGVkX1/+4QnU1uA7I4nYAx9LzDs273nalNhW3JtLyj8TS8t45JfUKApLwl9QLZNDJWXTb9hDmaPQR8me+d6yyUC7t6lEyMALZkzJ/vJZGZAWGpMPmffiWHYD/a5bVtcNEjL3Z5SD24aTf9JBSAukEwIb7K4koQ9m8st0e18piMetdZSlY+7oyKbct9hCkHhWwuIYm2dyYtkf5VCdOQ+b+YIJ8ccmJT7IUdYAxms7OALJDHjbOU6NXYxn3im6bc5GVkCX3wtptdIvhqGXhUnoobIkkS4x/kCGQMcs4Z4xxISuSwltK7E5wCVI4ZACjcd654BNKWAjpKxmFKJsaiD2K3XPOyzu/r03TLB2R6BlHVSTAtWceIXw0WcohMMn7G7EKEPB5gTz2xC673tGMibqxxVWXzChjsokBKMMLHwKWISjhjJNjMjBfVDTwYH2gAZBxqwFC8JjuM5CBq5t7go1BaM7ccDq2LH/Nsb1svEAK31Pgf5OrGXEZd5NJ2aR+I/zes3nhsZBPq5FHBEWTSmsrcmwxNiEAscMdLSZ/BYQklxgKmCKACqX8BeapM+C9ctDh8ePQiwDB/s5NDz3qpBd/4gXAbFSnFEe1ds3xre565rDQ8kQTbFodYwdKVsG3JDRx+4T8Lr+kpWa/bdnR6Re+mEzvFwwMjNBiWl4baHUKJgndjvsPrx99Yp68hm5g1sXg2YL4vsFk3dHmRbdDVVNrYoDWixpjG7iIUlZzl/Rpr5nwCfykSQY/q0EIuOuAg0qeCfy+e7qd31dWjdXNEE+5vIXb7AUxFoYJojvdEx4rr7lVYGf25SOIXSib8n5Ed07+iGD9ub1KJIVOeL/Uwi24q9MCzr0cfoLfXZmSFOUP813LNQWUtnXmQvGFA9HxNNdhmKIk6TqN0jX3VNtA23kpqFNB8Kf/CJhJGYYLXHDsgqzgc7iypHybATFHH4XSwySgZZm3F7Wvakwlm+
 wagcEBIh
 WAMheVXReYncrASS53S+pVmExFTJQ+pQ2qOKvhTEnVZoYZ+AYnmdN7FligwUYOCo6wCHRIr9DlViFP1BTqFSBFLmPXHmsqRA9YZ7nnrflm4FZ5HcQmLyNvJhEwZCPD+ULyHZKf+L8KSzVKxJOBiAS7Qk9Bqi4tpvbntRIsm509Mq76q49xNxQFTR4OYmU8YDwxETY6bkBPrSGPfkANI7gVYqHAKH7XNzrO2vZTOh7JYG0tjGQ2UCoDfZozSesaEwt0cIRGbZDly5ogoqxQv4+wlPDOgwY0928W0I4S76Y11VhPncGW3TKSA9TEgrh4fwc7d6JTKJqZt9pZf1du6x1f+TWPWO2jK8Ht3qWnvQDPvZ+b2mV5QLtn7T76tJ5QCLsHQOJeY71xDMIrR81+m/olJeW9eRAzu0vacCWt35OMiCrKkK4AMeIHBSV+YH34gF4UBqa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NUMA balancing finds out where the memory of a task lives through
hinting faults, so it has nothing to go on for memory it never makes
fault: DMA pinned folios (VFIO, RDMA, io_uring registered buffers),
hugetlb pages and DAX mappings. A task working on such memory gets no
preferred node from it, and the load balancer moves it wherever CPUs are
idle, often to the other package, where every access stays remote
because the memory cannot follow.

This matters most on machines with several NUMA nodes per package, where
every die has its own memory controller (SLIT 10/15/25/27 for 2 packages
of 4 dies), and for workloads that pin or use hugetlb memory by design:
VMs with hugetlb and VFIO, RDMA and io_uring users, DAX.

Patches 1-4 sample the accessed bits of such memory from
task_numa_work() instead of making it fault: no hinting PTE is installed
and nothing is migrated, which keeps the reason for commit 03aa8e4f2732
("mm: mprotect: always skip dma pinned folio in prot_numa_skip()"), and
the accessed pages are accounted as faults on their node. Secondary MMUs
are tested, not cleared. Patches 5-7 record when most faults of a task
hit memory that cannot move, and keep such tasks inside the lowest NUMA
domain around their preferred node, in NUMA placement and in load
balancing alike; within that domain they are still spread as usual.
Patch 8 shares the samples between the threads of a process, so that all
of them get the signal and the protection, not only the one that ran the
scan.

Tested in a VM with 2 packages of 4 nodes (8 vCPUs and 4 LLCs per node,
SLIT 10/15/25/27, guest memory on host huge pages), all numbers from one
run alternating the kernels. Single tasks copying within 3-4 GiB of
pinned, hugetlb or DAX memory on another node (patches 1-3) settle on it
in every run, and the slowest of 6-9 runs copies 43-52% faster. A nested
guest copying in the part of its hugetlb memory on the other package
follows it there in every run and copies 35% faster (patch 4). Patches
5-7 act only on threads that have samples of their own, so in
multi-threaded processes their effect shows together with patch 8.

For processes where each thread pins 1 GiB on node 0 or maps it from
hugetlb and times 2^20 dependent loads through it starting from node 4,
the table compares mainline with the whole series: median (range) of
per-thread means over 3 alternating rounds of 25 s, cache-aware
scheduling off; "worst" is the slowest thread. Copy loops over the same
memory, bound by bandwidth, change by -14% to +0%, and hackbench with 16
groups takes 0.957 s against 0.959 s. With cache-aware scheduling on,
the medians change by -34%, -38%, -9% and -26% and the worst threads by
-49%, -36%, -43% and -42%, with 92-95% of run time on the package:

                    before          after  median   worst  on package (%)
  threads       chase (ms)     chase (ms)  change  change   before  after
  pinned 4   211 (111-229)  122 (117-130)    -42%    -43%       31     96
  pinned 8   212 (122-231)  142 (131-149)    -33%    -35%       41     94
  hugetlb 4  126 (115-222)  115 (113-125)     -9%    -44%       62     96
  hugetlb 8  132 (116-223)  124 (116-130)     -6%    -42%       61     92

Cache-aware scheduling (CONFIG_SCHED_CACHE) aggregates the threads of a
process in one LLC by their CPU time and steps aside for processes whose
footprint exceeds the LLC; this series is about which node holds DRAM
the task uses, typically gigabytes. They meet in can_migrate_task(),
where migrate_strands_memory() is checked before migrate_degrades_llc().

Tried and dropped:
- Packing such tasks onto the memory node by allowing an imbalance up to
  imb_numa_nr instead of NUMA_IMBALANCE_MIN. On top of this series it
  leaves pointer chasing within 2% and makes copy loops 10-19% slower.
- Clearing accessed bits of secondary MMUs instead of testing them: the
  same placement and copy times (133 ms against 134 ms) when the L1
  memory is backed by huge pages, but with a 4K-backed L1 copy rounds of
  about 285 ms in the L2 guest took 406-841 ms every 2.5-4.8 s.
- Device memory mappings (VM_IO/VM_PFNMAP, e.g. VFIO BARs) through a new
  vm_operations_struct callback: implemented, not pursued.

Limitations:
- Measured in VMs only, on an AMD host; same-package remote latency
  there is 5-13% over local.
- Threads that share pinned memory cannot be told apart, so the samples
  are split evenly: when each thread uses memory on a different node,
  every thread gets the same mixed signal.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (8):
      sched/numa: Sample the accessed bits of pinned memory
      sched/numa: Cover hugetlb mappings with accessed-bit sampling
      sched/numa: Extend accessed-bit sampling to DAX mappings
      mm/mempolicy: consult secondary MMUs when sampling accessed bits
      sched/numa: Track whether the memory of a task can follow it
      sched/numa: Keep tasks near memory that cannot follow them
      sched/fair: Avoid pulling tasks away from memory that cannot follow them
      sched/numa: Share sampled accesses between the threads of a process

 include/linux/mm.h                   |   3 +
 include/linux/mm_types.h             |  10 ++
 include/linux/sched.h                |  11 ++
 include/linux/sched/numa_balancing.h |   1 +
 kernel/fork.c                        |   7 ++
 kernel/sched/fair.c                  | 218 ++++++++++++++++++++++++++++++++++-
 mm/mempolicy.c                       | 154 +++++++++++++++++++++++++
 7 files changed, 400 insertions(+), 4 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-feat-numab-series-56b943ff20f5

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


