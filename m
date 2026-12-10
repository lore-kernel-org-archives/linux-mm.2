Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1556606A336
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qCMQbAQg
Received: by kanga.kvack.org (Postfix)
	id 2516F6B0989; Thu, 10 Dec 2026 16:05:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 228126B098B; Thu, 10 Dec 2026 16:05:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F02B6B098C; Thu, 10 Dec 2026 16:05:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C37426B0989
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:05:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 087A116081D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:12 +0000 (UTC)
X-FDA: 85529303664.08.BCEA5AB
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf05.hostedemail.com (Postfix) with ESMTP id B9B9A10000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:09 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=qCMQbAQg;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf05.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936710;
	b=Ass2eUALp715UwXAhMhM3yz1r9Km96VB+8RbqZh7gXL3rPl2HWC2RhgLFNrDX+GUPwOYBg
	7xjSGe2NKxrO//Ov7WfY0x4IBI/zLXFWJXzGSGy19fPZ0qqPeWfcOvRcM+/6YNPWt0MgAb
	tes/ChL5CoZJ/oTv/gFfXnHblceHfvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hhBlIghkbFBiOEDQRDIoQEuAD2jGCLl+NbN1pXY72Ng=;
	b=5T6GKzpMOicVwO/a4ITqLQiiRUgiuxZjYNcZGIEO1J4GpFwDxlTVoENwIgil0cmpRzoW2o
	OKFpkuytyjihf8ip7hol4zCcO9NiX3MZYLLhfxfV+tf42w9B/scsITgJd8xne4iKE5nQuN
	2tY56pLY9+hnqZFzIl4Szb9bTywjglA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=qCMQbAQg;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf05.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210508euoutp024a09f6e5715a6b3889ffd5b9893f4e97~wAGp-TOnM2426224262euoutp02W;
	Thu, 10 Dec 2026 21:05:08 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210508euoutp024a09f6e5715a6b3889ffd5b9893f4e97~wAGp-TOnM2426224262euoutp02W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936708;
	bh=hhBlIghkbFBiOEDQRDIoQEuAD2jGCLl+NbN1pXY72Ng=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=qCMQbAQgXpH+KSOxxFpLGJsd/eNnETFbZssPMN2BoqRmQlK+VMe+VSlXWu1hxCiwO
	 14o+qui42l29UGfch5otpOj3bZAiH0ach4aL6gp2g6yYvLzqcU+EB3qTbhWxiLlvnl
	 OT+FS2cc1CavDF7dHSp9WAdN3ebwHLot6koNsiC8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210508eucas1p15c55b08891ca8f257cdc3e6512b87243~wAGpmtwAs2378023780eucas1p1t;
	Thu, 10 Dec 2026 21:05:08 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210506eusmtip21ac816a2d2967c678e541ae72571a0fc~wAGnu5OPi0680006800eusmtip2K;
	Thu, 10 Dec 2026 21:05:06 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:40 +0100
Subject: [PATCH v4 16/18] lib/lz4: replace lz4_kernel_api.h's prototypes
 with <linux/lz4.h>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-16-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8790;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=zz4ENpxuUU4DDvR5cFFd6G0A5EpiOoSAHwffMIOClU4=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLCz94XLZYr3+ZXGCXnvkLUTa1Gby72HMuchRVJDnuz
	J05J+RTRykLgxgHg6yYIsvZjdFGkv8YnpYff/wLZg4rE8gQBi5OAZgI/2xGhidrFov4vjT8k7SN
	70L3wklzvJTCL7+IeRPBkfaoIuHWJiWG/86b81knXRRlbSq4MKeEbXYWt/U/v0KJS392v2awu7V
	mFy8A
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210508eucas1p15c55b08891ca8f257cdc3e6512b87243
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210508eucas1p15c55b08891ca8f257cdc3e6512b87243
X-EPHeader: CA
X-CMS-RootMailID: 20261210210508eucas1p15c55b08891ca8f257cdc3e6512b87243
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210508eucas1p15c55b08891ca8f257cdc3e6512b87243@eucas1p1.samsung.com>
X-Rspamd-Queue-Id: B9B9A10000F
X-Stat-Signature: m3h9scxo68y9qwqmbzgugswtua5yfdr4
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796936709-353022
X-HE-Meta: U2FsdGVkX19gcMAnYoTlwNyI30bjEdvrndm1Id7FLhZHsp1tClYM8YTGN0PYTSGJOAvTOnS/FzuiDDgcxxBvPB0//jo1FJtKCRSmjol6DeO5nmYKZY+6jCuQiNmsggX7JuvGF2gtyCSSGrvHZYnfUiNnF/g36FuPneh+jlwZnsh5Ec5MCyHIww6V5KWITmBr/0HfAvqVgcue2eogHU0hthp8FB1hmtcKqiROlxm0GrYpf0tiR+CC9Y6Qvioi+bJtQ54bMrsNfeoMu+1yppzzPYf+cigcKtuYwD7DRP+nn+yzUJGYwe4eGua3ACcTQ5tJdkVLoQdeYiBekyvqLf+mo/1oDSx1zhO1ufe9Ui7rZhqlRzs8Qy1tT2GHNB+s6LhfyzMr3xlrOjnhnxPEH48LcEBAk8G6dM/qQatyaR1sgVoMwH6l2s1I5LWoKReRTD0R2YAHtlOOg/ZLEGJMdVDV4LCiMu/yesZBYhE087Z+3cxGiCXV9aewOKrRQK3qItTvBVMTycs6np/JF2GAZ5TktGA1Ci4tIFJzvoU5vDL2ez3d/6mqoARb+NZ+Ws12gDJgf/OcNDSRNZ1lA0QW4SWvEMFN+Y5JexLbEdvkgR41ranPU3mZTanLIRBFW4UdDdwSe8JdpRukv/jVMejvgSQHzr7vT6nwUsVLgMPFdUqanuvCmQ90mSbR36B2f+FlHxWXgr5JX+XnetufdAghh3v0GF1kQkXvAIJ5oC6WuemWXrXDX9VAdibUti06mslogRz2mHdeIjLscCJQSj+fQlpv5zVaP3hHK0kNpxOug1O+otkQUKYzpFyPIPsI1BUD80Wk6rA44luhD3giwZQClc8KL6aqJqJgUr+K2GFmifJ7DMzBgyQ58MWvdcWDfnSdCWz9Z4hCXvU4p4Q+b3lkE8+AkCvKJRIiLif/woImgig07sEferGPio4tY20+5MOtvMkrv8W4OI5DCtbgoWKL2Tl
 RjwuU6VQ
 XetUjgGg101sZDOHkYr9MAg1BsgBF0i8BJCc35NLvOT8juxW/RwfTJEutwLUTQ4BH0EjVw/VBfMMuRht1S+dA0zqLypI+MIkqigMy6kLtKE5yRRhi4FpSM+fr5tQtwM71HOkANm4LPRa98gkG5KwtrUrZkB7nVV9YGXgAObLi/z4zSV/ADtuYR8pFXbFqJcEoRWNvSMyUB3NRf06YESqeBFUEiGaE3taLig7/WOT2Gnvq/oN9pR9QSlF5CnnWLuW6teBeB98mpcN27qneevOvfZDFkyIkfq5EAKmQEzVe1i1Tcy9glbGWggdukzv/2mm7uXx0/dITeAHR6opO5ggoX+7N53H8Bzo2/8OQ6PXVHgn0NqlVThVAEa8mRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4_kernel_api.h carried its own copy of the seventeen public prototypes
because it could not include <linux/lz4.h>, which defined the stream
types that upstream's headers also define.

The types are incomplete now, so it can. Two prototype lists for one
ABI is a drift hazard: the entry points were built against one and their
callers against the other, so no compiler ever saw both, and MODVERSIONS
would not catch a mismatch either, since it hashes the exporter's view
only. Now there is one list.

It also puts the public constants in scope of the entry points, so the
size assertions can name them, and the HC entry points can size states
by lz4hc_mem_compress(), the helper their callers allocate by, with
LZ4HC_MEM_COMPRESS_OPT and LZ4HC_OPT_MIN_CLEVEL static_asserted against
upstream's LZ4_STREAMHC_EXTSIZE and LZ4HC_CLEVEL_OPT_MIN.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/lz4_compress.c   |  2 +-
 lib/lz4/lz4_decompress.c |  2 +-
 lib/lz4/lz4_kernel_api.h | 64 +++---------------------------------------------
 lib/lz4/lz4hc_compress.c | 18 +++++---------
 4 files changed, 12 insertions(+), 74 deletions(-)

diff --git a/lib/lz4/lz4_compress.c b/lib/lz4/lz4_compress.c
index 941e32a19ac972aef543c9a03b447a8a98bf5215..3e272584ea0c905b48b6bf0b7e77acfbad131bd1 100644
--- a/lib/lz4/lz4_compress.c
+++ b/lib/lz4/lz4_compress.c
@@ -30,7 +30,7 @@
 
 /* Catch any divergence from upstream's layout at build time. */
 static_assert(sizeof(LZ4_stream_t) == LZ4_STREAM_MINSIZE);
-static_assert(LZ4_STREAM_MINSIZE == 16416); /* LZ4_MEM_COMPRESS */
+static_assert(LZ4_STREAM_MINSIZE == LZ4_MEM_COMPRESS);
 
 /* LZ4_initStream() returns NULL for a misaligned state, which
  * LZ4_compress_fast_extState() dereferences and
diff --git a/lib/lz4/lz4_decompress.c b/lib/lz4/lz4_decompress.c
index 60b57862a2e387aa89fa26f6f8e2b5485b5d9995..5d68a6f59a62ddb3701dd3531cf606c05ef4e607 100644
--- a/lib/lz4/lz4_decompress.c
+++ b/lib/lz4/lz4_decompress.c
@@ -31,7 +31,7 @@
 #endif
 
 static_assert(sizeof(LZ4_streamDecode_t) == LZ4_STREAMDECODE_MINSIZE);
-static_assert(LZ4_STREAMDECODE_MINSIZE == 32); /* LZ4_MEM_DECOMPRESS */
+static_assert(LZ4_STREAMDECODE_MINSIZE == LZ4_MEM_DECOMPRESS);
 
 int LZ4_decompress_safe(const char *source, char *dest, int compressedSize,
 			int maxDecompressedSize)
diff --git a/lib/lz4/lz4_kernel_api.h b/lib/lz4/lz4_kernel_api.h
index de75e5d976eb9dd318da5318a26b91d7aed81042..43605a0e4d7f543662af83251184968f0d1b70dd 100644
--- a/lib/lz4/lz4_kernel_api.h
+++ b/lib/lz4/lz4_kernel_api.h
@@ -3,19 +3,10 @@
  * Copyright (c) 2026 Samsung Electronics Co., Ltd.
  * Author: Michal Wilczynski <m.wilczynski@samsung.com>
  *
- * lz4_kernel_api.h -- the LZ4 API this directory exports
+ * lz4_kernel_api.h -- hand the LZ4 names back to the kernel
  *
- * lz4_deps.h renames upstream's entry points to __lz4_* so that the kernel's
- * own definitions can use the real names; this header undoes that renaming
- * and the optimize() override, and declares what lib/lz4 exports.
- *
- * The same functions are declared to callers in <linux/lz4.h>, in terms of
- * opaque stream types.  We cannot include that header here -- it and
- * upstream's lz4.h describe the same library and collide -- so the
- * declarations are repeated, expressed in upstream's own types.  Keep the two
- * in step; <linux/lz4.h> is the one callers compile against.
- *
- * Include after upstream/lz4.c or upstream/lz4hc.c.
+ * Undo lz4_deps.h's renaming and its optimize() override, and pull in
+ * <linux/lz4.h>.  Include after upstream/lz4.c or upstream/lz4hc.c.
  */
 
 #undef LZ4_compress_fast
@@ -40,51 +31,4 @@
 
 #undef optimize
 
-/*
- * The objects that do not build lz4hc.c never see this type, and it is only
- * ever used through a pointer here.  Upstream declares it the same way.
- */
-typedef union LZ4_streamHC_u LZ4_streamHC_t;
-
-/* Compression.  wrkmem is LZ4_MEM_COMPRESS bytes, supplied by the caller. */
-int LZ4_compress_default(const char *source, char *dest, int inputSize,
-			 int maxOutputSize, void *wrkmem);
-int LZ4_compress_fast(const char *source, char *dest, int inputSize,
-		      int maxOutputSize, int acceleration, void *wrkmem);
-int LZ4_compress_destSize(const char *source, char *dest, int *sourceSizePtr,
-			  int targetDestSize, void *wrkmem);
-
-/* Streaming compression. */
-void LZ4_resetStream(LZ4_stream_t *LZ4_stream);
-int LZ4_loadDict(LZ4_stream_t *streamPtr, const char *dictionary,
-		 int dictSize);
-int LZ4_saveDict(LZ4_stream_t *streamPtr, char *safeBuffer, int dictSize);
-int LZ4_compress_fast_continue(LZ4_stream_t *streamPtr, const char *src,
-			       char *dst, int srcSize, int maxDstSize,
-			       int acceleration);
-
-/* Decompression. */
-int LZ4_decompress_safe(const char *source, char *dest, int compressedSize,
-			int maxDecompressedSize);
-int LZ4_decompress_safe_partial(const char *source, char *dest,
-				int compressedSize, int targetOutputSize,
-				int maxDecompressedSize);
-int LZ4_setStreamDecode(LZ4_streamDecode_t *LZ4_streamDecode,
-			const char *dictionary, int dictSize);
-int LZ4_decompress_safe_continue(LZ4_streamDecode_t *LZ4_streamDecode,
-				 const char *source, char *dest,
-				 int compressedSize, int maxDecompressedSize);
-int LZ4_decompress_safe_usingDict(const char *source, char *dest,
-				  int compressedSize, int maxDecompressedSize,
-				  const char *dictStart, int dictSize);
-
-/* HC compression.  wrkmem is LZ4HC_MEM_COMPRESS bytes. */
-int LZ4_compress_HC(const char *src, char *dst, int srcSize, int dstCapacity,
-		    int compressionLevel, void *wrkmem);
-void LZ4_resetStreamHC(LZ4_streamHC_t *streamHCPtr, int compressionLevel);
-int LZ4_loadDictHC(LZ4_streamHC_t *streamHCPtr, const char *dictionary,
-		   int dictSize);
-int LZ4_compress_HC_continue(LZ4_streamHC_t *streamHCPtr, const char *src,
-			     char *dst, int srcSize, int maxDstSize);
-int LZ4_saveDictHC(LZ4_streamHC_t *streamHCPtr, char *safeBuffer,
-		   int maxDictSize);
+#include <linux/lz4.h>
diff --git a/lib/lz4/lz4hc_compress.c b/lib/lz4/lz4hc_compress.c
index d16b937b2129f0b4d8e1917f6f7ded4af663b44f..9165f0d7b5a745566b18072e3615274053e2ad24 100644
--- a/lib/lz4/lz4hc_compress.c
+++ b/lib/lz4/lz4hc_compress.c
@@ -10,7 +10,7 @@
  * The compressor is upstream's, in the verbatim lz4hc.c included below.
  * LZ4_compress_HC() takes the kernel's trailing wrkmem argument and forwards
  * to LZ4_compress_HC_extStateHC_fastReset(); the level-taking entry points
- * initialise the state at the size its level needs (see lz4hc_state_size()).
+ * initialise the state at the size its level needs, lz4hc_mem_compress().
  */
 
 #include "lz4_deps.h"
@@ -39,8 +39,8 @@ static int LZ4_compressBound(int isize)
 
 /* Catch any divergence from upstream's layout at build time. */
 static_assert(sizeof(LZ4_streamHC_t) == LZ4_STREAMHC_MINSIZE);
-static_assert(LZ4_STREAMHC_MINSIZE == 262200); /* LZ4HC_MEM_COMPRESS */
-static_assert(LZ4_STREAMHC_EXTSIZE == 327784); /* LZ4HC_MEM_COMPRESS_OPT */
+static_assert(LZ4_STREAMHC_MINSIZE == LZ4HC_MEM_COMPRESS);
+static_assert(LZ4_STREAMHC_EXTSIZE == LZ4HC_MEM_COMPRESS_OPT);
 
 /* Levels >= LZ4HC_CLEVEL_OPT_MIN (10) use the optimal parser, which needs
  * a ~64K workspace: too big for a kernel stack, and the heap mode lz4_deps.h
@@ -51,13 +51,7 @@ static_assert(LZ4_STREAMHC_EXTSIZE == 327784); /* LZ4HC_MEM_COMPRESS_OPT */
  * weaker than the shallow hash chain the fork used for them, and levels
  * above 12 compress as 12.
  */
-static size_t lz4hc_state_size(int compressionLevel)
-{
-	if (compressionLevel >= LZ4HC_CLEVEL_OPT_MIN)
-		return LZ4_STREAMHC_EXTSIZE;
-
-	return sizeof(LZ4_streamHC_t);
-}
+static_assert(LZ4HC_OPT_MIN_CLEVEL == LZ4HC_CLEVEL_OPT_MIN);
 
 /* LZ4_initStreamHC() returns NULL for a misaligned state, and leaves it
  * uninitialised.  Warn, and fail the call or skip the reset.
@@ -75,7 +69,7 @@ int LZ4_compress_HC(const char *src, char *dst, int srcSize, int dstCapacity,
 	if (lz4hc_state_misaligned(wrkmem))
 		return 0;
 
-	state = LZ4_initStreamHC(wrkmem, lz4hc_state_size(compressionLevel));
+	state = LZ4_initStreamHC(wrkmem, lz4hc_mem_compress(compressionLevel));
 	if (!state)
 		return 0;
 
@@ -90,7 +84,7 @@ void LZ4_resetStreamHC(LZ4_streamHC_t *streamHCPtr, int compressionLevel)
 	if (lz4hc_state_misaligned(streamHCPtr))
 		return;
 
-	if (LZ4_initStreamHC(streamHCPtr, lz4hc_state_size(compressionLevel)))
+	if (LZ4_initStreamHC(streamHCPtr, lz4hc_mem_compress(compressionLevel)))
 		LZ4_setCompressionLevel(streamHCPtr, compressionLevel);
 }
 EXPORT_SYMBOL(LZ4_resetStreamHC);

-- 
2.34.1


