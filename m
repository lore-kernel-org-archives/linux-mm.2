Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E39D9606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=krO2i7da
Received: by kanga.kvack.org (Postfix)
	id EA4486B05B3; Thu,  3 Dec 2026 08:57:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7A5B6B05B6; Thu,  3 Dec 2026 08:57:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D69776B05C3; Thu,  3 Dec 2026 08:57:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B22E46B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:57:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5EEE9406A0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:22 +0000 (UTC)
X-FDA: 85502823924.23.670AE24
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf16.hostedemail.com (Postfix) with ESMTP id 6E76D180006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:20 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=krO2i7da;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306240;
	b=RvzDlkLnanuQrUw5i055VdWjI7cJfu+apdehap6Qui0hMoCOEss8SAyLVMr9+KkUfc+F3e
	ChnyRYmnLMN0FQqpGsLRsjUWU1nWrbrSr5OnJdlTc0gBWW3VX9unR7gDeSDTBM6YHLvV5Z
	QYkraYkFKJWkwDwpgE1rlKCw4pKA0YA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
	b=h5suMQqoKJ0xBZu0E+pt7SyVjE2hV54DG7s94xzPyXCTHyvBucaV5GB3Iq9dLi/4IuBLIf
	m5kvk3rHU9awXZ4Vay7RJSJQg+IVbTep5lBk4cRA9OwdqWUwDsjQhwMyydpYtahlTU0iqU
	YzS2fmIyUhQwxjgdq3KHRF7n8FnEnH4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=krO2i7da;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso9948161b3a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306239; x=1796911039; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
        b=krO2i7daooC39Hhq/HOQ/PbIYq4ajJNWafV9l+ZQHJH1tuVJj5QDP7BTJOEswH3fCa
         J4wRC5vaHZA0Y9s8iU5YdPog8GiP/A7mezItqSf282EpJ5ocppPv1SRRCWjbvyYgOERa
         snfmWvvM6kwZyoHpxqa/buRFjX/DyUS6nQRTVaCZrIcDUieUrffWC8dLqEfFqufsGqdR
         KvkwAXcUpGhTlsc8hoHOOkBuvgfBEpg9+WZYuHYpbgCGc/vpV9APzjggsDNDmBRWdaJz
         cNigfbd2Grdeg6saeBlVR7qhikL5MYNOMiBfE49N7S+nyxqUB00RIDizjqeWAxQMmASf
         GajQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306239; x=1796911039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
        b=z1GGv6Umu9mNoR+g9OUf3eS4U4kb0SoRDBeaENLy69dzwgxcJPeilNVxIad4xev+dd
         Tu9C5yDvFqmbAhQimsR34uYsLGXCLJWaDhUJedwVgh2gFcsn5ufJuvMDbRKijJILl9dQ
         8ir/87w6hGt9C8z9JldpAb1FNuSy+4hlphJVMyThaE0+S7zd54xVjGinatKMea9cjNAp
         MbDeSC+J2xl/gvXX7ZO6nZ5mRm/TSNsINYKJN8OoWJRxZLWLH6MKKlW4p1fi3GLLWHqF
         ddI+7j8tziohuA+2p3P1+1Sw8nhgQZn/eVwkQGKvdlV9QSahoheq3+Epy4AnI2zxsXxr
         YeFQ==
X-Forwarded-Encrypted: i=1; AL+hErGmvTb6ydhDYwTInxxexZiYunfJdWuCESyxzD/73eAChBGw8NE5yDajZgLA6clpqa/4F/sptId2RA==@kvack.org
X-Gm-Message-State: APuU4Z8pfRJ02eccijUI44TlZO06FSZCqRxNFneyzs5gZse7pEd33d2h
	7cuCZuckNND8tlC9W+esuYHPxXUv2WtNcEhhEG5tVrAcS8pnlrt7W/xd6M0LmOYXUcg=
X-Gm-Gg: AZFdTZfio4lPCZca0aW5A4qxBMdwimattS/QHEEs+jTbGsjkyd/0Xp/G7uXkQDokUup
	8dKRhxAkpsr9SOkZkZo3AOwwVnmQLsz1PQCVz39OuUt6US7u3bXGm9bdN0tTNxYnna2ReJWwNgE
	gynwQ5xR8N0Cc0kQo5P7QhH4zmqm3EwHhqWCTinVvG2vdXTHk65V8ee6G7rRLPQ3ORrbXpYcpG1
	eRLutLPEzAy1POt/4hmQrtuvQWqJdTylyZkLSpXsDwsjFDfdqOyUmTZLy7pgoIu/xOqfi/d875u
	6I9IZ4RdZNmobzHBGHZwXJdTDEZlEH5penRUS2v5FEQBB1A1NX1mLkqJeGRwRcsWw0u8PsUhONw
	UC8hIFsUwXHIZvjDMpBK/kaStZxiuMfODJ2m0KDPl9Kyf5Gj+UkSn2LdPPyyoSfs+UWDrTJRhp0
	lBlj/pcwiEtOvHiHucneOxyeVLufz4brULkbWBG7WlQA5i0gwbPFiooOZtNT2V5bT0BJAJ0rBwa
	KQkk0FDdYF8OIjZipBqCct6qwC3M7Fg+8XqBbAcMREQ0+yM1oO4EyW7oGFmOj5iuFUcipDAb9Jn
	8K+8x+qMbbXtQxGrhUaclsjSqcGnaytWbLTzOqsJ1FfA/fVcetL3i6jpvnb4XgWaMaZX
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr46707836b3a.51.1796306239144;
        Thu, 03 Dec 2026 05:57:19 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:18 -0800 (PST)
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
Subject: [PATCH v11 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Thu,  3 Dec 2026 21:53:25 +0800
Message-Id: <20261203135328.32990-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: te59hbzdmm9i91qicfh1e8j157h4ncck
X-Rspamd-Queue-Id: 6E76D180006
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796306240-587034
X-HE-Meta: U2FsdGVkX1/1DgE83l6wyJFUDLxMb5jq6KfnOkQ9S+fsxVsbnII4SIak1lb5fjk8wegAKAdUhLJ01ksKu/i59wYSQA9q4YGHoimrUv7iewp0pFyhomKkD/n4EYk+F6FPSus10QIntZvK7fYcK6o8gPKh5PmpDR1Ryibk4RXRx6eDiGBCB3ua24m1Ex2yUT7EyEGKw6AwNg7e1Xg1j8W87peE6zINDYfl6mEBoDhmwc7bVmz9BJNfrSn/wfyj+OwyAgWxQgDwNbozZdFhG8HAO2EdmVGaIqtf+/nGImvuOOtcCOnY/Dp/ICX9QVAn6IgjMeSoGtvk4NEYJ6O1RRPZGhIB2cErjcQwm3d3ot4YGnru1UwrqTNm+mnnEnf024bXwtL12Py+w5aYqkFYPhilvZyExdfjz+SCRA6nTGxnDJtN4lejc4onlVf86mO4qBt0KVeAg5b/bq5louORDBOy61o7+mToJlaZ9+zvOsBWaqwWVLHXLcAqFR1cpPXYo9AzRxJUALEB4/ZH+L2jZrGnt8QDo15KB0TkuetNqj1JJyKB6yLuH95HK7VOubpThEg45UreJVQqLWt3+ea9f1EpTIxrcvVo0sEbOHkS1IwYkbc0mXUNnBGso/PJ427vE95LVDONwCiA6j/B4ZFA3AXe2ZmnpeTFnmFGxODDQ7tRyItDjycqtWJiKweVm93vXv/r3Y/Z5ExeegeL4Tb1TvrFGwafGy8Prz7fMPzjtiwfqqLRkX2tLKU4bgsOJn1BIwobqdvwODEd2kYZf6a5BhlcxW/uN3Dk12MWwycOH2Th0Kps3H11WP7AZ5vMdvJo3q+dOf/TNaRoH7nkkIHEz91GrltuS2vgv0w3SmL0Qh+RaklBOquEUj9c6H9Zfpjs96Wjep8p9VIZZGc6woCNrDQhTypNG0QUKDt8Nf60eMUDZtMutnDZmDfAAOjqO0lhh5ph9HfTmZ62Iuua+k6VL8/
 QkER6OWg
 fhqfq/4XY4wC3LPkwT8iCmX/wtDMI/rB9F9BgcIxjy2TnHK5T9Kh339hodv63szTsKPWbQr55Sy/07yz0a+GTvzsEP3egvvt3Wukj13fNZH4um6z+NLOJyEaj+GxF0mdlVe7AfuTKnbtwBx6MPAyBdYiOik+ObJN593KeZYGHhTBZZK3YQXjyEwkO4qciA37rwJ8iM8nC0udzmNXjdc3c7OY1E4wcLSQWYCOkwW5JbInogaQ70GpRXZHXxJNOy60ZmVeBqbJannrNcZPt8V0Vt+k/phio07ge4Mkgfi8Ih8RAC2NmA+v/xnhZ0iHqFmWIOFJlLc+nE+kIIvFLT2aITMVEa9k2sl1OTQXikCX5MG3EfwZLFSaUbTptoXEBdl9mp6rITfOVV06Fz2yHftheK35YUBe0/jfwAmplLuA+AViA7+tSQF2ct4WLLmcUdz8d1tdvCjKcSulDqUE14x0dZzPf7oDLcqBGQIViI8P3cDYbg9poTfjwk1oXmtSPoFBaQ3nXnf/K+jdJ/w2m7Ovac34hbFC0ME2cpZszC/fSl0DdCB49ctKetEz6Dum1U6RvAcvJmBiPmLCpyNWRZ/95t/cUaCm0fC3LUqhr4TeKgXvlmO2nNKouXRdUuJ/JH/xm0jcKpcYp0/mRgwwGBYH4lDFTdsBRcs0gGntUQ0YjhsSAHDfKqboeYuRAEOc1ZACw025E
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 69 +++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 939a0fef7246c..ca0b78b3e3397 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -238,6 +238,62 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sfx, sz)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(.w, 32)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(.d, 64)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new), [rc] "=&r" (rc)	\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [inv_mask] "r" (~mask),		\
+		  [new_field] "r" (new_field)				\
+		: "memory");						\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -290,12 +346,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32

