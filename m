Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E3AF606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZKdkYdNm
Received: by kanga.kvack.org (Postfix)
	id 6FE056B05B8; Thu,  3 Dec 2026 08:55:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ADD76B05BA; Thu,  3 Dec 2026 08:55:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 575566B05BB; Thu,  3 Dec 2026 08:55:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2D9556B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:55:40 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 57304A06ED
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:55:39 +0000 (UTC)
X-FDA: 85502819598.25.B564BDC
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf14.hostedemail.com (Postfix) with ESMTP id 862BC100005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:55:36 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZKdkYdNm;
	spf=pass (imf14.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306137;
	b=Z82QSlWXw5NiH4by9cAUmx8u2tedd1umeTMxrFGI8n99Q09qHIDKkDLME3obPzmtz2SnIE
	lb2ywdJQF03Xo+2Yno+dlajb4zGF7fgjrIjbEIZI5qh5ja0AoGMcZ/jpJGLjBWUtY9wiC+
	UEVhZ3ZA91xFQ3g0kZvbT+Fo9m68lhY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
	b=waJRArisJ4b9iMWbtWrewOfjsL7AFtns9nj6O4HawyqVtPlcWjTgNjmz2Z5555MiAwHj1R
	tCrwggZn7d7N1ZYqrBIO9uJV4EFg6NojsaKWneF56jP3jy4Qy0wsJEaUGfmknZqelzIeOJ
	3AC+mY2aGOrmzJ9ubavNTAcJfj48RjI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZKdkYdNm;
	spf=pass (imf14.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so9040508b3a.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306135; x=1796910935; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
        b=ZKdkYdNmmWSMIAMoTYzB+81R5uG3l0xRbm2ivuyHP4atLp7pa8rj4BAOEDSqYW6EnV
         9Zi0ZP2ROViaWP9qQoXug2Byx1WthhDnoeSiIsFukvCZKtiATLHyTDANpekrJPi+xOf5
         Y54XbBbDnHmaQzfjKolSTbJp95rTZzpqXcXY4wykk+75HqcMR+mxLpybw2he1JXUtWvr
         2IivJ6JUR2gASf4YzoIbZVFkx0aXwcfIvi2hZLJw8Dli1u0guEgSlx65eCrra2bEeP5U
         Biu5OH0JbWO/e8CmXvdOyoNftveYDiBHyNed0z6FJ0r47pJx0Yxb49PUDuX4crVXLvkr
         1KDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306135; x=1796910935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
        b=VB4W2gJW11pU17JKxNnr2pX2J/+bULPe46223JqU1YuUWdiaSn1Iy3Gv9RL6dnqzGf
         HSEb5Y8AJlkSg5xQqZBqo9oN2ASW81eYxOBbwHSGP9eEwJtWDrrrijHjloJv5Woh9rET
         kpDIFTFvku3+EEKkmrdM/K6fOUXM1FjTfRxLEiffHV5SVOx53dyghC07hiWuSMHIAXFW
         zuNYoWIX1txA2NWm8BhPD3hqKThr65iP4iM9qK1t2IWw4CRh0hEYUeu9ixy1Nqwbgie/
         K2Z8/uiH6HYixBjKnVP6JZLPPdN9LRv6qcTsFxyqittVseCwAuje0GRpKW7NQpGLN6kj
         J/Og==
X-Forwarded-Encrypted: i=1; AL+hErFDyCir/CkztOiKZvsFLMIcYG3ukfBsSf95jE8PJyrBAgh6PTULi1KPImzdDbdzOST7hIdgmuAdTg==@kvack.org
X-Gm-Message-State: APuU4Z8AhL/KVgI3GCRXW0z+aYknoWcYUBHrgAdheNfhZM8LRLye/8Yd
	WkBRhzT9HdhaXwDpHqJEVamd120Sl6CnWFHd2a80jg49pir7+NHLVEXZzX1uiNzAqqI=
X-Gm-Gg: AZFdTZfc1BVyiPJshEp1M9T44D6s4GRD7BDBgAHr8Wo9QE+dXwf/KXlstIkkP5rDRQh
	6I+8BWyRam/tFcduXkeN+GuriHCcRukbF2dJt1wtUlxLDOnR8xYhqv/UX7wavjoahfDp0CphO6c
	Ky64CakdOSPCnN9k/mQlz4qRUWl9wRnWahqGCjGMzH1weMd5mfA+0JVAZJWwlagRauHX1ngX2NS
	v4VGMWzlplH8pDD+F4zUeDnDOoDodkp72BVSRMjONeuKt0NlmMqcvcng2jx541AcS456zmvgueo
	5O/1x+HhZehq5h0d4V6kNlIp0L0qyIHoXJZSOVkQ2q3BUc2xZmVdzUSdUOG0PH4wk280DqIfeVF
	L3hVTxV9K0CBVAowIMCnFpJrI7aojGFIvtUNI2129GqtApEJ889naAe9bm63m9K9vbu4Xkeqs07
	u9OeIWkehR3pTDamM2T+7SJCaiSSVUpRWWlctbfNzBJO1zj5GFp6Zk5z8eua7WQl3NLJDNr+CA/
	S0hwxp0VDNJB8It7tzsC1z4v3zh69XE2zPi7+4d14HkZCUyWeYn/qOt2yK1jAwAVW0kmBYMxeGl
	cpfttMk99cNAoYg9TfD7FD+d9WQ+wLk/Kgrd4IejPJdTs5B2pyX72ewyMuCY8ASbttJL
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr46704655b3a.51.1796306134939;
        Thu, 03 Dec 2026 05:55:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:55:33 -0800 (PST)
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
Subject: [PATCH v11 01/10] riscv: store percpu offset into thread_info
Date: Thu,  3 Dec 2026 21:53:19 +0800
Message-Id: <20261203135328.32990-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 58esh6h4yw4155da18y3z1upwrud4eth
X-Rspamd-Queue-Id: 862BC100005
X-HE-Tag: 1796306136-727775
X-HE-Meta: U2FsdGVkX1+6799y8yuQffP2T2R1JmM8t+pM/0x1HUgppaC2CYrSe4bk1NKliA3BE55xKeBTp+goK2zfFSAlFFWVa3PouvKJ5oh+qEV/Msg8jhz0he5mlAqfRxNdILBThWe8eGNkMvmy/Unt3OYP/8yncRxZFH04Dwt2OjKyq83UE7N5blPMg9OTo7DHQrzCqdLGL1l9HgC1LIXfefggXSxKlCuF3gmzZAeobIsXcN5fruUxfU1fPAmJbA/tRsvYSPR/EVNUfimVqcq0K8F44DHWgtCtXLyxIblWWnCveyiWSdD/T86zdM/0Avk76f7Ta76ZHjxU7B7ZbhABG1XfNoZdPVZ51gw+F4hdv2zQfb+vJ8yTgIq20Wa0hPCWcfh1bukK5oPXATJCr0hAeNQdW0vDfvNPrptZ6SDxpV8rpScyqtATetD7o5/HwPYZQNfeL/J5qW7/3hwtN0dkEXjWa+hpU5w+/cExHCtN7/X1VEX4oghZOuXX0ESGKsvJ9yhaF+N/kwq/vBagGAHLoE/rkYYsYVWUEx5z8HpuAVG7GLJzfY3tbAO8U1vsJ+r2pWpL/HlRRZ0qxPBoYXTT42WZW8gkx90cKO2FXH7RzTSInsPj/TwK32suqu0MxkQo1+5Gjo4AyOLSxXYwc4xk/dZKIctXzzDdgNG2jSlybYg4mWHWuVD1hpH6BypiHZ0AYK8WydkSM7DbLATuyZDxEaIjbrtKb/rb9mqikWdTvKjvKLmf1wL4SbJOv0X+KtBsKsAICS0S1ikFwM8K70QzRDt5wHpJSeueThj83PtCXs8VtFP+uKkvN7qbZgSOgthinFmuY/qhqxwCwCyUgfaFNBL5a0EgIlG17/NRyVG6qMLEZRBmx0pjVlBDkqs1OTXNfl4gWfOteXo+Jw473/CrYu3fmxnnx4IIOWHtDQ7XaWVQ8r1RQ6niOT6fida0EEE4ut5hg+5r1sExaSHfSw3UXd+
 WRqvEdv1
 SAGlGekQvXk72Zzw75knF3oErrx/3IItaJxVVlLgfhV1tb+bhKau2EZzEF4ouyKaXw0Oh6Xu3JHk61Vu5WYMDh6U8cUN5cfizk8vLqqnPR+rzDuDUIU37zpUimcmHUX7y1cGGJ1WinaqDS4Xgy1iveqrgfYRIEcG5ymtYtiQC0hVkXqIXUld0viRwFBmizNWCIIYlSR3kIPiJsAAB+2gZnj4LIJXoHqm6Gq+OA5TjcdjAsV5Jp/IhPuW191oBIuLz06PM5Gxt+lz94peV2dVg2bwMueRRFIfAwq43XH6ae5yJZP/eOHX4VN6Hbp+PURp/+94+KZVbTO5Ntsuy14wxHgciposc4PcJ7trjNDjk5zTJELqJGVIlIEodrlFLfcc9ahJT0l3zYdG6B0HcPFytfUBROomXc+LeQ+p0nS5SsK/rtzo6FpQDxPA6nwzfRIC+rLr4sYKZtMXtrybkVsIQ1tCM6pNOjs4+kYeA6QpEuYMrlq/j3NVFWOZB1AJ7vPk0ND1iODeJUyX1F5qR9szDu1MjGqBVvvpCQGKCcJMmqpNmSS3Mjiwdb3pdVNQTZ1Gy8oFzUTKSWL1F7J9TVJctJNpceO6/vA2qUB9NI+zRNHDEi0TvgNOmZkFBmmCw42ZPdP5NIkaQnZVvTeBQN7SAWTcPG88Oy7AIo1X/mKAB0yk3ysy+COWfG7VmhvuU8DC6ly/+JYHCL8JlgqJrgQlr6JK8wkpkI4tdtOKU0hcLEyWZM/rVEU1JToRqpFucuJeIgovHTmuZ8agFN2E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V currently derives the current per-CPU offset from the CPU number
and __per_cpu_offset[]. Cache it in thread_info so per-CPU accesses can
load the offset directly.

Initialize the cached offset for the boot and secondary CPUs, and
propagate it across context switches. Set it before each secondary CPU
startup, including parallel bringup and CPU hotplug.

Link: https://lists.riscv.org/g/tech-privileged/topic/risc_v_tech_arch_review/113437553?page=2
Link: https://lore.kernel.org/r/20260826012457.ig3rfmji7vywf6kc@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         |  6 +-----
 arch/riscv/include/asm/percpu.h      | 14 ++++++++++++++
 arch/riscv/include/asm/switch_to.h   |  9 +++++++++
 arch/riscv/include/asm/thread_info.h |  3 ++-
 arch/riscv/kernel/asm-offsets.c      |  2 +-
 arch/riscv/kernel/smpboot.c          | 10 +++++++++-
 arch/riscv/net/bpf_jit_comp64.c      |  9 +--------
 7 files changed, 37 insertions(+), 16 deletions(-)
 create mode 100644 arch/riscv/include/asm/percpu.h

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index b8bf842d4c136..06ac38f733b0a 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -92,11 +92,7 @@
 
 #ifdef CONFIG_SMP
 .macro asm_per_cpu dst sym tmp
-	lw    \tmp, TASK_TI_CPU_NUM(tp)
-	slli  \tmp, \tmp, RISCV_LGPTR
-	la    \dst, __per_cpu_offset
-	add   \dst, \dst, \tmp
-	REG_L \tmp, 0(\dst)
+	REG_L \tmp, TASK_TI_PCPU_OFFSET(tp)
 	la    \dst, \sym
 	add   \dst, \dst, \tmp
 .endm
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
new file mode 100644
index 0000000000000..faf9a75ec66d7
--- /dev/null
+++ b/arch/riscv/include/asm/percpu.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __ASM_PERCPU_H
+#define __ASM_PERCPU_H
+
+#include <linux/thread_info.h>
+
+#include <asm/current.h>
+
+#define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
+
+#include <asm-generic/percpu.h>
+
+#endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..1b11c79847610 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -107,6 +107,14 @@ static inline void __switch_to_envcfg(struct task_struct *next)
 			:: "r" (next->thread.envcfg) : "memory");
 }
 
+static inline void __switch_to_pcpu_offset(struct task_struct *prev,
+					   struct task_struct *next)
+{
+#ifdef CONFIG_SMP
+	next->thread_info.pcpu_offset = prev->thread_info.pcpu_offset;
+#endif
+}
+
 extern struct task_struct *__switch_to(struct task_struct *,
 				       struct task_struct *);
 
@@ -143,6 +151,7 @@ do {							\
 	if (switch_to_should_flush_icache(__next))	\
 		local_flush_icache_all();		\
 	__switch_to_envcfg(__next);			\
+	__switch_to_pcpu_offset(__prev, __next);		\
 	((last) = __switch_to(__prev, __next));		\
 } while (0)
 
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9eca..f10ba62b61016 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -53,6 +53,7 @@
 struct thread_info {
 	unsigned long		flags;		/* low level flags */
 	int                     preempt_count;  /* 0=>preemptible, <0=>BUG */
+	int			cpu;
 	/*
 	 * These stack pointers are overwritten on every system call or
 	 * exception.  SP is also saved to the stack it can be recovered when
@@ -60,8 +61,8 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	int			cpu;
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
+	unsigned long		pcpu_offset;
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9f..f4f7ee976cd94 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -38,6 +38,7 @@ void asm_offsets(void)
 	OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
+	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -50,7 +51,6 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_A2, task_struct, thread_info.a2);
 #endif
 
-	OFFSET(TASK_TI_CPU_NUM, task_struct, thread_info.cpu);
 #ifdef CONFIG_RISCV_USER_CFI
 	OFFSET(TASK_TI_CFI_STATE, task_struct, thread_info.user_cfi_state);
 	OFFSET(TASK_TI_USER_SSP, task_struct, thread_info.user_cfi_state.user_shdw_stk);
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a40f0c47a238d 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -177,6 +177,10 @@ void __init setup_smp(void)
 
 static int start_secondary_cpu(int cpu, struct task_struct *tidle)
 {
+	/* The idle task is reused across CPU hotplug. */
+	tidle->thread_info.cpu = cpu;
+	tidle->thread_info.pcpu_offset = per_cpu_offset(cpu);
+
 	if (cpu_ops->cpu_start)
 		return cpu_ops->cpu_start(cpu, tidle);
 
@@ -192,7 +196,6 @@ int arch_cpuhp_kick_ap_alive(unsigned int cpu, struct task_struct *tidle)
 int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 {
 	int ret;
-	tidle->thread_info.cpu = cpu;
 
 	ret = start_secondary_cpu(cpu, tidle);
 	if (!ret) {
@@ -210,6 +213,11 @@ int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 }
 #endif
 
+void __init smp_prepare_boot_cpu(void)
+{
+	__my_cpu_offset = per_cpu_offset(smp_processor_id());
+}
+
 void __init smp_cpus_done(unsigned int max_cpus)
 {
 }
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index a7a7d2f9da85a..23380d12f6163 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -1466,15 +1466,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 			if (rd != rs)
 				emit_mv(rd, rs, ctx);
 #ifdef CONFIG_SMP
-			/* Load current CPU number in T1 */
-			emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu),
+			emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset),
 				RV_REG_TP, ctx);
-			/* Load address of __per_cpu_offset array in T2 */
-			emit_addr(RV_REG_T2, (u64)&__per_cpu_offset, extra_pass, ctx);
-			/* Get address of __per_cpu_offset[cpu] in T1 */
-			emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-			/* Load __per_cpu_offset[cpu] in T1 */
-			emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
 			/* Add the offset to Rd */
 			emit_add(rd, rd, RV_REG_T1, ctx);
 #endif

