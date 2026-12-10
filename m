Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB332606A6BB
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ZlQhwz7F
Received: by kanga.kvack.org (Postfix)
	id 9C9546B0970; Thu, 10 Dec 2026 16:04:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97AD56B0971; Thu, 10 Dec 2026 16:04:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 841846B0972; Thu, 10 Dec 2026 16:04:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 04A156B0970
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:04:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6818616080D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:47 +0000 (UTC)
X-FDA: 85529302614.10.72D5DF6
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf17.hostedemail.com (Postfix) with ESMTP id 902934001B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:44 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=ZlQhwz7F;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf17.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936685;
	b=dsNNVXH11L1Jx5yuI3Ub29N5/wdMC4Cri0yBK6SRe3XxG0dzUu+zKFKRyj3/c/aZrgLD9Y
	Fn/X/kH5Fat+z+jlQEgNAtqE3dvvvd9M5W4j3sZUyZrhvD8jKocX6NBjc3Qh/DA5l/aXfK
	grvmZZ/Cy7EDDWmdZ7g2IsPcg5Lb1aQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GFN/MfD7ugEUvaVKJkAurn+gkfkmSbn5HgAfdDor2Fg=;
	b=y/bfk138COaeaZ8ARFhC40dAqe6Sx/6UNAtDsbuSk+WExDfWErFYrgXr8WFygnbkB8BcXs
	0o5X/NZf8RBS3RlYDgHgukIcHEGGiN3Grr4+bzb3o2HsPLMY1F9/qURIs9qzS2sbeeIgBP
	Pj6dJ0p/ltpqzCvjGgdEmJdiF+WEhPc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=ZlQhwz7F;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf17.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210443euoutp0207910105094b11a06a56682abbc9f944~wAGSa6FR42426224262euoutp02T;
	Thu, 10 Dec 2026 21:04:43 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210443euoutp0207910105094b11a06a56682abbc9f944~wAGSa6FR42426224262euoutp02T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936683;
	bh=GFN/MfD7ugEUvaVKJkAurn+gkfkmSbn5HgAfdDor2Fg=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=ZlQhwz7F3xe5z9his010vkrmXe9L1OGqouV/UED0ZPcmHCzNo+oHu1GOJQhW4n9cq
	 4STMbAP5nE2wPLSrfSX17jGTd+8dWXrG6BZJ0jwlu3O6YsCIiQ3Yo/hi+dR/ksptvd
	 UBV0ozilfjF2/UAz8qUHsjpKFxpaewGtpEmFxbiI=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210442eucas1p200c32273b6c2bf24876a45f1b7179a89~wAGR5J-8i1766417664eucas1p2Y;
	Thu, 10 Dec 2026 21:04:42 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210440eusmtip2575370593014714fedd70178afe5bd19~wAGQAV3Yl2762327623eusmtip2T;
	Thu, 10 Dec 2026 21:04:40 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:28 +0100
Subject: [PATCH v4 04/18] zram: lz4/lz4hc: size the streams by the library's
 constants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-4-3e06db958eee@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,  Nathan Chancellor
	<nathan@kernel.org>,  Nick Desaulniers <ndesaulniers@google.com>,  Bill
	Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,  Richard
	Henderson <richard.henderson@linaro.org>,  Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,  Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,  "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>,  Helge Deller <deller@gmx.de>,
	Heiko Carstens <hca@linux.ibm.com>,  Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>,  Christian Borntraeger
	<borntraeger@linux.ibm.com>,  Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>,  Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>,  Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,  Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org,  Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>,  Gao Xiang
	<xiang@kernel.org>, Juhyung Park <qkrwngud825@gmail.com>,  Chao Yu
	<chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>,  Eric Biggers
	<ebiggers@kernel.org>,  Herbert Xu <herbert@gondor.apana.org.au>,  David
	Laight <david.laight.linux@gmail.com>,  Sungguk <sungguk.na@samsung.com>,
	Jaehoon Chung <jh80.chung@samsung.com>,  Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3921;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=W/H0dgmEXAYFKMrH3017zJg9FzanPKM+5aB/7D4MKSk=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9//9UtEOd3nkfmG00VWhp06ol7l3Xfj7h94ts1v0
	9LaHQGNHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAikqUMf8UvTwsu/WfVcch5
	lQG/9Oll+50u3tmt8782aMM/6X1NUw4w/LO8mvBB97HfBMa3Anql4W+iG8uCNY2/OqwR6I+2fSq
	7hRcA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210442eucas1p200c32273b6c2bf24876a45f1b7179a89
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210442eucas1p200c32273b6c2bf24876a45f1b7179a89
X-EPHeader: CA
X-CMS-RootMailID: 20261210210442eucas1p200c32273b6c2bf24876a45f1b7179a89
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210442eucas1p200c32273b6c2bf24876a45f1b7179a89@eucas1p2.samsung.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 902934001B
X-Stat-Signature: 5gtojd7jxegf1pq589c1ogkaeky7wosu
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796936684-112423
X-HE-Meta: U2FsdGVkX1/SsqDAVCLmXfuWEFIhT0L5VG324Cp1ITRMPChkbGzhFyaU6P/8XY6oIn2GOiNTlpPOGtMm+31XHQUhbR1X90WmtLZ66OfkFw/QEcR0Nw7skj1QQfNQavkWsNFFv3NAL4JvA3HDDuIZrDjcHuHszZsY9oBL1dyKdzAZJFzHbi7qzV/QDeFWNObDj0uDJHX0sdSE7ph84Nnl5TyM9y6ZfHClASJ//4yXEMLXjMyw7qaleA+hXXiDupPFpbloimr0bzu0mIXRaWqNCwy7TH4I9GEjWVNsqEddQKWfx51OwAogs4bwbks7uzUv9FC6Z/VLkhOZLInMiuAut63bwzNGscP2bAAWnjnG1YSWySk49HuxQq96kpX+CROslSzVTlIC54P+14f1+PVJ/Zs2KzlcpQ9jOe5hpzstWaZ/yyGosg3zQO8pPfH1uhnUGU5ENFK/63xCF07T+uL8DnMsfi6pOa2FY7f7btsjrutZ0BZ9kO29C2YJ7TvEPZwumZl9kz0quRJ/Hm/sGTR9Zn7PQbUkTVkcPnqSu3VuuwLfQ1J6+u5fuZ/WRCVlzv0OUTinIVVKBBg5jo+rASQbIrMG52kooyqKokFKubsA91yPs4h999sIBD0Whs3aRbu1nivAJ9MpaZ1Q2oFv2/y3RzQch0Dw8W8o+0flFCEu5jL0HkjCpIwZZCGEJEL48m/sH/wQ8RetPgbDE7buVuBL+mq6YLQpZwz4XirjTPm00z/W4+4YcUL34SOyjVjAqHz6xjIGTd4iDOW7qSjOAFxlhz8wr6wSF76Fp5CpDcOu6jh4vPW6IKQZSuETh30949axXJRdEbwWhkR5Rkpi6ptiqAqqRGcw97QCyxhUxDmInGkxaW47MwpZi/XTNKc25s9jfS7Q91kYVJxQeAuiQVePpnCXwWF8IdoUNWyB0Ou2C0NdUVWDwWEeCckWoclz1R+Jx7y8k6Hn7GfYySYVkfG
 /X5eOm02
 Ij1GkjXSnFbxxepdfZhvkAy7jnUOYVr2dnTuO3oY6W/l16nirAVJhqj64PVYcJSouK216oqF/RnuQgRkBW8gJOmQTLGdx6N9xGh7CI0u/hGRgFzRSFKdaUBnx2LyICqnKu/Z7/RsZQoTs2UWkkjtGqujeZfAiTQGBH+GkpbT1eruQnrDG/CngfnVJexdLM91XDhR3ogP9cwL/7HdkIDOky+kd79yfA+tiL5ppLW4eOubJxWwdPvRgZugDIWC7DjDcproY2mNbxn0JCMaRcn9L09okttpw8zVeSTsbHQlw0x3FNyIViq3VCVGSJhM4MJetSlu2VG5+Yo9w0SzjTjETOnmYs/FHwDMK5Ah2sc/9rH2cc8Rw5rXWC/DRseWo690LKgAnGJnTSxrpTTbUzrxECSKtLYNqwxrPTE8K97vUpbdNDrA7ahuE+t1JE0SiA7Ot4+Nrlkh7IEotnSV46zscNTgslsTvgppIxfAMfZhLfklIMk8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<linux/lz4.h> gives the size of a compression stream as
LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
lz4hc_create() allocate by them. The dictionary streams and the per-page
memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.

Use the constants throughout. The vendored library that replaces the
fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
incomplete types, as upstream does, so sizeof() stops compiling; the
library asserts the constants against upstream's layout at build time
instead.

lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
the vendored library, levels 10 and up need a workspace after the state.
The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
alone, since the workspace holds nothing between calls.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/backend_lz4.c   |  6 ++----
 drivers/block/zram/backend_lz4hc.c | 13 +++++++------
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/block/zram/backend_lz4.c b/drivers/block/zram/backend_lz4.c
index bad648c158da5011c1fb1af450139d3ed599294b..11c8a9c3b6f66c80241b1b99c5c1056bf97b8a51 100644
--- a/drivers/block/zram/backend_lz4.c
+++ b/drivers/block/zram/backend_lz4.c
@@ -35,7 +35,7 @@ static int lz4_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	dict_stream = vzalloc(sizeof(*dict_stream));
+	dict_stream = vzalloc(LZ4_MEM_COMPRESS);
 	if (!dict_stream)
 		return -ENOMEM;
 
@@ -57,8 +57,6 @@ static void lz4_destroy(struct zcomp_ctx *ctx)
 
 static int lz4_create(struct zcomp_params *params, struct zcomp_ctx *ctx)
 {
-	BUILD_BUG_ON(sizeof(LZ4_stream_t) != LZ4_MEM_COMPRESS);
-
 	ctx->context = vmalloc(LZ4_MEM_COMPRESS);
 	if (!ctx->context)
 		return -ENOMEM;
@@ -76,7 +74,7 @@ static int lz4_compress(struct zcomp_params *params, struct zcomp_ctx *ctx,
 					ctx->context);
 	} else {
 		/* Cstrm needs to be reset */
-		memcpy(ctx->context, params->drv_data, sizeof(LZ4_stream_t));
+		memcpy(ctx->context, params->drv_data, LZ4_MEM_COMPRESS);
 		ret = LZ4_compress_fast_continue(ctx->context, req->src,
 						 req->dst, req->src_len,
 						 req->dst_len, params->level);
diff --git a/drivers/block/zram/backend_lz4hc.c b/drivers/block/zram/backend_lz4hc.c
index 5825c8ba78dac0faa42a8adfa5dabe6362d7240e..0d86bc4091c1fa167168d14f61fec253165d009c 100644
--- a/drivers/block/zram/backend_lz4hc.c
+++ b/drivers/block/zram/backend_lz4hc.c
@@ -41,7 +41,7 @@ static int lz4hc_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	dict_stream = vzalloc(sizeof(*dict_stream));
+	dict_stream = vzalloc(lz4hc_mem_compress(params->level));
 	if (!dict_stream)
 		return -ENOMEM;
 
@@ -64,9 +64,7 @@ static void lz4hc_destroy(struct zcomp_ctx *ctx)
 
 static int lz4hc_create(struct zcomp_params *params, struct zcomp_ctx *ctx)
 {
-	BUILD_BUG_ON(sizeof(LZ4_streamHC_t) != LZ4HC_MEM_COMPRESS);
-
-	ctx->context = vmalloc(LZ4HC_MEM_COMPRESS);
+	ctx->context = vmalloc(lz4hc_mem_compress(params->level));
 	if (!ctx->context)
 		return -ENOMEM;
 	return 0;
@@ -82,8 +80,11 @@ static int lz4hc_compress(struct zcomp_params *params, struct zcomp_ctx *ctx,
 				      req->dst_len, params->level,
 				      ctx->context);
 	} else {
-		/* Cstrm needs to be reset */
-		memcpy(ctx->context, params->drv_data, sizeof(LZ4_streamHC_t));
+		/*
+		 * Cstrm needs to be reset.  Copy the state only: a
+		 * workspace after it holds nothing between calls.
+		 */
+		memcpy(ctx->context, params->drv_data, LZ4HC_MEM_COMPRESS);
 		ret = LZ4_compress_HC_continue(ctx->context, req->src, req->dst,
 					       req->src_len, req->dst_len);
 	}

-- 
2.34.1


