Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D198606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tKtCMaeG
Received: by kanga.kvack.org (Postfix)
	id 008C26B05E1; Mon, 21 Dec 2026 22:18:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C396B05E4; Mon, 21 Dec 2026 22:18:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBBC26B05E5; Mon, 21 Dec 2026 22:18:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5DE946B05E2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:28 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4843AC15A5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:18 +0000 (UTC)
X-FDA: 85570160676.28.2FD93F8
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf26.hostedemail.com (Postfix) with ESMTP id AD7FE140002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:16 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=tKtCMaeG;
	spf=pass (imf26.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909496;
	b=RutEj+sm3PllhvcVDkF6mR4D1H46D6G4Oj7b/5NFYCf7ADwW588Fm+WYFyLnMf65hvxJ6o
	yGaCer4v2c74a5v43LoIWQAeg/JZGMYTUek8iSLO7HhUpQ2OyH2vUvfsoRBpyQaNC9AzfZ
	/mfxlUi/7AiEv0trqp1EOOZkYhPLNDw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Juemm/PzVNf8ZCUsbsaxL5pnTya/UpaM4L6u7Ho4ILE=;
	b=1T2aqiVS9hT2/KEBYEN4OppbG5JkNQIxZ4a1tOJOHpxtb2gvpd8XsKVhLPiwQ1NMVgYJkh
	1SXDnnQJINqdq6GO8asN6xt2YfuOSzavtHR/ntASyCWVbtlEIoI3ZbsOA5mx5fU5Inlu5H
	g7zMDB22qLaWpHM6TPyOg3rhFGw0ja8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=tKtCMaeG;
	spf=pass (imf26.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Juemm/PzVNf8ZCUsbsaxL5pnTya/UpaM4L6u7Ho4ILE=; b=tKtCMaeGpEYx9KDDBWaDx2MPtG
	WpQIiLET1TKIu9cYfNCK/wml8MxFTh72uQQNCPfQFvfpscMp1H36a3wt2vNMF98ZF4YLMPrAntsDz
	0ZhKxG1dBA6i7vaHZ07mnxwWhIvoYSxtnxuZsy+ZHaXWcfvpbUciLvpgCdO7yWhfU4QiUI8e3LPWu
	jCp1RbEhL8MPX/AUSin1aLeImeky3MD3iRz1Wh+nWY674KqtrHKLndsZkQ+nPVRn/52w/w3prDNGa
	gbM5qOFhWHO0HaQB15FCA+ek0vw74OuHtW+u11eDKKEa8bbPIxFCpQTMBdj9sraOL3nQJhLJtMrrn
	Quy1Tu2Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOF-00000009Yle-2TJ7;
	Tue, 22 Dec 2026 03:18:15 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 38/45] maple_tree: avoid touching child leaves on non-RCU destroy
Date: Mon, 21 Dec 2026 22:16:30 -0500
Message-ID: <20261222031645.121343-39-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AD7FE140002
X-Rspam-User:
X-Stat-Signature: 9gzmizb6nyfg9db6iu131rcgtad18e9r
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909496-226842
X-HE-Meta: U2FsdGVkX1+22lJux+E7GIakL8s+b3plwAq55K3BNshZBYDyZqq8+DlAXzkYI7+907E2q1aaV5cQxX2B0uCP6PnvkHhf1cUsLrf3P8FD1TrpI9Cw+XvEFLFD5YqLE/+cNGRQfpBjKyrCcN6BZOBN2oEK3AQRGd9Y6rXKkRcxauXibLmY77UNdRKOQ2W7gJucxYAgXxU6cXsqdxH5k6ljoSQdzvID3QPQZjyUqlBhkOheZknphFBtKW9nkhMRsVHRJGpEhfXHYcDdOTC1ub/pvZh0XAIQLqxvNsl1dwAVjz5peUbx0uvvm47mRFDan2coWvcvOm2SLoWnJtYJtQdRqr2ZUYbIrNgjXMpLXtygPG2iJC28BUKoA7r1OpkGGPTgMXdaviwepFC/SkHSNL1+2aVQ9DxY8wWOQBGMwN19dZZo8ZKRTRGseUohFqW2nLQ8ZftHC/VWrYl8lsndD2yEaaSXa++UyQ+K1c2ccTjO3v6DCBug0jg6ot4QZP+K5DaJBZbLgbKyS7XU4C4a/T91vkLkOUnlZdPEYK554uO35Ft8kAKzHpmcW1MRAX2iXZlsfzYPIDTTRd4uim+p0KqGq340lKAnu5X/6k23bVZnmLHOmUoZbcFk8ksYzCGo8xbn5WHzFKTVVAO6EzNqYMc6oSG18ifxdLuxkshCsCQMMwgsRDKdo+o8SZUV0xYuVYh2sZnawS6i3Lsb7GKRyuQhNEVq8BrQqIXqIoFEqkd1MAR0yFfLtsCa3UobAapQdavoScn+NfLfRzjGnizqlxh0JXfvPulgBznQKFIyD+f77WIOkBuystDksleWghnau2TbmyQpsgueh71Eu5OKhl9qFfpKvi+Tviv1UB2ppoZ2auzzc1MgmDFz5ac8AeEtbN+GAwdbxvQEwdjwXtfY+pvu5YVPLwgKCo/r3A1k4uSjAlJl5kfXx2ZwagELx8rsoM7WBrTnCb1nS/FooqUn8Xw
 SPPC69U6
 tK5zICkd/W0rvekim0YR8adXSYUTbJH9mQ5xXkt8wqDWhQHJ/3VWS3mf9YPYIp+ni2Uw0ltdKrpKIl8d+rsooGaFDHc8/u61jcWH+yTD3dm+twcgE3yDU3kREc0ohSIaYEVXNfKTrySe1jDZduOz2SPHza8GkFW60Vnn1dpnA37zTm2qVy8SJ9Qv8ejN4BOcr7uyjqiFaL7e+S+aZ6jbFhSkbIzTHkB/V1p4tSFZrayeSPAIE+iF6kZauvZBxP9lXgmiPGMJXdmU4ayRo2BGU8zxyomQzPzKyJ07+M90qXUCB9t8g4BNizhnigT6SwXZCkm8fLw5w0WwH+Hu1fHfPirwchl3HjJ34kTPSlhID7qemEYWB8CAQO41IJzeuQzi0PuRHfNHO1KN90nhvwSi+ayHB/CKKM2SNeX5jtoA1Db6QbfVhPkeL67epFVzjs0qEJ8MHiPTySVk7wLD5qXtf9fKn3eRCCuSS1yKQ3HCmCfIbGHQph+cgwCkwhvm3hT1Kx+5KyWoLLD2xvOru4ayizlwx/WlpfIXKMV8r0JCUxDpl8jy0nRhkCv6hZcTnPBosCohj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When freeing nodes without RCU, SLUB frees the pointers in bulk without
inspecting the node memory.  mte_dead_leaves() still dirtied every leaf's
parent and type fields before freeing them, and mte_destroy_descend()
checked mte_dead_node(slots[0]) even on leaves.

Remove maple node encoding bits in the parent slot array with
RCU_INIT_POINTER() when free == true and only check mte_dead_node() on
non-leaf nodes.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 4949428eb8155..3a998024758d7 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4785,18 +4785,19 @@ int mas_empty_area_rev(struct ma_state *mas, unsigned long min,
 EXPORT_SYMBOL_GPL(mas_empty_area_rev);
 
 /*
- * mte_dead_leaves() - Mark all leaves of a node as dead.
+ * mte_dead_leaves() - Mark all leaves of a node as dead, or untag for freeing.
  * @enode: the encoded node
  * @mt: the maple tree
  * @slots: Pointer to the slot array
+ * @free: true if freeing immediately without RCU
  *
  * Must hold the write lock.
  *
- * Return: The number of leaves marked as dead.
+ * Return: The number of leaves in @slots.
  */
 static inline
 unsigned char mte_dead_leaves(struct maple_enode *enode, struct maple_tree *mt,
-			      void __rcu **slots)
+			      void __rcu **slots, bool free)
 {
 	struct maple_node *node;
 	enum maple_type type;
@@ -4811,6 +4812,11 @@ unsigned char mte_dead_leaves(struct maple_enode *enode, struct maple_tree *mt,
 		if (!node || !type)
 			break;
 
+		if (free) {
+			RCU_INIT_POINTER(slots[offset], node);
+			continue;
+		}
+
 		mte_set_node_dead(entry);
 		node->type = type;
 		rcu_assign_pointer(slots[offset], node);
@@ -4905,7 +4911,7 @@ static inline void __rcu **mte_destroy_descend(struct maple_enode **enode,
 		type = mte_node_type(*enode);
 		slots = ma_slots(node, type);
 		next = mt_slot_locked(mt, slots, next_offset);
-		if ((mte_dead_node(next)))
+		if (!mte_is_leaf(next) && mte_dead_node(next))
 			next = mt_slot_locked(mt, slots, ++next_offset);
 
 		mte_set_node_dead(*enode);
@@ -4926,10 +4932,13 @@ static void mt_destroy_walk(struct maple_enode *enode, struct maple_tree *mt,
 	void __rcu **slots;
 	struct maple_node *node = mte_to_node(enode);
 	struct maple_enode *start;
+	unsigned char len;
 
 	if (mte_is_leaf(enode)) {
-		mte_set_node_dead(enode);
-		node->type = mte_node_type(enode);
+		if (!free) {
+			mte_set_node_dead(enode);
+			node->type = mte_node_type(enode);
+		}
 		goto free_leaf;
 	}
 
@@ -4941,9 +4950,11 @@ static void mt_destroy_walk(struct maple_enode *enode, struct maple_tree *mt,
 		unsigned char offset;
 		struct maple_enode *parent, *tmp;
 
-		node->slot_len = mte_dead_leaves(enode, mt, slots);
+		len = mte_dead_leaves(enode, mt, slots, free);
 		if (free)
-			mt_free_bulk(node->slot_len, slots);
+			mt_free_bulk(len, slots);
+		else
+			node->slot_len = len;
 		offset = node->parent_slot + 1;
 		enode = node->piv_parent;
 		if (mte_to_node(enode) == node)
@@ -4965,9 +4976,11 @@ static void mt_destroy_walk(struct maple_enode *enode, struct maple_tree *mt,
 	} while (start != enode);
 
 	node = mte_to_node(enode);
-	node->slot_len = mte_dead_leaves(enode, mt, slots);
+	len = mte_dead_leaves(enode, mt, slots, free);
 	if (free)
-		mt_free_bulk(node->slot_len, slots);
+		mt_free_bulk(len, slots);
+	else
+		node->slot_len = len;
 
 free_leaf:
 	if (free)
-- 
2.47.3


