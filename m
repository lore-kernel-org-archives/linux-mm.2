Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 330A5606A6A7
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L8h8v74Q
Received: by kanga.kvack.org (Postfix)
	id 325A46B05C3; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FC4A6B05C4; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 211EA6B05C5; Mon, 14 Dec 2026 03:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A56EC6B05C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:17:02 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 145B3A026E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:17:01 +0000 (UTC)
X-FDA: 85541883042.16.3CABCA5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf14.hostedemail.com (Postfix) with ESMTP id 715BB100019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:56 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=L8h8v74Q;
	spf=pass (imf14.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236219;
	b=QWRP87ZcMdxcMSI82qsB8yXfd9WLH6yPyNqY6O90khnFkyV4MZqWb7KceUt+/7SQfjw4Sq
	bpigVNiMIN3rdTjr2ReBmANszurgulehkVCXwjPmwRR2MvOomPfgPiIzrA56MtafjRb+X8
	WrGxZLiVQvbbjHxO6tys2Tvz3fm2oYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lzc508WoObSdFllEg6yWKIk8S5uP6XPfniBaCnvVCwk=;
	b=VfO/duUjiHIAxzBgtteu2PIfGIyGbVC2O/mAO6nVghiGx2ufO9daWE3K7CcT2rVScydQ9z
	1OHwv9hL819t6Ex0QXZuZn3/mzq4qZ3tN0yeHaz/lfIRSKn2Tue1dkVzXuA0wl0uhI7q42
	QPp3zZlp8Tu3jTs9YIKlGT4oZkowmv4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=L8h8v74Q;
	spf=pass (imf14.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lz
	c508WoObSdFllEg6yWKIk8S5uP6XPfniBaCnvVCwk=; b=L8h8v74Q0KF5KeYUE8
	148JP63VFhSeKbQMShU3zygjz2TLPW/haDOxXENWkBA7MsC3xGbk97pFhdI9/LfW
	LDmYu0C6hEPIaHjGXTPAt7SeXGkykKQ14YzHV50BVSQ9i2K2H7C6WjilIfYAHzos
	jLj8WJR/U3Pj4bgrlati+r9iM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX5pnrpR9r914XLw--.51307S4;
	Mon, 14 Dec 2026 16:16:45 +0800 (CST)
From: liujinlong176@163.com
To: SeongJae Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Mon, 14 Dec 2026 16:16:40 +0800
Message-Id: <20261214081643.3788770-3-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgAX5pnrpR9r914XLw--.51307S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFykur13WFyDXryDJw4Utwb_yoW5CFy3pF
	4rGr15KrW0y343Za1SvFyxX3W5Cry8Wan8ua4ftw17Za1Y9r1FgFWUtw1Yy3W5Ar9rJF1Y
	gwsFyFy29FWqqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jvq2NUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5w1HWmsfpe3SCgAA3T
X-Rspam-User:
X-Rspamd-Queue-Id: 715BB100019
X-Rspamd-Server: rspam03
X-Stat-Signature: 83zu7ecjpidbphmw7pdio34u6wk7hsce
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236216-444431
X-HE-Meta: U2FsdGVkX19BG7vovUprMoe2obNwVJF6FuCiRQKuQH/jmwvvdot/Y/B002npEFbbcHRdi9yCRMfq7Ksks8+b9hxHWWfwPpp3IkCzHTnQo80droBqr5PXOVm1id7lUxNx4NoG2wbHfWy5KuTbk4aVOaSLUEWR92yVR02wA6BYcaBBgBrVrYO2ujPRc/9QaMy9oCfL09GhWIcNe+tL9GbQHnCybdVVsG6/kx4ZO39+MCUWClPeu50nYgk43NxP/bzY8D0eITaefQ4yUPf40+qxJLiy+8RajqXNCmisX+fxAFz8NKhwcsrJOwRBvyYrQ90MDJXKKFwl4Q/rQlHpj24wmhoKrY7v7xa/reL6VC8gKgmyQreVN0w7eBWTk3svpbVXtDsGgWXVU87QLjqg8EoQ+BHehZki2IXgj3uoarAKdUl2jqjZZvXoLsxtMXAU3bwXEhBP/3Z2QzFKFYW7WsaZKzI4GiHX/CUUfaYs8Gg2Zd1uKNd4C/p63ESDtk5WF0Wu2xOZvHXcs4lkyRUoOWCEyFxDu+qbgKNmPkGSy6wHSfUD02pEA2s/7zPhRLgg//hRbM4AnvfD5VKgCo8YrVtWMF7mdDSpahafpF4OFf/7ULr07kuQknBH8wf0W+Yr1nY72yDX/4RORbrGwXUXc9I21+hE+zeNJ7HIKlCFHqQqtAoIZ08XxQB+IsfSv6FN3quFXzErZvBWG1HmiJoCcDoxBvDhh0rSQ8mx6m3dFGXd7UCfXBcOzKGh4yP/g81sqUHSOivnQx0wEECXmtcLMoLBGRj0C6FMmWz5bu5WegRigfhU7GF7krBBPCetGotZS5rjkq1wS+V7rNhdNaVRRVC0CJiKWOpGD8ZvueM73EGZ27JudsruJTN2yJ1NBz6HYHz0JBQLO8jtMRkTyPdHRAQQhU3XsVTApZmYEcsDFBaBjpplfF/zy3x1xgDtajMKL37+GJhxm5FWx0t3nia8Gh+
 usOvhX9l
 hT8WGtTUnvelG22fSD0FZ4ndYKsRub33bq0ALntSLI5ZNh4O+on8OaH/okSbgDWxopjyTDFZc0oYuJQSQGPgXgZIpeH/7CJF6f0qtRvKfzmFpZOIToAUW9VTfb/CCcWxfAPD3mBHGyQ6nELFMTBoRJDH4sIFAac+MNn9snRZ9vo4nLgQTLoP0OJalrvWenOdHmy0hGdLNQ0NN7sl5BoBCWfK2DnANGIdQ4G5DybCY6RI4Ul5q3PzZcawkqmmAo0zyeUyMJfoEWG8PE2KfszV8o2m7KjtP84/F0nlTfzg4bItb1I6i57dJ0YdQuCuO6ITF5xGtxaBz8q93LSjOinx3BVQikg4ZAmbn0co7dgPv/Ada/Ymm5ZvMMu3JIsPZSpVZHd68VbbQLPOZutNuGYPP4uKaePhz6CLD2n+J/+Kz4TDal0EjkAIo8vuxYZUpU12NhjIOCEXS1VrGeE4=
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

Accumulate in u64.  Calculate the target access events and the score in
the way mult_frac() does, by splitting the division into the quotient
and the remainder.  div64_u64_rem() and div64_u64() are used instead of
mult_frac() itself, because mult_frac() would do 64-bit divisions that
32-bit builds cannot link.

Neither max_access_events * goal_bp nor access_events * 10000 is
calculated, since both can exceed 64 bits on large systems.  The score
is calculated as the quotient times 10000 plus the score of the
remainder, and the latter is again split into two steps of multiplying
by 100, so that no product exceeds 64 bits unless the target access
events exceed U64_MAX / 100.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index dad66a02d9cd..68f54cd6e623 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2479,20 +2479,29 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
 {
 	struct damon_target *t;
 	struct damon_region *r;
-	unsigned long sz_region, max_access_events = 0, access_events = 0;
-	unsigned long target_access_events;
+	unsigned long sz_region;
+	u64 max_access_events = 0, access_events = 0;
+	u64 target_access_events, score, quotient, remainder;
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
+	target_access_events = div64_u64_rem(max_access_events, 10000,
+					     &remainder);
+	target_access_events = target_access_events * goal_bp +
+		div64_u64(remainder * goal_bp, 10000);
 	target_access_events = target_access_events ? : 1;
-	return mult_frac(access_events, 10000, target_access_events);
+	score = div64_u64_rem(access_events, target_access_events,
+			      &remainder);
+	quotient = div64_u64_rem(remainder * 100, target_access_events,
+				 &remainder);
+	return score * 10000 + quotient * 100 +
+		div64_u64(remainder * 100, target_access_events);
 }
 
 static unsigned long damon_feed_loop_next_input(unsigned long last_input,
-- 
2.25.1


