Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A075E606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyhRzXlS
Received: by kanga.kvack.org (Postfix)
	id 5090C6B05C6; Mon, 21 Dec 2026 22:17:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B9B96B05C7; Mon, 21 Dec 2026 22:17:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D02C6B05C8; Mon, 21 Dec 2026 22:17:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 16EA36B05C6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7EDD312155B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:40 +0000 (UTC)
X-FDA: 85570159080.27.F44AD72
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf15.hostedemail.com (Postfix) with ESMTP id 09EE7A0012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:38 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=HyhRzXlS;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909459;
	b=OSXiZJVbjD6dXEyrj6D9NyTSHZhd1eO5FyYepd55+nLGkCgCTaS6llX5B3eg8wXmCUkyDU
	sHTisEMTKqwfDOYy++mRJtsjlpHWNm27ko61xm2Xy8rvlZZK9cQLVSZwPdiH3D+r4mYs8Q
	kK86udI103aCXsTjU/Tlc+Kh/Hhj4BE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fg8g44dYsw0hTiNL8z4LaaFVKKcfrFeZloNSxCw7TNM=;
	b=5Ey9+DVh9oRTrC6z1qcmuvmtJMZfmR0mPbHktSY7SHEg6wIiD/0RDu5mHDTg4lNX5uNpV/
	jJjsUBPaZ3qI3gn/uuWQU3b3v2IIIqC1XH0bly6TDZw5m6aP0iRgne2xxQgXyrtaeks09F
	4RiRdWn3zk2++4uLoJRU+2gMi5YNIV4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=HyhRzXlS;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=fg8g44dYsw0hTiNL8z4LaaFVKKcfrFeZloNSxCw7TNM=; b=HyhRzXlSKTvKbxj1cu4xzV71Dj
	78rjmoWpY+vpQLVHwD2ohCXc//AyYcw5Bpoteg3aozMRCGKY8ut9AYyK7E5bHH5RdtI3LHOPt2VCD
	dil7VED09XrXxQNmwlD+cw/RIuNzdZQSadVgpCFZTrjwvegfWP89Vx4nhZl4QqyLIM38BWGydxm8V
	u4qk6qJB2G9eoDJwmx1Sjn/7r/7iMemnJvpv7HtX/3bMqC/FZsffs3+mfW8iGaa3rtvzQkGoNeBch
	PhsCX5wMJNHFBjzaDoXgyGHYaHcPjtXDaYnFFhBm0sMXSs82PM7uhtzhO4dVkA5foXg37EWKIoltU
	kS0AUZdg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNd-00000009YWU-4AZ8;
	Tue, 22 Dec 2026 03:17:38 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 20/45] maple_tree: test erasing a single-slot full-tree root leaf
Date: Mon, 21 Dec 2026 22:16:12 -0500
Message-ID: <20261222031645.121343-21-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j97zufpwgnghrmmkggrfzsj9q5wu4j5h
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 09EE7A0012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797909458-495358
X-HE-Meta: U2FsdGVkX1/vG7NHrl4eQz+dVaKlm6HGwRcya8T/X9kfJG92j3O78r57UHaHOMy7fXdfZBuGcZAV5h9qJwKNlKJWyGLXH0IStYzI8N2hcOM4JQB2S0Lsl3RlvnahG1VtrfwyiohlZd5S+Way3C6BxGpC5Ej/S6yPVNzFVelnrzj7xw1kGO1fBjdOA7reeiOpehUQg5Z1MfYKEC8WfAFa7aKjYtItLnGz/dkwTzxbwLYVmuOX2CgQ6R0F1tMwzzdkm7ig0fZvruVhg2jQyIhvbxyCVO5eXC6gon3JGhchdljg/RQE8qKzsw2sj/ZEHFQ80elQW6xMiymbB1Hjen6wFQu0ypLfgK8XGhS/tMUbcTJ5pwAiIS7oWdhP6+CA8N81rnFtwi1pFJY2zsX1qfSGlc2il1s5RPhMWinkUikCILlUi/8XvtFKBGFobKl5NewwwpzPkvGUvwnRtWvTEQaTDzvSYUKZR7G0zVmkWJLMr7ZtjaqFiXDj8fqOq6sw9sJDyLdUGB1ohufRMwHJRnfpg8PLfpdL1MjYiHTtgRUXhJZjxODz74zi40zVGdIR5m43sWTCuu6OrcOx/dXx34k05q3kjypI3dX0Zb86vL+51IZZwppBXfEf0KtQqacYYH5OjsEbxs4690hg7IDN5oJCUULepQZ5DpXh8rVYzIlGdlxWkP8sXUDWT5Ck0uoM1gSn3nmolN8N0E0xV/+IcrnEJ1QJMr1L+YYq40oPVHS1xGDNmEJtVvnJ8MgIDwgkLoA25nRRWUxj0N/BVZIu54De9LOEcxiBc5ETWp5909Zs8RxLP41oCqryaLwkKEVKHFVzDh8EF3L2A0mWo+joeDqRwGiYzGrqeuVyOG+LBxVDmoD/urnLOKwmRJ362H3vBcytpDN0yQYg8v1UlZCELrsM0uPBpqixUtP1xO6H6DzfYYQyfoD8yTk0XSHJLXEnGaNU4blyqRsvRU6wzyBdZL9
 WDPPFeFB
 2AOKnngwKgZVxUr8Rka542EIDLPYH8klrswD78SlO3w5Jg91o4oyWQO/xgVWHr/tln/6AHXhNrssw902EWO1TnkuxnNHS5laIzN7JzqVRUHjCjGIvFE/vdjY6BC/U3EQ3i15lo1NXwmsYqcp3vPu+KAZoCAizDsh4A0jE2TVDJsfGuDa87oLN11bjGONzUW6UZBavih58FGD7c+oPLdSh7pA2AoGckk2bdp3ZyVD3nBKOsJLKk+CaH8tF4IMeB9XsCxggVuQAJfVsArUqBiBgaPIsJtWpD9lTwhRqsZXhNTnAuY94rnvh4Gt+X6xStd3KaZgEy86cg2AnntewuTXVvO/BRB86NdOSFVUjPpU2rrbmlco333QzTFMZQtWr7wnva1ov4YlkhdbcPw5DnDq+N1DRGahITUPYsOc4gMz3eaeFwQ8s1GwSfUqwsVPYVymN1UOpXN1vRNqW5/KU5QaG6BfdmrrxPCSfRUr/ubVVq8LU18/IvtMCXZt5w8I3KVYxJkTVERAYFP2xheTAj6Liazn+KsDkMV1r8vwL0do9Uo1BC4r8nDzTSYiydujgUywffuJO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify that erasing a single [0, ULONG_MAX] root leaf entry empties the
tree without allocating a node, while keeping allocation-free wr_exact_fit
overwrites and full-space gap searches working.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/radix-tree/maple.c | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 787aa184faadd..220a57d6b6740 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -36195,6 +36195,56 @@ static noinline void __init check_erase_rebalance(struct maple_tree *mt)
 	mas_unlock(&mas);
 }
 
+static noinline void __init check_full_root_erase(struct maple_tree *mt)
+{
+	static const unsigned int flags[] = {
+		0, MT_FLAGS_ALLOC_RANGE, MT_FLAGS_USE_RCU,
+		MT_FLAGS_ALLOC_RANGE | MT_FLAGS_USE_RCU,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(flags); i++) {
+		MA_STATE(mas, mt, 0, 0);
+
+		mt_init_flags(mt, flags[i]);
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX,
+						xa_mk_value(1), GFP_KERNEL));
+		MT_BUG_ON(mt, mt_height(mt) != 1);
+
+		mt_set_non_kernel(0);
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX,
+						xa_mk_value(2), GFP_NOWAIT));
+		MT_BUG_ON(mt, mtree_erase(mt, 0) != xa_mk_value(2));
+		MT_BUG_ON(mt, !mtree_empty(mt));
+		MT_BUG_ON(mt, mt_height(mt) != 0);
+
+		if (flags[i] & MT_FLAGS_ALLOC_RANGE) {
+			mas_lock(&mas);
+			MT_BUG_ON(mt, mas_empty_area(&mas, 0, ULONG_MAX, 1));
+			MT_BUG_ON(mt, mas.index != 0);
+			mas_reset(&mas);
+			MT_BUG_ON(mt,
+				  mas_empty_area_rev(&mas, 0, ULONG_MAX, 1));
+			MT_BUG_ON(mt, mas.index != ULONG_MAX);
+			mas_unlock(&mas);
+		}
+		mt_validate(mt);
+
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX,
+						xa_mk_value(3), GFP_KERNEL));
+		mt_set_non_kernel(0);
+		mt_zero_nr_tallocated();
+		MT_BUG_ON(mt, mtree_store_range(mt, 0, ULONG_MAX, NULL,
+						GFP_NOWAIT));
+		MT_BUG_ON(mt, mt_nr_tallocated() != 0);
+		MT_BUG_ON(mt, !mtree_empty(mt));
+		MT_BUG_ON(mt, mt_height(mt) != 0);
+		if (flags[i] & MT_FLAGS_USE_RCU)
+			rcu_barrier();
+		mtree_destroy(mt);
+	}
+}
+
 static noinline void __init check_mtree_dup(struct maple_tree *mt)
 {
 	struct maple_tree new;
@@ -36571,6 +36621,8 @@ void farmer_tests(void)
 	check_erase_testset(&tree);
 	mtree_destroy(&tree);
 
+	check_full_root_erase(&tree);
+
 	if (!MAPLE_32BIT) {
 		mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
 		check_rcu_simulated(&tree);
-- 
2.47.3


