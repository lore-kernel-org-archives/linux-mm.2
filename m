Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FDB0606A33F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IxXQdRsa
Received: by kanga.kvack.org (Postfix)
	id 9B8B56B05B7; Mon,  7 Dec 2026 06:59:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 969456B05B8; Mon,  7 Dec 2026 06:59:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87FB56B05B9; Mon,  7 Dec 2026 06:59:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 60E7C6B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:59:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B0B5580965
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:22 +0000 (UTC)
X-FDA: 85517041764.04.345A14A
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf14.hostedemail.com (Postfix) with ESMTP id C9E7A100012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:20 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=IxXQdRsa;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644760;
	b=NAhfJX+03i7DxRA8vmdhJm5E7qyjXyh8IpTs5oSB5ndNz1eg4Vn9qlGEVrADFFE6UCwPI+
	GGAY44t05yCO9O26oE97FFw+sfibbAD0+o5z0073dGNRLOjEnsBgg9jqRAUp+4HAaqK0xp
	nRr7V03iSPR6gWo3dmhL2ON6k39KPi0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZeuZRwBuwY2pFzczyYfDXpEUHNO95b3a6NPwvbV/U8E=;
	b=lEXpM5QUfJinkqP3FlFhGTHsgK5Sw6O8PMwawIqLeHgmG5IbiIl7VYnubb8OpSnwtTC8hR
	SutygH+OC/bTTCKA2kMOpg0rMbz1fqvC7iE0RSrdTF4NjsU4cX7LY8ERk6/0T1C636s/bN
	7lIqkoJIkLnFek3osYyB0llyXINkReA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=IxXQdRsa;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso4044844eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644760; x=1797249560; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeuZRwBuwY2pFzczyYfDXpEUHNO95b3a6NPwvbV/U8E=;
        b=IxXQdRsa/aBhSGUlgMXoKU3r9y/Go+6CBB5jyN6xUbvtNDLMLvVLHpz+dq3wJTSacc
         ngHxdhLb7lB7/oFzN4iq6+3ymwJo99ro3UDq1kGU8nF5i+FMF1XbZjU8ZGVMoXw0aAxs
         d87gFNy1uPamFZFhkEyGha9ENPPyQI4Eu/JYg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644760; x=1797249560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeuZRwBuwY2pFzczyYfDXpEUHNO95b3a6NPwvbV/U8E=;
        b=j2zpnHXj+/1DHrb/mSJx9BYtQxiQN72Sq6hMb5VKgAQeIipl+HUnOKbP1PvxM8b8Hy
         V+KTq4sspaDb8kLbCAXKch1uXjx9ql4ouFJD09tIMqjYH/addp+nbjOr/YVx+3zSOVwE
         bRm5oKVNVrJAIaXjVuW23TlXDvHsHW0MjYLcSO1pP8hdq4U2l9hzmOMAbcHewNvbFhIR
         MriqQpKuXc5nZ5nt2eS3/ydA4LlldM+lJbUUP4D6iidPxLm0uuiZWANWZxs8nLFpKI7e
         UFcdIYgibSllh5SzDwmbzTOIiRhVUz2DXAnGeokTz3WNiYgSZcUsn0GX3qgNzR5nNVzf
         2jxg==
X-Forwarded-Encrypted: i=1; AL+hErHrClHWhIBVxyu1XMCDCCFX8KilXaVXMBS9ehT0ReOFccWlQz0HGqS0S10SzF43BWr82N3/gdmdgQ==@kvack.org
X-Gm-Message-State: AB4q+uEqz1TQ3RCCtgkD2jjGBFAIUZkwtRs3Icv0D6K7veycyufcX6Xn
	/cTYY1RuHsw+shwZZH23BRTOHx/05fs1R/Ihg5Iu928Xcj31htgshVq+tK/OPrYD8Q==
X-Gm-Gg: AZFdTZczNR4jW4qrQ1d7q65n8ADUq20H5Wgj75AdFwj1iD9qI30+oidYnyInYf20/G1
	nOFtRyNhgTYIAwkc0mNz5sT9kNTKpheJDk/JuErmLnmHzVyErLFSzF2jElvU0EqC/K7x8bmhApW
	R3JTVBe8jfX4e2hiNG0Sg/cICWDWII/OQ4ChEqO2+xFa84yjVODKiuR0u5CuRK/UQytnSJcSd3v
	+L1m/fFtCuC7j6cQThLk87fzpDFkCNsipW5LLBy71xYj/NAMmOjaH+UWAfssOT1RGIc5JlB8fch
	pVQ4S9ypvRq5paWS5zKYxRVQtLGmB+XSX4CNiQG2T2cQ6bvz6PziimkL2Bcgx/Xv9WFTgO98fC3
	WJFfbLCYkXCHbVmouukH3qJqwK3PLB9t4Xf5o62JJXAZMX+/6f6ka0e00zHM9/KBkUwVRLEF+ue
	J30WLH0dpzCBHKOJA+5iUHBjPU/f0Vrt7/QuwAn1BjA9pl1Iz/IIJA8nGaes1eakLIU8eR5Cdem
	VtgJut6c/2whY+SvECr5QFziCZaGQohOoEr199acAyezGBWAaWaZAjbS8fuuetBn3WmClEF570c
	V4/ZO2XFcWJWlw4jh+i97WPZvBdY22/0KaFn5Q6EIneMNKrH0ArebANpByY/t42uLXR2jq5kvg4
	I9Pem2/rbkmqbJ4gIBIuQwVmvjxCAXuVD5OgujzA=
X-Received: by 2002:a05:7301:da82:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38752188447mr10211178eec.26.1796644759406;
        Mon, 07 Dec 2026 03:59:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:19 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Mon,  7 Dec 2026 20:58:42 +0900
Message-ID: <20261207115852.49249-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C9E7A100012
X-Stat-Signature: m7xkkmtsr5kxpfdrjwd9ssp53d5khawm
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796644760-12849
X-HE-Meta: U2FsdGVkX18LHQFuTxcGmPEfYHKp/bArV1CGvvS5YVMnPH+XO6xNc05g8rp/v6wRyPXChvRbNpMLD75aAgadQd/dKkNCKe8XtlDJiPfSK4B7Qh2yfMBn9Mk6EPsqrV3dqCqfLxchVL3AcNbz3GUZHsbc9v1IqyCBVLn5lcI0++2+8lpv+SaO5gSkaZIordu1JOdtp0qTBeAeH2yzbphMLSwnVnj8YuRgbgONFZBDzWTtO251cPTephgwTM0K37WVICGietxRWVtwsyVqLeQzb5DSHAkfb2u1s7CxSaKnePSzh5p7FN8rNVuMP9JknpkdSm4Q+ouTzDXpPwbEmJLYL9ZcJw2ROZNZctgJXbMNq9REaGZvNITEwv1pRBwDysQcMzrHcIVwmz2vM01ThN1FEbGxZF8sZZZy8WM1NwaL6/c2vRm1b6DTdhP7mfcPnpAiV3G7mUikYeRpHKOCvmw+cccqUtu161qjxuvXdZAHH/WXeL1R0DXJMHM0e0oR6PmXgDodqRnrNZGfZa0l97mHn98qLTQG3l6HM2hl1LjGqW2SE2S4htX25uAOnlkgTiF6Q+Hlyv4atbJ7/lZ2JOugG8OzIRjcLlZNF7rCf5FfU05FGeRgliU7eTNYI/45YDECpqXALkPTYp4JuYn+kMDTbcdd+G4DX4MNiCgsxmKJtg6S1meKFu+bjbQTE7YJqoI6pMhoGfHXeeP16Or+GmugClW6vJvrG7bmVXFQWNPZsS3wjHdu1IQds/cxGZALqlxKfXAMv3O1TLfalwl+SRTYjlOnMXn8dBN/Q7yq1byS8iEJAmDY+dCmBOFQSyw9oBnkxatlW37NjABRQjyHRkAlBYr9a0cg8mAx9I03AjJZ8adU4RK3fhJO4Ef3wTUZfqcllnUHOz44nMfiwkxGqzQZ9eSVvPZjQ3uy5nGDhvMCeZKfPmEQXS2NAB1Uhez3kJFHy0YAtqGVLc5SYC/K0LS
 SmrLdrRs
 UgNf9EsNBt6Cm4ijAsmQq0FB9r/Zo23NXaJk7MtBrYdvpaGVU8F8Sd4EgoN1VL9ZasEqAm/KMvZgS2j/mGoq4SmuyBYe5o6qYHs4bjQcESb28v2qKq/YHvTqk43HT5FPT+94BTtTF41CX8sUAkWAIybJbRxFDf3HadD+90gGBtJhNPCM2uVz272JHpGTfxZBzhCSU1SgtndBj+uJTiPmyQqsxwDuSjzaXWdmQ7OL455ZZrL/TCDBoq5oggSmKXuEI2t8n2EH2TM4oTGsEaZZcDa6x0rWOeHHzBlE78b3sRiOjTpjLw4x2/0wzUdicFS4NCxI8MAazBahuvoRhDRQlKExJtE9tugUC6hnTMpUrsjgl1FL3v9AWl07WPj+tsUGMRuOR89ERY2uHYdmPQ1dcSpZNi0DNkh1Jotv/69P6s2gSH17y/nxf441FOJO83nqLDoYUBqII86WtXhgiTKRVUpLC4ZQOGh/gB7OgIGt8RiAeVo5l4BdEUaZbSzSKJLACgztGCGnCtuwkhCj5vHhXNVzO6tfqhBbv73xi4f/36MtR3kjhfgF8GstNVnEhnaNyktkhKXaydJKkJZ9a3r6bXr0fC6xJ0tjwWsMY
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
 mm/zsmalloc.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 39ba2d1f051a..cfd9a2e2cb2a 100644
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
 
@@ -2163,21 +2167,30 @@ static void async_compact_pool(struct work_struct *work)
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
-		return;
+		goto out;
 
-	zs_compact(pool);
-	/* Drop any timer armed by concurrent zs_free() while compacting */
+	if (zs_compact(pool))
+		next_shift = 0;
+
+out:
+	if (next_shift != shift)
+		WRITE_ONCE(pool->compact_defer_shift, next_shift);
+	/* Drop any timer armed by concurrent zs_free() with a stale shift */
 	cancel_delayed_work(&pool->compact_work);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2185,8 +2198,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2202,7 +2215,7 @@ static void init_deferred_compact(struct zs_pool *pool)
  *
  * Deferred compaction runs when reclaimable pages reach @threshold percent
  * of the pool's allocated pages. Setting @threshold to 0 disables deferred
- * compaction. Any pending compaction work is cancelled.
+ * compaction. Any pending compaction work is cancelled and backoff is reset.
  *
  * Context: Process context. May sleep.
  */
@@ -2212,7 +2225,9 @@ void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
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


