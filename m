Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3821E606A337
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nA6QLn4/
Received: by kanga.kvack.org (Postfix)
	id DB9D36B05B0; Mon, 21 Dec 2026 22:17:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6AB06B05B1; Mon, 21 Dec 2026 22:17:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C80456B05B2; Mon, 21 Dec 2026 22:17:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B7556B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:00 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9B695801A4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:16:59 +0000 (UTC)
X-FDA: 85570157358.22.2B15C25
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id D3E5B40002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:16:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="nA6QLn4/";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909418;
	b=NIgAoURsPApTwfkEIzrmUPondMFKG6ecfGQwOJ/VJF/KqRa1WRyTJUBqS0HkYyFcLij1Xw
	rm5THLoWPBozWMGKLWBTEYkwWpf+rR36UmbQPIUmAMw2+bRl3SpD/4aZ1ZQhaMXg3FstHz
	E9kjPfWI2ru4cs2u2MxbzgSn5kQ5E+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=RsSqe4Ir+mCRWDUcEqDTMdNQqZs5RSpFYGNK9xx7K10=;
	b=39OVqWcV6ByXu2S82U6Gx8MUd23HSjZegTbEfzoc75z65kaDfmIffJ5Lo14FsOmBNs7d7M
	mPBxk/r9wV2YSskq/PXz4xWhZ+Qk+XzEb21aVKlBFJdrolzIdIPJ2a9NkumSz+2iJFdqoF
	pBJCD1oxtfn3iwHt7AYRE88RTatRRvc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="nA6QLn4/";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=RsSqe4Ir+mCRWDUcEqDTMdNQqZs5RSpFYGNK9xx7K10=; b=nA6QLn4/YCfG4r/KGL9VlmE7mL
	3hAos4Cs/5cbEJPBD2CUaYRmkVyMQk9VXUTVt9POPv963Af+ILhMU7/LhlpRxjoKmyuzrNAOvoUC+
	FXwXoyYVn9C46JQceRV8ZEiKXSB7G5kVZ7/0MuLrUFPJlsp0DS6kXHgrh/OXOaz+dTFX3Ev9tn58Y
	iCEgbVAHIJkNLlx9tGiS7DE19Vm+UucAeYeqfHVqH4LDVAUzOTtQX2GI20TGtvM8qBrX7ETvNXiFP
	vFCK1kaTGTbD3MWdZ39dWXf5T65LhX0VA958s0qgSKhqMEOpOTixgkhnuf61oJqXrRPs1EcVAZkLD
	jvGsWing==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqMy-00000009YGs-0Uh8;
	Tue, 22 Dec 2026 03:16:56 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 00/45] maple_tree: bug fixes, test hardening, and lookup fast paths
Date: Mon, 21 Dec 2026 22:15:52 -0500
Message-ID: <20261222031645.121343-1-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5iyk4howxakkebwtc34jn6c8f1orxph7
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D3E5B40002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797909417-541091
X-HE-Meta: U2FsdGVkX18ZzJ5Ye0CMA2Rel/g70M33XfHKWiLvIn1q2ui5Q4k8x/Wva1+T7cQhs2n41EMDyhr6aGRLdzuyaccn5orU8rIw31cVutAE3Yq/6xVXMe2fO/r/2cYZr/Sw8Bz8aRYpzYUrNv+JOuhv8LB33OLXK4lBXQ7qt4a38EG+vWuQfAsCYPrArvWEf0E7SqMzt0N0Fe4M+KTaN+nUW0f3GCDahShALmB2Zo5m8sn45X2uNtEex5yFHabHAcc6w166f+5FRyD+CS8HacqWxqwvN/aCgMfrUUXiUSfikntp6SuxzsMyQ3LIh4fj/xK4Pbn4K70ZtIz5xJB+gAH0+gqqWr6cLnrBzXnljPx3LuYISXW0YNg8s4NgXUeSouyXbRCvNyfdpz7gHp1qdvUG3etAAkYHD1JY8CYw4vMUFyo/3U0actLWvRK1ZeN5Yvofsj9rKdWGJ7YWcaXfTBAe/tUH//221okmO6R09BQFBzDHw5Af/AKhhIa9iqot+0VZuYmEpmXed+RBNGnztVBl1y1K5zRFZoAQCycPzVq2MrGu61AtEcxKs2mg5jAjCEwGIjBjExCmPsvs3pC7ta8VFMbqsMHjg70k5rt5mm419l/xn/ArLhayVa1dMPg+uFM7h+mLVW03Dje4gzA4bNW5fzRbkcqV6VOUrhXH2QW82WuuESVBhyygfhPCQH7uw1p6KkWlR+haJQEj6A9ZrCbyxzWbg1Xk5yNfG/veWCC8jLpzSmQ6ZbQxC995HoB5AWTOFvLMQf9q9t2iRvRs9OK5uTywEB5Mf0DtC55ThiG09xX18bQruOGPU+K29tNbQtXdZ/rYnjGuUtVuBnyxRL226KiGGyTAArSCkmTIw4ORbl/+AW4KXcPCDX8rwmlM2AxA9uBc7rIab3zktz/kY2TpK++1Lyo3rBk58SFpU13E8fVpxds5p1PJPl43rlE8ml/HQlCqY3zgpBg9Q9KuZBN
 PJS89vXE
 YjDDHZ5AYTvuphb71TpAII/ilPe727gicXpSvKnxPGuIqD5McejwmiNR8gbuD75OgDn1tVI0WG00+v6SkM4Mq51q6G/w1+lZUh5DTGquJ3qTPJctVZNV/lPp/ibfPL8j4vHXjb8fFJWo8uDh3xju8yt1CcZS9ubuqW6ehcI6RhP4zVZUNxw9V/KJewTjXfZK/8xsCEMuwvTb0sbQS3107IejF0oZppBvWLMh5YNxisztbLMrwyvPzB8kvkBVJuGDRsrVOH2Y1FTU+vWkRQ0GNXs7uvYexzCrLclFJ6cNxTT0BEt1xmVREYvM0rYEyB0hXd4CDDC8rc43Tr1whVs7Gi5DD4CcsoizmzBfJOg7tOpfK19f4WvIzh0X1eXCNokpOv2rGFqulL5pfc0bZBTxK5ucXUh1ycSyvugCUtcixxN4S6csQ8Lz1j/SXIAAKkOdY0WlpIYDvlHNrSIU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I was going to wait to send this out as none of it is urgent, but I have
received several of the fixes in this series as standalone patches while
I wait.  To avoid more patches/bug reports that I've covered being sent,
I have decided to send these not-very-urgent fixes out.  We can really
wait for this to land until 2027 though.

This is block 1 of 6 of the maple tree dense node work, 129 patches in
all.  The blocks are stacked in order on mm-new (14b95caa9960) and each
one stands on its own: it builds and passes the maple tree and vma tests
at its tip without the blocks after it, so they can be reviewed and
taken one at a time.

  1. (1-45)    bug fixes, test hardening and lookup fast paths
  2. (46-52)   marks
  3. (53-70)   write path clean ups and unsigned long accessors
  4. (71-88)   32-bit nodes, u64 limits and the mt_layouts table
  5. (89-112)  dense nodes, the u64 API, ENODE_NULL and the fuzzer
  6. (113-129) delta pivots, in-place rcu leaf updates and vmas
               indexed by page

Each block is on its own branch, dense_ulong_block1 to
dense_ulong_block6, of
git://git.kernel.org/pub/scm/linux/kernel/git/liam/linux.git

This is (cell?) block1. Block 1 (patches 1-45 of 129) fixes tree and
test bugs found while auditing and fuzzing, then pulls in
register-resident mtree_load() and iterator entry fast paths (#45) so
Block 1 shrinks .text before new node types arrive.

Key changes:
- Test harness fixes: compiler word size detection, BUILD=32 node-size
  checks, non-racing slow reader counting, kfree() leak tracking, and
  VM_DONTCOPY forking tests.
- Tree & iterator fixes: mas_empty_area() rescan after low-slot reuse,
  ULONG_MAX reverse-gap overflow, out-of-bounds read in
  mas_anode_descend(), full maple_metadata clearing, node_finalise()
  off-by-one, stale write height reset across mas_nomem() retries,
  VMA_ITERATOR() .last initialisation, full-root leaf NULL erase,
  mas_nomem() failed sheaf refill, mas_insert() wr_new_root check,
  mas_preallocate() error range restore, mas_store_root() scalar status,
  reverse setup root rereads and min bounds (Reported-by: JongHyuk Kim),
  ma_overflow/underflow single-index bounds, and single-read node->parent
  in mas_ascend().
- Fast paths & fork opt: mas_dup_alloc() direct child leaf copy,
  mas_replace_entry() in vma_iter_bulk_store(), lock_vma_under_rcu() via
  vma_lookup(), and ma_lookup_walk() / active-node entry inlining (#45).

The benchmarks below were measured before the rebase onto mm-new, on
fae273e48c39.

Block 1 benchmarks on x86_64 (vs fae273e48c39)

  Workload                        base       b1    Delta
  ------------------------------  ------  -------  -------
  maple_tree.o GCC .text (B)       67058    60405   -9.92%
  maple_tree.o Clang .text (B)     47761    48689   +1.94%
  pf_read_seq_vma500 (ns)          545.5    531.5   -2.56%
  pf_read_rand_vma500 (ns)         569.1    547.1   -3.87%
  pf_read_rand_vma30000 (ns)       662.0    645.3   -2.52%
  pf_write_rand_vma5000 (ns)      1095.5    971.4  -11.33%
  mmap_munmap_clean (ns)          1125.3   1092.2   -2.95%
  mmap_fixed_replace_vma500 (ns)   572.8    552.1   -3.60%
  fork_vma500_sparse (us)          129.5    114.2  -11.78%
  fork_vma5000_sparse (us)        1231.3   1063.4  -13.63%
  fork_vma5000_dense (us)         1125.2   1007.1  -10.50%
  dup_mmap sparse_5000 (us)        685.5    554.6  -19.10%


Testing (bf7ee86fb7a3):
- W=1 GCC 14 (maple_tree, mm): 0 warnings on x86_64 and i386; 64b
  maple: 229,163,027 passed; vma: 30/30 passed; both pass at each of
  the 45 commits.
- Clang 21 was last built before the rebase (e118b370e028): 0 warnings.
- stress-ng runs on x86_64, arm64, s390
- The whole series was tested with the maple fuzzer (located in block
  5).

Liam R. Howlett (Google) (45):
  tools/testing/shared: take the word size from the compiler
  tools/testing: build maple-shim and tests for the host's word size
  maple_tree: assert the node size
  maple_tree: count slow reader test updates without a race
  tools/testing: Count maple nodes freed by kfree()
  maple_tree: rescan node when mas_empty_area() resumes from low slots
  test_maple_tree: test mas_empty_area() resuming from its first slots
  maple_tree: find gap under slot 0 when window covers whole space
  test_maple_tree: test a reverse gap search over the whole space
  maple_tree: Fix potential out-of-bounds read
  maple_tree: Make rcu free testing tree shape agnostic
  maple_tree: Avoid 64B specific test on 32B
  maple_tree: Ensure entire maple_metadata clearing
  maple_tree: Fix off-by-one in node_finalise() metadata loop
  maple_tree: clear stale write heights when starting a write walk
  maple_tree: test write heights across mas_nomem() lock drops
  mm: initialise VMA_ITERATOR() mas.last to match vma_iter_init()
  tools/testing/vma: test VMA_ITERATOR() initial range
  maple_tree: empty tree when NULL store covers whole root leaf
  maple_tree: test erasing a single-slot full-tree root leaf
  maple_tree: validate and rewind active state in mas_empty_area*()
  maple_tree: test active state reuse in mas_empty_area*()
  maple_tree: fix mtree_lock_nested() macro parameter
  maple_tree: test mtree_lock_nested() in check_locky()
  maple_tree: stop mas_nomem() retrying on failed sheaf refill
  maple_tree: test sheaf refill failure in check_nomem()
  maple_tree: document non-blocking gfp requirement on mtree_dup()
  maple_tree: drop kernel-doc on mte_dead_walk() and document Return:
  maple_tree: check existing entries on wr_new_root in mas_insert()
  maple_tree: fix error handling and range restore in mas_preallocate()
  maple_tree: test mas_preallocate() error handling and range restore
  maple_tree: set ma_root/ma_none status in mas_store_root()
  maple_tree: test mas_store_root() status and iteration
  maple_tree: fix root rereads and min bounds in reverse setup
  maple_tree: test reverse setup bounds on scalar root and empty trees
  maple_tree: fix ma_overflow and ma_underflow state setup
  maple_tree: test overflow and underflow single-index boundary resume
  maple_tree: avoid touching child leaves on non-RCU destroy
  maple_tree: add VM_DONTCOPY forking tests
  maple_tree: copy child leaves directly in mas_dup_alloc()
  maple_tree: add mas_replace_entry() for in-place replacement
  mm: use mas_replace_entry() in vma_iter_bulk_store()
  mm: use vma_lookup() in lock_vma_under_rcu()
  maple_tree: read node->parent once in mas_ascend()
  maple_tree: optimise mtree_load() and iterator entry paths

 include/linux/maple_tree.h                    |  22 +-
 include/linux/mm.h                            |  12 +-
 include/linux/mm_types.h                      |   1 +
 lib/maple_tree.c                              | 768 ++++++++++++------
 lib/test_maple_tree.c                         | 572 +++++++++++--
 mm/mmap.c                                     |   1 +
 mm/mmap_lock.c                                |   4 +-
 tools/testing/radix-tree/maple.c              | 446 +++++++++-
 tools/testing/rbtree/Makefile                 |   2 +-
 tools/testing/shared/maple-shared.h           |   1 +
 tools/testing/shared/maple-shim.c             |   3 +
 tools/testing/shared/shared.mk                |  14 +-
 .../testing/shared/trace/events/maple_tree.h  |   4 +-
 tools/testing/vma/Makefile                    |   3 +-
 tools/testing/vma/include/dup.h               |   1 +
 tools/testing/vma/tests/vma.c                 |  29 +
 16 files changed, 1517 insertions(+), 366 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.47.3


