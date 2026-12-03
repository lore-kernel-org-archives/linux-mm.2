Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E53B4606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Uvt65I5f
Received: by kanga.kvack.org (Postfix)
	id F3D376B05B2; Thu,  3 Dec 2026 08:56:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F14396B05C1; Thu,  3 Dec 2026 08:56:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E03216B05C2; Thu,  3 Dec 2026 08:56:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BCEDE6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:56:30 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5DCA54069A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:30 +0000 (UTC)
X-FDA: 85502821740.09.E56150D
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5CD964000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:28 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Uvt65I5f;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306188;
	b=MPZlCvV9oAE6N7rtZZW8qyDs8ZLTDeIQ1KNZvlH7BJBiNK73OmTZ2D6dA+6L3dJ/PTvrGr
	kOlVuhhkj07M0OdLC0DOgeKinY9pjgQhH4woL5teypGBEJmTDYf0JqD0XAt1N2kyQpAIJn
	huSNnIF1i1HFVj9LjU+UAlWsuw9Tv+k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
	b=VjNBDWp3/Rx9GhjJcGlX+8UHLaws8+9CGM5cDnCpecifkeQE9OZ2rXbHXYtiV/MCKyxxff
	e6JhMjzBtRHPhSslEOnldL/QH5P5JTFZak+YwIeyJ5z9pNi54src+0h6VDlLgViHtQThIy
	c6WhQVMQTUI5BmdX8pfENMDfFMk6Vkk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Uvt65I5f;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a9f9473029so10673108b3a.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306187; x=1796910987; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=Uvt65I5f9h2d/pGr4J6t4kG3E0GBuG3lzuS76jGUJc9ySKNIUHGGcqEzOxVauc37ls
         tmKrJNhPwArpC0HqAUaGgOBxA5zC/p4rXDKNIeF4y+t63YoTmj0jl+7F7U/oZvaWSsXV
         NkHFr1IZjPEoB3THqNRQA566+ZsdaR5+4EecmbLoe+jfR36EuYGn+cx9hnuWJhIs3Otk
         5fQTXNshw7hjJ22QZjFTQevFCvalMSIk6n//tZZ0xsAeqMwW9GfCoaCbL2xRtf58wSrF
         nLU3VpLgnMym2AGnCeB1JV8KNSFWFQmJDi17cdU5dlgCT7PazTj54MgVPpIndQK2Thg2
         cVOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306187; x=1796910987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=XzyZIIa2/0XgqwqzRd3xVHmOl68MuP4LVLwwW+RXetoFINGZLtz8FR7JJQKTXiFIaQ
         wPJx6uuJECn01xX3a8EHVzyyszIKCd5fdge/unkjODm6+XXu5fEQGGFQqhn8SiRvp39M
         6dE504xsLwLmfR75hCZgBD0WLSp0ktibWhQAale8TgaWWJi+8Rtl4+RG9qmFnUrUmyFr
         scyH7uKRJ5TrahWu1MpkazQoDHhCxQ4JfckfH7aR8I3TU3RtFS5xOevbJsXyyVdtO7Ps
         pTY9UBFAMd2AQ4xCEwuIc8haM0Z8nDi0rIOtwaZpO9XR1GVrAXnAKr7/TgzlTNl1izMw
         RiBg==
X-Forwarded-Encrypted: i=1; AL+hErHMWLYt4racgD5xfRJ2v0bfag3DSbJe+iyzMnkfuXYH97AWSkQdRC6cLxBbKtUeKks+P6qJPN/Fzw==@kvack.org
X-Gm-Message-State: APuU4Z+EUy4a3UK0PGz8Tcc3xJdiOr+3o7VqL9ScMUfHVqEGfc2wkjg3
	+1I+VcZe57PxBrRIAlKx+50LgIOGljASBxKLVytINg/f6hhRlFyvsR7MshgmDECNEAo=
X-Gm-Gg: AZFdTZc7zArKwLytO5+hKvGQQ/wSav4mrPcEQEnCEAV1tTJBxCZkKQ6is8dxHt3IMqG
	1U1BI7RpNA8VdE2q8PVwL6GmfQCv2lk/8qR91lG46a7OvfHTr5rSw63B8ukpvopl8tIHWXojf7E
	l28INPOM794HOAZ4sLRiepwEiAQivbg6takKXZU8QvI0iVShXYDSovmJWl5fPjQggCU7Ib1Md/C
	JZrkZaiZfhIVvMlL0KPA/yRxmXMblFyN8BTETg8KB1AO64D7dTBlqJdkFOwD7cv2AUroNVRqlYU
	UxK1nDsAfwGe1ntAioF2/kJPOLia1K2IRGYs5XWqrWtEHlgnSuQdl/jjaxlc0pSm1DTpH0hgrFa
	+6TnwH6ZmfDkvZ/EzLSC3hKzgmwglOpNakyPVNSjyj6zCx21clg+4gtm3SuVdEv74U5iQpFsEVk
	PeU+EDnqiMmMJ4BE7jwM2JdYrsLSwXeuLq353JWcXo2z0NDqa5C17dNJqY8Qk0thNAeINo5F3+H
	b7IeLiiFTwvEIYAPdHCjnDyf/Avo/5rEM3NKuX7p1lt/rnDjA1OgWfnM8ZXTHms0QucaKAHxfUI
	16OzPRRf5waIoSJbKeHgM0H1uOCx/5vZWxv31Iw6xcypNxtA0Ew5bwymkEbvdtQ39Efy
X-Received: by 2002:a05:6a21:328b:b0:40d:5157:feda with SMTP id adf61e73a8af0-40d515808e1mr19546426637.3.1796306187148;
        Thu, 03 Dec 2026 05:56:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:26 -0800 (PST)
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
Subject: [PATCH v11 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Thu,  3 Dec 2026 21:53:22 +0800
Message-Id: <20261203135328.32990-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a4g68tukpuf49cxdwen7jr1jgsor41wh
X-Rspamd-Queue-Id: 5CD964000B
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796306188-836754
X-HE-Meta: U2FsdGVkX1+mVJ1VLm4YLKxgr74kW5ZfdaemY3KtMDy0jcknZ/4QhwJiom2/Dn4I0TZ5qAr1d8Lsgk0KqzXmhrc4+yxFNj+FWQSKaAoVaS4U5tTI9LJXazBJ9h3+Xq6j+Wma9dvc2rBzWgN/gyn68uoy3P8RZI9MjxB2EUXqQyhhIuH5Tuh6B6uo4kS0RDnNQ2/b94opFS60z7Imfj0QxFo4vDPBwEzK6815nNxKd0zNK2psFKAjU8RQdRiFIifidXYLrOu6akPtQnvKc2SB4fKtQ43Ze8exEg0j4xJkj60Z/88ytuk/AqFTlkf6yEZHcFefEUXHJ8Pf3MpV8MZ1f9gRyThJ1KaY2dCiFZYeVgESX/iRGVxy5lsgcxnN9CH7RUMPylZJA+qPRqMLZsY11SNt4Xwinq6LYmxDWUwrB7curqvUeA4qhAQeiFelDI65gI/8SfEGY5dRe8Wm0QRm0+GtArfW+iruQqvtSNt/nkvz4y/ojCSMFFVehzrjdiL/RrGDiytcY4WctYkEeBF9a21LhmrDitk1Dgcph2k3q+kEab5aEO2/hgIIC1FfpWFH0PPcIwA/+NPYyr2DgyjWCF7PPHYkwrPL+HCUCPVOTCr96qO6NUmfkbCx/eUpb4erqsjafA6y8LIJ7xk1sSqcH6OcGnt1eWQWHsr9Ojmfo/1O52YeQFngbUyXOZ5nXN72Xd5PHz0s4jpJ4OKfkGQ3QOFgNIYv3upgzaroy10kqeIbtbggdLFdqzt6QK6h3qGdY9IY2vJ2h0jWwDt+pnMx2E0S+lMQQWrNWWNr8kDK0Ii8mqslyRLV+DjNCr7dRKNt6dUg17wOaak8xxUG1rNiJ7ZnsgkeQS6D2P2hQw1GPaGgl6UlQLkR/RCxGPt9otIQ3W0CoFiWRxj/Sf0GEih9YuXlTGK2gdLJ4I7HSsmd1GCb95pOr2hRbvtnAMQZwrhNdlxEZ9Nh5DX5zWHXF+q
 xmP57Vga
 ZHNOFTlMQ/6+bjJoqUeoWgf14dC9ec034POaLmgEbGpxXEEwk3Htx47LcTfZCJ8QteKr2RRHVCatRW/yi6vpXGx9juvDbiLCxI7rDTn+AOJriOuGxV/dQJWQQaUVaxRhvlTT6sjerxDX0JHJP7ZBCxAAtloTMkMuHe3g9bzoZL+fILABxm12BH3WofSM1Pu6UegOhlIpiR7grncYaHA5LY2+zdSruRhjmLyQuNPCOCc3WR+SNNGM4VVoKu/kBMvt7GjqSM18t41uTa93bxHYHThdP53JJG9IgfVDp8hIfvvvFdyuXVj6jVnCQXeDC7yNQBv4P7AF/dQsbqif2TWn5CLt0FS0fiHvUrog9X9l6h1kbCGdpR0yGRv8zObgCg6IBljp6K+H4iIyaRVQhN0FuicmAEnumhJXlhSA3qwCJ/9by25yupDQumnHwfJHtINanqWADWsXjDAi+y5y5QXjzeT1EvYY+X73dIhXFoG9n+ud6+tB0uRuvGStSJeRRkoeiaJ1nw2dOPAOg+NU9/2L93tGPkqNypT75ISLvYMiOFMkvG9MXU6GD+R0D7/N31BMZyl/Q1xf/Fm42U8BwsP7namz2jO0l8mCSLNm1/kzC5WPDU2AC7ErzqN53YaN+9EfdcDy8e2N/iI3dM0PUKg6OJ7KBp3mPhVd4kNn8vQrpbT6eU6VMEtTwPtGlgfYMLTuOwL33
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index a5ceedc934b54..cd88618889494 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -176,7 +176,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, (unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END

