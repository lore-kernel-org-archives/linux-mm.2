Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3024C606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gN+MvKgl
Received: by kanga.kvack.org (Postfix)
	id 19D936B00EF; Wed,  2 Dec 2026 23:52:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14EDC6B05B1; Wed,  2 Dec 2026 23:52:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03D0E6B05B2; Wed,  2 Dec 2026 23:52:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CC66A6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:52:33 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4B2ED404DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:52:33 +0000 (UTC)
X-FDA: 85501450986.22.3D0DC02
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5C96F80007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:52:31 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=gN+MvKgl;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796273551;
	b=ZABi8ee600bpBybZib0gEuHsk8dWu+2xbcX97SEUfg49IgXb2Pa2xoqiYjGNDcDNIpCxwa
	H/mZvheDqfHA/hV9CpuvnyjSAj/Fza7V9ejy/Xna9mP5aQ1+ftiU0PQ+ssIKORUvEzQphu
	tbDEAD1jMzOOCmIcBkRCaRq2VPv2vMA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796273551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E3bK25vVUiJq0eJYQz1pSGOEomMplGzP3Hsy4nfFPVw=;
	b=anqZHFSgZdHxilORyYYrOtJGWUzTJEL6qHgsboWuO7PKtxQPdGmJlrkWDdvMQyY2b4StAx
	x4q3M5fo4zt4q3K6DnX5YRMnV7bOWQUSfe1dHpLZlcKQMNhwYeqabOpvw4Ya59RRLixzHO
	AHSIhPVza0E0uRDlHsuS5LvkcCqXYWY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=gN+MvKgl;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3863db981d4so19015498eec.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 20:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796273550; x=1796878350; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E3bK25vVUiJq0eJYQz1pSGOEomMplGzP3Hsy4nfFPVw=;
        b=gN+MvKgl8nIfSLq6acW2S54Lli6k3W26Q5/2ZxqW3osyPw3e22Ivd0waAOzeZhEYMh
         hXeIMjBtre3e4kzFfJNtJrXW3cZKztaNOA2CfRlEjnC4Y1nRdbmoGQ05PpxmVBAw3gGj
         mewwa/u45Bd8Byd49h1h6mVDloHr0SpZhF+hk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273550; x=1796878350;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3bK25vVUiJq0eJYQz1pSGOEomMplGzP3Hsy4nfFPVw=;
        b=EO0PoGKblBiKjWvIhq2cMoSw6L7z06+OwSQawSQzKEXMas4w+L85nTsUtkm8t+OxQl
         tFoxDpjlUobRL5pVmRnwHulEGp9Fsic6fNB9/+/6yQTua+16KETX3VBIhr7UrTMmQ3gw
         UkVK3v3Lgjs6FrOmr88PjF6G0y79eFhom38n8CnAdd1Igr6oNGvlupPSkvDngOK0ws0l
         U/NF6ICeQD9Vbe8+VQxdrSXhPbgrmqi5Lqf5ha/Q07noObZrUugBmnHlkutzyfKy0wqA
         4PNcm6ukL8JxOaHN2hv5XBrjkvUVqn0uKodjAwCxHuSg2c9mUS6uwKX2s3yHM78HpN53
         Wg7A==
X-Forwarded-Encrypted: i=1; AL+hErE/gplLOwIRXSY0g8vPZje2F8hvDi0o5RCCd/mBnYvuBYgOCi5uqW8Sys72WY6qGxcJXPA1H4HD7w==@kvack.org
X-Gm-Message-State: APuU4Z9j+igCe4LCj0u6BPvERJp7r5r4GgzAhMcxi5zPtOBw/X1j0Nq7
	cXZKJqIgj8C5XNMtNyeWNoX1AYmYamiAsRIUKTlvBnChMrsvWY0rVBUIEnWYomnQpQ==
X-Gm-Gg: AZFdTZfsXyavcL1xuK9BJ4qCtetO9wLOK8Hy1ckxbcC2Jvsgc2RJu5xCnTh3QPyHgO5
	TYr05uGdIrrr3zszFe3waWlCsCWFZLcYV4Uu0Tu4Jc07wwmJ9GWHT9gvrsUMrsZSn2L3Qz15YW5
	PRo3GfBy4yDT+LZftyD00A0TjYqineLQ8Oq2kOGjQrEoB9KMQqCrotYbhAw1EWxAqZfUTkQZMCS
	ZWdcdwzadsk6PchnS/w8R9uO4tFqp7/74YQL/TR6up0mzyWODZ+D9uCfJ0UEEteC4VNy44+7GkV
	DzDBcWQGmGzlrOhRU6arwbx8bqdfM2Qz4jWeCGg0km2+q731aj3SJ1/Q9ZJneIlmfId43/4LAbN
	dFdVn3inUk+9j8+68OQ7yP6a+seahZ3be5SoHB2GdGy1DIKOoznBCdtNQ02OTc1T1Al0jDztUmT
	VcbCfyiZNxBTjQJYtZLB/k/3JM9FEyEy0ONDvgOE0d00IpSVkJUpI4NCuiefO9Z0DF2NL+tpy5k
	AyyTd/tBnwTY1Mz+/36La1ArTRD9fIxDCzeocYbPG2noaB6IN73+BsLt2Z4awKdhFU0hUgdUtgB
	UZJEeRXjTd2l35WGTAYP/mFwX4cF8CwXI9kKH8qR95+Wubqq6nTDTLPzXppdzoUQO1cT
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr39690007eec.24.1796273549871;
        Wed, 02 Dec 2026 20:52:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm11382122eec.24.2026.12.02.20.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:52:29 -0800 (PST)
Date: Thu, 3 Dec 2026 13:52:25 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>
Cc: Chris Wiseman <chriswiseman@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Nanzhe Zhao <nzzhao@126.com>, Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axDxrAla_MHEVROJ@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDknU_Jp0asc1nS@google.com>
X-Stat-Signature: xmb3ssa9hgd7ir9c8rgwnknpp5eak68g
X-Rspamd-Queue-Id: 5C96F80007
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796273551-278466
X-HE-Meta: U2FsdGVkX1+XcrvyPI7BqXtnPZf55lya5NJUG10w2kQeh9UeW2S4KE885YuNarJ2diRhzAQ3oIdmGpH6NBvPmBjcZyPbDYcQUxFC6qiPr8tyRyV50kk7L/4N89c0pMwGaL1pcAz4W4RZxGLrxt/VoEIUyYOT+IyLRR48sxbd0lNDhSE3UKSwma4x1y9RGtKaicQ1zP9R/T3lF1oPAoNrb6cNS5zoFvaQVEaBNDmse1vYVIqa7r0qHW6GqkB4Km580mn+QC4CwfvwyzhyXV+4+Tvg8YRbF/8ag0eaXG21vma30mMRdHUCwGoBi6l/kSTYVSCqFtvLWgpwkOwufCbl2Eh88NcOkyz/WBdSe1ZB7jImF0HKTo0c+fMhIu8ZLNJSxQD59316bLLYBbJuDLZtImflk7w/pn58JTvcTZWA7CkjXntA/WvcOzpSj8azU+rzPsbhHnnveLprRMOFrvXJ9c8oOJhCSPipginsdBrrRFM1R5xFt0Iov3Ge7tjYR6Q77IexJruIjF6TgNBu2WHcTEMeeTR3WxJkxS4nTMJiEybKVClHWTJZXA1vrd1d0Zq3LnlMwWUsLI69RKZF5SNfYaGi/fySTrsfzaZGNagn1FtgjGNTwKbNkPqvvp9ricIHrzE89lJqiQWVYUCZqsS8/e7wODzyeXZh2dTrnVHRXrp/GlTnb7PRQjAB0Ve2QdYLdnFkdpN545bgBnNw9JE7MOyLGtGQXEPqr0+tuAmNWVmf6Uozpkc0tbkUr11uzOCxxqTbmT8gU9S8a71uugkn91w2tqeRX/L4NauDqZMYAHipes1nFvqdzBmbA/o+XGIuUv8vPlWEAtkjvvEh1nV0kCHl/th+tZh/TXM/GdzZIybXEwDib4zwFfQlxNWldvJxxR5pO0WPYmakvbbad8iELdfDx04bii5Q2DyQyG8yoTztgAXEhT4WopCKfS93smyIlotYwWAJpcYtw6DU7aO
 YwVLayzX
 jZ3pDCPuq7IaojRn51QPHxNbMjk87pVRKVN8F3hwxWTaNSO3hLUuAPXnBqLFiP0gg7WJE9nwh62dDawHClfRE4eDvlNUSODgUODrcXx/FafkBLGlCkXtanB65oJ4ibl1Fo+UKVJCGeWxz3dVYbbH73PqfNL3cRHxyuYg4SU0hOkf9G6LEPrLsObS8Pda35KkZN2asQGuara+Dg6WPhq4bhw4R9wbncfdyAk7yhFByYgpgUVp8LpJDyBGNDSrADVPkXLSQ7jn4IYShY3qziaAJZP+bmrPIEVxLsABSSqL6/EiOC5aOaak2SYQNIV+nwFdRx/J4glB5vCSTc4KZFskQxCiTHwZ2hcqI3oZJYyXdES7lEFinetWnV3wNx6zYz8nbRrzvCCEBG2AMnOFxabSGNBofa+Gkttd19Eqzgl8UBCi/wT+554sxGSwZrYArvCzxCJ20QUxeYHZyLlXkWK6rbJe6FdrQdofeAIPQmlz9fbG4jMXn7RGxTlHM4C1O3Fjmo3/sQiMTqRMosrggz/RgJUoIw48q7XXqtn2ZISgwSRbqfedEyEa3kyYDZySEL5e1zargAwFj2uq03KJbd5/zo96PSKx8DbuRuXp+xdRNw3+qOfdkIvoKbJJk9trvqk/MJZdVBv/hL//E/dYHW5a2VnqSWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/03 13:24), Sergey Senozhatsky wrote:
[..]
> > I wonder if we should consider some sort of a background compaction
> > triggered by zram instead of shrinker callback.  E.g. when zram observes
> > that mem_used_total to compr_data_size ration goes above some run-time
> 
>                                          ^ ratio.  Every single time!
> 					 Every single time I try to spell
> 					 "ratio" a "ration" comes out.
> 
> So, atop of Chris' patch.  Just a (vibe coded) sketch of an idea.
> Writeback is another case which creates fragmentation, but writeback
> is already called by user-space, so user-space can call compaction
> immediately after writeback.
> 

An alternative idea: do deferred threshold-based compaction on the
zsmalloc side, so that zswap folks also get it.

This basically replaces zsmalloc shrinker (which triggers when things
are bad) with a threshold-based compaction, which keeps zsmalloc memory
waste within a certain limit.  Sort of sounds like a decent improvement,
but there are some tradeoffs.

---

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..7c689135cdc5 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -12,6 +12,8 @@
 #include <linux/compiler.h>
 #include <linux/types.h>
 
+#define ZS_DEFAULT_COMPACT_THRESHOLD	5
+
 struct zs_pool_stats {
 	/* How many pages were migrated (freed) */
 	atomic_long_t pages_compacted;
@@ -54,6 +56,7 @@ size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
 unsigned long zs_compact(struct zs_pool *pool);
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..c381ae768375 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -42,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(10 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -264,21 +265,19 @@ struct link_free {
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
-	const char *name;
-
 	struct size_class *size_class[ZS_SIZE_CLASSES];
 
 	atomic_long_t pages_allocated;
 
 	struct zs_pool_stats stats;
 
-	/* Compact classes */
-	struct shrinker *shrinker;
-
 	struct dentry *stat_dentry;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
 #endif
+	struct delayed_work compact_work;
+	unsigned int compact_threshold;
+
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
 	atomic_t compaction_in_progress;
@@ -432,6 +431,8 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void kick_deferred_compact(struct zs_pool *pool);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -541,18 +542,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1461,6 +1471,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	struct size_class *class;
 	int fullness;
 	struct zspage *zspage_to_free = NULL;
+	bool kick_compact = false;
 
 	if (!zs_handle_is_allocated(handle))
 		return;
@@ -1481,6 +1492,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		} else {
 			kick_deferred_free(pool);
 		}
+	} else if (READ_ONCE(pool->compact_threshold) &&
+		   !delayed_work_pending(&pool->compact_work) &&
+		   zs_class_can_compact(class)) {
+		kick_compact = true;
 	}
 
 	spin_unlock(&class->lock);
@@ -1488,6 +1503,8 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	if (zspage_to_free) {
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
+	} else if (kick_compact) {
+		kick_deferred_compact(pool);
 	}
 }
 EXPORT_SYMBOL_GPL(zs_free);
@@ -2005,6 +2022,9 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
@@ -2017,6 +2037,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2024,7 +2052,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
@@ -2109,29 +2137,11 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
-static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	unsigned long pages_freed;
-	struct zs_pool *pool = shrinker->private_data;
-
-	/*
-	 * Compact classes and calculate compaction delta.
-	 * Can run concurrently with a manually triggered
-	 * (by user) compaction.
-	 */
-	pages_freed = zs_compact(pool);
-
-	return pages_freed ? pages_freed : SHRINK_STOP;
-}
-
-static unsigned long zs_shrinker_count(struct shrinker *shrinker,
-		struct shrink_control *sc)
+static unsigned long zs_pool_can_compact(struct zs_pool *pool)
 {
 	int i;
 	struct size_class *class;
 	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
 
 	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
 		class = pool->size_class[i];
@@ -2144,26 +2154,50 @@ static unsigned long zs_shrinker_count(struct shrinker *shrinker,
 	return pages_to_free;
 }
 
-static void zs_unregister_shrinker(struct zs_pool *pool)
+static void async_compact_pool(struct work_struct *work)
 {
-	shrinker_free(pool->shrinker);
+	struct zs_pool *pool = container_of(work, struct zs_pool,
+					    compact_work.work);
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned long total_pages;
+	unsigned long pages_to_free;
+
+	if (!threshold || atomic_read(&pool->compaction_in_progress))
+		return;
+
+	total_pages = zs_get_total_pages(pool);
+	if (!total_pages)
+		return;
+
+	pages_to_free = zs_pool_can_compact(pool);
+	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		return;
+
+	zs_compact(pool);
 }
 
-static int zs_register_shrinker(struct zs_pool *pool)
+static void kick_deferred_compact(struct zs_pool *pool)
 {
-	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
-	if (!pool->shrinker)
-		return -ENOMEM;
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
+}
 
-	pool->shrinker->scan_objects = zs_shrinker_scan;
-	pool->shrinker->count_objects = zs_shrinker_count;
-	pool->shrinker->batch = 0;
-	pool->shrinker->private_data = pool;
+static void init_deferred_compact(struct zs_pool *pool)
+{
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
+}
 
-	shrinker_register(pool->shrinker);
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (threshold >= 100)
+		threshold = 99;
 
-	return 0;
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	if (!threshold)
+		cancel_delayed_work_sync(&pool->compact_work);
 }
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
 static int calculate_zspage_chain_size(int class_size)
 {
@@ -2207,13 +2241,10 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2322,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	/* debug only, don't abort if it fails */
 	zs_pool_stat_create(pool, name);
 
-	/*
-	 * Not critical since shrinker is only used to trigger internal
-	 * defragmentation of the pool which is pretty optional thing.  If
-	 * registration fails we still can use the pool normally and user can
-	 * trigger compaction manually. Thus, ignore return code.
-	 */
-	zs_register_shrinker(pool);
-
 	return pool;
 
 err:
@@ -2311,7 +2334,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2358,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);

