Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A020606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaDwmr2B
Received: by kanga.kvack.org (Postfix)
	id DD33C6B00EF; Tue,  8 Dec 2026 17:21:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D82A96B05B0; Tue,  8 Dec 2026 17:21:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C98B46B05B2; Tue,  8 Dec 2026 17:21:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 976B46B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:21:38 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3B9E41A0237
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:21:37 +0000 (UTC)
X-FDA: 85522238634.13.E6668C2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 56EAF120005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:21:35 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EaDwmr2B;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796768495;
	b=PGSa0xi5yyCFWKOlk9JxxnFpHjM0omXZXn7Rcw3ON2aiVIFX8XIqipgEdv2zpsubHPVnAC
	powYSpinBNvk+ta1C7u2jAp2z1Ysh6pjE9zDgmoe7G4DtJlpbYY8hddL/n6JjnnWwUMJDr
	n60Y+bS2hqttKwyORtwZ2OhxC2SGKHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796768495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=JlaqZ30Y8g4RwuMYlAwBjJQCUPpXrMYXj1n2SEuQNQ8=;
	b=1U/rYXYk1hHQZSZOp3y5Rx3sFDXT6IlyjGv2hTjCDtqdcAvU8ozKVkxyBlcLXJkX4QHzFr
	cn3PuicQ2xe7aGDQCaJ9ozAME5EuzRDBhD97S4wWXBRavjZcWWTXeMXOQSq8AAi99GGrYP
	zoJnsWZm0JMqps4MKtLHkVbmqmN6aRY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EaDwmr2B;
	spf=pass (imf29.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8412F41A55
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:21:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7571F00A12;
	Tue,  8 Dec 2026 22:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768494;
	bh=JlaqZ30Y8g4RwuMYlAwBjJQCUPpXrMYXj1n2SEuQNQ8=;
	h=From:To:Cc:Subject:Date;
	b=EaDwmr2BzmA3ZMi5gtmj0U0twhlArcigFF5yzRfnXDrKLu78pQ+JsF7al+BFY7DWX
	 IpRmcnAgGBCUGb29I6Bj4FZ9xFfzz+SDDJcTqH2aftaKvE5i/bMYNImYVRDFUjH6Kz
	 NwpzoznPXNO9jtBpz2HeJ4aHKo04tWUBenrlQvHJpxt55OY1MORY1rEh4IJ1WoRL3F
	 DYKrCDFCz48SBi4DS8JkJeRHgP1nfw62kUyDOilCDzhV3ez06ej8TwayH6gftH7Xsh
	 YizQ17dKtduhOtEPN8hW07lwbyJOCcxXEIQGpr8j/TB9kj/jKjYvJrf1kahy6mxXrK
	 Tuffu/3SvF/Xw==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3EF8C198004A;
	Tue,  8 Dec 2026 17:21:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 17:21:32 -0500
X-ME-Sender: <xms:6oIYa5z8vwtJqh2n5qVtuz_ufjD7vTa17Y0sZXyBZSH_U2WeXOUApg>
    <xme:6oIYa1EhtGJQkNXTtc90ut8AGJH7gdMWSLIl1iNHksYbDQG2wWcdWKisfoSs_O1kr
    12TOUXZKLb80FsbVVEjuWayQM7UgZAZVud2VYsCg4nYSRImPalQBLs>
X-ME-Received: <xmr:6oIYa-sunpnA_o3KO9mFNh7Yeai_RICLYdgkR7yHoVH-4CH-987AsY4uCgo>
X-ME-Proxy-Cause: dmFkZTF5iNIAzOw8NsU6UZ6mLVXEU97g7+RKunyrbRvmj6gv1+qNzpC5rQoKyPImPAL45E
    /qt2O/kPjcs+WcwGHHHK62/j7dreYwbJQPAXyDYFJi3voZAaFEPZzRf/+e3F0ZwNIdVzBn
    Q4L+cgWPfhZjGZgB0fxbbxJn0dW4Y27fxvdKznjsHsreoarRY6fuTrBZvCl9NdOcxchebB
    h2vprrFH6pfK9Mf6MZIVG93wUuNXJmML1pHt4r+iqzutDadKVSBJT9xaSQnWnBlvK4d/f7
    xA7eyqEkmxbBJHQJmf5rV7+MxTlmFHTBl+HMwZ0t2cSPpXDED4H2KMB0Y/gSuCyFWHJKjj
    JvpIOxx5JGFhBE4MAwkJefAIZ5DZtEt7QCsxbvxBLq7vczD04YgRTjXCCcLqSi/BZqbZXB
    AlPbyMcI6KJNn03D6N2Law82KZuqTejkoxhGP+piOApz/eGt6jxsAutf48epQjSpSH7Md4
    017CGuFhFnqRfASe4DVp/I2M4WiXfr8JzIesiZt0lXuyKSVrsaqrxHwqsU1kmfaDpDLinG
    2NKnYkiCbn9tla7KoDmGqblrKJbHATas3Jz8tOvFUZNPxI3aGsO6WsGO0VkaGAQI5zKl4s
    tCoQN/0uLi/ZGF4V6q+syCao+SBQVqpFlRyu6Xlfo+ctlX+xfaAZFeNKPRMw
X-ME-Proxy: <xmx:6oIYa1BZ08MZeWJKY6IfWqM53SedGKkKtGHEalqRsi4zXo0bnY9DcA>
    <xmx:6oIYa5B9hT-8INsFDccwXpwVhfIDj0Ws09o5dDsjg0MSmAKJhX311w>
    <xmx:6oIYa_qnZMbLygb2xn7klI4_wwPjakAwW35EFUlUoIRftOaLerXnag>
    <xmx:6oIYa0Ev11d6sLYpRPZuXEF6u2vZPL0F5vedT3GZNwepBLtxKGakXg>
    <xmx:6oIYazsDavsP-IhfvwtGWgJiloSAWMctxmF3eCrYggkdwCYsi34cBaUx>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:21:30 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
Date: Tue,  8 Dec 2026 14:21:25 -0800
Message-ID: <20261208222127.3297234-1-kas@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 56EAF120005
X-Rspamd-Server: rspam03
X-Stat-Signature: u8pxgj5nt3hsehrdx3m3ib4a5kyict7y
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796768495-919182
X-HE-Meta: U2FsdGVkX18K21irXcEbPeKkxcIE2DVQ4X8oCQURKdzehtcGgGjREX78OzdIT8UUVVE3jlG/TR7Xxttr7dwbFtYETjqzrMr8PqEudwjp4CVdNRcfAO8LlZPL2Rm+E5RVfHf8tygUNiSrvYH/KchQkxrkiXynMco79NrQPZyyqefiPFhFMS+ACROQdFBM7uVtq9PTNZb+cqsjUJwrN8Jbl/d/QfRYugHvvsMgIVpXV7fGVZU4wyC/iYxBi+o1YHnVh09QB7+piDYiNzHxKMTGjoHuz/EZAyKxy2buWSokvq8MzMHNgXHb2dG/pvhPTSy0r3U325sj/yNgItOY5Q6fgMWAYlQjE7XAXwgrO3wLCx9bDMCsRn324G5cBScOM70sMoJIQKQ1YqP8AsNiquWwFxLNtL8uaJ6VDadaqJfQHZ8leXoJjm+1E2XF0q5wmcbgN+brr2Jd48PJd978fZMSYB5MytW0xsj09OImXPsfarYOXRq5VcqYd4c9A7kr9NAqvBMp1Y6/vzbH4m61FEHqPzHUDOkPzY7YTKgwdIXabyTPmGoF9BrNDPFIr8MxDu1TqWfK5Q7OrWs7p7TFZJqBKYkl9OEdzugkn2BZu7AkzzSbJ1Ce3O7i0sVymUJQALYdN1PEmMblbMG9qrvgMDIBLR0Hslr3nNk/138PfZnmwRTGJZMi0Px4tk+XypG2E7rwxmr8GQUfVKQdaUkPgocY4DuXDVAN4EaWVqirWza4KDcpYeE3VkPRYw5jxGaby4LB9o9ZSWkQjuT/GbMZsBBk3kIz7ZthB7NZk1tnIv9k21ViWymEr0UWEyXnsVGwaItbRLqXbvEWsfiIDi2Hr46mPj/Kz71G+oiNUJec6yLvt3zh1oBDo1KZW2eJk9Wkflwx7NBUc4BqdLevq1r528tPlVeDXyVMjRTPiJLQP+r53cfWQbp9BdiKeYhfFejwV1N92G2YLm9q6liJ58d8q4s
 3ddg83TR
 3sIMkvQaj7mqnEF9TjvniB/BbtWoxfIW42GJokV3o1X/TaQyVfAIeK2W8WksiVyBIxC1nP3UZ8C3COC5wVQzF0qpSo/AyWYjKN/LXXEYQHnbVk4fsxvBKxCnbRCckKDZvU0BMNiS2hWczxEBswHrEl5H2JttMYuOkInzhJKCCOGnBaWAoSbw6Mgjj+PKFGMt6FVe6JpnpKg055A3sosEd97+PoZjGeM6QAACGgcc1JuaZIWMqoQ3JNq7QWJWDVkVDUneeTcSc+6XYcYJPKQSWKyZJPMEZ4xrQGs5L4D9Fn5ZNFjI2imfskH2qxfCg5IPFNB/w1nbH636NXG+POvy42tEHyZ2rTW2wWm7NI7YdKF8cZKMeOyeA0S5LUfGT4ivx0L8h7YXbHU2OkLfnY04cdwss3PyCuU7y3/fXZiQfqxJ7G/eKDwBg/pHSXmE/FX5QVtbMr6sWJPo6HABrMUazZUpjqLjg53r9mfJnu5sgjyhtY7BAS5JeRmoBORdLlRnD2xqL3xcE9CYrVr5g7v4ofFrFIkTxcN0Th/NMy7dTWaaAFuBodJzz4joQI8IIkVOPd3IS33T5ecG4EPqeQdFsWXAzN/4qYYBUWFOol8EEWkGaQMOpQ1dEEch3Yg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__rmqueue_claim(), compaction_capture(), __compact_finished() and the
two watermark checks all open-code the same test:

    (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order

It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
another migratetype's pageblock.  Give it a name and document it in one
place.

No functional change.

Suggested-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
Zi suggested the helper and its name in the review of [1]; Vlastimil
asked for it as a separate patch.

[1] https://lore.kernel.org/all/20261207182441.2810512-3-kas@kernel.org/

 mm/compaction.c |  3 +--
 mm/page_alloc.c | 14 +++++++-------
 mm/page_alloc.h | 12 ++++++++++++
 3 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 7312f7515c53..aba9f274d847 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2366,8 +2366,7 @@ static enum compact_result __compact_finished(struct compact_control *cc)
 			return COMPACT_SUCCESS;
 #endif
 		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
-		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
-		    order < pageblock_order)
+		if (no_partial_pageblock_steal(cc->alloc_flags, order))
 			continue;
 
 		/*
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index cd2c80343778..0598f66cfc22 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	 * pageblock_order only its own migratetype, or a whole block to
 	 * claim. Do not hand out what they would refuse.
 	 */
-	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
-	    order < pageblock_order && migratetype != capc->migratetype)
+	if (migratetype != capc->migratetype &&
+	    no_partial_pageblock_steal(capc->alloc_flags, order))
 		return false;
 
 	/*
@@ -2415,7 +2415,7 @@ __rmqueue_claim(struct zone *zone, int order, int start_migratetype,
 	 * i.e. orders < pageblock_order. If there are no local zones free,
 	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
 	 */
-	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
+	if (no_partial_pageblock_steal(alloc_flags, order))
 		min_order = pageblock_order;
 
 	/*
@@ -3694,8 +3694,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsigned int order,
 			continue;
 
 		for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
-			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
-			    mt != migratetype && o < pageblock_order)
+			if (mt != migratetype &&
+			    no_partial_pageblock_steal(alloc_flags, o))
 				continue;
 			if (!free_area_empty(area, mt))
 				return true;
@@ -3726,8 +3726,8 @@ bool __zone_watermark_ok(struct zone *z, unsigned int order, unsigned long mark,
 			 long free_pages)
 {
 	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt() */
-	VM_WARN_ON_ONCE(order && order < pageblock_order &&
-			(alloc_flags & ALLOC_NOFRAGMENT));
+	VM_WARN_ON_ONCE(order &&
+			no_partial_pageblock_steal(alloc_flags, order));
 	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
 				      alloc_flags & ~ALLOC_NOFRAGMENT,
 				      free_pages, MIGRATE_MOVABLE);
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 58386512ea03..3ea75a1225c6 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -63,6 +63,18 @@
 /* Flags that mean GFP_ATOMIC */
 #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
 
+/*
+ * Under ALLOC_NOFRAGMENT, a request may not take part of another
+ * migratetype's pageblock: that would mix types in the block.  It may
+ * take another migratetype's free page only by claiming a whole free
+ * block, i.e. at pageblock_order or above.
+ */
+static inline bool no_partial_pageblock_steal(unsigned int alloc_flags,
+					      unsigned int order)
+{
+	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
+}
+
 /*
  * Structure for holding the mostly immutable allocation parameters passed
  * between functions involved in allocations, including the alloc_pages*

base-commit: ec6c8a0ab68ef39ba62c8965c25571f34380797a
-- 
2.54.0


