Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62F7A606A33D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DJYatlWe
Received: by kanga.kvack.org (Postfix)
	id 7BDC66B05C3; Fri,  4 Dec 2026 04:01:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76E7E6B05C4; Fri,  4 Dec 2026 04:01:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 684F36B05C5; Fri,  4 Dec 2026 04:01:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 36A736B05C3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:01:28 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C89AFA77BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:27 +0000 (UTC)
X-FDA: 85505707014.30.ACE94D4
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf05.hostedemail.com (Postfix) with ESMTP id CB21010000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:01:25 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=DJYatlWe;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf05.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374886;
	b=1gDguyRh8l02eESKZmMCXjnhL5IM3eY1Jys+isL7VT9qbPn0WQLhD7YpzfJ30MkuLagUTA
	vpGOl1PIAvDeX7KS/U0i54LoQCVbdk56DeYOODQ9UEgeCVzkmlj31octyo/vBdixiSeM7L
	dDm9Ev9ofW9lGATtMQ9oivFsBrKGXII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374886;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
	b=eougjIO3R0vBcYYOFzRwK9lpIbHTE14JeSGcCoH7h4H108tPGYbMW/gEQVklq968Dj2atA
	DBSoZgXu619wdsxaXhRvtd4whTT4qyWeZPlAk0oqWWbs0VlzQlC92hMDLJV7gKDlXMW40t
	p1LkVTZ1SkSPXkGXIHWG1zAjvUJ65yw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=DJYatlWe;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf05.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so406483b3a.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374885; x=1796979685; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=DJYatlWev4D0UEKF2+D84C6xUjVmsG3fsDlSHvdXdT3Bk9sqqpfMuvU+WU9gGwBEZV
         5usVVRoyhQ0u2XUpzkE4lH6+8f3mszNcN0NARUbTiYIiM/I+XmqOlR5Ty6NVpygJXRO9
         NvEr6FqJW1IA+6+UGdl3ju+4V/DA0r9HPLGu3F6T1IheHgiiciKdvV4In6ZMcd5W6i+m
         /DrCGgfXfF6mc4gub15hVcHxr5Ku/uIR3a5lAXXGLRbOBmlfBeypSByvacnzyCrOrPzm
         NGyz0OIhc8zu+Jxg+gcOsMLyaJb+dPtKsR/zo6ezxuDO5bMKwRFFgwAsSpBzVUR547E4
         tUZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374885; x=1796979685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=QPujSqfkJ+3nDJXY6MmsHNU6eV3nco4/dsbOYRdDfSYRQtwHsqj6CB4xvepX77eaPo
         Gu1ube6uKxR8Rvohlp2DMH9J9Evmzhq1dN8JcdbZvaop1FjGbUEVO6lP4Y9luZRkJpaj
         LbQ+79uL/IBMTYQIYKUXhEaJRG6TBI2OWaFQbdRzZyh9GeauP+6VzJcn6Mp2nU/8YoNs
         6Q4pr4lkcpE0QMy3EY1GbM+928+y60klmpXZ/OLL+1XI2Fcpb5T0pzdsE5CLWAnSLECU
         HAhwLv+FNJNeWAHQMWHZau7/HatJlCW6RR0YcLS0ZOFOgq0d6fXivgGd6RJuTAFpLALT
         ursA==
X-Forwarded-Encrypted: i=1; AL+hErGgM/paMs/LDMbMNVuBFskBKSZSGHgXItsG+VeNQe2PnJLk5d2YFlKq5ggQe94UKtdZ0i1JZs5tvg==@kvack.org
X-Gm-Message-State: APuU4Z9bkmHQD+FewalvsqNA2G5kyPDhFtoYRSIG04dPpeuBrDJ6ZmpK
	A/9vB1fU9r167lArComsRlXf3UMSuWWYHfiu3o7+4+891q09VyAKUt48SCZOGZO7vog=
X-Gm-Gg: AZFdTZf6ZYUaoGXj6j/enImb6OuQBnNsjbVP5ls9HL26JjMnvIojDc1H3BtdyfnVhW/
	k73boitl+B9BpUiuSfHaTAkk8JxqxEAgrtqj/6Bv8ATzEVTB2bD/AZSSYzEfXAOeHK6DwYC3oy3
	AGDm+ldPaDTSiDoEGPpfxBxfTyhCcV4jDWrhMVCF2nGhc92PwsGMAAtmePMkmjHvRvxVyUPM4wD
	nj34MrBpyQrr5cxQvuEnXOTrWVp4XH3/1euq0lvZBq97OCYrw1Efoe+q6lMK4RyfEYjXIFRco6p
	aa7L2ASX8QuUyTDqxSk2g+g+3vNuITH94VDg1v0G+h9diYkAleehySoDbEaj8oF1EuhMroy41da
	d67bT0ph/v5pkrLA4mbtTyAfMUjmTSOk3mHz8ROy4utVqz0OHyaHZs0Z1bY+oCmzu717h048BLi
	r8bg2yZtOHQ1VEt4ZUmRJla6CuwnZla+Sl+SDa09xMQO9MH70OU0DSDlcuzee4SnbW37O7xymD4
	rQa37CZsm3S4a+oredsX0bPWWEA/jJjyWsxUPNUwS6NIfM55xI/XxLksbxspyQHzLzYyHcjv38h
	Axgxqa2e98zW2w9GlSFbm7n2Qg8f3Mx/OOL5aNP4fOU8K0oXczJfiti9EYczPgKu/mA=
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr985866a91.33.1796374884308;
        Fri, 04 Dec 2026 01:01:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:23 -0800 (PST)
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
Subject: [PATCH v12 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Fri,  4 Dec 2026 16:58:54 +0800
Message-Id: <20261204085859.42277-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: h3d6k55rsgbcrrbnf76u49kwy3zrs6jy
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CB21010000A
X-HE-Tag: 1796374885-361241
X-HE-Meta: U2FsdGVkX18iV0KhDX2yjojZ6nxwn2NrnOZdUVfcY2vhRNqu+U+dfW7hInwzm/FrmFgIxBDHfu0VqtdNHI0j4TyoJB3+S6xrifJmW8gWqyMDwPHGLd+2LML6bLu62QoDIrEq/ddB1YyvmDh+C5rA7ZimbV/EqDCV0ZHul/5j7hPTDP44M5RfdqPYliUCFnnslrP6GpxeUrq1yqZAF07BdTEul9JzLQ9YIhzQsFZp8vQhbl7a2i47DMkOg80vqpAobxsSAxiXablnyVchCAKN6TEQrkDeHt3TQWIahUvAsoXcIFkPrw/uGcZXUURFDAd3cj6oVsJTFhSDbhWbRRdn5eDLzhry4v5r4tmZou0Sfxc7LZBQ5dUSuTGMrErbtiLT8kLOQcjdXX7TTyh/H51mHSPZBUoM7KxIHiTQ5s5Yla1FEzKTf5m6lc7I/mTVRtljoZ8GrOp36rxdtgO/7bBGhQ3L0is4RE897ymaey4wfdak1ltWZGFOkXP4a8z3by9gRkPHOhCDXORlHQbashzEiS5PRQmLWqqWjVnOow0jaPUQjLf1ryo2vuGbYU8HXNhS0EfFD01/h3HsUX8wGkruymfhfZ6vM8C5OvVG4mUDqTGOnavXkosKbF+8FYCE6R2PTS0c1URHTh/FIfoEQeIU6DlB6B7cs/bRKRahRiER9NOCqBWVrh/SeLzNb5DEeEBplkPWHShtKgNQ3Saydj3utNnKYFd9/5WCbxnyDxqrCNSXBO3Q9cJHDaaio7/dtzFwapu1cXo3u4VZ2/reu0R0svu4BtlS17jto5NhRRIJ2r7yGWZ8qEF37fp0Oddfy1RiS6Pf1/n/c6xK5TqlIHCfH+CITDeRdWTBJkXSjMVJcM9o2HIoxWr2Xi0azOZFRDbkyA7BFCSBoX4atK06pRf/+vglsEY7dd1VFuYKKnoxMVDFCMgksf/DDSkOOH8h4c2CrCSszcJxAxMBiv9mnVX
 8AMlfTQP
 D6M+CDh3Ad2eEQEB52FgP491uJbXnSXndJEOnYAmHAcUvYa/P/1xdELHxN32BJLC287zj50uYki8w9d87+V5r+BSGhwF3Iwx5rRJworCDGAET8dZdMYc7/879JHKqFOLUHhYTxAEV0C+5hLgvYw/UL8WibrIut4hUdEvqfaReGjUNxEGY5xmSpxX8WL9V7gfy+O/Jceou69PFNCNcsMdzwe/2HFcyqBPkJMT6csye5Ps7HOw+pNj2D8c+X240dqL0sJd/pgfkM7KDmVTSOh4erJEvCmTbg002/uoB4XPKW+HCCMMD5lO6Y19ufXCrKXvCIbQLs+nU8F/XJjsvVUH0gz5Q3dxDnEwYqSe6JmdOYh9f5N4tODOwU6am0o0rtEtEuONxLm/OT8Yzxff+JC+RWut082v7XwSgVPI8NGmTe/YLA3NUsC0vkCHyrJ3u1ZBsahoEdrOmvw8+Yw4L7HtfWYR4CgZiMRuWBouPJ4nHCjUSIaElLDzvnMk/ZCAtWI+iggkAlvMkapQadk1KRksbO8PbZb/HV4vIij+Tv6Ozg24kfWn5mldG1l5V9PBVmRAo2tW6R8SlF8oaWrcSkQpoTb6G58NH1Gj79FxdmqqKM8VG1b1khWyAP5HW7wNxhjO2ozDMH+zfx9oZOPy2xZUDhBdXt6DZ5c6AU7dUok9l4K9gnS1QY8mNU8Ou6pnhlh2AdOHa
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
index 6d0a11b49563f..f67dc601287eb 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -281,6 +281,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


