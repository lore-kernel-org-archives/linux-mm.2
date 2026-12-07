Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B93EF606A69A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=I0P9TYBh
Received: by kanga.kvack.org (Postfix)
	id 9BA0A6B05C2; Sun,  6 Dec 2026 21:40:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 991386B05C3; Sun,  6 Dec 2026 21:40:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8807C6B05C4; Sun,  6 Dec 2026 21:40:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4A3366B05C2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:40:11 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BD7BA160822
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:40:09 +0000 (UTC)
X-FDA: 85515632538.20.6126696
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf22.hostedemail.com (Postfix) with ESMTP id CD1ABC0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:40:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=I0P9TYBh;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611208;
	b=VRHCJYiX/Am4rTPNgRf0dNO+pKGABUaxN7yqBZaSpn+xwoIV2SZb1yg2enJ+OdVKXr0MiG
	IVO0Cc6NWhLz+/gcXF9CxHj7YLeeKQqFSe17PcDr+vfFFKi5sMJkzs/A+yGIjJMrFQohbt
	nKEXeWwQorZf+XYIN6prtnPm98V8Iuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
	b=m61ACll4k0oLZ3FbbROVuk7cwfGFgG3qna5EPaswuJtbZg/hM40y7WG6NRmRwcnrv7PhWK
	hB6BSMGLPZr+YBaHKI/KTQeh3pBvfAd+3X7ammNShvbXik+Rmk2DGaNdRulVSW9Zfu4Urh
	wg4jAoD0EFjfW4+3OS2Up4ZWH3bQ3sU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=I0P9TYBh;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385d8a00598so3999896eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611207; x=1797216007; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=I0P9TYBhtDbiZtfknX+JauQS68bhWpVb0UDbNjXsYcEKqBJu/nPXvObMC3v+RKX7cZ
         2B801BE4nePEVx5AyzgyTSP4T7PGR7so2tvKFNBGTS91X3pJHrutdkusCEmB+RZV4pki
         dLpSc44CLJnMC/ohwrseBwHrHoVTto7N97yBMvtcDcxNbR8evQdisp+M7llq6fhx8LgD
         LVN86CoLj6E3i+WdbRRVfngpvV9qXnRAPXyFM54D3GMe0Y2aEhvrUw4d+Td+hYldirud
         1KMeSwhYgH32SRcxYEdwy9Bd/1nqUTnUaYo5y3YTgqfdlzDvK9QUcFH2igA/myDHW8qB
         4l+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611207; x=1797216007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=tHWFlqira41gxuL8tc9XVUVuWztgulJPRUSKte+fg9epwvGM46yUjJORN8dsycjmQP
         aCDalUJTnLlotNUCyvfT+LJXLC+56XJwfzzfxo73MOYMkZX6PxZZHglPZPiHfwzQwOj4
         tLJC6v+2OC4b5R8oDMkmmJZCyzmNQL0ocQMti4Ysneu++CeGyxjQYv1c8VkWdhPG8Skk
         RXRvaNVRupdFwvZX0Tlgl316EA+tK1YUDu8LvXcbGEdjyMSQqnBwXXkqxZmZ1rljmzDh
         DzrtP+u0aBRM8MxgY5hSkXPc9+GRaV1sOZ6ZvLokrFnwJd18AcNRtbOkrm36ggqqnYM3
         /TPg==
X-Forwarded-Encrypted: i=1; AL+hErEHF+cDMCmdOe6BACoHd5ji42P5rQWmsiNr2n01mYpTOq8QD7Et3+67OvFEnl44WtU4OP1JUJowZw==@kvack.org
X-Gm-Message-State: AB4q+uGVGx2C4Yuclaot+9JIcyUyQ2onli76fC2qC3OyIrwp6AHXrY2D
	cPXua1+yE0HSQcTU1uig3ABgdzgz7QXxtS6JPNrXHVfqZs2UpofDUNc3dVHcdS1zZpM=
X-Gm-Gg: AZFdTZfLrYDsHMvTfIq99Mon3QZVfr+XhdHmkPFkiz4VscnBYo8tZ8uizXV8DOJiGZw
	E5g8RiEhZiz8mxB9Oku0+AXxCePsqRo6uxH+fRRLKmIXlazMTBXhmpNVA+kN+Us3nUo2PNELk7B
	uxDWnGJJVJ4q5XycMws5AVMxRaxMvlA3FoZgdh3qhhzonmMNK3PPPiSGrdljcZIms+ZmMWlCBEe
	+nF+SUh4YJchTQu7amG/N9sE+ON6hly+ZOAitH5HwMKzJjNSpm+6ytcHC556/FBeMH8pjK6gODN
	kd5iVnlKceJRvn1yoty/mZXV9SDfOqZnP/RUwPoJkxMsqKRwfVEAbh011OREqruoaAOV0KaUbmg
	o3G9EYrkYjBa5BVsplOKk15zKtoDlih+KoMflr9I+FSDuXd3eG3eezH0OpPkXMdWbKkeQV5Y/2l
	8r5cQJj1FEALE+n3TMwPfXnzImAvLTFDhu4ZTFz2rqAxxqEWIABqU6q3dv+iu3HyTpbEsEVVKfs
	Z0JkpcP3mCD/L4QngHaBC6Cc54jF2aIReZO7QTUXqego2Q4PIl49wmWc+PZvj7cEqINpIwT+Pf9
	WB7CcGRJ7WPS0a5wTGsntzJLZaXRbRhnrvvxbA0u9STAe0EE4fCyrdOjFZCAQt30zC3j
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr10308143eec.37.1796611206390;
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v13 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Mon,  7 Dec 2026 10:35:52 +0800
Message-Id: <20261207023553.4591-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CD1ABC0008
X-Stat-Signature: 35jfh5r6xjcfdxzx9c18yq4irfhnq4pi
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796611207-486466
X-HE-Meta: U2FsdGVkX19wIbqR2UNPRSziiOaIV+3KwOy9cAxUOaNdOqwnI9namttml9/ZH/3mpmxvXjFuvUBW0FyeOoP2hXwHGu2xJDeIuunfP79orrFm3UG0fCUYUWOi201TQn1noR5mcxY52uxqUNFkYrkfjm+FuwfgAsmQTVqfObSW9MosQrZpTn6bOzNRl+/GpmGM1G5oCM5Ir31AljhcK6WtplytRHTKA22xDwRpHlBpqEQS28nokwJQDs9usP/t0whQif4eaA58v6FMZNjwCnFJwgKWa0foAcYJG6V5ywjf7txGwVWMIr6r2GNPYOyimdBmeZSx01DIDUewzCoxNUFMk6NH0jZXMb37AQHktzo/Id/gZC63zyrkP2aQZa107zQ76ggKFXC1bWbLPmE8y/N7I3/bFhkKjJ2aaYKE/JUoJo80M/PvRk87F6p+ICJRCKLIJtakyMK14FU/AZw+fcVLr+4An+ijG58yciqVvA376e7w12iCXoknJ9T3TIx2K9qIQNNeIWNqexOczrTrqz6AI8tRGI5JuanjU0E4lOHlOY80gHorn0QmxWBtMJzepAQotqFqewLZajZ6Exyf7Pmelu5poJ7uX1pPzC19TWUreXzUynT5qOZ50gQ1D255vHIPWR2/4/+kq9jdsqBn2fvvf5qjiFa2BtPi8zd4CEnZGautwWprxiUC3zqAvM3z91bM5I5JbxtJSFnp1Q3D9n8eyDvZ3QaBm8J11Xhbk1y1/XMhSsjKQWbv215mnzOubQuM3/PFxKLSCfLw0ibkV6+ocdfKmH3nNah+IFK4OSRnoggzjZIIQY45UNxXRQSmGk33+3fnVHMblKAVtqS7EShqwZtPy9f9epCymAwL9AQ3/a7upphqgaKvAzQB1FeRQ/rcGeK9aM3LZR6pOqepZ00OnI/tHBws56NAiX4N9kMJgF/o3zNFhp8rHA1Xf+L6nVOjcvnY5wVpsoa0GyHvaHq
 GwtcUbpf
 71uzspHCuTCJWH0BYyIs4e2o76iKiF1WrtCKs2cXbneQLjyWhjSV4G2asIueDEH09Jc5IVFFG1yGFpvGiuCAfhZRd9PossysiVueKeJMfRL0wlLyP8IgwJ62R16oG9zCJPGrgasH6HXBG05kyP0ygT1DXtCUwfp+RawGfyoYYhmy9rOmRNdBMFfQo0jtpC++LaoPRESmkubSO/UjAFBtpgcufapR44n406ZQ3qpySyVptEr0Me3AOBURHJ0LqyGbMtVrAtJcvdmmAt7U+kZUFx1ZiO2dSafejZI5OD0R6s0XXU+mL94l57/o0ZJopOvbpZ27s8LtTDyshlJp+W/OibgzqP8HvGmGi4goY8qBM3Ceppg3v4hlLr/u6knVnMaLU3KWj2yhI/QlyYB16g+eoAaeqcTu7vBIeYBo12MG3rko8rT78gSYdmFV+iMqiysQ3+z76XqZbBSCwMlTi0Dg27b3KSNT+EaYrVMlvMF64W5pc5ftTxFNq7BP9DwR+o/3B+HOFGCBzqe0OljvCVq2vmc9+xj+O4VSDvOl8RZxI8GSJJha1Hd5sE23PmJ1iQM4QCHTMj2taaYJnLQ3QrNIi+BR5DLpoGUJ2AcHQ8Awbj1dLx6EC8ccPh/EwHE/xp4knc3sJTEswjjSG778XwaFePTA9uB3K2vxGE0D6oJ/5n3Aj0pat0C8kO2AkCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index fc8b0c69e13f4..275abdd1c5a76 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -397,6 +397,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END(gprs)
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -476,6 +508,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


