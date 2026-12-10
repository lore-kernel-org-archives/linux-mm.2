Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43DF260A261B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=AkpSUJlg
Received: by kanga.kvack.org (Postfix)
	id 9F0416B096D; Thu, 10 Dec 2026 16:04:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A1346B0970; Thu, 10 Dec 2026 16:04:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BE196B096D; Thu, 10 Dec 2026 16:04:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4D9546B096D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:04:46 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 777DEA016A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:45 +0000 (UTC)
X-FDA: 85529302530.16.F518D64
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf20.hostedemail.com (Postfix) with ESMTP id 13E8D1C0003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:04:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=AkpSUJlg;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf20.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936683;
	b=1bHsJWwdI7NEDz38ztByZ7TAcOafGqQ8J71as/jNqzr04AAJJh9VhKciTN4QkRQLn2h8Ba
	yhKmZ4EmkWNTwZd/O+JKO8n1t7coP8UWZwLI7HOxSI4bVypUneDj9Q7bpNdPPMahbaDbCC
	AA2EbQmaNJ48G8y6TlfZy8zUS86JeIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=;
	b=jf20lxMZcoxFcRw8nXz9/EIaPD5kv5TW19jRaTRA4aWzmZ2yQxOhxOdLEHl2iP35DWDfC6
	w3jkAjpCjsE8KE/kaGQUv7b7cJWpjcHw3W5x01SNalujOrvd+MyifDSAwk9JTypK3cOmyg
	2Qqr70Ff+GIhydWD6y9MVImgZJ3zfYo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=AkpSUJlg;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf20.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210441euoutp01aecb73d6cb6e12dca4fcd9f4b4e08ea4~wAGQ_mNEt0172801728euoutp01X;
	Thu, 10 Dec 2026 21:04:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210441euoutp01aecb73d6cb6e12dca4fcd9f4b4e08ea4~wAGQ_mNEt0172801728euoutp01X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936681;
	bh=N3uT4wkHffmiom9fGO39eOFaKf1JC1H4L0GhUkzSStA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=AkpSUJlgmlbhiJMu7VWbVChFYV00uOzTpwUeaNKUFYFga5qkuAZBIp4EjSWaija1E
	 1a8osMlL3b9fyEunvt1hZkJbfKJ4WSswR6RJDP4pFgrl+yNcruOZX2VAr6rYEj7js3
	 Y2T/i/WqVTJRmdQlYKmXqGDY00byBUVL1XZNh9ZA=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210440eucas1p2753793eea78b81d84bdbf404e59e316b~wAGP8LzDR1766817668eucas1p2T;
	Thu, 10 Dec 2026 21:04:40 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210438eusmtip22c32528a8678da38fe5533686bc852df~wAGOBlABg2245122451eusmtip2j;
	Thu, 10 Dec 2026 21:04:38 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:27 +0100
Subject: [PATCH v4 03/18] lib/lz4: add lz4hc_mem_compress()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-3-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=PDzWkBBf/CQntYJF/7UmGMbfELNBowzXmOENrrai9rw=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC9/Xbai/JPvn5K5sJ+bAYybn7IpOXFh3KHe55na+d
	6z/s9cs7ChlYRDjYJAVU2Q5uzHaSPIfw9Py449/wcxhZQIZwsDFKQATORPIyHAwobatfnOuvJZ/
	RVzno+fiCss5FG1qdp7mNmk7wbW+axLDP50z/8Q/S6fGSkyu+ZPGv+Bmdk6z1szP61bL3vax7D2
	3jhkA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210440eucas1p2753793eea78b81d84bdbf404e59e316b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210440eucas1p2753793eea78b81d84bdbf404e59e316b
X-EPHeader: CA
X-CMS-RootMailID: 20261210210440eucas1p2753793eea78b81d84bdbf404e59e316b
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210440eucas1p2753793eea78b81d84bdbf404e59e316b@eucas1p2.samsung.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 13E8D1C0003
X-Stat-Signature: hgugcugorc6intcdakyyezxn9fai4cwx
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796936682-427572
X-HE-Meta: U2FsdGVkX1+DnQ5SYKUZxf1M9bYJ1DwjD8OLKdfZEkMV8/naS3moIsOtvoz2A1TSfhX5hDmDSN01V0F5xDnv7Qb35BDDLenlNLFL3knPP7U5ZwPkfTrU/nCV/kFsfGaWJ8dS9vsdpHKkILl9MC6nm3QYUoCY9yTENRPO7sGARksLa1pISz1GnKKS3Q/nxoNEQUHHBFU3xj+vtJopg9h4qveuX/u4ZGO6c5u/OXeBUPu9kPLDIdF7UCKPFA+g4xviOfMdb0ovleNuJozEz2pCHj0cfwMy6e2jDjHibhrr0cFOA+LVJ8SN1uTMblA5tEBm/rGF9uviMnTHeao9ZmLFQzpAC44l+bC5YKrSk5ovlGou6hbXqDu2YMbIbdLJgXTSlOdq5p2geNr1AAxq3+oiFbb8qVmz2Pq9hms+4Bw+LEO6KCuL7MH1fQ1FCrv1jVLt61gPIvyBHbQjA42nd8TvHbG+z/rF4jZmS9qIwmznLShvcvopUbP3Nc8Y/Pf7VGU1C8azS4R/W6YECruT6qRq4n+Io7qgEV+vP8vncYZwXB+cadxqG8M3xIADH+UqkwwP5VfF18LOoHrr0wKpn6i3WS6Jgfw3U7Y1K04bLscijXsPJgO9i3CkX8IO5Mey6PbepJ+TnFiYhm+Ak2r4DX/93u3NZLwSQopsO+M9DxOwh6qmbYR7uioAKyurYirJyhr3kIC5HONec9IKGwM+kmM0khAYg5mYPg5dfPY5OUarGGlMMyMKfLroVWcV3RKzpsRxdobWLY8k6sHFDSF7MAlwekaLHyo363Q/+fT1KU72bFytAzVXjdY9QB/rMoT4hXrlKcRpqPuYdC8jq55BcEgsvqDijmjqdDdx08TJpR6ti5lOqXW8Y6z/LkSCBTtNuLv7iK9+FZLZT2VQRPLxbadbuUCB9G+QvhGhSQM2p/K5RKKrD1dr0gumzMTlvAiOgdrGlPjuVIGAtEI6FcKnDNX
 W7sskiI8
 s/T7etpsA1Fa/bnDpDCT069RA6iztGwZ2303vtcmQau1GRiZbtWOm3MFTyuoBqz50U1ircFPUCFVrCOv/udjWycBv0sArQkQ16P2l8pYS+uBW2XiXF1M5r71ZjwnsswUyQkXEj0Bh7OM8IKXDdGoSBE4+b4hikFzD8C9JNAbIn8o6I4nOSDjCnnBqzmuw37jbipvs1ZyluYvxXM/1CARdyTYgoDMJXS0RogHur0H1bZgc1JqwX/O5dUbQ/FThGZ/cXboCDMfqbXR9h2B+FhpPuAvNy2Cc95hyjdDxUYLmeyBf0gPqCTkFYB+Y2mnQBlDrR1ekI4km6uLbxtVPjbedfm7bHFKelsBLRKdvlikNX6LTD2uTH+fbFQm96ZcQPmVJFU1gN/Fv26GG7Tjj9B/HDuiAvQTvI4eL3/jC+02+pmM7VcIGANsPg5farP92aVuU4zYlFy7fRUyJXqNSDu6ergv2bPI0SFGcUg0oLNlV8KSX3ijtQKFX9P7exBO8wZ6PTlcrgh2BCP/jDcHkxag60Ki8CQ==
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


