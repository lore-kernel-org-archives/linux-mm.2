Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F8E2606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ja/fttDl
Received: by kanga.kvack.org (Postfix)
	id 661336B05BB; Thu,  3 Dec 2026 08:55:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6398A6B05BC; Thu,  3 Dec 2026 08:55:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 528466B05BD; Thu,  3 Dec 2026 08:55:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2F316B05BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:55:56 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5067E4058F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:55:56 +0000 (UTC)
X-FDA: 85502820312.18.FCA0E00
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf30.hostedemail.com (Postfix) with ESMTP id 03B7180002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:55:53 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="Ja/fttDl";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf30.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306154;
	b=i7FEogv1qjKJjAjfnMwuW3rGpOpN086edEKH3EihHT7/ECJ8TLhn6RKq+j44ssKjBX+4Vq
	uN5YWahnogfQRulpkzRebxYhqR7Hjx+GxmN3YCHIk9rqlvwxUXGJ7Ib+TET/Nc/lXpUBJF
	wB5Z4PGjUCMiFfxDkw1wksLrigB2qDw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p12lAvKml5u4ZUwapUFFSyy47rAtA6PfgvTl+a1oaHg=;
	b=2jV4ZygX2/Ob8JOQ2LeI+mwGGSCgu5EEWk/cXMWiulrBIGivmO5Ml9KzfS8T3saGldOSUv
	3AS6eVTQbCQhSehv5pqp2ASlu4Db+Et1HdAOUKr8MmWFXi844ckWW+IXtexpH3ptrD3/Ba
	px9u7QlnCUnyKgGQv8vqhuVCKb0xSS8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="Ja/fttDl";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf30.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1726552b3a.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306153; x=1796910953; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p12lAvKml5u4ZUwapUFFSyy47rAtA6PfgvTl+a1oaHg=;
        b=Ja/fttDl/r3rXxGzyE/o1RfFPAzlQV5OEoQc/3Bd5GbtI0KrryIJM6IbvOWeuNvKsz
         FLwiOnXak9W8APx8HJaYPPjvZQB1LmDpfhtIoirkU0o0Pm+lHg5V02s9u+UB4rHZuMy5
         eld1l2mwlSev7wm+T8Vxoho0OKVDjs1488JCP6nPoaafjP0FG8z+4PblsOs5VMCDCLRn
         ESXD6cxh71zu5iEJRA0+lWciQlmvZln1j3ej1++iVSNKtyLawHzXSBl+itnk77KxMx6J
         MRRlxdXZjVIoQYH/apszMm+hV1yoxv4JfiLFpw6Q05+huTHyqNif4E/ridG/DH+pMRuf
         vIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306153; x=1796910953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=p12lAvKml5u4ZUwapUFFSyy47rAtA6PfgvTl+a1oaHg=;
        b=aaj0pU0m4R2GmsCmmYbyviaGBm2eoYBOsrOY/r5WguXvp/5IH3fwQn0L8XHYkA8eog
         Qj+QiwPIPabOoq9cmBwZ7OUwrBELMgxqZ0mvsk+IY7ayGlqjn8eoRPt3zRFOqA81DgpQ
         houGoBX/qdygi5Ld7PaDfNtS+OM3Sp9d55aljiTx/rNOBNR7+tgC/LbL0Mlq5KZSc6sL
         z3yrRXKzRRRKWIGOLcxYSBRHT89ULdWor6bGW2YM0WLnWNWRCf/xGlE+Ex/Z0Az8O6Tb
         Z1SRYXqkAfShjJ19Zp/QxLmdh6a7jQCeQ73f+JVI5xzYdgW114efzD2vCUjjx6oKCzTi
         br4g==
X-Forwarded-Encrypted: i=1; AL+hErHHsIcIbvUhxj2aBDWdmLvsp28Rgg/BDoQNtKjYJL08dw9GluZPuKve6E15WgbI8wynBWRRFz2lUg==@kvack.org
X-Gm-Message-State: APuU4Z8fiTybsjl5mtwQa4WfHwDkzI/SJB3YPKmzl57iwUPWgxfxzo0Q
	G+XZSYMOSS1JJAO0sEhymdPAquCF5i1u1JenDMjKdfitxeVpysc6SUas2TuK4SqMtQY=
X-Gm-Gg: AZFdTZfI270NlTGoIUjb33M03Ia7BTNbK9P0ufR69v0Bc7+awYd9HdYZXAM7r1F7UHp
	SM+6bGqi5mxbFGFS/Z5whFOa0EvUNGSvJaLmaVpjIaZFOSJjrlJqF6w4u0Qdl7v99GO7ucb0Ef+
	YuHXV7JnSkoWgvXJ50+OnzPe6LcR89l0NntIbOLnlkQcF8ZS6WpMoPS3LeD+S/5SRs5J4FklUxg
	j5Db+f2IGxyaJ1oEJg1J3Jes95KaoTyh+OEGZvK+3wiOIOCQdfpr2AgB99Pq0XPR3h8nRrBPbpV
	paCdKdyM+crS9rhN1wW/+sWwEsoByQq+H8JYz84EUebnaKHSwjjxoL/0Ko337qY0/FAT+QADwr/
	+UA6kHzVyY/AHaVVHedAuShuHRJ86ulr8smpK8JzEr4k+d7hRJ1coXMcipl2Xtyx8gPycGT+oZ0
	2wvUj6z7bn9HJD6xKcrrh2SgI6nsRvomrESm2QrCdbg3SMApD1UdaG0wmldMPif6X9UlEano40Z
	v0noAaCnSx6L5jjurvFqmFXQ0RT34toEdh6gMXVCUWteqk/RcbH7CnJ7aZ/iyq2mPjvhFDpcSm1
	ahT38F8+6UZeV+3XEcuHTfc42PWaVjZYQn2NeCwGbbvIh8QwggW4g/ypAwIGpJOghIZ8
X-Received: by 2002:a05:6a20:a107:b0:3de:b0cc:b0ed with SMTP id adf61e73a8af0-4014c94a7aemr46711848637.18.1796306152744;
        Thu, 03 Dec 2026 05:55:52 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:55:52 -0800 (PST)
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
Subject: [PATCH v11 02/10] riscv: add infrastructure for preemptible this_cpu operations
Date: Thu,  3 Dec 2026 21:53:20 +0800
Message-Id: <20261203135328.32990-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 03B7180002
X-Rspamd-Server: rspam12
X-Stat-Signature: 1aqzw9fkxrbqd4tshoxjgpif7sz9dn16
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796306153-165672
X-HE-Meta: U2FsdGVkX187o33cQZeFsRn8E1T6zAeB1GvE6hPtVANrFNd2a87/6yKzmCdhLUEQERO5DKnHvWeBG4Bt28yR+ZY0l1N05bto+5xF5iW+4VLnfOvvcEqBHp7HLFTBHjBfxprE2DwH5HJZpS236PRV6MJCGSrwOvzNUyuPz/FxW4OExLrfD6oT+oiJBUuKcohtJIP/tp+KOaYmfvv196tCWmr7OlY1p8dA1XoEhUbgaVda8IBKSyvoMpz6U8J99PZemDXoK+5sL/s1c1FPLD1tcVCO5G2BK9dj7BGuWAtqgy804twxLl8MvLQPzNSxG+Yix8xCjx5XhCsVhiB/BhEhLGDd+HotJve56hCeIlGRLZwMgyGVZdL6z7EbCqzWWNhibza/E0NhqBXrEgUIuh7kcxYnJLh8l504Axqr+nm4leqRMFp01fRgboSv0U9dgr4N8Zk7b1B5neq51G9m+t7g3+2pXVAXIyHjIm2DT57X1haBfkO+H8856Hglv+GvvybSQUu8tQhnN1N5FDn4TLXlq2yiUBbdNN6autC3InKqgBLju7U3pY1/nVA03vM0rifHSyesHcZbMWSdoNyqAbnsdqPL5gsyVeVcqs8gl5UN0GHac0AN4gR842vZUlI8J3qQwU26GayP++gMIEhE1M/ilOUN8eeciyjthyrjxybOCS8TOizydurP487Ku723SHu3ALyCCTEzd/ToRqnJI8XpvkscEl1mgPXn3E6kG4ib0hcnqs+RNwT3Hj0y0uoo3ervUyfT17Bo/WsiRt2doYDYVNyZZR3t3LWMgcpmBFMi2g2p9AynATc3NHDep1BhSHQXgaA5h+dgCIhUUg5HW3o3aeFc5iHW3Z5+hoeRsTtaSkdXzWEuF8MmoqWal8mZtJe2ZZHYJ0aB1MVMxQdV/n4tbe4MFGe+cXVhgbJve6ZTM5s1cT+wc6tFEIYq05Cds42TZ5pod3uQXHCkr2WW1Pu
 2ilaxIsd
 oQHu4XVrcwxj8eaWEHu0QagRMH9hCu4A3LA5jYBRxWqljqM9GwsmJNOcN+3C2KAs5dH4qYis9reeMvmnpgoeVr+DII6Jf14C/w6zmYNDMQodlm3oeX36IOGcbgMm+VOEAw4uyUuER5uTEuj5uRELohgyCKBtXPY0ewh2zH2c+fusgffzLX4fj1fOHzEYDKZM8THOvgJvCqVEX/w8Dpo7YQl4qEMoB9MKt9NRMTYkoLxPIJKDAsdgh+TwdH00KoiGxLXu869JwsZJbMBVTlc7lEgCA6iavwk9VPcf12zF/5EFenqhWAQtUE5DMU2lPUOzfbcxeFRoTPndtUQqW27LEKkRWifSQ+u1eJnchip6VNE2LlH+I6Ti3rFc7tLZ+iW9hUKFN+vDp+1GuQra1GVKmS0eU3UK0U4ZhGpVODyKzFHhJtCLz8ZZWy4+OsxP9WSdmmXL5M6X3hcAFc30EC1zrUvSmjDLHP64o3kUtN+EAVw6l0ONcCXs8Mm8QuJ8YXDmol0u7m8b3kdoydI3m4OeHh56A+RyTzqGm6YPvK0fGK28v6AW4qSbMcWU1WcdcmYr5GhlJlgBDWKrfgg8Zyxt8DfNwTkPIjCp/6ybEWibcf2oTcv5o3mML77+yduVdVKtydGeZpCOwV0DE/h173Hdx+JxRKItvQSCnGJk3Nx8wR00qmYnS3kocbwBggDqbhEThjcBmQxv5ZueFMrFphZQATboZNvbAtiMXajAvfR/aXWa8IF4=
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
 arch/riscv/include/asm/asm.h         | 19 ++++++++++++
 arch/riscv/include/asm/percpu.h      | 46 ++++++++++++++++++++++++++++
 arch/riscv/include/asm/ptrace.h      | 22 +++++++++++++
 arch/riscv/include/asm/thread_info.h |  1 +
 arch/riscv/kernel/Makefile           |  1 +
 arch/riscv/kernel/asm-offsets.c      |  2 ++
 arch/riscv/kernel/entry-common.c     | 30 ++++++++++++++++++
 arch/riscv/kernel/entry.S            | 10 ++++++
 arch/riscv/mm/extable.c              | 18 -----------
 9 files changed, 131 insertions(+), 18 deletions(-)
 create mode 100644 arch/riscv/kernel/entry-common.c

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index 06ac38f733b0a..57af10a936d9b 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -81,6 +81,25 @@
 
 /* Common assembly source macros */
 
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
+
 /*
  * NOP sequence
  */
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index faf9a75ec66d7..3cd60ef18815e 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -3,12 +3,58 @@
 #ifndef __ASM_PERCPU_H
 #define __ASM_PERCPU_H
 
+#include <linux/bits.h>
+#include <linux/stringify.h>
 #include <linux/thread_info.h>
 
+#include <asm/asm.h>
 #include <asm/current.h>
+#include <asm/gpr-num.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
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
+	"li %[" #off "], " __PCPU_GPRS_VALUE "\n"\
+	"sh %[" #off "], %[" #gprs "]\n"		\
+	REG_L " %[" #off "], %[" #pcpu_offset "]\n"\
+	"add %[" #addr "], %[" #pcp "], %[" #off "]\n"
+
+#define __PCPU_GPRS_END(gprs)						\
+	"sh zero, " gprs "\n"
+
 #include <asm-generic/percpu.h>
 
 #endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f7..355818c709b36 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -53,6 +53,8 @@ struct pt_regs {
 	unsigned long cause;
 	/* a0 value before the syscall */
 	unsigned long orig_a0;
+	/* Active preemptible per-CPU operation, if any. */
+	unsigned long pcpu_gprs;
 };
 
 #define PTRACE_SYSEMU			0x1f
@@ -145,6 +147,26 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
 	return *(unsigned long *)((unsigned long)regs + offset);
 }
 
+static __always_inline unsigned long
+regs_get_gpr(struct pt_regs *regs, unsigned int offset)
+{
+	if (unlikely(!offset || offset > MAX_REG_OFFSET))
+		return 0;
+
+	return *(unsigned long *)((unsigned long)regs + offset);
+}
+
+static __always_inline void regs_set_gpr(struct pt_regs *regs,
+					 unsigned int offset, unsigned long val)
+{
+	if (unlikely(!offset || offset > MAX_REG_OFFSET))
+		return;
+
+	*(unsigned long *)((unsigned long)regs + offset) = val;
+}
+
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
+
 /**
  * regs_get_kernel_argument() - get Nth function argument in kernel
  * @regs:       pt_regs of that context
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index f10ba62b61016..51c4076763c1b 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -63,6 +63,7 @@ struct thread_info {
 	long			user_sp;	/* User stack pointer */
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 	unsigned long		pcpu_offset;
+	unsigned short		pcpu_gprs;
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..bf786d5dd4de3 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -52,6 +52,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-y	+= entry-common.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index f4f7ee976cd94..38f246a691c60 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -39,6 +39,7 @@ void asm_offsets(void)
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
 	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -130,6 +131,7 @@ void asm_offsets(void)
 	OFFSET(PT_STATUS, pt_regs, status);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
+	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
 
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
index 628b85e3915a7..65298ac828959 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -198,6 +198,8 @@ SYM_CODE_START(handle_exception)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
 
+	pcpu_gprs_entry tp sp s0
+
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
 	 * occurs, the exception vector knows it came from the kernel
@@ -281,6 +283,14 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	move a0, sp
 	call riscv_v_context_nesting_end
 #endif
+	REG_L t0, PT_PCPU_GPRS(sp)
+	beqz t0, .Lpcpu_regs_restored
+	move a0, sp
+	call riscv_pcpu_regs_fixup
+	REG_L t0, PT_PCPU_GPRS(sp)
+.Lpcpu_regs_restored:
+	pcpu_gprs_exit tp t0
+
 	REG_L a0, PT_STATUS(sp)
 	restore_userssp s3, a0
 	/*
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

