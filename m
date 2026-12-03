Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41FB0606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jUgvx13p
Received: by kanga.kvack.org (Postfix)
	id 4AAF86B05B2; Thu,  3 Dec 2026 13:13:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45B8C6B05B6; Thu,  3 Dec 2026 13:13:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3234E6B05B7; Thu,  3 Dec 2026 13:13:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 02E7B6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:13:34 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 887808074D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:13:34 +0000 (UTC)
X-FDA: 85503469548.23.1B95890
Received: from mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5A5D840005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:13:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jUgvx13p;
	spf=pass (imf17.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.43 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796321612;
	b=3fV25RKq29dyK9bU0/O9vLXPdDOw/3d/5p/FsniCaog2BOG6k1o3sd5gk+KbZMnFhmktb/
	inuwaxxOw6c7UWA/FAp6o72qElqERHpCo8dqcbPiLuQNi4GG/Iksabokp25nFLADtd8YRA
	Jyhi/StX3W84fdc+0DJQWIwebDmc6wA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796321612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lmSHKWhRzCztRSkdv7mD3ZIaiwQWXSY7mqqyFxRw6uw=;
	b=rCeqxGXH7gRJv3XAZ9WMkHxWzdVeP2JzW6UCUXJ+eRwvbLMJi494Sm5wpw9mQATEJ9wc9u
	a4rDDK3CRoTs7Nl5BdZpLpgGA1UvpvBS22QJmR0BHUb0BWYUgKCVobI12B2kr89M5db+b+
	kq80mgdrbuZOD6sT68NpO9nUHrZrOvg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=jUgvx13p;
	spf=pass (imf17.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.43 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lQKzhwSpne0ZPtJIFGwy4XQ+d5GI0pwiHaRNWTBcf3M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796321611; v=1; x=1796926411;
 b=jUgvx13pDwwf5J/7i3lahaF4x+Dd2T5JUv9tdCLQm5O1jZL4vbD7oG6FYLNGPPzLdomyF4AD
 dDiPUPO3APvWZdoVxO/xXpY5HoTdrB3fqrvsEQ7iFvRv/ywyj4y2eE1FJ1QEbL4NL7QWOVsbR5+
 4IRLQOKzi+OK3p/BWVStf/dk=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 86c44747a1fc78d8;
	Thu, 03 Dec 2026 18:13:30 +0000
X-Mizu-Trace-ID: 86c44747a1fc78d8
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	yosry@kernel.org,
	nphamcs@gmail.com,
	muchun.song@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	hughd@google.com,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v2 01/32] mm, swap: prepare the swap IO path for xswap backends
Date: Fri,  4 Dec 2026 02:12:48 +0800
Message-ID: <20261203181319.901844-2-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203181319.901844-1-baoquan.he@linux.dev>
References: <20261203181319.901844-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6d3oeu53esrpr677i7a4bye7g837jjqh
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5A5D840005
X-Rspam-User:
X-HE-Tag: 1796321612-765320
X-HE-Meta: U2FsdGVkX1/iSN0w8Q3GCipqf+E49cCXPxVdzSAm6XsYgLbNTwmJH7UFG60Mu7jMIlaVf+BSrdyNKCEV3RMvJEnDwllXIN3kJH1QreL3PSjVFQGbULspfxqOomBrb31j0Y56wYuWdqGenchJclTUHtOH1Ebd5eTy9SIxZvF1FoTGl+v/LTarfD8j7v8XMkcjq/5+9/Uu1kFh2Ee4I6hpI0jaCwfSUBkiu55VBCwOiQ0Ss881wLJZDS8i5+VbAPMzE3gUPxiQrNN659hIxbyRPA5cOZJHM4eh2mSje3oX3yEr1Ui+D6b8NQYh5lYgAipovFEE461hlCPCXVSZMpV4GE16kJrPZnaCHb9Tq6sYYmihn4kK67nCF4g9bWlULqlHfttdkZrOlytTIetpu7mz+gjiKPCfSODb5mLXlzhB6UnI2FVrON1Ipu1bvgATKFd1DeVYty45Vkznsg3CemNhJRJylp0efh8OgwVN5kHuR7Qv4B80cT++FA8utTzmAJQAYBBXCx0DD0talzOZCoSxZQ/clIfH/O/H3Luvp0rmQ/yhowkBZ+yuwbrNK9ht7hPCcz0dUAtvs9bhF1LSHsfnM0x0gs0vLBIqBIys+g/kXkIaYPrG37vM3u4eYdpn8jppbEU0uep/bl7vfSleqWVz00OseKi12VWBd2TNqSErvuivoAcJjLBhoNSLnIx3PxKCVmt4YUV80Jik0Q7x3iDsAhrX31RAf04fGWRrJuKDYD7+SuGFFg+sHIa4efg1GOU8FKPFpMefbb8iDt1WfQUEjGqJH8idF4pP9kLX76bGRbgdeZfH+MgJQg2O9rctq7I5qmmLXeWpRUjAIWVLxyL+ie9XnUVJr+iuMRo51JrOlqO9T1YX9tYg+zu/Zd/iQ8Xo2QdknXqa6CyfYbqgBjN3TZ2/pQ8s8azaPCvMDypwbGVzqd0tj4kOTfWEWwWgQ5f6SM24toQeA7lUS7irp1a
 It2IvjXM
 QwvSJZbytUYFrpX4Wma1JbWRGu6WjNRKdwm8Vi0F300J4rlEsc/zPDxmchF4N4oG4vUr0XJHVP0C0V8UV1eXS8bqJ37wMv0BZLr4WDMRnZc/zFGBsTRHIdRBUZTAhUuhunfO+gm4cgDZL2XTZAPr41kCXIJcKbDy8JFwKd0Om3IrMmNwH8lMaQbhBxKeb7BNY1yELbkewyfTJN5id9aG6QIL9MT1Y04+IVvViD2yP2gSltiFicRZ7mUiebDuUfKauHY8UDYvq3pD0j+aMstfW8Rr9U4SwsAltPj+Cchbg/lvRmcFqeWxecqhtuqw8Ndfx6hYT1W/lDpvnsbO3CuwYAbZJW2JEwIP3XtXZzOA7DpFMdvLu2awbUXMwFsKefm405Y3/RmvGnUpVbxmNWTglTkQPi1Jf3BywgNIk2S0bIqp0LKZPdpvbBKW6mpR+gNvkDDU8FpdorwfUT4EnOypXaOuLFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nhat Pham <nphamcs@gmail.com>

An xswap folio is written to a physical device, but stays in the swap
cache of its own xswap entry, so folio->swap no longer says where the IO
goes.

The batched swap IO path takes the bio sector from folio->swap, which for
such a folio resolves the xswap device. That device has no bdev and no
extents, so the IO is set up wrong.

Pass the entry explicitly instead: __swap_writeout(), swap_add_folio()
and swap_ops->can_merge() take it as a parameter, and swap_iocb records
the first entry of each batch. The merge check, the bio sector and the
completion path all use it.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 include/linux/swap.h     |  1 +
 include/linux/swap_ops.h |  9 +++---
 mm/page_io.c             | 59 ++++++++++++++++++++--------------------
 mm/swap.h                |  3 +-
 mm/swapfile.c            | 13 +++++++++
 mm/zswap.c               |  2 +-
 6 files changed, 51 insertions(+), 36 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index 7979b56e5224..0c13f2c620e7 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -415,6 +415,7 @@ extern bool swap_entry_swapped(struct swap_info_struct *si, swp_entry_t entry);
 extern int swp_swapcount(swp_entry_t entry);
 extern struct swap_info_struct *get_swap_device(swp_entry_t entry);
 sector_t swap_folio_sector(struct folio *folio);
+sector_t swap_entry_sector(swp_entry_t entry);
 
 /*
  * If there is an existing swap slot reference (swap entry) and the caller
diff --git a/include/linux/swap_ops.h b/include/linux/swap_ops.h
index d57b95931cd9..58100dfac056 100644
--- a/include/linux/swap_ops.h
+++ b/include/linux/swap_ops.h
@@ -10,6 +10,7 @@ struct swap_iocb {
 		struct bio	bio;
 	};
 	struct bio_vec		bvecs[SWAP_CLUSTER_MAX];
+	swp_entry_t		entry;	/* First entry of the batch */
 	int			nr_bvecs;
 	int			len;
 };
@@ -40,15 +41,15 @@ struct swap_io_ctx {
 struct swap_ops {
 	unsigned int		flags;
 
-	bool (*can_merge)(struct folio *folio, struct folio *prev_folio,
-			size_t prev_folio_size, int rw);
+	bool (*can_merge)(struct folio *folio, swp_entry_t entry,
+			  struct swap_iocb *sio, int rw);
 	void (*submit_write)(struct swap_io_ctx *ctx);
 	void (*submit_read)(struct swap_io_ctx *ctx);
 };
 
 void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter);
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw);
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t entry,
+		       struct swap_iocb *sio, int rw);
 int swap_fs_activate(struct swap_info_struct *sis, const struct swap_ops *ops);
 
 #endif /* _MM_SWAP_OPS_H */
diff --git a/mm/page_io.c b/mm/page_io.c
index 54bdeab13641..2bc3b46e5529 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -265,7 +265,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
 
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 	return 0;
 out_unlock:
 	folio_unlock(folio);
@@ -340,34 +340,33 @@ int sio_pool_init(void)
 }
 
 static bool swap_can_merge(struct swap_io_ctx *ctx, struct folio *folio,
-		int rw)
+		swp_entry_t entry, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
-	struct bio_vec *last_bv = &ctx->sio->bvecs[ctx->sio->nr_bvecs - 1];
-	struct folio *prev_folio = bvec_folio(last_bv);
-	size_t prev_folio_size = folio_size(prev_folio);
+	struct swap_info_struct *sis = __swap_entry_to_info(entry);
 
 	if (ctx->sis != sis)
 		return false;
-	return sis->ops->can_merge(folio, prev_folio, prev_folio_size, rw);
+	return sis->ops->can_merge(folio, entry, ctx->sio, rw);
 }
 
-static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
+static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio,
+			   swp_entry_t entry, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(entry);
 	struct swap_iocb *sio = ctx->sio;
 
 	/*
 	 * Callers flush a batch this folio can't join before adding it,
 	 * see swap_read_folio() and __swap_writeout().
 	 */
-	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, rw));
+	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, entry, rw));
 
 	if (!sio) {
 		ctx->sis = sis;
 		ctx->sio = sio = mempool_alloc(sio_pool, GFP_NOIO);
 		sio->nr_bvecs = 0;
 		sio->len = 0;
+		sio->entry = entry;
 	}
 	bvec_set_folio(&sio->bvecs[sio->nr_bvecs], folio, folio_size(folio), 0);
 	sio->len += folio_size(folio);
@@ -388,7 +387,8 @@ static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
 	}
 }
 
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		     swp_entry_t entry)
 {
 	VM_BUG_ON_FOLIO(!folio_test_swapcache(folio), folio);
 
@@ -410,9 +410,9 @@ void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	 * swap_read_folio(). But the write path opens no pressure window,
 	 * so there is nothing to order this against.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, WRITE))
+	if (ctx->sio && !swap_can_merge(ctx, folio, entry, WRITE))
 		swap_write_submit(ctx);
-	swap_add_folio(ctx, folio, WRITE);
+	swap_add_folio(ctx, folio, entry, WRITE);
 }
 
 /*
@@ -493,7 +493,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 	 * window opens, so that each batch is billed for its own read
 	 * rather than for the next folio's lookup and decompression.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, READ))
+	if (ctx->sio && !swap_can_merge(ctx, folio, folio->swap, READ))
 		swap_read_submit(ctx);
 
 	/*
@@ -531,7 +531,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 
 	/* We have to read from slower devices. Increase zswap protection. */
 	zswap_folio_swapin(folio);
-	swap_add_folio(ctx, folio, READ);
+	swap_add_folio(ctx, folio, folio->swap, READ);
 
 	/*
 	 * Synchronous devices do the whole read at submission time, submit
@@ -563,8 +563,6 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 	bool failed = ret != sio->len;
 
 	if (failed) {
-		struct folio *folio = bvec_folio(&sio->bvecs[0]);
-
 		/*
 		 * In the case of swap-over-nfs, this can be a temporary failure
 		 * if the system has limited memory for allocating transmit
@@ -572,7 +570,7 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 		 * folio_rotate_reclaimable but rate-limit the messages.
 		 */
 		pr_err_ratelimited("Write error %ld on dio swapfile (%llu)\n",
-				   ret, swap_dev_pos(folio->swap));
+				   ret, swap_dev_pos(sio->entry));
 	}
 
 	swap_write_end(sio, failed);
@@ -644,7 +642,7 @@ static void swap_bdev_submit_write(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_WRITE | REQ_SWAP);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 	bio_associate_blkg_from_folio(bio, bio_first_folio_all(bio));
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
@@ -673,7 +671,7 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_READ);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
 		/*
@@ -691,13 +689,15 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	}
 }
 
-static bool swap_bdev_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+static bool swap_bdev_can_merge(struct folio *folio, swp_entry_t entry,
+				struct swap_iocb *sio, int rw)
 {
-	if (swap_folio_sector(folio) !=
-	    swap_folio_sector(prev_folio) + (prev_folio_size >> SECTOR_SHIFT))
+	if (swap_entry_sector(entry) !=
+	    swap_entry_sector(sio->entry) + (sio->len >> SECTOR_SHIFT))
 		return false;
-	if (rw == WRITE && !folio_blkg_can_merge(folio, prev_folio))
+	if (rw == WRITE &&
+	    !folio_blkg_can_merge(folio,
+				  bvec_folio(&sio->bvecs[sio->nr_bvecs - 1])))
 		return false;
 	return true;
 }
@@ -713,7 +713,7 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 	struct swap_iocb *sio = ctx->sio;
 
 	init_sync_kiocb(&sio->iocb, ctx->sis->swap_file);
-	sio->iocb.ki_pos = swap_dev_pos(bvec_folio(&sio->bvecs[0])->swap);
+	sio->iocb.ki_pos = swap_dev_pos(sio->entry);
 	if (rw == WRITE)
 		sio->iocb.ki_complete = swap_fs_write_complete;
 	else
@@ -724,11 +724,10 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 }
 EXPORT_SYMBOL_GPL(swap_fs_prepare_rw);
 
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t entry,
+		       struct swap_iocb *sio, int rw)
 {
-	return swap_dev_pos(folio->swap) ==
-		swap_dev_pos(prev_folio->swap) + prev_folio_size;
+	return swap_dev_pos(entry) == swap_dev_pos(sio->entry) + sio->len;
 }
 EXPORT_SYMBOL_GPL(swap_fs_can_merge);
 
diff --git a/mm/swap.h b/mm/swap.h
index d488a69c2809..8979e8a7eb42 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -259,7 +259,8 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio);
 void swap_read_submit(struct swap_io_ctx *ctx);
 void swap_write_submit(struct swap_io_ctx *ctx);
 int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		     swp_entry_t entry);
 
 /* linux/mm/swap_state.c */
 extern struct address_space swap_space __read_mostly;
diff --git a/mm/swapfile.c b/mm/swapfile.c
index c66b4bbc3af7..e15b20274dfb 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -504,6 +504,19 @@ sector_t swap_folio_sector(struct folio *folio)
 	return sector << (PAGE_SHIFT - 9);
 }
 
+sector_t swap_entry_sector(swp_entry_t entry)
+{
+	struct swap_info_struct *sis = __swap_entry_to_info(entry);
+	struct swap_extent *se;
+	sector_t sector;
+	pgoff_t offset;
+
+	offset = swp_offset(entry);
+	se = offset_to_swap_extent(sis, offset);
+	sector = se->start_block + (offset - se->start_page);
+	return sector << (PAGE_SHIFT - 9);
+}
+
 /*
  * swap allocation tell device that a cluster of swap can now be discarded,
  * to allow the swap device to optimize its wear-levelling.
diff --git a/mm/zswap.c b/mm/zswap.c
index 52f350b2c452..b6a328ab787a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1167,7 +1167,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	folio_put(folio);
 
 	/* start writeback */
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 
 	return 0;
 
-- 
2.54.0


