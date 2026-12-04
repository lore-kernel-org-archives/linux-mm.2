Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83145606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JOwqoGgd
Received: by kanga.kvack.org (Postfix)
	id A55046B05C1; Fri,  4 Dec 2026 04:01:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A05B36B05C2; Fri,  4 Dec 2026 04:01:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CD5B6B05C3; Fri,  4 Dec 2026 04:01:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 674E16B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:01:12 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 70A10802DA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:11 +0000 (UTC)
X-FDA: 85505706342.20.E15CE4B
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf06.hostedemail.com (Postfix) with ESMTP id 4175B18000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:09 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JOwqoGgd;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf06.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374869;
	b=YcD6D3rn4b8y+ySx/FVPzkZSziE3AnWD0Vn9MFTovoUH5oaHOeZe9RahWhUALziSbmqYjK
	+soziNN+V9VWZJ/8RJYrxVNw6pqbJAGksxFUSWS26ApZhzGm0p32lwnp0N3sbyLvbUh2wx
	br3cjTJ7BhmC6KXVI3eNf1jnAjMBFa8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
	b=6c4ZzbAxKDxHIRvhXJN0ZdCv44UzgQvYGmQdRtBvMGspENQTPZTtT2/5Hy4fzyACTBv/cM
	H5osQRqXNjiVCBtPaZh/FkJUGVfbAQMIGAxZZMyIcWLGwWR8ehYH70kKSnHLFO1fWTWf83
	j9mPr3UYbaYHaYjfPnwk+FZSA0u6yTg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JOwqoGgd;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf06.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso389561a91.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374868; x=1796979668; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=JOwqoGgd8cP4aQxrHH6TpSDjNei57aFe3QNwjOlPgJF/41glLmbFFmu/NXahJse8Ri
         IHtWvpBzTZMvDfjDwKvLiXjyTcK9p6I+TMLEVC3r3xjvYLhxBHSx766SUpxv/VodPolW
         rt9f/oVDTTOyz52tNMYO8fhbtLA7wz6YhnFc7gFvb5K7vcRCIvrJdc+5rg47UinqwdUh
         W2Sfpm25UwL0iJ1yW97NydqjkBH1eglFHi4qJh0HyB9oVaxEd5XfijxNp2E2/HN633GJ
         vMXHqMto71qBE1N35n9X4UElxKqdkQU9Mn9+bDOQGxp/8MmzhoVFSeXTLGmgbUOYeQzO
         cPqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374868; x=1796979668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=TOfweQZJnb/UvGXoqr1XdHqnJ7A4smvdNZ/bbo3KHNMm1BI6wAbSCsGs4nPfaFohli
         H44bprAAqHUw9zIDOG611jWgpH89rFl9dEH6COhMWqzoqPJkY/KMGWPXTErqpi9TEkrS
         AZ/jbdWjJ16H6Y1gE9q+QhceyLgg7hLJYrwpwOwcZQTrgDasvgrznWnSfpnUqUvah/TC
         S3s/d4eH3+qmlm9a49WiUGebhamNV6un1vBwg/rief4uMZgkhFq5+KsIWyCNWybe6m6o
         fY41RkEbKG8m31yPeMpps45n82tdAqbPDPSGRIRarlb/jtMUWjQbHrho/bEljFwzKoSK
         QB8g==
X-Forwarded-Encrypted: i=1; AL+hErGsdo+72AwrBH+advnl62KcqZJ2Ze3Eb/VjX067rqZm1LrFzuFl8NHS9SGLR6bBE1BqM5vr68h5TA==@kvack.org
X-Gm-Message-State: APuU4Z/dGc7iFQAD+0yhUyY3QYjgOhZ0OTi10vy5D0nphC1LqmXlU8xt
	VsGPy6ryiDVOQk+za5C51YezVeTXR+byI8xLxrwhQpyJHTcD/ens9WLUAqTlR/C0Zek=
X-Gm-Gg: AZFdTZfiqUa8qYuXhzakR/HYiZaxDO1OvScxSt7tJ2V5HjxI+9kmGK0PZEtw+MQ3EaL
	K07qaUrVVPxv5cx7g1RJ7xav4VWpWI5SWUTqKaiS3MUv5/l53jzU/vvOtedggajaU4JWAgR/1c6
	UTYUMw1LoB9lr4zSb5U6vs6Tz58xepK3Dw1JU29RKo+6CYxWg4z6B4EOx6UR+LrYFDX83x1hOcS
	ynYBRQmsudphTWV8dY/XH1WPqQaYUUbpg56qRlByQDpOQ3+QjrPEfK3kWollIMgDXJcP4jF5vrQ
	UuxRQA5ONSLymNi3bxP/XF3fFZmuaNwEaM2+RaBTFeImm6Le5RfKdoCqt8ebOKOyMnu0AlqDxvT
	RX5Bdy/tGmX6BHHgy6EOoRtPDp8/JAi7/bjcCGjrqQy8TtkeikNKFl5NGhvtVV4fAWgk5MJjLTV
	roDImnwHVAWDXdq8Knr6kbsGkdW2/lQD88zEgkz5YMVq3uP2Ugo4UPLY4s1thDrujGY1O6eDwXs
	bUBIa3Wxz4e352wZ48FeSzw0Uz7zghH5IhIo0TYo6n+pcUJwkGRqWkCVWvi40gTfeivYzotlmhW
	esFuJ/Tq1bnip+2zL3nuQWyXfHDbrYXzdVxtWz9iQQcnAPDvN+E33UEan12EfywCy/U=
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1179884a91.59.1796374867285;
        Fri, 04 Dec 2026 01:01:07 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:06 -0800 (PST)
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
Subject: [PATCH v12 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Fri,  4 Dec 2026 16:58:53 +0800
Message-Id: <20261204085859.42277-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9mpor9c8uc3npbhu7bfdsbsqnuhycydi
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4175B18000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796374869-969923
X-HE-Meta: U2FsdGVkX1+Qro4Y83uUQIxRuGpATPp7nKID8AH3FFvgzw9WLBxzZ5a/EpfCbfK2khMguK3QbCYIJOk/Iwl8FUbP5d15E6C/kXpqjj2GXc2b6q1MGrrxalzWTM85DqlJlEImZxAnQEZ+aGmlHrHLCd+UtSEtI5yKiHtlT3z8CwXQH9bTejfbicOFfj5qhnX1W3jnMOFx3jsOj1xmzTWjcFm0ce3xblCchtc8CU9CBecqSEgeEKRT6KKeu1FVx5WWzp6nKte1D/xAkkr7oA41gTaXcah2BSJPGaKfNtgUkNNxDhmkJzE66o57jS0BdlwqFU5lIdh0o34vce+mQJ62ErnVTivN8+GM68RcQJs5pavJN+kqxdwQWXgfZ4GOY63PWv+Ze6usO84Els9V5YT2phfNEthlG3X6mu/LNHuY1tWfnXd2nRXRw6P2GNRTRmqtKzcy3y1PVaT2cV1Dm57ExsdH9iWCYvxBTUzM5ORPs+yVRhJDN2fwCcagoLUnGZfV5/3jGmO82RQ9zzN2STZa+gQJau8UTG4IGccyudyZVAEIXIyAo1cwYR30veGTr4QSz8UD0oQ1yda/Ao8WtyFdrUYfkMoXZ9MEZHrITCrmVdkNhza+Ev0w1BmAu6pnm9qFJZJf7Kq0959zZnVhfX1+4y76WuoNfHTMcgfCvqswHSsaIyn2zyq2IxV1wNR1QjiG7WpC9nn3Qet8dXaLkHMB0sfHnn3kRcgCiYFxA1Jnwm//lC5p+6f31A5l3A1tTEn5HrE5+Rh6D87neWwgUjmKxf367Z1qw+RPL2qtqv/U/KIzqt4nUQLdBflSJ6aiiJ9d9E6BoJ9ov73t+4DIJkIOpNzGlnybH+E6oeuXU2unZhYnuO87U3+T7msX5HRJM3oKgJKWzvpaFsIwKnQgWt4XsGq6YbmimqFN0+m4XDng3H6To3UDs6HxJQz72uuAMsyCSjBGYAWPJ4k6lbcqvi9
 Qn1cfVBQ
 A+oYYCzV6HqfsPmlJ0g+BdPxYybPkHY/ecjFFKtYrq7IBDgrPyJsISs1XtfNLecsiW+PBWZ+1jfc9kLivrMkoHydtxXqCdozDwxI7CLsja/4Ury8V8SdsaJD8O0zMALiIXctY5YgDTQyvd+N58kkfYIsoYKbfSscce9YfjzZg1vjnvVBFvyk8EalFdbRCp6qZX1TrsiXdVky4gXemSVWJ5yiy1UhdRQWsnbttbOrAnk6lEwj5UuhbT3JFwWHqzKR1AdtdqubziW3EbdylddTQUkccz/FrGLwADwckpV22nybBIQ2Cp39Y72nV4MuiAcdeNK/tR4ZOx6fBNp5Qp02mAWsyrPC7to3tkzEiUz4Evy95tBUMwsfutPvl4MZFSQ2Kd0SGOeJKi0Fw0qgfd/erIr8jYqkFPjEHX9I1es1eLtOycJAuQtvWhrva1IImzPzQS7mZKAnBQh3I5Z5QoYOgMcCQt0Wx06OHK+pzNRzkyrY0qjZBNuXj2aUa0NHSDsuoTVEMC/eLSKC8VktrqoNUSDRhfzgYN7dxSuWHOizdgYfkdLkDpzRAvlPh/ANC0N8B6Rn8+uhjB1lKVsEfQlKHSs31b8c7/dvQK11gd3ARc4OKpvIeq98sJeGde8o/Z9U1C4agWhWSDbrvpIZFPOXV5/MSOiXhsmVKGp2iQAifWUXa7ePuguoZ66zFKNEbMmjPuMd5h6aA6GdDCYqEQJAOt6SRmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d46a32c78c5dc..6d0a11b49563f 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -223,6 +223,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -243,6 +260,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


