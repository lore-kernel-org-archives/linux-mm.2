Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA565606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RtHbt2GM
Received: by kanga.kvack.org (Postfix)
	id 65FFF6B00EF; Fri,  4 Dec 2026 04:01:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 636AF6B05C5; Fri,  4 Dec 2026 04:01:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54D206B05C6; Fri,  4 Dec 2026 04:01:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 270CE6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:01:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6AD901A02DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:44 +0000 (UTC)
X-FDA: 85505707728.17.7B415C0
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf20.hostedemail.com (Postfix) with ESMTP id 822D81C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=RtHbt2GM;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf20.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374902;
	b=yRXSJ7vwVaKFzhxHEQ6EvMkYw1385Bz1US43JNwna4E+4WYW3MvOW2oYxhDTzusQY/NmZp
	6tccyD5q8zxHF+TWSRmq4thjuhwAGBCf4V1RAg+mrjyMN8xpc0SF6zcDrFzkVN/H8VwTwJ
	KMrmYo9NQwBb8TFB7jk4Q3hDb5SWZlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374902;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
	b=Vg9cWS0Q65hyT1Af69lSi/uJlMt4uosPc+Kvj/Itite4Ix45YLDxPZJZFYx9X3naSUSlaA
	u56BBO8lYC6AuDtNFE75/pR36CPWPYTSGksF6AbU+AyJZT6JS3wz9zH3srXpUMLGZ+YHFq
	vHC6e6aVTHSxZF/I2uuyVC6EFGRx3AU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=RtHbt2GM;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf20.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so469933a91.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374901; x=1796979701; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=RtHbt2GMmpA3I4WNXRCHjikJVxFpCbyJXsFWWU23QvmmMHmRW3MWl69WnBDZzLSQuU
         VebV9sMQng1gvLokLE+HLU/nE+4rwzJcJgRyqAk5DGlKqAHPMvf/LZo8GeU6td20vwUn
         3rOQkz6wmCJ9lK1oWiKRma4TTNnjo4rRsIuByMnADzXv35an2ihrCXXpvRfS7bFqbpV/
         /8juKOPvyOyNONXxtGgayJ8i89mQcJYnhy3dLRi2PeDY5I9/zr7LZXeGpOnVtBHGs2Qo
         9gVgHSdPMud1L9f3/2p4e7RDjOd+tkFJYyOGKAsBQBZhNEW3QUwhbqEVNoVrv1E/W8Ux
         PNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374901; x=1796979701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=hLJk/gweHV3lfQPk+N8UhOlNHzsMSQstEi/WnmDKiTRG/T8iaVPgA+xRdnLEolGTjH
         X8+Xab50Ul5zLrT4FtdXfLi8Rbjmk9qgUbJ+YLs15Hd0SZmTwo9gvEmIeXMgax7A0dqA
         XnTpXczO3jovPzzbt3euS13zfvt7kvmO2uIOebalm8p8f1poXqvzZfQN3Frdy3fKGkl3
         3DtByNoLaLh8npnNp3VfshWAn3vWvLcroFxaGU76WcqKW39gaoJqS0Faux+TPO8w02MY
         8XIR6FNJogMqJzLYlJr3VRcyipD1WbayombZTJfyIUqsKFF9CR52K26T5Fiwan7jMua4
         t7nA==
X-Forwarded-Encrypted: i=1; AL+hErEbTj3uliFQtdKNvp+SAIMoHmLxtMkqV3rFCQMizAcaTi/2ZvVid6IU2Z0nNswNo6BkIfC11TF1KQ==@kvack.org
X-Gm-Message-State: APuU4Z83aWt69fuQ945u7rKwlr2qeyjddDe4/JbwkdhbMS7JD+ITsm8U
	YXNCuTtEmpC6KB4zaNxUP/GoRBXceAbYSPGIcIHqUvdcpxemX5caNiVCrM48bAz6Hcc=
X-Gm-Gg: AZFdTZc/MnxxoTltQtcRCVAnSsYH2s0s6aOfAZ/v25JgvpjLKTK7Ioy7OKwgZ1dwi39
	dPlAZioeAFyv3OuT2B08kcp4O5+x+AKXPE+2svJ/ldcFf5J2yW+BFxJCYxND4hDas1Z73RO0zj/
	IHwP+7DNn2t7wUvX4+RPdu0CuNG7B4FyPXa/lOZ0OFEiZNUVb60NRPfN0spLANbOod05bGwYlAj
	BjIttmsWofe18jp2pcA4HOknywxHzrWqkjUH2kMTTqm4RLT9GjjL1tjYpsoBDCQDvrhq/HQOEKg
	9GDdJBIuzzaqLzn3PI85d7ZY0m2OgbSe+ITYbrkU5xS7FYS3pqdfrIpjn+9Q4hIohQtiVSNU9QJ
	8Zx086Qy4Og2ayActWS00f77TWjEnraOKkc/9wPQw7SwtAF6Hi1xvsNm/8mouq18RFhAFPlBxkL
	9oQe3kY10P0FamVcgIQpdF745l3PT/iE5LIHHMRZ39lq+chm0wn8sjez0Yu7QFaZ7GDhEdGfptb
	PVyMxMHwTorlQLQwJNIUdoRwHbSNrSz2vCPfn3B+ZEXkeLZetppM8IrBWG/bn56g8c8ldyamPEH
	Ju9cPN50cuitctR/AEyS93lEZLlr/f3wAvxxZ9FbocrJXLKWvIBEAc857WKk/BiaquVk
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr1250230a91.63.1796374901041;
        Fri, 04 Dec 2026 01:01:41 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:40 -0800 (PST)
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
Subject: [PATCH v12 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Fri,  4 Dec 2026 16:58:55 +0800
Message-Id: <20261204085859.42277-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wnpi6fyeb4h5oeso58pu7rh5hboojjb5
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 822D81C0003
X-HE-Tag: 1796374902-518125
X-HE-Meta: U2FsdGVkX19m5buMJsBMcusfPchYCKH+vrk8etm48o00ZmOkQaBMDYK5l1RdFoIoAvX0Jx2J3ZL27bMZflnFzHzDTTebWQXjvRXwZgxBufJmo/wkRDkTND3gcbrA3wfQ2W0q0ighc8Rrp+W0kWlfNWPohT7K4MYo3B203nOYtbIsxE/BcYeZCwhUUkAZ7LRJlAXGjcfO0Fu+Zw6xqflm93ORWQv+TIgsYzVBNHH4KdCaUUgxMlTGvBZld+CFtCxgptdPHFbQwPjGgak2E9W1gDsb0MS/O1fCUl2KUe67zT4CoPHBuJCc8fDltWPGg1nel3svOBa7jxGafSYIRTgxDfCMtMOVyHQlVC/YunCiI6ahbQwPQk8Biq2etgLMornXWioTPYs/x6AMOwFuPPb/VrF+QUbke/YyGObNho2WK5JEOrNIH8b+rL7cCw5EPj0S6vWTaKmKAdreM8V3OTFHT5kXGm89m/dNXRG5vCQwG/QKl82GsU+0Q2TLG4bT+gfY6NcIlLR9DRzPWe1EBzHtXv0vQnXidx3rwK2zunZ6eWzx0elz2l1VxV+7DNMagafNCYIbAuKWu9QxImzKMSGUfPxnEcf2iA/WEnSVYs7vHeRrtde5WvZkNggDlbRlnleKYgv3Htr3o7AdNd1ImPqC/0s76kZDG23PF9aeY69+WzgfsWUIBU+K4EXP4yTtHgiVquQer67NKCO2Xr6ygHZgvvNVt0u0bHBrNowqzT1bdE+PXuGzRpBtnEWifucB4Q3AeTLIuKwa54KOVoDHo0AGiuu4XUgGt5UesYzJfxLCPtjX2EhfrdDP8MxX81LHnZw76e5LwS6EWXdqq57l9GSBXZKPnqecazLKQi7u7Tq3pWbf7anbvO9ihHKgHcA8dT2Ft6lIdEOGOt7P2XBBI+D63r56SLia1TlrAam1NGTiJc/V84E4Pj/88+yhPEguLOGWpmfNqyxp9ThNfPTkqVN
 L3R89cVm
 u7IxpCCiMsmSrlenjrOsV/siZ7OYmTm+QPpvnPM4LSo2VBxXi4bIm/ti2haJavPdigDEgBwCM5SBrmMzTgrGOv1F6YjkmY4pra7U32pf86v0cKJRevxxgj8r3rdwG8gY+/GPKfMRQZ/XYV+5wNu2HQ2/VeOrQQ9hGAtPA0AxjPMa4NN5OLvXieGQWfMK7rq6YiBQTMqXHnTCCdz3UBC5OGXw2sp8U7zAXeSPvNBlo+3yoHh+JzP97FiT/XL3aMx1MpFxlRt3g9w7/v3E68UCsf4eSaG9TP5R3rH66CGnV/pvewgvQ1CqQzzdDU5H9o+dBrHIsBY7+Um/mOYCkWaXEZds6lrfmFgqC0PGb6AFUiCp5HCQcRvRwdgRne6InqX2et7vkgw3DpwUJsx04L4wCNQkxWGIu0hqK3vcoPm9Ni+keyeQZ78ubehYNZu29d1UkQDVuiQC6FB4EiEe0zoBMmMSCvIf79Jne/NQpTY5RjBz+hRhEDIAeVMmGU9uooYFfIB2Ya7/1nV3+2sH2JrUZ/ASRmM9nT5fhWM56am/T+mYWdgcmFwyM3peaECeSD+QypfnrPbdqkxFkYPtfKN4Y+BWEYL74pjb0eqi9bvP87dHCyaxaq2WGVv0C1OcY0bLpBPSwQgFFDgU+jXTSiOpXMJCU9p7dD+bezLQoN6zjIXwsr/Q6SZIGE0/vkYyJoubIE9eB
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
 arch/riscv/include/asm/percpu.h | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index f67dc601287eb..a6eb16cf2849c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -240,6 +240,63 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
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
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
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
@@ -292,12 +349,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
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
-- 
2.39.5


