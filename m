Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 167D7606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WSCXSGjx
Received: by kanga.kvack.org (Postfix)
	id 204D56B05B7; Thu,  3 Dec 2026 08:56:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AAAA6B05C1; Thu,  3 Dec 2026 08:56:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0966C6B05C2; Thu,  3 Dec 2026 08:56:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA9B46B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:56:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6F5D9A8228
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:49 +0000 (UTC)
X-FDA: 85502822538.11.C9FF116
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	by imf01.hostedemail.com (Postfix) with ESMTP id A01C940004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:56:47 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=WSCXSGjx;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306207;
	b=yIEgoWYiTTW8r/4aEguQlssO0A+log5aP7GpF2lp4WWLwP4syD/z40g+NxjtL9R6qobH2B
	Yo/PGLhKjp0dVhVR5tyU0YpkFzdwv4+KRbCQetRjAs7jupcJQ3Q2oDAdX8rUIE+nnZzU42
	8bvz+PHYa29206CZsldntxL3y7V164w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306207;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
	b=WQFSrw3qZCdcq2bjYIQt4DuH81NMjSlfKnlsYfyT6R3oGmhq93vXuGtV2B6VQclKmx7P9s
	4f4R5LCIo3SP5Le3iVdHUGDQFcZmULYPqrv/h1E24+3Pcf/OfSSHXkoLdysvO4QOSkdpbw
	hY8JbFhQlwKr+xNrbSZ9C1Pc41SFIgs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=WSCXSGjx;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf01.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdece95eca4so3153226a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306205; x=1796911005; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=WSCXSGjxhB3oPyse9COfShhCJRXRe7DkAQceZEGXTfT6hFWTW8jSrUhGxvhVP0U0+2
         UlhEPd/BylnfTiX/kz4SMN/J5LtlFgOu4jmVIRmuD1b1ENmVa1zD3ftgi9JdekW6V095
         CM/0LeZFRWG+rf6LNCG0v8wpXtKnDqf7t6VECqcfYArXWxWDmOFqXiIv4wofc9d+khlu
         VYm+QmrJ6MwdMP4LTjmgm9bZ7HJ18XmU1ixws7Nys7fKpLaipb8mosCJArJfwmwXhF6d
         FRS4e9Ok/ZapJzQ6GeiaHCduT4bibFRzgNRu8K+Mo0L6qk6GGUa0rhLLS55cH1D5tkPa
         7ROA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306205; x=1796911005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=m5Jo9TNRA0Tvzf9yETsKFpRfeCAv97goDohU2v+x2qSqzTnn7Gop5Crx1URT6bG7+q
         Vw65ojSQrr4rvuUPih705J9iydxw2RY+qSZDFykPPo4Ej2kmq0DB9lAzjaSnsWgmVdXp
         jZXtGWTsmupf2Oq0F2hAKNMTl1aMVVZQA46ei9+/urCSgX8GjGS1U+dtMvwgr8wyfr4Y
         jb075T+kas1Qskfw7WQFUtnhKXOx5NhPCKDeAs09jM1DdLcsU0TzWrDTO0hAiS4IV7Sc
         uOUb++KekitLDlI3CgPOk/gx27FpDV4AQlKG6ofDsatJ/Mzn2dtMtsLR1Z2h5OXKALem
         uCww==
X-Forwarded-Encrypted: i=1; AL+hErESZnyV4r9WsIOXNJuh0l0r3kCBA7//8XZy4JRSdDc8tHIRAhffFDse1QMJvGnXfbqBQuAFNup6jw==@kvack.org
X-Gm-Message-State: APuU4Z8sEx98Q71WymtupFjmyQG9csOySybI1EYJ1YE108YKpFNME5x4
	/kDgzfHFZaD6D5XuUYNgrucJlLIMJ44KJuwGYq4G1LNqn+jBrGLipRrlctAfJEfrGXE=
X-Gm-Gg: AZFdTZcIcj+iiS+BN6qrIGtPbFGa3gpZZp13D0TL0Y4olmSUwx70piVCiC3XWvcujiv
	t7LEfe7NWB2USuhKvq4IItTKpPPjADPLtJ1npCLGzYwWNCmB3iha+jsEUJuONHY60z0fOyQLRCY
	1S7ky4BmRrDKJvZ8l8A1nWe1lSUBDb98qOs+lZoPUXduzJlrotH/Xc8RCT52+XFrikv2cnD5QDO
	MZISoGvARIrUsWyhXTebuNWRsuMZRATsNFsIs02X81U6D1wI5hZgRQeZUCaFIb131i8EyA+p83t
	Z2KFAu8s2VuFSSliqLRZsKw8oJFK14fgw7FobPyuNTL2450GR/Cq8K7spXIxzFo2xnL6owcyHSo
	KM894My/2tvtamKZQJLlW8LGfstKNha6aao8i8q/SLjghwLYlCGbbjQQQ8ibsyhXt/LMg6nH6kY
	F3zdh8PdhqtStUjSUCcySUaUb2bol6TmCiYMULcMudDjWcEkm2RDkLxmN7lSgthOjL3rjdfeCFz
	W7r1wHeXRy1WN8Q1ojdXJsE/tdlKO6Ml/5zOfoMvw+dSkAilD6jJ0jm9Y+RO1a9YzjrKPMd1SDD
	FovfKyNlh2Dx6JmabxgXdKy06E+usmx6xL/ivRzoaPnwgKMrYL++wiOSIm5fRvuHROyTjHX2wAr
	U3g6vksdshP5DaA==
X-Received: by 2002:a05:6a20:a10e:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-4014c94a78bmr45960052637.22.1796306204649;
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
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
Subject: [PATCH v11 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Thu,  3 Dec 2026 21:53:23 +0800
Message-Id: <20261203135328.32990-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ncnci8xt9b1piui58itdhq76hyj3jo6u
X-Rspamd-Queue-Id: A01C940004
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796306207-164335
X-HE-Meta: U2FsdGVkX19+OqBCI7gYNGySzIZD5OrUR+E9vkHBzgbMSRLDLaaDlf7A3fNdxrVoK6NxYXjxXpzyZkkcCheZwZezLm5N632BttMddNUQHWQ7GPbw8rVJDt/3gQl8nNGFXEDfkkBH/l6Jt6p8OQsWPlw4ZPYv9GLr8l27SkS/QWzRjEPW9gwvk5sRI8iBDZssELnW6brEPHm9lfX+nmCdm7RHUjRARBatXBAnozEAQ9/na8LXeSZYDEsZLVThh++jGLw8U8ThO5XApt2GeIZoLX+LjJ+Wqei4dTyCuT3WOaNnphNGWnuvclHFqOZOsZr9XizRop9DOhxny2CbPWs/KGDXsxupkBmOozNAi0My+Ht2XsQ0Gm5KCJ4vACfx12FhVr5XA+WR/zJlrxhE2MGTZbisDmO3pZt0Anf8SPy6HrR3SvWPvXu51v6MvYreE0WWciC11KarJ1S67/EYvYKuApQYM2nWhr2QVkTR5U7i9qEp03DNRSnaK7IxIv209EdQ7OG54K9jCM4Ljmr6DKWf4MecakcfEARZsveegdXAsO0KfhnYXSwaaZGSUOM8Xi8YBtFmIc49NV4CAV4zQ7k0liRYA6QFGZQRZ+erVQlpCBYMlnUkGnHtP92squdtS6gIVxvrHg8PvkOS6/3v0ootvAf6zVslWkeQPJT9BHvmju2UdAvH169HSP/MuVaC0VbOmepCrsjvc/bsTnCGxfGewX2p4DMRvbgeidfwutqBTcxZfBblv0EYRL7E86wiMto2/ERwYW3a7R6wO7zQLNikWESyLccJvV2XKF6VyUej4d10BhgsFgRzzKGy8d57AGFlNL81/IEmnHvMKe+Nvw8B/kBrGcDxuHW5otg4F4cErYYudfFGEyBw5wgyURpZBTV3/lrPPxkAfICtP3LZV79KMJ174nCd+/o4zetgc4ShGo+nAg2XGI0zCfJDtLYe4RkoevYZYnVIYkT34AA1fzJ
 0S6z+7TK
 udHwBOupBjkGDJtsdACFxvCCLKrBggvMnXHGqkUe2HrlpoFlmJzfTq+RgZGlS9SuDrNNgI1oLw6NRtv3ZhDBXV8iCJeW4N/HEAcyVv3hNZ8dXO0irEwrt5za6XUrfuuEa2Xwy0JQi5gZHLkS9S1CVKjAIiGMaX4gjhu+RNwPD/PDCPK0B0AM01PSv+wYrSbaw7uCFMHHYGWbECUaXp+ysqBEB93e/KkfcNWT4/MFvSTTR4iih3rUwCdrpu6VPnejd0Opn1sUn4zIxEspFegKN07nguoPHQwh4wZ2/MfF4rbgxjjmmCaR90/vb2e/eX5jgkY38AJCtaOaKQpWXuVE6mbl2u1C37kkQHw3nOXI26yNPIx/yvRJNPFI1fxRUPisXShonZwb1eAUq9bqaIS3H6lfhWPwLDF4/3mztzGXsF4yqrbWpOIUTyxV6axhtawmrGP7VGkP05qjvC9Xxx764WEahYvr7J5RVX2AxL0h9v6uTBz+EWZxxqh3us3q8WP/tOqKfqyGy9B6gpdXIy/625ar/GGzb00fYTYqzWUeiTYo5JSaxwVFBdSXArscYGFZoliP7oHYYzIOWjkTBV/ky+/8bLQL5i/FbpHSaRibac2iLDRIzVjn1q1K3dhXTwexZ6cmJOXVoa2PtUGimekjRm06goxWzL3aexN52TnNufIEuV2ypk5dpzCzpaeJp6SLXlSI84XAWVuD8hW9ir7rQC61+yA==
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
index cd88618889494..e39210ddd5026 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -221,6 +221,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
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
@@ -241,6 +258,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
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

