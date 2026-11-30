Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FAB4606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPoBVHaq
Received: by kanga.kvack.org (Postfix)
	id 711516B05B1; Mon, 30 Nov 2026 16:53:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64BFD6B05B2; Mon, 30 Nov 2026 16:53:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49EB06B05B3; Mon, 30 Nov 2026 16:53:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 887CF6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:53:03 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1D361120CBC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:53:03 +0000 (UTC)
X-FDA: 85493136246.21.6B7258C
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	by imf13.hostedemail.com (Postfix) with ESMTP id 363D120007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:53:01 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HPoBVHaq;
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796075581;
	b=KdjvcFxEWSurd7fZWPv72jGApwEUPBDuebQCjNUWkR2D99HuQxCQxArrm/2utfU5odXta4
	U021HOU8apXaXyibHJAQ61DOLYuOcN65YFI1+ngF4UTZa0IQbw5pFV1lLM0cuPJ1ezLtZL
	zlbkivCPalT3ZfndGWTGWsyYFsUCYb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796075581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cO8nZOdISzjhYBc/AO5vTJwTF/d9IbWx6mzJt4L5a20=;
	b=wUL09CwqxkdjRIHB/NpXV63UafqFZm89/WxjXNa7/aw6wDVqvbR/Y1pmmVw3LzFdMeYfbs
	0Ilg7ZJ5+ZHAHRm+2xUnp3iFIamNTBKV/e48bP+a5Sx/BVyglLzQVYoLUZXRRO1/Ou4hvl
	dD5gx8IZVkffpUBarzubWyWO1xYO6kQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HPoBVHaq;
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.54 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716b58a4365so6166412eaf.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075580; x=1796680380; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cO8nZOdISzjhYBc/AO5vTJwTF/d9IbWx6mzJt4L5a20=;
        b=HPoBVHaquxnjRdJZI1hAbQoWiAzsfiDKdBAxoJ8kxKJ5i0rbuWiNJ2OUUssk+Sy+Zv
         EhxZtZsFKqOvFqnU71asA4NErIvcXZmji3AXbex8JY9quqm4vcqSoqfQxjdxv90nb6PA
         n+pd5NLkwC+V5qP7wcPgOqKTDbej6VSxmDN4Z9nr3Ov0kQzOHxyI91M0rbKqx/cViY3A
         O5CwMZutofQVFi7TXewXYRHaUkeDqO5NXM05QTozzWvIQB/iSeelOnPZmdeuRM0iay1T
         vzLxPVCaXT3C4rhpw2WqhAFBRchfSvKg19x7BFSTnYNBZ8FWvND0wqe76sqbDSWpUuNv
         ORkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075580; x=1796680380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cO8nZOdISzjhYBc/AO5vTJwTF/d9IbWx6mzJt4L5a20=;
        b=gsyf3hck9AuzOPbpF/4iPp6ySuzR6zcjEJ9ayd1UkagmOKAwUKbuwusIqpAF024zAV
         aYgecPSrDo3TnhTGY/IyYz+R6whXKDxh5mQ0/98iIIp07VaX3DSCJRm0Jbcn+VVKoYD5
         XK7RZoiqy4SutPJJ9mPzkOwrnD5ieFnN/TTlUp68e+e9BKxVe5AoJZHmbmduPD2S7qlQ
         udQbBG8TmA/vcinSRHiZOVumMnU5QZ+TmgtJv1TCh4EXJMyLT7ST3UzMbZ1NG0SSSC7n
         pyQsoZFG7kPU8+KEehuEdcxtavB64YBDfBhdGbt3wVAIYbBodRTz2k/LJUWVE59Oaj0r
         Z57Q==
X-Forwarded-Encrypted: i=1; AL+hErFqeV1qZtBhIKgqTnM1mhQK4nZdxe36XF+faAzej7vNP3xxJ9gUE8xPXb6l0LfxF0+9q9kyCTJUNg==@kvack.org
X-Gm-Message-State: APuU4Z9WM5Cflf3hiWmJyDAyFhYqhQprPZaS/DEV6GGnlcED3mCZ83x2
	Jpu93OqQAg62ejXY1i6bRmfMrnR1+kizhnRtSO0heLlLCrShMEPKqUAg
X-Gm-Gg: AZFdTZeB1rvcsaP06GzaS0n0dZ/Sj2caQQeiE+S76ifMltYyKHUZ6tD7RUFGRimzcUm
	T/POt6NUUL+HaUTTTL3MUVeQwddpQC5da2eoCICnwKRM9BfO8mEh9s9t9UJLCmbokYc6b+ia29O
	4rU4pdjN/PVIomV2VW0T61VD69zWAqRkgdub2ucmYmKIMs8R4WROeXexPhCy0JecJX3pEUT72yg
	2imkACRProP3ZfrxjnzsPZdZ6n7BGipooVTrja8kCXD45GxZkpoItdIIpdxDqyHFxVtRVPmynMH
	UUrj70jbNZv4bcp1mLrpk6Gp4Z5pg8+bH0cmaDiWixSJGvTIy0fsaknw2cHkCv+e4nhBu71hnYE
	EKSKsYX7VQK/uXeFx7zASd4jIJGKA+pykUZoVU5WABvBkGez68ee6Lq/6yM6kZFZnmHjA68VnsV
	DjOH1c+DQayerfDxUEM7ySsve6EEIWg+0nXbLwTnIVBo8O7BboicNVKJVfU1gjn6E7/HILcm7Xn
	ku93p6K7Q51SbJoe2HCjOFwsUnnqm68cvujN+Hd6Fmc/vV5KxW5GXe5DOaWoQB+VuOa/y+yDNXG
	im3g6ZnntfjxlWpkL1OUNG8KKUhfThDHowcdERuFPICFjw7MoX+pMdszFrLA
X-Received: by 2002:a05:6820:2208:b0:71b:bfdb:92e8 with SMTP id 006d021491bc7-71bbfdb933dmr2570400eaf.20.1796075580122;
        Mon, 30 Nov 2026 13:53:00 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:14::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b8590ba0fsm10953504eaf.2.2026.11.30.13.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:52:59 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough() out of the scheduler
Date: Mon, 30 Nov 2026 13:52:56 -0800
Message-ID: <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 363D120007
X-Stat-Signature: jk987nn5bcujedjgn3wbjzn59zndgtn6
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796075581-104232
X-HE-Meta: U2FsdGVkX1+OAbmuqStFd7X8K2ZOuaTUMwiueGnJeTxxLtFh6Kf6DjF0149m0F5mpzHEwjQT7QpkxdlaPUEZgpblh6iQ2VhVIc3Wwsw34BCAMLNpQ5TgHPfYGn3O2vignSCgtK2qWtYmdqN840go3fymbIYdVBTPA0ntJFq7ubTEVGtYzyEXFAbfliztbIdsmWYH9wljdPxY0/0wNqOMJOUhpIdIAwkHt+/oDhI1HSSo6nCNn8c0T0dQ0cjDT/Mb0YtETBrGEtMUumUEwh8H1IkVnTBghf5A8CMuhu/of3PokQMQ/du89x5Z+kXfdfjAkY1Di75znys2J8ANtkPud8PaFBGf2xMrBk3yDUYyT5MY5YdOkhpvTMPw525/CjbPKZl+MZXaqs//NPA71UfqXWeqfhaMiuh1JX/m+6lTHebnwVybCoV0uU6pHX/0kyUQnnJuZ3JbhfhQ0lP6FU1Q/EhGYbQKbmS+nwt0uwjsHzf0DHjTAFGiGgErST5Z6U0lRxTjARH6aFOg/VVkLKRH8w4eJKojZi+jJeuR+COMfpiAZ1vc+XaX8TkAnHmAYA3XB8dxRUlg05toX1XPecRtP5vBrvmAUY7wBjiu6PWMuvy/eeaRPhXqSEBsu3S3MRz4GLADxFZiwtWs+oEkWrshB6Ure1rcZSSmvH7zQYGVH4i7DVnaMxWjOhQLbu++ri+0IdHnV2dTOSFuVhOmt8WYOUAcAfuT66FV2WOXYLPjRK19SGdtrHtUBJyxXEaXfXonCkdJfpxrvho8cT+018ZOkrmzes3FJP9KU8Xkj9oHqjb6TikfKJ9hXDchs4TQSGeXdBdvt/Z3u8aOpRecmNxQcZZ+9lqRFlHzx63pYvF7BFP+b1lXKEC3t9y2QmiMQuBcrCV5+ApSclHIzRZHPDb7xOWJ8PI5avIUYaFmhLQ4EMZ74SrBouWVT8BEKjbzpCp1o48jssfE7L2O8X+CqK+
 adrG+Bzk
 pRo0fw8cTtzhDcZwJ2DC05tLieOwn6CakJnyEYMjHh/XwRfLa3Cg3/xDUOuF2YoLqw1b0XPTyztMmtjuTsSW0YrB+aedmf1BYJfNQyBEaPh/CnqTYNclJuki7uhXzcM4HpUQGhGp70uoQ3tC5zcJHVL0L0S8q4G/Rjp+6VYCuVCDdYsWsb93lc2pkVFeZeBIHQfZvgzFx0Ygr0N/Aip1XUcBEXeZG6I3UAy3ccYJ1NJozn+I0Fo7gGl4pr0eg3wjFuf+m/rhmb5FLSlUQ+MNKAVcP9c9OSceLro6bzIxWmWBWXo67r+s0LPXKf6rDEvk96s5DD/ALp6M0zsXPcX7lRPilffKd5/UDwpK55QCTIm57hVqaf67jCkhR3uaBA2yzeHRltFDaEs+yniuBhgCY4HobuKhxErmPGOk+Sd+H9d/cDTBKgY+YpUTZmuIFOMtnGDWQWi8Rm+8gfoyHT+EH6L7BXs6sEeerrmwl0XUUMjDILJTgWHKbDoWbt03M88lOTdHhceejjDstXYMGQ+N/JWTgI5A7Mal4fd07+/7wQKp2BmUxODHdqjT+GivL9euM3SqJ1us6t6sG9phg2sUvWU+OpdWcHDyZv4Tmh7Y39CkrdcZdl9FPiqPg2ufFP3QaIzdvDrkzIMdPI7cBKjb4/viDyD/Ir+gClBEWXPBxedJgJqbjGssfl9oxCqx0pBc1ztuWEePc3Tt7oJPr392Kc8l7tHlAqmK3963q5FBpothDV8P4Ppay6RgsXq5xonON/UrDILsUZ4x4pwM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pgdat_free_space_enough() decides when a top tier node has enough free
memory that NUMA balancing promotes slow memory pages without applying
the hot threshold. It is a memory tiering policy, but it lives in
kernel/sched/fair.c as a static helper, so mm cannot use it.

Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
next to node_is_toptier(), with a stub that returns false when
!CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
so its caller always gets the real function.

The next patch uses it in reclaim, so that memcg limit reclaim and
promotion share one definition of a top tier node with room.

No functional changes intended.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/memory-tiers.h | 11 +++++++++++
 kernel/sched/fair.c          | 28 ----------------------------
 mm/memory-tiers.c            | 28 ++++++++++++++++++++++++++++
 3 files changed, 39 insertions(+), 28 deletions(-)

diff --git a/include/linux/memory-tiers.h b/include/linux/memory-tiers.h
index 7999c58629eeb..e32a02f85f517 100644
--- a/include/linux/memory-tiers.h
+++ b/include/linux/memory-tiers.h
@@ -56,6 +56,7 @@ void mt_put_memory_types(struct list_head *memory_types);
 int next_demotion_node(int node, const nodemask_t *allowed_mask);
 void node_get_allowed_targets(pg_data_t *pgdat, nodemask_t *targets);
 bool node_is_toptier(int node);
+bool pgdat_free_space_enough(pg_data_t *pgdat);
 #else
 static inline int next_demotion_node(int node, const nodemask_t *allowed_mask)
 {
@@ -71,6 +72,11 @@ static inline bool node_is_toptier(int node)
 {
 	return true;
 }
+
+static inline bool pgdat_free_space_enough(pg_data_t *pgdat)
+{
+	return false;
+}
 #endif
 
 #else
@@ -116,6 +122,11 @@ static inline bool node_is_toptier(int node)
 	return true;
 }
 
+static inline bool pgdat_free_space_enough(pg_data_t *pgdat)
+{
+	return false;
+}
+
 static inline int register_mt_adistance_algorithm(struct notifier_block *nb)
 {
 	return 0;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 0c8af1cac2d5b..aadb815960558 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2764,34 +2764,6 @@ static inline bool cpupid_valid(int cpupid)
 	return cpupid_to_cpu(cpupid) < nr_cpu_ids;
 }
 
-/*
- * For memory tiering mode, if there are enough free pages (more than
- * enough watermark defined here) in fast memory node, to take full
- * advantage of fast memory capacity, all recently accessed slow
- * memory pages will be migrated to fast memory node without
- * considering hot threshold.
- */
-static bool pgdat_free_space_enough(struct pglist_data *pgdat)
-{
-	int z;
-	unsigned long enough_wmark;
-
-	enough_wmark = max(1UL * 1024 * 1024 * 1024 >> PAGE_SHIFT,
-			   pgdat->node_present_pages >> 4);
-	for (z = pgdat->nr_zones - 1; z >= 0; z--) {
-		struct zone *zone = pgdat->node_zones + z;
-
-		if (!populated_zone(zone))
-			continue;
-
-		if (zone_watermark_ok(zone, 0,
-				      promo_wmark_pages(zone) + enough_wmark,
-				      ZONE_MOVABLE, 0))
-			return true;
-	}
-	return false;
-}
-
 /*
  * For memory tiering mode, when page tables are scanned, the scan
  * time will be recorded in struct page in addition to make page
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 7fc56a8c66518..caf28ca662f75 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -299,6 +299,34 @@ bool node_is_toptier(int node)
 	return toptier;
 }
 
+/*
+ * For memory tiering mode, if there are enough free pages (more than
+ * enough watermark defined here) in fast memory node, to take full
+ * advantage of fast memory capacity, all recently accessed slow
+ * memory pages will be migrated to fast memory node without
+ * considering hot threshold.
+ */
+bool pgdat_free_space_enough(pg_data_t *pgdat)
+{
+	int z;
+	unsigned long enough_wmark;
+
+	enough_wmark = max(1UL * 1024 * 1024 * 1024 >> PAGE_SHIFT,
+			   pgdat->node_present_pages >> 4);
+	for (z = pgdat->nr_zones - 1; z >= 0; z--) {
+		struct zone *zone = pgdat->node_zones + z;
+
+		if (!populated_zone(zone))
+			continue;
+
+		if (zone_watermark_ok(zone, 0,
+				      promo_wmark_pages(zone) + enough_wmark,
+				      ZONE_MOVABLE, 0))
+			return true;
+	}
+	return false;
+}
+
 void node_get_allowed_targets(pg_data_t *pgdat, nodemask_t *targets)
 {
 	struct memory_tier *memtier;
-- 
2.53.1-Meta


