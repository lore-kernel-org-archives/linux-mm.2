Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AD1B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DZ78jzr4
Received: by kanga.kvack.org (Postfix)
	id 42BBA6B05FB; Wed,  2 Dec 2026 01:17:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 404076B0613; Wed,  2 Dec 2026 01:17:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CB986B0618; Wed,  2 Dec 2026 01:17:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F23CA6B05FB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:17:46 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 82976801CE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:45 +0000 (UTC)
X-FDA: 85498036890.28.5164955
Received: from mta1.migadu.com (out-19.mta1.migadu.com [95.215.58.19])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7071540006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DZ78jzr4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.19 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192263;
	b=UF6Ms1TcUBUr1po2yyMZLQ0rMmu9wRP3wMPYdvxQ8MYecGiWLaTf05srZIYeGOUpz03i6r
	i9CqJkjRqO9us7IZRnDGNQxkUEUCLUrhWYGFgXKyNkRKqbbggVB6++FK/uTHIdthgY4NR0
	HS292mSpjnFxBoyMJXXQE7iX/h09Rks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MeOjX0MTZLPp3y594+Bdcuy7dv1vg5x8FNbBh3xQF3I=;
	b=PVqbLAi5Ns1KkC2zQDicI1R3Ub7ORHTJbMkIoTlqCVpuf+jHWwL+XNGY+bsW1kDwddbrYT
	m2ES74zWtuP6ssMGI7Ui/D+A1aCHq2s0wEC70pd5zt30j0nSotmaewib91CwQ0JDPU+tk9
	a93JS1xTKc9z4c1d85ASeYIhQDb6+AE=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DZ78jzr4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.19 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NMvNn3cY8/4r13iXvussa49vQFIlk3+7/20dAaHBebo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796192261; v=1; x=1796797061;
 b=DZ78jzr44YB2P9Ou3Hn1gHEH1/UHlfIkDzV9MZOBtsTxn4Uzcz3YgsPS+RieudfTer9DG5U3
 LWFtXWATqgpdjEU+Cq+/9tQ7+LMgjtMZ5/UuINO4grPUFdcJkX0dMWokk2u7nLjmLLbU1NGT3Yy
 wuvrt+1c2MzdEfNPyhSd/3t8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 394c25beb91d66b5;
	Wed, 02 Dec 2026 06:17:41 +0000
X-Mizu-Trace-ID: 394c25beb91d66b5
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH 2/4] mm/mglru: rename positive_ctrl_err() to should_reclaim()
Date: Wed,  2 Dec 2026 14:17:16 +0800
Message-ID: <20261202061720.284064-3-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202061720.284064-1-baoquan.he@linux.dev>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7am6epcdtcens7meg3m1s8ty3nzt34ie
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7071540006
X-HE-Tag: 1796192263-337908
X-HE-Meta: U2FsdGVkX18fEC9zYaEWcQp3EK0iuBpnLz8IW2qXh7VtqmGzwiBMgPD/wSN0IOYmbABU+nmj2JCI4bT1FcO8TmAiRX8ROsYbNQqTQ5eoIcrGpuieM2b2ZCOQ89ODbhfJyeRqBWoExLN6B91m38bdCH6kEE5xokA0Jc70bKst1wzf/HSN5oDHQ3+WKz29iOP0gGwwjV2Y52dexn/E+3mPHh5k8f4ey67G06CNBERuinexJRGmjjEvDxDFzwzkRzrPJ+TlHUuLtqQfE1LvYeI7OKxysYGEeiW2OAyJKnI2fN8GtqbGS2VnEeJ6lzhWOnJ+OExFlAdUfVYFHMDNw3boQm6e82IGmFFdFSdP2VtlC1RLj5x68MYJk5OZz/eozdiYizah879wvXLjt0VyHX7LCyW72M2c+1/1ohqKG0hES1Yyo4QjvpIwVsiIBnfnA1aUG9ZPbxHsX/ya7mxaIrgrLy9YHpIh59ctBR9g0xcI+g6YrmesRYDoxDOVK15FvKnPCa+SaK2fDdCxteUlkHqJ4r/eqWOHWX9YhlyDLzX412+HbSgbzzJnc7LeaqDYxP/+Emroaksd6B/pXPJlJBkqNsvYt/hPm4nZsLlDw23oUgTKD/3GbGRhcr+NcNSvaKYlZC1VqRHe2Xwt27Tm+kluYXjf0k1dZ8uza+hKWSWDaAvW+jHywF4DslhLqj13YFbWCUahnTlrN5cL3d0N45G2mAM25VNoT0ERwAe8MUuAuUCwVj9JdJgS7nqc/uwJTRi0vMgh3N9U8a+NfEipfyIIjTjK8n/9+AG7fTLMyy5/vWQsU+w/g8aGpiIea9Be+ZHNHw/tNshx/SHvebqqCJp8EgZAN4oOxVfDzmLdeaayNfcVAfj12wxaqQoB1hoP3WPPqu95b4sA0uoPdkXOyTjyQpyYs5oyAFcpEC7KLyETbFmPOUD2f5KlAc3Jd67MLaDZAuPkkjuQRVepPsUNc8L
 401dQ7Oq
 lGEbkd+dv9oc44hFGB6jBLEu+qMTYOxsJjov6Ti1ntnQ/y0xe8YhgDZYT+NMa74fftY5+eCeqC7u6Xj6uQvzrjodGjZwX3FEZiu5W5Ov48IYcoiHh8WuJJfD3ILIRhHfK9NTSe2BHMAj1pTD9SEoXtVdALJlalvRNYhBBV7g+Sh6FlyKPlLzCNcFiz7Y6rEVQIeSWuA+NO2w6BbOrr+V+QHa9uvfHiFzhzP5OEXMSrMKL7a9/+RzJj2K0vxygT1KFCVrAgENF0q/Rw45MSal0tUkThNGS+4/MwSg0Ggfrwrmsqty887lOvF55o1OH/0x0FRMjKQB3upAR1CLnjPR085wBtYkYeJ3KMQZycfFtVdteuRiwFJYXHAGDyQ9+fUC72HCAO87BjYGUrDI3sERsRY6ew9LJHP2z2SS1Na7O1gBwaIr1MPqhgsUH/YgL9+SeEqBzwl0p8nVIdcMD1smS0hH3tiD6zxRfKH0ycGGFmcSsACg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

positive_ctrl_err() is named after control-theory jargon, which
obscures what the function actually asks: whether the candidate position
(pv) is worth reclaiming, i.e. it has a limited number of refaults or a
lower refaulted/total than the current position (sp).

Rename it to should_reclaim() so the reclaim decision is self-evident at
its call site.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/vmscan.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 257305fe1cce..ab5ba9997bd5 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3298,11 +3298,12 @@ static void reset_ctrl_pos(struct lruvec *lruvec, int type, bool carryover)
 	}
 }
 
-static bool positive_ctrl_err(struct ctrl_pos *sp, struct ctrl_pos *pv)
+static bool should_reclaim(struct ctrl_pos *sp, struct ctrl_pos *pv)
 {
 	/*
-	 * Return true if the PV has a limited number of refaults or a lower
-	 * refaulted/total than the SP.
+	 * Return true if the candidate (PV) is worth reclaiming: it has a
+	 * limited number of refaults, or a lower refaulted/total than the
+	 * current position (SP).
 	 */
 	return pv->refaulted < MIN_LRU_BATCH ||
 	       pv->refaulted * (sp->total + MIN_LRU_BATCH) * sp->gain <=
@@ -4944,7 +4945,7 @@ static int get_tier_idx(struct lruvec *lruvec, int type)
 	read_ctrl_pos(lruvec, type, LRU_TIER_MIN, LRU_TIER_MIN, 2, &sp);
 	for (tier = LRU_TIER_MIN + 1; tier <= LRU_TIER_MAX; tier++) {
 		read_ctrl_pos(lruvec, type, tier, tier, 3, &pv);
-		if (!positive_ctrl_err(&sp, &pv))
+		if (!should_reclaim(&sp, &pv))
 			break;
 	}
 
-- 
2.52.0


