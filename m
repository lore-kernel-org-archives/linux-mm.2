Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65F6E606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=cheiv3Jm
Received: by kanga.kvack.org (Postfix)
	id D9AD36B097A; Thu, 10 Dec 2026 16:05:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D724E6B097D; Thu, 10 Dec 2026 16:05:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C87F06B097E; Thu, 10 Dec 2026 16:05:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 813516B097A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:05:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0B44614082A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:00 +0000 (UTC)
X-FDA: 85529303160.09.08F1CA4
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf27.hostedemail.com (Postfix) with ESMTP id CDACA40016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=cheiv3Jm;
	spf=pass (imf27.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936698;
	b=Cw7fQwIIWCAIP7zgbsaAEpuwRxRQoPfTvzcuzK7m04wKLROMW59BXoIX9CdvMGrQ/njJSC
	4Gdp/4XH3NrZYxDpghTLHxF5yp8pwY1I5DCyq23J7dn+gD4nbM4OwRABgOF5k7h9b8jcTI
	BqzP+Iz4Zp2Kn4FbIDehbnW0UBEW6ww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ji2f7mXhJce6VQx4l/+u0sfZ4jPQZQUmFtUd+8Xuu5I=;
	b=b286tCRR8OLSZezbbIasB7tc/SJCSySJLrzgsnzNY/DLslOazgBmRbShMtfSKUtqHpwq3j
	hl7cHObuVxtDWooA73fNB0Zs/pM4WY/pVByyOLLPy80EjojkRztYWJ40Qzl0JagtoKSLpZ
	R7aQobTYu3oz7IpcVDgFzMx6RhWx/SA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=cheiv3Jm;
	spf=pass (imf27.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210456euoutp02fe4ba84b1ef24bc0641b025d09890bb6~wAGe3YRPY2429824298euoutp02T;
	Thu, 10 Dec 2026 21:04:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210456euoutp02fe4ba84b1ef24bc0641b025d09890bb6~wAGe3YRPY2429824298euoutp02T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936696;
	bh=Ji2f7mXhJce6VQx4l/+u0sfZ4jPQZQUmFtUd+8Xuu5I=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=cheiv3Jm7ar2Exto6Fiqus10fuMqPjO2ukVIhIJ1SzBtbutKri7fyey6tqaPxoP45
	 OqjTAEsa5NO/MJ42DlHXQoMg3pQaGMJ4QlN9pTdtaUD/UJKkFEStEnK3Z5bFlsW8FB
	 ncAQnYjkj43IRLWFLzPjyMg/+0N60LI6DqGOZacI=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210455eucas1p286f8018298a956a68080c274f2adfe5a~wAGd4d9o50090600906eucas1p2q;
	Thu, 10 Dec 2026 21:04:55 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210453eusmtip2da69ea73fe1119117aca79599a3ea8d0~wAGcAio5C0680006800eusmtip2G;
	Thu, 10 Dec 2026 21:04:53 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:34 +0100
Subject: [PATCH v4 10/18] lib/lz4: take upstream's lz4hc hash chain search
 without a dictionary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-10-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5922;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=h9Q0UfWStI8w4zApiMGZp4EWVI68SOx7KQ+lby9ElM4=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC993TPgiYm54rqfG6SlTy0eZcN5bl3Wrl74T0/GJm
	q2vVDuzo5SFQYyDQVZMkeXsxmgjyX8MT8uPP/4FM4eVCWQIAxenAEzE5AwjQ69JQkNt5KJp8ib7
	frJZLJXN4r+yYeZVJh/G75vtjU85TGdkmMEbUz9r0xz1LwEab9epl/PU3FVy03yS8sDaXXb52TB
	TbgA=
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a
X-EPHeader: CA
X-CMS-RootMailID: 20261210210455eucas1p286f8018298a956a68080c274f2adfe5a
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210455eucas1p286f8018298a956a68080c274f2adfe5a@eucas1p2.samsung.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CDACA40016
X-Rspam-User:
X-Stat-Signature: hb71isibstxxq5beod5besdermzfz9j4
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796936697-509419
X-HE-Meta: U2FsdGVkX19VutOkGKL9wYhd6cBQFtYGEPdv82riNDsHSKtMLqQMUbtDL7l5ZfokljJMlxc/BEzVt9ssFs9n91o/bwnWww6kGIIGTFEpWQKwzEqYDBTUUYwX/dYrSa31OPqjYyhCvSN4NEVQgBhI+Lz8R1CmOfTrdjp04doFGlmLLls5E1BGaaYQYWeoOqssB6fJmJDYhwn8yDunY2kg29Ta40KH/p/1sepu7vS1f0Ywo2o6lPffbo6LTPP0zdnfx9UzvvV29Y1OVQjIgA+7Jalr43xHm5UmiCeyf55GqApXiH/In0FVxR/auRrPbbUIwU/SFBbrCDWtToawd55h0dTBljdwaOaWmuVD9R/9HyL0uIZT6V8hktIxsUCfQNjjVQdmjonvIA78SDJqSNK6ugO3MTcRzBEQsSBK7J7/Hv2+n+OE4fhVNiGDlv9w6tJX/bQ96wpZSXIPYtxJT3tVZ045AkyjfH+d/VznYXg1dfp0K/yGYnNR9N8CpDf46tO3+05nzOzmZHhHH7WMPzTfOHgGdqD/39RTDqGylF9hcQ6Hbedda4gtAS/Vnpr/dNNv4WdBHU+BN+mq6ugvzpw92mNhOV8RjYUMxK9MfwZ+hl+7whDtrBAi7aXMeKXbEVkvnqhFLFeWdlo558TuA3i+EaZ5ArwN3NL8hQGg0N/pXcJJX03z3A7Axij66OVYzqq4NBkAEKe78Z7IF6g7vnAU/sD8lhyyisJp1FSvRvKFB5YYfBHb+sDqpLbP+soYBoAnblUJKLX4TSCqGvgIs2xsVGkFyPrTvSmqMMnLGSbeZLMaDBbHuHOnc9jR8IkolmuGIu+Bkqzjwzs0cSkhQrlW6N9ILhPCRQh3Oe4rRZM1fpXdIUR4/dKGOkZ7a4iPrObKJfVDFWuxR1Vc5PUmEaIftrH8jNc8v770Krwqs0W9Vc0Do5tM3hZ7Yf33zjyiE3nNQgch/EaKt3PV0fjiqfY
 RStpOCQH
 lZXlNsy1XBtJGrLafWmTrB6cYmDNmgPxOMaVwVYrjrnqHH0xF3Nd8GYWTCCxXDOKd+NEr6/p88jYqgtBsZoj+gZSISaJA7gHJgxy4i3p9TbdE4l1KOy8HAjaG5mJmkEyyt9Xf06A/7FN4TNsJiSXXoC6E6p//1Sl+BBqV0m5W5hXbX7BXNnV7xBD3kE2DTx0hIMC2e7c5t/pKYVLNJb17aKmRy8Bq6/vRV/f3VIZb4FsefuHNYZFiZznbUcI3zK3+JcrFFUpT2J70V9fyLJ8pM6ZevBGtLqFeIdGCHFgcmsgBrLLejDF6+izen7MpQSKCbSZX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In v1.11.1 the hash chain loop of LZ4HC_InsertAndGetWiderMatch() tests
for an external dictionary on every candidate, even when none is
loaded, and keeps more values live than x86_64 has general-purpose
registers.

Take upstream commit 8ea12870852f ("lz4hc: speed up the hash chain
search without a dictionary"), lz4 PR #2235 by Yann Collet, based on my
PR #2216, on upstream's dev branch after v1.11.1, applied to
upstream/lz4hc.c unmodified; its NEWS entry is left out. Input without
a dictionary gets its own copy of the search, which has no external
dictionary branch and checks the maximum match length on pointers it
already holds. Output is unchanged. Nothing builds upstream/ yet. The
next re-sync to a release that has the change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2235
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4hc.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/lib/lz4/upstream/lz4hc.c b/lib/lz4/upstream/lz4hc.c
index 647fa752cbf8ecf838c0808759f7c08e8bdf2b61..8ab9d37a8ff35e41aeecc76e30b970b11aa0abff 100644
--- a/lib/lz4/upstream/lz4hc.c
+++ b/lib/lz4/upstream/lz4hc.c
@@ -75,7 +75,9 @@
 
 
 /*===   Enums   ===*/
-typedef enum { noDictCtx, usingDictCtxHc } dictCtx_directive;
+/* noExtDictHc : no dictCtx, and no external dictionary either (lowLimit == dictLimit) :
+ * every candidate is within the prefix, so the match search leaves out the external dictionary code. */
+typedef enum { noDictCtx, usingDictCtxHc, noExtDictHc } dictCtx_directive;
 
 
 /*===   Constants   ===*/
@@ -1094,15 +1096,19 @@ LZ4HC_InsertAndGetWiderMatch (
                 ipIndex, matchIndex, lowestMatchIndex);
 
     /* Candidates only replace the current match if strictly longer,
-     * so stopping once @longest reaches @maxLength doesn't change the result. */
-    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0) && (longest<maxLength)) {
+     * so stopping once @longest reaches @maxLength doesn't change the result.
+     * Without an external dictionary, the same test on pointers keeps one variable less
+     * live in the hash chain search. */
+    while ((matchIndex>=lowestMatchIndex) && (nbAttempts>0)
+        && (dict == noExtDictHc ? iLowLimit + longest < iHighLimit : longest < maxLength)) {
         int matchLength=0;
         nbAttempts--;
         assert(matchIndex < ipIndex);
+        assert(dict != noExtDictHc || matchIndex >= prefixIdx);
         if (favorDecSpeed && (ipIndex - matchIndex < 8)) {
             /* do nothing:
              * favorDecSpeed intentionally skips matches with offset < 8 */
-        } else if (matchIndex >= prefixIdx) {   /* within current Prefix */
+        } else if (dict == noExtDictHc || matchIndex >= prefixIdx) {   /* within current Prefix */
             const BYTE* const matchPtr = prefixPtr + (matchIndex - prefixIdx);
             assert(matchPtr < ip);
             assert(longest >= 1);
@@ -1118,7 +1124,7 @@ LZ4HC_InsertAndGetWiderMatch (
                         DEBUGLOG(7, "Found match of len=%i within prefix, offset=%i, back=%i", longest, offset, -back);
                         HEX_CMP(7, ip + back, ip + back - offset, (size_t)matchLength);
             }   }   }
-        } else {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
+        } else if (dict != noExtDictHc) {   /* lowestMatchIndex <= matchIndex < dictLimit : within Ext Dict */
             const BYTE* const matchPtr = dictStart + (matchIndex - dictIdx);
             assert(matchIndex >= dictIdx);
             if ( likely(matchIndex <= prefixIdx - 4)
@@ -1491,15 +1497,26 @@ LZ4HC_compress_generic_internal (
                                 src, dst, srcSizePtr, dstCapacity,
                                 limit, dict);
         } else if (cParam.strat == lz4hc) {
-            /* 2 instances : levels 3-8 without pattern analysis, level 9 with it */
-            if (cParam.nbSearches > 128)
-                result = LZ4HC_compress_hashChain(ctx,
-                                src, dst, srcSizePtr, dstCapacity,
-                                cParam.nbSearches, limit, dict, pa_longRuns);
-            else
-                result = LZ4HC_compress_hashChain(ctx,
-                                src, dst, srcSizePtr, dstCapacity,
-                                cParam.nbSearches, limit, dict, pa_off);
+            /* 4 instances : {without, with} external dictionary x {levels 3-8 without pattern analysis, level 9 with it} */
+            if (dict == noDictCtx && ctx->lowLimit == ctx->dictLimit) {
+                if (cParam.nbSearches > 128)
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, noExtDictHc, pa_longRuns);
+                else
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, noExtDictHc, pa_off);
+            } else {
+                if (cParam.nbSearches > 128)
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, dict, pa_longRuns);
+                else
+                    result = LZ4HC_compress_hashChain(ctx,
+                                    src, dst, srcSizePtr, dstCapacity,
+                                    cParam.nbSearches, limit, dict, pa_off);
+            }
         } else {
             assert(cParam.strat == lz4opt);
             /* level 10 : pattern analysis only for long runs, like level 9 ;

-- 
2.34.1


