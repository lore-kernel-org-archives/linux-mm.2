Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8E3E606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:57:41 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 706C86B0610; Tue,  1 Dec 2026 12:57:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D5FE6B066A; Tue,  1 Dec 2026 12:57:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 619F86B0610; Tue,  1 Dec 2026 12:57:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3C9AB6B0610
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:57:40 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CD75FC0FD0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:57:39 +0000 (UTC)
X-FDA: 85496171838.04.0774DB0
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	by imf06.hostedemail.com (Postfix) with ESMTP id CBC01180005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:57:37 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=ghiti.fr;
	spf=pass (imf06.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147858;
	b=3DZDNcYSMKh2nQVe5RJV/x+vidqWEVRZwjqjUlG5b1PYBNL7MbKqjlq2X63eNgEM8h1Mkm
	6C6rah91Kmk1MpUm4iBqdEKwnAtcp2HRcWlwW9d68kTSJ9pWhpvxOausk/qar3klg2hOJr
	mgsC9SRNXV1UU3jvr4kmdU+T4Qfejz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=3mWe5DsffUfLCuuGwwEHvwkvkaDV2oqUEeV1I64BPIs=;
	b=uDA4VZSQOxl123AmKg7w3LQMKWRtFROycbiWvVxyub1JvqnCLXLljoejVHcclsUoSj1qYP
	N7TLck9F+FrtO0yQhwAwOxlOH0RfIJf3pVGSVPApjQcG8wX3aQVPg8jboRaNXtyYMLXghH
	FdSSJaDjS9fOXvqtOpZYVSPBiCMuSB4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=ghiti.fr;
	spf=pass (imf06.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 681E63F50E;
	Tue,  1 Dec 2026 17:57:31 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
Date: Tue,  1 Dec 2026 18:57:20 +0100
Message-ID: <20261201175729.790028-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFB97ABdXvfeEpLAU47k/L2GMzqjAWDG42dNYCDmFQhF4Z/Y/p0QyFfCV0Ed1G265UDQn6Qpu3G34ZJRsQU54k7ZklC7GIEiqpBbI/W7cuLTP1IH9d0cNZEP/ALCBXzvJU+JG//dBLUVsZ6RrXUr4XC30q1lRhWIDcSjxSVa2KT85THLdTkrAH3pvGW+CSUGDovPFQYFW+GR96sxCmFuryBvB76/X3Batfc6cDGmsXGG0oZpC7MjRsHSurCHzVT4q1KdXFQlc/4RBdaKINYqs0TYdvayDws8oei/ZVF1jUGn7Og7uroO+dRdKG1NZEQWfCLIPMFvCUJfImQFdK7cvmujNhfeJVSbB1mFrX/1qEmcr2k7eoVvu0R5A6gdpAXz7WkNV9nyxyELGrwDqEWHL+NPKhr4HgaU5BP+YctoGsp9ptWSYntGZy2dKD2sU36+Vg1XnySaCJ52ieXcwnQ/ITN6SpnyG1d4AdlLccP4nsmhfTyJ2ekV5rvMbnAEeNpVYlKYW5mP+lweQoVlh41LZ5UOKEKw22N2fgHBruBbp6LTD4qmuoxxMb7ComAEdDkL3TLehOAeFm6/Dr2+XvqIKCf6Q8mH6iii85RSRd5f2s5XlxpZrFREgQjMoluXoAmdSL0yunRZbtodhPIbmHmyXUz2WsOggKDT1/RmjmKXWwrKg
X-GND-State: clean
X-Stat-Signature: dms1xxkahrehektou9xufagwtc319ymt
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: CBC01180005
X-HE-Tag: 1796147857-247180
X-HE-Meta: U2FsdGVkX1+JmSpdmPsf1YTagCMjOAm8utnyS2tkfsqzOHqjoYabijJf1ahFAU4i+qdw3to0+DKBXPftj6XDRQKtcxz06h+tq7oqURCjZltB4BuVT0VyZMfDaWAy/Q8yjX5mYHAAsuFMzGJ78vxP21MVYE6BXRb3Y+fntB6MB+r7UCEjufqPDVfizIP1L6GCLaSzx3dT1kMUHWWdex3bQ91RoDfqe3hs7tC+QP8U4jWgp1gpgsUGP48Xzmuqh+6c/Fg4u1MJ94FjoN519yJtX0OY+5rCK0yjiYFwR6w9agF56kjQwfuIrn7wOazwGNH6Z4doJKPxzBLAIGR+lB/yhf5z1hNP8ulqTA1k1X+UqK+kfkZzB2EmY3tV5utML5b4dgNtw/Nk36ouZWjsdr/1QeNBU69vd2mynhN7FiQZNzD/nwZEX5dAnfTuxsqznZbhkLvTW5CClRDPsYC2/ZLIa3y60e3RcUPAG/XHUoVS9QwzhiZnYV10vje2KaDPuEvkrPq2NepSVlqZVNZCSUuxZ0bqx3wE/udH3wcimrj5o2NRw0sKoPQKntTRio9FvahBSM9P37GjwT64vPvUlWs6E7w4FPC+GzPFFtEtDXwEJuPShQ2YmZ1mwId1D8plw6OOtATJjVK6GKbkZA0drutY9wPA3JaE5cHUtP29oiYC8RKKUxBgPADSDDtalRVUFBz6SLNz/folWFIoZj+gfNEaV6SLfTJ5S8JlLW9ubHm6/R+OPQmSVCAHWVM0qQMLPCWqNjKgso7+hzBMJL8GmLfPnw7K5Kodd6kPJHftEilJIFyb8EjaCSlCUzBwMdpzUW67ejjit7SYUgzSGDTJl9FPn11YF+Q9RMlFuEvTtsyb5fyqQQmlKcevSuErr/cykWz2wCkVC7N2Hxu/cEbKV9g2QkkeUEzkyGHqDlypDBgCRkq6LjpoTmUgFORP09+hPcCeSq0SvS+Cpp5DbB2SR4Y
 WAbyb6oa
 U0JNLsN762mB8gU38r6cmnWWk2sJPVF6BSGXcdtqwJ85MZxKJ2M/t4HumOBTg2rdChWDbzB5FDfCDBsOBq4Cn2kwz6Dx25ihuuW2HRneBlFyaHWpoudEW50NtPXJl2j0LSI8UTg0+/wLnaToo1ILTeRGLxy7W1pbUxl0/AMEGZoUAzS6CNDwDFd759Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an anonymous folio is reclaimed, workingset_eviction() stores a
"shadow" (the eviction cookie) in the swap slot so that a later swap-in
can be recognised as a refault and, if the refault distance is short
enough, the page can be re-activated. This is how anon workingset/refault
detection has worked since commit aae466b0052e ("mm/swap: implement
workingset detection for anonymous LRU").

zswap writeback breaks this in two independent ways:

  - Over-count at writeback: the shrinker allocates a buffer folio in the
    swap cache, and the allocation path counts that folio as a refault.

  - Lost eviction cookie at reclaim: adding the buffer to the swap cache
    overwrites the slot's shadow, so the original cookie is lost; when the
    buffer folio is finally reclaimed a fresh, inaccurate cookie is minted
    in its place.

This series preserves the shadow within zswap itself, without any new
swap-table or swap-slot state. At writeback, instead of erasing the freed
zswap entry, the captured shadow is parked in the zswap tree in its place,
so it outlives the writeback buffer folio.

Finally, the refault evaluation is moved out of the swap-cache allocator
into the swap-in callers, so allocating the writeback buffer is no longer
miscounted as a refault.

Results
-------

Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup sized
so the dataset and InnoDB buffer pool both overcommit it, with the zswap
shrinker on so entries are continuously written back to an NVMe swap
device (classic LRU; MGLRU off). Anon workingset counters over each run,
baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
mysqld aborted, which happened on both kernels, are left out):

  workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -29%
  workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -71%
  workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -79%

Normalised per transaction, the reduction is -34%/-73%/-80%, while the
swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
reduction is not from doing less work. The run-to-run variance of these
counters drops as well.

Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
within the run-to-run variance.

Changes in v5:
- Patch 1 of v4 ("mm: swap: move LRU insertion out of the swap cache
  allocator") landed with the zswap writeback dropbehind series and is
  dropped.
- Rebased on mm-new, which has zswap writeback dropbehind: the writeback
  buffer is no longer put on the LRU, and it is freed when its writeback
  completes.
- Sashiko found that a refaulted writeback buffer was not activated with
  MGLRU. A swap-in now takes the buffer over from its writeback completion
  and adds it to the LRU itself, and the completion drains its LRU batch
  after putting a buffer back, so that it can be activated. The drain is
  rare: 2 out of 48.8M writebacks over 16 runs of MariaDB sysbench and
  kernel builds on NVMe swap.
- workingset_refault_lru_managed() is introduced in its own patch.
- zswap_folio_is_writeback_buffer() and zswap_lookup_and_clear_shadows()
  are renamed zswap_is_writeback_folio() and
  zswap_get_and_clear_writeback_shadow(), and the swap-in handling of a
  writeback buffer moves to zswap.c as zswap_swapin_writeback_folio().
- zswap_is_writeback_folio() now walks a folio's offsets with a
  single xarray walk rather than one lookup per page.
- zswap_invalidate() now leaves a parked shadow alone rather than handing
  it to zswap_entry_free(). A buffer whose write failed is redirtied and
  stays in the swap cache. If it is all zeroes, which happens for a zero
  page stored in zswap as part of a large folio, the next reclaim takes
  the zero-filled path of swap_writeout(), which invalidates the slot.

Changes in v4:
- Usama pointed out that patch 1's changelog referred to "the next patch"
  and to the "upcoming" dropbehind series, which does not work for a patch
  posted in two series. Both references are gone.
- Kunwu Chan pointed out that mm/swapfile.c still refers to the function
  by its old name in a comment; patch 1 renames it there too.
- Usama pointed out that reading the slot's shadow in the swap-in path
  before allocating races: the allocation can sleep, so another swap-in
  can install a folio, have it reclaimed and leave a newer shadow behind,
  and this caller would then win the insertion but refault against the
  stale snapshot. __swap_cache_alloc_folio() now hands the shadow back
  from __swap_cache_add_check(), which captures it under ci->lock at the
  point the displacing insertion succeeds. zswap writeback took the same
  racy snapshot and now uses the same output.

Changes in v3:
- David pointed out that the boolean added to workingset_refault() in v2
  makes the calling code hard to read. The boolean is now internal to
  mm/workingset.c and the callers use workingset_refault() or
  workingset_refault_lru_managed(), the same way remove_mapping() and
  remove_mapping_reclaim() do. The three existing callers are left
  untouched.
- zswap_writeback_entry() now restores the shadow into the slot on the
  error paths taken after the buffer was allocated: the allocation had
  already overwritten it and nothing was parked yet, so it was lost.
- Dropped the "if (!shadow) shadow = ZSWAP_WRITEBACK_NO_SHADOW" fallback,
  which can never be taken: the swap table already marks a swapped out
  slot with xa_mk_value(0), so swap_cache_get_shadow() never returns NULL
  for one.
- Rebased on mm-new.

Changes in v2:
- Sashiko pointed out that v1 evaluated the refault after folio_add_lru(),
  which picks the MGLRU generation before PG_workingset is set. Patch 1
  now moves the LRU insertion out of the swap cache allocator so the
  refault is evaluated before it, as it was originally.
- Sashiko also pointed out that a failed writeback redirties the buffer
  and leaves it in the swap cache with its shadow still parked, so a
  later zswap_store() on it would hand the parked value to
  zswap_entry_free(). zswap_store() now bails out for such a folio:
  writeback already decided that data belongs on disk, so it is written
  there instead of being compressed again, which also keeps the parked
  shadow intact until the folio leaves the swap cache.
- The buffer folio a swap-in consumes is already on the LRU, so the
  refault there cannot activate it by setting PG_active: that leaves the
  flag disagreeing with the list the folio is on, which shows up as an
  mm/memcontrol.c lru_size underflow when it is freed. Such a folio is now
  activated with folio_activate() instead. One still sitting in a per-CPU
  batch cannot be moved safely and just misses the activation; a counter
  on that path measured 0.0007% of the activations over a 10 run test.
  This is only needed because zswap writeback still puts its buffer on the
  LRU: once it stops doing so, workingset_refault_lru_managed() has no
  caller left and can go away.

v1: https://lore.kernel.org/all/20260817144622.137133-1-alex@ghiti.fr/
v2: https://lore.kernel.org/linux-mm/20260821093606.2231216-1-alex@ghiti.fr/
v3: https://lore.kernel.org/linux-mm/20260825172604.3243589-1-alex@ghiti.fr/
v4: https://lore.kernel.org/linux-mm/20260911092012.92399-1-alex@ghiti.fr/

Alexandre Ghiti (3):
  mm: swap: refault on swap-in, not in the swap cache allocator
  mm: workingset: add workingset_refault_lru_managed()
  mm: zswap: preserve the workingset shadow across writeback

 include/linux/zswap.h |  17 +++++
 mm/internal.h         |   1 +
 mm/memory.c           |   2 +
 mm/shmem.c            |   2 +
 mm/swap.h             |   3 +-
 mm/swap_state.c       |  51 +++++++++++--
 mm/vmscan.c           |   4 +-
 mm/workingset.c       |  64 +++++++++++++---
 mm/zswap.c            | 168 ++++++++++++++++++++++++++++++++++++++++--
 9 files changed, 284 insertions(+), 28 deletions(-)


base-commit: fc6d9d5585a0d285bb857d11ef5ac1b972507d08
-- 
2.53.1-Meta


