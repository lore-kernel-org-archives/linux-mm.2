Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D041360A2634
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=F2OuAaAQ
Received: by kanga.kvack.org (Postfix)
	id 731DE6B0975; Thu, 10 Dec 2026 16:04:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BBA56B0976; Thu, 10 Dec 2026 16:04:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D0BE6B0977; Thu, 10 Dec 2026 16:04:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1CC426B0975
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:04:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7CEA0C0872
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:53 +0000 (UTC)
X-FDA: 85529302866.03.099F9EC
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf31.hostedemail.com (Postfix) with ESMTP id 354EA2000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:51 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=F2OuAaAQ;
	spf=pass (imf31.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936691;
	b=Q4pG05jR2zcQ2aBOVHih2ijovT2N5H4V6j1/8+lMToroOH201c+xMNw9UVcKn7+84DGMIQ
	P/Ug1NFQNMD1CD6Os7sA9kdhePGUrcR+lCzIusMYBDABVIiRJ8MLrgW4iqGk2ir0RiTGql
	U2WnjzEiT/mItZAyHuS0x+x5rA6kjFw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ufoQSZ+GwSDjS7OOOPh3V5iC0P04A0ahCC9l9jPcP0Y=;
	b=Xzgjfu7YgWezmpdXXSjtHMswyrvELadhTLXsoN16QcECaQ67HLlItYLQTyBJHe/kE6s4kQ
	khXwJY9bpylGW6081LxnvXoCI77CM4N6HKOtZd/UPtnInu8NWbwDQek58KxChUy6D9xmGx
	39AMcQRQXrJgUHRmcPsIoExg6ttS97Q=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=F2OuAaAQ;
	spf=pass (imf31.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210449euoutp02642c9779ac2179348889386025152caf~wAGYeCPtY0166201662euoutp02R;
	Thu, 10 Dec 2026 21:04:49 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210449euoutp02642c9779ac2179348889386025152caf~wAGYeCPtY0166201662euoutp02R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936689;
	bh=ufoQSZ+GwSDjS7OOOPh3V5iC0P04A0ahCC9l9jPcP0Y=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=F2OuAaAQM+2BUchX0YX5B3oCECdXlsueWJLLRNj9zHPOQC3BkiV0Si+2rWuPHRYBc
	 uf6sv4Fj8mVvq1fbm9qdZSp/I+5A9VGrpeeueICF2hZKvPEpcdBRFth4eWlnDNJAhm
	 4Yua5miCozcOlE0qBVf9CKbsCTZD36GogEoUALBs=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356~wAGX_MNf22378023780eucas1p1o;
	Thu, 10 Dec 2026 21:04:49 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210447eusmtip26eec674926025d9ee8a3d9e1e57ca981~wAGWDiyRm2762327623eusmtip2U;
	Thu, 10 Dec 2026 21:04:47 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:31 +0100
Subject: [PATCH v4 07/18] lib/lz4: take upstream's larger in-place
 decompression margin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-7-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2589;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=F+5TpG9PxoebTHieKHNU7UdB29zuT3uMzKg8gi6aHSc=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC98PsNR99S072We52frKv3N+HlzyKa14y7HD+1nTv
	1x7/MimuqOUhUGMg0FWTJHl7MZoI8l/DE/Ljz/+BTOHlQlkCAMXpwBMhOc6w18hxxuBxl2MmgGJ
	f/5zl5pZbNb+d6YnoLXg7sZPG906Cqcx/C8ymSdlWubAqJooq/Y0plbwxu3n+4/5Jsv+vfj4v+Q
	+dnYA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356
X-EPHeader: CA
X-CMS-RootMailID: 20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210449eucas1p178da160be7d4eba7a811b0d006cc5356@eucas1p1.samsung.com>
X-Stat-Signature: 8q3bujqy3rkqzyrdekzuu16z1ypotwmi
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 354EA2000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796936691-100552
X-HE-Meta: U2FsdGVkX186DIwXKBb3P0CWpr9oHnqDMFIAuNOM20On7C7MNWgP96XvxXsemtnIQT6BzSsBykCJcEc4PSvIrFU0n8QJmt7jHRbwoIrqGReX2zOn1OrtREDOHhXXTYJ6wPviDSUEH7ogWhWM1X4E/PZkOgU4x1+243xHqOh9zbAT3KZQnkjUBidhLVwHQCHQYKLEtiJsqzhzTKyiXwlVfjccpiXtGj/veC6bs4VYy3HblM/MdwksbBP/TjToXBU/DKC7j/yXK6cAZmoo83VYuAh+tPMD0u5pbtPPmXer/08P3xxirh0ePAyRxcqc6OoZEKsNNSNHKcn3LO/acCYNNyQD9Yboip8ws3VtgpYFPmkCVjBvuzXLokJXHE5KTR6ToYmA/At+dWUwUSHod88B0VP8m9uO++y00CHXAYh4G53UTrljGTw731bm1WJaFD+swF/hKDIhd6ynmQrQ5zYJluG69BEzHfU67ZgxaOUqcPPPXt4Sj+aWgfGc+s8oRvcfgO6GDbhvUtBqTas95x4wkHQG5aOzk5OWPcAG5JP6qWVQaVH0GJ+f7BeamcM/pTwmbimTOkxwUWUJLO7jU7e1AU5XZtT1/IEa6WIV+fbxfrtmqj+5ylP5rAUTGOkCAnxG+P+iBNa5eW7aXJBMlSqvtUQMfHe92nrH26OUeo3TWCdZcMGS8UowqBNbRw4Jhg1bsAHT6E/P0HLiGf8wI+AthyRzMOyYYgxjrYGKiUd2fL9HspVQTvq3d8FR+YvXzfUVx6vwzJhTKpDFsicnklzMwUxPmzraU9STnH+hR3pCWUXXzbQMkFtUJUzETvItW/RwvTqlzVlOQ2pAOfTWR9PVVS3wb1uD4RHfxSAQMDKrdjmc8LvZ3o4NsLdpiCvCCY5FHEjpanW0v4ipSL6k1rFOyYpfqzmN42z8H6AD7lpw2DUYbxHTZ3iZfbFrAFWlmwcFGi1/qbVpWUd8EXFq4yt
 M8WbMzlx
 y9LyYYrtNopqBDBROYbrgptmdy6COjnUVv9iE4LeNJ5Wr+H+M+aLQtkbaVLtfd4EfVnKIQ2m6dHT83463k1bnuK6bo7WDCrtmbvZzEDkfffi+sl9zrq588qDj92oVY+J/UkDWi9riKAyP0zjQuti0opC3A24msKswkbEY+ALPS+ol91lTto/flLWc0B0snQmLbNgjXMh/I/AQ4bS0Jpz1bsa5aaj7YSbAXppi80ZfiKpdaQ9XBRt1gZriVLvbmQGkx3rSQFufoDvGPCOGjQredOOW54Y+F25Jcx91HjmnbrxYuRoGQaWHinvK7HqfeEwhn1JV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs decompresses a pcluster in place when the slack after the output
is at least LZ4_DECOMPRESS_INPLACE_MARGIN(compressed size). v1.11.1
defines it as (compressedSize >> 8) + 32, but its fast decode loop, on
by default for x86, arm64 and ppc64 (and riscv64 with fast misaligned
access), copies matches in 64-byte steps since v1.11.0 and can
overwrite input it has not read yet: of 172410 valid streams laid out
as erofs does at exactly that margin, 3660 fail to decode, none with
the fork. Images mkfs.erofs built did not hit this, but nothing in the
format rules it out.

Upstream has since raised the margin to (compressedSize >> 8) + 65, the
exact bound for its 64-byte copies, which takes a 4K pcluster's margin
from 48 to 81 bytes. Take that change: upstream commit 3d5c81017890
("lz4: in-place decompression : enlarge LZ4_DECOMPRESS_INPLACE_MARGIN()"),
lz4 PR #2104 by Yann Collet, on upstream's dev branch after v1.11.1,
applied to upstream/lz4.h unmodified; its NEWS entry and unit test are
left out. Nothing builds upstream/ yet. The next re-sync to a release
that has the change replaces this patch.

Link: https://github.com/lz4/lz4/pull/2104
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 lib/lz4/upstream/lz4.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/lz4/upstream/lz4.h b/lib/lz4/upstream/lz4.h
index e69ae5627dcee63f71c0a4e42c4c8c58f337426c..1aceecf63030d2102c669856a0e5d3aeb5e3b968 100644
--- a/lib/lz4/upstream/lz4.h
+++ b/lib/lz4/upstream/lz4.h
@@ -684,7 +684,9 @@ int LZ4_compress_destSize_extState(void* state, const char* src, char* dst, int*
  * so it's possible to reduce memory requirements by playing with them.
  */
 
-#define LZ4_DECOMPRESS_INPLACE_MARGIN(compressedSize)          (((compressedSize) >> 8) + 32)
+/* The distance between input and output shrinks by the expansion of incompressible data, up to (compressedSize >> 8) + 2 bytes,
+ * and must stay larger than the 63 bytes the decoder can write beyond a copy : margin = (compressedSize >> 8) + 2 + 63 (+32 up to v1.11.1) */
+#define LZ4_DECOMPRESS_INPLACE_MARGIN(compressedSize)          (((compressedSize) >> 8) + 65)
 #define LZ4_DECOMPRESS_INPLACE_BUFFER_SIZE(decompressedSize)   ((decompressedSize) + LZ4_DECOMPRESS_INPLACE_MARGIN(decompressedSize))  /**< note: presumes that compressedSize < decompressedSize. note2: margin is overestimated a bit, since it could use compressedSize instead */
 
 #ifndef LZ4_DISTANCE_MAX   /* history window size; can be user-defined at compile time */

-- 
2.34.1


