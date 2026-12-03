Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27018606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LaMN8lj7
Received: by kanga.kvack.org (Postfix)
	id 333446B05B6; Thu,  3 Dec 2026 08:57:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E3866B05C3; Thu,  3 Dec 2026 08:57:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 183136B05C4; Thu,  3 Dec 2026 08:57:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4ACA6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:57:39 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 71F828068E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:39 +0000 (UTC)
X-FDA: 85502824638.17.37C8C66
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf30.hostedemail.com (Postfix) with ESMTP id 948BE8000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LaMN8lj7;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf30.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306257;
	b=wWiyRWGi9N/drKGsmcOI78glqDPtDonF/EAXgd0Klgd0cfUPRxpsoez8XUJ5EjBsLdTNWf
	Em317ImD+62TAuRitCozteMQzGlSdfLjGemXTpxB/RdxLxR0vlL7FF+A8LzfptrEI6NFVs
	zALcd5QOEsm1w4E67SWIz4TaDmtY7sA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QLTGRsjx7cudPKGT8YHGLMcdMLcT7LQw44W2sI6pdew=;
	b=MgirOLlq9loVG0niPLZ1OKFi/mMXcE8wl+whqkcsjv9BRTLoi2K59w4n4ocXmoRD8o6aU0
	dGSqovqWPKu/tx2Vk4T/0E3RmtFW15/iGaubsGsjyiKXiEOuPUV6bSVkMeerHfFpv1aE+A
	nEteARticSF+ar9fdoCRDrK4AdhvvXQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LaMN8lj7;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf30.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6205082a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306256; x=1796911056; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QLTGRsjx7cudPKGT8YHGLMcdMLcT7LQw44W2sI6pdew=;
        b=LaMN8lj768z7fWID/IlM9SdCOFVXXuAfsHCOb5O1F4TdrPzDqgDPchWg1aRoHG3nh2
         aL7kxuGMmolEucQpnMPSxPHLuczq2vpEibou6WTgS3Qu5ayUFWBhS3BPZ/RD1VPvhnso
         zOYyEFXV91/UzJN98HgIx7yaCDcD/65uT3BypjyxusxJatNzp5T+LVTlps1li4GtI5tr
         E2F6tBRRMVtpaAQyTzb/XzrRtGJr0aYvCbM0xjR75qgSwrcwSMAPn/Zl1YnVUVevDyMj
         IdHUvao+O4f5V7jP1+TlCJuG6jh2tLbPA1TW84XDwWmW6OciIC1gu95HyTlKQkIXUvin
         v+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306256; x=1796911056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QLTGRsjx7cudPKGT8YHGLMcdMLcT7LQw44W2sI6pdew=;
        b=RPQzYDE60cuA5rl2lb8J0eKlM54fcXnEIxRCX3Upo2amKIm7uetZUSEovCZUUqZlRn
         4M5qQRhUrjSskX3WIina70X4iR4XhQM2D37nlaTUr0rm+84XVc6dYj17WqwLEJ9rKZJR
         aG/O4kYxrI7XejEWsY/vklp7r1Z05PLMzEAePiFFkebLl/pB1tSeoyCHWT1UtvMu3Xec
         tnqSaVyfVZ9e/lItYkISLOoiEQlJTfSfTsHBNASz5Y+vrMqdxWrZGZBH4QmSNkJPzgbQ
         ig/a7WmLsp+3cYJKN1hL5IZKV/3m7AcVoyjAPUz+0Qf6olf9dheQEfvysD2z8PgCTKmY
         A/9A==
X-Forwarded-Encrypted: i=1; AL+hErHMbQcLZYmhex2fo5S2OnjK1IalBkev1ddXJbq/3j9NAQnzetwXc4Kfc31wHqEahuYSODFvUR6Kkw==@kvack.org
X-Gm-Message-State: APuU4Z/oVMjLnnOLGfmvamYbVkbAUI/3mEQOhXokelnQDn/OFy7mcAbH
	m7Xm5tr18FIOZEZkZA5lOub/mCwCEJ7mNHUw64aDjJkuVPTXjnTHyleaRn7rbSc16j8=
X-Gm-Gg: AZFdTZep7OxgfRGegjqoeFuiNeXW3h8BTOGwEuEyUBQrJW2yHmMX2b1jYitAQkE0JZw
	z5MmABqEclpZUAC7kX8gg/mQXEJaethNAxzvU7xSXHCFF71VnMIymJow5oZygKmA/RN9Tlb2uoV
	5meYJyRgbwW92Gy/NlNc6PfwJm2Vg9XAgvMwhykoG7qsHLmO/4MwWmMMLWfsQjT+5As1TM3d6c7
	HubrI5jbsVQ2RNMdmQHKxfYFAVxKPkUAIkW0LDK5qnIy4QFXgICN9k9f9tGVTlMzFeOqI180b+7
	4CrA1tEz+EpV1oMc/cYIu0st9GWA2vn5TrFwm/si20z0pMLlwXMPH7c7mzSJMM8i0L85WVd0ySx
	hmjZ898r6477JB+nl7h3k0z/GzYaIdWvA6Ul90xi8mNlbUA9f8FfjWkpgFOMSlrqeQu0PyAAPRT
	9xlWje43m934Vs4i27Ac9efCVM1RdY31eEXCQgwisdTSsC+QjdWKAypNMnw8pyo1mndTbzp0UJe
	Ax+AeO7JJw8PeCwIH5BF873qWlBG8+TlLH9dd0xBXlx1N6vTY5SV2TJSCUdqtO+ZfatX5xKYZj3
	cU32mURO7ZfcuhGOVLTS1dlCkLyZzBW4r2pro62NzC2c76n9z820K/us+qjzvw/fcOpt
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr16936320637.30.1796306256250;
        Thu, 03 Dec 2026 05:57:36 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:35 -0800 (PST)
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
Subject: [PATCH v11 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Thu,  3 Dec 2026 21:53:26 +0800
Message-Id: <20261203135328.32990-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 948BE8000C
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: gfep9jab7o1k7bt3ec5qhuo54ci5r5yg
X-HE-Tag: 1796306257-741718
X-HE-Meta: U2FsdGVkX1+3qpH97OzCt6EDBDJtcKVd9LvaQLzZR9DDaEMotQxLLn5cgZOElKTqk78dJK0D9yLtP9ietlpLZfMWGfrYKxKPnK4sIWXM2su6tEAW3caK55uJGgW83pwqsabso4rqy86WUmBMiu7nzFP4HFuc3CjqiQtjbbde8v/mFtZk+07/OtM9qPCd/V4EC1xpI6Zuw3/FZ6R51u4/qs+hPT6pq478EV+Rgi1gBK9+fypYrh2ux1JWqi6NmqFYcgx66o+tmlK+y7o5P8jN9TORI7ubq0kBVgUDS4zMSNK4Ar/jHYixj0nj5h3T6Z/kLTdaSIY1UKskDqde+pV3BLxj2FU9XjmUj+CuV4/LwHwMJW1wxkq24LKsoTanBfRZ9T7x8GyqQGup4Wna+TmeNhPgRBmIQZZkPamN1LExfr2ltH1QOSBwvjfUyC62bL1xK5xKGuygsbu9Mbs0lnLhVTw5Y4+zwOOdq8Pq/roPXPWR2HpUt2PMQFlnE+yog0E0RX7r2jeR4gKcZhcNdzFjip8VfbmmNbNcuMIH8Vpe/0mdqbAu7sakRsdZKQGnzXugGbQQbxuia4oUn/pGOo3EbU+zqib7E9VQ+FCswOCtcM2WDcUfC6o7ay5uP6LVhWM5YyD0EeZjJxDqWX6GxZtIjuP+I0LePcl5Zr6jQxbGK5ExYKFYj+53Evvb468qvx2ohbcOWAs5pRgteKMxgLHf/uEvZyBA1JYZEoRl7zHAI8tMXIm6R+Zs7UgOcIpAN8Uv62WJusrsJXe1qgbuNRLs4yTwTAu0AyB9YsvsDWgmmpFN6nvASo5K//PNE3oYGhhc4i1tsPsocPijyS+WibasSz2fBgSbxocgBKyFSyJio8mw4e5FU7lmCi92/MmqZFgMxgKW/NTJbU18BUp/1Kd5Cv5WZ61Ysi7QXkA0J3CvqwQll/+eNP2PA1ZlQkIX4o0Tc+nZRKJPX/bNTLCn0QO
 ay8oiD2r
 3o86YjVQBYBj7cEXvfTWmVgD2vv0cHx4n7uJV4OI3krWo4vDJ/Y9t0vtbve7Ef9g1w4MrLKIjoOzHbAx1h4MhWrN4cKbsfgP0XKnGBrBJrpZycxZ+BfOHiixlQVTNHw9PcEN+oAhcM93KGWYFLi7xuK6yhsDroFHYS1mNuS2nWHaM+ozWxkem0AhLzfJu2+Wb/rsK7wmCfORH2/8qEz1xZXA67G8HUjGQnDO0Gx/t8/1tGs5pLhj1l+5R93re2JWGW2cWzfZtHJeA0fPXMvriE4LcVEREPSbYycsex2UY7ZJACXRozIYjejtf6vEiuuNP9JrnED5B8vdXFCo0wMygF8PC4ra9/jVXcNwlL5RUHEvBuF/Di/BwB7/uXiW0c4A7KpmbPpAadvpD7Df9R74xGewp678z6GvkcR9T9BNT5K2aykyMQ6KvqxrHSnll1TJccU11JGq2vGIA73f+uaill14RS0BOMa+PbDVkmq+b4Hqi+nKu/BrTgqDHYeedOE3GiUmhG/mEObKZPiRk4z3emvwoxtpb7FG+Uz1V4n1ooqdJ5gPN4bvctHN43Pnq2kU7jmpAotDpcnR+6l/3Cn3B6Zu3csMLxO/9Tx5Qov0aXfpWWIyVfjgWY7eV2KVk2D3e+v5Smtyyz0QVSLzFfLAg6OZB1ycGrgqwZhuXMuSkNwWYL5MI+JO6SLvM8sdV8Amt2l1nlRFSbgEWF+kEerWzBxH5AQ==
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
index ca0b78b3e3397..5e7365044eae5 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -294,6 +295,123 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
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
+			__PCPU_GPRS_END("%[gprs]")			\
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
+			__PCPU_GPRS_END("%[gprs]")			\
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
+			__PCPU_GPRS_END("%[gprs]")			\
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
+			__PCPU_GPRS_END("%[gprs]")			\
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
@@ -357,6 +475,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -365,6 +499,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32

