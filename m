Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30395606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WT9OOBD2
Received: by kanga.kvack.org (Postfix)
	id 4C80F6B05BB; Fri,  4 Dec 2026 20:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49FD76B05BD; Fri,  4 Dec 2026 20:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B5EB6B05BE; Fri,  4 Dec 2026 20:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C1F9B6B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:25:23 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 545B4806B0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:18 +0000 (UTC)
X-FDA: 85508186316.12.B816CF8
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf04.hostedemail.com (Postfix) with ESMTP id 944E740005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:25:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WT9OOBD2;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf04.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433916;
	b=JxX0UcYI4IVRivetq7ghU/pWC6YYD5ioE7rH1jxljUIl4U8rAZ5pru3FyHHMFGpxRPzoxT
	FofUi/C1LsN2sRVeHIIgJY2XFRt6Tavg01TkmI1dnFnFVtho2GD0mms4D8YRC08GX1+9wm
	rW6OHghUpLP5T9FZaqbmjcmv7Qv1TgM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433916;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/7U0hgxARFnE+H27qw8JNzb4/AFjqkuuXPs0ldlv+XU=;
	b=6KRFoPxoxL1aikguWMdgoskWtyAQOzOmIXFhd8G04w5fdQphN6EZTZUZUVrJoQn/IMRBus
	Qg0h4BXxejAeaY3UAn+V0JwWELdB5wFnsdG18jEfBpuHJLtfnQ/v6VQZXymK4CdkrHMo4y
	mRQmo/N6SEKwU7XWM/DSpzKMmP4JZpQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WT9OOBD2;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf04.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433913; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/7U0hgxARFnE+H27qw8JNzb4/AFjqkuuXPs0ldlv+XU=;
	b=WT9OOBD2uVbJOHUUygXB2VGBPCPXc5w1J463bZ8fBvdxdOT7EDbbWju9WkZVFnVJno6xO+zOnZChnnJVVfOzCum97sRZKrS5PkBgrjIestFseFoPO4OSDJy5CBs+PViAJcwj5zf7oFljz1ld6S4lv7/ZCDq9rc6K8uWS8tJHMXc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISF7Q_1796433908;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF7Q_1796433908 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:10 +0800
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
Subject: [PATCH v16 4/9] arm64: enable recover from synchronous external abort in kernel context
Date: Sat,  5 Dec 2026 09:24:29 +0800
Message-ID: <20261205012435.1406255-5-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: egbe7dd8dochbua5stxfrq5kombf1abt
X-Rspamd-Queue-Id: 944E740005
X-HE-Tag: 1796433915-884749
X-HE-Meta: U2FsdGVkX1+hVxVLbOWQQTvSDeoz5BPraMFPQzR32z2Ua85WNTTXm1L+An9vSbkQFc0Z6aLc/pNJV7YCPyhdxMzURx3N5r+T2Xk0RmEbDag2IuVRKDStM1UVq9PU7L/8TpR1uw2kBKgUJDenUlb5DOZm/n3nxfFCPQwvgTVfvCYlrAMTD/s4OOD5ulmjk3Kp84EuHHz9rZpcLlDnGt+/ju9tCmfhITDOVJiOfWb20NKcBMnhCKpvxdXVO0XvPYwK6OAeOZbKWqjmQVn55UMxmNf09/eZ0dNDoPVFF1i4rXd9N4+GI0NFOYQ06F8zM+4naH1TDRsR6FQ4LhXLcWmlI6QAK2w8kFrtg8GurbUnjObDiXuNR2lC/NAJjaQ39f0xKFFUxqbPsTwVB1WukPocyxE86Nns3kmJEblK52hefEyDSO1LRV0qu03GgAF+ofaWLG63dyph9++8iK58dJpTLmUIVAdHY6nkI7ap5PY6DW+xb5mMgBZSYfsxhOSafjvHF6jqi+PKTsfko8v/6IEc7AdC1Qz4f0IUoLxGA956NIT/bSHtBeI6lt4HMUwiqiYdG+JBUfcLW9ItJXzr5baP+8VAYAR7+Kl8DSQLwDEKb60pozVxPuHxT3k6eE63A2NeLnSmM7o/eyG+A0Wq8ElWab/A+8CRVKlxQs+xU+oML2W6NRvdzuJ/o29ag4w5CeDK47zEXghmSfRaueiZtLN+B+Xzfu3T2+BWyyriPj7REB+/6ojEqyeYZVWF6GpNZKhXHgF7RZuSnmKlbQIGt9HAT0nsa+WVvbdmwDxiZc9csMK/z0IgoNjgzQDX/ZDQvQTGF5UZ46T+AcIxR8A38V05vCaSRlofNFNFqXnGoNZH0BuyNFvN46SxSGlAJGRNLNjPO7LEEowtwo+wB7Q0PVWyJOlp1s2Mgwveo9CvZxlA4Ap3M8LnPOFJOIv5UujxNKu0FPVXOWLZV7ocFX43SGA
 OOOYEkmY
 g4U6KC2CW9gmzJMgO2QhEP6paWcM9STx2tDma/8F0Lik1+eaIgyWpq1KdEo9ZPpVrmQL7Gz/eGJH64Cxuz9ZvVND5oRFY5+lcQIiFhYjRdza7NHCwrUraPfUkvfzY1kKAnNa3J1kcNkwWn6bGEaFH6ly2pw4DHacfwkN/zeKfJXLLTaipZTyiGBe9qgWbQLQ7twgm+rXFOGugEEkjI9t1jWQM+gBne0b9trePMXnvOQ0Dna9EnV1txLp9H0ihtcfa2qvWv8VlcNV4JiNPI7HYffRH2QfS054bWMdpF3ubYPZo03ocAHzl12E5Klg4I2UUtwA8T6N6mJHJCoRvOf56Le/8H0u2rACOxkaNcmjUGqRLjqHfuMe77aWhkI7ISiFJ//1S9t3HYQ9r/GBhC7+ekuuGTWPwV0FDTnwjyFDRuNS6vBZ1GKl4OOMzqdcIp1E3hSlH+K714PIh/Gzrps8p2CKlGmIe9pc22GfdcMr2bui8l24CUf/ntLPtI0O+h113XJcKkvPeDUdHMN3o6/KpACD3aspW4h+71F7lKv82IdVx4x83RZRfIYDeSmA2qekPrxuQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruidong Tian <tianruidong@linux.alibaba.com>

For the arm64 kernel, when it processes hardware memory errors for
synchronize notifications(do_sea()), if the errors is consumed within the
kernel, the current processing is panic. However, it is not optimal.

Take copy_from/to_user for example, If ld* triggers a memory error, even in
kernel mode, only the associated process is affected. Killing the user
process and isolating the corrupt page is a better choice.

Add new fixup type EX_TYPE_KACCESS_SEA to identify insn that can recover
from memory errors triggered by access to kernel memory, and this fixup
type is used in __arch_copy_to_user(), This make the regular copy_to_user()
will handle kernel memory errors.

[Ruidong: modify subject and rename EX_TYPE_KACCESS_ERR_ZERO_MEM_ERR to
EX_TYPE_KACCESS_SEA]

Also reject EX_TYPE_KACCESS_SEA in insn_may_access_user(). These entries
mark kernel source accesses, not user accesses. Treating them as uaccess
could route a TTBR0/PAN fault through user fault handling instead of
preserving the kernel-access checks.

A successful GHES claim is not sufficient to skip a kernel instruction.
Only an exact EL1 data abort with FSC_EXTABT, no S1PTW and SET=0 is
eligible for an explicit SEA fixup. SET=0 means UER on RAS systems and is
RES0 on non-RAS systems; UC, UEO and other encodings are rejected. UEO
support is left for a separate RAS-version-aware change with
fault-injection coverage. Instruction aborts, table-walk/parity errors and
faults without a suitable handler continue through the existing failure
path. Do not use the SError-only AET encoding for this decision.

Pass the real ESR to fixup_exception_me() and handle EX_TYPE_UACCESS_CPY
with the existing direction-aware handler. The SEA-only path additionally
accepts copy_to_user's kernel source read, matching its scalar path;
copy_from_user's kernel destination and all ordinary translation faults
remain unchanged. MOPS usercopy faults bypass the single-byte try-harder
path so a zero-progress fault cannot repeat the same access.

This bypass applies to ordinary MOPS faults as well: a zero-progress fault
may return the full residual instead of first retrying one byte. This is an
intentional conservative change to avoid repeating an SEA. Scalar faults
retain the existing try-harder behavior.

EX_TYPE_KACCESS_SEA accepts source reads only. In particular, a MOPS
destination write is not implicitly recovered by annotating the whole copy
instruction.

Qoder, an AI coding assistant, helped review the extable type usage and
TTBR0/PAN negative path, restrict the recoverable SEA/SET conditions, and
review the MOPS uaccess direction and repeated-fault paths.

Signed-off-by: Tong Tiangen <tongtiangen@huawei.com>
Signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/arm64/include/asm/asm-extable.h |  5 +++
 arch/arm64/include/asm/asm-uaccess.h |  4 +++
 arch/arm64/include/asm/extable.h     |  1 +
 arch/arm64/lib/copy_from_user.S      |  6 ++--
 arch/arm64/lib/copy_to_user.S        | 16 +++++-----
 arch/arm64/mm/extable.c              | 47 +++++++++++++++++++++++++---
 arch/arm64/mm/fault.c                | 38 +++++++++++++++++-----
 7 files changed, 96 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/include/asm/asm-extable.h b/arch/arm64/include/asm/asm-extable.h
index 06b19023939b..8450ec5a3af6 100644
--- a/arch/arm64/include/asm/asm-extable.h
+++ b/arch/arm64/include/asm/asm-extable.h
@@ -10,6 +10,7 @@
 #define EX_TYPE_ACCESS_ERR_ZERO		2
 #define EX_TYPE_UACCESS_CPY		3
 #define EX_TYPE_LOAD_UNALIGNED_ZEROPAD	4
+#define EX_TYPE_KACCESS_SEA		5
 
 /* Data fields for EX_TYPE_ACCESS_ERR_ZERO */
 #define EX_DATA_REG_ERR_SHIFT	0
@@ -76,6 +77,10 @@
 	__ASM_EXTABLE_RAW(\insn, \fixup, EX_TYPE_UACCESS_CPY, \uaccess_is_write)
 	.endm
 
+	.macro          _asm_extable_kaccess_sea, insn, fixup
+	__ASM_EXTABLE_RAW(\insn, \fixup, EX_TYPE_KACCESS_SEA, 0)
+	.endm
+
 #else /* __ASSEMBLER__ */
 
 #include <linux/stringify.h>
diff --git a/arch/arm64/include/asm/asm-uaccess.h b/arch/arm64/include/asm/asm-uaccess.h
index 12aa6a283249..27bf8edbf597 100644
--- a/arch/arm64/include/asm/asm-uaccess.h
+++ b/arch/arm64/include/asm/asm-uaccess.h
@@ -57,6 +57,10 @@ alternative_else_nop_endif
 	.endm
 #endif
 
+#define KERNEL_SEA(l, x...)			\
+9999:	x;					\
+	_asm_extable_kaccess_sea	9999b, l
+
 #define USER(l, x...)				\
 9999:	x;					\
 	_asm_extable_uaccess	9999b, l
diff --git a/arch/arm64/include/asm/extable.h b/arch/arm64/include/asm/extable.h
index 9dc39612bdf5..87fba582b5a7 100644
--- a/arch/arm64/include/asm/extable.h
+++ b/arch/arm64/include/asm/extable.h
@@ -48,4 +48,5 @@ bool ex_handler_bpf(const struct exception_table_entry *ex,
 #endif /* !CONFIG_BPF_JIT */
 
 bool fixup_exception(struct pt_regs *regs, unsigned long esr);
+bool fixup_exception_me(struct pt_regs *regs, unsigned long esr);
 #endif
diff --git a/arch/arm64/lib/copy_from_user.S b/arch/arm64/lib/copy_from_user.S
index 400057d607ec..04f152ff5b03 100644
--- a/arch/arm64/lib/copy_from_user.S
+++ b/arch/arm64/lib/copy_from_user.S
@@ -54,7 +54,7 @@
 
 	.macro cpy1 dst, src, count
 	.arch_extension mops
-	USER_CPY(9997f, 0, cpyfprt [\dst]!, [\src]!, \count!)
+	USER_CPY(9998f, 0, cpyfprt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 0, cpyfmrt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 0, cpyfert [\dst]!, [\src]!, \count!)
 	.endm
@@ -69,9 +69,11 @@ SYM_FUNC_START(__arch_copy_from_user)
 	ret
 
 	// Exception fixups
-9996:	b.cs	9997f
+	// MOPS faults skip the zero-progress retry to avoid repeating an SEA.
+9996:	b.cs	9998f
 	// Registers are in Option A format
 	add	dst, dst, count
+	b	9998f
 9997:	cmp	dst, dstin
 	b.ne	9998f
 	// Before being absolutely sure we couldn't copy anything, try harder
diff --git a/arch/arm64/lib/copy_to_user.S b/arch/arm64/lib/copy_to_user.S
index 819f2e3fc7a9..451bfeb0143b 100644
--- a/arch/arm64/lib/copy_to_user.S
+++ b/arch/arm64/lib/copy_to_user.S
@@ -20,7 +20,7 @@
  *	x0 - bytes not copied
  */
 	.macro ldrb1 reg, ptr, val
-	ldrb  \reg, [\ptr], \val
+	KERNEL_SEA(9998f, ldrb  \reg, [\ptr], \val)
 	.endm
 
 	.macro strb1 reg, ptr, val
@@ -28,7 +28,7 @@
 	.endm
 
 	.macro ldrh1 reg, ptr, val
-	ldrh  \reg, [\ptr], \val
+	KERNEL_SEA(9998f, ldrh  \reg, [\ptr], \val)
 	.endm
 
 	.macro strh1 reg, ptr, val
@@ -36,7 +36,7 @@
 	.endm
 
 	.macro ldr1 reg, ptr, val
-	ldr \reg, [\ptr], \val
+	KERNEL_SEA(9998f, ldr \reg, [\ptr], \val)
 	.endm
 
 	.macro str1 reg, ptr, val
@@ -44,7 +44,7 @@
 	.endm
 
 	.macro ldp1 reg1, reg2, ptr, val
-	ldp \reg1, \reg2, [\ptr], \val
+	KERNEL_SEA(9998f, ldp \reg1, \reg2, [\ptr], \val)
 	.endm
 
 	.macro stp1 reg1, reg2, ptr, val
@@ -53,7 +53,7 @@
 
 	.macro cpy1 dst, src, count
 	.arch_extension mops
-	USER_CPY(9997f, 1, cpyfpwt [\dst]!, [\src]!, \count!)
+	USER_CPY(9998f, 1, cpyfpwt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 1, cpyfmwt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 1, cpyfewt [\dst]!, [\src]!, \count!)
 	.endm
@@ -68,13 +68,15 @@ SYM_FUNC_START(__arch_copy_to_user)
 	ret
 
 	// Exception fixups
-9996:	b.cs	9997f
+	// MOPS faults skip the zero-progress retry to avoid repeating an SEA.
+9996:	b.cs	9998f
 	// Registers are in Option A format
 	add	dst, dst, count
+	b	9998f
 9997:	cmp	dst, dstin
 	b.ne	9998f
 	// Before being absolutely sure we couldn't copy anything, try harder
-	ldrb	tmp1w, [srcin]
+KERNEL_SEA(9998f, ldrb	tmp1w, [srcin])
 USER(9998f, sttrb tmp1w, [dst])
 	add	dst, dst, #1
 9998:	sub	x0, end, dst			// bytes not copied
diff --git a/arch/arm64/mm/extable.c b/arch/arm64/mm/extable.c
index 402c5db692ff..5ea013a3247c 100644
--- a/arch/arm64/mm/extable.c
+++ b/arch/arm64/mm/extable.c
@@ -30,6 +30,9 @@ bool insn_may_access_user(unsigned long addr, unsigned long esr)
 	switch (ex->type) {
 	case EX_TYPE_UACCESS_CPY:
 		return cpy_faulted_on_uaccess(ex, esr);
+	case EX_TYPE_KACCESS_SEA:
+		/* These entries mark kernel source accesses, not uaccess. */
+		return false;
 	default:
 		return true;
 	}
@@ -55,10 +58,14 @@ static bool ex_handler_access_err_zero(const struct exception_table_entry *ex,
 }
 
 static bool ex_handler_uaccess_cpy(const struct exception_table_entry *ex,
-				   struct pt_regs *regs, unsigned long esr)
+				   struct pt_regs *regs, unsigned long esr,
+				   bool allow_kernel_source)
 {
-	/* Do not fix up faults on kernel memory accesses */
-	if (!cpy_faulted_on_uaccess(ex, esr))
+	/* Only SEA may also accept copy_to_user's kernel source read. */
+	if (!cpy_faulted_on_uaccess(ex, esr) &&
+	    !(allow_kernel_source &&
+	      FIELD_GET(EX_DATA_UACCESS_WRITE, ex->data) &&
+	      !(esr & ESR_ELx_WNR)))
 		return false;
 
 	regs->pc = get_ex_fixup(ex);
@@ -101,10 +108,42 @@ bool fixup_exception(struct pt_regs *regs, unsigned long esr)
 	case EX_TYPE_ACCESS_ERR_ZERO:
 		return ex_handler_access_err_zero(ex, regs);
 	case EX_TYPE_UACCESS_CPY:
-		return ex_handler_uaccess_cpy(ex, regs, esr);
+		return ex_handler_uaccess_cpy(ex, regs, esr, false);
 	case EX_TYPE_LOAD_UNALIGNED_ZEROPAD:
 		return ex_handler_load_unaligned_zeropad(ex, regs);
+	/*
+	 * Kernel address faults (e.g. copy_to_user reading from kernel src).
+	 * Do not fixup here: a translation fault on a kernel address is a
+	 * kernel bug (e.g. NULL pointer dereference) and must oops.
+	 * Only SEA (hardware memory error) should be fixed up, which is
+	 * handled by fixup_exception_me() through the do_sea path.
+	 */
+	case EX_TYPE_KACCESS_SEA:
+		return false;
 	}
 
 	BUG();
 }
+
+bool fixup_exception_me(struct pt_regs *regs, unsigned long esr)
+{
+	const struct exception_table_entry *ex;
+
+	ex = search_exception_tables(instruction_pointer(regs));
+	if (!ex)
+		return false;
+
+	switch (ex->type) {
+	case EX_TYPE_ACCESS_ERR_ZERO:
+		return ex_handler_access_err_zero(ex, regs);
+	case EX_TYPE_UACCESS_CPY:
+		return ex_handler_uaccess_cpy(ex, regs, esr, true);
+	case EX_TYPE_KACCESS_SEA:
+		if (esr & ESR_ELx_WNR)
+			return false;
+		regs->pc = get_ex_fixup(ex);
+		return true;
+	}
+
+	return false;
+}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..d8ff65c86728 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -874,21 +874,43 @@ static int do_bad(unsigned long far, unsigned long esr, struct pt_regs *regs)
 	return 1; /* "fault" */
 }
 
+/*
+ * APEI claimed this as a firmware-first notification.
+ * Some processing deferred to task_work before ret_to_user().
+ */
+static int do_apei_claim_sea(struct pt_regs *regs, unsigned long esr)
+{
+	int ret;
+
+	ret = apei_claim_sea(regs);
+	if (ret)
+		return ret;
+
+	if (user_mode(regs))
+		return 0;
+
+	/* A GHES claim alone does not make a kernel exception safe to skip. */
+	if (!is_el1_data_abort(esr) ||
+	    (esr & ESR_ELx_FSC) != ESR_ELx_FSC_EXTABT ||
+	    (esr & ESR_ELx_S1PTW) ||
+	    (esr & ESR_ELx_SET_MASK))
+		return -ENOENT;
+
+	if (!fixup_exception_me(regs, esr))
+		return -ENOENT;
+
+	return 0;
+}
+
 static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
 {
 	const struct fault_info *inf;
 	unsigned long siaddr;
 
-	inf = esr_to_fault_info(esr);
-
-	if (user_mode(regs) && apei_claim_sea(regs) == 0) {
-		/*
-		 * APEI claimed this as a firmware-first notification.
-		 * Some processing deferred to task_work before ret_to_user().
-		 */
+	if (do_apei_claim_sea(regs, esr) == 0)
 		return 0;
-	}
 
+	inf = esr_to_fault_info(esr);
 	if (esr & ESR_ELx_FnV) {
 		siaddr = 0;
 	} else {
-- 
2.47.3


