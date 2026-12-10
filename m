Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBDFF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPHjuyXB
Received: by kanga.kvack.org (Postfix)
	id 612176B064F; Wed,  9 Dec 2026 21:49:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C2876B0652; Wed,  9 Dec 2026 21:49:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5006A6B0653; Wed,  9 Dec 2026 21:49:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C7BE66B064F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:49:50 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4EF7616060C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:50 +0000 (UTC)
X-FDA: 85526543340.28.0B23D79
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7D93580007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:49:46 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=YPHjuyXB;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf02.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870988;
	b=hYfhBHJwlGBLxaKR7bdYUBo52Oqq1MHHJ3ZUIq+tCEADhJADE+8TtY6e2n6j3r3h1vvweH
	tjB3F7Lu3R7yBeTNTxyjTl+xprfNFEyxEJ+u4y+RintccAmzhgzBaNbc7LoE28zzg2m7Fj
	XZ02IKn29R+YdF3TipCq8d4+OrT4Asc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KSDEcLAMviKNb0Q/ml+9Y+PAvX3lor7+37GXS9DoauQ=;
	b=3tzHcSyMxdPE4nsP9Ag/wJF1SMljd6abEzqwSTANRO59PLCLBEQBBUHm5gJcBZjRptuGlX
	Z5z4QxN7GelXU60xWn2tZ8T+x/7URIu4heoYm9SIEMMVWlyId7rpzciA6FnjcbRETVGMNV
	2gVpfZUNhFJqr7KL6mjjXSIln/jr21U=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=YPHjuyXB;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf02.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=KS
	DEcLAMviKNb0Q/ml+9Y+PAvX3lor7+37GXS9DoauQ=; b=YPHjuyXBRTL4bLbNA0
	x01vzKSg7H86QyK2u4yGyELmB8/SfRO8PJ05I3rH6/dUEUbu9YSgkerg+2RKjAtG
	ezsgtdKQASxDS9EgmfweW4anEwoq77siMYlCrmYMOmcsGzFQj1Ki5Ke6CiaIsMML
	xGr5tpoWcMrzfvwpBJbMZAvGM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAXoJ4+ExpraLOfKw--.59516S3;
	Thu, 10 Dec 2026 10:49:35 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v2 1/2] damon/core: fix 32-bit overflow in age and intervals score
Date: Thu, 10 Dec 2026 10:49:33 +0800
Message-Id: <20261210024934.1501204-2-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgAXoJ4+ExpraLOfKw--.59516S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF1UKF1kGw48CrWxXw1xuFg_yoW5WFWDpF
	4rKw15Kr40y343Za1Fyay2q3W5Cry8GFnxCas3tw1xAF4Y93WSgFW8Jw1YyF13Cr9rXF1j
	g39FkFy2yayqqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jx-B_UUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5wA2SWsaE0BS0QAA35
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7D93580007
X-Stat-Signature: x63dzfy9dnqkqw1po84gmp6nmmn3cdtn
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796870986-246547
X-HE-Meta: U2FsdGVkX19QOTb+hK9TE9GxWe1tAQS7jXMpzfAZAmaVccUjJEzTzM6bTLkfRYHNDD38xodQkwRm5Tgh3brkBy96gLRTZY1UUfonVP+u5s8u4grlWTIreWM+QRJ7x6Jc7RSk5MAyU/FxQ4ial4zZ2Tj5oYksUE10J3OdoGnL+2ERi4UvsAwXElFyNmGaeD/5DM9+jAh9g7pL2LFuEjE1ozYREzb2JEFy8bdqb+jEnqosj5q728245VMTw0eKj4MwQ1m+vt27IFp5ycRHKSRRG9CLYkrir8sBB9VivyfNxSayzE/tQfMjVX5xeNe8HCMtn9ZuMIFzarzzqccuPtCSzk/CqKhOKjhfuvgErRkAxFrNdyFk23yOh/53/JIECsdu3K+Rln0qocL4VWh7Wv1Gb2SEjZ67MqJdspjJCvCF/Zj4XCUzpMwVfjJWsufMh2OM/jl8UMjW6E4nJ1V1fn0qWd8YGxOckhs7ZNfz5gknM/NBLOxqTrC/5zWGP3+rkBaOLYDr7BhdEINWMbwtLuqS2FQCAGRD6UBRzL7CCVYuxB3g3ZnkXlZeVHoSI0wceSinRacHqPN2GjET+pqDMC5f06mUJgKUamQfkrTHoSB1W6PBqFXIAhPRJbtw43BSp+5Hxq0y7/DVF9/taN0tBFGNbn8wcWo9ZdSs6n+ppnJGgRnjjaixmIT8UZ21WuYudPDgeIwLd3igMt6YugIfUO7dEexVzNT8KSgOE1t/W1Dwly/SQ9Qs/DxanAlWMbJdK5gDLYVPdvdWFvxhCBR4m+AfyVtLas505rWIypHn4SyxfLbMwatAYkTif7CDp/y/SteTIHaXR2fyas3NHG/INoGvETCdJrMx5MaT8hljP9TN87GMGelLlCZMlj63YNI87J3XxXyo6vBuOJfcdefYbyc640KqWB/hK0cPjk+n17oFUBk5r6n0fmJqLhNNw1zpl10uc8DtXVJcio/jHMaEtsD
 kuM6Bpca
 rhdQv3ZnVjozIRiFsDNg8jwrF9cU7Qw1nQX1uEHTUjDb1WMbi0PFcmInvbkY11nvbeftFFsNB6v8XTjQQU3mNbkLrLzlcNddF/lpIX7FFbd/ggsk8QUU33p1PXj2JJoExcLAWsNCy8aPcGWMvilHGH3VgmejB210Qj3rtz6/PDstZ0X3CXlALJRYohe0blOpYUgUEJqdPpoNzidB2LexDJPt4AavXCZLkg/0kEyjv7XzVIiQQRNrdKgL578qHjhtuXSr/WVmFmviUTSBcqgA1BPVJnlJ/O/GXawspG3kMD22LixD1v2daruDOIz2N0sGtMxIP4AFWz/h5wKeSty9EliGHf80ArCdEkkfr+Slzp1ZDkwOsXMZMJFqmYneeFLnqs1MYvoksmDQrZbH91/QDtEXMhZDSmztfZksaDeLSz1BK/gl1RHvg8jJeY038ic5JAeFhbGZGErDU7gg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

On 32-bit, damon_age_for_new_attrs() multiplies age by aggr_interval
in unsigned long, which overflows after about 72 minutes of monitoring
with default intervals, producing incorrect age values when monitoring
attributes change.  damon_get_intervals_score() multiplies sz_region
by aggr_samples in the same way, overflowing with regions larger than
about 200 MB under default intervals, producing incorrect scores for
interval auto-tuning.

Use div64_u64 for the age conversion and u64 intermediates with
div_u64 and mul_u64_u64_div_u64 for the intervals score calculation
to avoid both the overflow and 32-bit linking errors from raw 64-bit
division.

Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..046f9acb1362 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -991,7 +991,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
 static unsigned int damon_age_for_new_attrs(unsigned int age,
 		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
 {
-	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
+	return div64_u64((u64)age * old_attrs->aggr_interval,
+			new_attrs->aggr_interval);
 }
 
 /* convert sample ratio in bp (per 10,000) to count */
@@ -2379,20 +2380,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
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
+	return mul_u64_u64_div_u64(access_events, 10000, target_access_events);
 }
 
 static unsigned long damon_feed_loop_next_input(unsigned long last_input,
-- 
2.25.1


