Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 652D5606A338
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W0j+ncGU
Received: by kanga.kvack.org (Postfix)
	id 5AC1E6B098D; Thu, 10 Dec 2026 16:05:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55C626B098F; Thu, 10 Dec 2026 16:05:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4245F6B0990; Thu, 10 Dec 2026 16:05:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 09FE46B098D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:05:16 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 488BBC087C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:16 +0000 (UTC)
X-FDA: 85529303832.12.6F9AED4
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf19.hostedemail.com (Postfix) with ESMTP id 281841A000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=W0j+ncGU;
	spf=pass (imf19.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936714;
	b=A6Q4Bfa6pilsc4Oun3i4ECm0hp1mz/G1YH+lSiQRCmzh/5jfEgXjty3wfeu6BSmt3qFHZs
	KNYrSDUu2eCIXsSZOM+Zm5UWDcYb5JLh+QoyVNBUmpKnTPio1N3KAaZ9xO65gEb5kL8Tm5
	GckfD2qf5Ih7aS4PR7RrBtf1A77huhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936714;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=;
	b=lzSxxu+E6HnVCBEfoN2vujWLpC3fSPS/C70aB0Vw6kawdne9W7hpid67NpjffrO0r3cyxG
	adNwZN1Aw9r+Jcf6Pn4NGn2KzUxshRJAwmiT7rGPViUVJh9KM33vcxoC9tN3LBWtAYruC2
	O4CYklUF3UOivzVZpQYNO/PZUZ7uuHo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=W0j+ncGU;
	spf=pass (imf19.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com;
	dmarc=pass (policy=none) header.from=samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210513euoutp02ab01486bd18923ce4fcf88cad5fff033~wAGuFgVD50166201662euoutp02S;
	Thu, 10 Dec 2026 21:05:13 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261210210513euoutp02ab01486bd18923ce4fcf88cad5fff033~wAGuFgVD50166201662euoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936713;
	bh=C3z9ALj10j4TzorL0WKGZtTQH65NrToviXFF8ZhS2Ng=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=W0j+ncGUnex63YJVYALOJ8BedmHyAyraCjf8vHAUVmgSlrbMMdg4VuV+8XrcktKbN
	 pHKh2qdGUWh4WUtFnCWXAbJ2z/9kHuSrN7XTyWrT7qLnO1RjR8ObhZFuFbh+UmejxN
	 Y8nXUWNOwvRXD0w5qKt6P3fgRcg97e3PCI4pgAYs=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210512eucas1p209f4f141f355899c46eef5490aae303c~wAGtZ15Yf1771217712eucas1p2Z;
	Thu, 10 Dec 2026 21:05:12 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210510eusmtip2eca835665dcb91d584aea8153ec009cf~wAGrj0SSW0680006800eusmtip2M;
	Thu, 10 Dec 2026 21:05:10 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:42 +0100
Subject: [PATCH v4 18/18] MAINTAINERS: add an entry for the LZ4 compression
 library
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-18-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1440;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=edW1XvzWLnD1vamiKj8Gai+lonnzxRwSro+Il4aK5Xk=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLCz/oPrr/8WeHe/pLm/2P/Hjs/HgHG9Nf2+ZHuyoTj
	y4u8Ixa2FHKwiDGwSArpshydmO0keQ/hqflxx//gpnDygQyhIGLUwAm0l7IyDD1/Xd59RfBTFd5
	bA9WPm0QX65/SOHift5z8461fJPd5ifB8FfaQ/a9FV9n7KQX8SdcJ86ylNj1fOaN8h9h31N/60k
	LnmUGAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
X-EPHeader: CA
X-CMS-RootMailID: 20261210210512eucas1p209f4f141f355899c46eef5490aae303c
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210512eucas1p209f4f141f355899c46eef5490aae303c@eucas1p2.samsung.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 281841A000C
X-Rspamd-Server: rspam03
X-Stat-Signature: n3k73bbhypk114ommpi3u3fig75qu417
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796936714-98709
X-HE-Meta: U2FsdGVkX19H3rh6z5TIWcV/Em6KrpZw1jgYKb8O2SjL8NnsY+OphgQSyviPKRz3gijBgNETTVTEgkVbU5A0/sZHitqYGU/EadYrqGBP8vEA10nDgdOzsmxE1bGzTMFum1nxb14MJ3qB3NEr7gtdBSYYMWlSTVQQ3Ft+syjXE23T/BLDO8+LArPRGwTbmEi/jk3C6mxOGi6rnwv/DmfyHcw90ng9CjyrkzysBwH4olNEQ55/lIRpgqi5zo+NoaSNtGaoX7bsEI+ToG12/n5+22iNm5BnNSHi3poaJF0Dzo9gZLMA/vhpvpzWk8UQOyzzJ9oHYeQrhWeRIb1q9mx9yLqN+Z+dJnvmP0hi+xK5RrDDDELmKl7dGLSSggW4AdtCbM8Xl+qm8ILo/2g2gi/213AyCdUiBT2annSJ6wJLeGVKQ+38XlKtRgXrDzTDNfCYTA7mI61LtL+Jo18+9baNIjElovq8jYyXJKBG/PuqLU7XGeYibrK+tMAojaTVEu0CAbjlFbnuw204GVMAJEsF/Hr/cGINcsQV9LgaEgObYBFMMtpoP0Wq4c7kbbU9+QWPIQElgz0AdkV0A1X9aek7R1hr/4B4A/31rbljaoTcszC6N7al7ub+U3v2OfyuYW7RGUqBwfNN8qfGyRdUVNn9fTNmG2XaB31hWDx9g8ZtKxch8HTBjXX44N3t7xxoUIirrahYIlYjwF3drZ0XFzFKcaCiaSxnQLquYGGBkaujkAS8yMtyRelN/MAA4K+N+XU/652k4YCFy3Y5brwD/Myj3zPoZjv6u65ubU13XPZs/ncTCWXuiZnIZGrBmG/gmjgnzeRcp+IQ6OgmaSyHIQGtliKcqNmW472tV9Gr3cUofZgTtQZiORgvx8p8HypaCKnC8y0XnjBJ0Tp4n2TTd0rtUeY9c8AmwPGBktGsC5yrBJ4phnPVY3C0IkbjfIlkp4iLzUU6PzuqcApLBq2hD2W
 G39Vi1IE
 OQD8VUzPg6fqVezROq2faloxjEOvM5swsFWAh6KHjDzpDe/NVaCIiNVRbjgx0oGmwH+yP4inOQYmc24F/L0nOm4OXZNZ0jCPGMHqjtDRtBcE7T4OluB0JGRt63W4aojDUUJ4GI2+XnYCYAiPcJjlPRn6KnMAhjJSSPH8eRpKqs1FSf6nH8oUBz7hoxud3/BzVJYLzXVM8oAWMItveqdDKHrWQmi19caNY12BZEArlsQEy3B/Cpuo0M+X8oY0y7ZIxRAKdyjXMNHyexQg8TLH40xXTFw9n1M3uPX6wdI2COfcoNlU/bq39EgoMEHYD4IC+k1f+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lib/lz4/ has never had one: get_maintainer.pl returns only the LKML
fallback for every file in it, including include/linux/lz4.h, which eight
subsystems build against.

The entry also takes lib/decompress_unlz4.c and its header, which
decode LZ4 kernel images and initramfs through lib/lz4, the way XZ
EMBEDDED covers its own equivalents, and crypto/lz4.c and crypto/lz4hc.c,
the crypto API wrappers zswap uses, as ZSTD takes crypto/zstd.c.

This matters more once lib/lz4 is vendored upstream sources: someone
has to bump them to new upstream releases and decide what the
kernel-side glue may do. I am willing to do that, so add myself as its
maintainer.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c99721cce8346611c3f4312b14b237af..3eacac286443a933ff9f1ea523ba5f3b5d562ba7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16105,6 +16105,16 @@ S:	Supported
 F:	drivers/net/pcs/pcs-lynx.c
 F:	include/linux/pcs-lynx.h
 
+LZ4 COMPRESSION LIBRARY
+M:	Michal Wilczynski <m.wilczynski@samsung.com>
+S:	Maintained
+F:	crypto/lz4.c
+F:	crypto/lz4hc.c
+F:	include/linux/decompress/unlz4.h
+F:	include/linux/lz4.h
+F:	lib/decompress_unlz4.c
+F:	lib/lz4/
+
 M68K ARCHITECTURE
 M:	Geert Uytterhoeven <geert@linux-m68k.org>
 L:	linux-m68k@lists.linux-m68k.org

-- 
2.34.1


