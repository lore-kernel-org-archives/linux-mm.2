Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE073606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LGO35Atb
Received: by kanga.kvack.org (Postfix)
	id D86AA6B05B8; Sun,  6 Dec 2026 21:38:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5ED46B05B9; Sun,  6 Dec 2026 21:38:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4DB96B05BA; Sun,  6 Dec 2026 21:38:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 917ED6B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:38:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1BEDB1C42EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:34 +0000 (UTC)
X-FDA: 85515628548.30.4D2C9C3
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf13.hostedemail.com (Postfix) with ESMTP id EB0D520009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:31 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LGO35Atb;
	spf=pass (imf13.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611112;
	b=7SD9wkOreCV/KeQ4UOgitDFHcXyqDOXaOtOXNit/f6tTJmvTRsTK5PzeZfJ4rPXqRdk5/4
	sWu4cPtfsV3eXR/yu9XfPivCZe3LuJ72GGSb7QMtGyw0Lv/7KlHl/1cm+VnEjaV1VMg+rm
	Z6/FJv0d1pHdKvD6smAkoKpLLD0IIvQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
	b=CWL4rAI3moO4/21Y+s1AUwM31U8hKeOdTRXxAY0IjM1jbqMfdXRoATxHzJLyFuScioMOaU
	NZwUe6mDIkop/SEzOAy4AHeYdlXs3M5OCqFUhEs1HGxwQC8jVD+gsqpmUh0lBoTfX0ATVl
	Aquw146F5CCj4Y4c0snNjgH3NgXjwak=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LGO35Atb;
	spf=pass (imf13.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so3998692eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611111; x=1797215911; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=LGO35AtbjYoYbrCi22od/2OSHpy6kjCjhFASKqmMpvrsWGuFSaqvOrGdvTUVxehBQt
         suJsyLuXjLZjZM2yZ4qElIvDMzd3bq6yGkpIJ/jQtBPMkIfeIQ3p4cj+xgc95EI8I1vM
         DuW9QRuFyzE0It1ZhJD2Fr082Xb6aGXCbbvtMAP1dV6txyMiAiH6zPeTAYDrfllxIM2t
         v7lF891xkg8UmZUXDu18BfnEfroeKz32iedvE54xrFMg4yTGTrkIJ//Z+FAXg81HLnNh
         b9ESphstm6nVaGLUAwdUAcbvTrXFnxUmqo4/ZvF0KmiGN3ernKqhL7+wgO8FVumtP4xp
         mMzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611111; x=1797215911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=oiEsQ8uKD3dUDte+11Xia9anM6EuQja09DtmbqeTg8hLeByaKK1JgrAplATQoNg5Bw
         mw/YlpbE1sxyl/tR6ebIBKAzCffIEC7MkvUnTx21OL2dIv2kGljKy1HlFmSgxN6545/P
         ScOmGvvQrQvrMPhVlcK+Of1LvWfVerL8n3ysWl3pSZkR29ElHFQFsiRsCFxqD52QA8wN
         SCOFx0Ugsp1n2JqRuV3W6L35kNX9jwZX+6Gc8ND9UsmvfEg7QngL8dkcwqjdjfMxgpuz
         7DYrNKMARkdhzoUwFBZyRMzU2hqAP3aVtgNVQ5vbbAbqmxi2Nk7v08e72wR7TvbVcleV
         1w4A==
X-Forwarded-Encrypted: i=1; AL+hErF+zadSz1S47nR3o32Mz7BX7409K5lgs/QHTrem6jYfX/d7zL/dcCNj0hpCjz+KjU48/94WEIhD4g==@kvack.org
X-Gm-Message-State: AB4q+uEE4y3uhfkGsSpYbIEQiLiWw/IgD/rK754winfIJdIzwO9JFTiP
	2vFvhztmS4tcz/I8B5GR857DTYhbgk1ZWQolh/j/vxkdcZ+dDE6k5rmv9f5J52yyz7Q=
X-Gm-Gg: AZFdTZeDdzVJz3ZsxcS9GIyk+sBs4Ei1QIrszm0OQRlfYCg1tlwSHX4wyGUQDNiv0hz
	XwSNXUEKU11A4ITk+xv2IIndPoRSNpihkDobin0TMTpZHBDeytlRAW0H6oxn7e2EBuhqQdh1xg7
	HZKzVYwocXbLRwPiYQVx2FP/aAzPNxcHPL1VF6rAUUJfg6Z8dT3hW4cOyz+GQBsYJHPIKnl77lL
	l8YVkKsaWZS2WXb4agA2Obq25zC7RF9Rv615Va1xWQxJ/fjZ5wjQGxR1f8xwcQxAFYARRIONSfx
	E0VHGNanIjyHx771hf7JosvKr/4sk+J1FENZoThY7cVCibavnSVAJnUSiITeE1NCj8yb3Llzo/X
	aRPidbkx7lAi/EUymJFsop261tu93FOhPd5df2A6S2pJVqm6hOX4WVpYIk1jsUshRXRDMF6t7KQ
	1vy9oNPQiseKFKGJmjom5LHG5JMt56T2NvFo/Dv9zDcVT1FRlKPlR0+WTV4QyoFTpemY33rhhJX
	vmmK/twnv/NPm0kBCKtW6D8yJEespA/KpeXSL0q/SWAqzoWMXgq78+lXgsrMTPrL/5VPUtZO4+e
	tDFDsiAPq/mZmNcalrHOq4JQOyOJqj6y8bW/DJNcq6ETzFyQMPhOWcoYfSp8Afr2UMAK
X-Received: by 2002:a05:693c:41d3:20b0:386:aa60:d560 with SMTP id 5a478bee46e88-38752139c2bmr9999566eec.8.1796611109899;
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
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
Subject: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:46 +0800
Message-Id: <20261207023553.4591-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: EB0D520009
X-Rspamd-Server: rspam03
X-Stat-Signature: tp7xddj17gq5eza5owmcxqz9ptwifaae
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796611111-786200
X-HE-Meta: U2FsdGVkX19zSaleoURU4wGb8++fVLAhCfd3Kc+Sd11Z4UEz0EGP9A+zqf6FvlJVxSZqK6TG1h0YV5kHVC0Il6ot8xOdJig0ZyGBRrMZiT2hDtMzYU1EU3rm4QwM01T62K6iByHzlNd5riS/Sd8MOPtdMMs8NEG8zaqi51a3wus/dA4RFkAK1j5esyEcT47l8vI/1P28rdSqYcYfo1IR12rdNSeyInTNRq8HvyUGy70Bvjch7cjOUMefEr5+4L4hIYwhiN2J6HnljOhzXRhE+BSqma5wASKfxDm4phIGJl+Y0duK/Vjuji0xD9pGH1h//UeonwaZrZVEPX0kv5Is1BhLcQOBK8YRU9v/wM0uZbUX6XNcnzg1wQwdemmisD2iKDPqmRT5AYwCRRUpCNVv1xUOcycGAH1TxWJeBxaPCLuVH6t44FgQTvO0mNyDOR9Dfkf8Y4MiLfAfpiL6bfoRunIzX1SYMiCEI0ujnM6tVyzIZbD2Q5jayJqNTAzrHcmZheCy28su33nzxuHzm658Y7Cu8OSZgtpM46HwJ+qgzxnne0t9HZz0X8Xl1iwxJjcDLsBkD6jh9hM5w/NTF+2UAyXQNc9w7K2Z3kCadvJxr528X7pU7tMyTkvKIOOVB5STruLNcNvj5bZ5YYxM9o1/G04KDxlp85TzNwCuJB6e4x7t2OK8udzjqmJ2/UJ/VkFNX7Eh4HIZ+cVJ2+h63JDmE3jRo3QFdF56PP1a9KDjXiQcMeJWIPc2e0eT0VqLSOxtJdAbtps7pLK3DpxRtAA4yyh9p2ka84ClUd4hk+fevFwoYHpPaWc7SduxQNK9aSv2deh8P0vMNojRxucXk32g+ADNMgblb36K8SgnfT0UVtGCmqNanPlYjBfW7rBbHVBGVxlF5vebf5kjbXz6sElz8eR4uR3Z6rAV1ryTCb5do4Mv0656ij/4AQKueF9TsS4EZO9EfgUPHUkPskrFs3J
 uhuXpnqn
 ILGBt+R0sttJe+mTzSS7+fZnD2NNPWaskHDHi7FxUfrXi/fXtiGaIbovjmR7Vx0F0oLUWpNseBhHPVnqKWBqQFx8ZZBCAC3XJRslirsK/2X9LT6u82Xy8ipbMmCb6uwdHEjCDTvOS47jNNGFiZNwyPi4Y0sZenwjczo0dDKaaWdA+SYYK9UCI61sd9PhX5g5hL4u9Rug12slF8LGf5eHwm5o3h6xeB2hclq0FHrl15X99/RY8UHXZN7zQJJq+vOctA1VTOjIhwj25lMmyXwGzhcJ2WGi2YcMhS5gvbSBIp0O/WNb296cGrqz5XmOXPnnd8OmdZD0GKovHBZ2KDjN9eMlbLPcx+GC5k/RoVqljKqoCdHZ0lcknbY8R5HIFlvqptxBjt1f2Ri5GEAXAdkLUeYs6QnXqevt+XjklUvVDxkHzk04ARNcloCSf5eNjmZUH1aLgoNUrEme6XGmj3x/Bo6sebsqKMsRm6NMnTiE7TmDC2NRNz6t6GP1vBNkzQVUpSnUPC1IjiXSGIciwdx4U5uZiTibPCiLv2nt8/6jj4OCwUxrG/KGv+0iaKIBp8aOKbXaSHXpDwj3fnf9cRJmExPuz9S1pxlafH9bqbeRo94RjaQf/0DoO9aM2flovr8fmBa2G7OoLSIWcUbQu/RHjSEYade4A8uqtHrI82KIzkKZQ+AMJmoWWqa8QStMtRPInTl8TCzFk1cU2IXiFuyrMnPB/KQ==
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
 arch/riscv/include/asm/percpu.h | 134 ++++++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 008533fba57ff..5f5ea62566350 100644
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
@@ -57,6 +60,137 @@
 #define __PCPU_GPRS_END(gprs)						\
 	REG_S " zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define __PCPU_8_16_LRSC_CONTEXT(sz, pcp, mask_type)			\
+	const unsigned long __pcpu_addr = (__force unsigned long)(pcp);	\
+	const unsigned long shift = (__pcpu_addr & 0x3) * BITS_PER_BYTE;\
+	const mask_type field_mask = GENMASK((sz) - 1, 0),		\
+			mask = field_mask << shift;			\
+	void __percpu *pcp32 = (void __percpu *)(__pcpu_addr & ~0x3UL)
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option arch, +" isa "\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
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
+		".option push\n"					\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		".option pop\n"					\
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
+/* The body begins with LR and may branch to 1 to skip SC. */
+#define __PERCPU_8_16_LRSC(body, ret_arg, tmp_arg, pcp_arg, ...)	\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		"0:\n"							\
+		body							\
+		"sc.w %[tmp], %[tmp], 0(%[addr])\n"			\
+		"bnez %[tmp], 0b\n"					\
+		"1:\n"							\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg), [tmp] "=&r" (tmp_arg)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), __VA_ARGS__			\
+		: "memory");						\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 val_trunc = val & field_mask;				\
+	u32 field, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[tmp], 0(%[addr])\n"			\
+		"and %[ret], %[tmp], %[mask]\n"				\
+		"srl %[ret], %[ret], %[shift]\n"			\
+		#name " %[ret], %[ret], %[val]\n"			\
+		"and %[ret], %[ret], %[field_mask]\n"			\
+		"sll %[ret], %[ret], %[shift]\n"			\
+		"and %[tmp], %[tmp], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[ret]\n",				\
+		field, tmp, pcp32,					\
+		[mask] "r" (mask), [shift] "r" (shift),			\
+		[val] "r" (val_trunc), [field_mask] "r" (field_mask),	\
+		[inv_mask] "r" (~mask));				\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, val)						\
+({									\
+	(void)op(&(pcp), (__force unsigned long)(val));			\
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
+#undef __PERCPU_8_16_OP_CASE
+#undef __PCPU_8_16_LRSC_CONTEXT
+#undef __PCPU_OP_CONTEXT
+#undef __PERCPU_8_16_LRSC
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5


