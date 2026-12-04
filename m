Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3598A606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=A1OIObhI
Received: by kanga.kvack.org (Postfix)
	id 3C8676B05C8; Fri,  4 Dec 2026 04:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 378436B05C9; Fri,  4 Dec 2026 04:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28EAB6B05CA; Fri,  4 Dec 2026 04:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E85D36B05C8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:02:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6B7AE1A02CE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:17 +0000 (UTC)
X-FDA: 85505709114.12.FDA3346
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf08.hostedemail.com (Postfix) with ESMTP id 77F2A16000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=A1OIObhI;
	spf=pass (imf08.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374935;
	b=tHQz222Simsl4ojS9OwFRfxa6641dngFuuF8ONWXfasDcLECukucGY7+RihyK5ekvMF/vr
	eMBydMipF8MgbzdJ+Zn4O1F35IkNxJ5ix+UGbYxPgZLiQSsRo2KEB1medRaQYROHknPs3K
	/AOUwsD/l+OMjhdINHkhALAAgSJaBLI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
	b=gTzdGiNtfLkmnK1ZN0D/m3glbg8Vxsr+05Z1LcC8HaIS07QYe+wJym1UFIeMfGWRTDYtc2
	MU/7uiTwZE/ARxD/9rGvlTQFJX4Vo3zb6qAfwSru+twR4KxRtk6r7+JlMNBjf5SDEisg3+
	gYJ73BNCZyFQGZ158oeFcpkS7bKPbw4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=A1OIObhI;
	spf=pass (imf08.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a06e79e152so376299b3a.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374934; x=1796979734; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=A1OIObhIbqOlm8mvcvvXh9qLgObw9gYN/a6drt56m+uO73x3WlVxO0Y0ASEtJHr3fB
         bAScDEflQof9adcfK5xJ/z0FAXsV76yvM2R6sGTDHvCiXt0CWIWYE8DrHrPdpb59IMY6
         iBZby91w0y043Rzb+GiG6brKsBGBD3aIQAnzSUoPEKQBuqBZMONxsxVifxJ6JN2HEU/e
         3tVn6ULcqO0hMVV0UkEMAE7lnTDIxx9rIsIm3v5zzdlzhtuMDf7LCd1eqREcg8hOuEKF
         pEKe5kegTNV//3nxV6MNTK+Cy0+pULvjK3RpkCF4Rqtgo7Z+oh9dFRPwAWWk+9jKtLPX
         z7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374934; x=1796979734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=fAkQx1wMrRcO55WusMEt1Irdkxn4RGgMJgrBH5FxFzGTWAdjOHitkdUKUI74t+DjtE
         BqvdaZe4m5TutY0xR0rE5z7zOxncAv8N657XJ1rJ2vHD/x9OcnX/xN0cfzgDr+wtByay
         zKGB5YWKuxJrjCrdMYJQXgBJPyyYuYSqlrO5bl9gEw5T9XsV8G7/4uKq9NUHNbm2vqzC
         gKl0RIkTWoQKd60mq+KMcmJoJhpi5DFfOmV6OVjclAWYuvNtRoVcljXAJryDhqLLFWw4
         u8OCbmGJiKqXyKD4WRR8+4AXMeEln2AuBeuXfFcsc9bNG7YsIaZSUJlJpuxEzkHHjtIv
         XO2g==
X-Forwarded-Encrypted: i=1; AL+hErHU5Jb+xgCcFXG/URI68NvgzkUmcHKbtMNuzkPeNLCJR6HHubgXlOThC+9UAoZ4orzbgPVWpqwdxQ==@kvack.org
X-Gm-Message-State: APuU4Z/GEmxFc+tXxYhjZwyD5+kP4kxELwC0LIfx+ZqPgHxNaYSoFOvb
	W/ZhF4KIvZYpyAe6kFRBuZN/q3EpyrBvfbfZ4ENcbjjDKsQtzErYaDEm4+neF1mj6W0=
X-Gm-Gg: AZFdTZeUiIV55G88ayiabpx/dvqrby/IClGtJ8YK2nnALSsjHV3mZyqo8MY+aeUIu/D
	XRmS4CBs+ExQHuP1Arv2bmVosHS2PP5r/uozaa54I+2CMajGEAlKub23H28Cro622ZQxbW1Pc2+
	f0OcCNomw72LUIHHGZl7KY4DvOhewxgE70UAJa+VQZ6vfDRGITnUh2rs10fJwmlRbfsekV/l7Xu
	e8PQyGcCwvNkNtr5flb6D88M5woFUWaLE5fLqkfsP03rtgfjXC3JUVxNQ0iB7p5BZg3l7p7rM3Y
	IhHNheupjj3PbgTzvXbdxud6d331TdxcQ8YuUMaSrGWMqRMcUWZ+cBAMr2Ihh+G8pIZIj8k9M08
	FJrX02rAtFoluwosps+v8AUuz5wtwYqmHalBPLqPueZOyEAORQ+SjGnGcQ8L2ldHhe/ZKY/wOeQ
	qfRYZS6wLY35wn4Z9k58VcdFZatT52c23T5cXCd11DVvOyVC0cYXi837MQEDMD8mc1ELFA7/oeY
	XU1YWQVWdFtmXehjbuy9Ua0hYNQxzI6D+Uztr29fRhZdHCiIuR1lzeofJZS6vXdD5/pEuIt7Y/a
	8qRaqfyHV0BRPxRENfbO7x1gwQXsRB8i06SHf+Mw+/7r+uXCw6in08sJECoWg4njAqBt
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr964006a91.59.1796374934174;
        Fri, 04 Dec 2026 01:02:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:13 -0800 (PST)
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
Subject: [PATCH v12 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Fri,  4 Dec 2026 16:58:57 +0800
Message-Id: <20261204085859.42277-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 77F2A16000D
X-Rspam-User:
X-Stat-Signature: qyyz967uima3bxr1qaq1y64w9zsdakgz
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796374935-36865
X-HE-Meta: U2FsdGVkX18JM8+EEtF6xqZmenXyOQk/MVXvliii5C/qyjGeEOu61gx1lj7jzGIuTbUfGOaZP3sPGlNF82KafUjeqQhhnVmIXKWISwMJ8oFwpBskkPA5r9k7qtxE4g1llnW1Xlw5GgtqwnbRNHLBPLWNCWVUFIyIM1FQe31lkXQke4ktUHjDr0vjU8Z3KIlLJaiRJlVfiaIMbz7rI9lSqIIrI1PNSRcw5cyaI6Et0RFm0tWSx2KpzXfNGZes9cmeEQU31Hcsw7b4mKRhLKr0Q6u5hN2kDw8fnY328ZaYIsjJsij5T4ZjcHukXxn4EWIT7UUXCq1zZ3oxGgA5qscrdXfPYdFBD5iORhzf8Q1Svv0ZBimaSadLwXqRV4Pojg9Z8nnk4H/zarBGM5VzRJ+Nc5XRsg2VCgkopFAjmXEQf6HPJT14/PKUuUGr9dvz/rmR9Cx2cHObblyoDARLsW5JduR5T+2QN797Zr9WSBbp+vTEcJVu5QtcnIuLh+0spMwidzJtU2qIiCSmt+SWxKvEUsv/wsRkxClcBlBdFWub+FGonQhL6tOI+66JW/aHX0WUCTtlnI3lgHv9spR0+IuPQxp4XoV4/unx9suC9xd69UVKQW2r9w05PKPVEAbbHViuoZmRjfWEET3P4QcYxHDVSCKqgdJ9+ggSVHREiaoOHL7zmGB8H67qt5NlOdrXTvBYn7Vja2pZTvZD4Wh+3YCUjoxhXLl1KJjFijPhgivAAskwxSQkAvx35UU8+0hoNUNgPHEc26AD9psOQ7U1sgnxx+6Ob9rRhCGTKA2/rOai8Ni8hg3hfd7jIaq0kO5AMe0XTp01EVm5w2cNT3UEnYSTOCZtpXCt0g4rEg6dO/4x5ihjzs77SJV+JwjQoUJLx39RMdmyOgYnsjmeS6qolgUu4GbBoucD+O3ckjzFL7y5irTkyAXy9Omfrn22i9TbRROVSRXeTEZz+ZOMWJ7iGi9
 x3kY7OfZ
 qNJsRr7PrGyRPUHunKwfR5uO2vs5EO3b9zOdgCc5IyQvypyS2crdLeUiPKi9/mo6Ftw4lMnfr4S/NOtE1C/cA1WqSCR3GRfX8Q3f89rqJwZ3fN8PWhOvHRTEtlspxG78pSF/cc1Kb+dGGKNEH57oSL6sKbvhfuj8wi1KJZn7yeAxXSNebwOEkxaLcvt00dnldl3bxQdzsJAHwYoYM7SRZ0DPlKpxz0DtjOyTt42/dX7+FneURceVXnfIGu213unEb48qfvcettugp2FNduVE1en7jZBYan6odMkH1WM0p9ED4YE8vf4KoebNb1u9RiwvP9wI1z28hkyuYhzAcSUKWlonXZAc4aRyGKJN9Lcc0LN2PcN8feL9U5lmiEmqCpkuhQoAnZC4wV8B+OTNr2vLC+mThqmIHjVnCLO9WZ5M80VV/h1CLYWQ1BYv9o5/UlTxwfv8faa3ztCbfHAAujG6vhEhb8EVHD2nACnYS3KILNPosh79vcnnG4ahycaaSOSM7zEDuu+LHgd9WjflNW4JK01iVMFFX7f52w0h02bZn6KLf1yT/AooP+YTgGcLX2AfEKRNJJCPj+wk14YuBpezn78Or/wldAAwwsANXMwyP6w0ntF24SaPp4XzwKuswz9Bm+DnJg6RGmRmOdSHNvvkhkoIr6gCZy2aAdahj7lRrP/9psIDNZO0/R+RjVQf3j3E+q7Pv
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
index d669adf3530d2..f8d174a5cafe1 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -415,6 +415,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
@@ -494,6 +526,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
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


