Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7DFA606A6B5
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WZgpFrHk
Received: by kanga.kvack.org (Postfix)
	id 24E0B6B05B7; Thu,  3 Dec 2026 05:14:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 225DF6B05B8; Thu,  3 Dec 2026 05:14:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 162AE6B05B9; Thu,  3 Dec 2026 05:14:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D3C456B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:14:33 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C43341C3E93
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:27 +0000 (UTC)
X-FDA: 85502262174.13.B5527A7
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf22.hostedemail.com (Postfix) with ESMTP id ECC53C000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:25 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=WZgpFrHk;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf22.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292866;
	b=6DJn5SKPDbWAgPHtAz220FiRprRLCV+bxlhCA0ghxFx+XHAfSsJe3e9XFxlKRuggUOkY+1
	heXklbxgEXRdb5/kdCOac9pZ4GnzWyWo8fYW5fJ13n3egiNJodSBUGiyRvCbGPP1NQRH9Z
	gYwvuadAfJxjPbw/4eatA7jxIJBFUA0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292866;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=X2DWMiYeE4zgd+7bg4pUqPaLa8SgEv8npSs50cUFY4zEQyzIvSoa9V/dGhLsyG6LzteFfn
	l99lJNJ9441D1FRRWvmYRDMhgwrKDpCQicjntAuzG2ztiRRPG1RRuQ12hUHF68SgtasSuE
	phqiLl4w23OKmsBrDoDIakaNlPrRPr8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=WZgpFrHk;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf22.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.174 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so24421923eec.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292865; x=1796897665; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=WZgpFrHkQRtasZXsS7jYZoM5lkbX7M3ghcTt2oGtVnwpvs6oQWgU1SJnqCFqfjFxPw
         i3TEqKBVM0oPmSWx96NN60f3jdLg8JIrAUBXCzITJOT3fbWKjcIDWiAwsgWje6khSSJX
         NboeVofWFZ9lVV0TWtC49PEFoNn3CaKzGxVWQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292865; x=1796897665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=TPuo7wArsklNgWB2nrSRHdHuyEOfRD1uxFI/JBfepNVSweiiEnAKdhJcGaZnbyee6z
         8gw9bdidl16f6l4m3yaxrwTeGGpBHwCbxRSKhM+ctOpCq7I8ZkUAKuNuJOEssnQr7G+r
         VbqoTdRiD2cBWr4lnLr4dqYXtDM5Nvncx0j2LNiOonTa3A5xnU1vW4BaeTv6FUYN5ASp
         NpDg/CUpyYyO/8qeuuIwSJLmQOSgACnkGv4R4EfHfq1a+EUyjf1eyeWu4X9+W+D/9b78
         9hg68pnTwfwSRkEIN7CrAo9UMhtfoKpWDnfwkrnUW69i3Bmoo85LIhGgUDE+SU+oPLol
         3nTw==
X-Forwarded-Encrypted: i=1; AL+hErEKVao2yJvZItjSCC4LVpm8el7IOj/Vtp7jHHDUCuP47IlYDBWsBhPOhCClhujBpG2KvVD8a94Skw==@kvack.org
X-Gm-Message-State: APuU4Z+7/TfXBF/iS1U+mZrzLmo142KXJDQj7L/K3/9MUzRBgVHno7CI
	b+44kRsuZyY52wUJbv9jnfDJ+/CePf1DrT8fa/bzC26jRQiUM8euzKTyUYJ2n2Es1w==
X-Gm-Gg: AZFdTZdArKw6+ZcLw852lJoSrkju6Vf7anXMZXmm6p54KgiXV2djpb12XAo/CAMgk84
	pLGy/gbB6ZO6wmZtPL3vDdypdpMZQhfF/HpfCYoP3MPjaa73fjHMEQHj/Lpw7ZiNO3Rix66bzqR
	+vwJ4IMa/8Owj2+kPR5Zv5aPeb9Tu8pKeeWGNE7jR7PZAa7XpM9UeeuRl2wud1eLJb/u3w4ATPR
	LbrlYHhP5NzhOtgRP9yVEaBuFsNnB7524LH9epbpdhjqXZRi8bRRyqlJoGW334mgGyyaSFGzHpK
	Z7v2Cvu7kaiuBU+kvgRdbLyMrlUFf1WrUOlYcvbG2T4MroN2SBN5HzR2ZgILcdnkufJTZrbu3hA
	FXtY5fieakEjKWAcc3UemS1fFLmwH7cJaHHz+CzqW83oe3eaBLq/EheLl/0DpO5s6ZV/8r0csSq
	rrk+qnvXUS2K7Jb3O+pDLRS8mYjlh9s+bLucPFsxw2E+pSa6/ug3u+fhXv1M8Sy/Q4gHUlHSpG8
	11lqrGoq7NzwdazSS25QQI9c/KhfvCFHYDhd8RexPEpFW/4N4XzvDBXP+zBrwIddSrosjf8O8Ox
	C8otGIcS+3hd7dPA6lLV6AGoWf3t7SZPBV93sduuZirUsvwSQ1dQwwofTveno+YkU3Ee55WGCfi
	V2fogdMb8Av0ScMxrqSRICICh2t33BBDwyqmukEA=
X-Received: by 2002:a05:693c:414d:20b0:386:9f89:aa80 with SMTP id 5a478bee46e88-3869f89aee3mr37800688eec.0.1796292864799;
        Thu, 03 Dec 2026 02:14:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:24 -0800 (PST)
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
Subject: [RFC PATCH 2/4] zsmalloc: introduce lockless zs_class_can_compact()
Date: Thu,  3 Dec 2026 19:13:35 +0900
Message-ID: <20261203101411.3609533-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: 5tkkggcjr8mcne5due445damtqk9k1ub
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: ECC53C000E
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796292865-110220
X-HE-Meta: U2FsdGVkX18684q8OJym9X8VR35Tx8WuUwylekMFVwOu66HxlQtfFbvnWrTieapgFBgZbQc9reDhiFN9DvduKKm5JAbatESS3TegI+tjniEVij6YosMSYhNne2hUHBuXLzfO6gUPQbWmwocsrK34M/Gn3R4x/Vs570Y5CkDsyInqmgglps7PtczNVXXw2N1/4D3xv+kUpKayXS83ARUfwJLMfYoFRPKEH5Yphl54vGt0cqqF4HqM+YaG07mUYyDuMI/dBmk+mKLxZK1TWPHT/FBq1TCfdTYs4QZ8dg1z9U3uvrVszVB/PJPtGWP7KCUgL+uqaiPH8F4prNTBKt+4o6LuRux4QtUlImFam2ZzzWFtAxjygTfRzSBU/oZlN7VkT9STxKFXAnSHnbfCjpzZysja8RRG09JSPz220ICgGz0t6ECKz2w1R8VtiRWRi8LfglXJFgxsZtsR9O6ovoVIa+MyPnqx4bUSNjIGIz4T6E7EY1TPSXbi4qnGzTWhLk9sHSOpCrU0Z5o3J7WqxWchsd7A9Fvtrpa08504yf7lFNxFimaDeygWooPySfZLKbr8XYmVaeMMZhDTEFSq2Xddn88UM8NkRNuQu/LUVCg9CR2ruFOtqFM/+FnCOBmsFQ4shRbEP/KUcEylPCCFmdwP83FMgoX6Uug4QUKyn6VddyDyfHMmbDeb/SRk41cmIGt3wLiPZxRHQ9dr/ctwCd5OYTAdCt8NC3t+1zD8w7prIwXfyyZU9z4lXSvBVFcB2DWf2Mhe388ldsp8KnDNLdZRPklYPs1Jygj9xh+PS6lCWgVqXumjN1Ask/V5+6BhulqgRayfgYCsFHAp8qHu2hOZwEjr7qQHFlFM/BO46SWTUUcqAYhpk9wQkD6NnZRq6QBDIKaac0Zxvv3xWLzT6w98QTi05j+6DJuT2u9Q2oNsAK5qwLIIgHi54cAh0Utxt7qLQ21b2X3z1SGrw88n86b
 0KtdRren
 7GCOrnERU50LTiAmCuEz9jImR5oJzuvGCE9JWqMJC1LQopetaQTfGt1XZ7nVODVQreEEMppPdK2fH4KEmPnsFka2XtcWhTxbD3B+8y+qJwdMfEvJVevzTBH4s/4cKnEaKYomRJcXFbwkfzhViaROijspGpSKP9mJz3JyGpLbiUC2/rWMA27Nf2dRWvGigJbCK2fSKlLRCnOjm9vnW9XmrP97dfoypamrtcitfML5Yri+Huj5BVoIf1D4o7QLaCzPnLO4R4Erz9Oah/Bov0HdiyKJU0cLwNMnlLtaVIY8TmpC3rY/j0Lz3+poojxZ/TSQwNoCKBRcJFs6WTSIvWL5x77hlX6vxc8AkfNcRMbeccdNjdiEV92mdjyDcbbd0UepFM5CdDAlEsEKVKnPiijNFQpWqvlsqvBIKYk8qiQg9aSbaLt4v13yUJyA28QfnlhOX5Q68mxjNTtMH9ehp+T55SRLo2o66fBQio426rKXDDAJPdNV3HZzZ+vYVzDRvom9Yevvk/EfEpcMMtFRYBXXCnQnmVnzuskJXvXVmHAsHhpqo0MzQoZSkVfljWbb1DxFbIYiCS4SmfmQz8HlzbO49S3Vcpz6FBBq4n1SGlmv9uikBh5BEzzad2OJlEPnYAC3W+X4hHLg0FpJYzFCy9OIfUVVnQE/rw32JwT5+zg8/QAcZmeBvCZa2BS1wdA==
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


