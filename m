Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBD12606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=enRVIEBL
Received: by kanga.kvack.org (Postfix)
	id 5A5BF6B05C5; Mon, 21 Dec 2026 22:17:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57DC16B05C6; Mon, 21 Dec 2026 22:17:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 46C3E6B05C7; Mon, 21 Dec 2026 22:17:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 19B486B05C5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 639EF801B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:38 +0000 (UTC)
X-FDA: 85570158996.21.9BC8737
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf15.hostedemail.com (Postfix) with ESMTP id E7466A0007
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=enRVIEBL;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909457;
	b=aFDR9Ggy0Y88hEmtGvyJssFjY0kz9RzRowZ7U+5Kbf+XON+1Kt71rk5z+lmaSx5hvkGO/f
	+ZRRvMnXqsKPYgtk5N6h3UkR5mGIShwSP6JpR8oolTrbGFqXWEBMOlxYyBoHBfEfpxfmQS
	+V2Qeq+zOZeQB3iIPX/9XuDBCIWZZI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZDY8b3A1oL5bfQZ2uKzWfxZZoYMamXUThZll67AyKiQ=;
	b=bPdjix1F31ffeGChWJ69lvm6997JxhDHYmHua5TjSkp3lqPY7P2OXWOsf8Vx/ZH7tHVUth
	KLruF2d/xMOU7AR7KP1Qa9XKZ2dfQUrRxruDMJqXTTlm+uDizngoQj92pOZwWhWqbZmCOu
	oBX2cx1rNiZ3h+ybu8AndqJDZXMf4r8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=enRVIEBL;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=ZDY8b3A1oL5bfQZ2uKzWfxZZoYMamXUThZll67AyKiQ=; b=enRVIEBLPHRRFFB8YRCaJWdhBu
	wsiIX6cWSApFttG5HAdUr4lT3Q+R0iXJcad/+igojCSO1tmbj3a45rWSV22UfGj+yQ32ot0G4avav
	yActtz1FlwxGJdwyivm1ZtkW0wrmyyfPgA/NaT+MDum50/oH054nag1Se8h1hqHUAe02v4j87BD87
	Frf+sg50rf38m26XAyTZSFZxsvMrIq4pGWFGs2qQWfeGwbe1lZVNZR3SM49NOHKtW5XAv3j096bTP
	eMGK8hPDU1GJzXpmXkBVdEbgpkdMhu98CX/zcBHrXW6xVqccxkgCDPvg4SA3mJ+5XLSx//sb45grP
	MYbUOHZQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNb-00000009YVO-3atX;
	Tue, 22 Dec 2026 03:17:36 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 19/45] maple_tree: empty tree when NULL store covers whole root leaf
Date: Mon, 21 Dec 2026 22:16:11 -0500
Message-ID: <20261222031645.121343-20-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: n71uxcfdcy8t4abwybu97ugxob8xmqns
X-Rspamd-Queue-Id: E7466A0007
X-HE-Tag: 1797909456-945436
X-HE-Meta: U2FsdGVkX1+5k9PoaAwRUnaku7tst7/knlvf01Kae4bB3+wgq5CfF+tzlrfT0VkYXKXkrqmuKS3IUf/AZhkSz+uVLwSNA5YD9yMpFkuQLLI/7ulpKdT0+0fGlcvL1zoMi+l+JuzWZMObSSxPeNn1Lmwllntb7cqPX1hBzqQ6O7dbwL/fmsdeZLTeQ6nIH3dk2sbs9bqHe3hcM46YHMPDimv4+M62O1RdNm0NTY23IrSk6Iw8OzgNsNp5ZL5p/diyItgSbAm+LP92W8fulHeJyNF0jL0/jhoBdDDlkiTXGFrzqyirhNP29FUdaUREbanj4gyc2M9eSck0EsxdQeCK+ZkS0zRN2OPz3gTyIizUVWLWy++0cyL6NU56EaZ4piIN9mNhnoA8uGPoK3iWol/lIQ1HZygZFUNyhHFVbfbeW/7FU+nMk4Gpii0rWWCTP5Oi8tnHnHLNhVi8C0N6x25FhT1ZyeqE8ZAZsh2mISNzhrmonrVy7noGFaIrw7E3/IuKqfWgL/r4u2mEyVInaRC5xNLispLQUehO8SBz5ftlw8L9nf/GN5XV5q6wVc6DYmasHAXkw4SouTnQAR9Ii8vJ+A6ySmletLQe0izMLgNb6i36va68kUdNbDngFjkrrHt5r6pw3KI+mFctS1DktOLHww//L8eva6qXXtwboz0AuqCbPBbCz3JvSfNbN6NB6PJYoRGBcHZOY+I4rwpB/NGnHeqrE2pPSBTru9v5iUdYt4FCdgd/fWMHr/SxKhluUPADfh5e7NBtojSQ8j5TCs6OtE5AgUEvUarf2S9jZNEBPY9/cJpB7UncXkQZCkJxhqn0g5iiVYw1GHh3Du4UNJCreOSjekdXAfDO74XWKubaYj2DN4XuLkQDbTh3XVAKeGJ93U/Sc98zSXjhQo6yAbokdvgTHWeLGBfFklzSDryIQJgcSkeH+QNTMRpXiWAVYDoKLRhgLOBJ41SPMqFrjNB
 qjffbQ6T
 wIhkiNl7L4Epf/CEqdzuZ1IWc0swaDSgaGHwHdZSpGIdL5qndC+a6AHi82vNYp8txwrB6C0VMEf9gpqMnjKPZ983hv18vh7oOI5hoEC2uH0Qxq55EzzHFT3h8od8aC3eYjRK57b6HTk9R3PeapivtPJth56EjBT4Epy1wZF5UcQ8yfRjFwftCvSHmf10nF8FoEv5+VJSJLgOYamw7JmkKNbOF96BRNC+XZbYv+am6UjwkykxD/MHJHlNGQ2mij5lsgKBUGb1bfcrrlNndtuc5DpT1/EMzLsm20ZroeIP+qHvxqF6Wo53dakLqO2bEOnmjgvBMMBASuCVozOcHZVsbbyc9naA5BHHMY8HkfHX14AS4Ma+2khahhw6XNdwN4J+zGi0SvIpSGjiukV0/EMKwlfcEEVE+SpN1WRELVkze8tre16Clj8ngVWExQNAP3B13vG+GJtmv1YUcYYoqXP9dLrIPW+Gj0flVOgodCLaJ/OAo8oTN+LYl1Pfo+LqD6eJ7idxlnG58+blGEWQINLN9ja6PVDiCggSIREW3Seo5WH5brKNSMicXFclxhKPFRlemUunb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Erasing a single entry covering [0, ULONG_MAX] in a root leaf matches
wr_exact_fit in mas_wr_store_type(), writing NULL into slot 0 instead of
resetting mt->ma_root to NULL.  mtree_empty() then returns false and
mas_empty_area() over [0, ULONG_MAX] returns -EBUSY.

Check mas_is_whole_tree() in the NULL branch of wr_exact_fit so it drops to
wr_new_root, and skip preallocating a node when wr_new_root stores NULL.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 91c71178f140d..4ed86af88f0cb 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -3045,6 +3045,11 @@ static inline void *mtree_lookup_walk(struct ma_state *mas)
 	return NULL;
 }
 
+static inline bool mas_is_whole_tree(const struct ma_state *mas)
+{
+	return !mas->index && mas->last == ULONG_MAX;
+}
+
 static void mte_destroy_walk(struct maple_enode *, struct maple_tree *);
 /*
  * mas_new_root() - Create a new root node that only contains the entry passed
@@ -3062,7 +3067,7 @@ static inline void mas_new_root(struct ma_state *mas, void *entry)
 	void __rcu **slots;
 	unsigned long *pivots;
 
-	WARN_ON_ONCE(mas->index || mas->last != ULONG_MAX);
+	WARN_ON_ONCE(!mas_is_whole_tree(mas));
 
 	if (!entry) {
 		mt_set_height(mas->tree, 0);
@@ -3118,7 +3123,7 @@ static void mas_wr_spanning_store(struct ma_wr_state *wr_mas)
 	mas = wr_mas->mas;
 	trace_ma_op(TP_FCT, mas);
 
-	if (unlikely(!mas->index && mas->last == ULONG_MAX))
+	if (unlikely(mas_is_whole_tree(mas)))
 		return mas_new_root(mas, wr_mas->entry);
 	/*
 	 * Node rebalancing may occur due to this store, so there may be three new
@@ -3696,7 +3701,7 @@ static inline void mas_prealloc_calc(struct ma_wr_state *wr_mas, void *entry)
 		ret = mt_in_rcu(mas->tree) ? 1 : 0;
 		break;
 	case wr_new_root:
-		ret = 1;
+		ret = entry ? 1 : 0;
 		break;
 	case wr_store_root:
 		if (likely((mas->last != 0) || (mas->index != 0)))
@@ -3736,13 +3741,16 @@ static inline enum store_type mas_wr_store_type(struct ma_wr_state *wr_mas)
 
 	/* At this point, we are at the leaf node that needs to be altered. */
 	mas_wr_end_piv(wr_mas);
-	if (!wr_mas->entry)
+	if (!wr_mas->entry) {
 		mas_wr_extend_null(wr_mas);
+		if (unlikely(mas_is_whole_tree(mas)))
+			return wr_new_root;
+	}
 
 	if ((wr_mas->r_min == mas->index) && (wr_mas->r_max == mas->last))
 		return wr_exact_fit;
 
-	if (unlikely(!mas->index && mas->last == ULONG_MAX))
+	if (unlikely(mas_is_whole_tree(mas)))
 		return wr_new_root;
 
 	new_end = mas_wr_new_end(wr_mas);
-- 
2.47.3


