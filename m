Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD7D8606A68C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Zkzq6bBp
Received: by kanga.kvack.org (Postfix)
	id 948746B05E8; Thu, 17 Dec 2026 17:31:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 920466B05EB; Thu, 17 Dec 2026 17:31:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E6DC6B05ED; Thu, 17 Dec 2026 17:31:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 54F4F6B05E8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:37 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BD3B9120477
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:36 +0000 (UTC)
X-FDA: 85554922992.07.8190430
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	by imf05.hostedemail.com (Postfix) with ESMTP id D21A310000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:34 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Zkzq6bBp;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.47 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546695;
	b=69zgPd0z5DgfyyTonCFPpYf1T33ui/wDq2/25o0QhS1z+cApzAaa5uPfTQv/oJlTgV8Li5
	zzLrseOFy4XXGCoWkhYamWfR/GbovqAxUMnqs5WqMqKecMSy+BxNTG/F3fd+Q/nOQSKQ3Y
	037FggbxeoH0vkqJ0HmpTNbo9p2CELY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rlGDhMMbf5s5+IQaJ+fPLi1+c9m58V7TjAwfQG32CRg=;
	b=edKiYNk+JQZzfj/XOmMd89Q74A5/b7+qb4Mh4vLlfp2AWU4FLyOzBOjOjdoQJHXTttWkg3
	EWelmhqwsQJkC0IoiydmKWNUtfrCn+0KjY3PohCZg9uk6T8Eao5zHFmrCybWvuIIULiIoq
	dIOpDORe/qVM7wnT00Ik41hbMKlUQ6c=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Zkzq6bBp;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.47 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d556c05dso850776d6.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546694; x=1798151494; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rlGDhMMbf5s5+IQaJ+fPLi1+c9m58V7TjAwfQG32CRg=;
        b=Zkzq6bBplDGmrnZyASnhl/ecMWnWFWRI/F2XjCX8GA/tI8i38tGj/fbmldCy0Sju1i
         r6rU1hEAnDuFjSJg6hTdjBwa9m84rhY/WDX1ThNOR/kGwJBNLu5SOX7mEYEwZcNBoopA
         i2DTGcU6ZOrdgVgnSDTYjGAlASkMX2/EM0hDZ6htwB1NG+j6Ojc0O+DWG1tI15DwqdXY
         8kP/IBUOgcSKp57qFLjOvscI0ovsjlsatoUBNDKgepdQvpeNZu/ZHew9hN59d+Pyu196
         CcbDFuRk2AQeWoYz3yE2tM+7A87GSQ1b6WrgQNccTMwAI+ZxN7WETZf/IZwgyLTKXsyw
         DOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546694; x=1798151494;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rlGDhMMbf5s5+IQaJ+fPLi1+c9m58V7TjAwfQG32CRg=;
        b=R2oASMmEjey+W1CaSOMiDXSnrv6sFrZq4USs+NrEnbhBfmTJ//cupI6eM6Gnki/h5K
         SKKmGzyvHgrCQOsU0DAB8VOPmtdrpXhgX2vL4s0myqqj8ouAIr3Ab7jIHFYGbWsVxugy
         6Zu1MdwZbGJRvTGZacbOoCr1jwo4EhQX53H1NlvFH+UgiQYIc8QzZxP0suDPeCb9XdEZ
         XIuKOlIo2gH+L9Z+GtdmS+IQJTU71+oYw+F1thBx8o9zcG5hR2138avP5OjtL/dj12d0
         nsPIYhGtgNV5JMkXlDd1h6oZvyKQb91f+tzJahCvRtv6MxBhap+6jQ4elQC3kNDXPXHa
         pE3Q==
X-Forwarded-Encrypted: i=1; AL+hErGJpwvd09+lxw60FqQPtRcutiDlE87LOd3TY+yCcUz4VqfzHxHMXuVVFkZ6nQAajBtp0uPE+J8ByQ==@kvack.org
X-Gm-Message-State: AB4q+uGV6AFAvdz4BxT8j/tn5AwrU4yvdnbe+QIZbUGcXtDtanz/1hyM
	JBEBre+ChZsM+Blli/cFPDkShvDZp7k+CIvWk8G75qzeFgxJIQx3W0Nob6pPJU2ev4U=
X-Gm-Gg: AZFdTZemiBzzPXnYkAfLr/QBW3llE6h1i6klmdqJCtkzgjelfdml+S5ureTR+YzGy5u
	04cmOotWXm1vQ4/5qPyyCJ13lPQU38fx1hObPv8qbpu7Ir7WGbdyNNEZnz6Z4iSm0oH9GQNgYbR
	KY4jkB/MibnfHjidFpCJEl8UUVL7iUQSwOs27lki3GQLsnIsF0sk9/PKbGQSCFFoMvmBUm7SqSc
	k3lGboYU7UCEUDiR53p1XWoI7X6GJb+a4FiPOP4BMqxKtXjtpryhqV3aUCQitVEgGygBLpOE2M1
	v1BpYd6GtawuvwT0pldhfSs4XrKas09xf+uYIs9lLCtQHP4bW3o0SNfARHJZx/Ecf0nwK/oPvMT
	C15HVVIo1zECdbxhA4T6GYkjg8Wl+7ry789b/yORTJ2yevRKqr3zTfl83SVurY4ZHSpI9tNAngg
	X/Qq7J3P6waAbln+GEEeuIevDbdJol0Gd1+ZkSSvLz57dB/1CYheGQ746lNgnnEusVJV4g34i9w
	kt1WfY+5K5/kbuYMRkKprB8WEMrAomjhvV57VjQasxtOl5UtK+QkSzAweF1pD5eM7xJaAaaDnlb
	4HqowAwdNMyQpy/ryAIjBfRZyTaDbyyXxbojsfaAyR3bPuQv7DaxnDe+jaHpSbzTqKkYqjAarmW
	soVInoAqI9glwkddYQAGFQAGmiTc=
X-Received: by 2002:a05:6214:246d:b0:921:1049:269d with SMTP id 6a1803df08f44-924534d2c72mr62114816d6.20.1797546693749;
        Thu, 17 Dec 2026 14:31:33 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:33 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [PATCH v7 0/9] sched/numa: stop VMA scan filters from gating
 promotion
Date: Thu, 17 Dec 2026 17:31:15 -0500
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/02NQQ6DIBREr0L+2m+ERlFXvUfTBeJHaSoYQNPGe
 PdG3XQ1M8nMvA0iBUsRWrZBoNVG6x20TGYM9KjcQGh7aBmIQlRccIlRj9SjWyaFMfkZ18No5dD
 Yd6IQ0QQ/4aBQVkaVtel4Y2rIGMyBjP2cqMfzynHpXqTT8X80zmUaA6l/ZFEIURdlfit5U8sKO
 Q5+CeF7vyR3lGDff969HgzJAAAA
X-Change-ID: 20261217-sched-numa-stop-vma-scan-filters-from-ga-76fa58fb19f8
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Chris Down <chris@chrisdown.name>, Bharata B Rao <bharata@amd.com>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: D21A310000C
X-Rspamd-Server: rspam03
X-Stat-Signature: ad64uacryo89j3q6b5jnw9c48ortwii8
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797546694-147788
X-HE-Meta: U2FsdGVkX1+z/m0eEiexEC27+KpxO0N8mPMjISDFGL9Xwsj7zhgfGRhVAJxiPN4BUROFQ1ux6vMl3+CuBFhQhJeq/Z1efRW7FUGO5A1fQNHe94Vwa8KhUffyCkRftb2CilAcLxaX2EB9xkZV9uStGE06DGKrHFdN4hpWOrm+IXZ27eeXNHJJBZN8ldTBsCZQJXg6BPls+rAEbY22RCR4WPzXf25u4tvavyB+vgvox8oLhK8uR+qc8RBujT/o5SAcf+Kt/CYr5XGVyxePbvwsNGV/qMlEOZGmZj6+BZ1WSQoLJu06t1Eb6aVSUDX8JKG+Ib6OIcKlEzLTU0u8SUTeDwDyooxlpBCfyyHIgCM/TFrXVp0m/CcXLXLbkEXkQwkRP7M1x1c76LZ/jz25i2LTSrRKFHo+XKa+BBX3zNnfyUI+UUmLZh51xN1YWFoD4F17wVIVzvNcrrzYwFee7ex22i2IghYNDLvc+qhmY5Vm/F4QxZYlZL+wP24Tkm7TGhKn8aXxlinVjmRFmOOJszHMKmLgYa0lawUpgKaqa7kRCDdLjkFCg7CjIluGkXQFXPhsSMK77riA2pOfVdzPpAd1sAWWDsZzZLE9e8j5kZDGW3yGmrpr87ve9twYOG8z85A4RPcenwj0hajVekiFyTfDpvd5fIp5+6y/9rPo+Lwud/8Aysvs7sbYu/yZlWj6qzqy5z5mgCDCR7yBt3k7G86aYYOXbyscPCwPSBL1VBOjJYt/hBfSZ2GdAeVmAt19tl98bnzk9f6u98WOe0D4agQKNZIJxSKyiqN0KRQCAzlbZyGjQIxRomhKIlLUxE1NYucuxdzlMdzQWwZABQWCTFuHsx9KB9D2Diu+goD0ZEgswHGS7+Fxt/mZoJ7MFlsPVzoi1e3zgQe8dvJqegLZWy97Fk+yBwhQuoeM9MrWWmrtIB/B3AAlIMdF0BQ1Uz9vYc3pmBWAJuG7yCbLTSnAaQH
 QkO/Ux7X
 ZsyFoZvLzDI4RFz9py70nlWefJZHteFkJSlIJ/QoJLSdt/zHC6h3uBQxwQPdDWmIk/fJF74LT4ZXau4n19vk8NLaJPvk4z48uooOrrJKQZhz6GErKl0u5TXyZual1kv2NcxqPDpxqe7rR+KaCsZRIbI4hVBf/vJkjMy5Q51iBcJCRWjdkXYjhZXjPwTQOozt7V4/dawDTGnlmKe+1LLNrVSVRJ8ePiq1fbuhTw6O+wJNRa8Yna5PttwV2ofeEY0+cXm8MU1kT1p1N7JjHTN1aqiv7x9PGJItNLrvqlsn3fvh8irQlvyOCHVdJq1w+8Jyy4CE9Zt1YRG9j0iHVxUOzOmc+TpM4y/7nRrKSFSI6pPdmno8JIPo109G7aoKyoZ9ZZ4IjKIPR/vSJa9UW+Rhcu++/71wAVD6nXcFPSDta4MZLzNEQFTitwbRnDhMlyY8/dNn6YlfNMMIJqIsw4Z47dDt+/1fT6t9l0Cvmq+PhM74TgVdBy7L7g4YZAG6ybrkYcQNFrFESyjhWPXM0k8iIwdejRZms7S3VzK7JgAwFb+5ntbLQBFzrvdkDG1b7Tnbwv8mUEDq2EN4awQ0TO1op/9rGEECIIJzQ8upk+ep5Kv9z3cauvamnEl2iKvmrJVsvZPRNdhiDY2TT4g9j/Vlx5mnqlY+BKMrfsj2GNJwuWbbsp74=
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

The production numbers above predate v7. The v7 changes were tested in
a VM with two DRAM nodes and a dax/kmem lower tier because they mostly
affect other corner-case starvation issues.  The core changes here
are largely the same.

Stable Backporting
===
Patches 1-7 form the backportable fix set:

  1. Add promotion-only NUMA protection walks and derive private VMA
     state in the folio eligibility check.
  2. Permit eligible shared folios to be promoted to a fast tier and
     rename the promotion predicate to folio_numab_promotable().
  3. Scan mappings covered by the legacy file placement filter using
     promotion-only scans, without letting them move the forced pass's
     restart offset past skipped VMAs.
  4. Record a VMA scan as complete when the scan budget runs out on
     the VMA's last chunk.
  5. Separate VMA placement eligibility from partial-scan continuation.
  6. Scan PID-inactive VMAs for promotion in tiering-only mode.
  7. Scan PID-inactive VMAs for promotion in combined mode, keeping
     the PID filter and its forced pass for placement.

Patch 5 is the groundwork for patches 6 and 7, which build on its
continuation handling. They are split to make review easier but
should be taken together.

Patch 4 fixes a pre-existing bug and applies on its own: the scan
budget check jumps past the completion update when it fires on a VMA's
last chunk, so prev_scan_seq goes stale and the starvation check in
vma_is_accessed() keeps the PID filter from skipping the VMA.

Patch 7 records its promotion-only scans at the same point, so without
patch 4 a VMA whose scan ends with the budget is scanned for promotion
again within the sequence. Patch 7 needs patch 4 when backported.

Patches 8-9 are independently requested cleanups.

  8. Use BIT() for the change_protection() flags.
  9. Use the VMA flag API in the touched NUMA-balancing code.

[1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/20260629163337.1264881-1-hannes@cmpxchg.org/

v6: https://lore.kernel.org/linux-mm/20261210022805.3519876-1-gourry@gourry.net/
v5: https://lore.kernel.org/linux-mm/20261110150446.2452975-1-gourry@gourry.net/

Changes in v7:
- Rebased onto mm/mm-new.
- Patch 3: return early from task_numa_work() when no balancing mode is
  set (Sashiko).

  With tiering, completed VMAs no longer move numa_scan_offset past a
  PID-skipped VMA, so the forced pass still reaches it.

- Patch 5: test scan continuation with the window's local cursor
  instead of mm->numa_scan_offset.

  Mark promo_only accesses with READ_ONCE()/WRITE_ONCE() (Sashiko).

- v6 patch 6 split by mode:
  - Patch 6: skip the PID filter only in tiering-only mode.

  - Patch 7: in combined mode, keep the PID filter and its forced pass,
    and give a skipped VMA one promotion-only scan per sequence.

    v6 bypassed the filter, which disabled the forced pass and delayed
    placement by get_nr_threads() sequences (Chris Down, Sashiko).

- Patch 6's changelog notes the remaining costs: walks of top-tier
  memory that change no PTEs, and change_pud_range() invalidating
  secondary MMUs before checking PTEs (Sashiko [5]).

---
Gregory Price (Meta) (9):
      mm: support promotion-only NUMA hinting scans
      mm: allow shared folios to be promoted to a fast tier
      sched/numa: scan read-only file mappings in tiering mode
      sched/numa: record VMA scan completion when the budget ends with the VMA
      sched/numa: separate VMA placement from scan continuation
      sched/numa: scan PID-inactive VMAs for promotion in tiering mode
      sched/numa: scan PID-inactive VMAs for promotion in combined mode
      mm: use BIT() for change_protection() flags
      mm: use VMA flag helpers in NUMA balancing

 include/linux/mm.h       |  23 ++++----
 include/linux/mm_types.h |  12 +++++
 kernel/sched/fair.c      | 136 ++++++++++++++++++++++++++++++++++++-----------
 mm/huge_memory.c         |   3 +-
 mm/internal.h            |   4 +-
 mm/memory-tiers.c        |   9 ++--
 mm/memory.c              |   2 +-
 mm/mempolicy.c           |  37 +++++++------
 mm/migrate.c             |  13 +++--
 mm/mprotect.c            |   7 +--
 10 files changed, 170 insertions(+), 76 deletions(-)
---
base-commit: 7e88edffe8d5810a4e2d64e6d46741918ce0ab80
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-stable
change-id: 20261217-sched-numa-stop-vma-scan-filters-from-ga-76fa58fb19f8

Best regards,
--  
Gregory Price (Meta) <gourry@gourry.net>


