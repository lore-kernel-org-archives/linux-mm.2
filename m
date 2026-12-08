Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86831606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BetkuFGA
Received: by kanga.kvack.org (Postfix)
	id B2CA56B05C2; Mon,  7 Dec 2026 22:50:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADDBD6B05C3; Mon,  7 Dec 2026 22:50:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97EF66B05C4; Mon,  7 Dec 2026 22:50:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 709996B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:50:41 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D0A80A89B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:50:40 +0000 (UTC)
X-FDA: 85519439040.09.B3EE4EF
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	by imf19.hostedemail.com (Postfix) with ESMTP id E5ADF1A0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:50:38 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=BetkuFGA;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701839;
	b=5hcBrGLIOL0bHknBEihadOy65RUWdEv9B2M6Fub/CE+wrqDP/JaEMGm84ddpNXSOxQKN0B
	v6K8b4skY00Ee9RgjkBAn1HeRZn4YMx62pGzLLCg+o1ZCbp/TxpkbwfPzmV1y74IN+CfxD
	B186AVBuyuIIbGZX3DEzKnLVScrXVdE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
	b=bsQJtp/r+NWrlDSBehyhu1ZSc/boG5bLg6quwW5ZAm8Va82DNC8kN4bmoFonxEAVU39r39
	Hmj41qqK+065+VbKjsqAHFCzRjUHLrI42QC3cWKyJq1RI58kkq+oClyTGxcb5J67+O/Nd4
	C8u5dupq8uD/zi8LJCMTw298cQ87jvw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=BetkuFGA;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf19.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1085971b3a.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701838; x=1797306638; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=BetkuFGAG8kY3FUfZ5He/NP29UK+rMZmQT+Tqjhm4eDc/udUSXAOslOcjMxHvEeGAa
         yaHWzsXwfJOsGt/csJ/AKgC5dq4QS/uXvEpPbzpK39feejPI2Kjk4zBap05sprUhvj+c
         6FGiKouZbc6RTarlX/DQyc9p3cYUaZudrwPVknvpM610jCr3wDW3gFQtJU8o5riSCsOk
         8YHDR9avfLKDmfgJfaogJUK7ZnIS+b+yjM+S69blmUMImO9l6mj7be+q0DWiEW3qOoNq
         Ktwd20ERRbk5hK77nai5lVYPZd16Jyag39b7pXfIcMGKqeXaQlywY+nkBcCpQbxq7kHm
         XD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701838; x=1797306638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=Cl8jc2Lzy+yzg1yMVguJubh7JO+SnrSqlNq3Xi0fdA6baqLsngZSf8J74rBEv25asZ
         N2KmTIvYly8G/GwDow3x9qGK4OR6eEcXrVX5PgVlAUg6YCjRN0cKVedc92RCEVTZCvZI
         X1bCTeuo6yPop3tNQZBZWSPrA1fdHX1cJxGWDShJitP2urdjCDqtqg+VZPFPF3yRyw2J
         8krv2AikVyg/UmBfWZZVZPCCbQAHvO69KLmvjdHTw5zrJ13ViRx+FBZmhkTLBw3uC0/X
         D7jvQzoTrh4aeTK71UGsvVdFzwy4q3ODxuumLX8+szfFkYKyB/MoL1qz9GlQXwEKHR9a
         Woiw==
X-Forwarded-Encrypted: i=1; AL+hErHXdtYknEVaewsOcy3g5FIbtevk0f/XSkT0q8mOOaqZgtWieYLmYQr9jb+nwv1295YahakJH2OyFw==@kvack.org
X-Gm-Message-State: APuU4Z+T5bwq4cyc4bQ9lh9g39JwIS5bF+XDHxNnVQcfeLetnpz312g1
	emCOvjxJ510YA3hJbHscrga/3KT4XzUgWZfDGKul5RROkD+PRmWgJEwJtESb9mKjMOU=
X-Gm-Gg: AZFdTZcvu4t/eWs9QfDgfgL9sC7cYcNMSIvOCzjy5pgWtCBXXnmi0vQG8u8NJlkzVbz
	8TJHcOzfECO5UBmsHRi9ZC9aKnlveO6x3YnBqx2RJUYu4FOfq15G7T7sa1zBoIRLEnqGgqm+Fbs
	5hDDWwMdbvAvVs/mtvKrEz6hpkAWWKobsCkaaO0UHmsme1rEY9Ih6bpZ9eV2mmm9OzUM6rmNVmm
	2PkVjuTbblaAqeVXYQ2pAQS40b0hzRPmtjyQJwFtGvA+ZB8LrcP4d968Nnda5qLnHjGH9pvQrLh
	UwCCr/euaRMgPIecP29i1j3wYD0Zgsl9sXXxh+8YxhteL+ZAYDlwsXjT8RmCFT6eZPFXMdhkaVT
	HeDr3fPDTylc6kg07Wr8hVkjZkaKSObkQhjrGiOVnzc+YF6EXoGQYWVyBcxA4VOJ1mRJyzLYLww
	dorru2xH4ydriPNnI+Wg6MltaU66RSWeHSSTSvUPVFjo1CmjkNKy+3PP892JfplJ/kRf7M7X1Sj
	xJ7MGRgdEOCDqhPoBq7ZDF0UIpnF491a94jZNLGIfORimX38rv6GgUcmB67H09OmLDFa0NEuGJB
	5GhMMPXQeTpMbpTep5RURqvAh4R7hjW/eMgF/ebqnLf5C48POlEvSA4R1HKLJJYWI9k=
X-Received: by 2002:a05:6a00:2e97:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8de2e5cdf66mr11771881b3a.51.1796701837583;
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm7043838b3a.18.2026.12.07.19.50.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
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
Subject: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Date: Tue,  8 Dec 2026 11:49:23 +0800
Message-Id: <20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9srz6yw11y8huc6dyzdfm5ixme15f769
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E5ADF1A0012
X-HE-Tag: 1796701838-105165
X-HE-Meta: U2FsdGVkX19o6jsuYqO5Tv/HgHifcvCtX0nLSNIU2FDnWmSXvBgUdQ2xH4NvrG8ufVSN0b6euRxn6OfiFa6p+LMQleNpzKhcjb/Iw6PdhZQJiQRkVSBJIZiv77Fi5vMeOm69Mtg/IPlkooqo4/AraDOJ2pgJSxGhkDZeK60ib7WEBaLS3xken+tbHNNuoL4pBi8WF4GAGMy1cNTV6eL8gd/cl777oNQIjefqjlyswVvK7ud+UVS/71Yuu9dZlRMwyDKpBgVz5olqUV59QHTPie8d9szwm0/gK1meYYV2dhAGX5KqM8llpPs7y9SyBe1nlgCP/axXjvTw/3CDggd0IoaEIazstHETIZ8mjTc/KWEwGVOALtOi1oMXo26tqF9y4Q7CEJfbjqESkjc2lfr/+ET3ZLKoK2f2LyJm4S0uAMB+2xJ/zUQWlXEMgHgpLFq2l7SGcGPgPtHidGf/06eRiDtk4O1f2TGN0zJWtxn+Ziji4Bc3VJXKl6nNf+v9JbQEtXDgausJ3q1bEvb1NBXQRkq+KFLy65Lr2v5rcnNsMu2+GTVO/5tjMEdORfL7rzkrrAFIV1LuQekOnukfjJHFdmbWT5/MmB0ShYIhS4EiD8rvjvamG2i5P5GNz6VBRZJtmP9080q9t4zjMr8jitTomwLHN9Tw+xlZvO2WB1h77BUwhXS9Kt/ecswHxpE6SMNns/gWu0yVEIAZy0yRQQZQE480poBd3PFGMBQWYI0DGj3RmFPM4/oiz0wAgYnV8ozMIkFwWFdAlybSCrwO5gO6KkzBcgdewhLnKyUiE9Cv5btJmnzCOTKUDGC6gdGvHtK/XsPuLVFxV1xvcWEyUi8uqd5KH2x4kMXUzYVDVJGwjOrB4WsFDjfwzvGp2BX12FkKWrAKr4TJpYtiCfmxRHl9HfZaAttbVpl4VckID+qgLwhrN0v87f88sKnk9T9IPjWoZcMNDSJ+d7697BJnnWK
 3BJq5xj6
 ydqI/uOSOA1/7gZFBZm91K2GL6grrQO7Ic1YoQK+Zvnd6Kb0JWkotaZBsPq+PtrjEeq9MXsZ3myYG3xmcM1V9F16cTdGKzG+JYEdP/9SVg2B96sO3lDQnk28bYmLxV2iyiUoHE5hBItgwbq4GVMCgp2jKTScX2obEZiX+EMJbiBEUrcXHYvMUHGQoWa7R5NjwAPgNnu+A2vgjDgpz+QcAMa0tzBgy2IYRwbyuqXlcljjc7To+vcLiXoWZKBxAPGSagZmR2hhXRF+iEj0LoJZ6K5cvCaA1Pe9dynNFXg2BizoB2+EQfgLdnDdxLy7KgtHiDgdqhp8FBYmrXgrAzoGoBZkk9QlSNSdTiXJSgIb3DFdL4Ph3iXIfWmvoHih8bST6/p7L0+7DaKiG/y5uy8oFWE251C3lRCPIh9N2W4hjXEkAwzcmPXg4PGXSfrTWuVdcpCbs5M5iWv1M+JpFbdIB9LWctHCs5i8JtDhyQ/WJjIrfGdwolToz+7GiO5Q490eNeyMGp2oJQzhEf0hdGfWDcxip8bcWN/4Wly4ZVrns2utWL5y3s2XTz1syWngaJP4UMMNDARwfgy2bsBi6L9UriklzJ/l/63fmGuY1JST2E2q/sUATPkDc5e4wKCtMlYJQihwwISoPf/8phL1k3Xb9L6uJ3pocF+e6zJYWb/60JoHvREo9wAjbwpIQrIL3umQ7CkI5DzAZ3U5bwmMUg2bzju3PGoDUgyLyaBzR7pebMmLxwm3wxitC5RUcYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The native-width and subword AMOCAS paths duplicate the per-CPU address
handling and operand constraints. This is a cleanup suggested in review,
with no functional change.

Factor out the shared assembly while preserving the expected-value
input/output constraint and helper interfaces.

Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
preemptible this_cpu cmpxchg operations".

 arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 275abdd1c5a76..1bb2d7e5d992d 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		".option push\n"					\
+		".option arch, +" isa "\n"				\
+		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
+		".option pop\n"						\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "+&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
+		: "memory");						\
+} while (0)
+
 #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
 static __always_inline unsigned long					\
 __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 			   unsigned long new)				\
 {									\
-	__PCPU_OP_CONTEXT();						\
 	u##sz ret = (u##sz)old;						\
 									\
 	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas\n"			\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
 	} else {							\
+		__PCPU_OP_CONTEXT();					\
 		const long cmp = (long)(s##sz)(u##sz)old;		\
 		unsigned long rc;					\
 									\
@@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		__PCPU_OP_CONTEXT();					\
-									\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas, +zabha\n"		\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
+				(u##sz)new);				\
 	} else {							\
 		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
 		const unsigned long old_field =				\
@@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_AMOCAS
 #undef __PERCPU_CMPXCHG_CASE
 #undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT

base-commit: 3e9715c757358569d1fadd1231c04667139d0055
-- 
2.39.5


