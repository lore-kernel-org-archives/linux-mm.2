Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18B59606A33F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qE4GWs+3
Received: by kanga.kvack.org (Postfix)
	id 984186B05BE; Fri,  4 Dec 2026 20:25:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95B9E6B05BF; Fri,  4 Dec 2026 20:25:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 871326B05C0; Fri,  4 Dec 2026 20:25:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 49CD06B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:31 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9131DA06C9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:30 +0000 (UTC)
X-FDA: 85508186820.16.8619410
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf14.hostedemail.com (Postfix) with ESMTP id EE61D10000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:27 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=qE4GWs+3;
	spf=pass (imf14.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433928;
	b=SRIkEHveFL7R4Qwi0Fua/6DA1l26iM8R2Z7GRSGf2Xuyere6Bl9Ebzu83XfowladscPkIK
	+AqjHC/HTbDe6Eh1GF/DVPYhPuCADJyaiidi8Mbs0FHeCmCMq3QxOJK+kqPpojPQHb6fOG
	RgD+Chg1kbrB8i5/LslEB0XVmd7fyww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tf+YBbtmhXCXOXKm3ZtkxSavPkn16/e31vSQwyrcLbI=;
	b=aDcPYGOkj9mvs/JIrOuvOQIUVxwi51h5lYBIwb3biKU2WJb8abB+LwXrWFVD9UuA2OtAqx
	3DV+a/zBgCYgBrdlT46dqJFb5g6wKljchnxPd8hOg0XXrcRQ846IWOmmH7Bv89t4OWEjXc
	lu7KWxE2zPL4nplfBtIGW/RRVPEEFwA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=qE4GWs+3;
	spf=pass (imf14.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433925; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tf+YBbtmhXCXOXKm3ZtkxSavPkn16/e31vSQwyrcLbI=;
	b=qE4GWs+3q0MhyPSXVCtpQH5lH9zVPvyAZcQXj/RvAZQ+5h1eA0yjAxNtkzcL5GBR5aOhEdWdGjIXCDiBceoCkh9aIG3jxb6ZN+3lRYFVBQKJNGKk+7Jgxfx7o8qy1gN/rik1vFPvFendyt9JCBjTATIaSO+Wf5iqZt1DlnRevnY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R401e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISFBL_1796433919;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISFBL_1796433919 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:21 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 7/9] arm64: introduce copy_mc_to_kernel() implementation
Date: Sat,  5 Dec 2026 09:24:32 +0800
Message-ID: <20261205012435.1406255-8-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EE61D10000C
X-Rspam-User:
X-Stat-Signature: w7kkw9cz74cxgqq1rj3oxfai1r3azebd
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796433927-948406
X-HE-Meta: U2FsdGVkX18yV8DP8mWP1FukUd3cOabImdBBN9ZduD0Ne4OJ3b4SHTuIlGrGkwbJhXr5K8N9lnQsbKYKP9fRjRPVWqcLnSvcmFut0x7ut23/l3DBbf8pJvIEj9R5LU3djRWEfYxD/rAKbgharEuHyzvAnrgN3szjJ+Fk4Ticl7HLU7k5PpX52jxZj5X3vizYVK7gOpJlD9UdbGRloiq5wqjrr0XdaEJQONOKqOr/J98mkkEVRTCj1xhNZjJvgv8db7SoPF0rmMMu3eLOEKOZ5G+V0vSiDVcunN3TxUfkI9ynooUgwVbYym8pmaz/DHjpj9e+ZRrPiFiDIcopQEGok1a2qrXZXv+z15byjItgAcLLZePksG7UmqNVyeYD0qZhicR/PoguovdgikkOPiu0t5v9SsT+lXXgbh0bzy0So34R7hIN8z/KxFdpOR1COIGfvhYtcAu5EEc62dKGeGeQ7weN9HcupzMIQrYycCexbRd0nI6bYdN3CwZXlQ5VXbOuo+B9VDU6Hpr2gqQB1DXhgQIIrixVh2tnJNuxzAZnceLG1Cka2m3aRGs2FZW3Hi797nVWejOsRsEknHX6/cv72ZinRXtRgV0kdwYMyKrsisxZ2AcvrIXQyXISojfGoFVTaYuSNKordbAo8Z3vcNFtWxvdl8CH9IY4gw1odZzLRpPoTK77+PiMy7P32RVC4MJw8kKAFkhGfVlnq4DWlzTx3zE+sFZTCmc9Xw1CqV+9BjKcON+li/zUxTDzlpSmRcxRkZpCD9I4ItFCUp/nBfeef1Vnl/xXwd+vSmwPVCh/dgSb2cUwQn2x0hVtRtu97UD1/d4lzRxlJZi/yNhHsPWnKwEkJ3dfKN4yYuQ5XTX6n1fwJ/HNgEcFJROMKmPmayxUDzFR6/MwbXM2bZ1e2lm3c+7y4FlpPK9YjRX/2VV75g05p/is+5Cw5N4SX+dyeA5gvA9J595Ne864DV5PWDb
 4TjUQYtT
 kOkuZWtkVJ0OxljB9ELfDvtc06oytihE5j64crNUgcWUyQ+GqHCIv06Wo9ITchvth88FFjC+Gyl295h+hbqBE1EbkjWMQXYpEGDDkSs038RIM4MdwmEFL3lTjYihnVTI7PGqxq2X+XHCjo3FBh7nu1BspocB8qQYbiuTRMvaWATYb3uEfwc4tl6caO04vAWmauj90FjgNKNcKSxibZyYobRtcjNzoRUtHNP4IKqr5eGmBSYwjCWwRZe9BGzZIcuvYEnuzqHCp+ppBxRBS5ml3APchRpCjR39V9A85qa5I34fGaKlwWwj+dBQUtkyZTKZWCnIxx0wRRkRq6GRkH7Si5/rS7Sbl9r4J0Fwx3kDG2iAWOpPmcH5o+j7+BonG+4h/BzvbeUxKNhHilqM24UQS1g/m0i7iDvcRh2hrKdYD2KBzm+5/+cqY15f340lKGnjEk4+J6CmJZWLaFypDLpb+DP6AxCBjRGqKOJAYiQP6QqZJhk5dPoLl8sOBziMX3Ci0kqE4D6QGE9IQO4yxmBUb8jm1P253DCo5trsXdc2Ft2Yi7jjmsCBdRNqBLjRlsZ/Y9P54DCFATyIEpTKjLnl4rdm07wQP2mBWLP1h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tong Tiangen <tongtiangen@huawei.com>

The copy_mc_to_kernel() helper is memory copy implementation that handles
source exceptions. It can be used in memory copy scenarios that tolerate
hardware memory errors(e.g: pmem_read/dax_copy_to_iter).

Currently, only x86 and ppc support this helper, Add this for ARM64 as
well, if ARCH_HAS_COPY_MC is defined, by implementing copy_mc_to_kernel()
and memcpy_mc() functions.

The optimized memcpy template copies head and tail blocks out of order and
does not maintain a current destination pointer on every load path. After
a partially completed copy, using the original destination to calculate
the residual can therefore report the entire input length again.

Use the forward copy template shared with the uaccess code instead. Every
completed store advances dst, so the exception exit can calculate the
residual as end - dst. The MOPS main/epilogue fixup converts the Option A
register state to the current destination before the same calculation.
Use forward-only CPYF operations: direction-selecting CPY operations may
choose backward even for non-overlapping inputs, which would invalidate
this residual calculation. This also avoids changing the normal optimized
memcpy implementation.

MOPS copy instructions in the MC variant use EX_TYPE_KACCESS_SEA fixups
like the regular load instructions, but the handler accepts source reads
only and rejects destination writes.

Define __HAVE_ARCH_MEMCPY_MC and its declarations/macros only when
CONFIG_ARCH_HAS_COPY_MC is enabled. Otherwise KASAN generic/SW builds would
include the memcpy_mc() wrapper while memcpy_mc.o is not linked, leaving an
undefined __memcpy_mc reference.

Qoder, an AI coding assistant, helped identify the configuration-dependent
link failure and residual-byte bug, redesign the forward-progress copy path
and review the MOPS descriptions.

Signed-off-by: Tong Tiangen <tongtiangen@huawei.com>
Signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/arm64/include/asm/string.h  |  9 ++++
 arch/arm64/include/asm/uaccess.h | 17 +++++++
 arch/arm64/lib/Makefile          |  2 +-
 arch/arm64/lib/memcpy_mc.S       | 84 ++++++++++++++++++++++++++++++++
 mm/kasan/shadow.c                | 12 +++++
 5 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/lib/memcpy_mc.S

diff --git a/arch/arm64/include/asm/string.h b/arch/arm64/include/asm/string.h
index 3a3264ff47b9..ac425e2c9744 100644
--- a/arch/arm64/include/asm/string.h
+++ b/arch/arm64/include/asm/string.h
@@ -35,6 +35,12 @@ extern void *memchr(const void *, int, __kernel_size_t);
 extern void *memcpy(void *, const void *, __kernel_size_t);
 extern void *__memcpy(void *, const void *, __kernel_size_t);
 
+#ifdef CONFIG_ARCH_HAS_COPY_MC
+#define __HAVE_ARCH_MEMCPY_MC
+extern unsigned long memcpy_mc(void *, const void *, __kernel_size_t);
+extern unsigned long __memcpy_mc(void *, const void *, __kernel_size_t);
+#endif
+
 #define __HAVE_ARCH_MEMMOVE
 extern void *memmove(void *, const void *, __kernel_size_t);
 extern void *__memmove(void *, const void *, __kernel_size_t);
@@ -57,6 +63,9 @@ void memcpy_flushcache(void *dst, const void *src, size_t cnt);
  */
 
 #define memcpy(dst, src, len) __memcpy(dst, src, len)
+#ifdef CONFIG_ARCH_HAS_COPY_MC
+#define memcpy_mc(dst, src, len) __memcpy_mc(dst, src, len)
+#endif
 #define memmove(dst, src, len) __memmove(dst, src, len)
 #define memset(s, c, n) __memset(s, c, n)
 
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..734dde180a5a 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -498,5 +498,22 @@ static inline size_t probe_subpage_writeable(const char __user *uaddr,
 }
 
 #endif /* CONFIG_ARCH_HAS_SUBPAGE_FAULTS */
+#ifdef CONFIG_ARCH_HAS_COPY_MC
+/**
+ * copy_mc_to_kernel - memory copy that handles source exceptions
+ *
+ * @to:		destination address
+ * @from:	source address
+ * @size:	number of bytes to copy
+ *
+ * Return 0 for success, or bytes not copied.
+ */
+static inline unsigned long __must_check
+copy_mc_to_kernel(void *to, const void *from, unsigned long size)
+{
+	return memcpy_mc(to, from, size);
+}
+#define copy_mc_to_kernel copy_mc_to_kernel
+#endif
 
 #endif /* __ASM_UACCESS_H */
diff --git a/arch/arm64/lib/Makefile b/arch/arm64/lib/Makefile
index f7952eb7fb8c..cdb866ca71e7 100644
--- a/arch/arm64/lib/Makefile
+++ b/arch/arm64/lib/Makefile
@@ -11,7 +11,7 @@ lib-y		:= clear_user.o delay.o copy_from_user.o		\
 
 lib-$(CONFIG_ARCH_HAS_UACCESS_FLUSHCACHE) += uaccess_flushcache.o
 
-lib-$(CONFIG_ARCH_HAS_COPY_MC) += copy_mc_page.o
+lib-$(CONFIG_ARCH_HAS_COPY_MC) += copy_mc_page.o memcpy_mc.o
 
 obj-$(CONFIG_FUNCTION_ERROR_INJECTION) += error-inject.o
 
diff --git a/arch/arm64/lib/memcpy_mc.S b/arch/arm64/lib/memcpy_mc.S
new file mode 100644
index 000000000000..c7a217808fee
--- /dev/null
+++ b/arch/arm64/lib/memcpy_mc.S
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2013 ARM Ltd.
+ * Copyright (C) 2013 Linaro.
+ *
+ * This code is based on glibc cortex strings work originally authored by Linaro
+ * be found @
+ *
+ * http://bazaar.linaro.org/linaro-toolchain-dev/cortex-strings/trunk/
+ * files/head:/src/aarch64/
+ */
+
+#include <linux/linkage.h>
+#include <asm/assembler.h>
+#include <asm/cache.h>
+#include <asm/asm-uaccess.h>
+
+/*
+ * Copy a buffer from src to dest (alignment handled by the hardware)
+ *
+ * Parameters:
+ *	x0 - dest
+ *	x1 - src
+ *	x2 - n
+ * Returns:
+ *	x0 - bytes not copied
+ */
+	.macro ldrb1 reg, ptr, val
+	KERNEL_SEA(9997f, ldrb  \reg, [\ptr], \val)
+	.endm
+
+	.macro strb1 reg, ptr, val
+	strb \reg, [\ptr], \val
+	.endm
+
+	.macro ldrh1 reg, ptr, val
+	KERNEL_SEA(9997f, ldrh  \reg, [\ptr], \val)
+	.endm
+
+	.macro strh1 reg, ptr, val
+	strh \reg, [\ptr], \val
+	.endm
+
+	.macro ldr1 reg, ptr, val
+	KERNEL_SEA(9997f, ldr \reg, [\ptr], \val)
+	.endm
+
+	.macro str1 reg, ptr, val
+	str \reg, [\ptr], \val
+	.endm
+
+	.macro ldp1 reg1, reg2, ptr, val
+	KERNEL_SEA(9997f, ldp \reg1, \reg2, [\ptr], \val)
+	.endm
+
+	.macro stp1 reg1, reg2, ptr, val
+	stp \reg1, \reg2, [\ptr], \val
+	.endm
+
+	.macro cpy1 dst, src, count
+	.arch_extension mops
+	KERNEL_SEA(9997f, cpyfp [\dst]!, [\src]!, \count!)
+	KERNEL_SEA(9996f, cpyfm [\dst]!, [\src]!, \count!)
+	KERNEL_SEA(9996f, cpyfe [\dst]!, [\src]!, \count!)
+	.endm
+
+end	.req	x5
+SYM_FUNC_START(__memcpy_mc)
+	add	end, x0, x2
+#include "copy_template.S"
+	mov	x0, #0
+	ret
+
+	// Exception fixups
+9996:	b.cs	9997f
+	// Registers are in Option A format
+	add	dst, dst, count
+9997:	sub	x0, end, dst			// bytes not copied
+	ret
+SYM_FUNC_END(__memcpy_mc)
+
+EXPORT_SYMBOL(__memcpy_mc)
+SYM_FUNC_ALIAS_WEAK(memcpy_mc, __memcpy_mc)
+EXPORT_SYMBOL(memcpy_mc)
diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a04543..da21a13151b9 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -79,6 +79,18 @@ void *memcpy(void *dest, const void *src, size_t len)
 }
 #endif
 
+#ifdef __HAVE_ARCH_MEMCPY_MC
+#undef memcpy_mc
+unsigned long memcpy_mc(void *dest, const void *src, size_t len)
+{
+	if (!kasan_check_range(src, len, false, _RET_IP_) ||
+	    !kasan_check_range(dest, len, true, _RET_IP_))
+		return len;
+
+	return __memcpy_mc(dest, src, len);
+}
+#endif
+
 void *__asan_memset(void *addr, int c, ssize_t len)
 {
 	if (!kasan_check_range(addr, len, true, _RET_IP_))
-- 
2.47.3


