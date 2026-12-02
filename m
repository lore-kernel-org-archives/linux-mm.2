Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2756A60A381C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jzLcIgJC
Received: by kanga.kvack.org (Postfix)
	id 38E2B6B061C; Wed,  2 Dec 2026 12:33:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33D8F6B0646; Wed,  2 Dec 2026 12:33:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 205556B0647; Wed,  2 Dec 2026 12:33:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DB0D66B061C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:33:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5BEE81C3B34
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:55 +0000 (UTC)
X-FDA: 85499740830.26.DF81B1A
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0859980007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:33:52 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=jzLcIgJC;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf02.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232833;
	b=vdH2DW0nLT9kJkqH+yOwxcopyBPihHu5CZ/CGhsFVIkNKM3EazMLz5V0g0x11lRae7eEz0
	8oR4M62qhNT6ftIxh8WaFJxOF4PcQKkg8GESnPdHopU6rn59lldwbUjmV+ucXPjXoOA07B
	x1+0jdM62U9SQ058K+s3BpmJhJbTVVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=;
	b=lmtHjSfz8Y7KMOMDd62JFlR/wpdOkhQfzAsKNmAi/zGiNVBhkRPSRQuq12N70ycyuJjeFf
	+5Et/ovqVkB7rCtZOn3tadd/bVDeRfggRH611MZ8TH+Bks3zXsyrq0Yr5v0KiSBygm9PP+
	WDSqvxjMCZVxrF5oD5Omy09bwu9F3/E=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=jzLcIgJC;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf02.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173351euoutp024449c7706f2b91a2da34722dacdac982~tgD5DhVQ90843908439euoutp02Y;
	Wed,  2 Dec 2026 17:33:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202173351euoutp024449c7706f2b91a2da34722dacdac982~tgD5DhVQ90843908439euoutp02Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232831;
	bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=jzLcIgJCU9Q3tj89cwW+QcVnw8nJics+yuHgLQLN7tnLoc0Rej6Jg87/nzvB96tjH
	 rwGv3pX5/4m+X/bXlKjzN1cflVTOi1wu033Wi6SNWri3awGZAxWJuF/6KtKIFCmddP
	 /oU4cjC1gL2rbnPyzf+ZsS251edf0togsHXpCWmg=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173350eucas1p2b748891d4947bd4c498b701c4357849b~tgD4p3GJ_2481824818eucas1p2D;
	Wed,  2 Dec 2026 17:33:50 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173348eusmtip2c4160bcb2e07188be9e252753ba7d49b~tgD2uxjIt1047710477eusmtip2I;
	Wed,  2 Dec 2026 17:33:48 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:47 +0100
Subject: [PATCH v3 03/18] lib/lz4: add lz4hc_mem_compress()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-3-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=PDzWkBBf/CQntYJF/7UmGMbfELNBowzXmOENrrai9rw=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU+WTPduFjthWjEf8apt79U973KsT7zbvqrORui5
	+uXWJwR6yhlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATqdZi+GepGfkn7/jP/K9O
	Bu7voj7OPPVZx3Z/r5JJcbBl7f72sGmMDIf/yP74l3brm4WgwNFH53491dAM1Q/Z8c9fTSCh4qB
	xIDsA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b
X-EPHeader: CA
X-CMS-RootMailID: 20261202173350eucas1p2b748891d4947bd4c498b701c4357849b
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173350eucas1p2b748891d4947bd4c498b701c4357849b@eucas1p2.samsung.com>
X-Rspam-User:
X-Stat-Signature: jsb61y365spti6ocgs5sqj7n5hc1foox
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0859980007
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796232832-209970
X-HE-Meta: U2FsdGVkX1/FK/853fLNYkvjAnfZva+7XRxBus4mu1bbJZw+XYHVWlomkkHG2F+3HYMEGzfYdxO81hNVO7gbF2ICd63eOjb4MDTnWY9zetiu967eKyz7BXMfKi9Ccc3XZ4TqDW6Z2pBSfz8Qdiun2UOAR+8la9NELTwZF5NwtExBLr0UB8GGmpE58IRkZ/pieMem2NVie2IeMr41RITN8r1Ki1YgA0/gkrEQc/IP1eHsu6izsZnBSa4hJIp4xsM2DahvtR2XsFNFMN/NxAkHx/sV7ioEpOXp1Kp3iOeB+dWlKBx32aYewFEUwr+T0hFkvf6T/FkSEpuTBvVNg/PvOpPi6pKnX2bG8Uy8W1IkKFAEvnkNlnlWANFqVH0ePm6PYn6wAYCSnZyvuG/ppErRLgOSGvso7VPOz3CjL9RxVY6Lt1FPxep99pYHEu9aMpmgoFM8viqmSaWQM48iDZPSWIP4QEIRRCqjGqrphipNGTcbMPy7MJ3xm79E2GxvsOFMZDQzf1McWGxoQBXo3NdCXytGo155vtxRB80/6BZrVh69VsFouhCuHlVpqxB3cs7hrIBaFEQXKObiHTWMubPK2+eHg7dmhIQzgn05Lw/jxo0RkwEeOF0aSvVAS3UAf0WzMLuPDFl2BPqGCwBomvTPTcU8OxLlBOmioFGGjx597RzdJNTuT6AiM+6sdDO5vuAIkjmwiXHUiSqUzb69ejyeZsZPy7uHb+9kDf+0cdnbU8qtZIoL/pv9sy376PbJty3PxQqzZZWXoyxjnMpFDKtMtTUga6hFYkqQ4xmTebTKB/KiYmQN6KC8Gxi1ZSkoZaOUIN1uy/gQe35FzJJ59hdSk0PpFhvkkwZ4071eKGaXc9jZcw2IgStsfPIyky0MiuH3Nw9bsOqnnUJf6isp/wILx4zWe2l52s8OuwlxIm/w+PzLCMxCKrfQZV73nIZUzYgmJt/aN6adklOG0cs4e3G
 N30L6y7x
 VDdUYS0aEJ7PYf+hSiqdg+U/31UCaDq9OkrzjSmlMphr7qsJ2zeB1IxZ5/hFCVDBpUsG/MMdM8KfoKlWZnmLdKOQRf9z8ovdZXfCBajosYGScDhS+spc5UPL1MLwbHahHsjZD99IoR965hkE41B2jpxlHASTYgC/vHhbtAKSKWvepu4rO4eZ4eMJT1ss14bLppF9DhaJBehneTv9oBeCCInWKOmHsWasRzOPNDKWtt5xbsKKhceTcwhLrO06Y2iMua63jJPzVpdFzH0M2hznXU95YOBJ0jEDllEeEKNuY5MOM+PfpZph14d4elD6W+9YYBOlPcN5j/+w67oL6t6s51A86WH1zrVo/H50tBHCYrebLKu3llPGxTi35eA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LZ4HC states are LZ4HC_MEM_COMPRESS bytes at every level. That stops
being true when the vendored compressor comes in later in this series:
upstream's levels 10 and up use an optimal parser whose ~64K workspace
follows the state, so a state for those levels is larger.

Add lz4hc_mem_compress(), which gives the size of a state for a
compression level, so that zram and f2fs can size theirs by it before
the switch. It returns LZ4HC_MEM_COMPRESS at every level for now.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 include/linux/lz4.h | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/include/linux/lz4.h b/include/linux/lz4.h
index 0df69e2b1ad523c291e3a96ab5595df9239f7252..156f493c4a2ca5eb689d9beaf6d25611dd4e9c83 100644
--- a/include/linux/lz4.h
+++ b/include/linux/lz4.h
@@ -156,6 +156,19 @@ typedef union {
 #define LZ4_MEM_COMPRESS	LZ4_STREAMSIZE
 #define LZ4HC_MEM_COMPRESS	LZ4_STREAMHCSIZE
 
+/**
+ * lz4hc_mem_compress() - size of an LZ4HC state for a compression level
+ * @compressionLevel: the level the state is used at
+ *
+ * Return: the size to allocate for the @wrkmem of LZ4_compress_HC() and
+ *	for a stream passed to LZ4_resetStreamHC() at @compressionLevel.
+ *	It is LZ4HC_MEM_COMPRESS at every level for now.
+ */
+static inline size_t lz4hc_mem_compress(int compressionLevel)
+{
+	return LZ4HC_MEM_COMPRESS;
+}
+
 /*-************************************************************************
  *	Compression Functions
  **************************************************************************/
@@ -314,7 +327,7 @@ int LZ4_decompress_safe_partial(const char *source, char *dest,
  *	value between 1 and LZ4HC_MAX_CLEVEL will work.
  *	Values >LZ4HC_MAX_CLEVEL behave the same as 16.
  * @wrkmem: address of the working memory.
- *	This requires 'wrkmem' of size LZ4HC_MEM_COMPRESS.
+ *	This requires 'wrkmem' of size lz4hc_mem_compress(compressionLevel).
  *
  * Compress data from 'src' into 'dst', using the more powerful
  * but slower "HC" algorithm. Compression is guaranteed to succeed if
@@ -327,7 +340,8 @@ int LZ4_compress_HC(const char *src, char *dst, int srcSize, int dstCapacity,
 
 /**
  * LZ4_resetStreamHC() - Init an allocated 'LZ4_streamHC_t' structure
- * @streamHCPtr: pointer to the 'LZ4_streamHC_t' structure
+ * @streamHCPtr: pointer to the 'LZ4_streamHC_t' structure, of
+ *	lz4hc_mem_compress(compressionLevel) bytes
  * @compressionLevel: Recommended values are between 4 and 9, although any
  *	value between 1 and LZ4HC_MAX_CLEVEL will work.
  *	Values >LZ4HC_MAX_CLEVEL behave the same as 16.

-- 
2.34.1


