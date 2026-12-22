Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94F0B606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DJzK/yvy
Received: by kanga.kvack.org (Postfix)
	id 580AE6B05DF; Mon, 21 Dec 2026 22:18:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 558D26B05E1; Mon, 21 Dec 2026 22:18:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35C1A6B05E2; Mon, 21 Dec 2026 22:18:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 83BD76B05DF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:23 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id ED6CC801A4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:21 +0000 (UTC)
X-FDA: 85570160802.05.4E89F6A
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf05.hostedemail.com (Postfix) with ESMTP id 71D0110000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:20 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="DJzK/yvy";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf05.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909500;
	b=ecUJ7HeHSQCxiL8yjz8lM0Gd3JrnWD/NrZoua+oJdX1TGDq61doUgsFd9leUbqIn7AW74n
	TkKLEThJKbLF5QdhjsrGhimM8Sr+E3NDbMTPlWU2PklG+mefHCbWGOBePr7LCRf5DAj+Jh
	Y6BZSPCMv+Og09dvcpqqPuVzEp9WVes=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909500;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mSx6h3dyppt+ZWmVXmqPkyWmsnlNfXK92+B/w9z489g=;
	b=v0ncEMOE7bPcMweDhhKxeQa1R/KHniqDhHiQfYPzPGYGFJq/oNtVcQpGb3z9JMI2IC5j9A
	eWt17IdNiaX0wMoAby09ZFF44ZpAKrPThH/x2pqld18wUvs3r1RgEOKx7sVdHHeic+EVJu
	4Z9Gkc4941sS6+JUr4cIoPjNTlqTCc4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="DJzK/yvy";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf05.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=mSx6h3dyppt+ZWmVXmqPkyWmsnlNfXK92+B/w9z489g=; b=DJzK/yvyxd0BbTbsiBjsVmTjlM
	86ZBLnsWTAUh+hcQUVSqaAsZu3Tbt/gSnJ6Ju2+xr2t9dRJjzVuy65UqMlURJT5O2nPUcTSGpTSxt
	EXPOU+4sm2QY1BK1n4TU5dk97ros265poP6FkorQFVPae1WXdCHmmq8X4RK7QJ4YTaLgkDJyhAYTU
	/ZVB6lyd1Dz/yIipRUvGAM104AQHoHki9M8gqri1VJMl3a/GGO1agf5/e1GgiNvdlLJ4j7hE9mV5A
	ODWSof40zj/2TwLvRPm3ZWsNyHuiFawYhQnivAiR59qASGt3gx/dyAgWos6oELIxQJhMBIiPJz9wY
	AU8b5Gsw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOJ-00000009YnH-1kup;
	Tue, 22 Dec 2026 03:18:19 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 40/45] maple_tree: copy child leaves directly in mas_dup_alloc()
Date: Mon, 21 Dec 2026 22:16:32 -0500
Message-ID: <20261222031645.121343-41-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eq819y5cdmibc9f8gfxkonm9zknxgxq1
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 71D0110000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797909500-133453
X-HE-Meta: U2FsdGVkX18AMtQ93bknTJAniaY0NyDkglTXCpMYlvSO7Rs9cIR6D3uLeRFjwtZvzRYbmPi6y6z/BCl6X8r/iG1IO3uk36hC7OdEgOrlVCAyOVciOTQI9H1S8oPgPYM/ocUZlAlGpUbD76n0Wn9qeQ3uD9zvbNUYGR0g7xfFFEPCz4JLZdg6y16OHN5goudKT3rtIwrnHU+kYLOaOkxSZ9vySEjq6xwR++LLVzu+59KIGBLiOdELKKH52s5bZ4Ki2mb+SQKwqrsiGfZatRb1I8T12ws99hO9kppHMEe6Ccw2BuGKuEddnlQblar1yxc20LBc1od0f5or3H/q+vWJo4ImbEOqO5ifJHCXYkdQP0eVSNF8Q6RKQ0oxLnAsCNScLVF1+XTM772YciWwenZsHAvrT9l6BWO73OFxPocOKu3n2F8oIjXTwLGmvO8T0ht2CzYLsEQdxLw6JPkgaWjIDXSFDNEBfbQIlBPNsUR4fgRoo76AZiSj4Tm0V/LR1BlYOoPlH24u3fnJJ2xSWcXV23/oB2A7D8DFsOzz5oOG22WoXgdzWU67Le0QnN8+fi4yzjOJPjSkk5MRNOgrKJXT5oPejknn55t4wwt8r7yhbLm6pi9Yu2dgMBYKTvJMrzUD6AaZHsSzpOpv9Y4tib/XdaSLHOsp89JJvPI1P2oDZ2up4mpyrH6F5oCpheaINsHUWll0amSV+7/zQreF4kUqbzzkmjPAP9HZn23rHalpWeKbBnbCSVkFXGHeDfXQ/3FBnSwq2ER2Tlzjzs1ErcZO9+/kbDuP6y7TAK3+DodEh0odS4WRPRa1UjAvAPU3UG4XqKdzKsoyNKYhiv3VJR0dsiYryzJQVNBoD0wjdAHfSd6CUnUX1Heed0WN0xLqeMbTCHwRf/r/94QDPVv064L8ALuuhV+Kx9VvAU0OSyxpkU+1UZF6//ZVDu+nP1uTQ1crP9HmTjdNoEuVa4L1rQJ
 /RKb53tt
 ULvvZPMhGyG39yqHl5VBz6HypcbeDQyjvmn2UT1ya40U1uMqbz18DDFBrGFyNT6cSDRtGChOd2zGxfeYsUFAUyVCEIZQa1oV9PXxYtLZobXYuGyDBIWFRQlcXvxvlHqXObD8hxMfGZAdF7b2rpX7Bm3O2OXB0jr1N4N1sd2lH/mD7x9RQjxqq61+7ROWlOy0Ci78I58DaQt7tQPUGILfyyHRYom/KSy9L8tHWSleF+AVNmD3zh1TEw8NpQKk/+wKNKJxS4BN5Etny09jGLoaKuxI98Ro7y6IS/SvfdtRZhprwF4tiFjABJABDyroei6jwybvil9JkKVJqS1PoM/Bk4W8yV54igmTegkSoIZJbXDOb5GXPPmd4F45Ydrpc44vyqjce/5grDEFtlv9oedeRhFcd9u5pcXo42yxjEI4WhMQq+TDvTshyCBYYlYX/PaXeoWash+HoEQTfITiaBoOy+49D7FBmdZSV3J79ga3hviZMUzucyIP4qBIEO3MbbAc8hufPiaf6e+a8zJd0z0XuoL6LcRfU/uBOvnSfS4gQIarq4VgkKpEg4gIiYqkm6qyYkTzmPPoHY2H82xBaxDaLgQ27In9wbIFJ4L8c+3NPYGuFahk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avoid descending into and ascending out of every leaf node during tree
duplication.  When mas_dup_alloc() allocates child leaves, copy their
contents and update their parent pointers in place inside the loop.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 56 +++++++++++++++++++++++++++---------------------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 3a998024758d7..d89784927b232 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -52,7 +52,6 @@
  *
  */
 
-
 #include <linux/maple_tree.h>
 #include <linux/xarray.h>
 #include <linux/types.h>
@@ -1119,7 +1118,6 @@ static inline void mas_free(struct ma_state *mas, struct maple_enode *used)
 	ma_free_rcu(mte_to_node(used));
 }
 
-
 #ifdef CONFIG_LOCKDEP
 static struct lockdep_map *mas_lockdep_map(struct ma_state *mas)
 {
@@ -2145,7 +2143,6 @@ static inline void mas_wmb_replace(struct ma_state *mas, struct maple_copy *cp)
 	mtree_range_walk(mas);
 }
 
-
 /*
  * cp_leaf_init() - Initialize a maple_copy node for the leaf level of a
  * spanning store
@@ -2254,7 +2251,6 @@ static inline void push_data_sib(struct maple_copy *cp, struct ma_state *mas,
 	if (mte_is_root(mas->node))
 		goto no_push;
 
-
 	*sib = *parent;
 	if (sib->offset) {
 		sib->offset--;
@@ -4325,7 +4321,6 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty)
 	if (entry)
 		return entry;
 
-
 	if (!empty) {
 		if (mas->last >= max) {
 			mas->status = ma_overflow;
@@ -4754,7 +4749,6 @@ int mas_empty_area_rev(struct ma_state *mas, unsigned long min,
 
 	last = mas->node;
 
-
 	/* The start of the window can only be within these values. */
 	mas->index = min;
 	mas->last = max;
@@ -6305,24 +6299,30 @@ static inline void mas_copy_node(struct ma_state *mas, struct ma_state *new_mas,
 }
 
 /*
- * mas_dup_alloc() - Allocate child nodes for a maple node.
+ * mas_dup_alloc() - Allocate child nodes for a maple node, copying leaves.
  * @mas: The maple state of source tree.
  * @new_mas: The maple state of new tree.
  * @gfp: The GFP_FLAGS to use for allocations.
  *
  * This function allocates child nodes for @new_mas->node during the duplication
- * process. If memory allocation fails, @mas is set to -ENOMEM.
+ * process, and copies them directly when they are leaves.  If memory allocation
+ * fails, @mas is set to -ENOMEM.
+ *
+ * Return: true if the children were leaves (already copied), false otherwise.
  */
-static inline void mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
+static inline bool mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
 		gfp_t gfp)
 {
 	struct maple_node *node = mte_to_node(mas->node);
 	struct maple_node *new_node = mte_to_node(new_mas->node);
+	unsigned long pval = (unsigned long)ma_parent_ptr(new_node);
+	struct maple_enode *enode;
 	enum maple_type type;
 	unsigned char count, i;
 	void __rcu **slots;
 	void __rcu **new_slots;
 	unsigned long val;
+	bool leaves;
 
 	/* Allocate memory for child nodes. */
 	type = mte_node_type(mas->node);
@@ -6330,12 +6330,15 @@ static inline void mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
 	count = mas->node_request = mas_data_end(mas) + 1;
 	mas_alloc_nodes(mas, gfp);
 	if (unlikely(mas_is_err(mas)))
-		return;
+		return false;
 
 	slots = ma_slots(node, type);
+	leaves = mte_is_leaf(mt_slot_locked(mas->tree, slots, 0));
 	for (i = 0; i < count; i++) {
-		val = (unsigned long)mt_slot_locked(mas->tree, slots, i);
-		val &= MAPLE_NODE_MASK;
+		struct maple_node *child = mas_pop_node(mas);
+
+		enode = mt_slot_locked(mas->tree, slots, i);
+		val = (unsigned long)enode & MAPLE_NODE_MASK;
 		/*
 		 * Warning, see rcu_assign_pointer() documentation.  Since this
 		 * is a duplication of a tree, there are no readers walking the
@@ -6343,9 +6346,18 @@ static inline void mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
 		 * mas_dup_build().
 		 */
 		RCU_INIT_POINTER(new_slots[i],
-				 ma_mnode_ptr((unsigned long)mas_pop_node(mas) |
-					      val));
+				 ma_mnode_ptr((unsigned long)child | val));
+		if (leaves) {
+			struct maple_node *src = mte_to_node(enode);
+			unsigned long pbits;
+
+			memcpy(child, src, sizeof(struct maple_node));
+			pbits = (unsigned long)src->parent & MAPLE_NODE_MASK;
+			child->parent = ma_parent_ptr(pbits | pval);
+		}
 	}
+
+	return leaves;
 }
 
 /*
@@ -6392,28 +6404,23 @@ static inline void mas_dup_build(struct ma_state *mas, struct ma_state *new_mas,
 	new_mas->min = 0;
 	new_mas->max = ULONG_MAX;
 	root = mte_mk_root(root);
+	mas_copy_node(mas, new_mas, NULL);
+	if (mte_is_leaf(mas->node))
+		goto done;
+
 	while (1) {
-		mas_copy_node(mas, new_mas, parent);
-		if (!mte_is_leaf(mas->node)) {
-			/* Only allocate child nodes for non-leaf nodes. */
-			mas_dup_alloc(mas, new_mas, gfp);
+		if (!mas_dup_alloc(mas, new_mas, gfp)) {
 			if (unlikely(mas_is_err(mas)))
 				goto empty_mas;
 		} else {
-			/*
-			 * This is the last leaf node and duplication is
-			 * completed.
-			 */
 			if (mas->max == ULONG_MAX)
 				goto done;
 
-			/* This is not the last leaf node and needs to go up. */
 			do {
 				mas_ascend(mas);
 				mas_ascend(new_mas);
 			} while (mas->offset == mas_data_end(mas));
 
-			/* Move to the next subtree. */
 			mas->offset++;
 			new_mas->offset++;
 		}
@@ -6423,6 +6430,7 @@ static inline void mas_dup_build(struct ma_state *mas, struct ma_state *new_mas,
 		mas_descend(new_mas);
 		mas->offset = 0;
 		new_mas->offset = 0;
+		mas_copy_node(mas, new_mas, parent);
 	}
 done:
 	/* Specially handle the parent of the root node. */
-- 
2.47.3


