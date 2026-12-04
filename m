Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 611B9606A6A5
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=B7xpyrlf
Received: by kanga.kvack.org (Postfix)
	id 722BB6B05C7; Fri,  4 Dec 2026 04:02:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FA146B05C8; Fri,  4 Dec 2026 04:02:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C21E6B05C9; Fri,  4 Dec 2026 04:02:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 36F456B05C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:02:01 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D6907402EC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:00 +0000 (UTC)
X-FDA: 85505708400.01.7FFD7A9
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0A17F80007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:58 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=B7xpyrlf;
	spf=pass (imf02.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374919;
	b=ZuidJcbOF2lLgYRo7wSmdq/iVlRzC4/FQQDg0CPDqzlhMOmGbGbEIc4xdt6WBxMh52/QtU
	G2mNdEXCIMhX775wy4hm60zGPBKcVw3qWTkFYX31mILNnaLQfrQJ0AYIeHCcTqB8JM4WGp
	+j+/O/GgB67k3/uYwEQC8xtPCXUtm00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dQhDXDrqz50fCBdYJxxgNTHbErztsD1kTwyKF895zS8=;
	b=A/SMhUTwcld16wAD/gNlFnlbB9lLWhK9wzwATkyd7jN/VYZZuWjSYB64EoOBLLOY47EEIY
	Au1SR1AA/yd7slNMA2Cpfx9i3NMVzW+RmILm9ZWvcD9fpnnL3dMj6pfLCA7nFLPVqSerL7
	W5SmG8hX22yX3JQzvl3z7pdP9FV+Dl4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=B7xpyrlf;
	spf=pass (imf02.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b439e37813so527668a91.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374918; x=1796979718; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dQhDXDrqz50fCBdYJxxgNTHbErztsD1kTwyKF895zS8=;
        b=B7xpyrlfZqh0s5g3fkwYxuoAoc+mLtjmYCJn2FOowe9htLt80pmNcGb1rY0CqVMvP4
         6Gp0khZcXwvp3AIhRUCgZtJlz6fX8QzoM5M9b9CQ2K3EvQP3EaNnVoV+YP3v/+qmZ8bO
         +fKKgFE6Uvxh1rBTHo+eyxt5qUwiqjrbYP/cxVq6czVEFC0CCJn/eQ3ojOTsIhtPqNVM
         GNWsZUI41gfjk7czBg34DnuIaxIvJ63+T74DHEFrjDRdR4sOGyxU781yit0wS8zloyt0
         8rwv8FHlLtrHJfPSe5YqqLBN7BMzBYlAF5O4Ue+Ke1D+iy4wHdY5JO+SVOGY+7b4bQ8M
         yG3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374918; x=1796979718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dQhDXDrqz50fCBdYJxxgNTHbErztsD1kTwyKF895zS8=;
        b=TagiJWWN/0qWC9xbd6pId4TZ3OKrAZYi1le2qHMRVxTXI3hMAlfom/gdfgpE4yM32y
         49jJWJlauXb1+Jxw+8iFq7/CwUHQ39tafrZ/Z0jI0B0GTMsU+3or5L8WQYYb3o+rNJ/f
         ZALYn5TWRSxvC/f+3ny6Yf3UPNyF3jtg/BBBoI7Gr7AWTiJK5EEjBig9xSmyri/Jo4ks
         HEvJFYuyBF+vWVQa62HNGzippNoksdeiFkCGf2Yd+LRwSMYQQqmVd7cMDEYvRZgNNNG1
         hkk+X4GG1rjuRAXBj0rgjFqMonhm3x/qBG3YgRhpYgQcLuLrjVC6GVGR+1gwRkDOir8O
         r/tA==
X-Forwarded-Encrypted: i=1; AL+hErHFH/vlhCOHrM84Moki4H+E5XSnI/MF9X3roDm4hyZnCSR0xZ0dJebgPhbmgyGvcyM0IDpMeGjbyg==@kvack.org
X-Gm-Message-State: APuU4Z87wj69U5wgwRAupfUGbTg908eM5zjO6ehDxAiaREnbBgyk9o3B
	8BQoBodPdCy0OKSvo2cku4m59z4fev1IEAgy0wMAN+waGATJT+HR3bfqveZqWTVLUow=
X-Gm-Gg: AZFdTZf3WmKJzAZ6ckP4DSHQ7A7zo6tda5pNhyU7HpaufIej36w9QyukaLDpDQWCbhB
	5O92oicBFQmOspSF5Y2rRMpvgOqKu2lIbsRR+KDGlFHzpnGJ1UZuRI1lqXWYtYzDRWxTGyIQkK1
	2Lx6QLD0Cg0QrOEOFlPZy8PxKj0/L0sbZRcAOjsCHFd77CqqvvYNpovQnuCFk0BTldbfRocsFRL
	hKeWm2sPirk6Lp+VMdYbduGEaryOxOedhZNst5n/tXL8hGsrA/Jg/t4iAJmV2yg1CW28r0S31x7
	mTUHlisyEQbl1u3C6pBunXBBO4NHMhy0nW3K1P8wi8Pw5CSI6kv5pkWYSrddhjWF5cnA5P366mP
	hObCeN/M7bQgfSLTDX0/oUcbtP4/eh0VkWSudTYOQ/Ng4abCmiE87vNXTfZ+poKC7pR+N5dPDEE
	fUFgeu+6J4khctufuPR9K02XjHrMHRgWajig0VzFMeC9qRPQ3liw4Po+gDfCtcaWu0WbpFWgKiz
	uusvQGjtsGQWMDjnfL9puHrP8R0cKZ4FY1A9iLfifsrcmQ6RmrAdQNZ/g608goVgwg2hFY9MksL
	oKIDiJ0gw5Igbb0PJ2qg5qnX/IaUnyTKoQMTrSMW0GSSfpu4ez72a+4+tD0Thsc/U2xY5NTHriw
	Bluke1g+CyqM1
X-Received: by 2002:a17:90b:4fd1:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b5e064ecebmr1077175a91.51.1796374917663;
        Fri, 04 Dec 2026 01:01:57 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:57 -0800 (PST)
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
Subject: [PATCH v12 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Fri,  4 Dec 2026 16:58:56 +0800
Message-Id: <20261204085859.42277-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0A17F80007
X-Rspam-User:
X-Stat-Signature: k6f819treqossdfdcam4zy63hjydyfw5
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796374918-621542
X-HE-Meta: U2FsdGVkX1+qQjJoGSgqoezxN0sh0c7boLmbi6CLbZoq6Yw48q6cNgpkp1uueac0VB/Ki/RVRMrqSxnpbLdvCnxEz/iLwlHUZ1D1xBK/zhgh97I17Kb1P5SDW3JdjCbFZ1aDyGCsjlxL/M/D1UAayc9+jOCzZqogtLtTDprwLlKo18e3V8cDw9ynjkQjSBCWzBB2rViknfAmRHP3RuLHNXlHAOleNd+5G5QiP1uZmA7oxWIFiKqoZEnpZ3I3bECts9fw4ij8MDqQ+JjvySncQUt0HjeYTn9+YDT9i4pCQcwuCW8lnSiCE8dHISDdIoXrHqMHF6X83aLfBqSNYBVh627EL/8ZHKm6Y13GKeeaqmvlm9C8igbS3z/MAimUnO8juqQ6CzBDfVjenSQWGi3ws4R9qRU64nyblfWhvA9GTFAtTGVxrcqpyhx7NpRld8iF6IMsNeQxjWQ+n0VkBaopQmf4dRKFjSd6JpjqcvXwPD6tsevVJcNG0TcHdyzf3q0vXtofHDEIaFjwStodLcH33aC4JJo0kdwTRjBYZt3eNURozvakCTcNgm8PRaVVROzN1AE7vR+E26tidQYe8H+vTphR+qf6sJozADZFznMLOxB9DSfPf6zdAYnkNTmWYiN23Ce2YAeCdRiEJtF0z55kwndkia9/90X5JvyGXSJVDtap0nwaFlw5uw5umzNNUKJoyUjppMpJDr1IuXv8RmS/cRVOhj4XzAbJ3mSP/gcu+/ywS2T0Nh85gLsABr4X+UJ+8ouQtbTKMnELL4Vn66wwesq2MECJz98Q9euZod3flV9HBislmCWi+2AxkYNhAUjBbXYqEq3f5ZAePCRh14oPT1ZevqI6j0DCgXOntriILDPv1bd1s1uay0gSaIoYlX6jNG25FUPmJmkXuDKQVxtaBRKlfe5qopuK9SLlQKama+8mgYXfBjBk2PL/s75qBdmwROmjdkKQbtljTYP/5Mi
 h6PL4mLX
 6NzZ8MlQy6+U1rScH9jsBYq/2i/cerArNKu96qo+QgO6QsZ0m8TQrI5pUUIWBkS+6nAyi0K2+VOa+6N8Xfo0IBJlPspvem1oyK+Xf7nVGVV4aXtnFqEfWF0WV3OYAGgO5ZrZZLzo2Os9rGKo3e0NYy94OxB1fa7sbI7j1jW+3zpc/nkhuRFYdT/cRC4l3JLIrdyDpUgv2wCgevK7Dj8uMNs89Ieg+9Gdl3H7HSu+yZJ36KpCs4NTPo7qVuefd/+0nb3AAiLgYEa9w5P6fYPeee0O20w7UXyr5psj1ge8+KhYMil/V2iRKB7LzN0+ZgqfJLCK/hynzJc7ETSenQcRZgR0nw1mR9anCZpCZtBNWxrI/fFCPaxvWHlorXu8ool8w4bcF0sdtkpVYSyo+DzwDkNQ490kK/fN2P7ZmHo4fmXQjbzJcBPc/CXtLuoEKqebIyQQBVohKdc4NEJe6RN2d/M26NnEFBI2fM6987BV6WAPGpqcxEM575ocv/yqpxKS5vNBxyAbGE4Q4f2uwof0HHkPmFNHwZaUuXbLpKhZShgw7S0XeD7aTz5gtJ0dqmlTL2gAkrZhVefuVGsf96CIikYQSqn4eBzHz+X2LVu+eQeZ26V5MyByRAsSZAn4taiLL1euv5ax+jqtJdxGXJabf9M+4ofI/5/kYyAnfIwCEIG3Rypmb8PKQe+28zomXF9GemmB+0q62h6Gx6Vp4D82/CwFdTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to compare-and-exchange
operations so they do not require local interrupt masking. Use AMOCAS
where available and LR/SC otherwise, keeping the API usable without
optional Zacas support.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 136 ++++++++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index a6eb16cf2849c..d669adf3530d2 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -297,6 +298,123 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, lr_sfx, sc_sfx, cas_sfx)		\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const long cmp = (long)(s##sz)(u##sz)old;			\
+	unsigned long rc;						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
+			"amocas" #cas_sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #lr_sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sc_sfx " %[rc], %[new], 0(%[addr])\n"	\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret), [rc] "=&r" (rc)		\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [old] "r" (cmp),		\
+			  [new] "r" ((u##sz)new)			\
+			: "memory");					\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_CMPXCHG_CASE(32, .w, .w, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d, .d, .d)
+#endif
+
+/*
+ * Use XLEN-wide masks to clear the upper bits of an RV64 sign-extended
+ * LR.W result before comparing a high byte or halfword.
+ */
+#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const unsigned long field_mask = PERCPU_8_16_GET_MASK(sz);	\
+	const unsigned long mask = field_mask << shift;			\
+	const unsigned long old_field = (old & field_mask) << shift;	\
+	const unsigned long new_field = (new & field_mask) << shift;	\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	unsigned long ret32, tmp, rc;					\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas, +zabha\n"		\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr.w %[ret], 0(%[addr])\n"			\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n"			\
+			"sc.w %[rc], %[tmp], 0(%[addr])\n"		\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret32), [tmp] "=&r" (tmp),	\
+			  [rc] "=&r" (rc)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp32), [mask] "r" (mask),		\
+			  [old] "r" (old_field),			\
+			  [new] "r" (new_field),			\
+			  [inv_mask] "r" (~mask)			\
+			: "memory");					\
+									\
+		ret = (ret32 & mask) >> shift;				\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_8_16_CMPXCHG_CASE(8, .b)
+__PERCPU_8_16_CMPXCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -360,6 +478,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -368,6 +502,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
-- 
2.39.5


