Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B99B606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=voeANva1
Received: by kanga.kvack.org (Postfix)
	id 363936B05B2; Sun, 29 Nov 2026 10:08:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33B046B05B3; Sun, 29 Nov 2026 10:08:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 251306B05B4; Sun, 29 Nov 2026 10:08:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D638D6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:22 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6200280866
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:22 +0000 (UTC)
X-FDA: 85488487644.28.A11F771
Received: from mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	by imf21.hostedemail.com (Postfix) with ESMTP id EA7AC1C000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=voeANva1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.108 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964900;
	b=xiYcXOQXzM2LFw1TNAAXYEy0eG2dwGqj6qcGy3FvUBLBUyZBJhzrBI+WLUXUbgTjNVqzLg
	oOvY4sQSZJIrdqLNUG2jeG8R4kotxkTXrQIgYIUGch5C+BnIwUx/xp/wWDdB5gqQeBS3nm
	WjsUEzB+7+G8VMBMX7FGDefZ8+44HxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lv72y+ie7N/pKBzwwyCwDFroBR4JtJjvZT+efe7ahvI=;
	b=xoY9/y0cgu0OYxDQb1OqEaGhcPdklAUHOOFxT/5+OZNRBuv1H4hZTQCMY2KU+6TxA2hSRl
	tpLGZbJx+fmverbbkaHHE+83w1H3u2bzrS/hP0TeBzsWoKUhXwo/ui86aSmg36xO9rnW9u
	e1Vbn3UNN+5lcr+xVDtUiKbU5GSNLeg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=voeANva1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.108 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=CXf07NimfCmQag9QilPAbLp6jjg6X0IveLU7CWD/Mc0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964898; v=1; x=1796569698;
 b=voeANva19McePspQj8hf2cMpG4ZlOsQp6pRumfo5nPCmQ8cEs/Xvlyqm7FkXSQIoev3L2Qj7
 2x9Ce7ynd8x+kDD5+uDsWgUYjJIjk6+OL+Qqz8BzFktBLQk5e41p+q8Aqva9BISGb71YzgAI+u6
 +KKUT//YSWYfIQiSD5iprYR8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 89d7f40230c4a1a3;
	Sun, 29 Nov 2026 15:08:18 +0000
X-Mizu-Trace-ID: 89d7f40230c4a1a3
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Kunwu Chan <chentao@kylinos.cn>,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 02/14] mm: xswap support for zswap
Date: Sun, 29 Nov 2026 23:07:43 +0800
Message-ID: <20261129150755.191662-3-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Stat-Signature: n4gncpm7ssy3jp5i1b4pxs634gzekcq9
X-Rspamd-Queue-Id: EA7AC1C000C
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795964899-140840
X-HE-Meta: U2FsdGVkX19ePJuGEQZ3bF5pAjMzD0k68h0G2TKIp6nh3+mCT5IQJCq6wvZMvHOIS/8GUMgFGhJM1O88Ii307GZACwCOazM6HFO61z3guEF/vnNNR3FfarVyg+r032RkG0Q+SFe0zV1guOEvCBy3B/qDRjDRRnur8ZEjYZaoIvcEn3cEGVaxsVlTZdUWFLmtM6VNELswkU7sb7+SeGTZbMkYSpkWjN63lkxk5JWAHgu+KsLS8aY9hMX2XgMqXaR4NS0DfEmzp+qtV6Ai8veHY9/18CSiY5NpffWAULDgZ1t1UKD8XoYKUJ9fC+Si1i3rw3JDVP5VBVpneTmzaqKR+E7dWMbuerdv6iBcI+UTv86vNKOX7JY+M+4rjFJGpUUcNbK4N2KqIj6shlZpSxm9azrlo4LPwXodZ2ddGXqP08MwdHvDIzOOAydJcuFR5+JXJ2T05ooBuc1PKhXAzfq50EHOHvM4dNoELcySdtjL9YVdcWRSu/UMqwJmC7S0/ZD1oZ/iV/ttXKeTSw2wVmK40Brx+SMDdpJLt3larOdsE99iU7aNDM6ofKggwFSJC2QsEqOecos9akNdYEOvUB+zk9XeyBN70rANqbAPpjvSHEmsgYHm9loXoiT43C0xSqU6Jl7dhduJ0AQrfFxhs5c97VOlqH+H5jKC1J5RrTpHnzvpkPUE11Ai8jSLeoVepSsuB9Muu9xLs5OVG3JMqD3mJubpddrGsECBZfvZk1O4X/o2czRS5yRHxXFH0WSZQa0O7TUtuB8nHkSYPqjo+ZvCqu6BuN2xV1dmDbPktohdyygK2F/wBNYNnQw6v86s/IBXxyLUVb+Rc3qtynu8EQlJCru88RTS//CFeBajJh7Y8W6CC3JY8u7z/lkU8L4DLKG/Wo8K5rDaEx4qs1MjWlcvP1mKtLsHahY3VhLj9MQ02/8nVGwYhDLHls2zFr3td3NhuB+LVGijPLGGPQ8/j1M
 xZ07XOY1
 RMOD8vSlOzkSLwpuShMTFsFBP69UY5nl1Cx7862VIrqnaGg6aV1S+cNEM28rA1zuIOY5fr0VTpINXQXc9/tTcj5mYdWyXaeOOwzk63ir6d+PMALjiaEHEiSHrwPzsQQtuiWJIQ1OBwEIF33Lm5L+k1onCCzd7UJpjhOW9k4jvQZlUE2eEa/hHYWLDWD3aqp9zUndfbxH9qciOXVLTOhXjB5KOmTaPG8pZ6D4hq4oUxMuv5G3mAJlem/uRvK6f34zjAvZADVZ0su2Tf/vvtntGK2KxyrXddd94sv6hE3EtBzwB7R2cZlkvPOfjsivmUNJOHXS7y1KPxMjSA4yKUvajezJw53++DHDz4NArGJ7285jdUGbhtaXBb1X4Fvs74LxvhDVrGwNxo2S0Aj2CKHM3Har9U9ovDe71T34qGLxlGt4nuv9Y6Kn6kuMlD6Xt96CCAp6lubCDzq+e4rUqrGrfWTuREmffnsBbDstBXkVZlcwFKhf5tMyvi9iIJ5H8pPFxnRw5kH3JfamuiGtVg4wqxW+RgUy1FL+PYMRH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Li <chrisl@kernel.org>

Introduce extendable swap device support - xswap.

An xswap device has no backing storage and no swap data section, so
it wastes no disk space. Creation is via swapon(2) with the name
"xswap", added in a later patch.

Zswap writeback is gated on whether a real (non-xswap) swap device is
active. nr_real_swapfiles counts such devices and is maintained at
swapon/swapoff only, so the gate reflects "a device exists to write
back to" rather than "a device currently has free slots". This keeps
writeback working even when the real swap device is full, and avoids
a double decrement when a full device is swapped off.

An xswap entry is not added to the zswap writeback LRU: with no backing
store there is nothing to write it back to. zswap_lru_del() tolerates
that, since an entry that was never added is on no list.

An incompressible page is stored uncompressed only because it can be
written back later, in LRU order. In this phase an xswap entry has no
writeback target and never reaches the LRU, so such a page would be
pinned in the pool for the lifetime of the entry. Reject it instead,
the same way a writeback-disabled memcg is handled. A later phase gives
xswap a physical backend, and the test becomes "this device has a
writeback target".

A VMA readahead walks the page table and can reach an entry on another
device. Skip an xswap device there: its entries live only in zswap, so
there is no IO to read ahead and a speculative read would take the entry
out of zswap.

An xswap entry is kept out of the zswap writeback LRU but still counts
towards the pool size. With memcg disabled the shrinker walks the root
LRU, finds no entry it can write back and is told -ENOENT without
counting a failure, so the accept-threshold loop would spin. Count that
as a failure; the worker then stops after its retry budget.

Reviewed-by: Kunwu Chan <chentao@kylinos.cn>
Co-developed-by: Baoquan He <hebaoquan@kylinos.cn>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
Signed-off-by: Chris Li <chrisl@kernel.org>
---
 include/linux/swap.h |  2 ++
 mm/page_io.c         | 13 +++++++++++++
 mm/swap_state.c      | 24 +++++++++++++++++++-----
 mm/swapfile.c        | 34 ++++++++++++++++++++++++++++------
 mm/zswap.c           | 34 +++++++++++++++++++++++++++-------
 5 files changed, 89 insertions(+), 18 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index a3a98dc474c3..9b73a038e542 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -201,6 +201,7 @@ enum {
 	SWP_STABLE_WRITES = (1 << 11),	/* no overwrite PG_writeback pages */
 	SWP_SYNCHRONOUS_IO = (1 << 12),	/* synchronous IO is efficient */
 	SWP_HIBERNATION = (1 << 13),	/* pinned for hibernation */
+	SWP_XSWAP	= (1 << 14),	/* extendable swap device */
 					/* add others here before... */
 };
 
@@ -378,6 +379,7 @@ void free_folio_and_swap_cache(struct folio *folio);
 void free_pages_and_swap_cache(struct encoded_page **, int);
 /* linux/mm/swapfile.c */
 extern atomic_long_t nr_swap_pages;
+extern atomic_t nr_real_swapfiles;
 extern long total_swap_pages;
 extern atomic_t nr_rotate_swap;
 
diff --git a/mm/page_io.c b/mm/page_io.c
index a57cdcf2892d..4b541c50cd59 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -258,6 +258,12 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	}
 	rcu_read_unlock();
 
+	/* No backing store: keep the folio; ctx->sis is not set yet. */
+	if (unlikely(__swap_entry_to_info(folio->swap)->flags & SWP_XSWAP)) {
+		folio_mark_dirty(folio);
+		return AOP_WRITEPAGE_ACTIVATE;
+	}
+
 	__swap_writeout(ctx, folio);
 	return 0;
 out_unlock:
@@ -515,6 +521,13 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 	if (zswap_load(folio) != -ENOENT)
 		return;
 
+	if (unlikely(sis->flags & SWP_XSWAP)) {
+		/* An xswap entry only lives in zswap: zswap_load() must hit. */
+		WARN_ON_ONCE(1);
+		folio_unlock(folio);
+		return;
+	}
+
 	/* We have to read from slower devices. Increase zswap protection. */
 	zswap_folio_swapin(folio);
 	swap_add_folio(ctx, folio, READ);
diff --git a/mm/swap_state.c b/mm/swap_state.c
index da65d75ceead..90cd99c25dfe 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -899,6 +899,10 @@ struct folio *swap_cluster_readahead(swp_entry_t entry, gfp_t gfp_mask,
 	struct blk_plug plug;
 	swp_entry_t ra_entry;
 
+	/* xswap entries live only in zswap; readahead does not help. */
+	if (si->flags & SWP_XSWAP)
+		goto skip;
+
 	mask = swapin_nr_pages(offset) - 1;
 	if (!mask)
 		goto skip;
@@ -984,6 +988,7 @@ static int swap_vma_ra_win(struct vm_fault *vmf, unsigned long *start,
 static struct folio *swap_vma_readahead(swp_entry_t targ_entry, gfp_t gfp_mask,
 		struct mempolicy *mpol, pgoff_t targ_ilx, struct vm_fault *vmf)
 {
+	struct swap_info_struct *si = __swap_entry_to_info(targ_entry);
 	struct swap_io_ctx ctx = {};
 	struct blk_plug plug;
 	struct folio *folio;
@@ -992,6 +997,10 @@ static struct folio *swap_vma_readahead(swp_entry_t targ_entry, gfp_t gfp_mask,
 	unsigned long start, end, addr;
 	pgoff_t ilx = targ_ilx;
 
+	/* xswap entries live only in zswap; readahead does not help. */
+	if (si->flags & SWP_XSWAP)
+		goto skip;
+
 	win = swap_vma_ra_win(vmf, &start, &end);
 	if (win == 1)
 		goto skip;
@@ -1000,7 +1009,7 @@ static struct folio *swap_vma_readahead(swp_entry_t targ_entry, gfp_t gfp_mask,
 
 	blk_start_plug(&plug);
 	for (addr = start; addr < end; ilx++, addr += PAGE_SIZE) {
-		struct swap_info_struct *si = NULL;
+		struct swap_info_struct *entry_si = NULL;
 		softleaf_t entry;
 
 		if (!pte++) {
@@ -1020,14 +1029,19 @@ static struct folio *swap_vma_readahead(swp_entry_t targ_entry, gfp_t gfp_mask,
 		 * holding a reference to, try to grab a reference, or skip.
 		 */
 		if (swp_type(entry) != swp_type(targ_entry)) {
-			si = get_swap_device(entry);
-			if (IS_ERR_OR_NULL(si))
+			entry_si = get_swap_device(entry);
+			if (IS_ERR_OR_NULL(entry_si))
+				continue;
+			/* An xswap entry lives only in zswap; there is no IO. */
+			if (entry_si->flags & SWP_XSWAP) {
+				put_swap_device(entry_si);
 				continue;
+			}
 		}
 		folio = swap_cache_read_folio(&ctx, entry, gfp_mask, mpol, ilx,
 					      addr != vmf->address);
-		if (si)
-			put_swap_device(si);
+		if (entry_si)
+			put_swap_device(entry_si);
 		if (!folio)
 			continue;
 		folio_put(folio);
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa8220862..558c4b75bf92 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -66,6 +66,7 @@ static void move_cluster(struct swap_info_struct *si,
 static DEFINE_SPINLOCK(swap_lock);
 static unsigned int nr_swapfiles;
 atomic_long_t nr_swap_pages;
+atomic_t nr_real_swapfiles;
 /*
  * Some modules use swappable objects and may try to swap them out under
  * memory pressure (via the shrinker). Before doing so, they may wish to
@@ -775,7 +776,8 @@ static void free_cluster(struct swap_info_struct *si, struct swap_cluster_info *
 	/*
 	 * If the swap is discardable, prepare discard the cluster
 	 * instead of free it immediately. The cluster will be freed
-	 * after discard.
+	 * after discard.  xswap has no bdev and never sets
+	 * SWP_PAGE_DISCARD, so it always takes the free path below.
 	 */
 	if ((si->flags & (SWP_WRITEOK | SWP_PAGE_DISCARD)) ==
 	    (SWP_WRITEOK | SWP_PAGE_DISCARD)) {
@@ -1277,6 +1279,9 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 		 */
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
+		/* Count active devices, not merely those on the avail list. */
+		if (!(si->flags & SWP_XSWAP))
+			atomic_sub(1, &nr_real_swapfiles);
 		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
 	} else {
 		/*
@@ -1310,6 +1315,9 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
 	if (swapon) {
 		lockdep_assert_held(&si->lock);
 		si->flags |= SWP_WRITEOK;
+		/* A full device is still active and skips the add below. */
+		if (!(si->flags & SWP_XSWAP))
+			atomic_add(1, &nr_real_swapfiles);
 	} else {
 		if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
 			goto skip;
@@ -1323,10 +1331,11 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
 	/*
 	 * When device is full and device is on the plist, only one updater will
 	 * see (inuse_pages == si->pages) and will call del_from_avail_list. If
-	 * that updater happen to be here, just skip adding.
+	 * that updater happen to be here, just skip adding.  @val still has
+	 * the off-list bit, so compare its counter part.
 	 */
 	pages = si->pages;
-	if (val == pages) {
+	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
 		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
 					    pages | SWAP_USAGE_OFFLIST_BIT))
@@ -3330,7 +3339,8 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 
 	destroy_swap_extents(p, p->swap_file);
 
-	if (!(p->flags & SWP_SOLIDSTATE))
+	if (!(p->flags & SWP_XSWAP) &&
+	    !(p->flags & SWP_SOLIDSTATE))
 		atomic_dec(&nr_rotate_swap);
 
 	mutex_lock(&swapon_mutex);
@@ -3440,6 +3450,19 @@ static void swap_stop(struct seq_file *swap, void *v)
 	mutex_unlock(&swapon_mutex);
 }
 
+static const char *swap_type_str(struct swap_info_struct *si)
+{
+	struct file *file = si->swap_file;
+
+	if (si->flags & SWP_XSWAP)
+		return "xswap\t";
+
+	if (S_ISBLK(file_inode(file)->i_mode))
+		return "partition";
+
+	return "file\t";
+}
+
 static int swap_show(struct seq_file *swap, void *v)
 {
 	struct swap_info_struct *si = v;
@@ -3459,8 +3482,7 @@ static int swap_show(struct seq_file *swap, void *v)
 	len = seq_file_path(swap, file, " \t\n\\");
 	seq_printf(swap, "%*s%s\t%lu\t%s%lu\t%s%d\n",
 			len < 40 ? 40 - len : 1, " ",
-			S_ISBLK(file_inode(file)->i_mode) ?
-				"partition" : "file\t",
+			swap_type_str(si),
 			bytes, bytes < 10000000 ? "\t" : "",
 			inuse, inuse < 10000000 ? "\t" : "",
 			si->prio);
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab47..52f350b2c452 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -885,7 +885,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 }
 
 static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+			   struct zswap_entry *entry, struct zswap_pool *pool,
+			   bool can_writeback)
 {
 	struct zswap_comp_ctx *comp_ctx;
 	struct scatterlist input, output;
@@ -934,9 +935,13 @@ static bool zswap_compress(struct folio *folio, long index,
 	 * save the content as is without a compression, to keep the LRU order
 	 * of writebacks.  If writeback is disabled, reject the page since it
 	 * only adds metadata overhead.  swap_writeout() will put the page back
-	 * to the active LRU list in the case.
+	 * to the active LRU list in the case.  An xswap entry in this phase
+	 * is never put on the LRU, so an incompressible page stored for it
+	 * could never be reclaimed: reject it the same way.
 	 */
 	if (comp_ret) {
+		if (!can_writeback)
+			goto unlock;
 		rcu_read_lock();
 		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
 			rcu_read_unlock();
@@ -1093,6 +1098,11 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	if (IS_ERR_OR_NULL(si))
 		return -ENOENT;
 
+	if (si->flags & SWP_XSWAP) {
+		put_swap_device(si);
+		return -EINVAL;
+	}
+
 	mpol = get_task_policy(current);
 	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
 					 NO_INTERLEAVE_INDEX);
@@ -1508,10 +1518,15 @@ static void shrink_worker(struct work_struct *w)
 		 * There are no writeback-candidate pages in the memcg.
 		 * This is not an issue as long as we can find another memcg
 		 * with pages in zswap. Skip this without incrementing attempts
-		 * and failures.
+		 * and failures.  With memcg disabled there is no other memcg,
+		 * so an empty walk is the last one and has to count.
 		 */
-		if (ret == -ENOENT)
+		if (ret == -ENOENT) {
+			if (mem_cgroup_disabled() &&
+			    ++failures == MAX_RECLAIM_RETRIES)
+				break;
 			goto resched;
+		}
 		++attempts;
 
 		if (ret && ++failures == MAX_RECLAIM_RETRIES)
@@ -1531,6 +1546,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
+	bool can_writeback;
 
 	/* allocate entry */
 	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
@@ -1539,7 +1555,10 @@ static bool zswap_store_page(struct folio *folio, long index,
 		return false;
 	}
 
-	if (!zswap_compress(folio, index, entry, pool))
+	/* In this phase xswap has no device to write the page back to. */
+	can_writeback = !(__swap_entry_to_info(page_swpentry)->flags & SWP_XSWAP);
+
+	if (!zswap_compress(folio, index, entry, pool, can_writeback))
 		goto compress_failed;
 
 	/*
@@ -1598,7 +1617,8 @@ static bool zswap_store_page(struct folio *folio, long index,
 	entry->objcg = objcg;
 	entry->referenced = true;
 	INIT_LIST_HEAD(&entry->lru);
-	zswap_lru_add(entry);
+	if (can_writeback)
+		zswap_lru_add(entry);
 
 	return true;
 
@@ -1667,7 +1687,7 @@ bool zswap_store(struct folio *folio)
 	zswap_pool_put(pool);
 put_objcg:
 	obj_cgroup_put(objcg);
-	if (!ret && zswap_pool_reached_full)
+	if (!ret && zswap_pool_reached_full && atomic_read(&nr_real_swapfiles))
 		queue_work(shrink_wq, &zswap_shrink_work);
 check_old:
 	/*
-- 
2.54.0


