Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBAC8606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h3uq3t2G
Received: by kanga.kvack.org (Postfix)
	id 9215A6B05BD; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F8AD6B05BE; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C0926B05BF; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4DF126B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:56:14 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5681C1C3F9F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:13 +0000 (UTC)
X-FDA: 85502821026.08.2CE7978
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	by imf11.hostedemail.com (Postfix) with ESMTP id E5E544000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=h3uq3t2G;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306171;
	b=B/7V9kwcZHKUwWDSsE4V7QUDu3t9XXBEb/110UZ/OvKQgPOOap1bKn8tr0vbOiZq2TLZe3
	+WqdMUeSfvAYcE4OmO3GdqViJryH3KpAIIOAOVPOMLZ84pdmgF5/uGonScs3UhUe6QdDIN
	t3iNdJW8StsiNUt6IKHoVFr85RN2N68=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
	b=43qooExmDyv3IB1F5tnZ9KRovQlYa+nCjauDb3Ydl+VtKFxgqa6dkUc4q+Zy9sPwb4OdZL
	K9G5N+npnmURsIiF97MVBOYIYFS1sV+0KywsycAo6y6/iwNI1lWNwdLqWvdN4hFO/H43la
	h4pfFiipcDTtysinmd1ajsL52ycqBxA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=h3uq3t2G;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so7140697b3a.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306170; x=1796910970; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=h3uq3t2GbPXb9i3iVGuVM5pKEkJDgRbrBOdGOJcwfLEx9NEuGWY+mSwn1+b8ZjVZux
         hcvmUjucY7U3sh7JEWSreGOqeqAkF1+MV40y0hPPprRaLycDltyiqscSa59fJD/kCO5n
         O+yVtK9aLLyCeH5sOTHRWX9yO7JmU8sXENAIllBjgtceFG7oAlUH30xZeHgW01IXXcPF
         uZ+4LJ4hG9iQKaiLtdKSmnua0MggKAFgi13nW0Lr5TnNaKdhfLZsSlQcprLAl96XAPjy
         Hi3HMVmn9FCLRtYG3Ml1jjGmPyWHH9gW9JGUnWwFZz9QiC9BxL50bSWXdb4arvLy5KXo
         w/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306170; x=1796910970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=Ux4EPdidETTd+zrB3lkoAJQ4qI2KG/uPgueKSk0nJscoEhOCDzhNDXFqJcB89M2REa
         g6k6vGc4Zhnl7CnE17HaZMWEwTu+L1qvXWpMEqV56klDnRyTk8VNHSash6+Y8YVRCrS6
         eWwLEVWGwjZmDm0l8eGM1ZzKqGXLvkKDPF7EvVWRfWCPmUQnkac69kYWY8WoN6h2cZ/j
         b4VHvkXkf7VTtl5hVzVntKhv5+wPSbpzyJqdC4wgy0Y3QL9u+jQ8SkUFHlV/v6fpFrQ9
         GEJXzRlduTXk0qsGioW6i6GKhBfafT7vqCwtBm4DooHDaIT5D6oSwnTKrG7gGiiL+ff0
         5HsA==
X-Forwarded-Encrypted: i=1; AL+hErHZPjWZ+HVyZ0hvh7Il7QiO9eCwvrGKSsgoIKOMe6Y0BjtFoFFBR2xnnXwOF2fMPIwKKxD4D/jxKA==@kvack.org
X-Gm-Message-State: APuU4Z8tog/Zcgzor6j0+Zo+QNbjMieV0yvRBrUxXWTfje8cG7696WFL
	ZQO3o/sFS/5Wocg9T42osVRN3x2H0ECN9H6SlmneZf98JO5NbF2SZEcHUw5kcvein0g=
X-Gm-Gg: AZFdTZdomogoL5wgkJMAF9hsIu13tq1NVTpE4Fw86K6FrDhCU1ip5BGGlqpTT5KSK6U
	a0vD1hTWVoXY3FIR5I6V6xS0LsHTlnll5OWFTGWwtvqhJpZ3HDdytw5DdWKdFtxTdysIxk006wx
	lIXBGtL7lbpLeTl/CMv+Y12kz7mi476G/oYX+DO7WCNR/XjkCJTwbUM4YDcKdEPGKTRiw/DwRkt
	rA5fqUZ2SgjoW6nrlj0zWXxPInj1G7/ls8QSO6nYPg6KfBgzeqaY1gll15uoawD2hNzuarcT7qJ
	7wSlq6+eW/2rdvr90TXaR04TuUeGlajC5DSJRrf2tm2Mn2dBYOWOEVK1WIDeox44t32R/xv14f6
	OEwtFupKaAqFpPHt0By2pf2MKlkBEPIGVqSaS20ebIAIbSFw4Spbj6Klh5oFC0vxKF66w8PydA0
	yK6AhGD2AmRiFWff/VgvJwhvZ03hEeny3FQ84QL9D+YO6A0kAqJvrw3GzdtjBR1IAzDdavryl3K
	3bF5YGHIBBOipJMPnR1jmlY94dJnRLUWZvFQY/KbblBUmTlYKoLFkLOw/KVcQpfagmlcvxGgZoA
	qF6jpKpUwI7zKvq87BjmCG0I9ey5XXJf7GtGV8/lYdxYNfogz+2nSwcIgIGWMbWiTVWOrjGPSCV
	Becs9jGjbqHsZNg==
X-Received: by 2002:a05:6a21:9191:b0:3fb:1bfb:ff29 with SMTP id adf61e73a8af0-4014e74d624mr52106577637.69.1796306169610;
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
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
Subject: [PATCH v11 03/10] riscv: add common primitives for preemptible this_cpu operations
Date: Thu,  3 Dec 2026 21:53:21 +0800
Message-Id: <20261203135328.32990-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E5E544000A
X-Stat-Signature: 6aayfosdxc1p9yb8eoogunxu9ddwe5yt
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796306170-360202
X-HE-Meta: U2FsdGVkX18XFYYl7liJs4pbtPk8kB26CEkmwwxrKpJ/r4O63o/zxBR7YLKWI1oJ0iwXLFurR9CC/+eno8n+2MMrv+6mNq6MFkoCGa1DOS0D74yFSBaZD1FAim+90tuLbWdCSal6Vy6xD13mSYCGnFvkopE38X64MYw+t/FEhq0iNOAtnwjM/6u8YCGMGE1sighjROwQNvCpyzn3PttrBT2YvnD9GRmbzENJOVQny7n0sTFugqarvH1TrVcTcJ6iygCy9cUSET+WiZJ25nFmrJRb0P1im5pkO3z794R5aim6lenUD44JNWUwcpzU4OpU4cd8kUyymwZSO0eShR+eTEJMYj+To2jpjkXu6iDMhwipHgyqa0JYcCQfFmN3LIiHfeLgPrcN2yJaHxrWzBOpnZnP+ClpqpiDbsGihJYpZdcjWpSu1mz2zv60WoJmN8bNTzU7gvmYO2emNZ8iMH7DRCPP959bmGiOTy55/FOl9XOdRquIoPMlKP4L7UF1n7fS0YOVzBYAJhl1K9EFKL1dXu2cjGbuhkGdE4OBgkEV9XGkU/UkK0lSmcQSiLTyz5Olw/p9bgUhSXOgRnYanx6XxfPazzP4WLwPB4fPvTvBoaabAfadaBoPUjUmOF+SSxgGppiloLjZtP750qSBHkdMRZkPQWCe7GfdPP8XgtVHFsqoW1jLXKNWGNA5BWVGqZKCnrn0JUVQCuOW60SZprZnmp/YSqMXHn0TrBKQVqZdqyfqVV4X2pxW8cLFpn2/H70pCV2I6yeluqfRBO+5Iao/8Ve3sWfGDjcMJaAZdY+bCQe0yH2mDUM1Sox/XKxUskdk2cTi1NYkQeK8jTReuzzPuydJXscnfFhrIruM13zmlBDaJw6uo4w91//eGmrNgOWrV4zIM6srmlLg9onUcedMIE2Ob/puRtdt28K8ecyfm6uc34fiAOKktfo/ttjDe960FEagNKmjRXc2DmngCaT
 u/AJbMl/
 B/NiWR+WV2hw9JYkF+kK5YUC+cnyXKZtEkd82N99bbl7iZIFytR8j7zn3kcOmMdpNj97K5+ijvBeXxEYt4lu/nMYr0rFqGtpqe7dJnNQb2yQcKAb2gjANY78GbSCg51Rnapl4b7XtRBdflmr1gKA/GXGJDYiMYR+ayijD9r7rlK2x+GV4QkP1EtVo9EotDxXG/Q8mHV64EapgmCwW3WGFYTkFbmGLg7COKejdbx6QyBiN0vBUhEOrFU9BU/TWagwrgO5b1N8wIpaBr3F1y2J97IWn5rR7ouMbUqsgS2BqyIBdP80iladfCyPKvWkmgNDuwclY+oA65Rayu/QfUEYEZx7HRetoks9bjdWJeMzaDg2S/w7ymmlzswy5aAczDVtsCe7gYMkjx8Rdx5aSyWiif/OMNaROxAJKel0zCG11LCWbgp0zZJxToGxoN+tiRdPNL+hus1/O+93bA6pChl1wJfYY+oPjb5lgIMB17Ysj1Ulo0Ub/vuY2o1r85Fqi5G+cmYTwFzP/+TnYVX6goHE1FjF0fxQa9MW37nW0adCykfeYqzpd15hWZri1shGsC+dG/idYoIVxhPTVCgKgpvsIkirdnJirdoG/K723PDTHr7bER0GJ0hdQgGLP1+JCsOR71qMeCgigc9M5Josu2rcJoW8wvpB40B5gn9Vjjz2QoTQ1gB/0CRwnem7PgLGpwBYQhi1+T5V8RL+1EwlYz5mNNMNL1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
primitives for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 3cd60ef18815e..a5ceedc934b54 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -4,12 +4,15 @@
 #define __ASM_PERCPU_H
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/stringify.h>
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
+#include <asm/hwcap.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -55,6 +58,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, " gprs "\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define PERCPU_8_16_GET_SHIFT(pcp)					\
+	(((__force unsigned long)(pcp) & 0x3) * BITS_PER_BYTE)
+#define PERCPU_8_16_GET_MASK(sz)	GENMASK((sz) - 1, 0)
+#define PERCPU_8_16_GET_PCP32(pcp)					\
+	((void __percpu *)((__force unsigned long)(pcp) & ~0x3UL))
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option push\n"					\
+	".option arch, +" isa "\n"
+#define __PCPU_AMO_OPTION_END					\
+	".option pop\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#define __PCPU_AMO_OPTION_END
+#endif
+
+/*
+ * Keep address generation and the AMO in one recoverable region. A real
+ * output register is required even when the caller discards the old value,
+ * to favor execution near the CPU for CPU-local data.
+ */
+#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		__PCPU_AMO_OPTION_END				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	u##sz tmp;							\
+									\
+	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\
+									\
+	tmp = tmp op val;						\
+	return tmp;							\
+}
+
+#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		u##sz tmp;						\
+									\
+		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
+			     tmp, pcp, (u##sz)val);			\
+									\
+		tmp = tmp op val;					\
+		return tmp;						\
+	}								\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[field], %[old], %[mask]\n"			\
+		"srl %[field], %[field], %[shift]\n"			\
+		#name " %[field], %[field], %[val]\n"			\
+		"and %[field], %[field], %[field_mask]\n"		\
+		"sll %[field], %[field], %[shift]\n"			\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[field]\n"				\
+		"sc.w %[new], %[new], 0(%[addr])\n"			\
+		"bnez %[new], 0b\n"					\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new),			\
+		  [field] "=&r" (field)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [mask] "r" (mask),			\
+		  [shift] "r" (shift), [val] "r" (val_trunc),		\
+		  [field_mask] "r" (field_mask),			\
+		  [inv_mask] "r" (~mask)				\
+		: "memory");						\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, ...)						\
+({									\
+	(void)op(&(pcp), __VA_ARGS__);					\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PCPU_AMO_OPTION_END
+#undef __PERCPU_8_16_OP_CASE
+#undef PERCPU_8_16_GET_SHIFT
+#undef PERCPU_8_16_GET_MASK
+#undef PERCPU_8_16_GET_PCP32
+#undef __PCPU_OP_CONTEXT
+
 #include <asm-generic/percpu.h>
 
 #endif /* __ASM_PERCPU_H */

