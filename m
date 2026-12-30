Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5619606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 12:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=M2Di9Qmo
Received: by kanga.kvack.org (Postfix)
	id 0E1C56B05C3; Wed, 30 Dec 2026 07:39:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06B516B05C5; Wed, 30 Dec 2026 07:39:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4E006B05C6; Wed, 30 Dec 2026 07:39:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B65006B05C3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:39:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2B29F120BCE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:40 +0000 (UTC)
X-FDA: 85600605720.22.5D7A9FE
Received: from out28-224.mail.aliyun.com (out28-224.mail.aliyun.com [115.124.28.224])
	by imf04.hostedemail.com (Postfix) with ESMTP id D605E40008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:35 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=M2Di9Qmo;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.224 as permitted sender) smtp.mailfrom=ck@hitmux.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798634376;
	b=2Mze2PLFt78VA622GhMGUvCrdv3Ez+sh2K2NZ1KB95mxRbVyAo9TjMTn6Ct8ei6TjPU7W8
	biooE8WBE43sk8yi1gIteQ1pT3zLAhucFpMST59C2eWZvMm+QF+vA6OEaZ9YJrSmKdqRgY
	ZGH7bjBO/xcQZ7bQnMBpEjOr8gpCNZE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798634376;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0dOcIwOaNzL5miSEP7WHDBJI6H3UoXpeNZyGLH8sSg8=;
	b=YIZaGzMaV/Ivw6boGF6HlZMTwYf84be6ZyrkNFA5zGFumVemooOQ5K7xwiWnLDy9G/AFBx
	SOrjp8OJ4WK+dswu0iDfBe3cGM2MmoPXt1cMiNsh/ImPLXgXT+BWXXA3L+SndheLsvqXjX
	HX5Cj4AhVKx8OAliaLy8nEGCPyzLZ34=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=M2Di9Qmo;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.224 as permitted sender) smtp.mailfrom=ck@hitmux.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798634373; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0dOcIwOaNzL5miSEP7WHDBJI6H3UoXpeNZyGLH8sSg8=;
	b=M2Di9Qmo38g4XFTjmDiycdHibKMpWB0QeRbzyaY9hbkZ4NXQDPY46EIgNGcjYxvdj/YN9t71A50ye3FfE8NJbcsx/QpI0erhcoA3StQlZj3mlEBsudfQdU3zTgM9Mux2a4I6C4q/A+5O3BZkIZgr3QEXRoWUO71HqzKqnS9VrYU7faGEDoWyvFPX9vbbvdDADOKLr8ISV8ONxilNv5wqtqqhqIY/uyjzYPUkpWaoLj3ZXJz51S+cH6s6FWhCEnsjdXcDuPzdI/QglpOduTZiVgS2Qsx0nDdN4SLWfVPWxRa+fHMOGt3yEtPMaBeJGKuBhapeoL7sl99gaO7EFKUDiQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07441936|-1;BR=01201311R761S27rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.510381-0.00773459-0.481885;FP=11383371620207036899|2|1|1|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=ck@hitmux.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kZgDou1_1798634367;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kZgDou1_1798634367 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 20:39:30 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
Date: Wed, 30 Dec 2026 20:38:25 +0800
Message-ID: <20261230123826.288731-3-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230123826.288731-1-ck@hitmux.com>
References: <20261230123826.288731-1-ck@hitmux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D605E40008
X-Stat-Signature: qxiithgy7df1by6z5j4jqkzz1mk8ty3c
X-Rspam-User:
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798634375-930630
X-HE-Meta: U2FsdGVkX1/TK9B5mnXMGZ/O8w9ja+29EDv2RRVy4F+CBCH/jjPP/ZFYnanu3rcECtbwTzqJepmxfB+9Ut0dGcxOeI3TuO4paQGU8tnNWeiiIPM1cjuMrW3hML5DIsFbrdyiRTDIxUUWBWGIuplnm66MS8G6ydA3yXYbZvTW50Yw5DHtThEUFmPtYczoBW55IKnyR8sT1Z/+OX5yfpACpnffJXMHIpPZE3tTItQnAn98B8LBOAMIW8qCii46SlGssIIy2k3KGPsPEivj83gAPEdbDs4V+4GibrERuYsVyWE6uoX1JzYpCPwziHUTwRc334rE3Re6oqsTmn3qObQOIM+Rd3OTZkJVmdMdPuy2791YXWAVumI7KjiOPf4qs4/w2WlGblhj9w2TE5uryC0gtEEHdI9CrGAh06DLkTRBcIRHIFSd0eo1WbOKsyvbBqWQOm8R9lSvroHGZG32anqJIu+S2O2MTfGq+bQ1XfpkmnM15Dn62lsaVe2AAsXDK9P9LcHBRdDdxvozrFxOhQ142paMSjERy+15Ez8GjdKbRYNrsE/WWnaS/MeNqTSxjaAsTLiUKbjk/itPPYEomQrGQ1ccsxqfWTJyBaNE2w6S4cGeupC1QWqhuNxU/0EzTFzPKFWt0CVZz1hzl4WZfyMnzXfFSQOST/CdhMDVwiNYQBmTV40JNv6b6ZJSzCg/l7H4PCTa/rivxriNfnBNO+iaY6AS5VbCXlWayteBEXfxu+0CgzXaRLtUpf9arTBWkmPVMZuaVx3IXitYCCny2g61qF4I0ycZ1ztxiukOVICBLwuZEKSR2qs2fanIPQr8Apb1idD2/9F4WIJn9E5e7Yzob6qCh4F/BANCnzurmk+faufTbLo2rYI/1uLOoyyXChsS7IPCnw1bS6u1CWwstAArtu82xQWrQkB5OZTE1H8dSO9PW07v3KHJmWwl7SWkrXqMJAriKRkauI9wFnEI+kj
 qgpzxKpG
 dajpMNcse7ywVdWOrHVkfN6kN5V2S5640bFH4VCz7iU56xO79o86D52oGa6mQAH1xHJCThC6xbJ0iUA1OxtAWNzFKJquaZHjPHNXCnUKuS7CNYotj42yW29C20eCpsjDgC2Y6x6Hw7cdc2Q293bZQr08DPvhNAowHLbRaY33RZbeCB0MB+USC/Lv9NV8ZNkvMikEFLXPi90DOL4BE3Y3Kp9zSBTxVbs09Jt2a5AtE6D21ao2DHlZHZLnW/CpIuT24T4kBLDTA7TOWgSk+rBD/HLyfMt/78smVRVnOnYEhpv39bjHALIZCJVjAahljoTM1ava8uxFY8sCK50BUOROB43Bq59EAXmQakW4jSmvUBCKKYawJB0D5w0SrF3NgAZrPSWpn+mayIMyLhCbsIJ1QoWlFw/hXlrfr6Iibfi7f1utnMauddv3+09Vi7d2ettTFM8Z9XJ+FLIn/aw+cdaNWn0Gz27rSgaggxneq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fast_isolate_freepages() and fast_find_migrateblock() currently check
!data_race(area->nr_free) before acquiring zone->lock, even though both
functions only scan area->free_list[MIGRATE_MOVABLE]. When free pages at
a given order exist only in other migrate types (such as
MIGRATE_UNMOVABLE or MIGRATE_RECLAIMABLE), area->nr_free is non-zero and
compaction repeatedly acquires and releases zone->lock only to find the
MIGRATE_MOVABLE freelist empty.

Pre-check data_race(free_area_empty(area, MIGRATE_MOVABLE)) instead so
empty MIGRATE_MOVABLE freelists are skipped without taking zone->lock
and without touching area->nr_free, which is updated for all
migratetypes and typically sits in a separate cacheline on 64-bit
systems (verified with pahole on x86_64 with MIGRATE_TYPES == 5:
free_list[MIGRATE_MOVABLE] sits at offset 16 within struct free_area,
while nr_free sits at offset 80, 64 bytes apart and thus in separate
64-byte cachelines).

Keep the data_race() annotation added by commit da6d4940b75e
("mm/compaction: annotate data race for zone->free_area[order].nr_free"):
although free_area_empty() uses READ_ONCE(head->next) via list_empty(),
locked freelist reorderers (list_cut_before(), __list_cut_position(),
and list_rotate_to_front()) update freelist->next with plain stores, so
data_race() remains necessary for KCSAN. Any transient false-empty or
false-non-empty reading remains benign: both helpers are opportunistic
fast paths where skipping an order simply tries other orders or falls
back to linear scanning, while a false non-empty read merely acquires
zone->lock and observes an empty list.

Instrumenting both helpers under fragmented order-9 THP direct
compaction with unmovable/reclaimable slab pressure (1 GB 4-vCPU KVM VM,
linux-next next-20261221) shows substantial lock avoidance where
area->nr_free != 0 while MIGRATE_MOVABLE is empty (skipped / checks):

  Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
    fast_find_migrateblock():   586 /  1,033 (56.7%; 1T 62.3%, 4T 43.9%)
    fast_isolate_freepages():   471 / 10,464 ( 4.5%; 1T  2.4%, 4T 12.7%)
  Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
    fast_find_migrateblock():   965 /  2,504 (38.5%; 1T 31.1%, 4T 47.5%)
    fast_isolate_freepages(): 1,252 / 46,599 ( 2.7%; 1T  1.4%, 4T  4.8%)
  Concurrent THP + slab churn (5 runs):
    fast_find_migrateblock():   227 /    812 (28.0%)
    fast_isolate_freepages():   153 /  8,237 ( 1.9%)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 mm/compaction.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 42e490d36..2a1bffcfd 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1604,11 +1604,11 @@ static void fast_isolate_freepages(struct compact_control *cc)
 		unsigned long high_pfn = 0;
 
 		/*
-		 * Opportunistic lockless check.  A false non-zero is fine, we
-		 * inspect the freelist under the lock.  A false zero is fine,
+		 * Opportunistic lockless check.  A false non-empty is fine, we
+		 * inspect the freelist under the lock.  A false empty is fine,
 		 * we just miss this order.
 		 */
-		if (!data_race(area->nr_free))
+		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
@@ -2040,11 +2040,11 @@ static unsigned long fast_find_migrateblock(struct compact_control *cc)
 		struct page *freepage;
 
 		/*
-		 * Opportunistic lockless check.  A false non-zero is fine, we
-		 * inspect the freelist under the lock.  A false zero is fine,
+		 * Opportunistic lockless check.  A false non-empty is fine, we
+		 * inspect the freelist under the lock.  A false empty is fine,
 		 * we just miss this order.
 		 */
-		if (!data_race(area->nr_free))
+		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
-- 
2.47.3


