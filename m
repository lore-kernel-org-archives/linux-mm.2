Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 725E3606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R5ciXUzV
Received: by kanga.kvack.org (Postfix)
	id 9B68E6B05FF; Tue,  1 Dec 2026 23:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98E976B0604; Tue,  1 Dec 2026 23:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CBD16B0622; Tue,  1 Dec 2026 23:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 662D96B05FF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:39:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F38EB120199
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:39:21 +0000 (UTC)
X-FDA: 85497788922.13.82E0D05
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5472140008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:39:20 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=R5ciXUzV;
	spf=pass (imf01.hostedemail.com: domain of 39aAPawoKCNQ94D70E274D6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--jenhaochen.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=39aAPawoKCNQ94D70E274D6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--jenhaochen.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796186360;
	b=4UB0ASpZ+VmB/6lkcmSsGtKRjJKJ1hzP8D1CYr3mOyZSwjbAeI9ColeRJ+irUqLI7/pMqD
	kRUeCHSS50b9QO3ozQxWelC/+naUc1Toas65OtcSeC3UUCnUzSbxxrOSScNPBdDDTJ46aV
	CBGxUQxW1awXH6WlfxNSS0sExFoJld4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796186360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gx3pQnj1cIBGMuG+EtubD1hW9/LxT5oMhtOAv4gB2RU=;
	b=YcpVMmhW0DzncegL41i+/d12CtvStyTCi335wXiLgtCK3eWGXTYVPnfQdCLLx++mCXL/p7
	wrlSt2k1MFZ5+rCeGnB9Fae78UctJuuSCaMD2kXJK6dHCo8frGEH5bm1oekkrP4K4vRJlf
	2UlFC/BdUSfdDcVcwIehEMEzXinlpeY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=R5ciXUzV;
	spf=pass (imf01.hostedemail.com: domain of 39aAPawoKCNQ94D70E274D6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--jenhaochen.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=39aAPawoKCNQ94D70E274D6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--jenhaochen.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b2d1eb484aso13412240b6e.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186359; x=1796791159; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gx3pQnj1cIBGMuG+EtubD1hW9/LxT5oMhtOAv4gB2RU=;
        b=R5ciXUzV82QI4xAMwDDz5cRgvVGN6eFKVx15ZgwxFszJPXBj4IsjQDNZ9cAD/xnQKf
         LYfQljwYJzBQIbu6ql2e0VANX0t6ABq39EcP+hBJeK2XhTbBmQRyw6OJFhbebErRhriX
         YoFjjhSb5Dim06UtR0/nUtbyojVChh/W/4XChYnrpjRK/mpFwQzPiITmaeig+lqOkZBr
         IMBMFruHYa2bZ7ukDNKIIyf87Dy9jPLySkaV5Ofh7q0ZWgiRq/dv14BWukLSL/PfdbqI
         G2g4tXhaIvApRZNHZKvIcy6phlXfbu+8iCJfrJsFqWF8HN+JfAIyUUATITCqjrQyTl7R
         VDUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186359; x=1796791159;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gx3pQnj1cIBGMuG+EtubD1hW9/LxT5oMhtOAv4gB2RU=;
        b=DCZbiYQd0ns8fcmRtcjNVxoJwlI90tXWE6oti4nBx4MmUooSm+MAQLTuSHX1MbXn0l
         FHVeRacEsDmGYlbV+bVGaysW9Knv5XD7cAZWIKlrG99tXBcoxTuBeEsuePBtB7NKFZp8
         hwoHuFL40d3jLf00++uqpTo2BhB4bszzNCrQmFflboJazJme36GXT/iVl2S72g5OvIMx
         q8K+OjrkMwW+I3NbxC2+VHskswaQdiSOPCY5xeGQByxyYtz2jnmGImmHTPEvAlc6GE8i
         KshmrTli64NH8ba1rZNken0g+1V8K2xy/4iYr+p/07UXMAiatUy4pd55xAiKQJ6gqK48
         R0aw==
X-Gm-Message-State: APuU4Z9ekP/kCCX6pvbFz69vTDOtJ/kuXpPZkPD/vMVTwgqvgfPoF3KL
	teFCSeMVqEp/TLG50Cw6tMmw2Ef1U0OLmLm2VHSKVAweVnDiqECut4tt+6HWrIqloTXXfjYaKIo
	oo3ndFlrr7NZIcWY9o57tpQ==
X-Received: from iok20-n1.prod.google.com ([2002:a05:6602:c614:10b0:9e8:9d0f:5a50])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a1f:b0:567:dd01:fcb8 with SMTP id 5614622812f47-57a056ce332mr40925415b6e.9.1796186357821;
 Tue, 01 Dec 2026 20:39:17 -0800 (PST)
Date: Wed,  2 Dec 2026 04:39:10 +0000
In-Reply-To: <20261202043911.2556266-1-jenhaochen@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202043911.2556266-1-jenhaochen@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202043911.2556266-2-jenhaochen@google.com>
Subject: [PATCH v2 1/2] mm/zsmalloc: outline slow path in zs_store()
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Brian Geffon <bgeffon@google.com>, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5472140008
X-Stat-Signature: xzjuzy7cy5o1musocb4zpc1xa7bbau5q
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796186360-638387
X-HE-Meta: U2FsdGVkX18RLk/6b+6BdK5Aa5qKNpzMt6RoPnVrSEGeUtKdH0ysjp5DmkuoHvdx5GojFJy4FtCigVt/LXT/ilgJC2CNB4fZrGOxaPDPsG9hJPTOFamep9MOPgWE0vnff7DrAdNuzs7J+xsIkgv4MaKN1cJ3UJxv2Ws/o/p08ayGZKAUMAl2mrkGU4CSnuFNCZ0Bj/VG0oRIWerltOcePZCiWGue5p+Q46tS3TUD+iPIi5ZGEkk2FBiVxnrzOZgcmsjaZgehVtfHKmpwNVywFo1503W8Ez2Tt4hF7h7LVozPcmmi6yRT/IzbrE32tx0DGblvPi523sgTc27ZT9wCicmuaZZ+4rvm2GN7uZLUxeWpyBSKegzxbBuUGImAKh23BBbnch5obPyMN2XGicmifrNvzUKTO1rtGEOcLpF37/uiL7dIlEZwHSSDrCWCX1ma1R0SalI6ylr0rOfF+NRYthk2rVeIY2ySugf/x/E21RLGk92II3O9BIV0PbIYzBEX8A6bYtVuXQ7csVKOkBiLimG/ZLltJEXlnnDQ7B8iTA3md7u9OnqGj+jTkIxOeGTNtks3ioYPl7OczAYNl6h67UVTN5oLLnVt49jefSXImP8vCp6GQ56n5idQTkCNWLMFyXuyd1dz7ujA+4am8asLm5r5BiduYYQldVwNZ/Nz7MXylRvapKja+qdDtuYLRESWIE1KjzEIEbjU6nixU4HonVb8EihBq/eYBmU8ZDy1uvBbWcHVqLxTIU9BC15pkdt+oLa9XTellzyshsV8g94X1FafmqyzGzR7NzH7JFtIkzU5sONInW97m5DjLHhX6158Dkkq1iB0id7YBXD8qW0YOthYI8AGFPaaDRlKPUlkLzklJ/W2nsVV5PHsT4NFe96guTLIKvaWGko8E3kkB9ScHL6MuFMZJQwdfFngEpj4kYrP4eYF0TSoSd3owqz4ggQQwU1cvvOk4knINmP+1Vl
 DLRaZM4L
 5qMXKvrIVpM6IhaflASxGKQVEOAsZS24zURScQ16eDJLEzLA5zl/dvCBevk5SQp7yH/dZMETDkiL9/GZnUQYSvye+YafzlwJ46HL6pBkZ6P2f5u+mowr+MKLgGXZMB7ANysssPdbwHEJO+6SW4z/rQY+8XxFku7Z81Ro9JKgfoGWCIamFo/rT4P8NFqpfkh8h+7WkS7wi20ZBzIdMlGAT1yWOLCFT8i93NaZ20a4lLpY1i1LZr9ukStKbF8uxXGCbfNuKn4Hx/x7r0TrQG1GmluiFyXhDxXQBWPu2owNWo7riF8olAuwEeK+5qAQ+iuKj1qy83Esf4hTMY+DThl9a0Wb/9dQ8b0h1c4VW/T5bYu8ogDGTV+OW6Irc/Mhv9wByl8s6lead+yyI6dbZmxTHYoVWLtELmonf9yrk1Tr2y5s/olEXmA6NLSHWKq1SKkno3c/2ULbkLVBYxaTLq1DSoSLvWFBQQUiLz0Nl683vTjzYdhmEpF/DkCss0jw7V4HQQuyX+/ihsrrp8rA/6npXZmavYBzItn7SgFHZ2iD7nWedOrrIH9wZEmenXfg+P0bD0LdJ8l2MhsddbsS7g9LRO6NNLRhpDK0nmyDNcUr1BURtG8KjazzLbLVB4ScY8XwG7H15UudIWxMItr6tB+qPO8XFZ4DR8lif+PZLc2zcZQmokTwm54JjWhrL2qgDSgpNLB45qs2c+Pw0Kn4ZpUETM0MZzVi7iADZOpsfEqJjJAgNa7QdQcmvz1+8lHhba9zzXU40kfAd02Ti5QKAVRbMD/ZBpWnW29/Z2uZIW5e6uL6JN6vHSe0AsQoAmm1toT0t2DrwPK0cWHBwsvVTd2AIqcfV5BQnUv+cgTS+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Because alloc_zspage() is static with a single caller, GCC 15 (-O2) and
Clang 22 (with CONFIG_AUTOFDO_CLANG) inline it into zs_store().  That
pulls alloc_zspage()'s zpdescs[ZS_MAX_PAGES_PER_ZSPAGE] array (64-128 B
on 64-bit) and its zero-fill under CONFIG_INIT_STACK_ALL_ZERO into
zs_store()'s stack frame and inflates the fast-path body up to 3 KB.

Move the new-zspage allocation path into a static noinline helper
zs_store_slow(), following the same pattern as free_page_chain().  Keep
zs_store()'s 6-argument signature (re-deriving size_class inside the slow
path) so x86_64 emits a register-only sibling tail call (jmp) without
spilling nid to the stack.

mm/zsmalloc.o sizes (4K pages, chain size 8):

  Build                   zs_store()          net .text   bloat-o-meter
  arm64  Clang 22 -O2     1,156 ->   940 B    +146 B      +0.71%
  arm64  Clang 22 AFDO    3,060 ->   940 B    +202 B      +0.54%
  x86_64 Clang 22 -O2       784 ->   622 B     +34 B      +0.24%
  x86_64 Clang 22 AFDO    2,187 ->   850 B    +178 B      +1.21%
  x86_64 GCC 15   -O2     1,993 ->   540 B     +91 B      +0.33%

Steady-state zs_store() + zs_free() benchmark (8 classes, 384..3136 B,
1,024 live objects, 4K pages; arm64 insns via QEMU, x86_64 native on AMD
EPYC 7B13, n=15 interleaved runs):

  Build                   insns/pair    pair cycles   cold pool growth
  arm64  Clang 22 -O2     +0.2%         -             -
  arm64  Clang 22 AFDO    -1.1%         -             -
  x86_64 Clang 22 -O2     -0.1%         -1.0%         -1.4%
  x86_64 Clang 22 AFDO    -1.0%         -0.7%         +1.3% (noise)
  x86_64 GCC 15   -O2     -0.7%         +0.3% (noise) -0.7%

Signed-off-by: Jenhao Chen <jenhaochen@google.com>
---
 mm/zsmalloc.c | 66 ++++++++++++++++++++++++++++++++-------------------
 1 file changed, 41 insertions(+), 25 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161..5f4e589 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1283,6 +1283,46 @@ static unsigned long obj_malloc(struct zs_pool *pool,
 	return obj;
 }
 
+/*
+ * Allocate a new zspage and store into it.  Not inlined (see
+ * free_page_chain()), so alloc_zspage()'s zpdescs[] array and slow-path
+ * register pressure stay off the zs_store() fast path.  Matches
+ * zs_store()'s 6-argument signature to allow sibling tail calls on x86_64.
+ */
+static noinline int zs_store_slow(struct zs_pool *pool,
+				  struct zs_handle *handle, const void *src,
+				  size_t size, gfp_t gfp, const int nid)
+{
+	struct size_class *class = lookup_size_class(pool, size);
+	struct zspage *zspage;
+	unsigned long obj;
+	int newfg;
+
+	zspage = alloc_zspage(pool, class, gfp, nid);
+	if (!zspage)
+		return -ENOMEM;
+
+	/*
+	 * New zspage is not in class->fullness_list or movable yet, so we
+	 * can allocate the object and copy data before taking class->lock
+	 * and without zspage_read_lock().
+	 */
+	obj = obj_malloc(pool, zspage, handle);
+	obj_write(class, zspage, obj, src, size);
+
+	spin_lock(&class->lock);
+	newfg = get_fullness_group(class, zspage);
+	insert_zspage(class, zspage, newfg);
+	atomic_long_add(class->pages_per_zspage, &pool->pages_allocated);
+	class_stat_add(class, ZS_OBJS_ALLOCATED, class->objs_per_zspage);
+	class_stat_add(class, ZS_OBJS_INUSE, 1);
+
+	/* We completely set up zspage so mark them as movable */
+	SetZsPageMovable(pool, zspage);
+	spin_unlock(&class->lock);
+
+	return 0;
+}
 
 /**
  * zs_store() - Allocate block of given size from pool and copy data into it.
@@ -1306,7 +1346,6 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 {
 	struct size_class *class;
 	unsigned long obj;
-	int newfg;
 	struct zspage *zspage;
 
 	if (WARN_ON_ONCE(!valid_unallocated_handle(handle)))
@@ -1338,30 +1377,7 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 
 	spin_unlock(&class->lock);
 
-	zspage = alloc_zspage(pool, class, gfp, nid);
-	if (!zspage)
-		return -ENOMEM;
-
-	/*
-	 * New zspage is not in class->fullness_list or movable yet, so we
-	 * can allocate the object and copy data before taking class->lock
-	 * and without zspage_read_lock().
-	 */
-	obj = obj_malloc(pool, zspage, handle);
-	obj_write(class, zspage, obj, src, size);
-
-	spin_lock(&class->lock);
-	newfg = get_fullness_group(class, zspage);
-	insert_zspage(class, zspage, newfg);
-	atomic_long_add(class->pages_per_zspage, &pool->pages_allocated);
-	class_stat_add(class, ZS_OBJS_ALLOCATED, class->objs_per_zspage);
-	class_stat_add(class, ZS_OBJS_INUSE, 1);
-
-	/* We completely set up zspage so mark them as movable */
-	SetZsPageMovable(pool, zspage);
-	spin_unlock(&class->lock);
-
-	return 0;
+	return zs_store_slow(pool, handle, src, size, gfp, nid);
 }
 EXPORT_SYMBOL_GPL(zs_store);
 
-- 
2.56.1.911.g883d8bcb20-goog


