Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1B56606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMIMUu79
Received: by kanga.kvack.org (Postfix)
	id 771C46B00EF; Sun, 20 Dec 2026 06:01:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FB1F6B05B0; Sun, 20 Dec 2026 06:01:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 574936B05B1; Sun, 20 Dec 2026 06:01:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 724CE6B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:01:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6A97BA1038
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:01:51 +0000 (UTC)
X-FDA: 85564071222.08.B4898C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7A80E40003
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:01:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMIMUu79;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797764509;
	b=jZJYY1MCoOFSKSC2lKxZ18VEIQRHNxzxRPBqsCvAu3jlcBP2U+23b49dkbEIuOvVDRQ4J2
	/iA2liMeXi2vFs6f6jn+DOId+b3MFQHctnbtEAbtIbCmMtpgKdlWfKOUBOI7qGIipIJxOg
	I8kOryP79sICB4i32YvxG2izC0ayYMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797764509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=9PwzCg2TFiosVOYFF/Vxv1LC1hW+y503g3++YkdCMRo=;
	b=MzmVL86y28hM4rYrKBeSiBFhv9jvnQcFKkHvHmsnyZaOS3NxjJ0DJUUqZ50dzVQnWFapH6
	viuUIdbfBBYMZqwreKoceGNDumRtGfvAg2Woq7cgNUzkAfC1JkvitQDuR/oA8/w7dBopzu
	8UVrNo5ZHcXgpN1ZWxqT1oPFSxsvDDk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JMIMUu79;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E41474019C;
	Sun, 20 Dec 2026 11:01:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CDA1F000D9;
	Sun, 20 Dec 2026 11:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764507;
	bh=9PwzCg2TFiosVOYFF/Vxv1LC1hW+y503g3++YkdCMRo=;
	h=From:To:Cc:Subject:Date;
	b=JMIMUu79k9/SUL2MOfWo/pCfvOZyb+IrlX6qTU7c4qp6DRNcJbmCWPlgte0X+Tb9v
	 0/nFx5TgLe5cK2ixEorpihJpbvteJ2KYEnrMNtwNC/96dmrE/plC9we5X7kn7TKszp
	 Ws7HM/fWHVvxkz1GbH2M/Py0jC7MquU6Qnkxc7aVnsQwgWCP1aF9Dng6gWLfsV7Max
	 n25B/r2LEU8xcGdEbUiEKDf138va6VEPsrSNcONf2sHagmAOaCVenXAN8IX0KtGwQ1
	 +cXmEK8WUwHJBo+fEWSGeW/+72vt0vzraMu/kYC8THlreQZVTg9gzax1oCVwjl4Wn2
	 cUdB65ddePRNg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [GIT PULL] Memory Management changes for 7.5-rc1
Date: Sun, 20 Dec 2026 12:01:30 +0100
Message-ID: <20261220110132.7237-1-david@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7r93sbmiu1uuycbg9okedsbsxpfc6szu
X-Rspamd-Queue-Id: 7A80E40003
X-HE-Tag: 1797764509-646064
X-HE-Meta: U2FsdGVkX19rvjby5N4U5jX6AO7S4skbzBmB+SbJxlfIsD4TjEtS/tjAqmHVe9/gr1RspNc6ho0SrmqG6fkGBwb5gfrou2U2YokTyUZnjhelBJ6slmMgnAkFuuuZavipV6OIyPQofZwbUoJYrbrjiRbM/jXyH04QTYO7V/Cd5WRF26zTaP9R2PI1ybEDkhYCcRCzZI+gh7XOywQ98hEdXrEiRBx4ID9rFIWxRr6Ob4sj8zNFHbMvU46jcGGnjWJHkLphygDTl3T4w48lnnkm8mCG4JulUk8os9NMcH66YNJabfz2T3+Lxb2WAToVKqanVgHrIj/FlyAyQPBIAnJhYba+wqLUz3mDKZ9KfAPQEUBf0peo4cQcmF/jQZbEkcxWaFAlWfRVF17HPrj0dwL3KV07yzR2STYujFSPUbUk+pzJuwIY8RnFocOE3ULR/0RYFta/r91uddKzcO8pSW1hTyBbPQjlgkUwR19H10wdoT4LOQbdWxt7DcNQv2tZYELkKK2W7I47E51bQTr8Md5589Ms4CLtBdzovzzSrDiSRRgvAiofzkQV/3fTAdPWS1V2JkbA8PucuNNsu3xLYRtpxgVT+A8RnXQwKIDuYRB44Y8ztgh76qSi3eAhFeQ9hiDPxWSJKyr7MZR7Fx29I9ALB/Fv/MqWC27zK9L4UKKNPg0lmmIRA5mRtKpA/BhX2CM5QBRhVulaFwGq4itLLmQBSQ2RSVmkkNJODHsAN8xBSfc2HD43vMaOvfReLdeGnfbwSz77LwZDSjN133Ho5NvQfgqz9yhQCLBmtH9Gr8s9PacH3ZO7kCDGwYjwlO4vpnturbTQJUnWXuz08nB1NAENhK9/UGe4T1VVhAuhtkcFgX+wLxlv3qWj+OxX2RdjuCq2DcOQw1Rtu+vA6kunnOxv3bycd5ybFnPhQdxU5K0ICW1JlCxemp83l7j/PYAab1zkQ+8+j0AHQCgG0ZEuXR+
 uwYhLWb7
 eB4+vNQ4NxkU3lUyFfcu3rNg5ikGJdJXNT6rTyoMX4HGSoJVDevP1uRbWY/fKy4K/VqGwk4nl3ZCnkCKmwSrlN3SKvrAYq/0r2ZNNVLtwnAp7srraEjSD0HPpTZ/GCBLIY1mnzp9JJPriB+Uz3izWgqgRwax110QgJOlxpkxuthV9Vi3B3JiCFxaN2hTZm/bre1jCq0t/MF9AqLi/WlL/ipWkWra87CWzaLWVl/elT7/fo2n+u//KkAggfBqTyuN/9oXN3JLnSnYZHT/5GcyQ3eyveGTK2M13PzlsXzCeDrWBoNu39O2cU2Lvj48v9DIads281mtqysHKWIeRps5IDDnWqL04TsutKv60WhTzVfvdkaIzNLw2nbGbOvaazGWqRkUObGYDOf1YXxapS59lWi7FdpF1cHYppMHXeh73WBwQ1u3e8X9HbsRx9m2h/OuY/f/rNpEBajX0nXViDSwTcysdI0T/Y0erpPbZV/UN35CWgUDVmIhkXIzEaqtjRBbMUI6cL5WLs+pkXqUqbiw3thtTnFJo+8AgQSmo/GqVdz94RUvyx0ZYSR4xhUTwHRwyiR650tvEY4DcEdv6YTj+UjcB5c1+Y91O5SxEJQ5s5HUTAjMv4PPx+2LiuRTBdG3BULHT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

please pull these MM changes for 7.5-rc1.

We're progressing nicely with our goal of routing fewer patches through
Andrew's MM tree. In this cycle we routed more patches through MM
component trees (memblock, slab, core) and onboarded a new "page_alloc"
component tree.

Note that you will only receive a single MM PR (this one), where all of
the separate MM trees (including Andrew's tree) are integrated.

In subsequent cycles, we'll gradually move more components from Andrew's
MM tree into existing or new MM component trees. Next up are dedicated
trees for memcg, damon, vma and some weird MM bits (e.g., uffd), which
are all integrated through the MM integration tree. Ideally you won't
even realize that this is happening :).

The merge commits have high-level summaries, and the signed tag (below)
has another condensed high-level summary over everything.

As raised, one commit in here (80f81747aa4f) is a duplicate with the
last-minute fix I sent this week as commit 09462829c7cb (commit message
different, code and subject identical).

Known conflicts:

- kernel/events/uprobes.c, with upstream:
  https://lore.kernel.org/r/ayVAsvKx1A8ImNbb@sirena.org.uk

- fs/super.c, with the vfs tree:
  https://lore.kernel.org/all/axAWVwYB_NkDYXFa@sirena.org.uk

- kernel/fork.c, with the vfs tree:
  https://lore.kernel.org/all/ayAFeRxgM0RAyQjm@sirena.org.uk

- mm/alloc_tag.c, with the vfs tree. A trivial include conflict, plus a
  silent semantic conflict that merges cleanly but needs Sasha's fixup in
  the merge:
  https://lore.kernel.org/all/ayAFbiq0ReugLA_F@sirena.org.uk
  https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org

- tools/testing/selftests/cgroup/test_memcontrol.c, with the cgroup tree:
  https://lore.kernel.org/all/ayAoMsUpNdgoESEg@sirena.org.uk/

- MAINTAINERS, with the liveupdate tree:
  https://lore.kernel.org/all/ayKWIoSwHzjlJlrn@sirena.org.uk/

- .mailmap, trivial, with the block, devicetree and net-next trees:
  https://lore.kernel.org/all/ayKSV6jEDf_qT_jV@sirena.org.uk/
  https://lore.kernel.org/all/ayKWEqbkfnSlIyLx@sirena.org.uk/
  https://lore.kernel.org/all/ayKJbmIlKN0EQOR6@sirena.org.uk/

Please let me know if anything looks odd or if you would prefer some things
to be handled differently. Still learning ...

Cheers,

David

----------------------------------------------------------------

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git tags/mm-7.5-rc1

for you to fetch changes up to b19b4bb118f0b195b778c50f508fc51bdf139056:

  Merge tag 'mm-stable-2026-12-15-20-58' of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm into for-linus (2026-12-16 10:30:11 +0100)

----------------------------------------------------------------
Memory management updates for 7.5

The main changes worth pointing out are:

 - Rework memory.high enforcement in memcg.

 - Continue vma_flags_t conversion and mmap() to mmap_prepare()
   conversion across core MM and several drivers+filesystems.

 - Batch PTE-mapped large folios in GUP-fast.

 - Speed up vmalloc/vmap/ioremap of contiguous memory.

 - Reduce lru_lock and khugepaged mmap_lock old times.

 - Fix stale TLB entries due to deferred TLB flushes during reclaim.

 - Check VMA permissions and bounds before calling vm_ops->access.

 - Avoid redundant loads in pXdp_get() for compile-time folded page
   tables.

 - Use release semantics for set_page_refcounted(), so speculative
   references (esp. GUP-fast) will see fully initialized pages.

 - Better fragmentation avoidance with defrag_mode and ALLOC_NOFRAGMENT.

 - Turn CONFIG_SLUB_TINY into the slab_tiny= boot parameter and
   deprecate the Kconfig option.

 - Fix kmalloc_nolock()/kfree_nolock() deadlocks.

 - DAMON: let users report data attribute findings, and add age_ms
   and lru-active filters.

 - Decouple vmemmap optimization from hugetlb and generalize it.

 - Selective alloc_tag tracing via /proc/allocinfo.

 - Various MGLRU improvements, such as frequency guided promotion and
   reduced memcg rotation overhead.

 - Redesign of the zram compression backends and the zsmalloc object
   allocation API.

Further, a large number of fixes (~40%, around half of them tagged as
stable), all over the place, but particularly around hugetlb,
userfaultfd and VMA/mremap.

Note that the new vm_ops->access checks might affect legacy amdgpu
debugger setups with older ROCm versions; we don't expect anybody to
care.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

----------------------------------------------------------------
Abhishek Bapat (5):
      alloc_tag: add trace events for tracing allocations
      alloc_tag: introduce IOCTLs to toggle allocation tracepoints
      alloc_tag: add a flags field to allocinfo_filter
      alloc_tag: extend allocinfo_filter to support tracing queries
      alloc_tag: add a test for trace state toggle and filtering

Adrian Huang (Lenovo) (6):
      mm/damon/core: remove unnecessary zero-initialization in damon_new_ctx()
      Docs/admin-guide/mm/damon: fix various typos
      Docs/admin-guide/mm/damon/lru_sort: fix copy-paste mistakes
      Docs/admin-guide/mm/damon/usage: fix incorrect option syntax in perf example
      fs/proc/task_mmu: avoid spurious seq_file warning on interrupted VMA lookup
      mm/early_ioremap: remove unnecessary KERN_WARNING

Alexander Sverdlin (1):
      mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline

Alexandre Ghiti (4):
      mm: free the swap slot of a dirty swapin folio
      mm/zswap: batch the writeback IO of consecutive entries
      mm/zswap: plug the writeback IO of an LRU walk
      mm: bypass swap readahead for zswap

Alexis Bouzigues (1):
      mm: nommu: set MMF_OOM_SKIP in exit_mmap()

Amir Hosseini (1):
      mm/mm_init: don't shrink large system hash tables below low_limit

Andrew Morton (13):
      selftests/mm/memory-failure: check that fsync() reports hard-poisoned dirty page-cache
      selftests/mm/memory-failure: truncate poisoned FUSE page-cache before teardown
      selftests/mm/memory-failure: skip poisoned dirty page-cache on NILFS2
      selftest/mm/memory-failure: keep page-cache files linked until cleanup
      selftests/mm/memory-failure: skip hard dirty page-cache test on CephFS
      selftests/mm/memory-failure: close dirty page-cache files before unlinking them
      selftests/mm/memory-failure: extend page-cache test files with pwrite()
      selftests/mm/memory-failure: write the whole page-cache test file for OMFS
      selftests/mm/memory-failure: accept EIO from close after poisoning dirty data
      selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
      lib/test_hmm: serialize chunk removal with migration
      mm/memory-failure: don't leave a filtered HugeTLB page poisoned
      mips: rename unroll() to avoid a Clang loop pragma collision

Ard Biesheuvel (1):
      alloc_tag: use __ prefixed ELF section names

Arijit Desai (1):
      mm/damon/reclaim: use age_ms filter for min_age

Arnd Bergmann (2):
      mm/mempolicy: fix copy_nodes_to_user() for odd inputs
      mm/mempolicy: replace copy_nodes_to_user() interface with put_nodes()

Artem Novak (1):
      memblock: add missing newline to mutex.h

Aveline Noir (13):
      mm/damon/ops-common: align MMU notifier range when clearing PMD young bit
      mm/damon/stat: avoid 32-bit overflow in idle percentiles
      mm/damon/{p,v}addr: skip folios already on the migration target node
      Docs/admin-guide/mm/damon/start: fix grammar
      Docs/admin-guide/mm/damon/stat: fix pronoun agreement
      Docs/admin-guide/mm/damon/usage: fix grammar
      Docs/admin-guide/mm/damon/lru_sort: fix remaining grammar
      Docs/mm/damon/design: fix grammar and typos
      Docs/mm/damon/api: fix verb form
      Docs/mm/damon/maintainer-profile: fix subject-verb agreement
      Docs/mm/damon/monitoring_intervals_tuning_example: fix grammar and typos
      mm/damon/paddr: add KUnit tests for addr_unit conversion
      mm/hugetlb: serialize subpool release with folio reserve restoration

Avi Weiss (2):
      mm/mm_init: avoid overflow in percentage-based core sizing
      mm/page-writeback: avoid unnecessary strictlimit background wakeups

Baek Kyu, Kim (1):
      mm/secretmem: keep locked memory accounting until inode eviction

Baolin Wang (7):
      mm: synchronize with PTE table reclaim for all folio sizes
      mm: shmem: exclude swapin-error markers from swap usage
      mm: shmem: poison the full folio range on swapin error
      mm: shmem: retry swapin when the swap slot disappears
      mm: shmem: avoid NULL pointer arithmetic for casefold flag
      mm: mglru: use pte_table_clamped_end() helper to calculate the end
      mm: shmem: don't expose 'deny' and 'force' via the kernel command line

Barry Song (Xiaomi) (11):
      arm64/vmalloc: allow arch_vmap_pte_range_map_size() to batch multiple CONT_PTE
      mm/vmalloc: extend page table walk to support larger page_shift sizes and eliminate page table rewalk
      mm/vmalloc: map contiguous pages in batches for vmap() if possible
      mm/vmalloc: align vm_area so vmap() can batch mappings
      mm/mglru: avoid placing rejected folios below populated gen
      mm/mglru: run aging when one type is drained
      mm/mglru: restrict eviction accounting to eligible zones
      mm/mglru: reduce LRU lock contention by shrinking folio batches in inc_min_seq
      mm/mglru: make swappiness=1 file reclaim more aggressive
      mm/swap: remove unused swap_entry_order()
      mm/mglru: allow drained aging at extreme swappiness under higher pressure

Bo Zhang (1):
      mm/mglru: avoid scan anon while swapcache is low for GFP_NOIO allocation

Breno Leitao (5):
      slab: allow sheaves for SLAB_NOLEAKTRACE caches
      mm: kmemleak: scan modified objects as soon as they are grayed
      tools/mm: add hwpoison-panic tool
      mm: split out memory-failure declarations from internal.h
      mm: kmemleak: drop kmemleak_lock in scan_block() when it is contended

Carlos López (1):
      selftests/mm: pkeys: wait for the child in become_child()

Catalin Marinas (3):
      mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
      mm: kmemleak: do not hex dump objects once free tracking has stopped
      mm: kmemleak: annotate the lockless accesses to the enable flags

Chris Down (5):
      mm/util: don't let get_cmdline() stall on file-backed arguments
      mm/util: drop FOLL_FORCE from get_cmdline()
      selftests/mm: add UFFDIO_MOVE huge zeropage PMD regression test
      mm: use softleaf_migration_mkreadable() in change_protection()
      mm/memory: don't let apply_to_page_range() get any more users

Chris Mason (54):
      mm/mm_init: don't subtract managed CMA pages twice
      mempool: fix missing alloc tagging in mempool_resize()
      mm: do not call vm_ops->access with FOLL_ANON
      mm/migrate_device: refuse to migrate shadow stacks
      mm/ksm: look up the folio again in cmp_and_merge_page()
      mm/ksm: copy KSM folios at swap-in without VM_MERGEABLE
      mm/mempolicy: check access under exec_update_lock
      mm/mempolicy: reject an empty set of allowed nodes
      mm/migrate_device: don't collect secretmem pages
      mm/migrate_device: don't collect KSM folios
      mm/memory: drop the swap device ref before do_wp_page()
      mm/khugepaged: flush file after unlocking folios in collapse_file()
      mm/khugepaged: store new folio before adding it to LRU
      mm/khugepaged: check PMD support with the folios locked
      mm, swap: fix large swap-in across swap file extents
      mm/slab: keep caches that drop debug flags unmergeable
      mm/slab: clear stale layout values in calculate_sizes()
      mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()
      mm/compaction: call set_page_refcounted() after preparing the new page
      hugetlbfs: do not grow a sealed file in mmap()
      mm/hugetlb: keep surplus folios that are reserved
      mm/hugetlb: fix reservation leak on min_size= mounts
      mm/vma: fix uncharge after failed stack relocation
      mm/mremap: apply the mmap() offset limits on expansion
      mm/mremap: respect guard gaps on in-place expansion
      mm/vma: make brk mappings non-executable under MDWE
      kfence: use a nofault store to zero the guard page
      mm/filemap: update the folio order range atomically
      mm/userfaultfd: account memory allocated for unmap events
      mm/userfaultfd: drop fork context reference outside event_wqh.lock
      mm/madvise: don't declare OOM for MADV_WILLNEED swapin
      mm/mprotect: fix unpaired notifier start at address 0
      mm: list_lru: fix XArray node leak at destroy
      mm: list_lru: charge per-memcg lists and XArray nodes
      mm/page_alloc: uncharge non-compound pages before put
      mm/page_alloc: handle zone pageset allocation failure
      mm: cachestat: count each page only once
      mm: cachestat: restart the walk after each entry
      percpu: queue the balance work on an unbound workqueue
      mm/hmm: refuse secretmem VMAs in hmm_range_fault()
      mm/mglru: count all generations as evictable
      mm/mglru: test PG_lru before taking a folio reference
      mm/mglru: report root reclaim to memory.pressure_level
      mm/hugetlb: fix truncated copy result in UFFDIO_COPY
      hugetlbfs: fix deadlock between hole punching and memory failure
      hugetlbfs: recheck the vma range after the lock wait
      mm/hugetlb: don't zap non-present entries when unmapping a folio
      hugetlbfs: seal SHM_HUGETLB files against growth
      mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
      mm/hugetlb_cgroup: track in-use folios per cgroup
      mm/hugetlb: resolve protnone faults without a uffd bit
      mm/execmem: make sure freed memory is removed from busy_areas
      mm: make mm_count an atomic_long_t
      mm/mglru: reparent without aging the parent memcg

Christoph Lameter (1):
      mm: vmstat_kunit: add synthetic benchmark for mm stats

Chuanhua Han (2):
      mm/mglru: remove the unused scan_control argument of isolate_folio()
      mm/mglru: fix the outdated can_swap field of the aging command

Daehyeon Ko (1):
      mm/hugetlb_cgroup: prevent use-after-free during cgroup offlining

Daejun Park (2):
      mm/huge_memory: set memcg_data before a split page leaves the folio
      mm/page_owner: also check PageTail before reading memcg_data

Darren Chang (2):
      selftests/cpu-hotplug: use $(id -u) instead of $UID for root check
      selftests/memory-hotplug: use $(id -u) instead of $UID for root check

Dave Hansen (1):
      x86/mm: Introduce helper for checking direct map 1G page support

David Hildenbrand (Arm) (120):
      Merge patch series "mm: gup: batch PTE-mapped large folios in gup_fast_pte_range()"
      mm/balloon: fix NR_BALLOON_PAGES accounting during page migration
      mm/khugepaged: check if PTE table is empty in try_collapse_pte_mapped_thp()
      Merge patch series "mm/khugepaged: bound mmap_lock hold time when walking an mm's VMAs"
      Merge patch series "mm/huge_memory: copy PMDs at fork like the PTE path does"
      vmw_balloon: account 2 MiB pages in NR_BALLOON_PAGES
      mempool: account the element array to the caller
      alloc_tag: handle a NULL tag in alloc_tag_set_inaccurate()
      Merge patch series "mm/ksm: clean up scan_get_next_rmap_item() initialization"
      Merge patch series "mm: remove newly-unused page wrapper APIs"
      m68k/mm: simplify pmd_none()/pmd_val()/pmd_present()/pmd_bad()
      mm: free unused page table allocated by do_set_pmd()
      mm: don't allocate a page table under RCU in do_set_pmd()
      drm/i915: consider vm_pgoff in vm_access()
      powerpc/spufs: Fix local store offset calculation in spufs_mem_mmap_access()
      mm: check permissions and bounds for vm_ops->access
      Merge patch series "mm,drm/i915,powerpc/spufs: vm_ops->access related fixes"
      Merge patch series "mm/ksm: fix ksm_zero_pages accounting on fork"
      mm/pgtable: define (p4d|pud|pmd)_offset_lockless() for folded page tables
      ARM: mm: make nommu pgd_t a scalar
      ARM: mm: make 2-level pgd_t a scalar
      ARM: mm: remove custom pgdp_get()
      LoongArch: mm: define pud_leaf() only when PUD exists
      MIPS: mm: define pud_leaf() only when PUD exists
      mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
      openrisc: mm: drop __pmd_offset()
      mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
      mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
      mm/pgtable: disallow pXd_page() and friends with folded dummy values
      mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
      Documentation: mm: clarify behaviour of compile-time folded page tables
      Merge patch series "mm: change behavior of pXdp_get()/pXd_page() in compile-time folded pgtable"
      mm/gup: check for fatal signals in memfd_pin_folios()
      mm: taint device sections before setting subsections valid
      mm/migrate_device: mark folios leaving device memory dirty
      mm/migrate: fix KSM oddity by checking expected refcount without mappings
      mm/migrate: use consistent folio locking logic
      mm/ksm: don't convert a shared anon folio into a KSM folio
      mm/ksm: use a migration counter to detect KSM folio migration
      mm/util: fix retry detection and handling in snapshot_page()
      Merge patch series "mm/memory: remove unused vmf_insert_mixed_mkwrite()"
      Merge patch series "mm: fix races between huge and non-huge faults in PFN mappings"
      Merge patch series "selftests/mm: skip tests when FOLL_FORCE writes are not available"
      mm/memory: don't clear a PUD leaf as bad in a zap
      mm: consistently check MMF_UNSTABLE when populating in CoW mappings
      mm/memory: don't clear the last cpupid in wp_page_reuse()
      mm/shmem: count only the swapped pages in the requested range
      mm/shmem: don't skip parts of a split swap entry when punching holes
      mm/shmem: reject userfaultfd fills during hole punch
      mm/shmem: fix commit limit bypass with very large shmem sizes
      mm/shmem: don't pin inodes with eviction held off in the huge shrinker
      mm/shmem: seal the size of SysV and shared anon files
      mm/khugepaged: check the VMA before walking page tables when collapsing
      mm/khugepaged: check for uffd outside the i_pages lock
      mm/khugepaged: don't wait for userfaultfd
      mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
      mm/huge_memory: split huge zero PMDs on unshare faults
      mm/huge_memory: don't map huge PFN entries if the arch restricts PFNs
      mm/rmap: don't defer TLB flushes when unmapping lazyfree folios
      mm/vmscan: unlock unmapped folios only after the deferred TLB flush
      Merge patch series "mm: fixes for stale TLB entries due to delayed/batched TLB flushes"
      mm/mprotect: don't skip uffd marker install when racing with PTE table reclaim
      mm: use release semantics in set_page_refcounted()
      mm/page_alloc: call set_page_refcounted() after preparing the split pages
      mm/memremap: call set_page_refcounted() after preparing the new page
      mm/userfaultfd: prevent poison marker loss
      mm/hugetlb: compare against persistent count when freeing lowmem folios
      mm/hugetlb: preserve reservations when shrinking on HIGHMEM
      mm/hugetlb: account temporary folios separately
      mm/hugetlb: serialize page-cache allocations with truncation
      mm/memfd: recheck the page cache before allocating a hugetlb folio
      mm/hugetlb: count again if the reserve map shrank
      mm/hugetlb: account restored reservations before freeing folios
      mm/hugetlb: delay anon folio rmap removal until after the TLB flush
      mm/userfaultfd: reject DAX mappings
      Merge tag 'memblock-v7.5-rc1' of https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock into for-linus
      mm/filemap: avoid retrying faults on uffd-wp markers
      Merge tag 'slab-for-7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab into for-linus
      Merge tag 'page_alloc-for-7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc into for-linus
      Merge tag 'mm-stable-2026-12-13-20-23' of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm into for-linus
      Merge 'balloon-7.5.misc'
      Merge 'core-7.5.access'
      Merge 'core-7.5.folded'
      Merge 'core-7.5.misc'
      Merge 'gup-7.5.misc'
      Merge 'gup-7.5.ptebatch'
      Merge 'ksm-7.5.misc'
      Merge 'memhp-7.5.misc'
      Merge 'mempolicy-7.5.misc'
      Merge 'migrate-7.5.misc'
      Merge 'rmap-7.5.misc'
      Merge 'shmem-7.5.misc'
      Merge 'thp-7.5.misc'
      Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus
      mm/hugetlb: restore the reservation if vma_needs_reservation() fails
      mm/hugetlb: restore the reservation when racing with another reservation
      mm/hugetlb: return the reservation to the subpool on error
      mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
      mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
      mm/hugetlb: always mark new page cache folios migratable
      mm/memfd: mark new hugetlb folios migratable
      mm/hugetlb: free surplus folios of other nodes on free
      mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
      fs/proc/task_mmu: don't clear VM_SOFTDIRTY on hugetlb VMAs
      hugetlbfs: fix integer overflow when punching holes
      hugetlbfs: don't zero poisoned pages in a hole punch
      hugetlbfs: don't overflow the pseudo VMA address in fallocate()
      hugetlbfs: don't overflow the end of the unmap range on 32-bit
      mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
      hugetlbfs: zero all hugetlbfs-specific fields of new inodes
      mm/rmap: don't fail unmapping hugetlb folios from private VMAs
      mm/hugetlb: only check PMD table sharing for PMD-sized folios
      mm/migrate: check hugetlb PMD sharing in move_pages()
      mm/hugetlb: don't share page tables of a VMA during mprotect()
      mm/hugetlb: don't unshare PMDs without PMD table sharing
      mm/hugetlb: count migration entries at fork and unmap
      mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
      mm/hugetlb_cgroup: charge faults to mm->owner
      mailmap: map old mail addresses of active MM contributors
      Merge tag 'mm-stable-2026-12-15-20-58' of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm into for-linus

Donggeun Yoo (1):
      selftests/mm: add tests for UFFDIO_MOVE of a uffd-protected swap entry

Eliav Farber (1):
      mm/memory: remove racy huge PMD assertion from walk_to_pmd()

Elkin Cruz (1):
      mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()

Enze Li (7):
      docs: hugetlbpage.rst: clarify HugePages_Total in hugetlbpage.rst
      mm/hugetlb: drop unused mm parameter from unmap_ref_private()
      mm/hugetlb_cma: remove two unused include files
      mm/damon/core: use list_{next,prev}_entry() in damon_{next,prev}_region()
      Docs/mm/damon/design: replace "same to" with "same as"
      selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
      mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()

Eric Li (1):
      mm/userfaultfd: check exclusivity of the page being moved

Florian Schmaus (1):
      test_maple_tree: test maple_range_64 node below the root in RCU mode

Gabriel Krisman Bertazi (1):
      shmem: report casefold setting in mount options

Gaofei Lyu (2):
      mm/mglru: run aging when pages are rare outside the youngest gen
      mm/mglru: avoid prolonged anon reclaim with swappiness=200

Gopal Malaviya (1):
      mm/readahead: don't skip the fallback after aligning index down

Gregory Price (Meta) (12):
      mm/memory-tiers: reset demotion targets of nodes without memory
      mm/mempolicy: recompute automatic interleave weights on memory hotplug
      mm/mempolicy: ignore a bind policy whose nodes have no memory
      mm/mempolicy: convert mempolicy refcnt to refcount_t
      selftests/mm: add MADV_COLD and MADV_PAGEOUT contract tests
      selftests/mm: check MADV_COLD and MADV_PAGEOUT range handling
      selftests/mm: check that MADV_COLD and MADV_PAGEOUT reject hugetlb
      selftests/mm: check that MADV_COLD and MADV_PAGEOUT preserve shared memory
      selftests/mm: check MADV_COLD and MADV_PAGEOUT on partly advised THPs
      selftests/mm: check MADV_PAGEOUT file permissions
      selftests/mm: check that unauthorized MADV_PAGEOUT skips large file folios
      mm/hmm: reject shadow-stack mappings

Hao Li (2):
      mm/slab: don't set SLAB_MAY_ACCOUNT for KMALLOC_PARTITION_CACHES
      slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()

Harry Yoo (Meta) (12):
      mm/memcontrol: defer obj_cgroup_release() to irq_work
      mm/slab: pass free_flags to slab_free_hook()
      mm/slab: handle SLAB_FREE_NOLOCK in slab_free_hook() instead of open coding
      mm/slab: fix a deadlock in memcg_alloc_abort_single()
      mm/slab: serialize deferred_work_barrier()
      mm/slab: refactor free_to_pcs()
      mm/slab: call debug_locks and KCSAN checks in kfree_nolock()
      mm/slab: do not check the cpuset if !allow_spin in get_from_any_partial()
      Merge branch 'slab/for-7.5/slabinfo' into slab/for-next
      Merge branch 'slab/for-7.5/kmalloc_nolock' into slab/for-next
      Merge branch 'slab/for-7.5/slab_tiny' into slab/for-next
      mm: memcg: always move nr_pages on reparenting for all zones

Hengyu Liang (1):
      mm/gup: fault in ranges that start at address 0

Herbert Xu (1):
      crypto: acomp - enforce MAX_SYNC_COMP_REQSIZE

Hongfu Li (13):
      mm/memfd: drop redundant hugetlb allocation mask narrowing
      mm/mempolicy: remove unused mm argument in lookup_node()
      mm/hugetlb: charge hugetlb cgroup and memcg in alloc_hugetlb_folio_reserve()
      selftests/mm: mlock2-tests: fix fclose(NULL) in is_vmflag_set()
      selftests/mm: protection_keys: use _exit() in aarch64 ptrace tracee
      mm/hugetlb: fix NR_HUGETLB accounting for kept surplus folios
      hugetlbfs: don't update i_size and ctime when fallocate() is interrupted
      hugetlbfs: report MF_DELAYED from hugetlbfs_error_remove_folio()
      selftests: cgroup: fix unsigned comparison in the 50M charge checks
      selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
      selftests: cgroup: check the initial memory.current read in tcp_client()
      selftests: cgroup: don't report success when socket() fails in tcp_client()
      mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()

Hui Su (1):
      mm/migrate_device: consolidate compound folio handling

Hui Zhu (8):
      mm/memory: use pmdp_get_lockless() for the pmd read in do_fault_around()
      mm/compaction: annotate data race for zone->free_area[order].nr_free
      mm/vmstat: annotate data race in zone_page_state_snapshot()
      mm/mglru: use a smaller batch in fill/drain_evictable()
      mm: mglru: reset the mm iteration cursor in try_to_inc_max_seq_nowalk()
      mm: memcg: fix zero throttle delay on 32-bit kernels
      mm: memcg: fix memory.high throttle lost to u64 overflow
      Revert "mm: memcg: skip the RCU lock when the memcg is not dying"

Hungyu Lin (5):
      shmem: skip empty unmap ranges when punching holes
      mm/page-writeback: avoid overflow when reporting BDI byte limits
      mm: skip empty finite ranges in truncate_pagecache_range
      mm/mempolicy: use the untagged address for the home node VMA walk
      hugetlbfs: report inode limits without a memory subpool

Ian Rogers (1):
      mm/backing-dev: pass "%s" format string to device_create() in bdi_register_va()

Jackie Liu (2):
      kfence: fix pool cleanup on metadata allocation failure
      kfence: clear the pool pointer before freeing pages

Jaeyeon Lee (1):
      selftests/damon/sysfs.py: stop obsolete_target shells hanging the test

James Houghton (2):
      hugetlb: don't restore vmemmap of non-HVOed folios on bulk restore error
      mm/maccess: check nmi_uaccess_okay() in user nofault helpers

Jason Angelov (3):
      mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_test_commit_filter()
      mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_filter_for_ops()
      mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS interval changes

Jianyue Wu (1):
      mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap

Jin Huang (2):
      hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
      selftests: cgroup: fix pipe fd leak in test_memcg_sock()

Jingyi Sun (2):
      mm: shmem: limit forced anonymous shmem huge orders to MAX_PAGECACHE_ORDER
      mm/page-writeback: avoid 32-bit truncation of balanced_dirty_ratelimit

Jinjiang Tu (1):
      mm/ksm: fix ksm_exit() deadlock on exec error path

Jinjie Ruan (1):
      Docs/admin-guide/mm/damon/reclaim: document how to disable watermarks

Joanne Koong (4):
      mm: unqueue deferred split folios outside the lruvec lock
      mm: move LRU size stat updates out of lru_lock in folio batches
      memcg: reduce cacheline contention between lruvec stat updates and LRU lists
      memcg: don't go through the lruvec for folio and kmem lruvec stat updates

Johannes Weiner (1):
      mm/swap: keep the swap-in pressure window open across a batch

John J. Coleman (1):
      selftests/mm: allocate nr_pages based on pmd size for uffd pmd_move tests

JonasZhou (1):
      mm/vmalloc: avoid false sharing with drain_vmap_work

Jose A. Perez de Azpillaga (11):
      memblock: don't allocate new reserve_mem regions on a KHO boot
      mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
      mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
      mm/memory: don't allocate in finish_fault() with the folio locked
      mm/userfaultfd: recheck WP registration in the hugetlb UFFDIO_COPY retry
      selftests/mm: add a uffd test for re-registering during UFFDIO_COPY
      mm/shmem: don't allocate the replacement folio with the folio locked
      Documentation/userfaultfd: document RWP behavior when the PTE is dropped
      mm/mlock: make a zero length request a no-op whatever the alignment
      mm/mlock: reject ranges that cannot be represented
      selftests/mm: test mlock() and munlock() range normalisation

Josef Bacik (12):
      mm/memory_hotplug: avoid races in pfn_to_online_page() with dying pgmap
      mm/huge_memory: fix livelock on device private folio
      fs/proc/task_mmu: refuse addresses beyond 32 bits on 32bit
      mm/zswap: drop the stale zswap entry of a zero folio
      mm/swap: account synchronous swap reads as memory stall
      mm/mremap: fix hugetlb reservation leak on partial move
      selftests/mm: test a partial mremap() of hugetlb memory
      mm/mremap: reaccount on unmap failure only if accounted
      mm/mremap: restore VMA_ACCOUNT_BIT if the unmap fails
      selftests/mm: test mremap() with an old size of 0
      zram: lz4/lz4hc: accept dictionaries of more than 64 KiB
      mm/hugetlb: keep surplus folios when the pool shrinks

Joshua Hahn (4):
      mm/page_alloc: only skip kswapd nodes below their kswapd watermark
      mm/page_alloc: move the kswapd node skip check into a helper
      mm/vmscan: consolidate promo vs. high watermark checks
      mm/percpu: clean up callers of pcpu_obj_full_size()

Kairui Song (25):
      mm/mglru: report evictable sizes per type
      mm/mglru: extract lruvec_populated_min_seq() helper
      mm/mglru: reclaim from the oldest populated gen
      mm/mglru: lift the forced protection of reclaimer
      mm/mglru: skip zones above reclaim_idx instead of rotating them
      mm/mglru: return for unavailable anon reclaim earlier
      mm/mglru: balance anon and file scan budget by refault rate
      mm/mglru: lift youngest gen protection for higher priority
      mm/memcontrol: allow update of LRU statistic without holding LRU lock
      mm/memcontrol: avoid potential counter leak when reparenting local stats
      mm/memcg: add folio-based lruvec live helper
      mm/mglru: make generation page counters atomic
      mm/mglru: frequency guided workingset promotion (MGLRU-FG)
      mm/mglru: make folio lru referenced times count a generic API
      mm/mglru: move add/del LRU size accounting out of lru_gen_update_size()
      mm/mglru, gup: mark folios referenced via a fast helper
      mm/mglru, smaps: convert to LRU refs based operations for MGLRU
      mm/damon: convert to LRU refs based operations for MGLRU
      mm/khugepaged: convert to LRU refs based operations for MGLRU
      mm/madvise: adapt for LRU refs based operations for MGLRU
      mm: factor out folio_mark_accessed_vma()
      mm/huge_memory: mark folio as accessed more accurately on split
      mm/mglru: make PG_workingset helpers work based on folio LRU refs
      mm/mglru: folio LRU refs based active/inactive number accounting
      mm/mglru: make folio_inc_lru_refs lruvec lockless

Kaitao Cheng (4):
      mm/hugetlb_cma: fix incorrect hugetlb_cma_size assignment on malformed input
      mm/hugetlb: preserve persistent flags when returning folios to the pool
      mm/hugetlb: fix NR_HUGETLB accounting for unused surplus folios
      mm/hugetlb: account NR_HUGETLB at folio state transitions

Kalesh Singh (2):
      selftests/mm: uffd-wp-mremap: skip unsupported shmem and hugetlb cases
      selftests/mm: uffd-unit-tests: filter required features per memory type

Karl Mehltretter (1):
      userfaultfd: docs: fix an error code, two names and the POLLERR cause

Kiryl Shutsemau (Meta) (11):
      mm: page_alloc: add a watermark check that knows the migratetype
      mm: page_alloc: make the high-order watermark check honour ALLOC_NOFRAGMENT
      mm: vmscan: tell direct reclaim the allocation is ALLOC_NOFRAGMENT
      mm/memory: refuse to map page cache folios that are not uptodate
      mm/compaction: do not skip the free scanner's periodic lock drop
      mm/memory: don't map hardware-poisoned pages in finish_fault()
      mm/shmem: skip fault-around during hole punch
      mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
      mm: page_alloc: move change_pageblock_range() up
      mm: page_alloc: convert a whole block taken by compaction_capture()
      mm: page_alloc: add no_partial_pageblock_steal()

Konstantin Khorenko (4):
      mm/rmap: duplicate a PMD mapping as one in folio_dup_file_rmap_pmd()
      mm/huge_memory: use folio_dup_file_rmap_pud() in copy_huge_pud()
      mm/huge_memory: copy file THPs at fork like copy_present_ptes() does
      mm/huge_memory: read a special PMD under the lock in copy_huge_pmd()

Kuniyuki Iwashima (4):
      memcg: remove unnecessary READ_ONCE() under memcg_stock.lock
      memcg: reduce nesting in consume_stock() and refill_stock()
      memcg: annotate slow paths in consume_stock() and refill_stock()
      memcg: uncharge pages outside memcg_stock.lock in refill_stock()

Lai Jiangshan (1):
      userfaultfd: remove the unused waken flag

Linus Torvalds (2):
      ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
      myri10ge: fix arm64 build error

Lorenzo Stoakes (ARM) (63):
      mm/gup: convert GUP code to use vma_flags_t
      Revert "mm/khugepaged: remove definition of struct khugepaged_mm_slot"
      mm/khugepaged: scan mm's more efficiently under mmap_lock contention
      mm/khugepaged: release contended mmap read lock after scanning enough VMAs
      mm: convert THP VMA flag tests to use vma_flags_t
      mm/ksm: avoid unsafe anon rmap dereference in KSM merge
      mm/ksm: convert VMA flag tests to use vma_flags_t
      mm/ksm: only interrupt unmerging on a fatal signal
      mm/rmap: convert remaining VMA flag tests to use vma_flags_t
      mm/rmap: correct VMA write lock position in lock ordering
      mm/migrate: convert VMA flag tests to use vma_flags_t
      mm: update walk_to_pmd() to explicitly return an error
      mm/memory: do not report OOM if insert_pfn() races a huge fault
      mm/huge_memory: only compare PFNs of huge entries on huge fault insert
      mm/vma: predicate vma_assert_stabilised() on CONFIG_DEBUG_VM
      mm: only assert mmap locks if CONFIG_DEBUG_VM or lockdep is set
      mm: only assert VMA locks if CONFIG_DEBUG_VM is set
      mm: convert WARN_ON_ONCE()'s to VM_WARN_ON_ONCE() in VMA lock code
      mm/madvise: zap markers from guard regions
      xen/privcmd: convert mmap hook to mmap_prepare
      KVM: PPC: Book3S: convert spapr TCE mmap hook to mmap_prepare
      mshv_vtl: convert mmap hooks to mmap_prepare
      x86/sgx: convert vepc mmap hook to mmap_prepare
      udf: convert mmap hook to mmap_prepare
      xen: convert xenstore interface mmap hooks to mmap_prepare
      soc: aspeed: convert LPC and P2A control mmap hooks to mmap_prepare
      soc: qcom: rmtfs_mem: convert mmap hook to mmap_prepare
      tee: convert shm mmap hook to mmap_prepare
      misc: bcm-vk: convert mmap hook to mmap_prepare
      ptp: vmclock: convert mmap hook to mmap_prepare
      vhost-vdpa: convert mmap hook to mmap_prepare
      mm/vma: error out on invalid bounds in unmapped_area_topdown()
      mm/vma: lock VMAs before taking mm_all_locks_mutex
      coda: never point a file's f_mapping at a container's mapping
      fs/proc/task_mmu: write-protect only with ptrace attach
      mm/vma: fix mk_vma_flags() failing to constant-fold
      mm/vma: ensure constant-folding of VMA flag operations
      mm/mmap: free gathered pages before MMF_OOM_SKIP
      percpu: fix contig hints that are too low
      percpu: search the whole reserved chunk
      mm/filemap: convert fault and readahead logic to use vma_flags_t
      mm/madvise: convert madvise_vma_behavior() to use vma_flags_t
      mm: convert miscellaneous VMA flag tests to use vma_flags_t
      fs/proc/task_mmu: convert VMA flag tests to use vma_flags_t
      fs/coredump: convert vma_dump_size() to use vma_flags_t
      uprobes: convert VMA flag tests to use vma_flags_t
      perf: convert VMA flag tests to use vma_flags_t
      apparmor: convert VMA flag tests to use vma_flags_t
      ima: convert VMA flag tests to use vma_flags_t
      ipe: convert VMA flag tests to use vma_flags_t
      MAINTAINERS: remove inactive per-cpu maintainers
      MAINTAINERS: remove inactive memory failure reviewer
      MAINTAINERS: remove inactive GUP reviewers
      MAINTAINERS: remove inactive migration reviewers
      MAINTAINERS: remove inactive MGLRU reviewers
      MAINTAINERS: remove inactive swap reviewer
      MAINTAINERS: remove inactive KSM reviewer
      MAINTAINERS: remove inactive slab reviewers
      MAINTAINERS: remove inactive zswap reviewer
      MAINTAINERS: remove inactive KHO reviewer
      MAINTAINERS: remove inactive THP reviewers
      MAINTAINERS: remove inactive VMA reviewers
      MAINTAINERS: remove inactive rmap reviewer

Mani Tofigh (2):
      mm/memory-failure: don't unpoison a leaked raw_hwp_unreliable folio
      mm/hugetlb: clear the hugetlb flag before leaking a hwpoisoned folio

Manuel Ebner (3):
      mm/damon/reclaim: fix typo and grammar
      Docs/admin-guide/mm/damon/lru_sort: fix grammar and style
      Docs/admin-guide/mm/damon/reclaim: improve language

Mattathias Pinchover (6):
      mm/damon/core: introduce sz_ops_filter_passed_last stat
      mm/damon/sysfs-schemes: add sz_ops_filter_passed_last file
      mm/damon/tests/core-kunit: test sz_ops_filter_passed_last
      Docs/mm/damon/design: update for sz_ops_filter_passed_last
      Docs/admin-guide/mm/damon/usage: update for sz_ops_filter_passed_last
      Docs/ABI/damon: update for sz_ops_filter_passed_last

Matthew Salsamendi (2):
      fs/proc/task_mmu: reset walk_end before each pagemap walk
      selftests/mm: cover PAGEMAP_SCAN refill and HugeTLB retry

Mauricio Faria de Oliveira (1):
      mm/page_owner: document shell usage of page_owner filters

Max Kellermann (5):
      include/linux/rculist_nulls: add hlist_nulls_add_behind_last_rcu()
      mm/vmscan: move code to lru_gen_{add,del}_memcg()
      mm/mglru: cache the last memcg node, make tail insertion constant time
      mm/mglru: avoid redundant rotations of young memcgs
      mm/mglru: reschedule between memcg reclaim attempts

Mike Rapoport (Microsoft) (12):
      mm/fake-numa: fix leak of the distance table copy on errors
      mm/memory: don't upgrade non-present PTEs in insert_page_into_pte_locked()
      mm/cma: simplify cma_declare_contiguous_multi()
      mm/secretmem: disable memfd_secret() if secretmem_init() fails
      mm/cma: fix handling of free ranges that cross 4G for multi-range areas
      userfaultfd: write-lock the VMA before clearing its uffd state
      userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
      userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
      selftests/mm: free the test context when uffd_test_ctx_init() fails
      userfaultfd: keep clean THPs clean in UFFDIO_MOVE
      userfaultfd: move write-protected holes like holes in UFFDIO_MOVE
      MAINTAINERS: add tree for execmem, secretmem and userfaultfd

Mingyu Li (1):
      mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure

Mohamad Raizudeen (1):
      mm: zswap: remove dead length check in zswap_store_page()

Muchun Song (76):
      mm/sparse-vmemmap: map shared vmemmap tail pages as read-only
      powerpc/mm: map shared vmemmap tail pages as read-only
      mm/hugetlb_vmemmap: remove vmemmap_wrprotect_hvo()
      mm/hugetlb_vmemmap: remove hugetlb_vmemmap_optimize_bootmem_folios()
      mm: generalize kernel PTE table allocation
      mm: generalize PMD page table allocation
      mm: generalize PUD page table allocation
      mm: remove pagetable_dtor_free()
      mm: remove redundant pagetable_dtor() calls
      mm: hugetlb_vmemmap: remove HugeTLB-specific vmemmap optimization macros
      mm: hugetlb_vmemmap: unify VMEMMAP_{SPLIT,REMAP}_NO_TLB_FLUSH
      mm: hugetlb_vmemmap: simplify vmemmap head page handling
      mm: hugetlb_vmemmap: generalize vmemmap page allocation
      mm: hugetlb_vmemmap: unify writable vmemmap page preparation
      mm: hugetlb_vmemmap: rename vmemmap_remap_pte() to vmemmap_optimize_pte()
      mm: hugetlb_vmemmap: simplify shared tail page handling
      mm: hugetlb_vmemmap: move alloc_vmemmap_page_list() next to its free helper
      mm: hugetlb_vmemmap: make vmemmap optimization folio-oriented
      mm: hugetlb_vmemmap: make vmemmap restoration folio-oriented
      mm: hugetlb_vmemmap: unify vmemmap range restoration
      mm: hugetlb_vmemmap: make vmemmap PTE conversion folio-oriented
      mm/hugetlb: fix validation of unsupported HugeTLB orders
      powerpc/mm: make vmemmap_populate_compound_pages() static
      powerpc/mm: drop powerpc vmemmap_can_optimize()
      loongarch/mm: disable device DAX vmemmap optimization
      mm/sparse-vmemmap: drop vmemmap_can_optimize()
      mm/sparse-vmemmap: drop @pgmap from vmemmap population APIs
      mm/hugetlb_vmemmap: fix HWPoison state races during optimization
      mm/hugetlb_vmemmap: fix PMD split TLB flush race
      mm/hugetlb_vmemmap: fix deadlock during PMD split
      mm/list_lru: fix potential infinite loop on xa node allocation failure
      mm/mm_init: verify zones for template-initialized pages
      mm/mm_init: factor out common struct page initialization
      mm/mm_init: simplify zone device page initialization
      mm/mm_init: factor out compound page initialization
      mm/hugetlb: drop boot-time HVO handling for gigantic folios
      mm/hugetlb: initialize all struct pages for bootmem hugepages
      mm/hugetlb: use common compound page initialization helper
      mm/mm_init: make __init_single_page() static
      mm/cma: centralize CMA pageblock initialization
      mm/cma: localize init_cma_pageblock() to cma.c
      mm/mm_init: move pageblock migratetype init to memmap helpers
      kmsan: encapsulate per-page metadata access
      mm/page_ext: fix client data alignment
      mm/page_ext: always use vmalloc for section page extensions
      mm/page_ext: use common allocation and initialization entry points
      mm/page_ext: allocate page extensions early for SPARSEMEM
      mm/page_ext: inline unchecked page extension lookup
      kmsan: fix metadata loss during HugeTLB struct page reinitialization
      mm/hugetlb_vmemmap: remove the vmemmap savings boot message
      mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
      mm/hugetlb_vmemmap: drop the redundant hstate argument
      mm/hugetlb_vmemmap: open-code free_vmemmap_page()
      mm/hugetlb_vmemmap: drop obsolete restore refcount warning
      mm/vmemmap-optimization: centralize the vmemmap optimization support check
      mm/memory-failure: fix races when handling free HugeTLB folios
      mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
      xen/grant-table: reject compound pages in xen_page_foreign
      mm/vmemmap-optimization: track optimization state in shared vmemmap pages
      mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
      mm/sparse-vmemmap: use page-table constructors for runtime tables
      mm/sparse-vmemmap: align page-table helpers with core MM
      mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
      mm/sparse-vmemmap: support PMD mappings spanning sections
      powerpc/mm: remove radix-specific vmemmap PMD overrides
      powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
      powerpc/mm: reuse generic HVO vmemmap population
      mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
      mm/hugetlb_vmemmap: rename vmemmap page list helpers
      mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
      mm/vmemmap-optimization: move folio vmemmap remapping helpers
      mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
      mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
      MAINTAINERS: add vmemmap optimization reviewers
      mm/hugetlb_vmemmap: disable HVO with KMSAN
      mm/vmemmap-optimization: remove the single replacement page assumption

Muhammad Mahdi Amirpour (1):
      selftests/mm: handle child status safely in khugepaged

Nguyen Ngoc Thang (1):
      mm/slub: don't let kmemleak report rcu sheaves

Nickolai Zeldovich (3):
      mempool: fix min_nr exceeding the elements array after concurrent resizes
      lib/test_xarray: check the offset of new root nodes
      xarray: initialise the offset of a new root node

Nico Pache (Red Hat) (1):
      mm/ksm: prevent zero-page remapping during ksmd-triggered THP splits

Nikolai Dokutovich (5):
      mm: document the vma parameter of clear_young_dirty_ptes
      selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
      selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
      selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
      percpu: add kernel-doc summary for pcpu_block_refresh_hint()

Nilay Vaish (2):
      mm/page_owner: fix double decrement of stack count on unpoison
      lib/test_hmm: fix alloc tag leak when splitting device-private folios

Nitin Gote (1):
      mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()

Oscar Alejandro Sánchez Lucero (3):
      mm/page_reporting: document @order parameter in page_reporting_notify_free()
      mm/folio_batch: document missing struct members
      mm/pagewalk: document missing struct members

Puranjay Mohan (1):
      mm/slab: Call call_rcu() directly from __kfree_rcu_sheaf() in any context

Qi Wu (1):
      mm: page_alloc: do not capture HIGHATOMIC pages

Qi Xi (1):
      mm/migrate: fix softlockup in do_pages_stat() with huge page arrays

Qi Zheng (4):
      x86: hugetlb: disable default CMA reservations on 32-bit kernel
      mm: gup: allow long-term pins of CMA-allocated HugeTLB folios
      mm: hugetlb: fix GFP mask propagation to CMA
      mm: hugetlb: allocate larger early CMA pages first

Qiliang Yuan (12):
      mm/ksm: align smart scan skips with the scan number
      docs/mm: ksm: describe how smart scan picks the scans to skip
      selftests/mm: fail KSM helpers on short reads and writes
      selftests/mm: move waiting for KSM full scans into a helper
      selftests/mm: cover merging KSM pages aged by smart scan
      mm/memory_hotplug: return early from try_online_node() for online nodes
      mm/shmem: remove truncated folios from the page cache in batches
      selftests/mm: track the modules run_vmtests.sh loads
      selftests/mm: load xfs before checking for it in run_vmtests.sh
      word-at-a-time: check the first byte in load_unaligned_zeropad()
      kasan/test: cover load_unaligned_zeropad()
      mm/filemap: clear page cache marks once when removing a folio

Qingshuang Fu (1):
      selftests/proc: include linux/mman.h for MREMAP_DONTUNMAP

Qinyun Tan (4):
      mm: list_lru: index per-memcg lists by memory CSS ID
      mm: list_lru: keep per-memcg lists with nokmem for NONSLAB-backed lrus
      mm: thp: restore SHRINKER_NONSLAB on the deferred split shrinker
      mm: zswap: mark the zswap shrinker SHRINKER_NONSLAB

Ridong Chen (12):
      mm/memcontrol: drop unused vmscan tracepoint include
      mm/vmscan: move vmscan tracepoints to a local header
      mm/vmscan: move struct scan_control to a dedicated header
      mm/vmscan: pass scan_control to the vmscan tracepoints
      mm/mglru: add tracepoint for scan_folios()
      mm/mglru: add lruvec_gen_size() helper
      mm/mglru: add tracepoint for aging
      mm/mglru: pass a seq range to lru_gen_add_folio()
      mm/mglru: deactivate anon folios into the oldest generation
      mm/mglru: rename the generation offset in lru_gen_folio_seq()
      mm/mglru: skip the flags cmpxchg when nothing changes
      mm/mglru: prefetch the previous folio in scan_folios()

Runli (1):
      mm/bpf: always flush memcg stats when explicitly requested

SJ Park (60):
      mm/damon/core: copy only installed probe in damon_split_region_at()
      mm/damon/core: add DAMOS_FILTER_TYPE_AGE_MS
      mm/damon/sysfs-schemes: support DAMOS_FILTER_TYPE_AGE_MS
      Docs/mm/damon/design: update for age_ms damos core filter type
      Docs/admin-guide/mm/damon/usage: update for age_ms damos core filter
      mm/damon/api: define DAMON_FILTER_TYPE_ACTIVE
      mm/damon/ops-common: implement DAMON_FILTER_TYPE_ACTIVE operation
      mm/damon/sysfs: support LRU-activeness based DAMON filter setup
      Docs/mm/damon/design: update for DAMON_FILTER_TYPE_ACTIVE
      MAINTAINERS: change DAMON SCM tree to mm/damon.git
      Docs/mm/damon/maintainer-profile: use damon.git for patch baselines
      Docs/mm/damon/maintainer-profile: drop 'SCM Trees' section
      Docs/mm/damon/maintainer-profile: update key cycle dates for damon.git
      mm/damon/api: introduce struct damon_report
      mm/damon/core: implement data attribute report queue
      mm/damon/core: introduce damon_submit_report()
      mm/damon/sysfs: add admin/reports/ directory
      mm/damon/sysfs: add reports/producers/ directory
      mm/damon/sysfs: add producers/nr_producers file
      mm/damon/sysfs: implement report producer directory
      mm/damon/sysfs: implement report producer type and state files
      Docs/mm/damon/design: update for report system
      Docs/admin-guide/mm/damon/usage: update for report producer sysfs
      Docs/ABI/damon: update for report producer sysfs files
      mm/damon/core: introduce DAMON_FILTER_TYPE_REPORT_MADE
      mm/damon/core: introduce damon_report_exist()
      mm/damon/paddr: support REPORT_MADE type probe filter
      mm/damon/sysfs: add filter_report_type file under probe filter directory
      mm/damon/sysfs: support REPORT_MADE type probe filter setup
      Docs/mm/damon/design: update for report_made probe filter type
      Docs/admin-guide/mm/damon/usage: update for REPORT_MADE probe filter
      Docs/ABI/damon: update for REPORT_MADE probe filter
      mm/damon/api: introduce user_report report type
      mm/damon/sysfs: add user_report support for report type input
      mm/damon/sysfs: implement report producer addr_{start,end} files
      mm/damon/sysfs: implement submit command for report producer
      selftests/damon/sysfs.sh: add basic tests for admin/reports/
      Docs/mm/damon/design: update for user report support
      Docs/admin-guide/mm/damon/usage: update for user_report report support
      Docs/ABI/damon: update for user_report report support
      mm/damon/sysfs: define damon_sysfs_cmd_name type and array
      mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
      mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
      mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
      mm/damon/Kconfig: update for features other than access monitoring
      mm/damon/Kconfig: clarify kunit scope of kunit configs
      mm/damon/vaddr: advance migration attempt in folio level for filter out
      mm/damon/vaddr: use damos->last_applied for migrate action
      mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
      mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
      selftests/damon/damos_apply_interval: remove unused variables
      selftests/damon: remove unused imports of sys and time modules
      mm/damon: update file intro comments to call DAMON just DAMON
      mm/damon/core: expose damon_has_probe_weights()
      mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
      mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
      mm/damon/core: apply damos core filter in __damos_valid_target()
      mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible
      mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
      mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()

Samridh (1):
      mm/shmem: avoid zeroing new folios twice with init_on_alloc=1

Sang-Heon Jeon (10):
      arch_numa: remove setup_node_data()
      mm: numa_memblks: remove local copy of numa_nodes_parsed
      arch_numa: remove redundant nodes_empty() check in numa_init()
      mm/slab: remove outdated comment in create_kmalloc_caches()
      mm/mempolicy: remove unused mpol_is_preferred_many()
      mm/memory: remove unused vmf_insert_mixed_mkwrite()
      mm/memory: remove the mkwrite argument from __vm_insert_mixed()
      mm/memory: merge __vm_insert_mixed() into vmf_insert_mixed()
      arch_numa: fix broken NUMA emulation with dummy_numa_init()
      mm/slub: copy only the requested size in kvrealloc()

Sarthak Sharma (1):
      tools/mm: add page_owner_filter to .gitignore

Sasha Levin (6):
      selftests/mm: skip split_huge_page_test without the split_huge_pages file
      selftests/mm: add CONFIG_DEBUG_FS to the config fragment
      selftests/proc: cast the PROCMAP_QUERY address through uintptr_t
      selftests/mm: fix pointer width warnings on 32-bit architectures
      selftests/mm: uffd-wp-mremap: keep the THP sizes in unsigned long
      kselftest: alloc_tag: use the ll64 types on powerpc64

Sergey Senozhatsky (39):
      zram: prefix backends printk-s
      zram: remove debugfs entry on init failure
      zram: reset writeback state in zram_reset_device()
      zram: move mark_slot_accessed() under existing slot lock sections
      zram: remove stale WARN_ON() from zram_read_page()
      zram: zstd: do not allocate empty C/D-dictionaries
      zram: lz4hc: pre-initialize dictionary stream in setup_params
      zram: lz4: use LZ4_decompress_safe_usingDict()
      zram: lz4hc: use LZ4_decompress_safe_usingDict()
      zram: zstd: do not use kvzalloc() for zstd allocations
      zram: split zcomp into separate R/W streams
      zram: introduce shared decompression streams
      zram: allocate bounce buffer for spanning objects
      zram: borrow idle decompression streams in exclusive mode
      zram: use a singleton compression context for recompression
      zram: drop stale comment in write_incompressible_page()
      zram: drop get_slot_handle() and set_slot_handle()
      zsmalloc: return handle from obj_allocated()
      zsmalloc: switch handle type to struct zs_handle
      zram: check mem_limit before allocating zsmalloc object
      zram: allocate zsmalloc object under slot lock
      zswap: do not free the entry if its pool is NULL
      zsmalloc: encode 1-based obj_idx so valid obj is never 0
      zsmalloc: embed struct zs_handle into zram and zswap entries
      zsmalloc: fold zs_obj_write() into zs_store()
      zsmalloc: populate new zspage outside class->lock in zs_store()
      zram: fix quadratic writeback bitmap search
      zsmalloc: free a zspage's pages in one batch
      zram: keep the hot statistics per CPU
      zram: do not modify cont sysfs store buffers
      zram: avoid rollback UAF in zcomp_cpu_up_prepare()
      zram: publish streams under lock in zcomp_cpu_up_prepare()
      zram: allocate comp only if it is supported
      zram: validate level before allocation in zstd_setup_params()
      zram: defer wb_ctl allocation in writeback_store()
      zram: remove out label in recompress_store()
      zram: create debugfs dir after register_blkdev() in zram_init()
      zram: respect 80-cols limit in zram_meta_alloc()
      zram: rename mark_idle() to mark_slots_idle()

Shakeel Butt (8):
      memcg: move memory.high enforcement out of try_charge_memcg()
      memcg: force charges from reclaim before trying the limits
      memcg: use high_work for kernel threads
      memcg: use high_work for remote charges
      memcg: simplify high limit handling after a charge
      memcg: warn when memory cgroup IDs run out
      memcg: add NMI stat deltas before marking the css updated
      memcg: make memcg_uncharge_kmem() NMI safe

Shardul Bankar (1):
      lib: xarray: free unused spare node in xas_create_range()

Shivank Garg (3):
      mm/page_ext: remove unused page_ext_iter_get()
      mm: remove unused clear_flush_young_ptes_notify()
      mm/memory: drop PROCESS_PAGES_NON_PREEMPT_BATCH

Shubhang Kaushik (Ampere) (2):
      mm/damon/ops-common: align MMU notifier range when clearing PTE young bit
      mm/vmalloc: reject overflowing vm_map_ram page counts

Siddharth Chintamaneni (2):
      mm: multi-gen LRU: use mem_cgroup_lruvec() in get_lruvec()
      mm: multi-gen LRU: remove get_lruvec()

Song Hu (1):
      mm/migrate: don't move memcg NR_FILE_PAGES for swapcache

Stian Halseth (1):
      fs/proc/task_mmu: fix lost maps entries above 2^63

Suhaas Joshi (1):
      mm/damon/core: use only installed probe in damon_merge_two_regions()

Suren Baghdasaryan (4):
      selftests/proc: use RSS in /proc/pid/smaps_rollup tearing tests
      alloc_tag: preserve the error when reserving a module tag area fails
      alloc_tag: do not leak module tag areas when removing them fails
      mm/show_mem: avoid unsafe locking when reporting allocation profiling

Suseendran Bhaskaran (1):
      mm/zswap: validate dlen and normalize comp_ret on compression success

T.J. Mercier (3):
      mm/vmscan: remove redundant !mem_cgroup_online() checks
      mm/mglru: stop rotating offlined memcgs to the old generation
      mm: workingset: compare shadow nodes node-wide without kmem accounting

TAKANO Mitsuhiro (1):
      docs: Name the memory hotplug online type configs that exist

Tal Zussman (20):
      mm: remove wait_on_page_writeback()
      mm: remove end_page_writeback()
      mm: remove clear_page_dirty_for_io()
      mm: remove attach_page_private() and detach_page_private()
      mm: remove find_get_page_flags()
      mm: remove find_lock_page()
      mm: remove read_cache_page_gfp()
      mm: remove thp_size() and thp_order()
      mm/migrate: warn on a writable migration entry with the uffd bit set
      mm/migrate_device: do not migrate a uffd-protected zero page
      mm: memcontrol: remove mod_memcg_page_state()
      mm: memcontrol: remove page_memcg_check()
      mm/userfaultfd: store the child's new uffd context in the wait queue entry
      userfaultfd: use anonymous memory for UFFDIO_ZEROPAGE on private file mappings
      userfaultfd: refuse UFFDIO_MOVE into a non-present huge destination PMD
      fs/proc/task_mmu: downgrade writable migration entries in PAGEMAP_SCAN write-protect
      fs/proc/task_mmu: write-protect device-private THPs in PAGEMAP_SCAN
      mm/huge_memory: build the moved huge zero PMD from the destination VMA
      mm/mremap: resolve uffd state when the context is dropped, not during the move
      mm/userfaultfd: check the hugetlb alignment of every VMA in the pre-scan

Tejun Heo (1):
      mm/vmscan: fix legacy memcg reclaim deadlock against filesystem freeze

Thadeu Lima de Souza Cascardo (1):
      mm: drop oom label in do_anonymous_page

Tiezhu Yang (1):
      mm/slub: Genericize x86-specific cmpxchg16b comment

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: fix __GFP_NOFAIL retry after mapping failure

Usama Arif (9):
      mm/migrate_device: avoid leaking folio references during THP splitting
      mm/migrate: preserve PG_dropbehind across folio migration
      mm: don't PTE-batch a swap-in of a folio with a hardware-poisoned page
      mm: zswap: use separate compression and decompression requests
      mm: zswap: use stack requests for synchronous decompression
      mm/shmem: bypass swap readahead for zswap
      fs/proc/task_mmu: read the PMD once in smaps_pmd_entry()
      fs/proc/task_mmu: don't read young/dirty from a non-present PMD in smaps
      fs/proc/task_mmu: account device-private PMDs as present in smaps

Vlastimil Babka (SUSE) (19):
      slab, kunit: pin test slabs by an extra allocation
      kasan, kunit: pin test slabs by an extra allocation
      mm, slab: refactor slab_min/max_order handling
      mm, slab: introduce slab_debug=N
      mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY
      mm, slab: make SLUB_TINY handling dynamic for sizing decisions
      mm, slab: convert CONFIG_SLUB_TINY checks to kmem_cache_debug()
      mm, slab: remove remaining compile-time checks for CONFIG_SLUB_TINY
      mm, slab: add slab_tiny boot param
      mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects
      mm, page_alloc: use ac.highest_zoneidx in bulk alloc watermark check
      mm, page_alloc: honour defrag_mode in the bulk allocation
      mm, page_alloc: honour PF_MEMALLOC_PIN in alloc_contig_frozen_pages()
      mm/slab: drop __GFP_NOFAIL when refilling sheaves
      mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
      mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()
      Merge branch 'page_alloc/for-7.5/defrag_mode' into page_alloc/for-next
      Merge branch 'page_alloc/for-7.5/refcount-release' into page_alloc/for-next
      Merge branch 'page_alloc/for-7.5/ai-hotfixes' into page_alloc/for-next

Wake Liu (1):
      selftests/memfd: rename local union semun to avoid bionic clash

Wandun Chen (1):
      mm/migrate: improve mlock tracking for PTE-mapped large folios

Warren Xiong (2):
      selftests/mm: check mprotect return values in soft-dirty test
      selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions

Wei Yang (1):
      mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()

Weilin Tong (4):
      tools/mm/thpmaps: fix partial THP anon/file accounting
      tools/mm/thpmaps: fix missing order-1 file THP statistics
      tools/mm/thpmaps: fix missing mapping names
      tools/mm/thpmaps: handle carriage returns and non-UTF-8 filenames

Wen Jiang (6):
      arm64/mm: add vmap_pte_set_huge() and vmap_pte_clear_huge()
      powerpc/8xx: add vmap_pte_set_huge()
      mm/vmalloc: use vmap_pte_set_huge()/vmap_pte_clear_huge() for PTE-level block mappings
      arm64/hugetlb: drop the init_mm special case in clear_flush()
      mm/vmalloc: extract vmap_set_ptes() to consolidate PTE mapping logic
      mm/vmalloc: extract vm_shift() to consolidate mapping shift selection

Xionggui Chen (1):
      selftests/mm: handle implicit read permissions in madv_populate

Xu Rao (1):
      zram: avoid duplicate slots in batched writeback

Xu Xin (vivo) (5):
      mm/ksm: extract helper functions for scan cycle cleanup
      mm/ksm: add initialization helpers for scan_get_next_rmap_item()
      mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
      selftests/mm: fix false-positive and racy KSM fork test
      selftests/mm: verify ksm_zero_pages is not inherited on fork

Xuewen Wang (5):
      tools/mm: slabinfo: fix inverted numeric sorting
      tools/mm: slabinfo: preserve the average partial object count
      mm: shrinker: stop counting when the seq buffer overflows
      tools/mm: page-types: flush pending idle bitmap bits after walking
      lib/test_vmalloc: check vrealloc page counts and data ranges

Xueyuan Chen (3):
      mm/zsmalloc: remove CONFIG_ZSMALLOC_STAT
      mm/vmpressure: exclude costly-order reclaim from socket pressure accounting
      mm/memcontrol: expose anon and file reclaim statistics in memory.stat

Ye Liu (2):
      mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
      mm/vmalloc: reject NULL pages in remap_vmalloc_range_partial

Yeoreum Yun (14):
      mm: khugepaged: ignore MADV_HUGEPAGE for shadow stacks
      mm: gup: clarify a reason to check pte/pmd in gup_fast_pte_range()
      mm: gup: move gup_must_unshare() and INTERNAL_GUP_FLAGS to gup.c
      mm: gup: introduce gup_pages_not_requiring_unshare()
      mm: gup: batch PTE-mapped large folios in gup_fast_pte_range()
      LoongArch: KVM: Don't pass stack copies of pXd to pXd_offset()
      RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
      RISC-V: mm: use proper set_pXd() for generic compile-time folded pgtable in vmalloc_fault()
      mm/pgtable: redefine PGTABLE_LEVEL enum with ascending order from PGD
      x86/mm: Use pgtable_level enum in effective_prot_pXd()
      x86/mm: Carve out the generic compile-time folded pgtable case in effective_prot()
      kselftest: mm: rename read_pmd_pagesize() to pmd_psize()
      kselftest: mm: remove HPAGE_SIZE and HPAGE_SHIFT macro
      kselftest: mm: introduce size_to_shift() helper

Yifan Feng (3):
      tmpfs: reset the memory policy on remount with mpol=default
      tmpfs: escape the space in the mpol mount option
      tools/mm/page_owner_sort: fix slab allocator labelling

Yili Zhang (1):
      mm: hugetlb_vmemmap: fix OOM during head page allocation

Yosry Ahmed (3):
      mm: zswap: rename mem_cgroup_zswap_writeback_enabled()
      mm: zswap: add folio_memcg_zswap_writeback_enabled()
      mm: zswap: avoid OOM kills during zswap writeback

Youngjun Park (3):
      mm, swap: only allow swapped-out slots into the swap cache
      mm, swap: give hibernation swap slots their own swap table entry type
      mm, swap: drop the swap cache guard and reclaim in swap_free_hibernation_slot()

Yuan-Hao Hsu (1):
      mm: internal: introduce FPB_LOCKLESS for folio_pte_batch_flags()

Yuanhe Shu (1):
      mm/highmem: refuse to copy hwpoisoned folios in the !copy_mc fallbacks

Zelin Deng (1):
      mm: vmscan: fix inverted free page check in allow_direct_reclaim()

Zenghui Yu (Huawei) (2):
      selftests/mm: skip collapse_compound_extreme() on THP allocation failure
      mm/page_alloc: remove unneeded forward declaration of __free_pages_ok()

Zhang Chujun (1):
      selftests/memfd: close fd in sysctl helpers

Zhao Gongyi (1):
      mm/readahead: read folio order limits under the invalidate lock

Zhengchuan Liang (1):
      mm/hugetlb: stop hashing address_space pointers for fault mutexes

Zhenwen Liang (1):
      mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load

Zhu Jun (2):
      tools/mm: Preserve the final page owner record at EOF
      tools/mm: Report page_owner_sort output errors

Zi Yan (1):
      mm/page_alloc: more checks for alloc_contig_frozen_range() with __GFP_COMP

Ziheng Wei (1):
      lib/test_hmm: hold devmem_lock in dmirror_fops_release()

zhangchujun (2):
      mm: page_owner: use %u to print the stack depot handle
      selftests/cgroup: test_zswap: check malloc() return value

zhaozhengzhuo (1):
      Docs/mm: fix stale split page table lock references

 .mailmap                                           |   78 +-
 CREDITS                                            |    5 +
 Documentation/ABI/testing/sysfs-kernel-mm-damon    |   50 +
 Documentation/admin-guide/blockdev/zram.rst        |    4 +-
 Documentation/admin-guide/cgroup-v2.rst            |   20 +-
 Documentation/admin-guide/kernel-parameters.txt    |   14 +-
 Documentation/admin-guide/mm/damon/lru_sort.rst    |  104 +-
 Documentation/admin-guide/mm/damon/reclaim.rst     |   51 +-
 Documentation/admin-guide/mm/damon/start.rst       |   18 +-
 Documentation/admin-guide/mm/damon/stat.rst        |   14 +-
 Documentation/admin-guide/mm/damon/usage.rst       |   95 +-
 Documentation/admin-guide/mm/hugetlbpage.rst       |    5 +-
 Documentation/admin-guide/mm/ksm.rst               |   10 +-
 Documentation/admin-guide/mm/memory-hotplug.rst    |    2 +-
 Documentation/admin-guide/mm/multigen_lru.rst      |   23 +-
 Documentation/admin-guide/mm/pagemap.rst           |    4 +-
 Documentation/admin-guide/mm/slab.rst              |   20 +-
 Documentation/admin-guide/mm/transhuge.rst         |    8 +-
 Documentation/admin-guide/mm/userfaultfd.rst       |   98 +-
 Documentation/core-api/memory-allocation.rst       |    2 +-
 Documentation/dev-tools/kmsan.rst                  |    8 +-
 Documentation/driver-api/cxl/linux/early-boot.rst  |   15 +-
 .../driver-api/cxl/linux/memory-hotplug.rst        |    2 +-
 Documentation/driver-api/cxl/linux/overview.rst    |    2 +-
 Documentation/filesystems/proc.rst                 |    4 +-
 Documentation/mm/allocation-profiling.rst          |   73 +
 Documentation/mm/damon/api.rst                     |    2 +-
 Documentation/mm/damon/design.rst                  |  171 +-
 Documentation/mm/damon/maintainer-profile.rst      |   59 +-
 .../damon/monitoring_intervals_tuning_example.rst  |   28 +-
 Documentation/mm/hugetlbfs_reserv.rst              |   30 +-
 Documentation/mm/ksm.rst                           |   16 +
 Documentation/mm/multigen_lru.rst                  |    4 +-
 Documentation/mm/page_owner.rst                    |   18 +
 Documentation/mm/page_tables.rst                   |   84 +-
 Documentation/mm/process_addrs.rst                 |   10 +-
 Documentation/mm/split_page_table_lock.rst         |    4 +-
 Documentation/mm/vmemmap_dedup.rst                 |    3 +-
 Documentation/mm/zsmalloc.rst                      |   26 +-
 Documentation/translations/zh_CN/mm/zsmalloc.rst   |    2 +-
 MAINTAINERS                                        |   76 +-
 arch/arm/include/asm/page-nommu.h                  |    4 +-
 arch/arm/include/asm/pgtable-2level-types.h        |   20 +-
 arch/arm/include/asm/pgtable.h                     |    2 -
 arch/arm/include/asm/word-at-a-time.h              |    5 +
 arch/arm64/include/asm/pgtable.h                   |   29 +-
 arch/arm64/include/asm/vmalloc.h                   |   12 +-
 arch/arm64/include/asm/word-at-a-time.h            |    4 +
 arch/arm64/mm/hugetlbpage.c                        |    5 +-
 arch/arm64/mm/mmu.c                                |   32 +-
 arch/loongarch/include/asm/pgalloc.h               |   48 -
 arch/loongarch/include/asm/pgtable.h               |    3 +-
 arch/loongarch/kvm/mmu.c                           |   20 +-
 arch/loongarch/mm/init.c                           |    7 +-
 arch/m68k/include/asm/mcf_pgalloc.h                |    5 +-
 arch/m68k/include/asm/mcf_pgtable.h                |   20 +-
 arch/m68k/include/asm/page.h                       |    2 +-
 arch/m68k/include/asm/sun3_pgtable.h               |   23 +-
 arch/m68k/mm/motorola.c                            |    2 +-
 arch/mips/include/asm/pgalloc.h                    |   40 -
 arch/mips/include/asm/pgtable.h                    |    2 +
 arch/mips/include/asm/r4kcache.h                   |    2 +-
 arch/mips/include/asm/unroll.h                     |    2 +-
 arch/openrisc/include/asm/pgtable.h                |    3 -
 arch/parisc/include/asm/pgalloc.h                  |   17 -
 arch/powerpc/include/asm/book3s/64/radix.h         |   12 -
 arch/powerpc/include/asm/nohash/32/pte-8xx.h       |    4 +
 arch/powerpc/include/asm/word-at-a-time.h          |    4 +
 arch/powerpc/kvm/book3s_64_vio.c                   |    6 +-
 arch/powerpc/kvm/book3s_hv_uvmem.c                 |   10 +-
 arch/powerpc/mm/book3s64/mmu_context.c             |    1 -
 arch/powerpc/mm/book3s64/pgtable.c                 |    1 -
 arch/powerpc/mm/book3s64/radix_pgtable.c           |  173 +-
 arch/powerpc/mm/init_64.c                          |    2 +
 arch/powerpc/mm/mem.c                              |    5 +-
 arch/powerpc/mm/nohash/8xx.c                       |   29 +
 arch/powerpc/mm/pgtable-frag.c                     |    2 -
 arch/powerpc/platforms/cell/spufs/file.c           |    3 +-
 arch/riscv/include/asm/word-at-a-time.h            |    4 +
 arch/riscv/kvm/mmu.c                               |   20 +-
 arch/riscv/mm/fault.c                              |   52 +-
 arch/riscv/mm/init.c                               |    6 +-
 arch/s390/configs/debug_defconfig                  |    1 -
 arch/s390/configs/defconfig                        |    1 -
 arch/s390/include/asm/pgalloc.h                    |    4 -
 arch/s390/include/asm/tlb.h                        |    5 +-
 arch/s390/include/asm/word-at-a-time.h             |    4 +
 arch/s390/mm/init.c                                |    5 +-
 arch/s390/mm/pgalloc.c                             |    4 +-
 arch/sh/mm/pgtable.c                               |    2 +-
 arch/sparc/mm/init_64.c                            |    1 -
 arch/x86/include/asm/pgtable.h                     |   14 +
 arch/x86/include/asm/word-at-a-time.h              |    4 +
 arch/x86/kernel/cpu/common.c                       |    2 +-
 arch/x86/kernel/cpu/sgx/virt.c                     |   15 +-
 arch/x86/kernel/machine_kexec_64.c                 |    2 +-
 arch/x86/kernel/tboot.c                            |    2 +-
 arch/x86/mm/dump_pagetables.c                      |   18 +-
 arch/x86/mm/hugetlbpage.c                          |    2 +-
 arch/x86/mm/init.c                                 |    2 +-
 arch/x86/mm/init_64.c                              |    5 +-
 arch/x86/mm/pat/set_memory.c                       |   16 +-
 arch/x86/mm/pgtable.c                              |    5 +-
 crypto/acompress.c                                 |   18 +-
 drivers/block/zram/backend_842.c                   |    6 +-
 drivers/block/zram/backend_deflate.c               |   98 +-
 drivers/block/zram/backend_lz4.c                   |   89 +-
 drivers/block/zram/backend_lz4hc.c                 |  107 +-
 drivers/block/zram/backend_lzo.c                   |    6 +-
 drivers/block/zram/backend_lzorle.c                |    6 +-
 drivers/block/zram/backend_zstd.c                  |  153 +-
 drivers/block/zram/zcomp.c                         |  371 +++-
 drivers/block/zram/zcomp.h                         |   53 +-
 drivers/block/zram/zram_drv.c                      |  426 +++--
 drivers/block/zram/zram_drv.h                      |   38 +-
 drivers/firmware/efi/efi.c                         |    2 +-
 drivers/gpu/drm/ci/arm.config                      |    2 +-
 drivers/gpu/drm/ci/arm64.config                    |    2 +-
 drivers/gpu/drm/ci/x86_64.config                   |    2 +-
 drivers/gpu/drm/i915/gem/i915_gem_mman.c           |    4 +-
 drivers/hv/mshv_vtl_main.c                         |   14 +-
 drivers/misc/bcm-vk/bcm_vk_dev.c                   |   20 +-
 drivers/misc/vmw_balloon.c                         |    4 +
 drivers/net/ethernet/myricom/myri10ge/myri10ge.c   |   23 +-
 drivers/net/wireless/ath/ath10k/core.c             |    2 +-
 drivers/ptp/ptp_vmclock.c                          |   19 +-
 drivers/soc/aspeed/aspeed-lpc-ctrl.c               |   20 +-
 drivers/soc/aspeed/aspeed-p2a-ctrl.c               |   22 +-
 drivers/soc/qcom/rmtfs_mem.c                       |   22 +-
 drivers/tee/tee_shm.c                              |   14 +-
 drivers/vhost/vdpa.c                               |   23 +-
 drivers/xen/privcmd.c                              |   11 +-
 drivers/xen/xenbus/xenbus_dev_backend.c            |   14 +-
 drivers/xen/xenfs/xenstored.c                      |   14 +-
 fs/Kconfig                                         |    1 +
 fs/btrfs/compression.c                             |    1 +
 fs/coda/file.c                                     |   14 +-
 fs/coredump.c                                      |   16 +-
 fs/erofs/zdata.c                                   |    3 +-
 fs/hugetlbfs/inode.c                               |   85 +-
 fs/proc/task_mmu.c                                 |  194 ++-
 fs/proc/task_nommu.c                               |    4 +-
 fs/super.c                                         |    7 +
 fs/udf/file.c                                      |    8 +-
 include/asm-generic/codetag.lds.h                  |   14 +-
 include/asm-generic/pgalloc.h                      |   41 +-
 include/asm-generic/pgtable-nop4d.h                |   53 +-
 include/asm-generic/pgtable-nopmd.h                |   54 +-
 include/asm-generic/pgtable-nopud.h                |   54 +-
 include/asm-generic/tlb.h                          |    7 +-
 include/linux/alloc_tag.h                          |  126 +-
 include/linux/cma.h                                |    5 +-
 include/linux/codetag.h                            |    5 +-
 include/linux/damon.h                              |   67 +-
 include/linux/folio_batch.h                        |    5 +
 include/linux/fs/super.h                           |    1 +
 include/linux/highmem.h                            |    6 +
 include/linux/huge_mm.h                            |    8 +-
 include/linux/hugetlb.h                            |   46 +-
 include/linux/hugetlb_cgroup.h                     |   30 +-
 include/linux/kmsan.h                              |    2 +
 include/linux/ksm.h                                |   43 +-
 include/linux/leafops.h                            |   62 +
 include/linux/memcontrol.h                         |  170 +-
 include/linux/memory_hotplug.h                     |    8 +-
 include/linux/mempolicy.h                          |   15 +-
 include/linux/mempool.h                            |    7 +-
 include/linux/memremap.h                           |    6 +
 include/linux/mm.h                                 |  349 ++--
 include/linux/mm_inline.h                          |  468 +++--
 include/linux/mm_types.h                           |   32 +-
 include/linux/mmap_lock.h                          |   42 +-
 include/linux/mmu_notifier.h                       |   19 +-
 include/linux/mmzone.h                             |  212 ++-
 include/linux/oom.h                                |   55 +-
 include/linux/page-flags.h                         |   15 +-
 include/linux/page_ext.h                           |   72 +-
 include/linux/pagemap.h                            |   51 +-
 include/linux/pagewalk.h                           |   14 +-
 include/linux/pgtable.h                            |  100 +-
 include/linux/rculist_nulls.h                      |   36 +-
 include/linux/rmap.h                               |   24 +-
 include/linux/sched/mm.h                           |    8 +-
 include/linux/shmem_fs.h                           |   11 +
 include/linux/slab.h                               |   17 +-
 include/linux/swap_ops.h                           |   10 +
 include/linux/userfaultfd_k.h                      |   57 +-
 include/linux/vmemmap-optimization.h               |   89 +-
 include/linux/vmstat.h                             |    8 +-
 include/linux/writeback.h                          |    2 +-
 include/linux/zsmalloc.h                           |   36 +-
 include/linux/zswap.h                              |    6 +
 include/trace/events/alloc_tag.h                   |  122 ++
 include/trace/events/mmflags.h                     |    9 +-
 include/uapi/linux/alloc_tag.h                     |   37 +-
 include/xen/grant_table.h                          |    2 +-
 ipc/shm.c                                          |    2 +
 kernel/bounds.c                                    |    2 +-
 kernel/events/core.c                               |   26 +-
 kernel/events/uprobes.c                            |   12 +-
 kernel/fork.c                                      |    2 +-
 lib/Kconfig.kasan                                  |    2 +-
 lib/Kconfig.kmsan                                  |    1 +
 lib/test_hmm.c                                     |   52 +-
 lib/test_maple_tree.c                              |   13 +
 lib/test_vmalloc.c                                 |  104 +-
 lib/test_xarray.c                                  |   64 +
 lib/tests/slub_kunit.c                             |   36 +-
 lib/xarray.c                                       |   13 +-
 mm/Kconfig                                         |   38 +-
 mm/Kconfig.debug                                   |    2 +-
 mm/Makefile                                        |    3 +
 mm/alloc_tag.c                                     |  282 +++-
 mm/arch_numa.c                                     |   28 +-
 mm/backing-dev.c                                   |    3 +-
 mm/balloon.c                                       |    5 +
 mm/bpf_memcontrol.c                                |    5 +-
 mm/cma.c                                           |  333 ++--
 mm/compaction.c                                    |   43 +-
 mm/damon/Kconfig                                   |   43 +-
 mm/damon/core.c                                    |  240 ++-
 mm/damon/ops-common.c                              |   39 +-
 mm/damon/ops-common.h                              |    2 +-
 mm/damon/paddr.c                                   |   32 +-
 mm/damon/reclaim.c                                 |   32 +-
 mm/damon/stat.c                                    |    5 +-
 mm/damon/sysfs-schemes.c                           |   24 +-
 mm/damon/sysfs.c                                   |  511 +++++-
 mm/damon/tests/.kunitconfig                        |    4 +
 mm/damon/tests/core-kunit.h                        |  482 +++---
 mm/damon/tests/paddr-kunit.h                       |   56 +
 mm/damon/tests/sysfs-kunit.h                       |    2 +-
 mm/damon/tests/vaddr-kunit.h                       |    2 +-
 mm/damon/vaddr.c                                   |   47 +-
 mm/debug.c                                         |    4 +-
 mm/early_ioremap.c                                 |    2 +-
 mm/execmem.c                                       |   18 +-
 mm/filemap.c                                       |  120 +-
 mm/folio-compat.c                                  |   18 -
 mm/folio.c                                         |  205 +--
 mm/gup.c                                           |  283 +++-
 mm/hmm.c                                           |   25 +-
 mm/huge_memory.c                                   |  278 +--
 mm/hugetlb.c                                       | 1135 ++++++++-----
 mm/hugetlb_cgroup.c                                |  100 +-
 mm/hugetlb_cma.c                                   |   10 +-
 mm/hugetlb_internal.h                              |   24 +
 mm/hugetlb_sysfs.c                                 |    2 +-
 mm/hugetlb_vmemmap.c                               |  591 +------
 mm/hugetlb_vmemmap.h                               |   59 +-
 mm/hwpoison-inject.c                               |    1 +
 mm/init-mm.c                                       |    2 +-
 mm/internal.h                                      |  155 +-
 mm/kasan/kasan_test_c.c                            |   49 +-
 mm/kfence/core.c                                   |   15 +-
 mm/khugepaged.c                                    |  351 ++--
 mm/kmemleak.c                                      |  125 +-
 mm/kmsan/shadow.c                                  |  199 ++-
 mm/ksm.c                                           |  361 ++--
 mm/list_lru.c                                      |   75 +-
 mm/maccess.c                                       |    9 +
 mm/madvise.c                                       |  146 +-
 mm/memblock.c                                      |   12 +-
 mm/memcontrol.c                                    |  515 +++---
 mm/memfd.c                                         |   25 +-
 mm/memory-failure.c                                |   88 +-
 mm/memory-failure.h                                |   36 +
 mm/memory-tiers.c                                  |    6 +-
 mm/memory.c                                        |  385 +++--
 mm/memory_hotplug.c                                |   92 +-
 mm/mempolicy.c                                     |  192 ++-
 mm/mempool.c                                       |   27 +-
 mm/memremap.c                                      |   21 +-
 mm/migrate.c                                       |  158 +-
 mm/migrate_device.c                                |  184 +-
 mm/mlock.c                                         |   29 +-
 mm/mm_init.c                                       |  299 ++--
 mm/mm_init.h                                       |   13 +-
 mm/mmap.c                                          |   13 +-
 mm/mmap_lock.c                                     |   12 +-
 mm/mmu_gather.c                                    |   16 +-
 mm/mmu_notifier.c                                  |    4 +-
 mm/mprotect.c                                      |   63 +-
 mm/mremap.c                                        |  127 +-
 mm/msync.c                                         |    4 +-
 mm/nommu.c                                         |    1 +
 mm/numa_emulation.c                                |    1 +
 mm/numa_memblks.c                                  |    5 +-
 mm/oom_kill.c                                      |    8 +-
 mm/page-writeback.c                                |   21 +-
 mm/page_alloc.c                                    |  231 ++-
 mm/page_alloc.h                                    |   32 +
 mm/page_ext.c                                      |  221 +--
 mm/page_io.c                                       |  100 +-
 mm/page_owner.c                                    |   21 +-
 mm/page_reporting.h                                |    1 +
 mm/page_vma_mapped.c                               |    6 +-
 mm/pagewalk.c                                      |    2 +-
 mm/percpu.c                                        |  143 +-
 mm/readahead.c                                     |   20 +-
 mm/rmap.c                                          |   50 +-
 mm/secretmem.c                                     |   34 +-
 mm/shmem.c                                         |  313 +++-
 mm/show_mem.c                                      |   35 +-
 mm/shrinker.c                                      |    2 +-
 mm/shrinker_debug.c                                |    5 +
 mm/slab.h                                          |   47 +-
 mm/slab_common.c                                   |   80 +-
 mm/slub.c                                          |  628 ++++---
 mm/sparse-vmemmap.c                                |  391 ++---
 mm/sparse.c                                        |    6 +-
 mm/swap.h                                          |   32 +-
 mm/swap_state.c                                    |   13 +-
 mm/swap_table.h                                    |   14 +
 mm/swapfile.c                                      |   37 +-
 mm/tests/vmstat_kunit.c                            |  157 ++
 include/trace/events/vmscan.h => mm/trace_vmscan.h |  198 ++-
 mm/truncate.c                                      |   12 +-
 mm/userfaultfd.c                                   |  223 +--
 mm/util.c                                          |   12 +-
 mm/vma.c                                           |   75 +-
 mm/vma.h                                           |    9 +-
 mm/vma_exec.c                                      |   32 +-
 mm/vmalloc.c                                       |  308 +++-
 mm/vmemmap-optimization.c                          |  560 ++++++
 mm/vmpressure.c                                    |   18 +-
 mm/vmscan.c                                        | 1779 ++++++++++++--------
 mm/vmscan.h                                        |  138 ++
 mm/workingset.c                                    |   58 +-
 mm/zsmalloc.c                                      |  373 ++--
 mm/zswap.c                                         |  305 ++--
 security/apparmor/lsm.c                            |    2 +-
 security/integrity/ima/ima_main.c                  |    2 +-
 security/ipe/hooks.c                               |    2 +-
 tools/mm/.gitignore                                |    2 +
 tools/mm/Makefile                                  |    2 +
 tools/mm/memory-failure/hwpoison-panic.c           |  359 ++++
 tools/mm/page-types.c                              |   38 +-
 tools/mm/page_owner_sort.c                         |   11 +-
 tools/mm/slabinfo.c                                |    9 +-
 tools/mm/thpmaps                                   |   13 +-
 tools/testing/memblock/internal.h                  |   10 +
 tools/testing/memblock/linux/mutex.h               |    2 +-
 .../selftests/alloc_tag/allocinfo_ioctl_test.c     |  115 +-
 tools/testing/selftests/cgroup/test_memcontrol.c   |   20 +-
 tools/testing/selftests/cgroup/test_zswap.c        |    2 +
 .../selftests/cpu-hotplug/cpu-on-off-test.sh       |    2 +-
 .../selftests/damon/damos_apply_interval.py        |    2 -
 tools/testing/selftests/damon/sysfs.py             |   12 +-
 tools/testing/selftests/damon/sysfs.sh             |   52 +
 .../selftests/damon/sysfs_memcg_path_leak.sh       |    8 +-
 .../selftests/damon/sysfs_no_op_commit_break.py    |    1 -
 .../sysfs_update_schemes_tried_regions_hang.py     |    1 -
 tools/testing/selftests/memfd/memfd_test.c         |   16 +-
 .../selftests/memory-hotplug/mem-on-off-test.sh    |    2 +-
 tools/testing/selftests/mm/Makefile                |    2 +
 tools/testing/selftests/mm/config                  |    1 +
 tools/testing/selftests/mm/cow.c                   |    2 +-
 tools/testing/selftests/mm/folio_split_race_test.c |    2 +-
 tools/testing/selftests/mm/guard-regions.c         |   10 +-
 tools/testing/selftests/mm/hmm-tests.c             |   26 +-
 tools/testing/selftests/mm/hugetlb-mremap.c        |   69 +-
 tools/testing/selftests/mm/khugepaged.c            |   89 +-
 tools/testing/selftests/mm/khugepaged_race.c       |    2 +-
 tools/testing/selftests/mm/khugepaged_sync_check.c |    2 +-
 .../testing/selftests/mm/ksft_madv_cold_pageout.sh |    4 +
 tools/testing/selftests/mm/ksm_functional_tests.c  |  138 +-
 tools/testing/selftests/mm/ksm_tests.c             |   16 +-
 tools/testing/selftests/mm/madv_cold_pageout.c     |  971 +++++++++++
 tools/testing/selftests/mm/madv_populate.c         |    5 +
 tools/testing/selftests/mm/map_fixed_noreplace.c   |    8 +
 tools/testing/selftests/mm/memory-failure.c        |  128 +-
 tools/testing/selftests/mm/migration.c             |    8 +-
 tools/testing/selftests/mm/mkdirty.c               |   12 +-
 tools/testing/selftests/mm/mlock2-tests.c          |  248 ++-
 tools/testing/selftests/mm/mremap_test.c           |   64 +-
 tools/testing/selftests/mm/pagemap_ioctl.c         |   63 +-
 tools/testing/selftests/mm/prctl_thp_disable.c     |    4 +-
 tools/testing/selftests/mm/process_madv.c          |    2 +-
 tools/testing/selftests/mm/protection_keys.c       |   20 +-
 tools/testing/selftests/mm/run_vmtests.sh          |   42 +-
 tools/testing/selftests/mm/soft-dirty.c            |    8 +-
 tools/testing/selftests/mm/split_huge_page_test.c  |    5 +-
 tools/testing/selftests/mm/transhuge-stress.c      |   25 +-
 tools/testing/selftests/mm/uffd-common.c           |   55 +-
 tools/testing/selftests/mm/uffd-unit-tests.c       |  423 ++++-
 tools/testing/selftests/mm/uffd-wp-mremap.c        |   19 +-
 tools/testing/selftests/mm/vm_util.c               |  205 ++-
 tools/testing/selftests/mm/vm_util.h               |   48 +-
 .../powerpc/primitives/linux/instrumented.h        |    3 +
 tools/testing/selftests/proc/proc-maps-race.c      |   89 +-
 tools/testing/vma/include/dup.h                    |  118 +-
 tools/testing/vma/include/stubs.h                  |   11 +-
 393 files changed, 17542 insertions(+), 8817 deletions(-)
 create mode 100644 include/trace/events/alloc_tag.h
 create mode 100644 mm/damon/tests/paddr-kunit.h
 create mode 100644 mm/memory-failure.h
 create mode 100644 mm/tests/vmstat_kunit.c
 rename include/trace/events/vmscan.h => mm/trace_vmscan.h (75%)
 create mode 100644 mm/vmemmap-optimization.c
 create mode 100644 mm/vmscan.h
 create mode 100644 tools/mm/memory-failure/hwpoison-panic.c
 create mode 100755 tools/testing/selftests/mm/ksft_madv_cold_pageout.sh
 create mode 100644 tools/testing/selftests/mm/madv_cold_pageout.c
 create mode 100644 tools/testing/selftests/powerpc/primitives/linux/instrumented.h

