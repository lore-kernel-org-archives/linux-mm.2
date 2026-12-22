Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D242606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gEx9avK4
Received: by kanga.kvack.org (Postfix)
	id F1C406B05CB; Mon, 21 Dec 2026 22:17:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF3436B05CC; Mon, 21 Dec 2026 22:17:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE1F96B05CD; Mon, 21 Dec 2026 22:17:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AF86D6B05CB
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:51 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 11925C17FB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:51 +0000 (UTC)
X-FDA: 85570159542.20.C67E0A2
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf31.hostedemail.com (Postfix) with ESMTP id 854AB20005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=gEx9avK4;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909469;
	b=UnHlr6sGb+98ueNgLkdAYr7vM0L9m2lkHZFmdKxCTXB/enlSHMnino8USqVFAKSIQrkNSe
	5+/0KUVlliYNiCq8hexfQgUhSHR8TL7UDNiMyGlJm6vMQh9hk5g46Y5VzsiX30vdLI4GPB
	bo4TVdYVF9oMjmibV10TAyMkbSUIAPc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dta9qJpebIMu1k2jBRplvvLDeKAfGU1Vi8qygffTicw=;
	b=QkYCBuAO/bySLsd69tO2gVplM+IL39+gbYKgwaJaOQIFm/7LYbKTz1w/NVExoZ2l2TXfSt
	MulkwQvVk2a0ykb5pEF9mkGVAEMnMFEQjwaiPXEJH3mI/sYQQiRnca92YmO0GLP6fDcz4D
	qND1hnliyS2WxdaNgUsbcypGoC5ilJk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=gEx9avK4;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Dta9qJpebIMu1k2jBRplvvLDeKAfGU1Vi8qygffTicw=; b=gEx9avK4/nZkCTmkCTBPWQgYSm
	2msMGPlwgNcryVgYEyuqFIpWXI1HZ3Kk6zVtf/Bf4sqkx/q1NZVG9XDXB41m8i5RydQlbba4hue+p
	G/KH2tGRaNUXHL99sh/wd/XfPRxlvh2ATVV/VCV2VNJDmBvDkAJP/RFg+gsDJsmPP54SxlRClFqqJ
	drXnEt8L2WmjUJpSsQcPbj1kcVccHtwKrHjmeJWenCqc/ry5UkExg4ukAuZEL+OrHXmn63ny0mEbW
	dUyuD+1RFYtQzWk7RtDovByi7SRkIgrAg2/dYDMmM7FAOk3pu0f/sgApepye5/L/Js9zgt9ndnnYG
	V0z7W4yA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNo-00000009YaI-13NN;
	Tue, 22 Dec 2026 03:17:48 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 25/45] maple_tree: stop mas_nomem() retrying on failed sheaf refill
Date: Mon, 21 Dec 2026 22:16:17 -0500
Message-ID: <20261222031645.121343-26-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 854AB20005
X-Rspamd-Server: rspam03
X-Stat-Signature: kqf91rktyo8773nnnadoawtbdgmwtomj
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909469-707888
X-HE-Meta: U2FsdGVkX1/eyGZ+T+5mjMrsKOoWG/xRuCcAPCjBzjfgMk1e/ZQ/xh2lBcO/YBzFqYbK1QdqqES9UQ4T7G2CM45gHoZGH5nHgUKAWgtlj7v+XJlgsDQBuqYf0nCSdUqHuWo2dxhccEGOgcvjB2ZL8ezPwM1VQ4X4jUmvdiPqM0V+ahoHeYgyaFFtFhzVRdgoIGbwQ4xp4+xR21RSPi9v5v8/NS3f6kv4tNH0G5PewuPwP2Se0Y3L1ZPpYxoG12JgIGqrvEo0iPIFybX7kzggwave91ISvPg8CQhWcl7ONyNht0v03WN7RlUnaMHzd/iOnyEuxD7g7Xn1GIpEeRAmf5pJbwvqlcqkaPGmYWfTt9xjF09rBlCeQSVOzPIegsQpvjC6Pork7Lyj5srh6/CIPxgkRGsU7HnNSHFZEwlza0ynaZOYSF7J1SXfWksE94ML4RKX+FbZTGWQjYP8KrQS7SwtIS1OoLv82r4Iz1s/E7jXekEmjoU6TiOUDxO5nFZI2+uOCdKw1ZbGY8Lo+iqrQDZRyHtE7JHz9mkn2+kwuL3LkpO/adaUxFDLUnRparx7IynvW33Kfd6HXPLSSGrb0qMLmqvZMI5LRdroEfw2FFNJMizxSrQJzbwqRg4ZtFiHqI3HsAiyd08Y6rw+K9erK6+5M0EvPSINarZuuwks1nUVKqD14eEsWlT7cHD8R88RlWCBllqVf6Oqj3ZIFOkm6WinsAeZwzo6qKCgBebFCMN046cDZi8Yv88lF7qguQuB8L2QhnL/ddGrtHmILZBCObMyOov83dwPbwyfjuAx4ejoiUoM/7Zn2gNFDjBKGG0L5T+lKQzHJzxmLGmXJ43wRBrtKn1lspQWNs73h13RMTljID1E7kgev8+x+VyxzRZ05jgMsKlXuF1X3Ba2+x3QfA3bG48o+Mt8/3ehA+Sqc8AfMw7E+Y0f2uqIAYI+o9VHUaOvsoQW+BhqkcuRcnP
 U1q47VxN
 yR8GDfAdudHp3eJx/k11UnFuZxMXKHytG2ox//5WrxbbBYkI4I25lUqu11wr/3QNgftbw9qjwgtKJ9uTJ/Hn2SKwW4NpC1ya2X8NU0dbSlBadr/n43JHqPzLWs+PnMDYda7dr8kSuTNIDlnK4h+EhkkYvi7lM29uQiFuS4SdtyI1cRvVHVPoDFcfj1a95sILUL4TCd+5evZwmXHv3tYZ/KINZ1LAtuvpnDSttMJLicu7UMu0UTuoKdhGEscOeq+j4PFRp04a8n1E8IOXgedb/q10cSPnNtow1QM4NIvpfW+APti6MhJHPtVQ/y8JMC3Igotebye8dUiOd/dhPcNZ8UG3XlV98ht2vu6lQtT3EP2GppBsFyuMJjDWbYSbiUYUjEHR2j34oImWvHQHZvODkR06ppvQ6W6mQFvQgfMRBnfTbmcSufGypeY3x/cy4cTq1Hp8R+PYX05PDg2pxINfveW36sfotucfxkxGoXjP4JTgYW0BG4uNTNM4qxfJ4fgUKcHP3e39vD0skV2IiVUTCJ1WxNuDUBV7+3fy/nOdibzfH598l5TDKswEJMNoaPGSwoaFc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clear mas->node_request when mas_alloc_nodes() reuses an existing
mas->alloc, and have mas_nomem() return false if mas->node_request is
still non-zero so GFP_NOWAIT callers do not loop when a smaller sheaf
cannot be refilled.

Fixes: 6bf377b06c08 ("maple_tree: Add single node allocation support to maple state")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 19c2012238217..a08e10162d920 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -1047,8 +1047,10 @@ static inline void mas_alloc_nodes(struct ma_state *mas, gfp_t gfp)
 		if (mas->sheaf)
 			goto use_sheaf;
 
-		if (mas->alloc)
+		if (mas->alloc) {
+			mas->node_request = 0;
 			return;
+		}
 
 		mas->alloc = mt_alloc_one(gfp);
 		if (!mas->alloc)
@@ -5823,7 +5825,7 @@ bool mas_nomem(struct ma_state *mas, gfp_t gfp)
 	 * not happen as we try our best to reclaim.  The user would need an
 	 * external lock with a non-blocking gfp in a low memory situation.
 	 */
-	if (!mas->sheaf && !mas->alloc)
+	if (mas->node_request || (!mas->sheaf && !mas->alloc))
 		return false;
 
 	mas_reset(mas);
-- 
2.47.3


