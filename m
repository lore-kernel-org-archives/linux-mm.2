Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D625606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GkHgEzJ7
Received: by kanga.kvack.org (Postfix)
	id 83DD46B0665; Wed,  9 Dec 2026 22:11:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 815D56B0667; Wed,  9 Dec 2026 22:11:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7527B6B0668; Wed,  9 Dec 2026 22:11:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 554A56B0665
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:11:31 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B0CEC1A05D7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:11:25 +0000 (UTC)
X-FDA: 85526597730.17.6EB497A
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	by imf16.hostedemail.com (Postfix) with ESMTP id BA1D3180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:11:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GkHgEzJ7;
	spf=pass (imf16.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872284;
	b=IfZMyY/rH/GkwfIv+SvG+oN2dQ8vJUllsFxeRhzeKNJ8oXu+IAf95P41ygZL5o72Ooo1YA
	QeOtIuN6fRJMSICWHe8O/LL1k2VjxDHTvGKBk7iYk9T7Z6Efu3981Yk8QLg0FRtJvQqWD5
	bxyb0vGD7czJO6KenEML/ye2pPK/H8A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uS42WcwhIb2sdUCGeiCJLVlsT49lPoljM4qTDq/3Kp0=;
	b=EMOJskWQ4T+VypmvfPVNyiyaNbZvW9U3JYBC0u3H/kgn2oOciUrtBM4VAMDEfabpVpiiiI
	zpakQEha3JgpGJJFw2PlrM6YCsq22FYyzzZMYNGqsXQQkqRjwYM5TnXIcq54mpL3qgqvpX
	vfTFzlztJGuEKR7FCNqVboUf4+2DYC8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GkHgEzJ7;
	spf=pass (imf16.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=KiWQDVdZCqBqldowi8j/URM1/VDfLwwV7z9ss2qDKYI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796872282; v=1; x=1797477082;
 b=GkHgEzJ70KmiZJmg0CwNCt2kd+EONkOXEiUj/9/9wegaYMUyo40mdmYzgssGRyfUOjjDLxfG
 YDpb+57cJC6ydZ5owAthyP3+scqasNwO5xlz30OHZzOwckTQ8IQNGBGBucqIsrKbVhRv16SJstv
 V1qa6kC/m2cz9w/Mxne1KVTE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 401b60c3eb1ac081;
	Thu, 10 Dec 2026 03:11:22 +0000
X-Mizu-Trace-ID: 401b60c3eb1ac081
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Down <chris@chrisdown.name>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Steven Barrett <steven@liquorix.net>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [PATCH 2/2] mm: vmscan: honor the page budget in scan_folios()
Date: Thu, 10 Dec 2026 11:11:18 +0800
Message-ID: <632c83459906353d482dbbe35f7dcc2d224feb8e.1796872040.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796872040.git.zhuhui@kylinos.cn>
References: <cover.1796872040.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BA1D3180005
X-Rspamd-Server: rspam03
X-Stat-Signature: cy8symygtx43sykpijsst7drw8g1pi4m
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796872283-412897
X-HE-Meta: U2FsdGVkX18V+aVJGidyfgdTcjchAZ35XVktGpl5rPDzHV+BX38r6vxV4bphNwEWR+6FLb9xxfoOJFdNmGUN7ETVgZKxLDQh3IwVPURnlvWKsQu4kivHU/ziHuByYTgqLLhe12npsaWg35nRk5pe4D8eoPZ9A1X5QlF0Z372C8HVlwoHJVg599Bf3v7Xv6nX2wcij+d8qrKmyghRqz0l5rpDeW5GtDViV7uialHBSUgBeloLhpQnrLCbZHifU2XzKUxt6hbk8JvGA3hDHq4o2/knxfYufL0UzwoYk1V5AGg4oK9LDNUJDHxg2GSLYxiDERLBwUy4X/yvAeoSjbTJq7S5DDNRu2WI742InHwOKeFzDJr/LD+iBpgnUmet32E8uOwWhoqS7ru74RM87LrA00gSUBIzYj1zBxUZZCbXsOK6wluE/CekkoPisAqcc6GA7BKvsFNzJD6fbWgy5b24g+3Wp40yHvGtiP8YY9ROlRinJ+7CexgtwD4bgFKzExcN+ufhQhYooFnMqWk4iC/ISdf82BnIYc+ig254ZlQ6hwXbZFbCeMpQa5hQE8IdlCqdxmRqq/JWOCCXgTlZkDPSO+EBdpyMeVL/Rh7B5olQNKT+FxjViDKYFlTtUSSPZQbAbVUI7hyRzkSSbnKa9GDEiW19D+MxZwYpr5Cf7CGkQB655N0R8HS5Us/0Bw2hw4Aj++OvoCnYFQBbr23mTp78q9NEQhW2JhHEjg43m3dtLLbItHInyj4E3GttCI7HndXveZXxf169HB5uiqnWGn0ffmgS5Ew2Pug8xw9AdFJBxz06VG6yVyfub/S1dzYqvuVVQYsgf/bq3vawdADBjKP0eRiM+AyrfWUCQSVFCHSRApiK6t7BbROt3+jySyHAYGdD/xyGWwTnmdIGLXIhrldfGTXVQgW0l92MOlXjXCD+Mg9aPjjLJagCdOIvQZciXZkTMgznkdWw2Fqh9yc10Ku
 9VplISwI
 THxq200w2yO0gHZ//7sZr3whH0eX5UoyF26UXDeUHBDkS39Ht9BYFkf3GpQ3SuNjt4MJliie3V2qx3wQ0Yqs4owrSZs64IvAGOoi4DhUtkUAEpRo1jBDWUiYLpKBLJEAaLd37SdeWMxJ910AcxkvrH2dyUhBnFmY44jz4eqwv5s6tB8KjjrlNmsiihRrPLL2Qy6vnBo8ToVABBCMV5L8ITGwFZMQaIMqSbHgiRWNw1jDOURkSG4+SjC151s1Hii4COO+PFU2vVWDud5vrgDJ/Qp6bMIU1h301WWzCC29jhN7tiPMwyhZE+zGB1/8l9NrJJOhwE/kmh8fIubWcbyJ3Rncv9nvqp6CgF/yzAtFunQjqrrDJgwA5HA5aTpPh7Pu7PhRXsi8Ie9EKIjL1j7kLPNjyMUHoGHFHPO9LJdmcEOPaunAZRFLn4aMeUfeEMNCGDjbx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

scan_folios() decrements remaining once per folio while isolated and
scanned count pages, so a batch can reclaim more pages than nr_to_scan
allows: with one page of budget left, isolating a 4-page folio still
reclaims all four, overshooting the debugfs lru_gen nr_to_reclaim limit.

Count remaining in pages and skip folios that do not fit the budget.
When the budget is spent without isolating anything, return 0 so the
caller stops instead of rescanning the same folios.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/vmscan.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 11c430ccc428..26b7058544f4 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4858,7 +4858,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 	int scanned = 0;
 	int isolated = 0;
 	int skipped = 0;
-	unsigned long remaining = nr_to_scan;
+	long remaining = nr_to_scan;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	VM_WARN_ON_ONCE(nr_to_scan > MAX_LRU_BATCH);
@@ -4888,7 +4888,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 
 			if (sort_folio(lruvec, folio, sc, tier))
 				sorted += delta;
-			else if (isolate_folio(lruvec, folio, sc)) {
+			else if (delta <= remaining && isolate_folio(lruvec, folio, sc)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
 			} else {
@@ -4896,7 +4896,8 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 				skipped_zone += delta;
 			}
 
-			if (!--remaining || max(isolated, skipped_zone) >= MIN_LRU_BATCH)
+			remaining -= delta;
+			if (remaining <= 0 || max(isolated, skipped_zone) >= MIN_LRU_BATCH)
 				break;
 		}
 
@@ -4906,7 +4907,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			skipped += skipped_zone;
 		}
 
-		if (!remaining || isolated >= MIN_LRU_BATCH)
+		if (remaining <= 0 || isolated >= MIN_LRU_BATCH)
 			break;
 	}
 
@@ -4919,7 +4920,11 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 				type ? LRU_INACTIVE_FILE : LRU_INACTIVE_ANON);
 
 	*isolatedp = isolated;
-	return scanned;
+	/*
+	 * The page budget is spent without isolating anything: report no
+	 * progress so the caller stops instead of rescanning the same folios.
+	 */
+	return isolated || remaining > 0 ? scanned : 0;
 }
 
 static int get_tier_idx(struct lruvec *lruvec, int type)
-- 
2.53.0


