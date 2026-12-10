Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73812606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Bi4gVQHA
Received: by kanga.kvack.org (Postfix)
	id 1658B6B097F; Thu, 10 Dec 2026 16:05:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13E396B0981; Thu, 10 Dec 2026 16:05:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 053A56B0982; Thu, 10 Dec 2026 16:05:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7F1436B097F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:05:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D1C09C0879
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:04 +0000 (UTC)
X-FDA: 85529303328.13.21CFBFD
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5DC46140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:05:02 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=Bi4gVQHA;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf09.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796936702;
	b=b2+6QCURxHsGUAhEtiduzlmlCe0ISPfrG1FKO8b+Xb1TdqgoJE00rOPHx2THlThwdD0RBw
	jC4dRrBwo5P6oqfG64H6y6IpBzrEfAlzkWGJjYrP4vvy7GGXVQ4fYVL94sI4w0mexXdzob
	uV2xdzzyrrpG99Vxdn0aFCSG5THJ4yE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796936702;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G6WC+kPOd2ch9DjsleOESBG5TKKMkR89+c5yeQns/1A=;
	b=OXgeJNgZTn5jzHmne0vpeUfkSvZNa2fU4BNb4ZT/DjVaFSnYKzInXkGGmLTnzxzp2rch46
	AdZEGuUw7hWrYF7jXYyhoaGntZBmxdgKB4ZMK5G0v219YJWlA2xSpf/FIOstZNdt6oto7N
	XYKIb4NOOogK+7AQ9FSegzirlnQ1n7U=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=Bi4gVQHA;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf09.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.11 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261210210501euoutp01fb2ffd6405dea61c21e69b76a4c092f9~wAGi4dRAX2042420424euoutp01J;
	Thu, 10 Dec 2026 21:05:01 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261210210501euoutp01fb2ffd6405dea61c21e69b76a4c092f9~wAGi4dRAX2042420424euoutp01J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796936701;
	bh=G6WC+kPOd2ch9DjsleOESBG5TKKMkR89+c5yeQns/1A=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=Bi4gVQHAeBQZq4IYL6qMxt+B1O8kUNtNL4p8HdWD+aZHI+Fe+FaQAa1xsQbgvslVq
	 Ux6xiJLC5x9ItVBMSC+FJXHC125uCcheMGU3Db2gowfBvpORPBXCe0iK4YM8DKtC9g
	 39XsO4bQgczbKBLL0D5nxHRhQL9IGA3T1ywO8Ntg=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261210210459eucas1p1a4d14764b5b0a2d101e81a891c86d6ad~wAGhx0LDf1822218222eucas1p1S;
	Thu, 10 Dec 2026 21:04:59 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261210210457eusmtip2e6c4f46dec1331ecbef1365e5189c636~wAGf6u_Eo0680006800eusmtip2H;
	Thu, 10 Dec 2026 21:04:57 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Thu, 10 Dec 2026 22:04:36 +0100
Subject: [PATCH v4 12/18] arch: boot: put the LZ4 freestanding headers on
 the decompressor path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lz4-vendor-upstream-v4-12-3e06db958eee@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5612;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=bsU+P7yDKHnHCy4+ZxSQTDOJqsi+3G5ixsli4D4CWtA=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWRLC98v5tPxDfPcek5McW/ExMVVnRpGTbXX+56fEHeur
	A8UT1/bUcrCIMbBICumyHJ2Y7SR5D+Gp+XHH/+CmcPKBDKEgYtTACaSkcnIsNA12/9qwMfT0ju1
	WcqFNnmc7xUsUJI6b/bRxSrwdmjXU4b/9YUKMbOT3pfPWnwpVFPPWe0O99S0G/2mCs3MH0PDjJ9
	wAQA=
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261210210459eucas1p1a4d14764b5b0a2d101e81a891c86d6ad
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210459eucas1p1a4d14764b5b0a2d101e81a891c86d6ad
X-EPHeader: CA
X-CMS-RootMailID: 20261210210459eucas1p1a4d14764b5b0a2d101e81a891c86d6ad
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
	<CGME20261210210459eucas1p1a4d14764b5b0a2d101e81a891c86d6ad@eucas1p1.samsung.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: 4nd1i5cxtkkg17c777frnd4ao8cxz4gb
X-Rspamd-Queue-Id: 5DC46140006
X-HE-Tag: 1796936702-155607
X-HE-Meta: U2FsdGVkX18X8q5umdKIsmCx5sfkXgtVm+yisSGw3gxinfUqhRVHlSMy6Zq0rpxBJgC1SovDSSLJpnCn8ejWOmayt9wFvGvnpL/JXSCQDTW2Viyc4G9OFvqIB1um9xYRO9A7qdulo927nzzajdN9GvbBJmsF4oZveWh64BiF0YQ/BU7ufmNErPiYgPnc1NCr2oR3vyHFbhddHKd93Bgw5j+Ddyit5Jhb2RyJPOoYI6ZvbIwTH44qzPxftXu9L3BLbX3WWyuLqMoUUmkcKyWXRe2tN8tRHzYm3KgQSSno/KB8E2gEvvGa3vTXPLY66U6qERa9A2ls5apczK4lqRs5giLOs7I+rdlYGkpVCowwmbIsG8CjKsWZj7zJpVbHcEpWLyYbzMW1MajI6wFRiCavx4AekFF4deI465J1ZrBRKcQI2nwvYTLAWl2Nfi8NOK4h5LZG5+2w/7l/uQ/eZ/IhbOWlnws/tyRU7HPZSvO9s9rpbAMZLH7Iagme8ZL+RL4m9EOUTUEoJqnoLPtRam3E47r/+IvzeP+nTNv9Ep/baVyaUtTRiDo/jNFWqHMwHgoyjI1c2YgIqwG96tQyq6ORbnQ0bUvq28NWzC8FownLkErFAgHlX1dZ1qJFGdWDE++syH/8GUbdHttUYIpXVZQaAK/t5fK31ns8ZQnay+in4+NUyqxcKYTEoDYby8YyfI6ubALdbIqSmvJYUGj22VabR0HYG+vNFWb1R56MbvqDmJQd/mCAbDz9biTeWF+OOeCwuVaPiXIOQ7gF1LCV8teT+WUzoweEf/BKIJu8qYJbAUZzAicueXszEDo+b/EL2Z4SdytgvmCKFZYIaXRQbu0pnV5WWOB2OKrBiv2tPVFG6zafJBd0Db6wF0HBbfK5eypmPpemPWku9uOL4AjPuFjh3ogZkKlC7aewVBS+XHLpv3yYfKKRLpV40jTN5w92Srz/MGkx5P86/TeVZv1M3jz
 p48KYcU8
 q0BDajR0//GJkeHwZvUcHz0aRXwFgYHZvzN6561S7fvBBP3v+a0WgiGQPRc6/Sdy0vDILDQ/5rjLjStKnkvMMVixW/iOkziuGRfcmoMi5U8qrVGy+d0eo53ydgzWgo5im4+RLaLLUxfquaMRB4gZrHsT6+i4CF1mTLEFb+bc/8WGDQmZjy4lnYE5OdfxfoLekBgeOULeEtKyKEstJwWiVgO2Y6R8dcCq8NEV8VyjwrYk8q4hJa6GLDmuaroUzduVolQj8xQpoyXq0ivlTavrqG3ljfjp+aznfVjzStASMtzWEk8Li7nLXE4e8vYhaP96TydmG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lib/decompress_unlz4.c pulls lib/lz4/lz4_decompress.c into the pre-boot
decompressor on alpha, arm, mips, parisc, s390 and x86. A later patch
makes that file include the vendored LZ4 sources, which include ISO C
headers that -nostdinc does not provide, so put lib/lz4/freestanding on
the include path first.

Only the one object that includes decompress_unlz4.c gets it, so the
rest of each boot directory keeps -nostdinc's view.

Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 arch/alpha/boot/compressed/Makefile  | 3 +++
 arch/arm/boot/compressed/Makefile    | 3 +++
 arch/mips/boot/compressed/Makefile   | 4 ++++
 arch/parisc/boot/compressed/Makefile | 3 +++
 arch/s390/boot/Makefile              | 3 +++
 arch/x86/boot/compressed/Makefile    | 3 +++
 6 files changed, 19 insertions(+)

diff --git a/arch/alpha/boot/compressed/Makefile b/arch/alpha/boot/compressed/Makefile
index 16119a13e53a3556ac5de3759f1e18d33c8a901e..804539143e1730e029bdb8da9baeda4d82da1f4e 100644
--- a/arch/alpha/boot/compressed/Makefile
+++ b/arch/alpha/boot/compressed/Makefile
@@ -23,6 +23,9 @@ KBUILD_CFLAGS += -pipe -mcpu=ev4 -mno-fp-regs -ffixed-8
 KBUILD_CFLAGS += -DDISABLE_BRANCH_PROFILING -D__DISABLE_EXPORTS
 KBUILD_CFLAGS += $(CC_FLAGS_DIALECT)
 KBUILD_AFLAGS := $(KBUILD_CFLAGS)
+# misc.c includes decompress_unlz4.c, which builds the vendored LZ4
+# sources; they include a few ISO C headers -nostdinc drops.
+CFLAGS_misc.o += -I$(srctree)/lib/lz4/freestanding
 
 # The stub has no sanitizer or coverage runtime. arch/alpha/lib/lib.a is
 # built with the kernel's instrumentation and -mcpu=, so build private
diff --git a/arch/arm/boot/compressed/Makefile b/arch/arm/boot/compressed/Makefile
index 43cef718d3162d04307f19b54a0fbe439ff5e9b9..8c223d73274559c97913ae8d9e2579b856d008c1 100644
--- a/arch/arm/boot/compressed/Makefile
+++ b/arch/arm/boot/compressed/Makefile
@@ -76,6 +76,9 @@ targets       := vmlinux vmlinux.lds piggy_data piggy.o \
 		 head.o $(OBJS)
 
 KBUILD_CFLAGS += -DDISABLE_BRANCH_PROFILING
+# decompress.c includes decompress_unlz4.c, which builds the vendored LZ4
+# sources; they include a few ISO C headers -nostdinc drops.
+CFLAGS_decompress.o += -I$(srctree)/lib/lz4/freestanding
 
 ccflags-y := -fpic $(call cc-option,-mno-single-pic-base,) -fno-builtin \
 	     -I$(srctree)/scripts/dtc/libfdt -fno-stack-protector \
diff --git a/arch/mips/boot/compressed/Makefile b/arch/mips/boot/compressed/Makefile
index a892aa1e1b31eecbb64f5d7250754eced7a02cab..f36ffe4b512003fcf605eddbfff4c7e5cda45c55 100644
--- a/arch/mips/boot/compressed/Makefile
+++ b/arch/mips/boot/compressed/Makefile
@@ -30,6 +30,10 @@ endif
 KBUILD_CFLAGS := $(KBUILD_CFLAGS) -D__KERNEL__ -D__DISABLE_EXPORTS \
 	-DBOOT_HEAP_SIZE=$(BOOT_HEAP_SIZE) -D"VMLINUX_LOAD_ADDRESS_ULL=$(VMLINUX_LOAD_ADDRESS)ull"
 
+# decompress.c includes decompress_unlz4.c, which builds the vendored LZ4
+# sources; they include a few ISO C headers -nostdinc drops.
+CFLAGS_decompress.o += -I$(srctree)/lib/lz4/freestanding
+
 KBUILD_AFLAGS := $(KBUILD_AFLAGS) \
 	-DBOOT_HEAP_SIZE=$(BOOT_HEAP_SIZE) \
 	-DKERNEL_ENTRY=$(VMLINUX_ENTRY_ADDRESS)
diff --git a/arch/parisc/boot/compressed/Makefile b/arch/parisc/boot/compressed/Makefile
index a7fc7d424c00e2cf0cc0a62504d96c9438c6020e..f5396f804a704c5b5d5a6d1fbf938e868c8bec0a 100644
--- a/arch/parisc/boot/compressed/Makefile
+++ b/arch/parisc/boot/compressed/Makefile
@@ -12,6 +12,9 @@ targets += $(OBJECTS) sizes.h
 
 KBUILD_CFLAGS := -D__KERNEL__ -O2 -DBOOTLOADER
 KBUILD_CFLAGS += -DDISABLE_BRANCH_PROFILING
+# misc.c includes decompress_unlz4.c, which builds the vendored LZ4
+# sources; they include a few ISO C headers -nostdinc drops.
+CFLAGS_misc.o += -I$(srctree)/lib/lz4/freestanding
 KBUILD_CFLAGS += -fno-strict-aliasing
 KBUILD_CFLAGS += $(cflags-y) -fno-delete-null-pointer-checks -fno-builtin-printf
 KBUILD_CFLAGS += -fno-PIE -mno-space-regs -mdisable-fpregs -Os
diff --git a/arch/s390/boot/Makefile b/arch/s390/boot/Makefile
index e8e43ae80dd52a734a30bb7d16a66ae56ff1dd9b..63aa62bcbf05a495dafe05b7701554460623b2eb 100644
--- a/arch/s390/boot/Makefile
+++ b/arch/s390/boot/Makefile
@@ -21,6 +21,9 @@ KBUILD_AFLAGS := $(filter-out $(CC_FLAGS_MARCH),$(KBUILD_AFLAGS_DECOMPRESSOR))
 KBUILD_CFLAGS := $(filter-out $(CC_FLAGS_MARCH),$(KBUILD_CFLAGS_DECOMPRESSOR))
 KBUILD_AFLAGS += $(CC_FLAGS_MARCH_MINIMUM) -D__DISABLE_EXPORTS
 KBUILD_CFLAGS += $(CC_FLAGS_MARCH_MINIMUM) -D__DISABLE_EXPORTS
+# decompressor.c includes decompress_unlz4.c, which builds the vendored LZ4
+# sources; they include a few ISO C headers -nostdinc drops.
+CFLAGS_decompressor.o += -I$(srctree)/lib/lz4/freestanding
 KBUILD_CFLAGS += $(call cc-option, -Wno-default-const-init-unsafe)
 
 CFLAGS_sclp_early_core.o += -I$(srctree)/drivers/s390/char
diff --git a/arch/x86/boot/compressed/Makefile b/arch/x86/boot/compressed/Makefile
index e73ef522496e13ca926e6184a6d2b2265b3d3380..92c0303c8e05c8a3d8e24f836032b1f4c77d75d6 100644
--- a/arch/x86/boot/compressed/Makefile
+++ b/arch/x86/boot/compressed/Makefile
@@ -30,6 +30,9 @@ KBUILD_CFLAGS += -fno-strict-aliasing -fPIE
 KBUILD_CFLAGS += -fno-jump-tables
 KBUILD_CFLAGS += -Wundef
 KBUILD_CFLAGS += -DDISABLE_BRANCH_PROFILING
+# misc.c includes decompress_unlz4.c, which builds the vendored LZ4
+# sources; they include a few ISO C headers -nostdinc drops.
+CFLAGS_misc.o += -I$(srctree)/lib/lz4/freestanding
 cflags-$(CONFIG_X86_32) := -march=i386
 cflags-$(CONFIG_X86_64) := -mcmodel=small -mno-red-zone
 KBUILD_CFLAGS += $(cflags-y)

-- 
2.34.1


