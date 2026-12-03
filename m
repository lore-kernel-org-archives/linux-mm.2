Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F001606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BCxCBfL/
Received: by kanga.kvack.org (Postfix)
	id 41CC56B05C3; Thu,  3 Dec 2026 08:58:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CDB06B05C4; Thu,  3 Dec 2026 08:58:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BC3D6B05C5; Thu,  3 Dec 2026 08:58:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 059566B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:57:59 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 011F680696
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:59 +0000 (UTC)
X-FDA: 85502825478.14.28B44B4
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0E5202000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:54 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="BCxCBfL/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf03.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306277;
	b=TNfofxRfB8ak7hBNb2+XtmJ57SQhX9qTEguXEMFwQcqIIy5gDaircLoYBX88Sg3QfNXo+b
	kJbab3buNFtZ7wS8WJPFNLnfw08GhohCKXM1ZeHlQl5P3QfyX88/t6D3c+yfqSmusr4GJC
	T1lHLPVoXkvm35xtqj/1dGXEPbEp2f0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306277;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
	b=iaNmOWf+SOGySUlEeam74aBRQe0+zpk84HNkatWOn/hZmSS39e8542lazTIVpsoLPuDOna
	YCLD0ppn73d3yFQ+1JtZCocAtzaglfQ3cfU7T9sLQKUsgdwITfTBzzg4Xi9M43iPQjKGNg
	zEGi2N6iRjbVwmV/8C20Jk7jeoVHgAY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="BCxCBfL/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf03.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.174 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so8780734b3a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306274; x=1796911074; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=BCxCBfL/g1Eln8VaNM2iQ2MYlHG1voFR8iR0JgCkNtmlOjMt8fi03D1e3eG9nGegEL
         wudyMCi837WV9/ovqaddN8Is15eE1JkTRtRFxiPYI0DACcF7VrsXVUnja6nJ9JGOoE/e
         bYbdfwa/tFjAmzAuB4z1Xhs7d+/0f9avPObqA5+EPCpgxhDSgz2GZPyfiPfduVTT0A4D
         5ShByzR9bfS5hQRgx/C1FuQmYseDSl6LxzvQVDZcg20HCRktekffMG2hgXCKrCHlY4vO
         CavL0TmSA5AfDoAKaEozCx0rPJn+YraRNw5qaEXa5FSaoa2b2XyNOf6Uvw9unMWvbDmw
         ZeoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306274; x=1796911074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=nZEtILvasWLL0bNXbBfy8NPj3ldqCTPyXa+ZxuHKhzVEO2QbiuqAkWQKDrjuEDKZ0u
         AdRGiGQbBfuCd03zdOxjxbnHA929jvnygtBm3UmCX/tUky54LtF6jOTVWLQslqLAwYme
         Q7Yl/o6iZH952tkpiEcDwq6ty8RW3q1adchRfzV06DrR0HiQPUxJEOAHWOg/N1f+zS8t
         TgacrwTTHb9XwmY978lRj5KitNM4FhMIUJfHQQuDj3qymPq5ZIQPFnY2kEAL0bVqXRRT
         ma4cWzWBMo59+NWOW8/1Rowwya9dvAOqbjcWunF7C52KqFupydOqQCd3AcWI6wajuI5w
         TGBA==
X-Forwarded-Encrypted: i=1; AL+hErEgzyGq80nsBZTLiFrseszGzq2kNwp9ya0FmdmBh7AGAPKrRgWHqrsSzEbeHqhkEwwkQfv29V0kpg==@kvack.org
X-Gm-Message-State: APuU4Z8ZpnExEAFZKMSwrCoHBzCfkLRiz+5rpPOqJTAuVngCKORdTho4
	1WLYd4Zh9AetRQ0qMpRgNYGQ+cREER0CLXTUX/vspni8OJXP2OTgbm5WFZwBcmiKOPs=
X-Gm-Gg: AZFdTZcWtEpJyjIOAflc+pmvhWTwpAOfrNvEpg+b6A8ehF46/hu7CmKIdue3jFmAlPD
	OH3RoYmMsfcaNGp709citxzv6BEh/vfpszwd33KCllLx4nXAD2VuLjpSLnBn+zzbIUxTxT1cmRZ
	b6qdnQmEOJ6FofLT9EIxvCJjlr0SuZk4j9LAK1Dk7gQjZkISzXe/VASMECUtVjXdAWvx9Crdoif
	r9kviN9p2oQTNSQC9EMqn1eNU2FQfApQdkcO28Z26ESJDZ0Xgz2m+1bz7wPjEMRlI3EXYbu36n9
	Aq6VOtWrQAMkyAJauPa+OgZeCWRWei3rV1/VYg2aTAo3mv9ZchUXVUNYQqGDJe1wvdi30SLt7H0
	bHPyo7C5adTX+jyn3yh+EbAE3bz2lfRdKu8Kx07XRZp5djoXYmWwIEU0AqHOhJTo0RTMwbHeYMf
	re6oJdfZ1ogPTqRGjoe9JlOxO1VUAtH6h1JZYMy4a4IoVOKdchHSC9jrVMPCEH8ZTBZECr4tyCW
	Bi5K7sG3t1R3RZ8LT6pv6yeNE9Rl0Qx1WSXEzGH7HL/NTRb5VC1Yy/XVovAMFf1BQG34lKOopL0
	f/fokbfZrwj56n3i7TkdVy1h8qxF64s9XbqvtUsP7sN9ZIMteVcpFLWzI5joLoORXVj2
X-Received: by 2002:a05:6a00:4fcc:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8c87cb4bbc5mr41685200b3a.44.1796306273774;
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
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
Subject: [PATCH v11 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Thu,  3 Dec 2026 21:53:27 +0800
Message-Id: <20261203135328.32990-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0E5202000E
X-Stat-Signature: o3y8um3zttj4zfc1wwkgensjeezom6cc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796306274-832651
X-HE-Meta: U2FsdGVkX1/T1/CyXnzuUwFzVGFyUvIBcLn26x7GdEAHz0vSZr7lqdxYEeuLiRUaqeHPPHQB0qbrPq+TUBMp7rrS+ISjsq/kyBADzGQZwx146LdcuEeW+aFJE/TTiIJy7D88jUTbKwKqzBNtGejWtwBPyr6iV8SpZtFAe/umq6kq8NJDQBohocHFEJlwIM+98iTIGJVe/YzF8OZigJoPehssRZmszt1R6WNkOYw3tZ5uEPVaMOCOuxdIZR/28qmkG9TKhkncEKMnOL0YxGxKrN8E5i9QZG/tvDZyN+Uwh1Km+Ja2aSqDO5ViGCI9aFrsFHmiL/nYUABE7tI/UiXkkZv1sTLQE16fKJs8IbtmFBUNteoUo/hffw/zvuZgJ9VHQt56fNmbmLn2m6k+BH1q4pdiwwZXSwU+1sDjgZBgVZeCcSM6tnIcfEcuRFNWdEcO1X9pUiXoslaEIKhUo3/JxBU2rGzeqrV21P6nQQbPCscELiC8mq/XLkyD1Z1WPj2NBftHMfCjxJ+xg82luNengVPLNnw39VklfpU/1LbSc/SmzhapFHBuT5w0V3hzQyOMXs/NpNHD5BR1A3jLU3OyWHR+l4RFcAi5ZqHcfrd/9ReONe6Pj5+HX8CQZ7ekiPUkhNdu6CZlQEfwt6Dh8uf7VJOxSrYVXX9INzioTBhPRMAMDQLJQk8d60IU/vm1Tw+TFZZqheGBPJf1TPAGNT9BdLNWR//5/7pmDZU5ELICKoKNnYcDkl1X2Xtk0IEwQZPW5zUruH1eUZn1H35Y8bvGW9ZMVU19fzQI0UC28Um8vMxHXVkIw0jD7jUSV7jSdiYoYp7zlKb9vR6lFN0/JJbELPv34ZET300+rUxkmoZIPhU0+UWsoULjOpAAU82+S8cMWOQo4D+cq1pMH0R1Fn80cOj55RyrFv7qhGmpNdCRKpza1I6WCULCCp37aAhcyPyiDtQt1kL2Ov6rewtSbHv
 g6rjH2Kl
 2bfz7XNOcSEAbre4eRGgyyWimT8TMH4B+l2jmd48g/9Vhmndhr+TGoP7GknMl0tGibsc04O063P6BWrvAjny5itGrIrHyCc+SfrzBw/Zdx/j1glDxuNpVOffrjfQxGzN66CBj1mUKth01dN7X4Cgy19dCSllP+zm+QqyMk0ro0y8LfDS3CC2U7Z0xt1KeFF8DEGCNDlxqdmQHeUDzPnx60wUNnBtPcDGgd2r1dASQgq4FbbXJ8dV0sltuCvj0ciE3tSDKIH0WNJJoXUtUYNeFrNKYW8dTuKwy8oFu4Ix2mOL4qW7lugLFFLYctSPqpJXt/ZTusDYOHWFGh2en29RtwScYkTZvTlqaMo3ymAueq1fTVYNQ6iE4wRFD62IO+GL65zbxCS6i+6B5UvCaG3QbclHf6B0g2S2GdS0Po6swS/a/IQ4tG1zfWzX2/zj0RnlIiQ2Yne2c0lw71j/VtEWluT4V5goAirjiiK3vV7qXzSLj+zoU7FzPtgYy8HI/eAHA3LKiyDuOYFWuyV6ejhIN3kZ01APjAwz1mVwF7c9O/VLhCc/8vc+6Kw1QejVebvhQOoBMaoPBHrD8E8IK0BP/ZziM+akop9QNw7Byu/2me13Ck7pivRe2UyaeX+YVKCC/+QR0P9QmNEkoagQ1vCRjUT6LkJSoJG9hP4MPCgI5jlmfVy9O8znRXW2vqfBFfylFSe67
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5e7365044eae5..a9d8620417e1b 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -14,6 +14,7 @@
 #include <asm/current.h>
 #include <asm/gpr-num.h>
 #include <asm/hwcap.h>
+#include <asm/irqflags.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -412,6 +413,64 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END("%[gprs]")
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+static __always_inline u128
+__percpu_generic_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	unsigned long flags;
+	u128 *ptr;
+	u128 ret;
+
+	flags = arch_local_irq_save();
+	ptr = (u128 *)((__force unsigned long)pcp +
+			 __my_cpu_offset);
+	ret = *ptr;
+	if (ret == old)
+		*ptr = new;
+	arch_local_irq_restore(flags);
+
+	return ret;
+}
+
+static __always_inline u128
+__percpu_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	if (system_has_cmpxchg128())
+		return __percpu_cmpxchg128_case(pcp, old, new);
+
+	return __percpu_generic_cmpxchg128(pcp, old, new);
+}
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -491,6 +550,11 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg128, pcp, (u128)(o), (u128)(n))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE

