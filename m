Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79244606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aUq/2MWH
Received: by kanga.kvack.org (Postfix)
	id 683C36B05BD; Sun,  6 Dec 2026 21:39:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65AF56B05BE; Sun,  6 Dec 2026 21:39:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5230B6B05BF; Sun,  6 Dec 2026 21:39:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2601B6B05BD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:39:21 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A1F231407E5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:20 +0000 (UTC)
X-FDA: 85515630480.03.6DBC713
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf27.hostedemail.com (Postfix) with ESMTP id DFDB24000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:18 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="aUq/2MWH";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf27.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611159;
	b=UYEVXQqiUKszlrF8o8ZVWTDeF8FG+YAhzocO5Q6kbkONxjgEyn2H1OfRIn93seUrLKxs6Y
	sJjtyLf4sT9rluFhu5AYBk4HNAtKDcTWAYa3FY6oBuS5kGn4LCbb5XcvCRsK0HI944pJCg
	O9pS4pZrHGzn1XG55mGmQiFKJQ52oGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
	b=Xj3dLHd5LaF6fdaEEkqZnYMi2qN0+sDVvKse1bmpZGDP0Lxl9kDeCdOk/Gb+bD4cPg3ehV
	8nZdpHP0i238+0C8bwLmroN5vFnFyUSFjJTZCrsyHwjPS9uTGE65MeH35ys3cKkYv8h0Sa
	mvkBeJoC/Os8EpQ2I9rp3Trs2ymtvOY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="aUq/2MWH";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf27.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso108435c88.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611158; x=1797215958; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=aUq/2MWHt8BYMbIhCLnJIFDLNHws7rzvyXAzp3GZFho7WDVo7hbJqjZPAUXhvh9ozn
         U9LhRSW1DtsDe1EVlVR4XiJwzCZS6FFtxCcOVTGsCCFexqu/xDqdqi+YDrOFnnn/rbFp
         IhC5jUo/WIqtg/vZ7vSzFU6ZrCKHPStXqoRPR3/W23A7XXAoU78Mh6b8kRcTvoSH8hN0
         jEtN4GsgYXBcT0g/LRe7jihs3Qedro2Bv5a7AvTVS2COPZoB4SSQsXu6c97hCOQTbSEp
         2er1np6c2uzu+biBUA8J5L231TYiXdmepVYWEHpYCdq1TVbo+pkY67X+o6+ARzaYZLF5
         6Mig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611158; x=1797215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=rBNOSHGOfB843OlizUcRTELLvvda7F7XvAattasd2joYPtRBo+X5vUOig55g7aPruG
         0RmEecImaBjYRbJJH3PG6vKd+Ry664xtR84o12W0Ppq6BnSZunyxt6ZDZKAtu0I3uxe0
         bJX9K5nr208hIT/1spzlfUUqww/2kUYqJmx4Te0zEo7Bb6/Y/jpdTtoRPFCnfswQ2s3V
         wOePUDwerXtGD9dV8EhIg5xu9UQl6CxtMyGjgmqWjujStf2S/37wuUlp4/7KMSDyfQR1
         MbWcIrdI+bpOEuYM4IXp4lNnS5/oTB+V1BY0BylbJZwW9G55nK/JNxwWD/Fogd3D3IIL
         NIxg==
X-Forwarded-Encrypted: i=1; AL+hErHJvki8w5Zxpv+n59f27O1+8R719tVWZxrVmVQzyoG3KOTv87+RTxr82gzG0zIU09u0xwVg2O/oZg==@kvack.org
X-Gm-Message-State: APuU4Z9HJTbM9OXvbGkizzVB4g3C1OG4tb06yB4bNnrl+RjVfGOdPOIo
	bAsdYFYo5QGxU2zinVohiJBUSeWYtClkbp+suS4/tuLF7XelJ3M9PJAI16++5WsEn3M=
X-Gm-Gg: AZFdTZcbUe2U8hcGl2ySSgW+cfJmII6CbuK/zWPv7FRHs1l9tBTBM13kiiFiiOMu/Dl
	fRyMbLoWZqB5uCTrcKLII6d8mv8cYwTiXKBxt4r/K7KPf+lF22fk9JtxMPfdehgQGn5rGNUSgnt
	ACnQbpCJtKHJs9DVVlnJiVQ2zWC9WkkSU5MQfs6vK8/oW/FxON7DIhqcvgNfDyFE2ahqnQpM7e2
	nnTvkqY5pBWPVvkKgp8Da9tqrBH/77BRQQi02qH3cmp+8A/l0T2/lzYIypGyQyUDR/TaLfvtLAG
	mNh49MirU8P1aGWAxiCs2rJeAWl89UfVijlheyGNC7A6pEj2+31CJHJbZy94onPsZtsn43jdmT0
	mLtPNdvgetCYo8SBwdUK7eM6oFNbgf+fueGNw2RUSJ39dMNEd7Vs/0X1hdtkcEDliOK9GTBgpgT
	Kt6Lqsf3kxALEXPh3aJZi9XGJarS2DVYt6qsAct3U+ARaX1D1ucWqkS1Q6Dx8Vld9q7bAUeUlF1
	is6D8TT6/tPMV7X1/OmoqbVWt/gu5ZdgYIf6m76010LBQKUMzSIKk6/I8vWKSy63FgLfnSyhr24
	1Fu8Tmfhi2GDyHWmw4g5mK12TtQEXGUcGQbYhU7V4PacnKMkEXeUBDi4yyUq/PlvltYP
X-Received: by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b5d70f8d2cmr8782114c88.27.1796611157603;
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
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
Subject: [PATCH v13 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Mon,  7 Dec 2026 10:35:49 +0800
Message-Id: <20261207023553.4591-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 43b1k7rgq1b1ibwssc1wtu6jsyigeboa
X-Rspamd-Queue-Id: DFDB24000E
X-HE-Tag: 1796611158-772218
X-HE-Meta: U2FsdGVkX1/0bYf5XmafE7SCMuKcXzAsjEJGi/lAoZ5mShNgdW9Luk832P0xzlktwPiyFRM8mB8QhJQ52LLiwE+ZpVvirNGfP87qkwAuSxaK1hQyJDsgNzzI4oFmDDonszOkvVSAbT/cSGia5bn76AKdQC79T7tJQtd63xHxUDG7sxNZRg4kz0PQnLr7ePIW0BNcn+23wGwgA2+OaA9OeDRFVF8gdqmhPfVb+CvpCw28RSNWGXZ+gfhunv77zMY1iMAeMbEQ4MnP9weFHbno8Msfl3Pu1bH1hHYjaF5NNm+UrYp4tS9269gvqE9wVRrNfS6jLYR1utJAqzepcB5zJIeC44K5azyEweORPjdwnqj2wowBvOwl4GACNmVgzBwxjRLABr7a/IXIDleFJs/1S77JK1U/OfIesGcaxfRpUIGw0NGEJm11ai/nU1pcBVX0wwI7jD/6pwwS47i5I87iJVmNgDOtrlRF8Pn5OIcPMyJsBCkeeOAqUvApJhBJqNeJ7oZZKZ4sbHQmfhInpf6l2jqvI+4f+A+SyuQfSHhTVHAi+3OCxwI6X3oiz8aD2YHcHLms0y+GlpJERshtK/aFm50o3RoyeluBhKv9hylEDTrqGhAuofdzDJUhFcFVQs4hyRnkeZh7o686ERBmJBTMoJWv5FCaPeLhhIp1MI5Lya8E0D8WUR7ZsVpnicPh+iSK2hSnkd6V0SkoqSsYJQvaImg/0CAFEjVn50RMbi3qlyaiEIw/3RVigMFmUSqjJkcthzsysZSvZMHLraWp73qA5YKbnd1/E6ECrMZVwrKguhMZlfY5YOBMSlOjhnaRF21EFfhDZ6beU2vi7LqaMWD69Ye+0sMk2cimkHXAT3oFgjLbI8jXTrbkHPHVkpr/KZvXsLPgcvrH00cUSajDcp4C3SlWy2hwosbtwKo0uMz06UYWeUwDJSm7RZdVFw8peU/Vobm29mfGGhGGWIGE6il
 0Lc9cvve
 OrZsXMCbqyg7sYa5s/KSJW8bQEBVgf5mxXazJIATTV6NQC4M0YNXX7OmZHeYYHwCkN2eN7xtjy49dwqNt6yLNya7eXJ+f5XAPJIc2EQ935kgg6kgXBikjXFywEnLFpr1NeKMqJdZy7/rfG4e/TtzsTGJ1r3lyjfTdHSJOqM4V/vHcp5wsgyJpODoH1BKdG5cGb0iz4fXZZaXrk8DyAnrX10LRnBjXzRxnXvZG5z5K//j7B6YL6KAKXgkRU9arNp0iggUnodBvp5Zn9uUqtklB6ViPSEXJhO1+j5RutuOTJaC6VorHOBdutBMUhEedWXs7FIcLEP0Efuc74/SoG/8spW+yVM9tvh8cl4Hqx0KeQSCeDdpWcwwk5XwXsBv7vzyqd4aSx0FXTdLLbpZavy2+1fJ1SAIt0rvKgTXQkDv/55L6RKGIat7z8UcaefGpwR6qT0Jmi+KyOrbYdn4j2MA3n8CdPjQ1Wp5g187eXbqNTP0zl1bwGRBaMbwDFYHLQOcNP1o/Nvgn8KWJDgWkzABKGIiI/IK+Rl23jT9uCE5tRpkTJsgQ4RDV10Sui770LLJKInnX3x1Bir6MsiPf/18RPNr2wfehgWWBJsYvVyvekPtCqxUcUDMHYxbhk5GAZbpdMHcPaxJv/BnJAXRBVxDKJNThCHy/IkvfjmjQUM9nNOas0qvuz3w0J/M1wg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b31bcedbf55dd..cda5c143a7cdc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -286,6 +286,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


