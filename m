Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EAF2606A33E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=RQkkf8SC
Received: by kanga.kvack.org (Postfix)
	id 759376B097D; Thu, 10 Dec 2026 16:05:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 730316B097F; Thu, 10 Dec 2026 16:05:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 646526B0980; Thu, 10 Dec 2026 16:05:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C57A66B097D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:05:01 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 181B1160820
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:56 +0000 (UTC)
X-FDA: 85529302992.11.71A5DAD
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf23.hostedemail.com (Postfix) with ESMTP id EC5BC14000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=RQkkf8SC;
	spf=pass (imf23.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936694;
	b=Vt/bYXOoizd6SrVIShcWdcAH92sLhVfDfH14R4YoKseMnjfyDKDwdOt0Vb/jA7ZtJ32Gf6
	Mo+8/tduwLtRb2TlwYfLZ79QTWxJylFUC1112bpFv1DuAiNI38/D/f9MVG8gQ1MrGJMCzr
	mSXV1nlRJKXcAi4U/buB6cyfRa53dRE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0urAKAqEmnoyZGYmS8mBEhJYH9C3a563ly060hH5pwc=;
	b=GC/CqaXO9P4Yg/4dEf4YFdioSWoozx6Epg6AAJXg/2cmQS6ElELyFl0eG3XbcKUbMkL7pN
	1KF68gQT0Q9LBAgS+5akdK4mYVjLx79n9EdHwYeT3bp2rqWFUfaMfDM1sNpoiyrOTrZfp+
	Y5EU77n+z6sOLlxfhOQX/u375IkcKg4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=RQkkf8SC;
	spf=pass (imf23.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210452euoutp020c77b0a2a383c9f6d1ebfe27d2213b48~wAGaugPGD2417824178euoutp02T;
	Thu, 10 Dec 2026 21:04:52 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210452euoutp020c77b0a2a383c9f6d1ebfe27d2213b48~wAGaugPGD2417824178euoutp02T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936692;
	bh=0urAKAqEmnoyZGYmS8mBEhJYH9C3a563ly060hH5pwc=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=RQkkf8SC0aT35DuqKWCWxQg16f6oxg0MYcrFyARaImza0sFYhiolyIQ2OruHODJIR
	 WzhLA7spAuE/v5Hu9y/ukl+teOL2B4XQtdkQ7S5JaCkgB/sB3CgraKKkwvOtIQlqnf
	 AWojYSpWzB0smHN0XTDgVxiwk2TfdDQJrXarQr8k=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273~wAGaAstfw1822218222eucas1p1R;
	Thu, 10 Dec 2026 21:04:51 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210449eusmtip29619f94ffe831c8275c8dd789e40afdf~wAGYCMu4p0680006800eusmtip2F;
	Thu, 10 Dec 2026 21:04:49 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:32 +0100
Subject: [PATCH v4 08/18] lib/lz4: take upstream's rename of the local
 variable current
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-8-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8013;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=8Y3LHNqOB/MHstJak+wLy5fkiKqTT3UsgDQ99V2RNw0=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC98vOT0h1kGlzz1hJtPkgDgeqQ31pQvbPohOeH597
	oVHkbySHaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAi89YxMjzlaur0fddTtaTM
	6VOk8FHnghbn1S9OqVWey/ipcvwaByvDP4OFb+d9cevs+cXC5O8w7dKU3gKNBPt5t63tLIMWOj4
	x4wMA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273
X-EPHeader: CA
X-CMS-RootMailID: 20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210451eucas1p1cc05bf4d6b249671d581d7967ddd0273@eucas1p1.samsung.com>
X-Stat-Signature: tddyrpyigq1crynb3sumge7haomdkc1e
X-Rspam-User:
X-Rspamd-Queue-Id: EC5BC14000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796936693-908296
X-HE-Meta: U2FsdGVkX19M8SqA5r9xSIpylCFAFoION+2DyOTHBIi0EAf30RSBJBeGbedAQCy5SVev2Kd9TCkrWicBKQybEZsXv7/+5Kg5XD4BTit9sbtoiDOTRlw8yQZzPlfEX7Q3rr/yuV92/nqQTaGdaQE/vMHurpxFVXnyLZxGJ1S8xkRYy59yrrQTsdVFXhbE4BQ+M5HU/YoP/KN+yOi622iflMtsSvPsGIaTe1S9FEjX+7N1yCLiEq5N5tnD6Nrsxz7UtXhXMb2na3loyMd5VllDtcBY+H5/3VULCMM8n4GggkfSfOEP3Fhf1lBtQH6OIH9Tu3RDyaId+NrSKm1yOFHXlqG9z4w39P6XrTxyiGURATiyl5HsmRS0sgotvduuVbKVud7D2UlFdsTO7Ob718lHi/y3rQQ2mp00aRCM/xYMaAAlPS3qxL4dq9rnhn3Y7wpLSq8GehGY74mKgdHhArli4Tz+1o7GdQnvOaiKumEwAGCHRleKHZUM5uyM53JCJIAPDA+iWPxUamvg9cwbyc0J/bDrIaVBNpp7ogc4KCEF2XMIGL2VK5CdIF39wZHkXBiczUFF+72X+z34I/ycY6BO0QS5vIrxME1zGRSy+DJL0eIw6ocxSlptzOImby5Y/3jOVHDq6rIi5K9bM1Zb171XE4EsVxxihNtbmajqJQg9aeimQnhT6yY05EI+7jATujOm72UiZgGtDWoDhw3SQNcI25+QottQFPAyVDEDl6OLM4lzinoPJvHbvpeHcHVVJm0OPsF6GwNWGXf4guzY9yEp/J02D8Dd9IKMSAeWQPsDqkuT7EdCHLmA6F710+sIO8mPqPF9HenJ2jkohRoi04wYpLjOU0k4C9gog9t7pfKnsCRPQsegYds9REUKbq8sxbGdduRU9XCE/cgVgLDTAs35hjynCJa+STasW8+voj431brlcPvXWASJJNn1++U1UTVltbG6um+imLJks5hz1Pn
 Swa7JH++
 B/TJ1nqEjXYlKUWdFOFSAeL6JvfMr47C7Ty5PfJqNspKTYvA1coJJgGiXqdmwXysgeAEEyiEvk6dYcU238ygXq2QHOoD0R8SI7rEnv09PUQBslwDzXTa/hYAdYDy8S9ekzYer/HqjH1OgsEJQpiuhyeXcwsgwZuHM1OTRwDE2+zjr7L6s6LTlPCgWAWEY7M5gMPVIk9gTgaqST26ii1P+dkeTQm8MZp42kSiEImv6VsTNm4XqXJrbnTGEl1c+v88qkk64YKirFWivPpTrLTrcI0Pskvo/FRjMOv/lGz44u9ubauwO2XV+eWk/2k4XZO9zBJiW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lz4.c uses "current" as a local variable name, and the kernel defines
current as a macro. Wherever <asm/current.h> is in scope before lz4.c,
as it can be when the pre-boot decompressor pulls in
lib/decompress_unlz4.c, the declarations no longer compile.

Take upstream commit 6f4ce6b867f6 ("lz4: rename local variable current
to curIndex"), lz4 PR #2112 by Juhyung Park, on upstream's dev branch
after v1.11.1, applied to upstream/lz4.c unmodified, so the build
environment needs no workaround for it. Nothing builds upstream/ yet.
The next re-sync to a release that has the change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2112
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/lib/lz4/upstream/lz4.c b/lib/lz4/upstream/lz4.c
index 2ab4a114f14143f901899c4bcd8aa18ee9ee866a..53d0c777d940b9e75e19d8c70ad9fadff3aa1c95 100644
--- a/lib/lz4/upstream/lz4.c
+++ b/lib/lz4/upstream/lz4.c
@@ -1123,9 +1123,9 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
             int searchMatchNb = acceleration << LZ4_skipTrigger;
             do {
                 U32 const h = forwardH;
-                U32 const current = (U32)(forwardIp - base);
+                U32 const curIndex = (U32)(forwardIp - base);
                 U32 matchIndex = LZ4_getIndexOnHash(h, cctx->hashTable, tableType);
-                assert(matchIndex <= current);
+                assert(matchIndex <= curIndex);
                 assert(forwardIp - base < (ptrdiff_t)(2 GB - 1));
                 ip = forwardIp;
                 forwardIp += step;
@@ -1155,28 +1155,28 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                     match = base + matchIndex;
                 }
                 forwardH = LZ4_hashPosition(forwardIp, tableType);
-                LZ4_putIndexOnHash(current, h, cctx->hashTable, tableType);
+                LZ4_putIndexOnHash(curIndex, h, cctx->hashTable, tableType);
 
-                DEBUGLOG(7, "candidate at pos=%u  (offset=%u \n", matchIndex, current - matchIndex);
+                DEBUGLOG(7, "candidate at pos=%u  (offset=%u \n", matchIndex, curIndex - matchIndex);
                 if ((dictIssue == dictSmall) && (matchIndex < prefixIdxLimit)) { continue; }    /* match outside of valid area */
-                assert(matchIndex < current);
+                assert(matchIndex < curIndex);
                 /* noDict : the candidate is within input, so it is compared before checking its distance :
                  * this order is faster (better branch prediction) */
                 assert((dictDirective != noDict) || (match >= (const BYTE*)source));
                 if ( (dictDirective != noDict)
                   && ((tableType != byU16) || (LZ4_DISTANCE_MAX < LZ4_DISTANCE_ABSOLUTE_MAX))
-                  && (matchIndex+LZ4_DISTANCE_MAX < current)) {
+                  && (matchIndex+LZ4_DISTANCE_MAX < curIndex)) {
                     continue;
                 } /* too far */
 
                 if (LZ4_read32(match) == LZ4_read32(ip)) {
                     if ( (dictDirective == noDict)
                       && ((tableType != byU16) || (LZ4_DISTANCE_MAX < LZ4_DISTANCE_ABSOLUTE_MAX))
-                      && (matchIndex+LZ4_DISTANCE_MAX < current)) {
+                      && (matchIndex+LZ4_DISTANCE_MAX < curIndex)) {
                         continue;
                     } /* too far */
-                    assert((current - matchIndex) <= LZ4_DISTANCE_MAX);  /* match now expected within distance */
-                    if (maybe_extMem) offset = current - matchIndex;
+                    assert((curIndex - matchIndex) <= LZ4_DISTANCE_MAX);  /* match now expected within distance */
+                    if (maybe_extMem) offset = curIndex - matchIndex;
                     if (dictDirective == usingExtDict)   /* lowLimit : only needed once a match is found */
                         lowLimit = (matchIndex < startIndex) ? dictionary : (const BYTE*)source;
                     break;   /* match found */
@@ -1344,11 +1344,11 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
         } else {   /* byU32, byU16 */
 
             U32 const h = LZ4_hashPosition(ip, tableType);
-            U32 const current = (U32)(ip-base);
+            U32 const curIndex = (U32)(ip-base);
             U32 const hPrev = LZ4_hashPosition(ip-1, tableType);
             U32 prevIndex = LZ4_getIndexOnHash(hPrev, cctx->hashTable, tableType);
             U32 matchIndex;
-            LZ4_putIndexOnHash(current-1, hPrev, cctx->hashTable, tableType);
+            LZ4_putIndexOnHash(curIndex-1, hPrev, cctx->hashTable, tableType);
             if ((dictDirective == usingDictCtx) && (prevIndex < startIndex)) {
                 /* no occurrence in the current context : try the dictionary */
                 prevIndex = LZ4_getIndexOnHash(hPrev, dictCtx->hashTable, byU32) + dictDelta;
@@ -1359,7 +1359,7 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                 U32 const ctxIndex = ((usedTable && (prevIndex < startIndex)) ? startIndex : prevIndex) + 1;
                 int const inDict = (dictDirective == usingExtDict || dictDirective == usingDictCtx) && (ctxIndex < startIndex);
                 if ( ((dictIssue==dictSmall) ? (ctxIndex >= prefixIdxLimit) : 1)
-                  && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (ctxIndex+LZ4_DISTANCE_MAX >= current))
+                  && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (ctxIndex+LZ4_DISTANCE_MAX >= curIndex))
                   && (!inDict || (ctxIndex + 8 <= startIndex))   /* the 8 compared bytes are within the dictionary */
                   && LZ4_match8(inDict ? dictBase + (ctxIndex - dictDelta) : base + ctxIndex, ip) ) {
                     matchIndex = ctxIndex;
@@ -1369,7 +1369,7 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                         matchIndex = LZ4_getIndexOnHash(h, dictCtx->hashTable, byU32) + dictDelta;
                 }
             }
-            assert(matchIndex < current);
+            assert(matchIndex < curIndex);
             if (dictDirective == usingExtDict) {   /* select without branch */
                 ptrdiff_t const relIdx = (ptrdiff_t)matchIndex - (ptrdiff_t)startIndex;   /* < 0 : within dictionary */
                 match = ((relIdx < 0) ? dictEnd : (const BYTE*)source) + relIdx;
@@ -1381,14 +1381,14 @@ LZ4_FORCE_INLINE int LZ4_compress_generic_validated(
                 if (dictDirective == usingDictCtx)
                     lowLimit = (const BYTE*)source;   /* required for match length counter */
             }
-            LZ4_putIndexOnHash(current, h, cctx->hashTable, tableType);
-            assert(matchIndex < current);
+            LZ4_putIndexOnHash(curIndex, h, cctx->hashTable, tableType);
+            assert(matchIndex < curIndex);
             if ( ((dictIssue==dictSmall) ? (matchIndex >= prefixIdxLimit) : 1)
-              && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (matchIndex+LZ4_DISTANCE_MAX >= current))
+              && (((tableType==byU16) && (LZ4_DISTANCE_MAX == LZ4_DISTANCE_ABSOLUTE_MAX)) ? 1 : (matchIndex+LZ4_DISTANCE_MAX >= curIndex))
               && (LZ4_read32(match) == LZ4_read32(ip)) ) {
                 token=op++;
                 *token=0;
-                if (maybe_extMem) offset = current - matchIndex;
+                if (maybe_extMem) offset = curIndex - matchIndex;
                 if (dictDirective == usingExtDict)
                     lowLimit = (matchIndex < startIndex) ? dictionary : (const BYTE*)source;   /* required for match length counter */
                 DEBUGLOG(6, "seq.start:%i, literals=%u, match.start:%i",

-- 
2.34.1


