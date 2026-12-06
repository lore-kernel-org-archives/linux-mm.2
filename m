Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9447C606A33B
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fAaiTP98
Received: by kanga.kvack.org (Postfix)
	id 2C7CD6B05B3; Sun,  6 Dec 2026 03:49:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 278D16B05B4; Sun,  6 Dec 2026 03:49:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 166AA6B05B5; Sun,  6 Dec 2026 03:49:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8A8896B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:49:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0AD531A0215
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:23 +0000 (UTC)
X-FDA: 85512934206.27.A039FEC
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2A96AA000F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:49:21 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=fAaiTP98;
	spf=pass (imf25.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.44 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546961;
	b=e4lAS77VJDvb55zfrp5y4kYm+1HJBPrcPi0nygbeTmphVNzJc+cPNyOnwNd6WOxUMFiV+O
	Jdhd+ujqTGGOtACL2aZq60h7nsV7NRVmZnIszHhWGIjHFmcLxSQIW1Hw/Z1xFfP7RFlAp1
	J84QmP+92rh6tbDSwUO7DSkeKMrYukI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=SqLSSsrWyrvRC5cX/g5GYjPdixLh8drbcwSdr3eP7e6ACEx3DdJDX7g6JcqZVnkuZZGhqN
	srbePSx+k6TdQ1twmyriKIZaxKuDa9C0pv4oka9PaQAlChwUkg3eS5WdevZx3NIlRbqVJL
	QWZEFRp+Z7ZOD/jAva7YdLTIGnTnmgY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=fAaiTP98;
	spf=pass (imf25.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.44 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so3481625c88.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546960; x=1797151760; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=fAaiTP98qE51RC5QeUmN9tnousl2HdKGkAjTrit64qFZC3CBdz/OCCfh73TtN2roeY
         bnA7lUkpoqO+9mK/Kcyu6FhkEAM6T2nc+NKY5ozDqjsm0OTjmRJX1I4k+BMy4BF1Hw8O
         uDgY1o3WPoOhYa3aDfG16wDaVQyedHaY7inIs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546960; x=1797151760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=bl9j7duGrexqbh7AXbL6PIIb5RVXBz+7hXeiSeH9/cEW/375U48fvNkUXqxsqI366f
         MHE4rP2N3k3O8BKpZ+5MWx8PEdYpAI3iZJBv4s6fGicajibObJhsYwjodbkwKcZO8i+P
         2ysEHbKXArDySoIRbkYC+5tZ4ls49Lo07PLP+VkKPklKx20dk9bQZYjQDWerNHB/6ALI
         1NmdaNQ8zbsmqH7poLvS024JgYip50Kh+TPwMzYfzk+7pU9xBY8mjfn+ZUeVSLklC587
         DPCVzpsp9xjLsoS5hci8at+Vk6EU6BPvCRqEcfuNe9ybC+7f242XE5SXT/mySggtfmpB
         jisA==
X-Forwarded-Encrypted: i=1; AL+hErEQFJUwQg1LDSkY5HehFWUXAMYGgS142NeT+Brqvy5WWgjCS9G5F9kgNv1RDG74Zz+mO16U3Fj39w==@kvack.org
X-Gm-Message-State: AB4q+uHL0YUISs7It0ID92mqAgG+rCRIrF9ZfjFaNCLVnSAe6dQj1CEm
	jUv3qTTYB60MMbA2ne4WbcjAMr7tYx+WB89IqlgbhZNk1e1orXH8jP3Sl4AEGxDd2Q==
X-Gm-Gg: AZFdTZdEtBAPfY0eXJBKgvXK+xxRNsn3+zYHbSuKgYPtDMpNTRWun6Ty7A5hdfevSwI
	zMxGwuwKYV5ry2ccL9t6mUDclUcuByIqFfAW5YLfMF9ra+RtNlSijTKA70yIJ0IYaDiUwhu1ezF
	MiGuyOyElbNWktq3GUIHh1I66Wn7knILI+uzsQndHOCeevRDrLrwA4SSPU9SR6VnXr1Cz2RNnkR
	qd5ux54Jh1RNhTQu+RvlzKLB8P8g4itKkUMaCECC2tvDXlH/Fe03S0pok9qRWT3Y6I5Nf+jjY16
	wM5kS4bxUij1ZdKs1Bpf8+KrwDs6im6SrFH+q+7Y0HltDlSWQKIpXXDN3fm7VxXQIoKul0Yohar
	8+hYtIhmMVkqPOsCfMpskn5M9jprBlNk2CrwCd8pvRLSbj+uBEDuwiMAzknsQ3rt9yZzqyuYP3y
	1xGyIi/ZFJ+nR4Zxtxqy6jXgRNNSs0apfuEKwfmFWxj3rJtwr2YYLZfDn8qk9Jp7k7TeG3Ui0of
	vFuihmOPPGitYc+G7ZUlnoNVZ8HQruJcj/p82h/Yp8pDve54L+EvXKkWFsSy7g7TnWiGK1DeVZz
	pzxrz6SNqpLxod+FlZRdn44tx9j7x7hv+AzYy8uSTwe21oQgr9LqI7X4luxR1u4Ii5r2CWxeuRA
	YyVLk2whehZtr15eZZXI=
X-Received: by 2002:a05:7300:c8c6:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-3875219fe35mr7575641eec.20.1796546959789;
        Sun, 06 Dec 2026 00:49:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:19 -0800 (PST)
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
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Wiseman <chriswiseman@google.com>
Subject: [RFC PATCH v2 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Sun,  6 Dec 2026 17:48:51 +0900
Message-ID: <20261206084905.2849666-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rk89mcbd5f4hw3t3jr7m33kgpbwkq94w
X-Rspam-User:
X-Rspamd-Queue-Id: 2A96AA000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796546961-72089
X-HE-Meta: U2FsdGVkX19XbKpf3CiptSVpnHEPicsJUvU2ocDdEp/jTYbAt5gltz6s3/jrceDa7afNcUUh6j7QU7gSr+YISWAxLPC/ec221L1GaVwzyAyj4Yb/bJoeMdo5Rx0iZ3HxUvvAcm9TuWC4L0HqmpoL3yjk1ZV6+/wAdL1WYku34SzJeQHJ/hEUzat89nEqZWHO8Znp5ub3sWMaBaSLWtCKIfD8gD3An0lmNjwjurQyB7pF+c2nlcZ4GtLt2QfC+YTENbu0snqOQOYguTEqNl/8oyQA+hBknd3XBV7iT3eJyekuFMtOWNpyT+GRP6cEwVt+niID9R4lcseJbJqVd7a1FYimB6/CgluD5ygpBkMRCGESxDf9Aw83FMfEu7TYzo/DpqKxjHt3fFq1kNj3tykkcLo+T1gpndi6C8q6v7ZtrZiLAdYUV/sml2wadXffyv4guTkOAPKWkcMJaj7YFdHmSoXNnKWESlJwuoTQKzBUBNeMkYgQAiPF5s2LRnm8nje8vIKAYUEuCNilRG5H4eQbmhi9JpY4c6CmxOmcphUwKbDUO8c5Chlw0l/Zfu3fJm8ZRo9vv+9VBWLzJ3lFg7H/tKloo7ZX3252NX2nfuwnAFZy1w9ob+CLcZ8dXhsXNuluAYDBvaq3VrRRk/YVvEmjvC+5Fk9xLuTEKrARPEEUZU+xegR8JROWcgZCKOrTGcASzt0MNVwpgwlQRaQVMvjmDDCum/0J5FjoVkFGGek8eKmgKnWb9J48ZJbquNFx4KtcCZZKmhOe8l2buE/3yep5bWtYjvcRPC8vkdYgAVxtKT8xm0RoBVGo9r+FryZasrd/01Exyl6ewaoMW5bbAT0i+cdrP2GTyOM5S+7ko+O32o++f1VCxyM0mal0eAh+0NjNOY7ivEs4XCpb1fXfFS8sBiR7f+UmwwxUpL4oLO6WQkj38Re1iEGcQaBko3Qw6kUxRtsHvmrZmw3gkKAKV8e
 /uyoq8Bq
 7A50gEAOhDwEAuuMYi2CeUyDpHC1a4ne5omSuRegkW/Dd4eHzZgM03jyr59vGn1YgkaTPZCqFMcVA7d92LrigBf9+7ZB9pclrVIxr+1BIFuz40CtZLhvTkTrVwby+aA6msWrQEV+55x06xu6M31/1L60NbRtPw6QVxkFIfnMlfLwZdSx42gZJUQbjTptBT7jnjlFo8yKiuTJsuQaLANMZRiVPst81IRJNTqGt2wrzrOIdN2bqcLMRQonHszB32isPsRMI5oHWnzjULwZ6CQuCSWiSW5wAvYWMurPEcia3Dsj6eM+fAR0syK81Da2ahQUaNUDLkfyjCtSLQy1Lp6mg1iueAyRorrmB7nNUqd7ZuA/kadl0muT4SMa6xA+xJLDE7Xel1bBAIHzKTQG2zVfUfubTyyNOcoXsl+y4JpZFn2NHBCJdoJGo5nMmWTDvofmPH63sCvHb9gjz2izIyQMYkE+SFPJXhm167RmkMhn81T+ui4UzI1zxk3OvZ5zq7nC0Qu2uqZT1CKuzmmlqrEhotWRqOk1VX0uLr8tKUO4Lttb6OE/cN+KVqYBa2YSrfkSZVFb8i0LDO4Fc01vyG3qfR0X97aY9vO1Vb3+pxZdMv/SEPIPidGzRt08GipGnKZi9C6z3QuB4MjH5QO3+eW2fUz4sfoYGjWh+STWf8FayFBsBQ4rEAVtBB6AJpdCMZwtMLLgs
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


