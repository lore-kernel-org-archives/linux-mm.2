Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10F77606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O2rEKVbJ
Received: by kanga.kvack.org (Postfix)
	id 792646B05B5; Sun,  6 Dec 2026 21:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 769976B05B7; Sun,  6 Dec 2026 21:38:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 631346B05B8; Sun,  6 Dec 2026 21:38:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 07E206B05B5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:38:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7F86E16089B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:02 +0000 (UTC)
X-FDA: 85515627204.17.80CD437
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf21.hostedemail.com (Postfix) with ESMTP id 638571C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=O2rEKVbJ;
	spf=pass (imf21.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611080;
	b=VvSwUdKRb619VOzAcV0hCgJeHsyoDAsMTYLB6Pww9Or9Bnv60gKFNZv/njGYhyU/a/MUrO
	Zqc/lQ5tiQXwlzkrilbMSZOOabuusz5/bn+InDK5k7YLSih0pm5LH9h5FtH7oHRE9GZA8e
	8IolkkzlB0dF31RX8Fop/AwK6zsnJ28=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
	b=rRAian+IzJieUhi/fRYwvaCXVmpuHQb+fpzJZ3WWZqfNbc99ccJaR5Ngl+gpyK+wbq9sOH
	kZGwhWlkCvJS+Sg0z4UCXyvTECgl2gRkhEI097pfLKDVXsS1kXErikGAnmJ1l84t9xE7ju
	ORqSajva/jn2lXICp/Qhc4XktLGVM3w=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=O2rEKVbJ;
	spf=pass (imf21.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so4216871c88.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611079; x=1797215879; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
        b=O2rEKVbJxbX76b4XMfFEl0+C4jvtMzhM/D1iH5VrohKHNce397ZjGcGLHh32TI4Xwf
         rl83XAdCYwhOSyx1F0PBzBOpH1I6pgQxsoqvHDY1bd01LtPed+cggWfXlP6ghuYM2SEa
         0A6inghtic8stVHW20rWB9lT+B4lCYGLxCRcif2sMM8Ue91QzrMglXZ34NhCYfas6EeT
         p7zQrUnUNIvrwMjO+VEXZqjIvx3+IQfBviB/5l1K7kFkI4u8EQ6TbhVydBglhlJZcSn4
         Btl1KMheDLT7wRpZwDbm5EOF0J6OOIrva/VVUFYYCl4yHrW4/JzMdDsyeXi8ZYetlkzF
         ZLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611079; x=1797215879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
        b=A7Ie2fbpfpbc7n5jqmOEwgtmybC9ZcUG1sfFfNmAEUSHTxJ1pQ8oDbwvHUIz2i1g+o
         tWhl7yJF2ouLhjMp/HzKI3fsICXdd2Ct19WVO0zf+73zk1XD5wi1Wp2sPKuFtSAqbGeF
         FHvZReWrp+XTLxjnzya/h1I0QgHtIpopMV4romS2oolw5Ewf6gAn1V+UMtFLD8ccVlFv
         fLkpXtBDOJvxqudGylNg6uV5dlqpkjtUbtEoMGh+cLOP9QVpxBcKO1NkdcMDbBWytTb2
         HVd9z7/QJuy8HFX7040g1jKZltZXVTvV5q0xlEPupzOWrkN/qImHiTjJvT/dEDKzN6P2
         qotQ==
X-Forwarded-Encrypted: i=1; AL+hErHJowi64wh3TsL4Fb2k3sGdgEv2CuHmW1+dAMR7gSWgcKfgdFp+EzA5KQ1PVEpvonIqkpW6jLI7SA==@kvack.org
X-Gm-Message-State: AB4q+uEHlVz0Lbhx7CP74NUlkfuCqdaVKDaob1G2aZAJWHTpQNyxpAJX
	g0MntJIzJ+q8Kkj43Mx0AddPLpFIHkHba61NSWQCMlo7NzAvZGdTz1loetvOALjwRxE=
X-Gm-Gg: AZFdTZfNxpxQGvblJ0iHZ/I6Pies7xk69cXEywSg3mKhLiAK6sGvCXfN+lnuH+eIr3W
	pjKeQRLf+uxYlB6iMO0tCcO5RNd11TbM+RKMG77xgMlJdXZNKojNOJxiE7QzFb8rXs7jtTbG/TZ
	YKSkALEKc6R6MdjxZwDXGjWUvB7o7t/RwNCMKOR8kuqd9Irnrvk504syISuZ2WBVG7LAZzXAwHX
	ms/H1yEDgUokSAQPzpyoLaDJInZpiWJqBAjaRl62OlK6lelypNXsDbG9UGnODUJJwqm9PqGybJI
	e7taqJ+UvUAC+mJO2zgd0+63wlsVORrUzTlIpvsDeFhqhWfzl9L2PeMFLNSBAuys1u7hj3OhTcI
	Bd+whIK7e+DfgIeK2ahaq8Q9ctjvi9QjGuEid+UlvmiSZMhATaTipr6vnKCtyrdkW1Hmp3Gq9lk
	IH76K4G5IQV3X7+NGDM6kp+frmEvQih2AFfgwslOXZvC1yyVrf+uDXDwOeAC1OAcpdJBpihYgcJ
	UqzCAdgA97T39MXD7bQD6y6Gp0TG6WQ5pkTb0WxWSIJrk1X75OJWSbAnlm8zZNjra4eLhFiYegA
	ID0S+QZLy5TgyYmBYRiZWdov29bHeXVsNqj4M+0YA3BdWFINT944jmTY1aV82QQq8XlCqJoo7cU
	uOwdwp9SyqKKCAA==
X-Received: by 2002:a05:693c:65cf:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-3875220da8fmr8863750eec.37.1796611078787;
        Sun, 06 Dec 2026 18:37:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.37.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:37:58 -0800 (PST)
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
Subject: [PATCH v13 01/10] riscv: store percpu offset into thread_info
Date: Mon,  7 Dec 2026 10:35:44 +0800
Message-Id: <20261207023553.4591-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 638571C0004
X-Stat-Signature: w8f4oje8487cynawrzkpjeoaazucmegs
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796611080-624073
X-HE-Meta: U2FsdGVkX19Gspq3r667TnRkP4BxcDPYmpEGol4aBi9k2Cn8hHlNIxTQldVEyg1YeAQsVpx0RBjOhQRadSafzqLUAvPgiffjDbvetlBov3vaLD0DPfMDjEsNv68n6NslXfwIAz2iz1V8QjzBNNVhmdxvOM7nLRH0vBASYjWKs7n3/tcYdS12DTxJpLbrDC6ke1oja4OMuwQwzAB2JaMylwVd1ojp6qtP6xcId6y1WOF1vehRLpwXJUMDpD3S1gvksUqthGVdtphLKn70AJ29fzocDPPoAQ16A/ZqICsw6Tv5veHTjAFFuXf5t8Aa4ZbOR/9zgZadtF2Jlmm7Cx7ycNYZZDWSjDSSpWcGkdq8NaVCMM13kgx/4BafgxEYgeiIXSnmMERwRQLdgLcHocD2CRC1gT8KS3d4K8QfMr2tYS+88Csh7ujWgkAfuPuZKwPTML33c46kTkcQXozqFm5+cJXL5D8cw0Ea6o+IfPiv9w9rszZ54IJShfrWn57o8d/G37cVJuKA8ocnASV2KKWQTJRaxSp7njmf067Xv0qMO/5WPaUuoWwIT+rM0hlEYTR7SUqVZO7eJYJJRVzdLMlJIHXF6nCgqXaAydcwBTGMe7Hgj2YpdLoYq7V4eHnlEiGwnE+ZTChhccDrODA3TtDhAnfDUO+C/jChy89iYakLQGeuuMPzBgJRyWZtSL1beZxqqaAkIqobXjfiQuq+tlvTDM6pp44VI7s4JdnLKVwb3oMG4GuPsSKu5woR/TcYZdbHrb6CKV42Xr/jRHugbHymVzwEeEFVNOP/6IAxdpu+J+7mvTq5HUHxOtjQOinmhWRbV3QJ22kO9uE9s31YeKFFufHom3NIf/wqPdJkb+pKR5JXgWVcQvHFZGf0MdI7AZ4mksp55XA6DPicrB4k8+5oLLDeUNZmxD40obuGeyAtMQ246wbRjWipW1rxpBWcQErL+Ng7Gd135ZrCD8Rn78i
 GSGlepl7
 Ymt7imI8KQRjSPjgfn5Eqnn7z/i3iHN/+JErlbVxYHkLosvFT3DbRFkKsNx1fx2ZVUB6q7UT3z0r4eGcPosGNjqb2+hsgl5XftG7pxF8Li3HG2AY3MTxzASwSNqfEKJmXAGSpmjuBbV54dTSg0zg6KwkF4vN1SropK4kp6rxRRhEhnlkmqfFuna7KIVXBfntEBYkYo3p70HxfRHqSkA8gfITtuaf/FMr5HILwFC9oOsKuGkBNqvJvCRtKchPa94BAlT3Uylf0qzDdGnm9ii2gJZ9G+qhKWBm4Zc9yK1+8AS2qbs/PDGwGb/XRHWzWlU9hgHddoG0EaDzavsBxVHVCJntz2ZqikxuW6PyHMO/zkI1wli9D7xQOcpiLMYwdvPLlk6W+M+vke6rFrNtbojbQhVzdDO3OJ9N0QYNDIh+R8q+5lbN1nSnmACCND1yEyQ9zuhLN4Gi89VESb+voI8E9/MItZGdsfmSP6chAjKJw7iKwVgwTBBF2sE5Oj+WGo1+W6Z3dwWGa0nt7AjhCxiT/YwdiNa445lBGCP5zVzWgS/Tg+4g7EvnXAaf6akE3RBkBFmmY0Yb/jGIHt5Gh9PFcJCWAdm1IvIVHnR9bVZ4nESxL+ZsIxZWe/Uy5fNQG1VdpMNfCYdXO2nx2fUmExnAoJSJ+ltwntWY9mWnRLdWRVKA5klftqIWp+sQHx0PNitkaeVbgLgxO/QtzGEcZIp4kphtOPyqaUt+ZCDaqLELEHbjMd0dInSd9s/8t7dcR5yNn4QmwZc+4JIHzr9M=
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
 arch/riscv/include/asm/percpu.h      | 16 ++++++++++++++++
 arch/riscv/include/asm/switch_to.h   |  9 +++++++++
 arch/riscv/include/asm/thread_info.h |  5 ++++-
 arch/riscv/kernel/asm-offsets.c      |  4 +++-
 arch/riscv/kernel/smpboot.c          | 10 +++++++++-
 arch/riscv/net/bpf_jit_comp64.c      | 15 ++-------------
 7 files changed, 44 insertions(+), 21 deletions(-)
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
index 0000000000000..bbb88a42b48f8
--- /dev/null
+++ b/arch/riscv/include/asm/percpu.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __ASM_PERCPU_H
+#define __ASM_PERCPU_H
+
+#include <linux/thread_info.h>
+
+#include <asm/current.h>
+
+#ifdef CONFIG_SMP
+#define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
+#endif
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
index 55019fdfa9eca..523e95c1eedb8 100644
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
@@ -60,8 +61,10 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	int			cpu;
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
+#ifdef CONFIG_SMP
+	unsigned long		pcpu_offset;
+#endif
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9f..50fdfe75eaf78 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -38,6 +38,9 @@ void asm_offsets(void)
 	OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
+#ifdef CONFIG_SMP
+	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+#endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -50,7 +53,6 @@ void asm_offsets(void)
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
index 7d15617aee1ba..b7b2429f31be4 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -12,7 +12,6 @@
 #include <linux/smp.h>
 #include <asm/text-patching.h>
 #include <asm/cfi.h>
-#include <asm/percpu.h>
 #include "bpf_jit.h"
 
 /*
@@ -1553,15 +1552,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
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
@@ -2228,10 +2220,7 @@ static void emit_priv_stack_frame(struct rv_jit_context *ctx)
 	fp += round_up(ctx->prog->aux->stack_depth, STACK_ALIGN);
 	emit_imm(RV_REG_S5, fp, ctx);
 #ifdef CONFIG_SMP
-	emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu), RV_REG_TP, ctx);
-	emit_imm(RV_REG_T2, (u64)__per_cpu_offset, ctx);
-	emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-	emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
+	emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset), RV_REG_TP, ctx);
 	emit_add(RV_REG_S5, RV_REG_S5, RV_REG_T1, ctx);
 #endif
 }
-- 
2.39.5


