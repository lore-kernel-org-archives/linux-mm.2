Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 145DC606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IkT8pRam
Received: by kanga.kvack.org (Postfix)
	id 9D80B6B05BF; Wed,  9 Dec 2026 01:46:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9888B6B05C0; Wed,  9 Dec 2026 01:46:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 82A956B05C1; Wed,  9 Dec 2026 01:46:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 54DB06B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:46:22 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0C1988017B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:21 +0000 (UTC)
X-FDA: 85523510562.24.5CF734B
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3ECEF20005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:46:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=IkT8pRam;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798779;
	b=snF6UKDRDRrxN4Rl2iCdYYIr0DX5wDzIRcW8p+hFUbGA8CvL9d6x05jIFQN7a3PyFMzryp
	LlSevi3F+bQwhKtVDZaFeq3wFuL3MQN1QChHHtFYCdcVi+kVDWCV7Z9NCZK2QhyYKTwd6I
	RpqHqJAJZPOpOeLgivtOKidF+JmGFOI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=ezgljtI06dTFG6OW/UYpiPj4UkSHr0GNLp9/IwnJzsp1PC+ctpQp21YGGV6mTfwAfnn6zY
	+VXlIDmxdKepVg5HZv0yHd4IGtr/nusnCg+YQ2LZcp2lc+6wDh4bXa95LpoC4txAZVqIM0
	kXg674bWA1Dx0QsHvzP6VlOuMu7H9mQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=IkT8pRam;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo6679765ad.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 22:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798778; x=1797403578; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=IkT8pRamHwpXungMXeCwT3qjkOqkjfb70uFnMHR/9MdCZpW7YqGwNd8841rJ1sVP25
         twngU4GhWzLoydmpXa6cU0O6UquOhfCclsfJXuUj6mmUmnWEH02boJy3/6QHlhfItX2u
         rcthaPEDl5OQofUYm2hF7Z/AhThLIJ0N8g2pM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798778; x=1797403578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=ELMNzKrDb6nXlj9UASUN6um1oPJRjmZ0WzV54xAxEaZNf5verRib7QuVOxJKcljEvS
         x6cBNUCR+c14INi6/fKXV3NpcK8Xm8Mt7Xco8IZr6KQYiZd+eKeG0hZS5pbrPXEiVXG6
         b2/NcEUpC/GVtUaG/FPkePSU6+OV2dTF8L50lP3ZJrFNn7yAGYSVxk7ZGMaZBHsMWJbv
         VuUUEiQqSXgVb+D/m+sKf9/BB15Wnlkp7BTHYhP9te/VOoC+gxIkaUv2vfWzJfuVkxOb
         V6uEoNUNMro9RR1pT8d1dIWFvdL3DtJcUyZJrWa0GKu82q6XhFrmyDKgP/Vfek3Hwl1N
         qMJw==
X-Forwarded-Encrypted: i=1; AL+hErGlVGDImVz3vp1bWCPOsmp3h3sc+sGbUSCFqj5X+rRVnzrNsxfogC7SY47J57Usksa0V69LV14V7Q==@kvack.org
X-Gm-Message-State: AB4q+uF4EH8WoCjcFuNas/h4HuGU+31vIPBbscPALbxA8t7xZcM1bAmp
	6iuk+RAtn1Yox9fOelPU03mBNNavNLZPtEYDvS0Y5hu2ZeIaqfKeYUWa7qK9aRuo8Q==
X-Gm-Gg: AZFdTZdBt5tqg2Dh+yxY/KcTVZDsU5+PyBtIzeJNRZYrx60I/oXuiYhq+arabCPlPi2
	lpqcbElGj7IksxA7pDjte2MpIhCyElb3f37Lk4KAQd5SGeuSo60RqcX/SEeZwQCYrM+A/2oUtiU
	vw1wyjdxFFDMUSZ4z/uct+fhhNqAulUWlhClaM3kpuBloM/IDIIOZg4VwyYIiC/UNT0lZzBvQTB
	OUAm82QTzOQsHsQ+D60tX0g8txJMBgQTc9NhxNLAN7qhnvqJIDIpKNaYs1jgrhEDobjMR5nFLAl
	hbdIovQY6tDYK/DT7n3x1ezYc2ggDCL1cl8sGDylKXImk07Q1n+Gc4NwbPS1tAAS4mYbi1IMDIB
	J83Ux9wgngCYTs65y4rLy8MA+pbx8MVuyNC/yzOOQ6+SciCMq+BTlnBZEE6sprYYHf4RsXLQdVr
	R5sS3g3XFnFq9RDgBZcGMzeIMGIEcNV4u7qbQ7tLKCf72FjfnCVLtfpzNL2tFAN/MlK+80hTkyw
	fElGSWSCEnWHMXlaxo/43oLsa3MVkGITXOLHitRVaHxBOKxNFKndJ1kLAjNDhlzaeQlGgtg2sQO
	5sOvZD6LeSB0jiKaBHvukMBX55wgJ8P3VFVNlrk8OpBvDUyORV9p4C+7NVnHyDONAo8n+5KkHt0
	91RQRW927STFS1qyg
X-Received: by 2002:a17:903:2f48:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f42c573204mr16656065ad.59.1796798778196;
        Tue, 08 Dec 2026 22:46:18 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:17 -0800 (PST)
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
Subject: [RFC PATCH v4 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Wed,  9 Dec 2026 15:45:39 +0900
Message-ID: <20261209064551.1637354-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nyoncpiahcnf3mtkfqnihsdaoan99o8j
X-Rspamd-Queue-Id: 3ECEF20005
X-HE-Tag: 1796798779-492157
X-HE-Meta: U2FsdGVkX1+umUZFvOwf74wbgIpRZuLwkbd9oLRqVWiZOTkLWrFHhcMO0eARMpcQuUiSbw91LRkIUSraF/9gJ5NjKZJdHQYBx4vFLw7IMZFvgepneteSusF0wsOmPl8ec3Dzz9GWT77RFJoOKjwAlk9NnlvSsX25gBKyifd7oMP83rmQVBfydasf7fyxApYPdQBFEk8Z4ioVwdiYtlpgbQvGcp9+ds0GSB9IRqdQmAKPr4+Gc/5YFPsJYOGgsBCNVPgEKQlDzno4wyDkUqpJP8qpM2x9Fzx+vHBhN37HNQhY9vGmiCPP2t7Irkdg12ZCOxwADe3SBVO56dm87Rhl8xpJ0B88qRPY0HBfVXHAzMjpHXXHCPXMuk4MbDot3zoEb3lhNOfJkULHiK/rrgcgVc4jZIW2BZuRTZTWnQIH6EMZWgrmyNmqw3vlL6UzI4uXm8Hd2hmm6TbBQ/uXgHAxsA2XRbEDz0UvNTEiWUC/pmR8tBOcb3TZdV+ecIAj//l0o3acxKpJdRbsRLRxceIOMFe91oGdOe2mtEz0MbUTGPcPodrmKbFCHoUsvg4tHAAW7JAuLaMzIpOrcvJnrqMgWzx2SEK5XHXaSILc06boAP3MgylafUimJvpkW18PmQYB91gCxL6y5KEuEhTCSOx6isCwnfr9IZTuu4tDQrgL+Q7rZC9Qor//ibd+zI53YqtzxEz6zPqgr6/h6XksXtNYAMmQ2iy0nnguo5Su8MHU5SPgMD1WR+/nI3qHBrbPRVCg9ygX9V4yOeo2vljyyxpWPvFEqOLajsRv711WRmfJFxW/u2609eAx3/8hMLICISU9cHMBerCZgsnj9+Z/hS4KcIugBu5JnzpPMROjCmPURCwFeND6/0WrabsINwVWtja1D6YZCGyf2lx6WDzco+dq72YlAOR175y6McRFoy3AAJgKL8+NDR1OlzCgXN//Gc3tBPs+yWF1giqAEFfjTKa
 A4dUdpCH
 /Sun6RwR3HEcZZ9MN3m05Zdvfupe/8htIcivDfesjlFiDlDKoixvSGQE2Fcpl9ucBfaMqvcriw4+OJV3oRG+IY+Wr4Pav9nTnvqp6Q5U6Zt3Rjfs37r7aSOK3a6TMrETn/5weL3p2F/Hn2TJ9dM1/0rkw8NDK6UVX5QrRxXz7FYLdR/dQLQJweeQEq8LmMH9BcOikROlP2YfHBHbS7kUbhJL01kmKbkvZNkLHdrFo3oUkKPBNrgnarMN9H4DC89wD1wxWEIueJ3tBvd+h03o/G0nlRAxXygDyNNy+Turdt5ksDi//XUnYNhNClt/3uO0VAqRDoKHBELP+9zDxWkMhOKyxXv9IXJi+y9nDGEOjFaKozuvLrPlu0qTgJ6ZlPoqXptkEOsOO9kFuEwqz++Dsmu43YCe83Ap7EK+FVzthJLAy8tpH3xbv/gI7xOWI0NvoytKFN/CgdsaYQO2VpWj6VI95qyBHOS4pYroOpAZSBT7WXneY7wzAAtirlvnt1cB+MyrD4EXwRU0CQoWBco9T2AXPkoWog33IqHDs8t+4nLgHXJLkO0reT9fCLOgqzMCyeLPyIynDOJgyn7gBE0l/pr/nPqedSZkS4ZvDzznb1ywFewoabSysyDlu+VU8sBTnzKQx0M6CtUdhzbpr2E735VyifCtb8mwQtu6FaOXfSidbofIkOI3uAA916CeB5w8bMmlN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__zs_compact() always takes pool->lock for writing and class->lock
before checking if a class can be compacted, which can be expensive
and slow if the locks are contended.

Introduce an optimistic lockless fast path and check
zs_class_can_compact() locklessly at the start of __zs_compact()
before taking the locks; once locked, the loop checks it again
with exact counts.

x86_64 QEMU/KVM (8 vCPUs, LZ4 zram, 64 MiB across 64 size-class
buckets, medians across interleaved boots):

                                            before    after
  No-op compact (2000 calls)               9.50 us  6.01 us (-36.8%)
  Partial frag (4/64 buckets, 50 rounds)  11.75 us  8.68 us (-26.1%)
  Contended compact + 4 I/O threads       10.27 us  6.40 us (-37.7%)
  Contended concurrent I/O p99             4.57 us  4.40 us  (-3.7%)

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Chris Wiseman <chriswiseman@google.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index e4a359fcfaa8..6e4caf264330 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -535,18 +535,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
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
@@ -1999,6 +2008,9 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
@@ -2011,6 +2023,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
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
@@ -2018,7 +2038,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
-- 
2.56.1.987.g2ec0ab4260-goog


