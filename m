Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D78D7606A6A1
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NpKxV1rR
Received: by kanga.kvack.org (Postfix)
	id 35A5D6B05B8; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30B656B05BA; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 227A16B05B8; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E2CC76B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:16 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 02DFC1616C7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:12 +0000 (UTC)
X-FDA: 85570157946.12.3B50771
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6F24E20005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:11 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=NpKxV1rR;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909431;
	b=fEkhQSgAh3q2V2s8s5D88VPnmBaQk4O8vM46ymimHNkZQHG8u7ocL+D6SIDpo1LsjrE4pV
	j1xKTSOPuGZpoD6efYkxpFpKw1OR3iBG7ZD0/nr6STfpU8ci250y5ZuyV4yl8tZS8dEBRT
	Fy0WE45e/dOnlXae1BgqyjjMVrs6gHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909431;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kubPKcJ0nENNeeIJWaIl8cTSt3gP02BEbRG8EBi0tL0=;
	b=yIldD1W2pCCUPXFyVQTQ0XbvO9YN0ropGkGCwhVj5ILzm4p8MN57fJQOYHXEi8DDl+ppRM
	uj5FdytRbpVkDa3y6eoAIkqjpvuvSwL76l9d6d532YJb9US6tM//G8zdmJRn7V21nGyaOC
	ZsCCDsYfbHu7GUv+zk+xpmKtGbPD7uY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=NpKxV1rR;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=kubPKcJ0nENNeeIJWaIl8cTSt3gP02BEbRG8EBi0tL0=; b=NpKxV1rRP6UXh98EDZIrpzuCb2
	mVygyDqvSzLN1p2Gqh4e1KhDfgAjcm/R0lIzLtjNt8aJ68A/4Mkx1sc8+yIT29Jz+uDpn2fKkw0g4
	S3srzfsrsXz0XXBSMDX+jh1FmGdJRJDQCQpiD9eHqEUrGbDzAq/qkJsa6F2Ues98Nb4Rn5tW4J/oC
	yPiBTjljN7xZjxkY4r+xc28cv9pO7EYkT6trLqSK/Y0k6N81t6hh+GV/xJmGPOGd4PdGTdKijnA1f
	+iOjCfgYYCN6M5pGFlwspbRkFVLH+aKxmcpZTetaeUdcUx45tcBRPE7Co3NUNuzvuz9D2ogsZLxx/
	vjMmt7zg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNC-00000009YLF-1hIp;
	Tue, 22 Dec 2026 03:17:10 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 07/45] test_maple_tree: test mas_empty_area() resuming from its first slots
Date: Mon, 21 Dec 2026 22:15:59 -0500
Message-ID: <20261222031645.121343-8-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 6F24E20005
X-Stat-Signature: h9a35b73shhuu1h1bge1ynkc4hszeqmr
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909431-558943
X-HE-Meta: U2FsdGVkX1/NHpEOXOFckudJMDh5V2c+7CLeBpTvXWTGfe3VnWEeZXH2KZYPkgdeydLASnaYoHWpiiKbB1ToLqYdhJLBBIo5eKbyACWQfVjSfNqP99cdC75ChcPoMuKSPC/76bWDF33zRLvstG+02fwwzyUAM4IUdkA2SGXri0x3MtKXTHDkifRXdWslVz9eZjyCTrot8op1wU7HvsrDT/41Hqk+vZyDxtF6jSjtPogCEMWFlW6zF3O00zC536mQgBipUOQvqEbeMfkqWsVNHsRdGTz3lZK8QnmWIWXoGPuST9JWWGfr7+fj7qB1UiAberX4j088svlVbsqyW2xIYLfheTbEZ9h8QgUwsWVmsBqBXCDVInANov1PFTuOn6VAktnGtrx8DO9gwiiT2MyAL5KsJ8O3WKtqJtTzw04yLrA9keyiLtddQWm0auyoiC7RGTG7o6Nzyea96Lbzoa3ZqqdvXnBDHhWEt5CutzFEwAEbxKHsqbiOfnhW/Jy8R2hQ6Lex7VeMZuiUENqyjl/JLnglzqSn0psZ/jmT9+n/AM+0IlPWPMJl+zIh5Z8e0W0F5MArDfVn/BM5L2n28R/beThVyhYQKvxADmR8711nPhAtmtUAT2e7vniwHjB4P0kMBSrT0MtIgCU7BB3g9uBHGIvB66+85UjhJ4CzYFLAyJs8B5R8MgUCs7bdKfiyflR9CVq80SuCM2qNKNmNtDpVzjN/DB1AT2+Plz2/n+yxu/CYIhRmJjhsQtjq6xqkqRkR+UThd9v2/MSN8JP5HJL/LmwcI40w+tQ649qjsaNIj2/tsngWAbmdXeUEvValIoXkqqJdtkBe9GHCjbZO+1rotPOtcpBh2P7Lg28obCtGiEi0ZG46+adoeMUsME/wFInyG8DGfwmevjCKetkhMCdaWpd4t2Y1hohjAN8WADMhnqG/o+vv3aaoJkx1a64gPSTmKBIcGdQOKDG7szsyj/h
 XSRovZWg
 wLbgffD+caTlMzMDgThvhqxv0HZNRRdOEHth+iVYNWZWw7u8vRlHjEscHLHj+5UZ9sZ7fp+mGCyDlDy4O333NmWG6T985bG+c3/rAPPDFPvNeu1yNPSlcGBKcKNKYaU1nXrbwH5/gTYqd59MW6PYHiSMCNvuCCOar9KKbkIE0LvaoLnHOg87gQwVCjLFukkFMrFlvq4d9l/Ys/o1sbN2Dd50s5eXIX1CG6tM7N2yNfiIOYW/zGxrPqVe9kkwTd/rrOUAMxHx8VjIX2v+/asAwKsYh1+BnjTPt2kzSOgIsKvIIQkKjdXVau3UEZUNfoXpc4rGVxBd/EVzDA9zErKy9DT0UQ90nUROOGOcqKhLX8cZ7UDfV6PkSMchiP5jJ2U4Rg8r5KNHV07c1jUxTMTNfmI0xwoQAEt+ycJbyDLyPvvWKV1/Y/Rhrk5/zPXVKYVTs63pV8BWa3ZRBxQHRM99I1E0Y+/I3rKUbizMGsJJkKSpM20ZHvUI+n3ThnmsUSV7q5Xdc70bDs6gFrm6bAN7XTpr/RTkGPXP+93X1YM0kBNIt3yS0GA8dl43aBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check_empty_area_resume() asks for the gap after each value from the slot
of the value, and allocates the IDs between the values in order from one
state.  It runs on an allocation tree: the gap search needs the gap arrays
to descend on any tree with more than one level.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 54 +++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 23 deletions(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 48e08dda4952d..499cd24e54781 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -202,7 +202,6 @@ static noinline void __init check_dup_insert(struct maple_tree *mt,
 	MT_BUG_ON(mt, ret != -EEXIST);
 }
 
-
 static noinline void __init check_index_load(struct maple_tree *mt,
 					     unsigned long index)
 {
@@ -223,7 +222,6 @@ static inline __init int not_empty(struct maple_node *node)
 	return 0;
 }
 
-
 static noinline void __init check_rev_seq(struct maple_tree *mt,
 					  unsigned long max, bool verbose)
 {
@@ -291,7 +289,6 @@ static noinline void __init check_lb_not_empty(struct maple_tree *mt)
 	unsigned long i, j;
 	unsigned long huge = 4000UL * 1000 * 1000;
 
-
 	i = huge;
 	while (i > 4096) {
 		check_insert(mt, i, (void *) i);
@@ -519,7 +516,6 @@ static noinline void __init check_find(struct maple_tree *mt)
 	entry = mt_find(mt, &index, 20);
 	MT_BUG_ON(mt, entry != NULL);
 
-
 	/* Range check.. */
 	/* Insert ULONG_MAX */
 	MT_BUG_ON(mt, mtree_insert_index(mt, ULONG_MAX, GFP_KERNEL));
@@ -587,7 +583,6 @@ static noinline void __init check_find(struct maple_tree *mt)
 	MT_BUG_ON(mt, index != mas.index);
 	MT_BUG_ON(mt, last != mas.last);
 
-
 	mas.status = ma_none;
 	mas.index = ULONG_MAX;
 	mas.last = ULONG_MAX;
@@ -644,7 +639,6 @@ static noinline void __init check_find_2(struct maple_tree *mt)
 	/*MT_BUG_ON(mt, !mtree_empty(mt)); */
 }
 
-
 #if defined(CONFIG_64BIT)
 static noinline void __init check_alloc_rev_range(struct maple_tree *mt)
 {
@@ -770,7 +764,6 @@ static noinline void __init check_alloc_rev_range(struct maple_tree *mt)
 		mt_validate(mt);
 	}
 
-
 	mas_lock(&mas);
 	for (i = 0; i < ARRAY_SIZE(holes); i += 3) {
 #if DEBUG_REV_RANGE
@@ -944,8 +937,6 @@ static noinline void __init check_alloc_range(struct maple_tree *mt)
 		mt_validate(mt);
 	}
 
-
-
 	mas_lock(&mas);
 	for (i = 0; i < ARRAY_SIZE(holes); i += 3) {
 
@@ -1069,8 +1060,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 	MT_BUG_ON(mt, !mt_height(mt));
 	mtree_destroy(mt);
 
-
-
 	/* Overwrite multiple levels at the end of the tree (slot 7) */
 	mt_set_non_kernel(50);
 	check_seq(mt, 400, false);
@@ -1114,7 +1103,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 	MT_BUG_ON(mt, !mt_height(mt));
 	mtree_destroy(mt);
 
-
 	mt_set_non_kernel(50);
 	check_seq(mt, 400, false);
 	check_store_range(mt, 362, 367, xa_mk_value(362), 0);
@@ -1307,7 +1295,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 		MT_BUG_ON(mt, mt_height(mt) < 4);
 	mtree_destroy(mt);
 
-
 	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
 	for (i = 0; i <= 1200; i++) {
 		val = i*10;
@@ -1340,7 +1327,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 		mt_validate(mt);
 	}
 
-
 	check_store_range(mt, 8051, 8051, xa_mk_value(8081), 0);
 	check_store_range(mt, 8052, 8052, xa_mk_value(8082), 0);
 	check_store_range(mt, 8083, 8083, xa_mk_value(8083), 0);
@@ -1513,7 +1499,6 @@ static noinline void __init check_root_expand(struct maple_tree *mt)
 	MA_STATE(mas, mt, 0, 0);
 	void *ptr;
 
-
 	mas_lock(&mas);
 	mas_set(&mas, 3);
 	ptr = mas_walk(&mas);
@@ -1540,7 +1525,6 @@ static noinline void __init check_root_expand(struct maple_tree *mt)
 	mas_unlock(&mas);
 	mtree_destroy(mt);
 
-
 	mt_init_flags(mt, 0);
 	mas_lock(&mas);
 
@@ -1594,7 +1578,6 @@ static noinline void __init check_root_expand(struct maple_tree *mt)
 	MT_BUG_ON(mt, (mas.index != 0) && (mas.last != 0));
 	MT_BUG_ON(mt, ptr != (void *)((unsigned long) check_prev_entry | 2UL));
 
-
 	mas_unlock(&mas);
 }
 
@@ -2369,8 +2352,6 @@ static noinline void __init next_prev_test(struct maple_tree *mt)
 	rcu_read_unlock();
 }
 
-
-
 /* Test spanning writes that require balancing right sibling or right cousin */
 static noinline void __init check_spanning_relatives(struct maple_tree *mt)
 {
@@ -2381,7 +2362,6 @@ static noinline void __init check_spanning_relatives(struct maple_tree *mt)
 		mtree_store_range(mt, i*10, i*10 + 5,
 				  xa_mk_value(i), GFP_KERNEL);
 
-
 	mtree_store_range(mt, 9365, 9955, NULL, GFP_KERNEL);
 }
 
@@ -2403,7 +2383,6 @@ static noinline void __init check_fuzzer(struct maple_tree *mt)
 	mtree_test_store_range(mt, 8, 18, (void *)0x11);
 	mtree_destroy(mt);
 
-
 	/*
 	 * 2. Cause a spanning rebalance of two nodes in root.
 	 * Fixed by setting mast->r->max correctly.
@@ -2685,7 +2664,6 @@ static noinline void __init check_fuzzer(struct maple_tree *mt)
 	mtree_test_load(mt, 22);
 	mtree_destroy(mt);
 
-
 	/*
 	 * 8.  When rebalancing or spanning_rebalance(), the max of the new node
 	 * may be set incorrectly to the final pivot and not the right max.
@@ -3479,7 +3457,6 @@ static noinline void __init check_state_handling(struct maple_tree *mt)
 	MT_BUG_ON(mt, mas.last != 0x2500);
 	MT_BUG_ON(mt, !mas_is_active(&mas));
 
-
 	/* find:active -> active (NULL)*/
 	entry = mas_find(&mas, 0x2700);
 	MT_BUG_ON(mt, entry != NULL);
@@ -3917,6 +3894,33 @@ static noinline void __init check_restart_no_node(struct maple_tree *mt)
 	mt_set_non_kernel(0);
 }
 
+static noinline void __init check_empty_area_resume(struct maple_tree *mt)
+{
+	unsigned long i, loc, next = 0;
+	MA_STATE(mas, mt, 0, 0);
+
+	for (i = 0; i < 1000; i++)
+		mtree_store(mt, i * 2, xa_mk_value(i), GFP_KERNEL);
+
+	mtree_lock(mt);
+	for (i = 0; i < 1000; i++) {
+		mas_set(&mas, i * 2);
+		MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(i));
+		MT_BUG_ON(mt, mas_empty_area(&mas, i * 2 + 1, ULONG_MAX, 1));
+		MT_BUG_ON(mt, mas.index != i * 2 + 1);
+	}
+
+	mas_reset(&mas);
+	for (i = 0; i < 1000; i++) {
+		MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(i), 0, 1999,
+					       &next, GFP_KERNEL));
+		MT_BUG_ON(mt, loc != i * 2 + 1);
+	}
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, mt, 0, 1999, &next,
+				       GFP_KERNEL) != -EBUSY);
+	mtree_unlock(mt);
+}
+
 static DEFINE_MTREE(tree);
 static int __init maple_tree_seed(void)
 {
@@ -4210,6 +4214,10 @@ static int __init maple_tree_seed(void)
 
 	check_restart_no_node(&tree);
 
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+	check_empty_area_resume(&tree);
+	mtree_destroy(&tree);
+
 #if defined(BENCH)
 skip:
 #endif
-- 
2.47.3


