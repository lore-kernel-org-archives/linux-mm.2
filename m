Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA2BB606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Juefm2ny
Received: by kanga.kvack.org (Postfix)
	id E2CB16B0665; Fri, 11 Dec 2026 02:21:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E03F16B0667; Fri, 11 Dec 2026 02:21:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF3D36B0668; Fri, 11 Dec 2026 02:21:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 612D36B0665
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:21:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CE3EC160842
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:09 +0000 (UTC)
X-FDA: 85530855858.25.AC214B7
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id 03DFE180005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:21:07 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Juefm2ny;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973668;
	b=UoK9xfIExWA3BUEx42Tr0vVcc2UzC9JZPWdTWW3IzcQkUVowLR5FDAeU/eb4CJDEnUrIlJ
	W6FJhdOWiRkxizp+1qJNn6QMMVtWuogjVqGjvab0qew2rDZD5qnbpqP09ccMACLpa+2juq
	RgP2KTuC+MiFUZruPig1pVfeQBcqf/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
	b=ngAU7Y9o604UUxRJSW+HWXh6e1CV0iKxvdMteI5hb5q344+H0Ht9HFSSYpYj2f+mOqZUVu
	mVrX6yE6IZ6WJc7y8aV/x5UmSSei3efli41zjHZIKceBzBRa+fhMrTwVZJAkyyIcMocqm3
	vHGVqtZMcwaZMpEp+wbHRIzToGYSLYc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Juefm2ny;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso333100a91.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973667; x=1797578467; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
        b=Juefm2nyAgqTsSGyH8d+pFRrQW78q1+EIRhGgrATmjFpxeF/Cyi158peKCifaL2dKo
         ksoNAUCeG6KBrR3cCWCHc8+3qli4bfsK2eaiPtseZtf0L0QyvF/+p1fG8Va73rW1UMVG
         3ctmnxBj7ectK0eB6G0Pxvh7utTieGhUADp3HAaWPqHR9m0d1v6T8tadY4CQ07A0rYEN
         7SwDYukwYIvLwOUmqH06HDl6gIsCPbfc1GWOPYEPVVq+0WplZXjl5qdNpzvxIPdmCYbw
         WTjGMgTZbUoqdg8xmmoM0WbbWvQd/2ccW/DK8K1SbATvGkeYtgzsNDBhyX0GtZu/rFdw
         Zftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973667; x=1797578467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWUDEg5kT/tlzOSspbdwlVoXEd6c9DKSS5nqbf5C3Mo=;
        b=0i0B0CLAcdwyERLyC98Oio63owjXP3uasPFCaJdkttNCe+QAJDvwR6AKBw6kDhce2/
         +s375/0vaeXDdzzS3qd6vapEdGhy4qg6/qKv3CeHibM1f0kXmxlUC9SStXMCx3Wwi4tx
         2Lc+m5gA/Pc2j8IhUUeAB/LekhPJm/xl1a7xNwCgGicfIspH/v8qV3vu7Nsat65qPq1S
         TdbYXaYmSHm81gWatluVWkUMq5hsxFlRAOt1BXm2Baec/cHhVceT2cs1RItTUk+VKvgt
         YfSIVsim3VIl7EaakF9sdv20FK8m6vCC939wjP5FWsaL5TA5LczqEfKpzCcZ2/fVaEdb
         ND3g==
X-Forwarded-Encrypted: i=1; AL+hErH497LS16HuIk9AeD/1dXQqsc55apbajHpzeLXbUzPdzTpNkSox+MpDN/wURkLjgxdTYlm//v75pg==@kvack.org
X-Gm-Message-State: AB4q+uF1iSEgXjn6B+61Bo6TYL6aBK7g8T35WQOcFJq4Qa54LaTo9T/T
	6p6PW+PWoGhrUAKqt3KFX+1uGUVi3avqtEtqxE9Csc23AAhd60zQLG0q
X-Gm-Gg: AZFdTZe7HmK1NjFqTJpkd9vkaAARpS4aSPvHrYqERZcSf/p9gTfUkkFiH3xL+z/y2Z7
	tNa5RpQN8XjAyqCAxQtDS7id1BNgcNMC1Ig1zXrW3yrcREvLOCoYlPvK4asOOjrEdRyI2V4YRE+
	v+o6KKv1lhRH6Aj7p3LkxKGdr11Rzm5LjBqFauFcT3WFjCRp8l2fuJjOek+8mrLPbwKmce0yFNU
	JlJg4zfdylRwsqKaLVnxw7VMXzslvt9V95/6JF2EDJiV5qkCN8hxO0SnNhsHolGlD8x8k6BPErD
	Lt9WSMHhGYwCjiEeUCysHlAGgkMqTojFe+iS3/8s6sWy4UsY7GH6SxG39nUIFuQOsJ0E/7pyux0
	X38X8xnEPz8STTUokZRjHJC/f3mZRbXjBjm39z/R2JGJvHpFx2bYykWK5cg7X3tIvgvPhUJm0wO
	6nGOXiwROAuOIi1oTn4pL61ZTKrwxDYTSbsBGjKsL7L8BL75fX0UCeMFHjEDUZpJVnWRKosqBjO
	aqJ9QhTGif26iGwszDRsOstLUDoN7MAAOh3PBXaWpCxoopIkQFhuVEVikC9jhQt5YvQVy9BcGxa
	WKrn0mpSruO153w23J1msT02gIYKTb1NCv7/19vKaANAaDch3g==
X-Received: by 2002:a17:90b:1805:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8ba1c66b0mr1517934a91.1.1796973666371;
        Thu, 10 Dec 2026 23:21:06 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e86bea4a9fsm523171b3a.8.2026.12.10.23.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:21:05 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Date: Fri, 11 Dec 2026 15:20:43 +0800
Message-ID: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: juz8gpyy3kmyg95bstd4a8qq4fikd5ja
X-Rspamd-Queue-Id: 03DFE180005
X-HE-Tag: 1796973667-954310
X-HE-Meta: U2FsdGVkX18HbX3BEKryOmf3fXDvJ9k/0RP3ePiqb4AmwYxg24jeABHR+Wa44HBLMH+1o48C9jRAHTJfOh+pRTHHb3wda+3NcqXsv+mFWCtAlwOf9a1dy45NkG1wHJh1qO105VkVFvYTBr8jJ649ca9NvNYVpKC6ETV+dKnR1tedVtYdIe3OgZsfTmIOqgmtDRWYwqnRipTc7N5QY5O2fe6vJtBHOSvW+uwaCkPoALpY2Kzp+o35bCvV9m1HEwRqq+XUVPgeA45+feh38Y6bjW31K9RZSLHPYiYVJn4kzVzvylefDMrbI9Y3MP8r1f6KW94p38P5EC4DhRMH5oK/vXVm3qmrUJUFDY9IQ4YEEVLWwXVrY6bZMsS1EAYLrQrFfNL9DkyhbzOb06bhj4y5ShE5MDfSpRMTD7QDTr9xIfqxDY9611OxTEGIHnqFm8/Kuq5SNQjQUgE4Whni+HZMC6F3tIcCsBZvXwOrFNgpxfAD2zQdn3/8rjqz8qv+56COjgxRh67x3Fci1Qf4R0G5PVu9eFg29sL1zNLHdn8KlVK49Tka/1e+HFBnSu10iULsWleMyu2rojz43seeRcOUe34T2rIT5HIX2ok98THrgt8v6bsHwtHsL6n63EARJdv0ekyceP+zlpPduk2FJGFSMsXBG7P9oNRRrWzVEW2oaN95xQQZRJp0p3Q/DzQlUd7xeKpgTPlaJJhv+qYIPdxBKbE0RC6gfgd1s3afJelKv2ww6lFJtkTlnaMgRxyt/EjzkyZR2QdNUV1sDPIApocIJFMf2jtnrvYFt1uGa+colA1/v9zKN/KerzD1sJBClFJI4CMJSyA+QLxqvu/MvyzSRQLCp188cIkEXVlwGKaRLwl5SkDiixjWjq/ln/neCf9YKcFo6IEkGRU3RYnJ6chD/N+YLP/qlgwusXsDEAe/0Rxmf2qmfHSN2uFcymlQNPXUUUIWgYg6Kwq23sTjg0P
 2lu4UhCb
 3C/aGbewzH9dawbsHmZpN+OJQdFuFyO1nszIkeYQJ4ZvsGc7RtLqxeu95lX9M+tNhLju3SmIV8PvBI8fEAzXc/uDZWjlC0HqMwX7SWmicVjd2cOxBLfFee7JbCJWpL1jeNfFWt77BFP0PvPnoYbDabcPNOhTupxTySELVn/DhLVQ01HPfJM3vR1o8PBhLSnzsgl/a3MMJZi5FjdmgEwx1min4vAP+hwAKrmqDfg2eYH3J6tsYqirpJNjQ+yf9nN3QiPyNOJ9Bcx0qvCLGC3fXs8Y2qhyhymkmeN4m9fl/rKnDGJK/gcrdfnPkuTU0fjRfcXl7vAmhmetsMDAEQWAnhIeELAS/tIwP0oXJ21nC/7hJPBJF4ehAVP1UzMxL6vqwmmq1qYluAful6Ivo6cERm4JSE28vLST8ayrCtNjTNIO+B5iwsiMRbhREaKWHXE3CM4VHasFwra2r3IEtEz2axDEmwdKhu3BFmqREdqKbp91cQB4TINd4f645+4DsBu3IHFBCftoD6MEe+L/fVkMCPw6l5AG8qtSUX5L959RFOtAI0sS8F5Paf9PqZsj3JYZODhtMCAkOrvhXF0yMxFNTubmNsJ1vDsAYxdb1j4yc79qCGvjEne+xTBZFtVraoLVb7zk/k4CyVlv4yb7540h0iNywP/Ejcn3tDu76tcFniJQs354=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfeng Chen <hongfengchen@xiaomi.com>

When munmap() unmaps the swapped-out pages, their swap slots are freed
as contiguous ranges:

  zap_nonpresent_ptes()                /* contiguous swap PTEs */
    swap_put_entries_direct()          /* contiguous slots */
      swap_put_entries_cluster()       /* contiguous slots, one cluster */
        __swap_cluster_free_entries()  /* contiguous freeable slots */
          swap_range_free()            /* (offset, nr) */

swap_range_free() then notifies zram one slot at a time, and zram
calls zs_free() for each slot.  Each zs_free() that empties a zspage
frees it and updates pool->pages_allocated on its own.

Add zs_free_batch() to free up to ZS_FREE_BATCH_MAX (64) handles in one
call.  Empty zspages are freed together after the last class lock is
dropped, with one pool->pages_allocated update.

Move freeing one object into __zs_free_one(), shared by zs_free() and
zs_free_batch().

Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
---
 include/linux/zsmalloc.h |  4 ++
 mm/zsmalloc.c            | 96 ++++++++++++++++++++++++++++++++++------
 2 files changed, 87 insertions(+), 13 deletions(-)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 8971eef333ba..6441f4b7dd9d 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -55,6 +55,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle);
 void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 		      struct zs_handle *src);
 
+#define ZS_FREE_BATCH_MAX	64
+void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
+		  unsigned int nr);
+
 size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d46..d85bc8fc0ffe 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -44,6 +44,7 @@
 #include <linux/zsmalloc.h>
 #include <linux/fs.h>
 #include <linux/folio_batch.h>
+#include <linux/prefetch.h>
 #include <linux/workqueue.h>
 #include "zpdesc.h"
 
@@ -1460,16 +1461,13 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 }
 #endif
 
-void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+static __always_inline struct zspage *
+__zs_free_one(struct zs_pool *pool, struct zs_handle *handle,
+	      struct size_class **classp)
 {
-	struct zspage *zspage;
-	unsigned long obj;
+	struct zspage *zspage, *empty = NULL;
 	struct size_class *class;
-	int fullness;
-	struct zspage *zspage_to_free = NULL;
-
-	if (!zs_handle_is_allocated(handle))
-		return;
+	unsigned long obj;
 
 	obj_class_get_and_lock(pool, handle, &obj, &zspage, &class);
 
@@ -1477,22 +1475,33 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	obj_free(class->size, obj);
 	record_obj(handle, 0);
 
-	fullness = fix_fullness_group(class, zspage);
-	if (fullness == ZS_INUSE_RATIO_0) {
+	if (unlikely(fix_fullness_group(class, zspage) == ZS_INUSE_RATIO_0)) {
 		if (trylock_zspage(zspage)) {
 			remove_zspage(class, zspage);
 			class_stat_sub(class, ZS_OBJS_ALLOCATED,
 				       class->objs_per_zspage);
-			zspage_to_free = zspage;
+			empty = zspage;
 		} else {
 			kick_deferred_free(pool);
 		}
 	}
 
 	spin_unlock(&class->lock);
+	*classp = class;
+	return empty;
+}
+
+void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+{
+	struct size_class *class;
+	struct zspage *empty;
+
+	if (!zs_handle_is_allocated(handle))
+		return;
 
-	if (zspage_to_free) {
-		__free_zspage_lockless(zspage_to_free);
+	empty = __zs_free_one(pool, handle, &class);
+	if (empty) {
+		__free_zspage_lockless(empty);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
 }
@@ -1545,6 +1554,67 @@ void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 }
 EXPORT_SYMBOL_GPL(zs_rebind_handle);
 
+static void __free_zspages_lockless(struct zspage *first)
+{
+	struct zspage *zspage, *next_zspage = first;
+
+	do {
+		zspage = next_zspage;
+		next_zspage = list_next_entry(zspage, list);
+		__free_zspage_lockless(zspage);
+	} while (next_zspage != first);
+}
+
+#if ZS_OBJ_CLASS_BITS > 0
+static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
+					    const struct zs_handle *handle)
+{
+	unsigned long obj = handle_to_obj(handle);
+	struct size_class *class = pool->size_class[obj_to_class_idx(obj)];
+	struct zpdesc *zpdesc;
+	unsigned int idx;
+
+	obj_to_location(obj, &zpdesc, &idx);
+	prefetch(zpdesc);
+	prefetchw(page_address(zpdesc_page(zpdesc)) +
+		  offset_in_page(class->size * idx));
+}
+#else
+static inline void zs_prefetch_obj(struct zs_pool *pool,
+				   const struct zs_handle *handle) { }
+#endif
+
+void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
+		   unsigned int nr)
+{
+	struct zspage *empty = NULL, *zspage;
+	unsigned long freed_pages = 0;
+	struct size_class *class;
+	unsigned int i;
+
+	VM_BUG_ON(!nr || nr > ZS_FREE_BATCH_MAX);
+
+	zs_prefetch_obj(pool, handles[0]);
+	for (i = 0; i < nr; i++) {
+		if (i + 1 < nr)
+			zs_prefetch_obj(pool, handles[i + 1]);
+		zspage = __zs_free_one(pool, handles[i], &class);
+		if (!zspage)
+			continue;
+		if (empty)
+			list_add_tail(&zspage->list, &empty->list);
+		else
+			empty = zspage;
+		freed_pages += class->pages_per_zspage;
+	}
+
+	if (empty)
+		__free_zspages_lockless(empty);
+	if (freed_pages)
+		atomic_long_sub(freed_pages, &pool->pages_allocated);
+}
+EXPORT_SYMBOL_GPL(zs_free_batch);
+
 static void zs_object_copy(struct size_class *class, unsigned long dst,
 				unsigned long src)
 {
-- 
2.55.0


