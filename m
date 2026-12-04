Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DBC4606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iQaiT2fo
Received: by kanga.kvack.org (Postfix)
	id 438866B05BA; Fri,  4 Dec 2026 04:00:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E8B56B05BB; Fri,  4 Dec 2026 04:00:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B0B46B05BC; Fri,  4 Dec 2026 04:00:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B68B6B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:00:05 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AB088402EC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:04 +0000 (UTC)
X-FDA: 85505703528.04.C673542
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1615C40007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:01 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=iQaiT2fo;
	spf=pass (imf17.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374803;
	b=MOKWJnS9PkFGmoWJTCXnY34+kAJzeCcgg6MK3CVWGM5ksEO31Dvvd5IFofDkwqd7IVzhJ2
	uf5IyGLBTPtm5UrHEgcX4yB78bSBMejtrSqhzPITxKQsxreguqIVDZNfwWw8r2UMWiYGBO
	gwKnUVfhq2uOLqO0ZoAQQ/DHULq0Ruc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
	b=etiPaxD0rRPdgAg8t6yxVZYEB2WDYUQILiG42pLUo4Psf3YEOJgVqUi2eOzjXwp9KkVVDT
	382YI8NJsj3XoQS7i6K6KzghleXDlK6Z6wIukh+kppSaG25I6+YA6tZnwOwI/AzMP4dU8G
	5nLtSbSP+Gr8yJ0opklmDcJVQkocSfs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=iQaiT2fo;
	spf=pass (imf17.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so360855b3a.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374801; x=1796979601; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
        b=iQaiT2foPAn+7ycj/6BDf74ulIy8Esr//UiW7LbvbWRweCn6bjV9cCsKRkbAxd3Sn3
         dGZkXDLTMvLDZJNGhOgglSo+PM32Hb0D60kfCD11W4w+JIpjbEzwySSDSEpsZiIMRd+c
         0xUX775mzqdZaDHGKAmEMIoomkm/iDBtuFMKOwgooUxVIjLBDTJobKW+AGpgtZPr6hV0
         RP8Ec6MGxgN4nkiLSYgL5oFMlYiqiNSd/s8c+EDgwgGiClpz5AiX74Nj1maoiH54KhSb
         C5FBiImSfYgllPEnSGELb0MAUassaPY05de3CgZ2t6zkZ9+ZehSpCDTTQ6X1wd6nQESB
         Hc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374801; x=1796979601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
        b=Z4Ms4GPA2FUYiROicmP2ApPUV4De0kiEcS/T2XQbTNModxmDHF3HnLHKSYe4x0cmZ/
         b9ejhZYIqH37NQBMPyOSVCjylzAMiVPSGg3Xo2Dn1NwNDWrseg2yZgHAQ3lu4hWg7qw6
         AZJvG8wYr1OPqv2t5vatVpSO3n0F/PIFDYAEBkOaDT1G057nON/04J7FoIA+HfF0Vn69
         clrPTkrKn1Ag2OVe7Ab6iUBquv+de14mDQ0gOVbtYQsCT1AWc45QfwBPAS4DU8RU8QpX
         PRr2OCejSVJjngX2XTKrtERDU87H0XSCOv80KXvedVMJIPrE3/+TR8vNRjd4u77oC8r9
         a36A==
X-Forwarded-Encrypted: i=1; AL+hErEkpUELVCHRUV8vnXFxp+3jdxnm5sE7FJwd9B0RjM6ZJXU22BMHlPM2DpvkuYt+XHnsMjbB+OG5Ow==@kvack.org
X-Gm-Message-State: APuU4Z+pXLEF4qBNh7sNsihzag0GhV2fiND1a/zi+7SPfA0fumI0eO2C
	34ei8u4EdCACv0XczTQqUuYKN6wYaMDR6euam4x78HnQrPE8HZlW+1AKfNhmttd9W68=
X-Gm-Gg: AZFdTZfX2zKa7GdOror1IStKZuqUT6IlleJXtRCqOFRSUWLvv5S9QQtp/J5Y5tdIpt2
	/2Uwu19RBBkUjK3TB+OcGzwgwzLr0I8i/O92gIWPC3S3KFcwO4ZvW2jF4UTL6VxAtCPElv/55Zx
	b7Q1CatsmtWFti8ldIE8qYlHhDaMpVZl22jyw0SKRfiK/krbs0f5VTb/4DMN3mKm5Y+WPHisI5Y
	TEsdv7MOvjTormbWbIUt/DrZ2u7VKNToPxqQPM0P05U6/4PnFdccqUTxAnD3jluTwyhO2+mZ0DU
	X7HDF70fzDElg914hpIckJJ4zBePlskgiTNacRY19F525ULPLGDYRv4BmWD7o6lnrYE7FJ/yNLE
	YjlqIW6kUKFtDV9KJEN5Apc5IH6+MLv3QVyGuEDLoRmwZLXdQzzGJ+T9eYUuYea+l3HlSMNt0b4
	fHjYA2AlOE8TlaPDFOfbUv4iRY/v/ep57UkGDkSeLrW+tjKX5khJ/oX71bT6PyvB+40z07EtgEW
	89gtAIyExIT0RNIQNVxQBSl1/YxEIFI+ls748GtY6DBBRfI755c7LD47b7l73yWAuKWL1/Vt+6t
	wyVzel79yZKW5syg7ImbB7p0g6mUE3h3yRnPozfnn8TC8io/0irmf9Ofd5XX3GQLMRwZVJ3Jzev
	0rHDV/DdeAp1t
X-Received: by 2002:a17:90b:1648:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b5e062264cmr1086497a91.25.1796374800673;
        Fri, 04 Dec 2026 01:00:00 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.00.59.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:00 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 01/10] riscv: store percpu offset into thread_info
Date: Fri,  4 Dec 2026 16:58:49 +0800
Message-Id: <20261204085859.42277-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1aji7szkjdwmd6x7qo8b6yjcj6bysau6
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1615C40007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796374801-115027
X-HE-Meta: U2FsdGVkX18Ng7x1oh3RbgGMWZT/xp5SLS42GOQn6NbR+KIz8mxg5WKqMB6X/XlHul6DhIBl63X3pBNfymffx6bPVQ6ytLiDSkm8W6ZWfeKuKbyZPGn435/CN1q1Ozjvv+5Ewtjro8PPGQJQ3SAnXAUE6Hax8AdStOI6kx/MX+j/VbCheCx6uRA1AgNRXeq/fpQS+FT3jsZZ2zvwcURe348aXbQa2evAbYZTZ2rgNRT4HLQ59Sh/1dyFJ/bnHAe+iQsoeCFnV3h75nPApuxSirkQpOagd/73QTt7IO24yZ6yj+aG7PoS9UbWyDRqe2ksjpocDEZr8PvuSn0CVi6DAQqL7slgRb4BHST6Xd5PD+dPnLYzOv1yMDJw+BujoVl4sqv2KN6ItAv/TKQHI0VWjTvGWEemC5sjqOowpHasrJnbxVNLjPT0d6aL4cfCm7+B1ZP0/Lv3kFdJgMk4ENZwMyeWy6tHwLE6swdwxj6xBQ9pCkik0V+EsnxnVwCVGjqCtiBQEPoDN9OaY1IbGD/PZBt77Fw2KFdv3YGMaqVMOOOkRO3opDBkRNG33Aa2agdoRGZRpjmSvDySu1qub5lcVZUPGWWjnr2GOL5J0fNuatLTOvyRsVVi1vDd2gRarXyZOU39z1GfxXVQ3EPP7oljZShSo/CFBo7CWsWuDh1eaegeXcIqiPj86VwuTRczdWJ7v1BZC19bPOIdx8sNlei2ZgwUY1Sj4q/7Vbt0uz5n0EFWifkVrRcbQY06yVPMHyo90z4IhPc9hQbBllvuFlTpAEtpn5x2Dps6eJhI5o4zj+ARwdkiSewMeYqeO8sDyxkiIzEGue7B5l1FN5JhbSXdvYFw0qATKg+gPfRg7H23E/wdMv0Vi0/y0G4ocjzcR4i60Mg14LFerNBzRDkuYzXwHJBciTHqpU4Zf3XsDpzJK/nfMGYPAbyH+kWQHmq3HXD7AecLSAN9ttRvuyUDekM
 hCPM5nrg
 xRkf+aE8haCRn/Sj+B3+Njb9uu3NvJ0xxnMNRPyRP5WPb3r8PQYarRBFqZXXxq0kJ4J2/h6thiMQ5I7uu1ufY5Lsk7U5q3tn+OhYV99IfziFhRovMjK29w2dDlBy/KkhBFWGN7Q9rzVfWCf1HCcSYAmuqrgVK407WEmvqEQ0UJBay/Vi4knPbD5wKXhHHg27PwbssMmHmZpSynQHgYo26SEh5bJ1bk9uV5CY7UNzdg1cEEKXMcLiCFYzZrkSKq59rp5lkdzIluX/rfjbVaEcfqnwvgewUsX1rHemqS4OM5IC8MYwtESjXLLxcavQu9Ij5SZ4AnynGho/4gxLeALzkkdwD9JK+ehFpKsa04PXRI0v4nTBhpc//IHx7u8GMZWau0t07GGL8aOMTBkOBVnBW1You1FIap6XXm2eDUSdrYwPpFO89iV9+uU/rq8nr+nsFqpjxeZdof/fB0MXHw5SXhc1QktwEI6nbHgO9DTGzx22Ob6EaB/JCkDklma/EMpMSEsPxplSX8Gs8tDfspYdggHAdU5Vkn/9K06dqF9e5HaXJlqrRR7blU+ko2KSfaJM0YbYqXUcGFBSzKIm0YhknL8lzo0r7XUYhjVH+hNmrUR+UKeKdOsM8V7G7pOIBnEpiMtxFnI5U4J5YgE0YkxAoh73a0YOCv5rUnzX0ylOqI4rQsjmx+Fd1RkYUWTPq6DNbAhdjyhwdH6Y4a4rmh84nlOq+H9Hd0dGVSuXnYrqqv3gXdq+qzNqgzxfkUMdBIEWkcDgaguqaL/DGQmY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V currently derives the current per-CPU offset from the CPU number
and __per_cpu_offset[]. Cache it in thread_info so per-CPU accesses can
load the offset directly.

Initialize the cached offset for the boot and secondary CPUs, and
propagate it across context switches. Set it before each secondary CPU
startup, including parallel bringup and CPU hotplug.

Link: https://lists.riscv.org/g/tech-privileged/topic/risc_v_tech_arch_review/113437553?page=2
Link: https://lore.kernel.org/r/20260826012457.ig3rfmji7vywf6kc@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         |  6 +-----
 arch/riscv/include/asm/percpu.h      | 16 ++++++++++++++++
 arch/riscv/include/asm/switch_to.h   |  9 +++++++++
 arch/riscv/include/asm/thread_info.h |  5 ++++-
 arch/riscv/kernel/asm-offsets.c      |  4 +++-
 arch/riscv/kernel/smpboot.c          | 10 +++++++++-
 arch/riscv/net/bpf_jit_comp64.c      | 15 ++-------------
 7 files changed, 44 insertions(+), 21 deletions(-)
 create mode 100644 arch/riscv/include/asm/percpu.h

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index b8bf842d4c136..06ac38f733b0a 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -92,11 +92,7 @@
 
 #ifdef CONFIG_SMP
 .macro asm_per_cpu dst sym tmp
-	lw    \tmp, TASK_TI_CPU_NUM(tp)
-	slli  \tmp, \tmp, RISCV_LGPTR
-	la    \dst, __per_cpu_offset
-	add   \dst, \dst, \tmp
-	REG_L \tmp, 0(\dst)
+	REG_L \tmp, TASK_TI_PCPU_OFFSET(tp)
 	la    \dst, \sym
 	add   \dst, \dst, \tmp
 .endm
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
new file mode 100644
index 0000000000000..bbb88a42b48f8
--- /dev/null
+++ b/arch/riscv/include/asm/percpu.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __ASM_PERCPU_H
+#define __ASM_PERCPU_H
+
+#include <linux/thread_info.h>
+
+#include <asm/current.h>
+
+#ifdef CONFIG_SMP
+#define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
+#endif
+
+#include <asm-generic/percpu.h>
+
+#endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..1b11c79847610 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -107,6 +107,14 @@ static inline void __switch_to_envcfg(struct task_struct *next)
 			:: "r" (next->thread.envcfg) : "memory");
 }
 
+static inline void __switch_to_pcpu_offset(struct task_struct *prev,
+					   struct task_struct *next)
+{
+#ifdef CONFIG_SMP
+	next->thread_info.pcpu_offset = prev->thread_info.pcpu_offset;
+#endif
+}
+
 extern struct task_struct *__switch_to(struct task_struct *,
 				       struct task_struct *);
 
@@ -143,6 +151,7 @@ do {							\
 	if (switch_to_should_flush_icache(__next))	\
 		local_flush_icache_all();		\
 	__switch_to_envcfg(__next);			\
+	__switch_to_pcpu_offset(__prev, __next);		\
 	((last) = __switch_to(__prev, __next));		\
 } while (0)
 
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9eca..523e95c1eedb8 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -53,6 +53,7 @@
 struct thread_info {
 	unsigned long		flags;		/* low level flags */
 	int                     preempt_count;  /* 0=>preemptible, <0=>BUG */
+	int			cpu;
 	/*
 	 * These stack pointers are overwritten on every system call or
 	 * exception.  SP is also saved to the stack it can be recovered when
@@ -60,8 +61,10 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	int			cpu;
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
+#ifdef CONFIG_SMP
+	unsigned long		pcpu_offset;
+#endif
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9f..50fdfe75eaf78 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -38,6 +38,9 @@ void asm_offsets(void)
 	OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
+#ifdef CONFIG_SMP
+	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+#endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -50,7 +53,6 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_A2, task_struct, thread_info.a2);
 #endif
 
-	OFFSET(TASK_TI_CPU_NUM, task_struct, thread_info.cpu);
 #ifdef CONFIG_RISCV_USER_CFI
 	OFFSET(TASK_TI_CFI_STATE, task_struct, thread_info.user_cfi_state);
 	OFFSET(TASK_TI_USER_SSP, task_struct, thread_info.user_cfi_state.user_shdw_stk);
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a40f0c47a238d 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -177,6 +177,10 @@ void __init setup_smp(void)
 
 static int start_secondary_cpu(int cpu, struct task_struct *tidle)
 {
+	/* The idle task is reused across CPU hotplug. */
+	tidle->thread_info.cpu = cpu;
+	tidle->thread_info.pcpu_offset = per_cpu_offset(cpu);
+
 	if (cpu_ops->cpu_start)
 		return cpu_ops->cpu_start(cpu, tidle);
 
@@ -192,7 +196,6 @@ int arch_cpuhp_kick_ap_alive(unsigned int cpu, struct task_struct *tidle)
 int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 {
 	int ret;
-	tidle->thread_info.cpu = cpu;
 
 	ret = start_secondary_cpu(cpu, tidle);
 	if (!ret) {
@@ -210,6 +213,11 @@ int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 }
 #endif
 
+void __init smp_prepare_boot_cpu(void)
+{
+	__my_cpu_offset = per_cpu_offset(smp_processor_id());
+}
+
 void __init smp_cpus_done(unsigned int max_cpus)
 {
 }
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index 7d15617aee1ba..b7b2429f31be4 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -12,7 +12,6 @@
 #include <linux/smp.h>
 #include <asm/text-patching.h>
 #include <asm/cfi.h>
-#include <asm/percpu.h>
 #include "bpf_jit.h"
 
 /*
@@ -1553,15 +1552,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 			if (rd != rs)
 				emit_mv(rd, rs, ctx);
 #ifdef CONFIG_SMP
-			/* Load current CPU number in T1 */
-			emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu),
+			emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset),
 				RV_REG_TP, ctx);
-			/* Load address of __per_cpu_offset array in T2 */
-			emit_addr(RV_REG_T2, (u64)&__per_cpu_offset, extra_pass, ctx);
-			/* Get address of __per_cpu_offset[cpu] in T1 */
-			emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-			/* Load __per_cpu_offset[cpu] in T1 */
-			emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
 			/* Add the offset to Rd */
 			emit_add(rd, rd, RV_REG_T1, ctx);
 #endif
@@ -2228,10 +2220,7 @@ static void emit_priv_stack_frame(struct rv_jit_context *ctx)
 	fp += round_up(ctx->prog->aux->stack_depth, STACK_ALIGN);
 	emit_imm(RV_REG_S5, fp, ctx);
 #ifdef CONFIG_SMP
-	emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu), RV_REG_TP, ctx);
-	emit_imm(RV_REG_T2, (u64)__per_cpu_offset, ctx);
-	emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-	emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
+	emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset), RV_REG_TP, ctx);
 	emit_add(RV_REG_S5, RV_REG_S5, RV_REG_T1, ctx);
 #endif
 }
-- 
2.39.5


