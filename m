Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FBF7606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QrBOOMXh
Received: by kanga.kvack.org (Postfix)
	id 5722F6B05BC; Fri,  4 Dec 2026 04:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 548DC6B05BD; Fri,  4 Dec 2026 04:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 439CD6B05BE; Fri,  4 Dec 2026 04:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0F2C46B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:00:23 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 40F22A02C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:22 +0000 (UTC)
X-FDA: 85505704284.13.0BF1D4B
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	by imf24.hostedemail.com (Postfix) with ESMTP id 6B085180005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:00:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=QrBOOMXh;
	spf=pass (imf24.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374820;
	b=QLxiozpIksQcCzvFEVRsPLz25/UdGS/RtzcPsdxkZ6AyODDTDw2AlyoqaGmihpAcqQflik
	s2Vqxx7i9eg9ToCW4E3Wzo9E6zE2zUOr4R6hee3eAV+l7A1JORrgVr7/xj+YJB5Hpr+lTW
	1qo5qXYuvPEtieVHSe+UDIao5b2KwdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374820;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AvBl630/8sl2Im80E0MOnb7vZAmShgROADmxB+RIU3Q=;
	b=jrdWuxtI5EX1rKfzDsiFhhc6JL2UksyjBZDjxL13xs2R2/3iUDpJIVll8vDDTYEcJzqvEI
	DH+x0wSrrxS1FFfF0jCl4ED3l/kUmtOVKOjX5tzwvOkNbjb345x7XaVmYULELjtcOjMV4J
	Tb96z/pbB6n0owK7s9scNMXPYneo2AA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=QrBOOMXh;
	spf=pass (imf24.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a06e79e152so375387b3a.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374819; x=1796979619; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AvBl630/8sl2Im80E0MOnb7vZAmShgROADmxB+RIU3Q=;
        b=QrBOOMXhi5H6pQQfkxdEnkwzAvoOs2dKE8m67QK16jMQUWhqElIv/brC8T0iRzO/WJ
         yGuqKlytUCETziPxgi0t2R++9WHw0OUuL/yoAGIhUQLt3xNrSI6QgFNaqhcaHOP2l02A
         4HzCCbtFAXIAg+JVXA02LjonLMDv5Oyp+OMsDLP5uo42chqEVpOgzPf6NB9UmM6zFMfe
         GvWLg2NdH/J2YIQz16t95oBytLBWiWEMS5rPR7xIdG2MmO9/W9RheqJ1hI7G2TMhnSdK
         F9uj8Zj6DNVLSDGK2BbuUhH/Q48+lg3bkNiTXizE/UxjmgHt7U/dE+Mf/kgXh1Crpa5V
         IE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374819; x=1796979619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AvBl630/8sl2Im80E0MOnb7vZAmShgROADmxB+RIU3Q=;
        b=zE9iXGyxKUKD+kzow0/u7kI8v1B86umuUA1TkRoJnxqvzESXotkWgNCxX2tE7fHpNb
         cn1FAJzkB9LqJOnAbnIk0pZ8FrkEk4Wbf5rK3mv2Z3WOcVNnwB60eWpADUIUF9i1xcy0
         E1QDebXlVrktGyCgNSS8Cvx7mo/DrP4g507UlwhqKm6XOHDNyKdYjivpBNraPxROSZ+y
         YQygi6YNhyIgWZ2T9fvHRzUIAKOU0cLFz6VMjO0YPdR2PlHlJvnmnB+F2WMNBRlvkCIa
         0xLsVsl7AYVeX6OamLmpE9Uhsp3GIFJFCUn0z6nVLnc9Z3xa+Zo3KSnWoXvB9zajMtMn
         2vSg==
X-Forwarded-Encrypted: i=1; AL+hErH9Qjz+odp7lnztC3b20eGY4i2ZLtQlNZiW4EuCh1AFMEcHuHl3+H3nJ3bGXO36P5S9vVEXycU7BQ==@kvack.org
X-Gm-Message-State: APuU4Z9fQ8gyTrDXj3fCYJGaw9OqcE/njc4Bk1Y3oknDShnSlAVwqrEo
	V8aLWFwd9DYwNMEKk+BkmMx2caX/SFy1BO2s3YlYdHP9NflXmIyGRO9rONa2G9InwII=
X-Gm-Gg: AZFdTZcjJgklF4WkeOi3iuBkGTkCjHV4WC4B0meYHPa2XJZIoBAWdCavWLA45t1SELz
	l5v+ndNl0I1+HfX68GRh7eHxbcHR4CD80EcSHROyageyC6qlMbh7viB8aOutz/sRLtRDf269O1q
	2ftjcSD0hR836WmLdFA503IBycqHXj2nmMNyUR7L8AVhis/IJzuwc5PQkCqOVv7GGmDpIujjdk7
	86krXAYherEowk3CXpJbhUoMj5SFLpd5dHGRYxAhSaoth29EVl5Gnm+WNvyFret//4jGi8vgLwH
	2ikJZr8zE7h5lg37GCxExQBl1EO/E9xLp0mivnOV30AFv+CIf2Ykf2dfGpUUDsbfjMsASETqgTP
	qh3/JwJ4M3jZAWXHyvvlZPniDjglFfupZPzWiw486hcU8LPvDve7zaN4U2alLQfCMAJC+sMa34C
	xeKbQYTS0IFV6H9i0GHbA3s+hQomDyTvhkyFX/kfdxihdC/8Kq0XevlYMaBfS7TRL0lhhojP1CP
	KuzE7WWikR4cZeva8T1acOjP+nvCMREicA/AMXHrlRM5NfzBKC9lBejqLesAy6FGYh1zy7qbduX
	V2TYmE9g2m1C1fR4h0e5XJw0NGERyF+MlOlbjnhY/DS/ZTli8typVs3KPeFJAB8YZ8M=
X-Received: by 2002:a17:90b:3a47:b0:3b3:b9e4:e3ed with SMTP id 98e67ed59e1d1-3b5e066f1dfmr1009959a91.63.1796374817592;
        Fri, 04 Dec 2026 01:00:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:17 -0800 (PST)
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
Subject: [PATCH v12 02/10] riscv: add infrastructure for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:50 +0800
Message-Id: <20261204085859.42277-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6B085180005
X-Rspam-User:
X-Stat-Signature: smcey6uwqm1sm4fkwcrymgf6r5respnh
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796374820-649078
X-HE-Meta: U2FsdGVkX1+LXSw2jjkkCjN7/W0dOSRLFEnD7ZBCfn8tzj0j/uXufU3ZKo8aBx+kf4o9IJBxiNQtSg8p1GKoWVc2rDAI8vDG9PIuYD1lFGJ84KgYb5+HPlYpx9nHaxhYzxApsMfeI/nyNqXA9DCkbLqUCvaQbXbbvP3Qx/HfA4RUbsi/arWwtAsAlsI+WvcHckLVDq3dDdFHIKxSe7AxfaDI0erBj2Va3SSk94ehV/U/QbNS2rWe2wIDXem6vSm6xtn/KMF9tCZaIcZkTTfbJc0aENQBBnWZ8AFoH91kTl5k/YDoqNcQOIBjXpCqJIxk7Gq/nfI+ZMRaqz5iChwWcckRihoPyYo7aXZrJI1dCAMKe+Y4rUC8wGDf8kzTJBJ94Pmp7C3qIerVDC3DR6si49XSJeFqwVMkC2CRLy2nVtk/alpDfUudD5IEdhgZFfR8gA8+G1j3sJAZy5/xPVVqhYMDfGx4WA0Zxh9LEq5tWtg94D/3mQKV2fttDhyCyuiYLg46t3CPj/50m0yuv8zeNHR7O2N+NPq4bCBoj7CNkjipr12PrVh/Bt8I9y0ksyRug9J8qgacW3af4/W9o2fmt/ZXMkP1OVGuy1TvIf9xxxGBvnkoPSdipafl4CDZKV2w73vXSZgaq6K/utEfP6bNYmviP89s/JaN72JjWQi0mI/C35/BxOZcOWjp+1hQ47BzZKpYcf6Bo5eJX51yLO43o4DQ29xFle6UC/iIei5ZK0PE3xXxu6bWAkDa29wKvGKlkEelEx3xhP3xdVgQb8p1kEjltnaHr/RzELY1ofXnyDAgIferre+klbdNzs/jC6bapK7dg0cdPvDc4xluKcUWw/tIR+k7GKRebfayansm2MiNMnHfhL2WTwqOBddx3ZVglfCDmJXuD4UV8jB7YUtRGSR79m73GvdBS/0JVuGJnpTRybTMHxOyzR151EWlRPeftbiFYWfbWK4NA/j9NC+
 Key9mX7+
 RUwA/vk2zIypSuWtQvhsgEKdoWwfJ5vGIhLdgIOxYO3jvNlveWfeetGTvrWvERW3NUqDMh4whEouyu0Ka2FMDmZIR0QgyyXLCfCuNg9RaXiU69sspUKCXkraW9NNLyFSosfS+ZX0hCKz92qgWTE7EITzxK9r9XxwfPg/eBUbf3pC6nkwBQE9vHV7R+JoAqaj8WgRj3/wuP8h5vWAFipH6JviUGaK/PsgYwakrqOrRgyoHxxmBNIfhLq2X0T7Svqyz0QpIJH+eckLe1NGEuxePnxcaSkv22Hgp7VZ0zarHssH6d1qvIo47GV+t8qAJVsSPQidgsLBHAOCoC58pDQZ2mpVUsZBGxgC+NFlK/9S1AfNmO6S7HVVrBmka+6Pi+TjZKeb9lFlfSI0/WeFDiJuvE7ZXIrB0f9LndGFxutKhvtwqJrRrl+LFuoTAYc4VlSFRi2BK4G23t9Mx7dv5Fqq5IIFj9S/tHgXSvx2jaINReWXClv732ePDCR0uW3pZIg3G0swNeY8L3Wb9ZLCZhvrkG9pMJY8xsygue6g6uBAP7ZBsQ0V/76w2W/MRSbuSTAN57Sy0hFSE4XrItZ5DHA9bTLb/wVX36y8YUJ3OFGfDRyUdAxbIUL3UF+r2lYyHccKcjT8HFcgCfs28nsr+0tFFFXu1yQT01bfh+iB57szPb3J++rKsSz0TifIpFeq1UUqqDEpD3dbvc8jzCwqSzy7SECqij6sxm9778uYtcONlrXbBjxw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generic this_cpu operations disable preemption or local interrupts to
keep per-CPU accesses on the current CPU. Provide infrastructure for
RISC-V operations to remain preemptible.

Track the registers used for per-CPU address generation so exception
return can repair an interrupted operation after CPU migration.

Preserve this state across exception handlers so handlers can use
per-CPU operations independently. Make the entry/exit protocol available
to NMI-like paths, including SBI Supervisor Software Events.

Suggested-by: David Laight <david.laight.linux@gmail.com>
Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
Suggested-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         | 21 ++++++++++++
 arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
 arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
 arch/riscv/include/asm/thread_info.h |  3 ++
 arch/riscv/kernel/Makefile           |  6 ++++
 arch/riscv/kernel/asm-offsets.c      |  4 +++
 arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
 arch/riscv/kernel/entry.S            | 17 ++++++++++
 arch/riscv/mm/extable.c              | 18 ----------
 9 files changed, 156 insertions(+), 19 deletions(-)
 create mode 100644 arch/riscv/kernel/entry-common.c

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index 06ac38f733b0a..6515adb29dc60 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -81,6 +81,27 @@
 
 /* Common assembly source macros */
 
+#ifdef CONFIG_SMP
+/*
+ * Save and clear the active per-CPU GPR state on exception entry. Entry
+ * paths which bypass handle_exception, such as SBI Supervisor Software
+ * Events (SSE), must pair this with pcpu_gprs_exit around their handlers.
+ */
+.macro pcpu_gprs_entry tsk regs tmp
+	lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
+	REG_S \tmp, PT_PCPU_GPRS(\regs)
+	sh zero, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+
+/*
+ * Restore the saved state before resuming the interrupted context. tmp must
+ * contain PT_PCPU_GPRS from the interrupted frame.
+ */
+.macro pcpu_gprs_exit tsk tmp
+	sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+#endif
+
 /*
  * NOP sequence
  */
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index bbb88a42b48f8..4d88c6830a7e5 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -3,13 +3,61 @@
 #ifndef __ASM_PERCPU_H
 #define __ASM_PERCPU_H
 
+#include <linux/bits.h>
+#include <linux/stringify.h>
 #include <linux/thread_info.h>
 
+#include <asm/asm.h>
 #include <asm/current.h>
+#include <asm/gpr-num.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
-#endif
+
+#define PCPU_GPR_PCP_SHIFT	0
+#define PCPU_GPR_PCP		GENMASK(4, 0)
+#define PCPU_GPR_OFF_SHIFT	5
+#define PCPU_GPR_OFF		GENMASK(9, 5)
+#define PCPU_GPR_ADDR_SHIFT	10
+#define PCPU_GPR_ADDR		GENMASK(14, 10)
+
+#define __PCPU_GPR_NUM(gpr)	".L__gpr_num_%[" __stringify(gpr) "]"
+
+#define __PCPU_GPRS_VALUE						\
+	"("								\
+		"(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) ") | " \
+		"(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) ") | " \
+		"(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT) ")" \
+	")"
+
+#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
+	".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
+	".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
+	".if ((.L__pcpu_gpr_pcp == .L__pcpu_gpr_off) || " \
+	      "(.L__pcpu_gpr_pcp == .L__pcpu_gpr_addr) || " \
+	      "(.L__pcpu_gpr_off == .L__pcpu_gpr_addr))\n" \
+	".error \"PCPU GPRs overlap\"\n" \
+	".endif\n"
+
+/*
+ * Mark a region where the per-CPU offset and address registers may need to
+ * be rewritten by exception return after migration.  The three registers
+ * must remain distinct for the whole region.
+ */
+#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+	__DEFINE_ASM_GPR_NUMS						\
+	__PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	"li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"	\
+	"sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"	\
+	REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\n" \
+	"add %[" __stringify(addr) "], %[" __stringify(pcp) "], "	\
+	     "%[" __stringify(off) "]\n"
+
+#define __PCPU_GPRS_END(gprs)						\
+	"sh zero, %[" __stringify(gprs) "]\n"
+
+#endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
 
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f7..338612cb5d28d 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -53,6 +53,10 @@ struct pt_regs {
 	unsigned long cause;
 	/* a0 value before the syscall */
 	unsigned long orig_a0;
+#ifdef CONFIG_SMP
+	/* Active preemptible per-CPU operation, if any. */
+	unsigned long pcpu_gprs;
+#endif
 };
 
 #define PTRACE_SYSEMU			0x1f
@@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
 	return *(unsigned long *)((unsigned long)regs + offset);
 }
 
+static __always_inline unsigned long
+regs_get_gpr(struct pt_regs *regs, unsigned int offset)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return 0;
+
+	return *(unsigned long *)((unsigned long)regs + offset);
+}
+
+static __always_inline void regs_set_gpr(struct pt_regs *regs,
+					 unsigned int offset, unsigned long val)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return;
+
+	*(unsigned long *)((unsigned long)regs + offset) = val;
+}
+
+#ifdef CONFIG_SMP
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
+#endif
+
 /**
  * regs_get_kernel_argument() - get Nth function argument in kernel
  * @regs:       pt_regs of that context
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 523e95c1eedb8..4a123d40fbf4d 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -79,6 +79,9 @@ struct thread_info {
 #ifdef CONFIG_RISCV_USER_CFI
 	struct cfi_state	user_cfi_state;
 #endif
+#ifdef CONFIG_SMP
+	unsigned short		pcpu_gprs;
+#endif
 };
 
 #ifdef CONFIG_SHADOW_CALL_STACK
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..1f0639d807f1a 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -3,6 +3,11 @@
 # Makefile for the RISC-V Linux kernel
 #
 
+KASAN_SANITIZE_entry-common.o := n
+UBSAN_SANITIZE_entry-common.o := n
+KCOV_INSTRUMENT_entry-common.o := n
+CFLAGS_entry-common.o += -DDISABLE_BRANCH_PROFILING
+
 CFLAGS_syscall_table.o	+= $(call cc-disable-warning, override-init)
 CFLAGS_compat_syscall_table.o += $(call cc-disable-warning, override-init)
 
@@ -52,6 +57,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-$(CONFIG_SMP) += entry-common.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index 50fdfe75eaf78..9cfd0ee8e6316 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -40,6 +40,7 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
 #ifdef CONFIG_SMP
 	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
 #endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
@@ -132,6 +133,9 @@ void asm_offsets(void)
 	OFFSET(PT_STATUS, pt_regs, status);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
+#ifdef CONFIG_SMP
+	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
+#endif
 
 	OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
 
diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry-common.c
new file mode 100644
index 0000000000000..164505962d131
--- /dev/null
+++ b/arch/riscv/kernel/entry-common.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/bitfield.h>
+#include <linux/compiler.h>
+#include <linux/percpu.h>
+
+#include <asm/current.h>
+#include <asm/ptrace.h>
+
+/*
+ * If the interrupted context had an active per-CPU operation, rewrite its
+ * saved offset and address registers for the CPU on which it will resume.
+ */
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
+{
+	unsigned long pcpu_offset = __my_cpu_offset;
+	unsigned long gprs = regs->pcpu_gprs;
+	unsigned long pcp;
+	unsigned int reg_pcp;
+	unsigned int reg_off;
+	unsigned int reg_addr;
+
+	reg_pcp = FIELD_GET(PCPU_GPR_PCP, gprs);
+	reg_off = FIELD_GET(PCPU_GPR_OFF, gprs);
+	reg_addr = FIELD_GET(PCPU_GPR_ADDR, gprs);
+
+	pcp = regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
+	regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
+	regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_offset);
+}
diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a7..bb50317deecc5 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
 
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
+
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
 	 * occurs, the exception vector knows it came from the kernel
@@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	move a0, sp
 	call riscv_v_context_nesting_end
 #endif
+#ifdef CONFIG_SMP
+	REG_L t0, PT_PCPU_GPRS(sp)
+	beqz t0, .Lpcpu_regs_restored
+	move a0, sp
+	call riscv_pcpu_regs_fixup
+	REG_L t0, PT_PCPU_GPRS(sp)
+	pcpu_gprs_exit tp t0
+.Lpcpu_regs_restored:
+#endif
+
 	REG_L a0, PT_STATUS(sp)
 	restore_userssp s3, a0
 	/*
@@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
 	REG_S x3,  PT_GP(sp)
 	REG_S x5,  PT_T0(sp)
 	save_from_x6_to_x31
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
 
 	REG_L s0, TASK_TI_KERNEL_SP(tp)
 	csrr s1, CSR_STATUS
diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
index e252eba55edec..cb64c58148a83 100644
--- a/arch/riscv/mm/extable.c
+++ b/arch/riscv/mm/extable.c
@@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_table_entry *ex,
 	return true;
 }
 
-static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigned int offset)
-{
-	if (unlikely(!offset || offset > MAX_REG_OFFSET))
-		return 0;
-
-	return *(unsigned long *)((unsigned long)regs + offset);
-}
-
-static inline void regs_set_gpr(struct pt_regs *regs, unsigned int offset,
-				unsigned long val)
-{
-	if (unlikely(offset > MAX_REG_OFFSET))
-		return;
-
-	if (offset)
-		*(unsigned long *)((unsigned long)regs + offset) = val;
-}
-
 static bool ex_handler_uaccess_err_zero(const struct exception_table_entry *ex,
 					struct pt_regs *regs)
 {
-- 
2.39.5


