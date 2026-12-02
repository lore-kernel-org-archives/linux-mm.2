Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5E47606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=re9TzELZ
Received: by kanga.kvack.org (Postfix)
	id CB5296B05F7; Wed,  2 Dec 2026 12:34:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C17DE6B05F8; Wed,  2 Dec 2026 12:34:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A43106B0662; Wed,  2 Dec 2026 12:34:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6BEDC6B05F7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:34:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EE15C803F0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:20 +0000 (UTC)
X-FDA: 85499741880.24.A354684
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf02.hostedemail.com (Postfix) with ESMTP id 72FB680009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:18 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=re9TzELZ;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf02.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232858;
	b=jYwjnd7UFZRGRX2nTp63ppvs716TXOOEwcObBhZ9hIL6ylVj2roYNfV81AoUmOVFXChEqE
	UHiaU5qus0gSVHrTWmzuFMOXsljjY64NQWNcBxZRadSWxkZxlOIRHqqyg0KOqtf592lFyM
	7wOMatHcvgcslv4M6PVE3m2bo2+zZwQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZbY4UyuzS/dN0Wod/icauklj+l39MOun5MLWSx09wOU=;
	b=F1JaLzHtcVcyjLS1YiUSXyxUfk4a22i3yFGmRlhAkKbYSUAhXEeu1hUmdwuMAfZsLzbuss
	Ep8jzVmejr7IsYeWtKZqB9LbPbWHhdXitJ8NcNWAWV7zijCR2/VhxpXieQk2dJ27pSD+26
	OYTVpgKmL3phP9xQ5/LHII7nFTH70Rg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=re9TzELZ;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf02.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173417euoutp019d98f4cfec6b3559c78c846674a8410f~tgERRYUFU1896318963euoutp01y;
	Wed,  2 Dec 2026 17:34:17 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202173417euoutp019d98f4cfec6b3559c78c846674a8410f~tgERRYUFU1896318963euoutp01y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232857;
	bh=ZbY4UyuzS/dN0Wod/icauklj+l39MOun5MLWSx09wOU=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=re9TzELZexi5R3HABQgx1jO0uX3Dov2JTezVCZmT7fRPeXvaN5VbLoxu1u5KWcj9h
	 RoEtFrlKoqoC1uBiZUBWjLWqPGKamgFxRp2kTH3fBND05Uvf/DhJOQ7qIEEeWQaEjw
	 iRi9RNKBWiKAjDaa3EtSkAUTF8PpnGlYB3bsDB+Y=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740~tgEQN08PY2445724457eucas1p2_;
	Wed,  2 Dec 2026 17:34:16 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173414eusmtip20a6e77c3927cfc9c92f8cc086d218691~tgEOUHJH_1048510485eusmtip2W;
	Wed,  2 Dec 2026 17:34:14 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:59 +0100
Subject: [PATCH v3 15/18] MAINTAINERS: add an entry for the LZ4 compression
 library
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-15-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1461;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=F+RbEJTBtx8CzWrwh7PXWNOVb5GcYkTivSdfmicAZ1U=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJU9nBH+m/FNdumOO7a8N+58//Sl79b5JRyLVyzXy
	G94tODnl45SFgYxDgZZMUWWsxujjST/MTwtP/74F8wcViaQIQxcnAIwkX/TGP6p3hUz/yKXzOFk
	6anFuUSmSuHYlENn1+xZKvUoIn/VpvwHjAxPEmO7Dt0T05K6YJCwjrf9mpCtDmutdYZzDMu/+tr
	d1zgB
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740
X-EPHeader: CA
X-CMS-RootMailID: 20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173416eucas1p26ada3c5360b4a596d409f9b932ddf740@eucas1p2.samsung.com>
X-Stat-Signature: qere1k9baiqjmxbcw164u7txkiu4hgis
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 72FB680009
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796232858-604898
X-HE-Meta: U2FsdGVkX1+VR5yDUFyOcFakosBpwpxGYa4Z83W9Vu1N+TQsHIkmjog9HDe/iAZ5pnE/HAD441oLLi5eFeUE9vnTfKJxiDwT4XAaDE9nut2Rw+s6RWB422Q4VHN8ABolVuyHD2ZQvUFyRBXj0hd7sTobrH/JfBoTDx92zfByA37LJ9yPASH2irWW9ZAeJEr15FUgBsCpvYkZe+M82BkIbalz+jtRBSFulNQy8b00fRW8NrIZ7VJ6ZKwzwBGLkqq+HNLwllx6PLJgqB8MnufDLFfqtE4yt/FSU0zzU0dyuDDDa29kqRGRCBMkgXIjf05oNUE5guVPSPCMxYW/8Vi0RF/NPsIZUE/oWyoNmA2vEnRviojFVr5kqWBtEgYM3DrX9TpuaVQFQWKwqVDzNiSC8Xz2EUiexBqmTQWvwrFvrOSY9CfPHYJdl+hBxCOIoU6yQPlN9p9yPNDTaDsWjSwaRGkhWAYu6g+5rvI3v1Z47B8v25XIa+1EM1inj9K4wxe7sBNsOHE42B6grZH5vFIGyTmu02tfyoEfeEqCSJUCSiEmIYtV54ts3IY2sf0M0Oub1apxmkQKH28x/nDwt2FxWMMQjGB8ICyIpXZkBrccV20A++c+50eUmJ19l0w/z7ehoCp5Et+abWFkhFYd0LtoN60j7TYzKMkJxewEcBrIzjoY2tsNd6ng5lSF88zLj1v9jGKMXGiQHBJmaYKZCdrdabWmXsIt5EDjRU1J/o6zd8zcyL173lyb7oRmbYwHxcgTzSCHZI/MIZE0PkC2fbtoxfkVrYLgZAKBCX1ApUwxxtuLLuQjfJ7W1wFIH38ILXA6GFkyU4nhN9hm79gMXxjbkR0SD2n8uL5E5j6/HYbPZgyEYNOOuwTjN5mYliCI8bCPTSWOO8mL4QQAyGDpuqeMA6F8y7wH2rg75/l9ad3TBjpbBt5dYJ2gVviok2F2b5tjsXB2cPjYwlH6F06grPw
 Meo5qQaa
 ePhFVodi2kmUj57IuyqG6iy5pifts3JUMTsB60wjognFue4T5AOQ/dN9fbVVhdEqLb/EthYEG699mecwnYgB1uUTMKg1BjGvxDKvtuzR1oZb+CWHVK+5UgcyWdzJSL5X2CM4oKPa8MTKf9kdqSEIPPTFA7jCHqor4aQufadUDWVH0bctcZyrm7fKptXNB6EmQcYL5wptNaKmTkDiWFbTSD4uTNq+7cY6itC/KUNiTin61m89oNGMCdngCZBfqW30mkWQiWEbMe7XHG4qwdnFqDhB08ILJtx9oFeUrCJ1iRTIfK/RJaVuRzjMfY0T7lvxYOlB1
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

This matters more now than it did. Now that lib/lz4 is vendored
upstream sources, someone has to bump them to new upstream releases
and decide what the kernel-side glue may do. I am willing to do that,
so add myself as its maintainer.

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


