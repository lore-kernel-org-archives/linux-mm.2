Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07083606BB63
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=f26fDLAV
Received: by kanga.kvack.org (Postfix)
	id 12D226B05B2; Mon,  7 Dec 2026 06:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 105286B05B3; Mon,  7 Dec 2026 06:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F36696B05B4; Mon,  7 Dec 2026 06:59:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D30A06B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:59:13 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 66B8D140882
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:13 +0000 (UTC)
X-FDA: 85517041386.09.933CDBC
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf05.hostedemail.com (Postfix) with ESMTP id 99108100004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=f26fDLAV;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf05.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796644751;
	b=bJNOXHsgM1cVmCxP6gQK8oDZ9OYLDbuATRx8AaSpv1HJBwJTujb8O/cU1uak+0HRKVvIPo
	LWxXsD5rxVIyIpkoMd/WrC0PyFz7L2YxVHGjg4Ra+e6QX8EJhvCC3spuvkbv3DaATvJAO1
	Q6uS7lTHtG2VHybw7oAzdfigXRPm/+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796644751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=7To5WQ9sh/Zq1HEKXTUY3mH2jVHWoqQKt5CL+JuSbfhwfybXN1NoUPm19U7YEcuAQMhrI0
	VrWpY3MpX7JNZVJ35NIDvTMiMRrnxRU61q3PWac4kpmVoaxGuk60eM++3dZulza7W5J00c
	LhbQG65EyAIdoM7DwSJ2UTrGOhkGRNs=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=f26fDLAV;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf05.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so4938473eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 03:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644750; x=1797249550; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=f26fDLAVVxWcE2btVtlAUWZAeCQFzYRdkw7wnVStjLCeGFsgNXd010IuHzSk/5uC3Z
         v/JKy2QTw44BRN0gHJI2VqQH4e8GiKf1DzreSjqwtlJFtMCNWe0Wd1uSnfKJfDqd72Uz
         WNqZX1Xrix2RR+q/b/aeNsQwJXJeeRSX/cnaQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644750; x=1797249550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=kAykm12O2bcUqVJAwERpglA1VEIihIZiZ1F7FwenqaDXpTA1FK1VX4bxp+6pI+RnpL
         0wEGbTRU+5pNPnUsi4rXHcJ7+4FigQPB/raijRgkwbIpSJFMM6jpL2k77XqviExZbx3H
         FKLfkExhJYA/CEXRjoLw2ELo+qzMQCWmcdkSJrReId31XKYn5V3GJ95cx6HlbWEB9NYP
         KumGBV6sPS2dDxSdbumaje6I5h+nOuQx/C30ORkBycn0FxFkBBNyPDg3ded88eFIlnc/
         IaBQsDDffs5t1dUYkOUZDCTHvaNeMdSZM91GOPK/ZO0cDJqTE3AJ7Dyg117tcUKcTiLs
         HtUw==
X-Forwarded-Encrypted: i=1; AL+hErHvjr3mR9UD4T4iobji6cwiSJD8Nmeo+pQwDG1OaICXUPuYFrn51Hm/2H+j26OKR9Bkc39ir+TSlQ==@kvack.org
X-Gm-Message-State: AB4q+uGN7i27idIU/kCGLdGzkUF5jnuqZGDYtZvAdUf+DTr1B1yKY6t/
	tZfAp/oI1Xoi2IyrOf3GDyjlmmUF7gBwltWY6hCzWbZ4rdIxN0jgRqWoZeA5wTnEoQ==
X-Gm-Gg: AZFdTZfDza6nYlgYUFtqI5XtdbnfNnRGFr/DH6h+PyEWIVjYJUuIdmtaYYpZ9jiDRcd
	sjHDNZkUrF1h3xecuZuT3srg0/bk48991NFHLX9nL6hBAKB2IstgESgoeid5jHMyvA2lStxKx2s
	lf4zweAbtLVFHxQyKDAXwRL1uW5uhdAZhHyqpVGLTALdJS6FsBU117OU2iVUJB5juaMA5uWHSvi
	QZuLGTlXcH0D0zzGo4WqpeJxW/5Omd24r12EUNgIbKpVqioQeYK5xTgSKWSYdzXaxthJR8HkkSh
	K+kcBRMli/hvdWMtvPbOhBc9yEckUmfbRo460PC1XzZHhwraQOf1eq7k+tRW1/PMNPjNT4ZsxHc
	BSrUGT0Q9Vdd+INgu845Veu+d1DR2nHJ98D3Ug/S64T9YxL+qe1/2l0XJwYtIWLeflxLLVMqFOj
	AvGkqmx+do7jYLVuhn16bqj5f+lGxz+bdV9Et4uXSBVaYdc02pxXvlYd7t4iZljmWtkPv2liQys
	C8lWcqStwCtFqvD8d5s+Y9y/qrj/J8szn8gmoo4nnxRnp08zCdWK7IGmk9lY7ZJ+OPiXB6imh+b
	JeTxycx8ZwjK3yf0X3fWH3EnkGH3muDtAfHW55SoOOcECgCb6RETV4DRkmJYSO1GbZMmgC/TQB6
	K4zxfQGXT3sF0OjcZtPXGskTft90JE6l4nl4yIOU=
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr9627731eec.36.1796644750360;
        Mon, 07 Dec 2026 03:59:10 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:09 -0800 (PST)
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
Subject: [RFC PATCH v3 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Mon,  7 Dec 2026 20:58:39 +0900
Message-ID: <20261207115852.49249-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wopbnigq4dra7yb4cgo7epzu19jfrmmk
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 99108100004
X-HE-Tag: 1796644751-438697
X-HE-Meta: U2FsdGVkX1+SnaaBSkms6gby0iGHl0cbGGmHYrst3T9HC52ObZthCoZLHd02bDrDDwcdniRD+Gancd2TDEeTqzcZ3MtnprRr4zwTPZMIBssSv//9qDdG82N2/xD3+4HCiKygUcr3akm1HNzoTRn0j34BhTkhixwLRScjwNIDzRVlmSr/m0LWWD2EAiMVeX8dQpubBghWyTrBPQchBSgH5UFrNxbwLLNunuKRC0hZ6cSQtZXQBDYjNaCDRGdEdcV2MULRqqYquQgIcOF+e5rSMcD3WwjaJpU9O50mIib+UsPVuRwNDyl+b7Spzg75nmR6mJMkrc4UJDEp8wg4KlbYYbKaMzVc5gBgidqA8/zeWsqyo+D+J06B5hYZaN+nNsVkht/i12rGTa9RGWqO/3BhTH+k9tKOQPR9FbfuRyDB8PJ0zvWEM6RgmMmcywuH5Hijhwne9Ujjmogj2+hb4Af3whcpm4VQz1YY5LjWCMOfW5q0qTXgqExdKzht7y1m4BspmSsBM0E19QviR0yAoVCVu8kODzuO/4xgLA4cxocoF6W4h3Im7ELJ4z3Qjt//rfUTpQqAU7vbOvCROswH0HbMGfK3r1YTHMjOPYTxHjocu1UsT76uSsxz9T2A4Huo5tN0QDrvchEn7GYREUVSFNYQPDIZ/nUrHhTl97angoYuDqX4Fu+0k5vj8iuBXl3+YMexCAXIFNd7El1Tm1ezfpw0Z2IpQW/A953TNiMBLJ6hIl50ibLJ8upFC7NXc/3SAqeeVKf9MAqaXDmMR7h9gkwD6BNLz4ap/g+Utkxr8DjW0VOgBPcRJYsQ+vPys+N/TkOXNbb4+Duz/RI19AV8M3iGSiHFYsTovL9Fj648SpakppOFyePXdx4xUs97KLEN5zbQ3AmsZDNSCexr6y7euC2fCz1l02x7IfFpKRpr7Q1s+qZqy/sbk9VOg0f45zqm6Of6bbqyA74Sy0mVjn/v2LQ
 g0dO9gbU
 GvWBqc7vP4MSsnsT5JYSSIZYUZnOjuKW53umuFKTEpqQxIZH+QbRo/IE2njhMJ7CJZ0wF6Y1JouUm7hE5L+F1bbWnC3bMFp/7eYZpNgmOVj3G7ldQGVU+1UWISVWU/tD+jENxhm8DOljUvk6bkHGYsZymFucfKehE0HyL3bUYkD+LpKFEXNBOjufZ7QU9NCYpItIWfEuR4LQz5ZL+Yu7pyZF70ev4swtRg7Su5eI4SE3OluusmPyqyHvZJDy0k4fr0CkQXc8S+ZdYRWdMbOjkDsIlesyx5eY9A++43IVJ9gGSMLjXmKotul5QEPofMdvnlvJuoBuPaYUlh9ephcJNPT+GKGSrDtYSt9cJ+/q6fP5+kVsMMW8+v13DaQZZw8Q/Rr2PN4BqWUho9kZjZTnzO/8sX7ESFGj6RAWBNJQ5CS0OzvxWmI6/yJuKvYBgEc3voqVqhdWVS6TRG8OE7Pm8mMhJ5bMBS0jPAWkeI6Be+UW83WvNAFkgeT7XiswVAZnYk0TGl9VBp1OmJVDFQG78YqmEfOX/xDx95iPiX1QpUmBxIvXG9ZsfMHEOVXOniZMOMsVWeDq26KiPUCjXrlLAD/7Lc1dpEl6PMUQ98e8GyK+vjm2Er3TjNTuvyQAvQHmREHjXY/e5JvYRsdmH7vyCERtk26OMp7WohWiCzeecuU97te5dq4lBXDE3dXMqduIVAa7y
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


