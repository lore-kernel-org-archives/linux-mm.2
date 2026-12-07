Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3E47606A332
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UvyCC/IC
Received: by kanga.kvack.org (Postfix)
	id EC2B86B05C0; Sun,  6 Dec 2026 21:39:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E99846B05C1; Sun,  6 Dec 2026 21:39:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D88456B05C2; Sun,  6 Dec 2026 21:39:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A85766B05C0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:39:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 375C7A851B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:53 +0000 (UTC)
X-FDA: 85515631866.16.0B034EC
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6AFF21C0011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:51 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="UvyCC/IC";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf18.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611191;
	b=sKt0LdmTJH0rDNESvw3Ir5JFPNz2kZszpLGVKFS0tRvOG/7JJX4pLn0sr/7v5JrdmDCfX4
	i1LsnZ801NRIJRs011V16IWeKsSr89v1LWPbyxSbHS9FLK0GN8QJCeBR8STOUkyRwan7jX
	v1OGyKGIzwGxSpZ43z542dYMj5acz3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
	b=G7XNT2eK10wdNDpES+VSszQFQDTArIcYR5EqmewM7jW9O8/MMZO5/2gvDWzA4y0CCqkGr3
	uPu9RDByfd9ly8RGDRCI32p9fSevthcVr9gMt/OSeNAgUIZ2WahBf0HMCJgo8r8Ooq/o+X
	Q1pykZzH4uk4zYUOUpgxQPsIL5NUTVI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="UvyCC/IC";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf18.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso3567010eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611190; x=1797215990; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=UvyCC/ICKrAluGulT/v5dU/6rsHRyzJcOaViapXCcgxq58ghilZSHMk7BdRxKx+YrJ
         mrVYiSkMDmZbIF/Jx0ZvjMJrJfr4LALlgALwxTe+4Wv/9Uv5fLlJj2EKX7NNLWfwUE+j
         bdsFT61tgQVcbcdsvON6uvJIN92luNE/9en5H96SCjdY2SP/Z1JIeIXzWH7sNIX7ycxJ
         +16gm6PWq0auWtmKhQcSUWIU9ytak+NlhLzrau3xYmrlS3QDdR+qc67MHunRRVd6+p2D
         J2G95GzR4aN34UOcRrSSQ14CZxj5MaautnVLKhrJFb6uEbnoL5W3vlYI2R5rHkF3AqrD
         l3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611190; x=1797215990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=E+gvSFGE7hyvzq6wWYLGxV/FjYpANpH84L5K1CwTHKglt2UqJCDb6cZ4699HtgagdK
         GlV7t7Lasg+zvSDAtJ9xBuX4vfVsZPqERlBjG+aRLfqReEA58cr7IW6iSEtFHEWCNusi
         FzX3sij7IxiUcs7TWXEfOlXiQNy7ch22xSHo7HC5wcvhMRawjbtzMOgFWOuwWJlRndhJ
         4sFpfVAQsKx5vS0PzYRXK+zcN0ZpNsI5cz9xDF+qk8onk/Ba1gCNJkYizHuidqJqu6jX
         +kGLIGTchsvio6zwHF1YajP6LGTH/WK59ZzKOCQvrON8fQuwCNG+N02nOWfkffA6qNlQ
         RcPg==
X-Forwarded-Encrypted: i=1; AL+hErGO0D/nI0NPfgR6eXp+uOAU48aSxf3bcU6TxbNg2nFtPuUzd5uDtTDj+VR0HX4AbBklfJh2jTvuFg==@kvack.org
X-Gm-Message-State: AB4q+uH36dR8t6w6vK5MfuEHUqF7nE3hLan0Qs1NtdzKq7/DpnUQNJVI
	5BAwaEb/wVBOkeu5nSZFiOiip8Q9vQcDzpZrw9ONAvyB0dXbvhn/VpZ0m6lA5oFRZXU=
X-Gm-Gg: AZFdTZffIS7O3ImnGNnPOemOyp5ZcVUlCCIgOgcoo/FnlmPAUoojPvzRZnm4MjPRquh
	OIs0EwOvUg3f4pRaJxHqVUMmwIzaePjV35kqUBDMs3pxrBvXBq7t1tz7VQb7+Q2SenBjRg7taYZ
	QBQarLCaJae7MBMP0oni5b4oZQQju/qLIVB6jm7CsBSVko+sLthbmpYFSorYJ0iobdu+ble+o/6
	DRUlEjLl9ldaIs8odGbDhcQfPBuZAYaHJ8qo9iVX6lj7wrvxcMvp9EH8LHXWQpp9iqdYP7fwqAG
	/Lw3JbHfnWvanAfr+oISzta1N8Hjzb/3IappJGdO30eFcOvL3GlMMrvuo2MWZs55r/CX7aDwblm
	tR5jJfJYNRgPHeck/A9/fHbbz/kiMDGJjUiBM8Eq5NU49RhV7Qk7nofuAxCVJmTUdFZ2LKK7oj6
	ytiieZ0Uwx+hCHl+ny8u4mlWYVWWTYYFIRbQWgDO9Ti1mFmo+qr+1RYpRhdY0hBer4wU85PIocr
	NCzN4gDjxycWvFruhSW8VvcsihjqnI1BjsviPdlOtYLoEhHtIAPC8K071Engo496j4xgJpNHVmW
	U/6KIC4GPxbCmiYM7L/SRmCPKCFl0bJ61HQYMInIgzQuDsREtJPAWtuaXorcKqbp4qC0pw==
X-Received: by 2002:a05:693c:88c4:10b0:389:9f1e:2354 with SMTP id 5a478bee46e88-3899f1e4bdfmr1352254eec.34.1796611190011;
        Sun, 06 Dec 2026 18:39:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:49 -0800 (PST)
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
Subject: [PATCH v13 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Mon,  7 Dec 2026 10:35:51 +0800
Message-Id: <20261207023553.4591-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 89gsstfz5cq6ud9pzezqq6kyj73c8uba
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6AFF21C0011
X-HE-Tag: 1796611191-889884
X-HE-Meta: U2FsdGVkX18cUnkyPzlV9QGdO7z+hcRnurttW9wRjrGzV7koqO6E/k7BftH/itcYXRKLUB1fPbosxojxe6Ye/afeLaxAqYzHzOvl4o0HEf6gFiFMTTQcR41l15G4fiS/IZVI+HLxgTk1XZ63Olw72lyKNmv9DWkLifaNPkY0jOsv47cT9i3PA6S8x9S9bAGtRP1swX+XQmcdvul/2fhE+CACDDc+vdcs6W/p9U6c5QC3pzUcZg5TlC1lbPuG62yd/1BgO6ZaaC7Jo9hIiemeCN0IqsuiNuJFp6c9hwfFqyg5eX8Xzw8uiUPOAog2w2flaTjH77FFhE2opfZ9qi2R9kmaatjenbu7iZkpeNY+mX96ImkTOFcW/jNNY6RGxtwDGOMyHDiSR768mA82qDFzXvcUap/rTnC/GpyT7vb8dRupPdfrO6eb8zucAmixY0+b+mV+pdccgFZohvQK/bcPRIffin70m9hvkMFu1QnmrDN3nZGLkbMzsNwM+xg1dp7C73jNYsHvBmykqfiOHIyrpDHkWM3YGFLcgn6kcXGs0ZECRyRYB2f2HkRT+oEalk2894iOvKmReogIo02yuYR5DN9Trl4Qo30XWW/qiqyh6CCT0GzL5LSIsKPNhXjv2u9mrQxJak1Kpfsp/xdZr5FlBlRqRtFAjHCt5F1De/NLF1E5NS8Rx87CIyz0yZ8Zr5fl3IeC7jVNzzbyK9y8Ha5kKMqu3VsZkosMNyx6h5oYszCzi2rQkYCscTJhjoBvE6IDQT/i0DKtQLDT9/lJXwSlwphbM0CjuCkdNDY0sVUyIgy35qXWsyzgjWhFlDxlEXyUHOQPDWbLmfPxpU5vLG4fMRvumBlkL5tp1ffIHiMnRbfzpWY+SDDRz8NixG2L869se+YeH+XAdVuuu3nMBeqddoXURogpxlNljc5rNt37YtnSeMqSDl3lZHglYZvGorrhMKM/grAEodImKN1yehP
 I9gZZY+t
 5FDW8H8lwIiWJhh0h7jGW6ihkHyatCLymmJAu8CmNu9/Fb1M0vjqBYhBSHCuyiuKHpKTzJ6t8e8L2CVgPBe6tUQpo1uQ1kHf8ZEYbJ94LKAC1eEOO5TTZ/drXW1L7oaShVwJvT2ph31h6tjkQNb4o6rq0/n7aIcW7LCZwRP+wLTCJOBf2DUkRXstsjW03K0BdAQkhMoTPzFlQfaLSpNbwGKeMb19RP8SspNbq7fhrMIRg4ZQyG9Joyq8Bmlf3HWb5fq1tRPK+XkeNip8vygcD6LNx0+BVl+roiFb+T18ItTH1Z//jYsUO3Iq/VC2bpsVvU8evzyf7UjTc1+2u3Zi7BRPGGmVW/0o/f/IzhXx+nqmx+DMGPhg3xSPsYrZEM7kRJPMHCWvPU9N97R3/jl3fKYOxGVa4yqA5pM4+3+IcR1awVla4Dhtqs0EbtfSm+hj7fVYDZYgfmEqCa7sXiYrx89FCVsfuF0rpBAW73Li27rPf7OBt1zRRjsfIZPxPwuTkAEUVGP8NwMGetnvE3FeBGg5z53z2pNWqptEflmmM2/Ba0t1+wQ3RJ1f6/8ZSlQaCR8cC5AVkb7NViwN9l9u0fsK0DZZS/yixLgDYv2tLN0bBG9sWtAGzMOi9xOwCg+htDcFYQjCQvImTFm9QdCuSah3NPMhf/4Xrqaz6tEVp7UeuV5/uPAkgvzsdN/t7vWULrZOyRIeZOCAOWJQ=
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
 arch/riscv/include/asm/percpu.h | 126 ++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 18dcf921814cf..fc8b0c69e13f4 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -289,6 +290,113 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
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
+		const long cmp = (long)(s##sz)(u##sz)old;		\
+		unsigned long rc;					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sfx " %[rc], %[new], 0(%[addr])\n"	\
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
+__PERCPU_CMPXCHG_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d)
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
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		__PCPU_OP_CONTEXT();					\
+									\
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
+		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
+		const unsigned long old_field =				\
+			(old & field_mask) << shift;			\
+		const unsigned long new_field =				\
+			(new & field_mask) << shift;			\
+		unsigned long ret32, tmp;				\
+									\
+		__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"		\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n",			\
+			ret32, tmp, pcp32,				\
+			[mask] "r" (mask), [old] "r" (old_field),	\
+			[new] "r" (new_field), [inv_mask] "r" (~mask));	\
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
@@ -352,6 +460,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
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
@@ -359,6 +483,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5


