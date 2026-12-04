Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DE25606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=itv6KhCK
Received: by kanga.kvack.org (Postfix)
	id 573A46B05BF; Fri,  4 Dec 2026 04:00:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54B286B05C0; Fri,  4 Dec 2026 04:00:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 460DD6B05C1; Fri,  4 Dec 2026 04:00:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBDFC6B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:00:54 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 64E0FA79CC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:54 +0000 (UTC)
X-FDA: 85505705628.15.9407AB7
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5D7A518000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=itv6KhCK;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374852;
	b=DlMQovV9bvANUZk3l4pokDiephI5V+B3dSty/UyeSz4ureie6Z2VcWrVY0MWVBaY0ABNxE
	OgpCfo8SJXWVZ9ancak3ev5jTy2uAp89s0vChI02s+siTwB74PYXCkzXNTPrwFC0ZGukUu
	SXwVUlAxTFx6T8q++0LIwz8Ee4Looj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
	b=q42e0q2XMhgDybcDIVXDpbQJuUZZ4145mYaeExigXkHQhJg2bo3jdeiaAEI0uH7NLggKfl
	s1jEj/A3X6PDRdQYyw4KpYsNmGOqXg4RmcKWWPJ/to3PaoCXG/3Q9nLVjK0gkmMT8ar2tH
	uvRRDKkS466SD/OuZAyY55I/gNkh06M=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=itv6KhCK;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cddc250d815so358523a12.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374851; x=1796979651; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=itv6KhCKscRuI+BcuD85qYL4AkCYmkfJDWmyoqAsfqL6qaKJxW6HNOWhaOlS/JDMbU
         S4n1KIb9+Ho49vu3i0f1cHx9snMeSngG3SuOFOpNFNpXw8bz6tamlSbzbV7VnWG2ZtvC
         Yf+6m1ti8TJ3u44tkilCBbG7sqbERpfkZlO5ikw9LJsyKj+l0qB7JRV2vpBjz2CmtfIh
         gPeNqrDbAjf3Lal8+Kdl8U43EzoqN9utcjYLHqT9thXbjj5WsA3fgxeZeI/kzK1irDh9
         A7P/2pCgsoGGw3C4MJADPKYVCd0oKVcVgEDjq0M5i6h93pLF+fR/UEMHhyYN1/Quwu3X
         20kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374851; x=1796979651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=AUgwnAoB0mX3OZF4NXcYsHv4U25AJh8Eym6h41sOGBpxZ+s+i2bKjvftobSeSM9vRP
         11d7Udy7gK++yxouRBzu7zu6Vh3s66fK7uGN5H1jAuwe0iSJjFjLh3NevNQ0U0eJl5Q4
         1qSF1N/MhC61/qhT/0hKh0NdCreEaW+Mi/TZ01agGKPW5tY/yqW8GCnOF4dV0N7ixntQ
         sUR0dnaSYHWm52eRCm2MvyrF1NOST5Al0UZnQjAKd0i/Cpynq+ROWf2+CqgZTWSdq2gZ
         QZfzGfM7xVpXZ9zqLMnIM0mkeWM8unXzV9yp0sk99XLZebdvLVwvNgwrvcdnPhGwTMGD
         28jQ==
X-Forwarded-Encrypted: i=1; AL+hErFu0I/rZMc1LNHPCwfddv3EA+gtdWhkPJybu2pQZtCFbdJGlwLrOeNSJqxUuBQ58IJiL/9vM5vj3w==@kvack.org
X-Gm-Message-State: APuU4Z9meBTivdKIUhqI46nnlK7oXp8/5boqnb2XzaIl7+iBMeVMJRO8
	ECQvf63VsEBHfA7nSAq3nD5+X2d14B2oewBY9hFvqrRvoS07pt5usC32hHeviZEMNsw=
X-Gm-Gg: AZFdTZfoL9Y8ZRrWk/hEUOojymAnCuNYhviRwmq7ZIPS3e6ycYwJRBDIhBZsdkOpJlA
	2tPNaXd7rD40J9djVUsXAbFgXkEXmLuBJL14ZtHZYwhzv88gSY4sZGHChCCByt5hJVmKMTNrf0B
	liskV32HZ7fu3cGMEbBllg4JeORebHYd3quJgvBHsPNWVoYrYbTYp6VVsqxQpKHwZmLiusZqNkU
	BDGTxuGmz8kQAaAwJLo2At40zxPcFQoBtcmhJOLmAGBdJRPHKnIVnkqH3+xk0Z8Y5LdlvZLv2GH
	v9TXeaKIMJUVKJRNSpO8g0cawFzWK4e1eoUzj7OrVsNDUGXg8GZcj69gQLfPljBSIP6v/Q2TSNT
	Cq0qxFLa/srnSE6fAU7SFW1btuhvzhtszOJzSeIYPpBHraKap87qGV3JTlH9JYO+NGYlEOmxzJ+
	9UOjEyXYDrNJfI70/z1/F9mVfdaCLE3m8GmLvxH9AzaEPVPmV9EZPnjUx5H+RBz6OPCE04MDtfs
	FxdP4q7P6YhE4mY2/xUGmUw+lWywtfx7pREvPnV25vA1JZVIM4MLsS9U12nBErVisaGnpa+p0Ey
	fJPYfZdS1KeIaiMK7iOKi43YkghHt1nzAJ0NPCs96pZcN1WzR/CFB0u/rTDQKXE41fCbHJSgCcD
	Hky7XyC6vllm+
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr1076050a91.14.1796374850731;
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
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
Subject: [PATCH v12 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Fri,  4 Dec 2026 16:58:52 +0800
Message-Id: <20261204085859.42277-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: r3niu44w3y1xfm7sckc6mgou3ocxu9rh
X-Rspamd-Queue-Id: 5D7A518000C
X-HE-Tag: 1796374852-919757
X-HE-Meta: U2FsdGVkX1+zIyYWEezSyhlmHQ77OE/c8FuHKhOw/F3jE8mnECEv0XKUJ0OguYJWZXHhihBlUMq/PaE8h63DrwNXp/4n19toBuwVSVsXrE/mRi7uVWC7a05FdPc/1MdtW2/0+NuFAZQ0PX8mwJc9Z/nZujwNo1nYn6uqLiyW+7DJhhRdXAtptc97Ab+vKENJnHl5y2MDwu5ESEEl/zVS5gXj5K0YDRfvhWUsujICoayQQ3L1+ey28LRXDTAvr2SWOEAeTJxjtPjRAYZ4laa7dMKkPv/xDiMtcTTTE9fTtZeUeEeMtlYAYniu8QyagTjOQveeLN3z19XKmG2YxVnfEL+G3bBiTPfxuCHU8F0xtQnqDL9DdAGuJJTOTD3nnAmzbGwmAOqGMgZzCWZLHBd3xwgZI00pk4fd1tcruRqGaXs6KYxJ4F2GbLY3VMN/hYHBm6yfcKKh1JgLQoy5ksbAxWHTXKMUpmmmKMzKu5goMLV1RAtCCtDYZJeGeMp4FutX8lFOwt/a9zOf22xzzu3FroZqlaUEG6zTRzYJPVyx/bUx+gkECqvLZ2BTafLogoSknDCUuSvue9cu6WCwhaq5sAqt+ynjzO0iRqx6ZQMVEYguFOzFX3y2h7mGm59sdvKb401tnpauzL8b4417zzYFieZU+sHka2hIiGXKjcCxoJiu/xYKgXvU3zJ/tNTVdKpqaynvnVQltKdRWONG9Ft/tlJBeiA8670CPRUCbtYramPEc07/9bPe0Ox9ha9/ml3PDAK++T4fhgsNVP6z4hN76etPedwrDiIkbene88cvr3unuwZNyZCPw99B+HdqFxZH5S6STD0uVLrbvCBTD7NgvlRvHEQzEnFdsfVRIqjThFEUFdVdaA78L0Eou0cdW1zCfCdrNy2cXejiDRDiHgMNmwAHFeAAc473PF2kRmQc9MyNkBoh5dsKhF1GD4fbnF88MWsVyjhzBv6xGMVPusY
 njhNhp0N
 hn5ZVwLbxwRVfo9ENklG4/ypg5EDwZvTrtHySlEE4iRRlzMtGDm10UBVKWO3jB2j6QGiDMJ3mQbTGwyVDp+dK8u6d8a3eOmeJp+1rBpBfPStbFwE1/SyzhcTPB148w3ESMkNALv10hMGdAzdPius/rqdgePV9WyvJ7Om9g4XE+yMZY9gw/JSSrKqgvhw4cIQ3lNK0go5znsznbPEVvzY9j76qPwpYcAUF7crDjuuuPj/YZl1SgdgK1theXiSsPfJ6NUEtTzFDfqxbSk/rlKPE9UbXFTrFjXr4PfQq9dAEqhreKxthhDaf8csrM4KaW8dI/JR5p73ic6cVC1ms2rXiNT23or5Zd40HBSab/8/HbL9C2hbr1tnGrjT25wbhWnkbjTMU/Ke8n2duPOYqATvPgTXJhh1H2KK5OnC1r9454xVCe+Sb2zupaJ2MqlsurZRvc0ZAvTRlErib1f7YhCoKKcuC+z6NQsB9SUlgId3pY4R0f6PGRXu2eLTL5xsZR69+6qWSl6VYDpzAuGgzQJjrXUW20OLfdgyeIuoBbdTsC4G2ZJ/nakMylyK5GzOXAm5k8SAmFZzSVUy0OZK7tqKG+ioCYIL90aFSoOD9CczR7gQ8VWK5WvIMwKsWzdp6WDVPOw6vTq+dOqTqWACZAkhjjoKjKs61zGYiWy0ehC+B5OgqFGNpd1s7RCM0DxZEsAeiqb1B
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
index 6fc4cfd6b679e..d46a32c78c5dc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -178,7 +178,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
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
+		__PCPU_GPRS_END(gprs)					\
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
+		__PCPU_GPRS_END(gprs)					\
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
+	_pcp_wrap(__percpu_write_8, pcp, (__force unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (__force unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (__force unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
-- 
2.39.5


