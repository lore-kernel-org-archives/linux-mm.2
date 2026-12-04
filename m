Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9986D606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dQDmPMwU
Received: by kanga.kvack.org (Postfix)
	id 042166B05BE; Fri,  4 Dec 2026 04:00:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F34F76B05BF; Fri,  4 Dec 2026 04:00:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFCDB6B05C0; Fri,  4 Dec 2026 04:00:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AFA316B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:00:39 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 457B0C02DC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:38 +0000 (UTC)
X-FDA: 85505704956.29.99B8CDF
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf26.hostedemail.com (Postfix) with ESMTP id A49AD140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:35 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=dQDmPMwU;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf26.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374836;
	b=DWupWTPEKh7RxOGp3r9h1sAWH3krKbSfpEOFW/ykyVhrQK6ru1OQL0IkkrCWLu/yXscrLf
	vmdJiJH6lVYI37lOFn+eED4s6EScuQyMPooi2moUu7JrsOzI/89JGTYvDYk2AH7NoNfsP0
	XHKPLXj1JbVwlLuyZZD9QfdyPR/Dz+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374836;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
	b=cHEHc2v/1T04bMzFkqfZdmdzNFBDSHk/r1j42MYsFGkEjBD6cL2/ubxqmQN3fg2JZpPAWn
	aH8k/2ShUQO7qZVz1TjHHZZuNlfwAjnuSCtf7Auwi57JNxaGnmhbwB2OJEWK6AB3JEBzFL
	yG6joWbamzvx24hmzg2pzlv9uw4yLlY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=dQDmPMwU;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf26.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so4462295ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374834; x=1796979634; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=dQDmPMwUFy+gVgYreKZ+hmpXhrw/Nw2GeF+8HyAntjxWanoNoKv0tL2KyFANEhs2LR
         9uIQzSBq8SrQaKXAyb4aIZkv/vL6hKgv6smFjH6gdDFz8iCT8TSDbby8a0w/EnfGoq4+
         qpUw4af5jKp59PFD8nO75xLcjNeq2CImRSgANa/wFZveCJI/63d5jM12ZqapVkF6WArG
         cqdaB4USWKT5Yxe5c9CujnifyYPjpT00l718R8RNAv2g6oGldVVM+p0GRXI7REBFx/0k
         ogV7IB2u8nHqWCX1T/e/gZ1uiKHsCKyukjmjVUS79t7Me7+crfM6Zr8yH4C8FXaG6rq4
         6gJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374834; x=1796979634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=ZPFTUUaB79zLIAsTTLwYU62r0V5WQkZbi7bw/oJiQ778OQel+cgF2JKKI5ZuhbJOom
         qv5+bFd2PCcSYM0PuEaa/waFmt6u87Svjni9N1VCCBDSGUhm1mlpFGG1gQ2RkVEnJ3e0
         vZOgYqCSW1EQGoW37hfqk6GmFnA7q/LcGQpxN6+oKxhegZ3PTW9gLipnOEXQz7pQTX8O
         jtfLkSWSAph6NhOL6WirOu+u7+SY+t9U329gTMyEuJCo9SXkFoM8CzUPwk+f+RcV2vdo
         n3dj0I5aTf/P/72Ut8X0qiVH+Ne8I1Vij3efZbEkTZkxjtHWKFpWAoumKs8vgXSuRP+A
         RYFw==
X-Forwarded-Encrypted: i=1; AL+hErFdqk45NhSL8C5fVz7HMZ+fkFhaP41fD6nQqwmel3G3UWKGvWinoPJxJ32CVp0XiQ/yKAa7Q1YevA==@kvack.org
X-Gm-Message-State: APuU4Z/JywSvR28aFdP16FWPjon8hcnS6QxZfRXpCznp1hOz/kYFdDK/
	2xtz6L2Hse53bFA63wUjvABuqW3HIS2k1zFYYQyOjaB0Qkus8FtC51l/m1/DquKHI8Y=
X-Gm-Gg: AZFdTZf14w/BbzYzwRvDTbr0riXOYGJiBr0seB8fTADFigJZI4sG5USZjaGFNytKNQq
	sgbRWdw3XaPg0CGcaglBrvHHbh8gPi9WUnoqezvDG1C9kTQXeeHKzW2OHWD+9xrbrKCKuZahqVG
	eQQ3LoBbuHnk7PMAMrUJJ0oxP7ZOqVN2WDQsSEs9kqJIN64/6ws1u/ip39v0Pmva4YD8k4J0pTH
	yl3KYmtvY7Ywm03ZgfM6xdoTdXP2c64euVTHaWrQ9n1eV0I7jcDIczFUzJJFBILzE/sZn1qesSO
	u/XDazslElDtbe2IaLrVdqOu6thJ2Rq4LZrRKfVo5H8dwR9Hop0GkNekrF/q/qWnih3M0Jggi45
	AfuaAeuNjTNPSZdnvaubmvc7gqyTY75LN9PPm+6MW2yhQH6d8q+I6xSo+X/7sodmvcAEYVPbHNF
	xFkOQcq5vZcM1OvNjUknqNMt4fbYCrFrHUBgty+xK1EcB3psJ9d9GbtspHGl2boRdVu5rRVD8Xv
	aE0jCD+vQ+IAfqisk7MOIsFhL+HZZgI8BFG2VDYBWJK/p5kTeXrC8otAZvwYRtTxAlKfDytKO1Y
	N+hJ9ZCV1IHeBKDDd/ptl174lcdGWrArziSZameC2sh4lzSiEffpugMjxiw7onHqolk=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr1240358a91.15.1796374834168;
        Fri, 04 Dec 2026 01:00:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:33 -0800 (PST)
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
Subject: [PATCH v12 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:51 +0800
Message-Id: <20261204085859.42277-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: doetn4zuby4eprj5d6gk7315nquu95s6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A49AD140003
X-HE-Tag: 1796374835-601225
X-HE-Meta: U2FsdGVkX1+ZSDSyS976l/eTDtI62hbBW2oLnkk1/9REo81lDaMtrrgd5J5yZ5ORhWiduqjfGqz2KhlV1VmXRAlZTkiBqU63ne3uT7vf5UDxvobiYP7qVI8Ln9f8/jbdayT9sNsZsRTr5HgDvY1JfgzzctmkE8NbQCt53NPA46p0pGFQ1w3nYW9A90r9/g8wNICSIO7NqHu4lYrOhT7mdo1MdSymvseqJ3KrIuD/O7lpqvbl/WKQPsphfLZKi8Lq0JHeFK/nrdaXH6lA/ImlcGY5SDMFdFlazsOqNzv8RBozWUGN22cgwKyS7oyyNgfQV+qhzgwKtW2+sgLlhRKRdQHKOi0MqUhVccSKWs/wMQ0U596myAwOmUsc9Exv1aBNKKBvK3XJo/rzz7y6a87SuO8FgSLDSICwRC68hacS2g07gDBfwLacPWaF6Qhhk07S9IHSEECTSZB9mvopUnp58Aw0E/+GhG43ceE/3RvVFD6oa6DecdBn96XigJX9N6iYCFGN94z9PYqjPreZGsq/meOEAjCOwEhLToL8b0YAi8+ACvMwCKelfZMBrRLgwdfZo7/cmDFwi6zzmoyDVXd8Cx7SKLUhm9mnf4OXrbFcvH1JWUfIRD58bImF6+/fRLY5yK6Gx1kEicPa2Gok/wmwCLCejStDZtLjQq1Rn6ns9WEanOEKmPptS05dBghA2u6+6NHp3n2w0oJaXUzBXZQxKK2nyjrmfg5qJ5/RoiBa7AF3PrlCZpev++B/ckuf7wbhr7+diaVgms02x8kMQ99wOcEznyJ0c+HwR30y+PVpcBBuVwcxpiMsr65sITKA8kL3CjwJJKea9hrf0QRMST/JWBX94OT7yhNC2Ev8SPfDpMqJn8WtXBBo4hrHXfn43i1n3ZZkq3Hox5cSXGKfzrj0WUFZJV3sCWzmieS9HmMEncV///DULUJp2WkpWFMrOCuy2D/e0FT2m3iz0dPksHx
 EMNcy+Cu
 8bmec0ElKN5mi5UJuvoWtFLfXZQ8GohB2xItyAzoZaFpT7+fGGRzARQ9MkHPqOQ8wj26dMMj1v10NeSKMGN2jifqLnMWP3gE18/kxH7N2ig5EKo18L64PloARxs6mAf0ex81HoNybiTL+5XZ7dQ3N+PsCPeNjvuAZFgR4c1feDug6VYNugus0WQLJPkylH4C02Y3uEANmPFo70NvVV309eQt2TbIrz2Ip/UIqwAdRvPJNEloA/tdS1qD5Pus9E+/NKqYXHHTj4q59wlXyeNULOfP7CXPwr87r/uSI1p1z8FjT8Ik//tv111UhMjBAzzrJXdxTFt92zy8WBP2Ujbn/s85CFAD53B2qgzKbBjfFPrww84XLavOUgfYYqkoid3f2qzLlXkmAFvxeFYsprdxb4q9HbhefI/2RByJ4A1Js8ksJqgRAoSbdIxhPFTExYyunqUJydGtgn9e5vBZ8qeKDttZETmsOSceUyEzd2g5KumvgjxTi+xdiWNi/35PfoqOMedIydUav7J3IoSfHX2f7LuVuk5ZQvJJDYZR08hnzY/mBvmWcAUf9R3zemdDTHvLHatsqZCF4dGWOWpf1Cmen+ISHntnvptTb3a7iKk34qwg5knOexCF38D1dUZ6j2wRkm+rc+M6Voo+sd1jsnZKfMHUhH/BiO9GRtlfqexq3pKSUAPDM9/owXPpGdHSZTDOUaUhwfh/WoeiFKQxSbqeSUWZ6iQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 4d88c6830a7e5..6fc4cfd6b679e 100644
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
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
@@ -57,6 +60,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, %[" __stringify(gprs) "]\n"
 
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
+		__PCPU_GPRS_END(gprs)					\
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
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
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
+		__PCPU_GPRS_END(gprs)					\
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
+	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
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
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5


