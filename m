Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28900606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oNOV8ATT
Received: by kanga.kvack.org (Postfix)
	id DB4CD6B05B9; Thu, 10 Dec 2026 22:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8CA36B05BB; Thu, 10 Dec 2026 22:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCF636B05B9; Thu, 10 Dec 2026 22:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A7ECE6B05B9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:09:45 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2E34BA8352
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:45 +0000 (UTC)
X-FDA: 85530222330.20.C23DDB0
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1CDBC140008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:09:40 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=oNOV8ATT;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf09.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958583;
	b=HYXgGmr0M7zieOS4xEBtieOYw+24xx+UCXqeP4/B0TRDjSdPpfdI9o/ghXqn4W6uIny/s3
	Bk0BSBTYRFWZzttRhxvj0UAmJdjvfUdYceW0LthWt31r5OeAq3GtiydahjnwpDLbkeyQbW
	oDtHLzvBSzV/hjRMNcDr2xU7cD65z18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0yBRxNABSY6HR//efjx10LFneLX+9DafeoREEfEYHBI=;
	b=o2qsbPdLhdALWUR0J7aRCse5ysSiiMdkUaotyqMK/hj45prsgIBxH4ZUHk/X5k77Kk97Vs
	nPQ/0Isl+G3RhvzQJjPnQ7QDXeKfWVJ5xlQXFxumS4dSXANWUzS416RrOzIyVqEJ/EknAN
	xotbdZz8susPtCmJxG41nV8UyrhLidw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=oNOV8ATT;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf09.hostedemail.com: domain of liujinlong176@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0y
	BRxNABSY6HR//efjx10LFneLX+9DafeoREEfEYHBI=; b=oNOV8ATT7YoUe91sN8
	5qG5V6zESxuMRmGTB8a6kj+N+EJObOiVoZx/yVs0GIUuTJljMK6lK/4JIdCikRyW
	OjEtqGJmYScSNpZFAxzGZVBSkV5pM1OqvHkEAFwEGMs8zl567l/LGhY77uSMRgR4
	FbPt1sDwRrOKDuj3S+yk+4dPk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD339ddaRtr4znhOw--.27094S4;
	Fri, 11 Dec 2026 11:09:33 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Fri, 11 Dec 2026 11:09:11 +0800
Message-Id: <20261211030914.2026084-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD339ddaRtr4znhOw--.27094S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFW8tF48Zw4xtryxAr15twb_yoW8tryfpF
	4fGr1Ykr4Iv343Za1Fva4xX3W5Cry8WanxCas3twn7Za1Y93WF9FW8Jw1YyFs8Ar97X3WY
	g39Fyry2yayqqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jvtCwUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w4XKmsbaW7mpQAA3g
X-Rspamd-Queue-Id: 1CDBC140008
X-Stat-Signature: szpkohhh5fokrpgze7urby9n6g977gff
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796958580-224015
X-HE-Meta: U2FsdGVkX19VntJioxUZpFKiTW27QmuEGqzyoq2A3fIL0XW6KTSlq2nCE1/PCyJoYVSSRoaBf8oHYokhIpv42ZKbdExFyz5AdtxiwVAHuhzTBRYmQ79TIlJyxeqUeaYxLR17+kQTlf8+rfa0ug9m5KELdvYZDu9ydDUsyGjrCbN03XE8s08ljYNFOSbYCo1TfOqU/1ANtq39dEfVXQ7mTcyaPosUw0dEC+aFMONj1DSnPiBRgj+bQiRttYhCjbwbxVNVAZnZ98X3+WVZKMfsLzfG8LoYsPlwnm3p4D1VLRxptSrj6PIwvN3tiJZBMxl4ZNL6su1OryGPABQF1B4La4nP5xR+fMOM/keQlp+8V+VgMSg2YTdzS9TuDqveemhaoI6q4ehMkdweMPDZnrhQyc27sdcKctDXKNz/xXdpmEahuGy9yuXakBlYnKHDYyHX7HrNNUCE0drxMOMC7PQ6pCKeE7NBw94j3v3KXrmWFKmzgHFjrIr7qWH6KvR/hn9AvRxXaeadmLn0iosuD3vgDTiqaXMhA97MbUNuU/GaO+bbqI1ePuV2a96blTabYLGoxokBuuPkuBIctO/iF23Q3bUcBA8s1Ntn46zPHC7P0rrr6TASOWknBrE/2REciuLKRF2kL1r3Qhwb6/bus5y3FYa9+tUAVIOVpctyUCs06TAFfNlRcZ5Vcgfem/oktyNSZyobeSHP1FbTVWEWGqxJQpunIiJWBs26hb40PnRqhIfmd6sbIH32WFfKpzR7zjEuD8m70moMCogiRTFwd01vZGwogOZ4Eet6OLx0VHK2AXDhkIMWoOBRuwqDvADFkjEaqSjZwOVOusevI7PbnVNlyhwVVu2x0hDFxIPELPaSnedPiurFByBXYOyOZkBlFvEvshHXgSOQYWWYsCFkCTjeOswvsYPlT4QZkzA7AujeSsbb81tkcGI7eu/s7wl70clP54KizOVz0U9DlgPImya
 D1xBDq6H
 h03n3omiQxlRG3j/RftaH+ynbl5JFhcuObaB0Kz4LWmQSnr3TsgTFW0Bwis/fbL3vXDLl+98ZFWDFFodp+J1GA1HS0oSSLxyIBtMPqGC2VLb7HZVSy+lLveJq4Ly7voxxxxZmsAtDl5u24t9unulQv4CrI+vEAuvaRwAnxW8Xy7t1eEgct3DGzHf24Bbw5SoPrDg/TeGHTy9Jw0g1PNog8FqcYicG/gSz7pkzVeAQY7Q+dwQykxoujO+gvbkN4VgEoBelx6AS/Cgbubv6NnM1Yo2JHyga6gl413ixrQHMQmizw03HIQMg3i+6TqfaWaTENfzfL2B6+2VRW66ctVczSssvIZutP5tID06reOqaYbWOKwvYCPatjV36zymxYxneMvCOwiUzsiMVO+madZw4xZnpt7HkmF1HRfrzQrSYcO13T2FwUvKpE3DjjtHciqK7u3ZiHjVouC6qUgA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

damon_get_intervals_score() accumulates the access events of the regions
by multiplying each region size by the number of aggregation samples, in
unsigned long.  The product exceeds 2^32 once a region is larger than
about 200 MB, with the default 20 samples per aggregation interval.

The wrapped counts make the score wrong, so the auto-tuning selects the
next monitoring interval from values that do not match the access
pattern.

Accumulate in u64, and use div_u64() and div64_u64() for the divisions.
mul_u64_u64_div_u64() is not used because it can raise a #DE on x86_64.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index dad66a02d9cd..101d2ccef462 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2479,20 +2479,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
 {
 	struct damon_target *t;
 	struct damon_region *r;
-	unsigned long sz_region, max_access_events = 0, access_events = 0;
-	unsigned long target_access_events;
+	unsigned long sz_region;
+	u64 max_access_events = 0, access_events = 0;
+	u64 target_access_events;
 	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
 
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
 			sz_region = damon_sz_region(r);
-			max_access_events += sz_region * c->attrs.aggr_samples;
-			access_events += sz_region * r->nr_accesses;
+			max_access_events += (u64)sz_region * c->attrs.aggr_samples;
+			access_events += (u64)sz_region * r->nr_accesses;
 		}
 	}
-	target_access_events = max_access_events * goal_bp / 10000;
+	target_access_events = div_u64(max_access_events * goal_bp, 10000);
 	target_access_events = target_access_events ? : 1;
-	return mult_frac(access_events, 10000, target_access_events);
+	return div64_u64(access_events * 10000, target_access_events);
 }
 
 static unsigned long damon_feed_loop_next_input(unsigned long last_input,
-- 
2.25.1


