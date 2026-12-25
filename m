Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EC56606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 07:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LGJ3b8ys
Received: by kanga.kvack.org (Postfix)
	id 574116B00EF; Fri, 25 Dec 2026 02:07:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 524E66B05B0; Fri, 25 Dec 2026 02:07:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43A6D6B05B2; Fri, 25 Dec 2026 02:07:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 226366B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:07:42 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8D1E5A0D3C
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 07:07:41 +0000 (UTC)
X-FDA: 85581625122.19.DA0804B
Received: from out-6.mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	by imf17.hostedemail.com (Postfix) with ESMTP id 693A840002
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 07:07:39 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LGJ3b8ys;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.6 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798182460;
	b=0UFPHjg2QVIkwv0MOiFJtVhAJuzwKypCB5ob0B408mJLhZsg7aeqOIHcGBww5Nu8uYikIx
	jrcWEOcMKJB17PLXUJWjqKq0Kt+IIdLG8bPjq3Hrtwc0ihttQn1PSrsQoCPAw4MfrRrvnj
	7oB0ZPOGh6ypE5LmH5Htgc6/Nghx0Dc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798182460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NqCZGb4tO95m3LA5loJZL939gZE5cCAnLOTeagzQT8E=;
	b=IjnyDDIhlcIdsxreqbhWEDGu3FqcrC64SkpI0EyeI+lwGBVdeWOGh6ihhshRBsLWRjh7bC
	gcBLp+mwpu/HsWPGes+oG7KtLMx8zZqpANC/px6WGq3yTqEwXYvLBjwfd0ZGXPNnOmzXWy
	iY+811hvFoJLyqH5iUbSIVgGMNitI5s=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LGJ3b8ys;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.6 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mMlgNGnB0ediuBKa01O6U8un5U9+rTIXeRR9RfAdGf8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798182457; v=1; x=1798787257;
 b=LGJ3b8ys9mTUDIM0iQRaufSYaR0EKBAInR9GhgbIXPMyrtxoTWST4ME4lihIqjIdVEXKjAca
 nGvv0hZuu2mGylU7rG6cnqhFDsW+KDjp1lII3gyWMriJkV83twc5ipfiMh1tb5wXWXiX6ytjGdE
 GrBQl8xNaE9Z8x7xXbSlVkAQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b77120bdb0d0d204;
	Fri, 25 Dec 2026 07:07:37 +0000
X-Mizu-Trace-ID: b77120bdb0d0d204
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH v2] mm/mglru: unify scan batch sizes across eviction paths
Date: Fri, 25 Dec 2026 15:07:27 +0800
Message-ID: <20261225070727.135310-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 693A840002
X-Stat-Signature: brshsqi3m8n3rua6s644jp1i7awh9d1y
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798182459-797340
X-HE-Meta: U2FsdGVkX1+LdsOlPfOoQJSrPOBy45WePyBjwbYPglz+KpvP+yxbTL/b6JfxLzMDvPOWJtzQhm0pVpH/pxNSrak2b+R3FrXpQxtOoK0CQECK2gNgumWy6ql1/QKKUuxYcv4DTrwdZJZEzQykQrVEr45yQ5TBILVn0Pp79DwxmhH97OQlb9+f6DThzapmYVqi76LEFLW/aE5ZvqzWI9AXfsj/uiFPXOIDI1EDLTtOd6M0h0/mhmjfLOsl0zdscUa1wfqYV0bc5m6Y1xrS/bHeHvmeTRASdqyuwfKpLGQnJoJwsDfIty5m4A2i6WCgbLZx5t58ktEQPpIAwUAXAm5huzfW+DZmBqSJs9uABru5aHz44vTeO3bPKfS5W1CIg8Pw1ktjKFzM15HdXGsBrSRPP56LrBbbOyMknTbVYOHO2qHiQCP0U2cIqiTmnOBNn4QnbrHJv8Qd/dCBOQvc997gxRmX2sa9kmst8Wi7UnxhxJnrxS1pJFTqrSpo3NxzrBWedALnWDPlPy4QUSSisJmjdyzuYN6NahQL3seJ3TWM016seqxx5W7YnzfnL8QzSlWXOaB+t+NwHWIG2bq4m+xllXiR6qOhqwS5ei2mQt06VVeYk6k+DM1/TYt7a40qjj7/QAvjbYgJaLJ1acNSAncDc6ruKF5N/9Z3zAp409oG3QBlisPh1eMePoHRwiCMMAepfXqD31wQnRWZD9BaJC/OhL5OOIeBobJRPR2GIV4JWf9yC859VJzLqcz6BeNUei428aVxInvSDh9L7Jxlvxqcd9kwcMXCT0Jl/hwCUONQBWo8fHJjtpo7DTDvgyHJwmjnNdXil0rMtO1PVgha3cicObYCvfgHR/r7ojwky/3Ijd/ee7yXnasN0dhDtQw7pjKI1tQGDYDIRqdKpORK/Ipz36WhkXA7TUiBBpowgtMpwlakczm7GV5wLolSDis+vA1C2nK/YloZaYy2qPxi7Fu
 IYyJ4YaH
 bRhScT9VJRMiJAe3bAc9pyIypXDDJDXefNfHE+77gfFWhFyCwGOW6uIGE3kAX+wdBblHwTuc3JxjNve/dD/AkYKnIu27WfiPXPD+0HBCaHLykR8cDbNk0Df3psBLYRffeDtc+VqVtZjrco/szF4R7K3+RYDSAqxZInR2Ifu6d2QKbY4jqKt5GeNaBuA+3MwLhHuoDrhKv6qbL0JtqPIDJcYXiHpoRUszs49+pOLAQ1Nhxm3gjMh7VJ+T/1CteWtXBjTMnPlf3KqdzYITjHd9IpY+Mp4Rx0djPWhli5womWaZ0Eam92bExMMqq/xk9l9JH0iOv/emfkV6pZL1JuwX8pgg8D8cI/pwWFc+FoSw1qcF6SyolIwmyHP19jnGk1urYG2LlLXti8we2skGBEe50cwBfWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

run_eviction() passed MAX_LRU_BATCH (4096 pages) to evict_folio_lists()
while try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages).  Since
scan_folios() already caps isolation at MIN_LRU_BATCH internally, the
larger value does not isolate more pages - it only extends the scanning
phase under lruvec_lock_irq() when most folios are sorted rather than
isolated, keeping interrupts disabled for up to 4096 iterations instead
of 64.

Drop the max_batch parameter and hardcode MIN_LRU_BATCH inside
evict_folio_lists() so both paths share the same batch limit.  The outer
while loop in run_eviction() iterates until nr_to_reclaim is satisfied,
so total reclaim throughput is unchanged.

Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/vmscan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..1163102fae92 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5461,7 +5461,7 @@ static bool should_abort_scan(struct lruvec *lruvec, struct scan_control *sc)
 
 static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
 			     struct scan_control *sc, int swappiness,
-			     unsigned long max_batch, bool *drained)
+			     bool *drained)
 {
 	int type;
 	unsigned long batch, scanned, total_scanned = 0;
@@ -5474,7 +5474,7 @@ static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
 		if (!nr_to_scan[type])
 			continue;
 
-		batch = min(nr_to_scan[type], max_batch);
+		batch = min(nr_to_scan[type], MIN_LRU_BATCH);
 		scanned = evict_folios(batch, lruvec, sc, type, swappiness);
 
 		if (drained && !scanned)
@@ -5530,7 +5530,7 @@ static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 			break;
 		}
 
-		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, MIN_LRU_BATCH, &drained);
+		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, &drained);
 
 		if (should_abort_scan(lruvec, sc))
 			break;
@@ -6213,7 +6213,7 @@ static int run_eviction(struct lruvec *lruvec, unsigned long seq, struct scan_co
 		lru_gen_balance_scan(lruvec, sc, swappiness,
 				     nr_to_reclaim - sc->nr_reclaimed, nr_to_scan);
 
-		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, MAX_LRU_BATCH, NULL))
+		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, NULL))
 			return 0;
 
 		cond_resched();
-- 
2.53.0


