Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05901606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AoCrUkqM
Received: by kanga.kvack.org (Postfix)
	id 864FA6B05C8; Mon, 21 Dec 2026 22:17:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83C4E6B05C9; Mon, 21 Dec 2026 22:17:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 704036B05CA; Mon, 21 Dec 2026 22:17:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 430A16B05C8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:43 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AB6641A01B9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:42 +0000 (UTC)
X-FDA: 85570159164.22.2BB35BB
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf16.hostedemail.com (Postfix) with ESMTP id 252AB18000D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:40 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=AoCrUkqM;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf16.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909461;
	b=vn15rlzTqlRtDhjdiHgRGPQ3VLNy1Rl5FHP7TNSA7JhTreimE/nIgrNznqxrcacmXTWtf7
	NLCMsguBCtD1J33EAVjAWmqV5zzQH/7kn6htruvvufcHnRlmOY3/LplfCiqkvsT2QqU+n2
	PHgvsBz5XRxnI7Zo9JC7Xp09LQ5yn/E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5KnKu1FyQMuQ/qwYAhGvh1ZFexpqNuaB0bmbKk1wXX4=;
	b=s5/UlnUdJCVncmoAQc9Qp8ZmGGGghIPvYMUq0gu9MXf9srt+B1HgVv0bAaYHxbujQ6pZTA
	cZ0H+Qycrv2C7BQSj7flDh6bMGubFMBwNq1cbotfhFDzO0l370Zerkq5iI0FmcUM08B/PM
	nKGJUhF7E5SdJXWls0b58o/CO/at9l8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=AoCrUkqM;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf16.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=5KnKu1FyQMuQ/qwYAhGvh1ZFexpqNuaB0bmbKk1wXX4=; b=AoCrUkqMB89et6ikl1lv5c4YzI
	1f7ZZM0qApExefzWG/gegzgSqkREN0W2VncSKUnG9qqCFg5YUmDNyHyjTgKvxfv6X8z3IBGp460tv
	ypEA+ybTDH+5xQO6jREdNi9nkEJ4Y2rTgZRwptS/zN9qKD1k1TpFBfvfEPeY2nvOBYUna7KiNnucc
	f4UzA8d1g93LXxFC9YeiP4DzHmDv4K/jFpg5dufLaaloWFG2rbtiqMVAmZadxTJhyKQmVzFRAKx5d
	Q7S0oQa5cx4zdMkm/Rr0OOFBqjdfMQ1CquGY33dBmAhHOTXF2eTa47vBhJ20V3vFPoNJ0NntxyI7q
	6E1qAXPQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNg-00000009YXh-07b9;
	Tue, 22 Dec 2026 03:17:40 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 21/45] maple_tree: validate and rewind active state in mas_empty_area*()
Date: Mon, 21 Dec 2026 22:16:13 -0500
Message-ID: <20261222031645.121343-22-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9t49bg538uuf85w81hufz67n6dg5sf1e
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 252AB18000D
X-HE-Tag: 1797909460-687597
X-HE-Meta: U2FsdGVkX1+LVAsVW2nxGpceHg5mvilEKP3TnNLsyBwV7nGR6fC5AFCZqvJB8nmuSWsejMaGdvaXSac4xYCVPVT/qSzwAQMbm+KkVPw3adTM1OD5S8wz19IPJAD5J+/ynDFYG+6h6SxfJJFpTlPETRy+3Ea9dsZ7WIRe7U7WVr3/jR/Lzc/Y0LTsbJ/YlWFRsb/QR3t8ppj6VzhPhzfVcMKQTIxOTzDekFmgIfOe/aFbRLDLux8w0rqka1e/YwhM+QyImLNLotHou/KURuxCRdZPasqx2JFBoD7Qz+GBdDYvGz5ZGIcGxiPwzGLbkDafYcDOcnkkxWn6rwzJ2/T9bIXarmc+6VFfa7XkZtaqCqde/Wev5oPNsF8X5dRkH7wszbHsHDU1DUseJTcl0svd/P2bnKloD+OpLHBE5Da9it4l5ptHvJ4wOZo3TFUmMoPLeqsm40ClCf4/h5jEY4Iek62dJSLo4OY1cK7FzUEBbkWo0m6UGAh7keA8sKKCjWfC+76TFpd68hVUi+nWMz+H4UtwOeWURsY81IztefkkpFfxjOt4utZWyFQJJSM/OzHlltN0dtULAE3nCxFrzhidq5dfUhmduJYdvBZblRVjaZfDMuLXDO8M4rOarMZOu41TDHTBQMMElFaUoPTa9ywD9gzNR4ccz3xXFNtXUCZyWUScSMHjydoWVqEg8P8kFR5K9BL6EgQreA5a/r7J88mK6z247FCFV+IP2nNmuG0WYUtsiWoBe4yCk28mvC2ev1Jv+ObzyUG8G71FXU2pOOQBXmAdP7NXTNT0vj6RYU3H3tvrYbDA5GwOMuIiEyMyBNYu0PLAX07YsXOwk2F/nY7sPWRi78LYNJa88nYnwj4aFP9C3q7OxisnSW+EbmlhWumL9jlkUTkcrXyS2F1UwMEoire0xO88RRE9maDJ72pUvYZTdRZGpgSuvRjOo2D0BHeYQ/LAj8vuaX0YPfToCgr
 k5W7aAoH
 U8oace1GgrEJdWwKTtgR18kMEHTQ7+tCUJBWdYiqhY2zErSiJoFTYsW3cKIeSJyyR2b+U5gQlq3SJpym+C+N/70XxXArxga75YoCuzfED68TVmEQLimgWIpZy5hUdpr+aJG201EMbYq09yuTVFz3H3t3uipbhkCfhd3NMR0RTIBaDdbpz7kzzUELkziCw3zfBvIoPZtcH1EG3AlhG3gNjiX/Mk2ltl08YFNxAay0BQfw311LRpFSCTOIL4eU6hH0rjGlAA50fEXnm6xtLp1YulkKjoRdxWBDBO2WWTitYEEK5T0xG5k3lFO8XTtjm+2UR12zTiB/CSpiAootp0KvHfT8EfajYgnbEh4wKYemUsLVBkChZlR6NfQjtmqjnOQyCw+luYuRB59LQa5nv9qcGSSFnVRjBE7GuTX8OGzjODtpWUE9/k652JJtiexlypizzASEByRlxU7uS6J6JCBGlxObtZzjRs21pCMseq6/NXuHkNC5Em4YLTqeh2qtuaG5/GT24nsKu6Tvxsavp8B7X7i79XrDhS/0QRLV43+wqSVCa72YDNYIHTFg2wPiolj4tho9C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas_empty_area() and mas_empty_area_rev() assumed any non-ma_start state
was active on a leaf holding the search window and moving monotonically.
Non-active states, windows outside [mas->min, mas->max], or rewinds within
the same leaf skipped slots or walked out of bounds.  In particular,
mas_empty_area_rev() stepped offset back by two instead of one, missing the
slot immediately below offset.

Filter pre-existing errors and reset non-active or out-of-node states in
mas_empty_area_check(), and rewind to slot 0 or mas_data_end() when moving
backwards within a leaf.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 65 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 22 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 4ed86af88f0cb..19c2012238217 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4372,6 +4372,9 @@ static bool mas_rev_awalk(struct ma_state *mas, unsigned long size,
 		return true;
 	}
 
+	if (mas->last < mas->min)
+		goto ascend;
+
 	pivots = ma_pivots(node, type);
 	slots = ma_slots(node, type);
 	gaps = ma_gaps(node, type);
@@ -4644,6 +4647,21 @@ static inline int mas_sparse_area(struct ma_state *mas, unsigned long min,
 	return 0;
 }
 
+static inline int mas_empty_area_check(struct ma_state *mas, unsigned long min,
+				       unsigned long max, unsigned long size)
+{
+	if (min > max)
+		return -EINVAL;
+
+	if (size == 0 || max - min < size - 1)
+		return -EINVAL;
+
+	if (mas_is_err(mas))
+		return xa_err(mas->node);
+
+	return 0;
+}
+
 /*
  * mas_empty_area() - Get the lowest address within the range that is
  * sufficient for the size requested.
@@ -4659,20 +4677,21 @@ int mas_empty_area(struct ma_state *mas, unsigned long min,
 	unsigned long *pivots;
 	enum maple_type mt;
 	struct maple_node *node;
+	int ret;
 
-	if (min > max)
-		return -EINVAL;
+	ret = mas_empty_area_check(mas, min, max, size);
+	if (ret)
+		return ret;
 
-	if (size == 0 || max - min < size - 1)
-		return -EINVAL;
-
-	/* Continue from the node of the last result, two slots back. */
-	if (mas_is_start(mas))
+	/* Continue from an active node covering @min, two slots back. */
+	if (!mas_is_active(mas) || min < mas->min) {
+		mas_reset(mas);
 		mas_start(mas);
-	else if (mas->offset >= 2)
-		mas->offset -= 2;
-	else
+	} else if (min < mas->index || mas->offset < 2) {
 		mas->offset = 0;
+	} else {
+		mas->offset -= 2;
+	}
 
 	/* Empty set */
 	if (mas_is_none(mas) || mas_is_ptr(mas))
@@ -4710,26 +4729,28 @@ EXPORT_SYMBOL_GPL(mas_empty_area);
 int mas_empty_area_rev(struct ma_state *mas, unsigned long min,
 		unsigned long max, unsigned long size)
 {
-	struct maple_enode *last = mas->node;
+	struct maple_enode *last;
+	bool fresh;
+	int ret;
 
-	if (min > max)
-		return -EINVAL;
+	ret = mas_empty_area_check(mas, min, max, size);
+	if (ret)
+		return ret;
 
-	if (size == 0 || max - min < size - 1)
-		return -EINVAL;
-
-	if (mas_is_start(mas))
+	fresh = !mas_is_active(mas) || max > mas->max;
+	if (fresh) {
+		mas_reset(mas);
 		mas_start(mas);
-	else if ((mas->offset < 2) && (!mas_rewind_node(mas)))
-		return -EBUSY;
+	}
 
 	if (unlikely(mas_is_none(mas) || mas_is_ptr(mas)))
 		return mas_sparse_area(mas, min, max, size, false);
-	else if (mas->offset >= 2)
-		mas->offset -= 2;
-	else
+
+	if (fresh || max > mas->last)
 		mas->offset = mas_data_end(mas);
 
+	last = mas->node;
+
 
 	/* The start of the window can only be within these values. */
 	mas->index = min;
-- 
2.47.3


