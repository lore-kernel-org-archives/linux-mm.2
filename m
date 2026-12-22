Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8892D606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZNhvnM+M
Received: by kanga.kvack.org (Postfix)
	id 496606B05E3; Mon, 21 Dec 2026 22:18:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46E066B05E4; Mon, 21 Dec 2026 22:18:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30E0D6B05E5; Mon, 21 Dec 2026 22:18:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B624A6B05E3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:31 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F32BBA02AB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:30 +0000 (UTC)
X-FDA: 85570161222.25.70EC0A4
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6BDC220005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:29 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ZNhvnM+M;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909509;
	b=v7adW87uiQNxhQjYjqOoMtR2mehCiqDf7mpOo5MHnvnrYogMu7z0FpRCJl+Fv+ApL1jbyX
	kAeWIYwKfooK7rbLYiEHfDPV/2LNnvdBe2+8pe8+004E3ioy7+09mIGam5zMZW8WWZMu1Y
	Iaw99piPB7uIY1lBb2UEwI5Uz6UYnRM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FAxdh95kStYS1DxC15o3/FsmWrPSM/IcUzf0mcmnyYE=;
	b=xY6uYdfgvjLnbrxJCwGtavHybHHlkaxck7eXBIZZD+p6kIIiggOy34DYiz9CFu42uFWhp6
	fsMfcT2VOGHucMSsh0YS7+yUN8VR39gzioPFYK5Wzkvzou+GfkAWigEI/8wcJqVucEjR8i
	jv5SkSpSmLN2hd97CVM42XaxJuSYjhc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ZNhvnM+M;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=FAxdh95kStYS1DxC15o3/FsmWrPSM/IcUzf0mcmnyYE=; b=ZNhvnM+MbKdFpehVtYpCqHKRhu
	yGINFhRpWJrjl8CG10O7UP0pYFT7LT53wWD+goJz7DVQGm6a19z1D1Nyi2gVlssejCwTzIYYd+oAI
	37w4qJqu3VbnqLlpiFu0XJHNh7NPSXPauj3yiv+3UZf8E1FNHx1HFV9r3lB79v7Yg2CS4lK/XFanP
	9jfIFDqI3MkpVhrZnzZJIiSa09OZZfZkR12uXQG2xGrp0O5r3gODr2oGAeszH44uZEHtfGp+fwuJE
	OBo4Kz9bSXYXFb5y8oB6x/y//rW5AoPlHyzWt1/S2CWsqH+9dBWEd2meSpC3CYunBJ/D4GtGyOxyp
	IGVdaVyw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOS-00000009Yqd-0mW7;
	Tue, 22 Dec 2026 03:18:28 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 44/45] maple_tree: read node->parent once in mas_ascend()
Date: Mon, 21 Dec 2026 22:16:36 -0500
Message-ID: <20261222031645.121343-45-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bn6qmtmfu7g1z9tgx9qzwtx5yesdu4yg
X-Rspam-User:
X-Rspamd-Queue-Id: 6BDC220005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909509-249594
X-HE-Meta: U2FsdGVkX19/Kst7RwjCyyNjEgiIY0nGhHRYxY1xifm0zqb3+7fJU6e0v7waRVKTQQ788QmWwWmaktu8ti09CNHqTMi1CEoHtemBZlFUCbT0JwqkMFopzuGVPLveHmnapcgavzfQmZ1on+k7EtOVPG2rEM3jFOlOFczdNZhEVY3Psz1Dfi4aMjsWtKdiantIPpw8fW0xOCbQCJcJUllfr3PRxqkAwypTBOmwXZ9e5oYgLTRzuy9Xh6mdvqP9ubGKl+VxlCihebMVttCOFwtE/9LpMc5pxKc57/+ugDebes9Z4o3GxwleqJHwSU2tDYJJJ4yB/A259YCb9t3k42tB7o5ZoNcgabf2yBK5AGLmiTvuDQX6dURxSZWd4Pk9btTPbwnNQFwBWLpApxdJ9WjD8BuN5Mns9ftBzS0jhUrIF3HD6IBSk8smDFPGg6lDkX1YohcUIvQwNr3VTy4tDWjjpL2MQ04ofRlC7opRxfmO78a9fieBZT4SpqUp1B7rNusQcMzizSs5Gl1x7KFwRUxax2DhoThoMm6IwGJua4E0gh7tdaUpRIQZg8i48auvRZyHXUTV2O2C0WtrdWimsLaL6GagrHmmKUojZwxW1i0UOObrOHj0puLHszF+3AWoHB+s/GAVDtfHZ/pl63qah1iNBNUU91qL67Aa7lnsiMzje7J84rwm7SwMm0ES0vHVmsbAD3Rn/R0pMfvpu7h643Dg1b/l22qNjhQsSab98rZgufRLZDIQXcqXUTO/O2eQ+blrtwGM18N7pBqntdt52iSGT1YXufaI8KyISzAzpMX5EW0QzTuleIgOGv7f/nHk0v6T0LiMiqhR971JxLshMGQ5Pn3hBnsxYzDxSgzTf9Ib/jYNsrKHOOawunGEAi7T2nQXmxelLJAkjyRtrbAB6YBko1nIUVqL59Jz5U7ERznGH7Vc/pOaR/T75M+5jtT9XA57v+qW+QgNcUqOADrpKno
 k9p3nHQ8
 VT61Ds86mDLsHckUD3gbhuSBWFtSovRjRmO/v8iyx01PnTFXLVcPsd/GyE4dTbhfYTtpHFVBgIO20mVL7WrF4DSZ+SNk3J/YxApqWdrNamF69UMJU2sr/7MmTta7flLrdEAaKdAwbX8UqUhPECqNjhw4o7w2MCG+obmrTrBw5ed9UH02Se9t9CTQUwttnkXvV9QY90DBS07nydDX91h+L50qmkRVJwZVY7Dy7wK5gvR4uPt0mWr4YfignlTX7t84DYVWpsEuFd8EmH9feazgdWgP07hq6S5U2WqlbvSv7Tg1VlWWuTt2gaauiMJn3qucqAGuvVyxvwABHMOK1DRxMhzqUE2WCc3jxJS/tq1RgahxEMa6ACPe1sAy82585a82bTy9q6aOLDuYDeOilkKxJMl7UCpVPAFLmCIbSm1UACq0fG6YQeiFwYFGrLE0GxhmspOiMd0uUegkItO44o9utgr5mrbZvYMPNU3N19xgUhnEnjZWocunbEZ5OqaY0DJnbFLBIrreabUJGdQb5Jdh3G6zRJ+MO/eN4bJT/SWT2Qe1MFHPrpT/bZuuffPGfcQ3E86As
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas_ascend() read node->parent multiple times while decoding the parent
pointer, type, and slot.  Under RCU, a concurrent reparent between a 32-bit
and 64-bit node could tear those reads and read past the pivot array.  The
ascent loop also missed liveness and MA_ROOT_PARENT checks on parents.

Decode parent, type, and slot from a single READ_ONCE() snapshot of
node->parent via ma_parent() and mas_decode_parent(), paired with
WRITE_ONCE() updates and smp_rmb() before checking for dead nodes.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 217 ++++++++++++++++++++++++++++++-----------------
 1 file changed, 138 insertions(+), 79 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 847c5b385f5ff..971c07393506a 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -297,13 +297,26 @@ static inline struct maple_node *mas_mn(const struct ma_state *mas)
 	return mte_to_node(mas->node);
 }
 
+static __always_inline unsigned long ma_parent(const struct maple_node *node)
+{
+	return (unsigned long)READ_ONCE(node->parent);
+}
+
+static __always_inline void ma_set_parent(struct maple_node *node,
+					  unsigned long pval)
+{
+	WRITE_ONCE(node->parent, ma_parent_ptr(pval));
+}
+
 /*
  * mte_set_node_dead() - Set a maple encoded node as dead.
  * @mn: The maple encoded node.
  */
 static inline void mte_set_node_dead(struct maple_enode *mn)
 {
-	mte_to_node(mn)->parent = ma_parent_ptr(mte_to_node(mn));
+	struct maple_node *node = mte_to_node(mn);
+
+	ma_set_parent(node, (unsigned long)node);
 	smp_wmb(); /* Needed for RCU */
 }
 
@@ -429,19 +442,9 @@ static inline unsigned long mte_parent_slot_mask(unsigned long parent)
 	return MAPLE_PARENT_16B_SLOT_MASK;
 }
 
-/*
- * mas_parent_type() - Return the maple_type of the parent from the stored
- * parent type.
- * @mas: The maple state
- * @enode: The maple_enode to extract the parent's enum
- * Return: The node->parent maple_type
- */
-static inline
-enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
+static __always_inline
+enum maple_type mas_pval_type(const struct ma_state *mas, unsigned long p_type)
 {
-	unsigned long p_type;
-
-	p_type = (unsigned long)mte_to_node(enode)->parent;
 	if (WARN_ON(p_type & MAPLE_PARENT_ROOT))
 		return 0;
 
@@ -457,6 +460,83 @@ enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
 	return 0;
 }
 
+static __always_inline unsigned char ma_pval_slot(unsigned long val)
+{
+	if (unlikely(val & MA_ROOT_PARENT))
+		return 0;
+
+	/*
+	 * Okay to use MAPLE_PARENT_16B_SLOT_MASK as the last bit will be lost
+	 * by shift if the parent shift is MAPLE_PARENT_SLOT_SHIFT
+	 */
+	return (val & MAPLE_PARENT_16B_SLOT_MASK) >> mte_parent_shift(val);
+}
+
+static __always_inline struct maple_node *ma_pval_parent(unsigned long val)
+{
+	return (void *)(val & ~MAPLE_NODE_MASK);
+}
+
+struct ma_parent {
+	struct maple_node *node;
+	unsigned long pval;
+	enum maple_type type;
+	unsigned char slot;
+};
+
+static __always_inline int
+mas_decode_parent(const struct ma_state *mas, const struct maple_node *node,
+		  unsigned long pval, struct ma_parent *p)
+{
+	struct maple_node *parent = ma_pval_parent(pval);
+
+	if (unlikely(parent == node))
+		return 1;
+
+	p->type = mas_pval_type(mas, pval);
+	if (unlikely(!p->type))
+		return 1;
+
+	p->node = parent;
+	p->pval = pval;
+	p->slot = ma_pval_slot(pval);
+	return 0;
+}
+
+/*
+ * mas_load_parent() - Load @enode's parent word once into @p.
+ *
+ * Return: false if @enode is the root node.
+ */
+static __always_inline bool
+mas_load_parent(const struct ma_state *mas, const struct maple_enode *enode,
+		struct ma_parent *p)
+{
+	unsigned long pval = ma_parent(mte_to_node(enode));
+
+	p->pval = pval;
+	if (pval & MA_ROOT_PARENT)
+		return false;
+
+	p->node = ma_pval_parent(pval);
+	p->type = mas_pval_type(mas, pval);
+	p->slot = ma_pval_slot(pval);
+	return true;
+}
+
+/*
+ * mas_parent_type() - Return the maple_type of the parent from the stored
+ * parent type.
+ * @mas: The maple state
+ * @enode: The maple_enode to extract the parent's enum
+ * Return: The node->parent maple_type
+ */
+static __always_inline
+enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
+{
+	return mas_pval_type(mas, ma_parent(mte_to_node(enode)));
+}
+
 /*
  * mte_parent_slot() - get the parent slot of @enode.
  * @enode: The encoded maple node.
@@ -466,16 +546,7 @@ enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
 static __always_inline
 unsigned int mte_parent_slot(const struct maple_enode *enode)
 {
-	unsigned long val = (unsigned long)mte_to_node(enode)->parent;
-
-	if (unlikely(val & MA_ROOT_PARENT))
-		return 0;
-
-	/*
-	 * Okay to use MAPLE_PARENT_16B_SLOT_MASK as the last bit will be lost
-	 * by shift if the parent shift is MAPLE_PARENT_SLOT_SHIFT
-	 */
-	return (val & MAPLE_PARENT_16B_SLOT_MASK) >> mte_parent_shift(val);
+	return ma_pval_slot(ma_parent(mte_to_node(enode)));
 }
 
 /*
@@ -487,8 +558,7 @@ unsigned int mte_parent_slot(const struct maple_enode *enode)
 static __always_inline
 struct maple_node *mte_parent(const struct maple_enode *enode)
 {
-	return (void *)((unsigned long)
-			(mte_to_node(enode)->parent) & ~MAPLE_NODE_MASK);
+	return ma_pval_parent(ma_parent(mte_to_node(enode)));
 }
 
 /*
@@ -503,7 +573,7 @@ static __always_inline bool ma_dead_node(const struct maple_node *node)
 
 	/* Do not reorder reads from the node prior to the parent check */
 	smp_rmb();
-	parent = (void *)((unsigned long) node->parent & ~MAPLE_NODE_MASK);
+	parent = ma_pval_parent(ma_parent(node));
 	return (parent == node);
 }
 
@@ -835,7 +905,7 @@ void mas_set_parent_slots(struct ma_state *mas, struct maple_enode *parent,
 		struct maple_enode *child;
 
 		child = mt_slot_locked(mas->tree, slots, i);
-		mte_to_node(child)->parent = ma_parent_ptr(pval);
+		ma_set_parent(mte_to_node(child), pval);
 	}
 }
 
@@ -920,37 +990,35 @@ static inline void mas_descend(struct ma_state *mas)
  */
 static int mas_ascend(struct ma_state *mas)
 {
-	struct maple_enode *p_enode; /* parent enode. */
-	struct maple_enode *a_enode; /* ancestor enode. */
 	struct maple_node *a_node; /* ancestor node. */
 	struct maple_node *p_node; /* parent node. */
-	unsigned char a_slot;
-	enum maple_type a_type;
+	struct ma_parent p;
+	unsigned long pval;
 	unsigned long min, max;
 	unsigned long *pivots;
 	bool set_max = false, set_min = false;
 
 	a_node = mas_mn(mas);
-	if (ma_is_root(a_node)) {
+	pval = ma_parent(a_node);
+	if (pval & MA_ROOT_PARENT) {
 		mas->offset = 0;
 		return 0;
 	}
 
-	p_node = mte_parent(mas->node);
-	if (unlikely(a_node == p_node))
+	if (unlikely(mas_decode_parent(mas, a_node, pval, &p)))
 		return 1;
 
-	a_type = mas_parent_type(mas, mas->node);
-	mas->offset = mte_parent_slot(mas->node);
-	a_enode = mt_mk_node(p_node, a_type);
+	p_node = p.node;
+	mas->offset = p.slot;
+	mas->node = mt_mk_node(p_node, p.type);
 
-	/* Check to make sure all parent information is still accurate */
-	if (p_node != mte_parent(mas->node))
+	/* Pairs with smp_wmb() in mte_set_node_dead(). */
+	smp_rmb();
+	pval = ma_parent(p_node);
+	if (unlikely(ma_pval_parent(pval) == p_node))
 		return 1;
 
-	mas->node = a_enode;
-
-	if (mte_is_root(a_enode)) {
+	if (pval & MA_ROOT_PARENT) {
 		mas->max = ULONG_MAX;
 		mas->min = 0;
 		return 0;
@@ -972,34 +1040,33 @@ static int mas_ascend(struct ma_state *mas)
 	if (mas->max == ULONG_MAX)
 		set_max = true;
 
-	do {
-		p_enode = a_enode;
-		a_type = mas_parent_type(mas, p_enode);
-		a_node = mte_parent(p_enode);
-		a_slot = mte_parent_slot(p_enode);
-		a_enode = mt_mk_node(a_node, a_type);
-		pivots = ma_pivots(a_node, a_type);
-
-		if (unlikely(ma_dead_node(a_node)))
+	a_node = p_node;
+	while (!set_min || !set_max) {
+		if (unlikely(mas_decode_parent(mas, a_node, pval, &p)))
 			return 1;
 
-		if (!set_min && a_slot) {
+		a_node = p.node;
+		pivots = ma_pivots(a_node, p.type);
+
+		if (!set_min && p.slot) {
 			set_min = true;
-			min = pivots[a_slot - 1] + 1;
+			min = pivots[p.slot - 1] + 1;
 		}
 
-		if (!set_max && a_slot < mt_pivots[a_type]) {
+		if (!set_max && p.slot < mt_pivots[p.type]) {
 			set_max = true;
-			max = pivots[a_slot];
+			max = pivots[p.slot];
 		}
 
-		if (unlikely(ma_dead_node(a_node)))
+		/* Pairs with smp_wmb() in mte_set_node_dead(). */
+		smp_rmb();
+		pval = ma_parent(a_node);
+		if (unlikely(ma_pval_parent(pval) == a_node))
 			return 1;
 
-		if (unlikely(ma_is_root(a_node)))
+		if (unlikely(pval & MA_ROOT_PARENT))
 			break;
-
-	} while (!set_min || !set_max);
+	}
 
 	mas->max = max;
 	mas->min = min;
@@ -1517,20 +1584,17 @@ static inline void mas_parent_gap(struct ma_state *mas, unsigned char offset,
 		unsigned long new)
 {
 	unsigned long meta_gap = 0;
-	struct maple_node *pnode;
-	struct maple_enode *penode;
+	struct ma_parent p;
 	unsigned long *pgaps;
 	unsigned char meta_offset;
-	enum maple_type pmt;
 
-	pnode = mte_parent(mas->node);
-	pmt = mas_parent_type(mas, mas->node);
-	penode = mt_mk_node(pnode, pmt);
-	pgaps = ma_gaps(pnode, pmt);
+	if (!mas_load_parent(mas, mas->node, &p))
+		return;
 
 ascend:
-	MAS_BUG_ON(mas, pmt != maple_arange_64);
-	meta_offset = ma_meta_gap(pnode);
+	MAS_BUG_ON(mas, p.type != maple_arange_64);
+	pgaps = ma_gaps(p.node, p.type);
+	meta_offset = ma_meta_gap(p.node);
 	meta_gap = pgaps[meta_offset];
 
 	pgaps[offset] = new;
@@ -1542,21 +1606,16 @@ static inline void mas_parent_gap(struct ma_state *mas, unsigned char offset,
 		if (meta_gap > new)
 			return;
 
-		ma_set_meta_gap(pnode, pmt, offset);
+		ma_set_meta_gap(p.node, p.type, offset);
 	} else if (new < meta_gap) {
-		new = ma_max_gap(pnode, pgaps, pmt, &meta_offset);
-		ma_set_meta_gap(pnode, pmt, meta_offset);
+		new = ma_max_gap(p.node, pgaps, p.type, &meta_offset);
+		ma_set_meta_gap(p.node, p.type, meta_offset);
 	}
 
-	if (ma_is_root(pnode))
+	if (!mas_load_parent(mas, mt_mk_node(p.node, p.type), &p))
 		return;
 
-	/* Go to the parent node. */
-	pnode = mte_parent(penode);
-	pmt = mas_parent_type(mas, penode);
-	pgaps = ma_gaps(pnode, pmt);
-	offset = mte_parent_slot(penode);
-	penode = mt_mk_node(pnode, pmt);
+	offset = p.slot;
 	goto ascend;
 }
 
@@ -1626,7 +1685,7 @@ static inline void mas_put_in_tree(struct ma_state *mas,
 	void __rcu **slots;
 
 	if (mte_is_root(mas->node)) {
-		mas_mn(mas)->parent = ma_parent_ptr(mas_tree_parent(mas));
+		ma_set_parent(mas_mn(mas), mas_tree_parent(mas));
 		rcu_assign_pointer(mas->tree->ma_root, mte_mk_root(mas->node));
 		mt_set_height(mas->tree, new_height);
 	} else {
-- 
2.47.3


