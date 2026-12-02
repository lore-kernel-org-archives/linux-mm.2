Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 849E1606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rl8OcWt+
Received: by kanga.kvack.org (Postfix)
	id 69A9F6B05DF; Wed,  2 Dec 2026 12:34:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 624F16B05E0; Wed,  2 Dec 2026 12:34:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EC7E6B065A; Wed,  2 Dec 2026 12:34:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 24B666B05DF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:34:14 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AE14C12040F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:13 +0000 (UTC)
X-FDA: 85499741586.04.0AB4A9B
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8D10B80005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:11 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=rl8OcWt+;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf30.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232851;
	b=hAP3iaWT38tVVbSpOjC/tGgRlvZpKyW5h0gIJNfWOQ2q884jfPABHDre++B27tvruDDXsR
	1O+GVSs79iAFD56+3fOz+mk6TTMd/kU1cUegn6u22j8a9JykZQ+Pi5WQSdlxoNB2QCadFZ
	GRfJVVn/OXoXINWZkOwbL15sm2vMM4I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UuyErzS94oNWxC3vcV36Mss8kX7gP59OtT8uZ96j850=;
	b=kd1vslprevUDTSGIFB7KMqUUgiUyuSLmSsKck/ytmUxBbkpxGr7TMkha2Bl10ktqFkGXhW
	GS4vKROGMmPqfxYLTWTE69bQjMvt6/feYczIUsCCaSIv2rmCYZNDRZCBHnWFud5QvwSG1x
	eClG6hCd/bvAKIBduR9aCd+tGJLN4mE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=rl8OcWt+;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf30.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173410euoutp01d528a7e70ace13487663e6c73e5ac6d0~tgEKzH9S41896318963euoutp01w;
	Wed,  2 Dec 2026 17:34:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173410euoutp01d528a7e70ace13487663e6c73e5ac6d0~tgEKzH9S41896318963euoutp01w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232850;
	bh=UuyErzS94oNWxC3vcV36Mss8kX7gP59OtT8uZ96j850=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=rl8OcWt+dCg1WM0hi/hHxCJEMnCuLxsHp/mJVPzS5cosMCVhQ7v9/GZRaCCySfhmT
	 LtYoSQuh3cb1sCP8yoSkzfKYL9YpcIMILsqisFUHGhrynKdiiLW/pQ7JDX4cUL4gu5
	 SpgJOu+bDZinxMvv/hIRcC4QfmOLUo4EfGuo7TfY=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137~tgEKTcA-N2211422114eucas1p1W;
	Wed,  2 Dec 2026 17:34:09 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173407eusmtip2c644a72a96ff722d58341d07bf422176~tgEIbmRkm1126211262eusmtip2O;
	Wed,  2 Dec 2026 17:34:07 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:56 +0100
Subject: [PATCH v3 12/18] lib/lz4: replace lz4_kernel_api.h's prototypes
 with <linux/lz4.h>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-12-a53bffa82fbb@samsung.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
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
	<xiang@kernel.org>, Chao Yu <chao@kernel.org>,  Jaegeuk Kim
	<jaegeuk@kernel.org>, Eric Biggers <ebiggers@kernel.org>,  Herbert Xu
	<herbert@gondor.apana.org.au>,  David Laight <david.laight.linux@gmail.com>,
	Sungguk <sungguk.na@samsung.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org,  Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8873;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=8W7wy6sE6hSKMIfqX5n1G2Vd0tIts4eNtT5f7u4FGP4=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJUF9Px9qaK2V8jl59Z1yUoyGawJ0qE2ex5/jHIRj
	Dq+eM+ejlIWBjEOBlkxRZazG6ONJP8xPC0//vgXzBxWJpAhDFycAjCRW+sYGc4c6z91+did7eqP
	Iq7Xn3N+y3hlT+Px2ZO5MoWltzSdfabAyHBe+cIeBZ6SgpWnF6icE2VikJm684HLvrVLjniHruS
	5tYkfAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137
X-EPHeader: CA
X-CMS-RootMailID: 20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173409eucas1p1bcac49f276cdcd9a8423a3f20e49e137@eucas1p1.samsung.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 8D10B80005
X-Rspam-User:
X-Stat-Signature: w1ybafoqi5n388qqm8177fipxri8r8ge
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796232851-608230
X-HE-Meta: U2FsdGVkX184T7NZ6IOZarImRedbsuPEW2tMGTFeCDQhc+prJjHInyMNOG7IpmfAHi/zOOSFla2MT3cPvcq6wvcxQmZt0sjKs0aolngaVgRGJdpcxqy0d9MZNaLQuH/MzfG+mqCz2d9JbTaM+PhS+vP8+cx8RNRYVpTsd3yqr/2I/1cDsn4HUrvM4v6+O6U9MpgIVeh2Pa97/aG4NfwBf2FMvoq53IYhuzu8dX2GOCuZxfAHLrGMtTczyc8EZDA5VMTJp43mhWapU5/KaBUdHhes/mqibW9yON9vl34C2wKTl3YIUmOkpfZavnuWQHduuL5xKdlvsv6+MFSlqP7PA2dEJlRDRoXcFcZ226Umch2WAh4/f3HI600JV0JCZ7TqY4VOTYDE5tAuiKxYQlX6iHKCSgEJS2xXTBAjMsMm0S/D/vMLWY/6QKDzQ+mUnDEYFCFl8uB4WDRpEXOZiPF1E1x95+gt3Qn+YXx+Criqd5wsqP0/RGUu1JM82em02AEsg0hTSwJfolMn1NkegUr0XovDmAZtmHyX6bVcfZA3ID5j3LUGnfyCBDw4Kyv5NxcKiVnF9EQHpm5CPMX3TfwBfbriOcnHvq/2yHSN75HFeOaHgRLa5r4CApGU+cT6NXCmCdZw9Ry//Ii9racwWvymwPBgWfnRwLeU9y5gpENi0Mwk1oNcUXblo6ffXIKVzE1KEuSVZumjwx0D69aH8DcE4TVARfjM0rTwFAPbWtQZFfILRCFDtU5DIpBfUpRsMlvI+J6HK+e12IaCu0TZymeR8NsLY8U1D+OKvdcU0sUi7HfgR9ifdxRUYDlxhHak8bylhZi/6W2C/K2MzJoNTjV3d36uH16I32frvKRQmRBxzhGIbKCLmQ6req/+n4dx5ljD527wAoNmsaB9N76eeIqNxDPfuFPd4fYG5xTOWuuFWPAp+ZcLeNXYhOfks1wSSKcGhDsYE4sxTsyUEp+D/9X
 1jowJjA0
 ncUui+wa1q62WMVFTMD6tjyxEhCPlvmf0vbuCBZK/Nio4lODpMZfJxCBWhuW3R4V0xKDC7u00os0PUsLwgZxH77r7HsjMC3YhEnWM24vKq/FMQbp9GQM9zg3m/ydyMPLHMTLmetmvpFicaPmXA8qQzSAi+X21fHNkoGsiy8dM3Wayf/5gHUoJm9AT8kSds+V1D4MWDMQ1MavFGM1xSblCDI1BZCAchoqA+JmhRBBh4mgtQqRO3ZJGxmMynxoND4dw6r4wJJXEc1qO54F7YFnB6AECDwuvGda+yNOXYCWO3+/uLuB10lFvYugMbqhJCv9zLfq6adLoeJ0lO76k01f6KGOsvUpsYFUJcVdTiZON/df7w1Fk8i6fbK+RPg==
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
 lib/lz4/lz4_kernel_api.h | 66 ++++--------------------------------------------
 lib/lz4/lz4hc_compress.c | 18 +++++--------
 4 files changed, 13 insertions(+), 75 deletions(-)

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
index a36ecdcebac5fe6efc3fc1758b7e503a04814772..e748d773aa665b988ada92219a837d544beafe61 100644
--- a/lib/lz4/lz4_kernel_api.h
+++ b/lib/lz4/lz4_kernel_api.h
@@ -3,20 +3,11 @@
  * Copyright (c) 2026 Samsung Electronics Co., Ltd.
  * Author: Michal Wilczynski <m.wilczynski@samsung.com>
  *
- * lz4_kernel_api.h -- the LZ4 API this directory exports
+ * lz4_kernel_api.h -- hand the LZ4 names back to the kernel
  *
- * lz4_deps.h renames upstream's entry points to __lz4_* so that the kernel's
- * own definitions can use the real names; this header undoes that renaming,
- * the optimize() override and the #undef of current, and declares what
- * lib/lz4 exports.
- *
- * The same functions are declared to callers in <linux/lz4.h>, in terms of
- * opaque stream types.  We cannot include that header here -- it and
- * upstream's lz4.h describe the same library and collide -- so the
- * declarations are repeated, expressed in upstream's own types.  Keep the two
- * in step; <linux/lz4.h> is the one callers compile against.
- *
- * Include after upstream/lz4.c or upstream/lz4hc.c.
+ * Undo lz4_deps.h's renaming, its optimize() override and its #undef of
+ * current, and pull in <linux/lz4.h>.  Include after upstream/lz4.c or
+ * upstream/lz4hc.c.
  */
 
 #undef LZ4_compress_fast
@@ -42,51 +33,4 @@
 #undef optimize
 #pragma pop_macro("current")
 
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


