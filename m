Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED214606A68E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=I2NcxR7n
Received: by kanga.kvack.org (Postfix)
	id 0D9836B0625; Wed,  9 Dec 2026 21:28:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 063866B0627; Wed,  9 Dec 2026 21:28:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E94BF6B0628; Wed,  9 Dec 2026 21:28:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B41176B0625
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:14 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 479111C3F25
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:14 +0000 (UTC)
X-FDA: 85526488908.12.BF9EC46
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf28.hostedemail.com (Postfix) with ESMTP id 8ACD3C0005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:12 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=I2NcxR7n;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869692;
	b=2lgyyA98PDkcaQD/4vlg3Ba3MVWpBTKVbwhfgAi2hizrq/27DBKsuAXwC+jsr+XNa+a/8O
	mwcZY72ufp4fE84TqVDgE53Py9du8SC335BbxMOaSWtQ88jERLAkKkKNqd1lEwakUOhWGH
	qUC3OiK8zPoo2X1RMiD/wFi6iiKr6Fo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=55KJwxFrFSD4aK4B2NA97CLrlpD9LxSxxiQR1SwFTqc=;
	b=g195EH5J5PrKkO0rHs2MboAxzLO5BKDdC5LODFU3tIbrwVFSQlvgV1fRDnzgJJNUDyDGFi
	ZYMOs4ORIlqaQ16Vi63ymEy9Vfn4nP0ZhFrQoQhJ6qq2HXLaGYBRdXQVWbC3xX2lxzz3VG
	Vo5WlNPy3sZXAGq3rZPHrgSNteptVK4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=I2NcxR7n;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e717f7c9fso13954621cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869691; x=1797474491; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=55KJwxFrFSD4aK4B2NA97CLrlpD9LxSxxiQR1SwFTqc=;
        b=I2NcxR7nT04ZxT0SOGIJvd02D5f/EHb59Vd1icPt/SE9QcraM7ZKLdhd5WvAs2EHCP
         02qbz6ckaNWLTXAOi2/fQYGI/4MuiWT4BNgbtCwtpC9KkO5B4q36Xopu5ggB66gXl1FF
         +aK2nsdR/1FXBqufI/3qhtD/0uJ4IBTlZAH3/Q74FkAaffYAFjhObj7SrSo42NETX0lr
         BE1IKORpJ17lcETzKaX+8SePEnxMyAtYaDfe1sX3mJTgUxklsdpz8u9/jc3UnHgfXHR9
         E2kEtVbNPHiFNXlja1CFizq9Lv5envuPOev4IFJo8Q/ENwOzejYr/C3NeB8lOzhI4PwJ
         OTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869691; x=1797474491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55KJwxFrFSD4aK4B2NA97CLrlpD9LxSxxiQR1SwFTqc=;
        b=Q6UgV//Yue+2scCgu3eFEjFLvLQQ9iSa/7bXJioDh2YpYKJLwq16UnkfdppWk5+rSg
         GJcCggB4AmFGY9gFGP5e6x/aIbYIoG+nwAcZ4EolhHTm6L8aYRc5bMWNoEQP4Cm6rWdo
         4AacypRnwJLRA2YTgMDL3bR5f6SsRt/ZIN8RcNz9O+G7tc7Rc9OKTWfnJSN99+xpgUbM
         pfy1kgUEd6+eolPAxGQ9qik25EWpZT+jXgVV6aLOMZRkHxBz6baxQid+UmVDQidAq3MI
         tU0vNdT4puasQHYZjMCcqCfNP6jEJ6523yd7HoJKqJCWwmwVzCa6LvWqcL2tvo7LvuFz
         1ijQ==
X-Gm-Message-State: APuU4Z8lXxAAk+kkbNkKUprK8Vx8KDu4xgz8BBX64FwVMfFbh3rPfI+o
	hNmIlImzGk56/PyWfwCcWvW8YbaSQoMDD2LfVg4g10di0dmsyEs3f8WY43H3m1T77m2cYrmN8dz
	4e9uX
X-Gm-Gg: AZFdTZfZs+fhBFsdrquQsM7Y8XMEi5mIDjo0qsFXpPDgR0tmIVCyAyUFZCksNxhNetl
	HwX31Czo8CFv66+EPII0ei/lWRFCIvQ4CTIxD6QxnRVMhUWI9LbfLaywLmV7bPufrM14em+Y3Bl
	Zl2CI9B7s3Rcn8QoCt04r1VlZrZDZkbhjS/AHdskwz152mmDB2Ang6gEnyxqVxLAoRhGRCYxuDn
	rErN/OV8X8cot/Q3CsZdz/1oUE/WglZvRmhn1kMCAVib68Qm0rjvhtRtzje9YTLl9AC0Q22kM2r
	6aadqDoegJ1SfWOPfLFzSQuC9esm00Tu/gCs61Qyoumf8yNmnUsFquP9SkruUtr00hm0ZyH9uR+
	+j20nDcQBpnE19bTlJlUlnWsQuK/R5Tm/LdK5zOCXt9C7lwUf0vfluIhVZFK/+bHfhN+z1XNyuu
	qx3oeW8PmwIon3Yb8k5ojvPDUfzIF1t79U818sXCIeRF2dzR6Rc7FPmozo1GjFffUB9ACtRgiyb
	uFWiRFMGv7aMc8T+CpuAs7Kd8vWJucxdUu1I4ns3osSdDk5pP1c1J+OlN71LXnZBY4fNsjKQ5T1
	ftcnvDgfR9OLTOwhAOzSIIkGqULmeuEc/rL355EJF1YoaOBgHHmFUBKYh4atHXsFgt/rG3cE1kZ
	gpF8tdsfUBlQSMLXD0GQUzTu/UbvVuA==
X-Received: by 2002:a05:622a:4812:b0:55d:17e:f7e with SMTP id d75a77b69052e-55e7da7f58dmr65927361cf.75.1796869691451;
        Wed, 09 Dec 2026 18:28:11 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:11 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com
Subject: [PATCH v6 0/8] sched/numa: stop VMA scan filters from gating promotion
Date: Wed,  9 Dec 2026 21:27:57 -0500
Message-ID: <20261210022805.3519876-1-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8ACD3C0005
X-Rspam-User:
X-Stat-Signature: mwsqmy1f5qx5z7yxsradrhwq56hseezq
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796869692-650204
X-HE-Meta: U2FsdGVkX1+NcksWSu/FK0BzQKRMccY1dY8fj8LCc0V0frZelVBo4DVud8G2XDvCMT0kUjxYfwnAY4Row4Ps5FLuWQ7/eYw8Y47kE1Zzc6xnKSciPBTmp5DvNRxC509fmECm8cNhlkWCW9fmDkHwL1tgwCijMd6s4Rv6raMaiZpj7YueO8eeKruIw6F8dtBXJ8R1FwZWfETVsfhpJYLbglwf2pRUqHnxPfkWdfRgZq5jgCKEc8TLx/kzYeAT6F6PcR/OwdXMmmi3Zm9TSY8eyZ6MFlDQHjbqW9dax10IA6AWY/68ID+KN75hpbQKXtIqa33vpoJMTai49JzhEoBgfTaYo9m1n8T+HlkIOVdJSYuMtpZCxiHjpyCk8uazJio9ZcOAqJBeGwmocJe/FVmZQkEzB+Av7jZaIgsMUPMQZIe0wPDnDfCPgFM8ZHWz+K4f3h8e57w2AYBEimHVX8i1vpkRTPt2dFCkLADj73HSflmSFQigipyVfm+dQk5T9jUztkPuZLSSLJN78+OVfs//K4QF/EZt5rbGmMaGaH/zuKykVE614CG0LV1g6ETHh3hYGiXCV/3h9OMdLIBCaqNR6fu5K8VsQgXGI4J+JHVTsmwGSmbhZryzMgUuEvbrJdfByMmwiPJve6PMWPmtTJ7Lf34v46rPST8h27VlXYfT6oD4lm05wqiOrb0yZmNEdARga86cwvbj5ceioYUZ5hCfxdQYUYPFcqwJZwL8G/BaFjwaUqStfeD9YCjmKLHpd4EMWLScaI9joIX0sDHpJABTx6ZlfrmWNAUVGGRbS19/km6nWcPFGNxTcV7b6eLH88GT9DtZhWgozxEz1zB/Yg82PVU+d66CZWZhOdo9fRJ4bUjL3lCxJBSbU8XoOeSkssgmE59jKc6Qnzzi8wXQzsQz5g0TxqTekdO4QYR4gdJ3rX3Zph//eThBrKHYiRn5yIAw+JLQAq/zzV+4zJjf3VN
 w0w/QYif
 KrkW+ghkOT6MoJOcApm+9JAkQqxtEZQrKpT6LvSXmpfzTZDV4HJi/gBS4YnVL6R3SAK6L/2Gp984H8UAUobNdc0k3olbvFrGXBHy7gJmvYqCfaip7lTNSzs28qiiyTf+IcbatPXLrqedbRwapTT8GWISgCMcgonEwgpxeqUYuOobYU4v6rIoesrdyZU1cJG7moSCs49nlDy8rzsNAfn6gCOuoA1MfNxqQNUtr4Thyr46OcivbCKFlJzMKl8J2LKR23/ex0sza2jVr1GpJtX5MhUiAY1dkwK5dQtE8021nHuqgluu4fSIE8qLX96jwbnA7w7JpeKnj9cTCe4kUMjtZkofWGp5uDgAF2VLCX7tTsymEDJ5BVHb3N7hDb8twE4cx3lyPWwbOLHTTPooYOao03lMZ66kAPjc31CqEYHgWy6zm4+Wnof0U8/eWuWEbyJBoEmn/cSYQyNBMd5vNljVwHdakGwVNjJXYGKs57qS05cZn2ufh60lOtZgBk0fiyoRmPT51v5L18oz5WTTKBDzPGJfcP/u/W6cNsKL9/mfQG50Nyer/FSAqrdFyefbN89FpCbgIoKu+vXaDKViQ9VikSNgSdnvKhYMM8LH6f5C/UX895QrRc1xu7Hp/sp643wln4i7u//T9m+6d1N0G23EUAMSEmZfBnI1SpaeN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NUMA balancing uses hinting faults for both task placement and
memory-tier promotion. Several filters designed to avoid unproductive
socket-placement faults also prevent promotion.

When testing fairness controls [1] we observed unexpected
bandwidth utilization between tiers. We found that numa balancing
was completely broken - starting with a recent shmem fix [2].

No other numa controls are used on these workloads.
  - no numactl / mbind / mempolicy
  - no cpuset.mems

These fixes impact the fault-injecting side (spraying PROT_NONE),
not the fault-handling side. So mempolicy and cpuset doesn't really
come into the picture.

The core issue is that the global balancing mode says which mechanisms
are enabled, but it does not describe the intent of an individual
VMA/PTE walk (placement vs promotion).

This series plumbs the scan reasoning into the prot_none injection
while retaining the placement-scan filtering.

Testing
===
We tested on an AMD Zen5 platform with 768GB of DRAM and 256GB of CXL.

We use kernel.numa_balancing=2 in production, but there are subtle
interactions with numa_balancing=3 that are also handled by this set.

Workload: two ~430 GB databases with large (separate) shmem VMAs.

Before patch series:
  - 150-200 GB/s DRAM bandwidth
  - 40-45 GB/s CXL bandwidth, saturating the device
  - request latency above 5 ms with longer tails
  - Large portions of hot memory permanently stuck on CXL tier.

After patch series:
  - 250+ GB/s sustained DRAM bandwidth
  - approximately 5-10 GB/s sustained CXL bandwidth
  - request latency between 800 us and 2 ms
  - Hot memory now gets correctly migrated to the local node.

Stable Backporting
===
Patches 1-6 form the backportable fix set:

  1. Add promotion-only NUMA protection walks and derive private VMA
     state in the folio eligibility check.
  2. Permit eligible shared folios to be promoted to a fast tier and
     rename the promotion predicate to folio_numab_promotable().
  3. Scan mappings covered by the legacy file placement filter using
     promotion-only scans.
  4. Record a VMA scan as complete when the scan budget runs out on
     the VMA's last chunk.
  5. Separate VMA placement eligibility from partial-scan continuation.
  6. Scan PID-inactive VMAs for promotion and account for placement scans
     separately.

Patches 5 and 6 are technically part of the same fix, but are separated
to make it easier to review - they must be backported together.

Patch 4 fixes a pre-existing bug and applies on its own: the scan
budget check jumps past the completion update when it fires on a VMA's
last chunk, so prev_scan_seq goes stale and the starvation check in
vma_is_accessed() keeps the PID filter from skipping the VMA.

Patch 6 records prev_placement_scan_seq at the same point, so without
patch 4 such a VMA is always due a placement scan and does not get
the promotion-only scans patch 6 adds in mode 3. Patch 6 needs patch 4
when backported.

Patches 7-8 are independently requested cleanups.

  7. Use BIT() for the change_protection() flags.
  8. Use the VMA flag API in the touched NUMA-balancing code.

Changes in v6:
- New patch 4: record VMA scan completion when the scan budget runs
out on the VMA's last chunk (Sashiko [3])

v5: https://lore.kernel.org/linux-mm/20261110150446.2452975-1-gourry@gourry.net/

[1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/20260629163337.1264881-1-hannes@cmpxchg.org/
[3] https://lore.kernel.org/all/sashiko-outbox-207664@kernel.org/

Gregory Price (Meta) (8):
  mm: support promotion-only NUMA hinting scans
  mm: allow shared folios to be promoted to a fast tier
  sched/numa: scan read-only file mappings in tiering mode
  sched/numa: record VMA scan completion when the budget ends with the
    VMA
  sched/numa: separate VMA placement from scan continuation
  sched/numa: scan PID-inactive VMAs for promotion
  mm: use BIT() for change_protection() flags
  mm: use VMA flag helpers in NUMA balancing

 include/linux/mm.h       |  23 ++++----
 include/linux/mm_types.h |  13 +++++
 kernel/sched/fair.c      | 110 +++++++++++++++++++++++++++++----------
 mm/huge_memory.c         |   3 +-
 mm/internal.h            |   4 +-
 mm/memory-tiers.c        |   9 ++--
 mm/memory.c              |   2 +-
 mm/mempolicy.c           |  37 +++++++------
 mm/migrate.c             |  13 +++--
 mm/mprotect.c            |   7 +--
 10 files changed, 148 insertions(+), 73 deletions(-)

-- 
2.56.1


