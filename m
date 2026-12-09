Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACDE2606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kk3witKh
Received: by kanga.kvack.org (Postfix)
	id F094D6B05C3; Wed,  9 Dec 2026 01:46:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6B116B05C4; Wed,  9 Dec 2026 01:46:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D825B6B05C5; Wed,  9 Dec 2026 01:46:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B78896B05C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:46:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2CE63A02E8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:32 +0000 (UTC)
X-FDA: 85523511024.26.E40E45D
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4F398140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:30 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=kk3witKh;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798790;
	b=e9afiItl8YgqZIzIe5vOwQ8XYoWYseUeBBpMNhurGzt7FoilbTQXVZf3s6yKE+lIDlFnrP
	EjmvNgtzosd0frENotrATbY/DnhRNQhT3b3NHv6jnWYcErZ/O8AFykcTr5ZyTAIzAZide4
	doNy3/n87jRm2Z8SgPeSIJRLPJFl6dY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FRmwK5DLv2BPV1tRxZRql26pyNNkwIL+v4D2sirCBfg=;
	b=q5WcgfG4mo8CniqOY1G2klOXr290XsgdP2qkxjBzxlHfSWTGMv0o3p9ZiMe6V8wRGhRk57
	vK/CyN3V3/cYMYSdRPbTsKLMomL760G5uXAWhBLArzrU9Z1iJCoVi7kXONTqiwUgmXRSm0
	RJAAxdCt7C0I1UUYo2mxhSkvQj4mczE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=kk3witKh;
	spf=pass (imf09.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.172 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05b465cd1so4290135ad.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798789; x=1797403589; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRmwK5DLv2BPV1tRxZRql26pyNNkwIL+v4D2sirCBfg=;
        b=kk3witKh2zgubVzRsJX+oH4kvRxB5oeXFx6feX6lfEjdY2DpBQ9GuUKEzSb15XveUg
         Vv8JrWntKT7lcaChYKh+JHgihcT3OXlcoe53fLH6aH6w//XVlNtQkFZZ+zBpSc/+18/n
         ClgglFPtjqEbz9zMLz2cBt37TSpjILAQkI9P4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798789; x=1797403589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRmwK5DLv2BPV1tRxZRql26pyNNkwIL+v4D2sirCBfg=;
        b=mgdHHysSKqPAcRpM8YFA6BauqITNLE6RNrkb5dWrFJSNbmsJRdJcr+s7e1u4BixxTF
         gvZqxpKOZ0DOI02+F0YYrktF9Z/c59xzaR6xT60TNaWNiQMLglASyuWOINLB8o6BqY/1
         bgMct/WJK/Zil1SyT16tcuLGa7nJhDrM8hbCGZx1ylSWIryuoYs+MAd4z282fPI5iQiO
         6TqU8WjbgQHICgWR2rEpdcGVL7iY7jAQIwq/WGgaUodM8qdOGnh/jkhadAozj4cA2O1z
         QjFkuK4J4TaJFN3XLR5TOaD7eHL6IxmgM5tvgW/YgckawqkLvUOYe5KL0u9HvINIQYSj
         b+3g==
X-Forwarded-Encrypted: i=1; AL+hErGFSz+8RW6SyeU5E2gf8TrzIo7HE1tB8FLmF95PmPI2YPQRvghrBWiWFvJuuLhXvsyPWnLiFIyuVA==@kvack.org
X-Gm-Message-State: APuU4Z/ya5zTWFd5EpuFnuPVCAVzBdieUOOnIUEDVNT7cVe2/fX7OQA1
	g9MuFz99aNxO5rnVMEO9D3HfTm9gZfYZWpEKlpdsLB7zj91iUIHMcXa3UH1u4AU++w==
X-Gm-Gg: AZFdTZdj+8zvBQSw8xxOS60wuYW55icP3leiG5kj2cATwV8IvnOSUPi54ZDfNwEuV0G
	c6t9PHWM+Cph1Z+A9cMu4X1YZKrBi4wCiKCOsmePdoEmym3mmIYH79HLDvuQ9tGNF9w8BSZxRW4
	F4zBzRHSojnw+5dl9MNl4k1+Nfy5esm31kKD18ok52ffWnTOt2RK8A8K2xRpGA/Jl4i4tSTF9+q
	Yt5H9IIc189fyOvvolj0+r1VMc8EodclOsRg82bDink0SNeBq94PcTBCXsWXc4TZsc6j0R4d2cE
	k+hGoQfsuqJoD4xTZHHNrKcKlb1AfhOkYiXDizunqzsyUA6wyaomNU8zNq/0dH96alSsK2Wf3L4
	6BSzqZCoKalumH7K2R+vT/bC2nvoAfWZrqqbXNgndsJz4jDqLf0AaLwMrTJKtMCzqg6XTVmtMkM
	N/MS4qtduo3Z6Br5QunpsTTax9/IElRbS4XvFmHdke3b2qWvpy75dz19cjgcYLpRHfH7oX+znhv
	6W7XmuIZjfsDS1AcVD0U5MB49Y7H3KTEhVKo4xm2Da1Pd+MccNeL/IxjyqhkrOgTT4e+vFTO3Xh
	4yep3LZHOLA/vPw5QQW4ekVc02vzrhXuNKkmircmFV91p2x4EY6bHBc/GaeYKCwb1OW/WkuXi+r
	0WhekHgldddhJXlO3
X-Received: by 2002:a17:903:4687:b0:2e9:6c15:6b2f with SMTP id d9443c01a7336-2f42c3f6ebbmr17629855ad.25.1796798789270;
        Tue, 08 Dec 2026 22:46:29 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:27 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Wed,  9 Dec 2026 15:45:42 +0900
Message-ID: <20261209064551.1637354-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6gzomuemwmr59zandk4zyqrpc93y1rbx
X-Rspam-User:
X-Rspamd-Queue-Id: 4F398140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796798790-549614
X-HE-Meta: U2FsdGVkX1+Xo19dDZ64NAwFvB/P0S042B60/3dME3xhvT4l6tGjqioQeVN2LOFQ7gUGSIPHqifoUO73Eo1V79aTvd86S3IK25nRmQszNat1IOmbozJz2xWbFRje+rExfbSpt02/fja5hW7Al+wA/uwQ3aQ4fv4dSxDXukLWtVZejhy+Chfk7d/h4KeDP4IlY/rkbmJX1b4zXU9e1cLXs+5RIrvy3rF8i9RfnHV3Y4kgA+WzE6yJdoHpX08x/mf+IYm4cH/rxPjoeT99CnvC4hQA3+Swnm2M0Up9YIgmFhoU5w1NxqWnBbNQvL7Ql7cZfUr+pxB9lC7sp7LuGZWXRVMADZqv+77zg/tBStXVfop+Eczz08NFzTqhnFDen4gortjdM5XkpQYb8sTrQBzhWABo+dNSavtoRoMCT4yGavuCE5yD9bKfIU3MQkhOzMhZ4TWvvAEIZ4M1zFIjGmw+pVr+vj1QcqJvF267AiTE+63IR0v+56dljgkJApst030Vtxl9Pskw4Fx+cRVeHdFai9q8rmjhU42GHBrogvgm3yJSoZYCv+csj623ZOnGtkKvjBUnOO2r1vWKoSke7sHcVz5Ef6At8ZHW+tUAocuNL6/IbV0d5Hpek4zsJzXm5mUu9m9E6XEOWNuU/oscLufl/gwyf6dz188uEgVik2jpMPdDVVZWioRWBu+qosOKM1sxg20beRd+WkoxsbblekSCAOHNOaXjTRsNAawIz+WN4hoDG/Tei6cpLaIWPOnoMla4o6zSNMfvjO7C2W3UJWnZmloWbvGWQEW4Fw7YYD0XZ7oxuBztG/hYSGcPBqgra2iUDQ87LFFx0ql1g3nvlYsC1w7fg98LFzko3M0IVmne6hrQCZCaOZt78inUNPOppbN0S4AtQfVvt2LvJSrcaegb/AnKLw2pAh0a23nBmDcA3e3CXdlb7SDrf3fHJyk83bBu4GVkI/ByxrzwzlYnrQI
 kZ3472Mp
 orNc84IYGzDPYS5zBCTAV01pifmuw2e8aZHfO0jVLPt6Gjis0YHuUE4iVPn4papdZJ5uE4TLGNlweTRvI8+gmf5nEyPixUtbDZEQnM+E+h60Ob3Fm0AxncCOe0lYcfG6DedzgfkKn9NpMk+mIbYkN3dur/Y3Czkf/QXOnOMNTfVc4mCV6Y9EXGEvqvAS0GDakY3Dat0nWQRgLQeVWHP+/qlCCTReyRMWcnIQJ3vVBrIzqOucx05kcW6o50dalfPudASijzJ8ezWyYAIqmbR+0Fzcd0LRo4NZEiyN1909ZRSjE1oNBYCqB3pJQMh0VlYBijc4GiTpLOAaAv7wNPN1WtoMXgKFIeyiydACwvLOwt6tUKICEFxsuo9Yd9E4c5ctxvwja8unvr7qkK8vP432lGNpM2a+S3aOZE783UZGlbLuBnPde+E0ikBeh7Kw7zK1DtG1ElPFrs1N1AQ9LyqRq7WZEVjBDyj0kLalgGX+VQp8vAwxsyM1FItsX/QsexlH1L4MFSI8XrvKCks+YeyBIP+bTQNnxHkpSvTTN3qYsRVkMX70O6uChcG9HObSsbG/Hq13Pvb3WdnAZ50m5ZLIgQefGPoqTBIaqeV6KsQX/lRgkskI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a fixed 5s delay, long stretches of below-threshold frees or
contended compactions that free no pages still wake up the compaction
worker every 5s.

Follow mm/compaction.c's defer-shift pattern: exponentially back off
(5s -> 10s -> 20s -> 40s -> 80s) when fragmentation is below threshold
or zs_compact() frees nothing (including when another compaction is
already running), resetting back to 5s once compaction makes progress,
the pool empties, or the threshold is changed.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index e9ab8438835f..91d54bd08573 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 
 #define ZSPAGE_MAGIC	0x58
 #define ZS_COMPACT_DELAY	(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4U
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -276,6 +277,7 @@ struct zs_pool {
 	struct work_struct free_work;
 #endif
 	unsigned int compact_threshold;
+	unsigned int compact_defer_shift;
 	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
@@ -2156,6 +2158,8 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
+	unsigned int next_shift = min(shift + 1, ZS_COMPACT_MAX_DEFER_SHIFT);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
@@ -2163,19 +2167,39 @@ static void async_compact_pool(struct work_struct *work)
 		return;
 
 	total_pages = zs_get_total_pages(pool);
-	if (!total_pages)
-		return;
+	if (!total_pages) {
+		next_shift = 0;
+		goto out;
+	}
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		goto out;
+
+	if (zs_compact(pool))
+		next_shift = 0;
+
+out:
+	/*
+	 * Backoff shift is unchanged (stayed at 0 or already at max);
+	 * leave any concurrently armed timer as-is.
+	 */
+	if (next_shift == shift)
 		return;
 
-	zs_compact(pool);
+	WRITE_ONCE(pool->compact_defer_shift, next_shift);
+	/* Re-arm work queued by concurrent zs_free() with new delay */
+	if (READ_ONCE(pool->compact_threshold) &&
+	    cancel_delayed_work(&pool->compact_work))
+		queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+				   ZS_COMPACT_DELAY << next_shift);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2183,8 +2207,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2200,7 +2224,7 @@ static void init_deferred_compact(struct zs_pool *pool)
  *
  * Deferred compaction runs when reclaimable pages reach @threshold percent
  * of the pool's allocated pages. Setting @threshold to 0 disables deferred
- * compaction. Any pending compaction work is cancelled.
+ * compaction. Any pending compaction work is cancelled and backoff is reset.
  *
  * Context: Process context. May sleep.
  */
@@ -2210,7 +2234,9 @@ void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
-	cancel_delayed_work_sync(&pool->compact_work);
+	disable_delayed_work_sync(&pool->compact_work);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
+	enable_delayed_work(&pool->compact_work);
 }
 EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
-- 
2.56.1.987.g2ec0ab4260-goog


