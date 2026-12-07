Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B497606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WNhyuXJV
Received: by kanga.kvack.org (Postfix)
	id 1F1346B05BF; Sun,  6 Dec 2026 21:39:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C8896B05C0; Sun,  6 Dec 2026 21:39:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 090026B05C1; Sun,  6 Dec 2026 21:39:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CEE556B05BF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:39:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 56AE21208A8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:37 +0000 (UTC)
X-FDA: 85515631194.21.2FEACD6
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf24.hostedemail.com (Postfix) with ESMTP id 928CB180003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=WNhyuXJV;
	spf=pass (imf24.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611175;
	b=Co6YXFNC3KM+1ZSMxFIRXrLgmlLQN5VdpB+0SrrykieDwbgxTfLGxDfNmw3B9KjmFhH/dm
	pyLUp8d4C64J83S1O6fM5xIhZ+UYbaC9rO5VpsgdT/HNhQwLsrKeSXGcWgUDvhtXZRlSTD
	gZ6fVwFr/C5r9ZAzuPxdFPi6GNrU7c4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
	b=ruHxk2iPhb85yvVzt/ecB7ZuGO42BOq+tu7qMgqIr4fnYcWMwkz+jtQbBpJ3EtotGb52r9
	K0+zt46D+DKYRVd3VqwtouZEaWC2RdDUZWGBWUJV8Yc8vf6QcmaVrfBRbscyjEAiaPqzXh
	XoKb6sPbenLQ0uacJCpdMrtM9Kq9ynI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=WNhyuXJV;
	spf=pass (imf24.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so4630000eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611174; x=1797215974; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=WNhyuXJVozVVQDz17zxSPjEf5l5yNkcqNq+k70vSx3zCuJ0JkNUmOxqcWTiAtKUkNm
         wuLu3XiTqj81zyBCn+gC4qTdqDrfEiOGfeyHwEVJDTTLIYrVa9DWJZEUSBX1CI1EAPDJ
         oWO1nVMpIgrsGIIu1AjcB7mCOpgo7+m3//4B75/kRDTldVVBsJhYsSrYGi85RSRO5J1b
         DpWV31gv+uElWfs5qxiLlhHRh9/VBHsgFoMgN/e3xGR8ij9y03EA8Jf1i+H/o+ZkfFch
         99GTS7rqiHUDLjMRgiVUaoS94dcwbdiG5pkMgc3DwAj42C220QtvPT8bI8hslz6OZOcT
         zhDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611174; x=1797215974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=XPfVxAuxgFYXEuRrrupdNpVjxviQAh6bsHJY1avcngAaDYH1iwQzXnKZxbnAIm6Kzf
         xfMUXNy/+RrW+jPoRNrBQ1x6SNi2qmodS76WcaMd8sYtEyERprXxv1/QWrWioMLKQRPl
         LWyCjgjSHP+DB7ZA4MxJbUrr0wH8+LdA+NhmbrfdAQj8DnUXpIHNZGfe1PLJccIBNna7
         cSkIzWgj0Y1KY8sNICrV8+qWtioTKGcHlL8JgtyLMWTD73jW1WpXoPdDmCu7g4Rb0A0V
         qYbt725s/v9I8ASU7hI+mCD4aj5EJyuLU9w7H/njEr64euO5kMtyEyF7Z9/gYUCs5mh7
         IYug==
X-Forwarded-Encrypted: i=1; AL+hErHyNxXz5n60D1CD/9saiFHGVCa7fBVaEEP5kiAbIJrAuxgoepIqCfMo7bRNstFCdBvInP7BRnD7tA==@kvack.org
X-Gm-Message-State: AB4q+uGYO4r/4WtMnhQBDKq2lmJeqEBv6Rx7nAkxTsh4xjLPCScB9TPF
	vCd9xAb5Er/OltlAYLamHJI0DOw7HVUWW2bnUK4EI6n0DHRBsM7ghvUy6aRcoDbavwg=
X-Gm-Gg: AZFdTZcIQV9YXgRCkTPvSFP1gMc2qefwTxn2vIHNOk5mpUWdglJRrRcXBKl4uaX9qkM
	2vNCGs3NttnzIqoPkZuxo6aeQ1SjTKsCzCNuonozkBSZjqFou3kKPru37Vs3YeUmNm+rWdz81wp
	nmpkmGVYUoJTlLFflUmoB4WMfle3ZUQuzmG8vKtHkkwY1Xc3fzlyBzrK053KlfuUQP/ZHTS1Q91
	WyS6Gt5+w0yqOVwyAJtQITcTkY6NbQ2pQO89IwBI5g8qrU8Ce93EdH7C77xL6jLPeIVBjgl8dF/
	DBLo61IXll8gGyAKmCl0BiaQtGFRjhVwhNUr9UZEyAgxO7AGvKlhiBn3JZIg6jLV2lI1YaAEXIB
	XtihiZZLTA09wKYPQyHT/OIqakz6Y0yJRcWkroYI3s/p3VtLP0JSn2CglDJcQGlKQH8nHFlbIT3
	16OHJNeWQNjYPy9kqZ/74RSgafFHFL33NNlW8RfQ8bokuB6c9es5oUd17lSdUAIj4M5hlZZkNQa
	iRzpid4BVNsugc8LycxFTN0IdIQqZcLeUX6C0hyvKpbXoKShwtwObsDl4uO2EtsUolDnj6+N8Cv
	qkn7jfqBVnpX9ymm3mul3K5NUq2T7amocOJcfXqfmr7ENJHz7zNkn5PB7Vwk6ks3rOU=
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr8082101eec.6.1796611173751;
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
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
Subject: [PATCH v13 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Mon,  7 Dec 2026 10:35:50 +0800
Message-Id: <20261207023553.4591-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: phpuhmj933qih1egc8d1qi5w8stpfif7
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 928CB180003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796611175-119871
X-HE-Meta: U2FsdGVkX1/E7kMzG0MHOs6XVy6txkoh8lFBxM074OQSXJcRM3SHiI+SAYiurK6Py+VFk1q6TihXOgMXxpH58KiNuJBwejXQMvKSjIyApyKA9mFFC8azFdCIzxXTaKfQMuem74oEes6OWT2xsRqDLBoMyfyvKxk8tmFwvdw3ltgUAYD8ITSjvplFZ6PV0zBgqiI6FsHYSI+fEfEe5Pd5uXaEUT+pNDTRNnrwDjOp8ftC3l8goyiC/N53juenwwPSB55SPelQXwSMNr+oowu4sPR9r1Wue7q6JzkCNTPsHD5wi9yl969Flyx7OmqNAm1FmCSliQ2nwuBs1yoSw8EG4GpTI4th1wy9osS+deDxwa9wDyUkUsFTY6LqajU2kU57JxVmDt2w6OuAeCJJVa9W4Wuue41fKH+GAdJJT8gpZa5m776ir8P3vPB32LmvBgnnEoCziOF5d+uBK9tg/+y8dMboDGyCBo2MeGmuGaGHjJo2Fqz3wOaaXGloYVXLW8HsnfhXEF3eECQCM5gfxOl7Zxh5cjmAvPokOLiJcaeNQjhKNDH711jC1DaHUBm9RO/0wqpxDcnvirl1bNKbavtDabTirI8APG6K3g+4t86RCEscmEjlxfRjUU8QViqW81Z04+C72PuuoJrxOmUYmRYRBQd8Z5ulyayjpMu1BwPTkFU4Ka+X+le06Op8Myu49BU0z0QirQh4nTDb6yWcAKLNyRf8jaQszmHytylQPhaq7YE6hW+L1FMTwI8cGtSZtHrQ2i2M/Tp+c75ocXE4XM78waJ84nH5Fn3IA8Ksx1GyLSCesCGUZciITvg6nnw0Zq8Uxf1/bbc6hHfhsAptlSJE7REjB8MTLQGTesv6I9Ryfbu2eSSMFAK8LySCeiD2HrgHGnrWCOCPw63YBqgNOmFG0cv7bgH6XMNW303Tx5/vPyBgD8TD1VIgso6wMmSD39DS5jUVutwdPXBk49UFXRJ
 D/E/ULQG
 iGQ9UwJw38SmVDZXJs7OvZuWx6zyaKgPCzpwq+hxbWIP2eqCjpErNXPGOmIgUpeWlfgxdQ3C75J0WSN9Pa2A/Qft3s/XW1j9LtFQclAEyqj83rl9ZeZJj72Qsia1NXvrldFrkeXqPWCKqkyc8iuh/2bz9sq/UM95wCBf+fckPL/gkAB1OZs0kaRZeYddSlRkolq1fMDPnzwQQE5jVLQ49y6toO642NPJfhYhZ8oyJtadePv/VZtZh/nQogGtJ1twz5KvlER5UjLBwWrhEG7SEBDkxS7bW3g+pqVzwZqEoGc6zNgJm2qJvQS2uJT6kBYf/NC6A2o2SylwgROFegZktJ2l6YC4ru0GdlnyeWD7FHGyrcRV+4RhHDILqZcMCRk4bKQ0zflueir9BLVBdnsomLWKHpLsdgwkcA6HmoKiOK19HhTur4aL3y/s6KmRqwztt03JhqfHFAlUQsQzaU/kzsGFualDZneJbuyegsz6K+egaKldS4q50IQofB1nu3d7WWXCVEmX2z7wG0WyIEEnO2Zzu53+dfFlw489dtI+7IxIn+GyRYYldmkPK3DHp10qLIFjldubIvOmQx6Ht7Y9gnLQzSp8syPWvIh6KXtvOObM4x+jalEa1Ah6teR4sLqiD3VhiuSDy06x/5dBonT26xTZTUW8WNIxTLwYRO6T+81BcAT/pfN5S+L8AtA==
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
 arch/riscv/include/asm/percpu.h | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cda5c143a7cdc..18dcf921814cf 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -245,6 +245,50 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(64, .d)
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
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	u32 old, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"			\
+		"and %[tmp], %[ret], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[new_field]\n",			\
+		old, tmp, pcp32,					\
+		[inv_mask] "r" (~mask), [new_field] "r" (new_field));	\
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
@@ -297,11 +341,24 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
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
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5


