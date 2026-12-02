Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22DF1606A339
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=vHtGYXpu
Received: by kanga.kvack.org (Postfix)
	id 11C406B0651; Wed,  2 Dec 2026 12:34:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CC756B0658; Wed,  2 Dec 2026 12:34:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3A5D6B0659; Wed,  2 Dec 2026 12:34:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AAE416B0651
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:34:05 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 388C01A01DF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:05 +0000 (UTC)
X-FDA: 85499741250.22.FCEECC0
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf06.hostedemail.com (Postfix) with ESMTP id F24AB180016
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:34:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=vHtGYXpu;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf06.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232843;
	b=dWuwcJHQ1/Z1OLQJ2o82f+tzG4Zh7/y5NhW+HJIyD+9JkDe0jcUeA3mJwwZ8vZHEywPYut
	MdZRuGK0ybopNb220h4TecSQvQ1ev78bhTcc80d9Cf3ygp284kfeT6vs6HC+VqbwUsc/lY
	Y3DQ17OgKX0Me/aASnN/k3AjorqUF9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=260vmRRQ0prdE8voA/WDCgzHEA876WJPngylg7BjYjA=;
	b=233j8hlWxffVcD05Ai+2r9TS96ep7GwfumfFQnxfisptPl+KVy6wmT2RZOGr7hwqTMKl8Z
	nCoj3LUsVqOXEycAdJxKykIr8cbhGKUUNm7N6B+c4WzksuxZwlWXsJlvg/GKP7aRsLh4ny
	tZb3SPyaAMbvqbjiTxqf+UrIOUohzsk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=vHtGYXpu;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf06.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202173401euoutp02649c68883b1fc9c1a880263fac01bdd8~tgEC9koEk0751507515euoutp02i;
	Wed,  2 Dec 2026 17:34:01 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202173401euoutp02649c68883b1fc9c1a880263fac01bdd8~tgEC9koEk0751507515euoutp02i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796232841;
	bh=260vmRRQ0prdE8voA/WDCgzHEA876WJPngylg7BjYjA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=vHtGYXpuEZ09pcj5MS7w+SDHTTuft8ZS0Vl760UVl+/5awa7u3zm58DAMvI69X2u6
	 1vkLqDK0i3eK8uyKTw+q3mbdozCW1D2lQyYRqbdaCdkKSFGP3SXYXQ/50PTBffdQSv
	 4nDaWpA4GZ+AP0X0l+rpM3VYoTDrUov5kJ4msKd8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173401eucas1p21fed14e6e84ce8082130a654a37ce5ea~tgECnJzQM2499924999eucas1p2A;
	Wed,  2 Dec 2026 17:34:01 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202173359eusmtip2e77892e1c11ac6373fa616525eeefc12~tgEAqtLrK1047710477eusmtip2J;
	Wed,  2 Dec 2026 17:33:59 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 18:32:52 +0100
Subject: [PATCH v3 08/18] arch: boot: put the LZ4 freestanding headers on
 the decompressor path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-lz4-vendor-upstream-v3-8-a53bffa82fbb@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5589;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=Dd4OlpaWavx1VEI7no9iL+k6tjbzpY87i3rYkGXT99A=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLhJUJh5RxrnmQvdXDW0RR/vjFGdFCDFd3/VF+4Leko
	ef23pJ3HaUsDGIcDLJiiixnN0YbSf5jeFp+/PEvmDmsTCBDGLg4BWAiESWMDGsv73h3193n1rmD
	NvoB06YdXfhtdc7cbRvLZrLqX7gd8qie4X/g3SvPOe7GdsqdfaTO8tFfTGmX7QvWKQ/qCqU9JfK
	+vuYCAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202173401eucas1p21fed14e6e84ce8082130a654a37ce5ea
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202173401eucas1p21fed14e6e84ce8082130a654a37ce5ea
X-EPHeader: CA
X-CMS-RootMailID: 20261202173401eucas1p21fed14e6e84ce8082130a654a37ce5ea
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
	<CGME20261202173401eucas1p21fed14e6e84ce8082130a654a37ce5ea@eucas1p2.samsung.com>
X-Stat-Signature: hnzuuzoa4efqtumzwmarh8m8jd6fnchj
X-Rspamd-Queue-Id: F24AB180016
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796232842-963722
X-HE-Meta: U2FsdGVkX18X4nc9Iz2YiFYQldub8eDeCsvIS5HpE23khxRLOdnE0z0RGQjOpSOwHrL8qS1Pf9eKQnbHwyoKz/kUVFhL542FNi8HebrZ4cdIc6g2Bz+vlCgCkz+05nAJ7b7Q5DMXkna7T2PCvNjEuJ5wENcnSl2rs+5R+QqC9Oua8D5kHEt1kjrIRjfyv4UCCM+OEU+37pRZlTMtnEHTb3LBBBFVOIw2dRNDvqNLplxpU9UfDKkvVVlU0P4fT7Hk12dvmSo+HWPEpke7V458QNygphOE21NRwMpVmm6WW86dNyvQWaHrNOJr+qgo2rT3LMkmSvh6WfV1ZqnOKL8zvT84HfY5AiPO+H+as45atXLYK6XMHCXDSnt7it0vCByPqF+p/h0CeqWiStvKKpWYXKvUeoQOzSsYpPMSgHAaKu79TnrKATt3R2FFFbsX5z/fP55dLeSmqISqkPxWpiEOCBk237hEWI4ci6f9LVv6MTbeyJhlhCEQBNrpG2VWgZ30NQbuKgGdoMv9nGwrHy8UORmmDtI7vIUHcGGOA21/2HIuK33CiRla9mjzojwk1pVQwmjxdNuy5QXAD/sqP96+UuYyQ2wJwvR4Bjidg1QenT11xleY6ttbPu/e5mM/qwm08CRF0R0HiMtHWDRZy/dTzEKovsbSQpJ99GPO1IQd3g2YeD8WUkketDZL2M/gN0LlNIqSx5xsQ6MmXaY1Ryk1h+2tdlO5llp1N670nS3rgYKdSi40AZkEp+39jbgRtRBv5K+XCCYjhY1nh6wsn4/gGHam2YBS7C1syy9cQSttisUVTcODflW5J//drKZ6EJpDp5bWrkMwHaWfG8a6bSbR6NDhIYsoWmmrGpIwXgoUo8M3u2B/93UBa+RW438WugI+mUwUHyOveSzMJUOYCLuRoX4Ww9ZwAFxafok3F9g+nZNA9TsC+MUPGTBtzxx2qfO3XvQS+I1SJLxfriM6nhG
 Yf+IDZbH
 UBkFgark0LLZcUQlvFqJ84kOgRHnkHTj/m8ZO4h5PERYxe8jHbBHPrE/dSlq8UofVAgGXd9LS4NboOU2kFvnhrF+8SQBIO45hosQEi/DOIs6VxBJ8Q3WJfJzUrQaUKhu553elW/xi0vH3TSiPH2W+z/C0WGY3nRp/5F8o0H8E+37z0aKjHEo4WY02IYSpyttYnuf65XmzYtMxGGTNaab5/smeMrPVPzOmYqMn6PDRizRu3PuqcG4FCbyCScvw4OBt0i8RYxG7Ih3t6/9uS/Gn+7r9emkfy0DwiLdG9cgWx3QzaeFcyavfZp+0J+nZdiLSI2ci
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lib/decompress_unlz4.c pulls lib/lz4/lz4_decompress.c into the pre-boot
decompressor on these six arches. A later patch makes that file include
the vendored LZ4 sources, which include ISO C headers that -nostdinc does
not provide, so put lib/lz4/freestanding on the include path first.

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


