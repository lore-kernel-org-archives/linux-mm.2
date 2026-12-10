Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55719606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hAHmaK2p;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lnIQm4zI
Received: by kanga.kvack.org (Postfix)
	id C439A6B085B; Thu, 10 Dec 2026 09:31:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF2EB6B085D; Thu, 10 Dec 2026 09:31:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABC0B6B085E; Thu, 10 Dec 2026 09:31:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2BAE96B085B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:31:19 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id AD4FCA077D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:18 +0000 (UTC)
X-FDA: 85528311036.06.33A2F8A
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf23.hostedemail.com (Postfix) with ESMTP id E99F4140018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:16 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=hAHmaK2p;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=lnIQm4zI;
	spf=pass (imf23.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913077;
	b=aNi/goIoOBJupcJ+MvIsDtK6bf8ljwfmmLk/vd4SAFANh2+2jJyFZ5sQmendEt2T8j8jK2
	Rr4T+jm2u50YDBdxq+2ZwgVP/HEEjyDhBOjZP4IBVqPHhktI56ivDKI+sY1/lsla0BlQfg
	gpmfeuEYYLbCCoMBXtjL62P8PTNPlF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QH2+8idx3uEBHfQ8G1UnH91cnENpY6qvXe1r5o+X5m8=;
	b=uKbRiL6LuAF6tRJ6ql2pkcfciGCVYFsC/gO76AswJY36wAOFoNXOuC3Aa9f/RRdvbLcDP+
	83GYkkszy6X8uznBYBExn8yZZChD8cWkgWXebsIYD23/BR42ytmO9r8j0rUqAz2vJzxzZv
	qqivcLXADCE2ki7pyQE1iQtrG9QI6EI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=hAHmaK2p;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=lnIQm4zI;
	spf=pass (imf23.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QH2+8idx3uEBHfQ8G1UnH91cnENpY6qvXe1r5o+X5m8=;
	b=hAHmaK2p3jsiEaAiDCKJtreVGUNM8X9n6l7nFkl5SjiyHT5MLw5qFTfcAxAKE9zqGgPCAE
	66761C8/vRhn8IsEYi1upm4+werX0vj2CjCyFVOngN1d18N99wQSjUyvpkcVE2x+ZVPc4W
	hd2NqBiS6ztCwCj9JI1C+ZJNoVaWIpavWV2HT5894U6kv+5NN5h+dSmm//EgOSi4KuLKSV
	E34WdrxIMfeUk8rF+v0iPlouh+yRNWQongAShrCz07eKT/W4f6YqskyFeEdvlTKFFUwy9g
	9BA0BWIcSl9JNnspULFQPvBGlhcUqFpIuVcOZpL4DoFt9UAKeH/HCY/gCgfVqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QH2+8idx3uEBHfQ8G1UnH91cnENpY6qvXe1r5o+X5m8=;
	b=lnIQm4zIhK38fUKUhWk4WPK21TTrWqrjRF7Dg6sN96ggMCA7H1JOo9ezAm38UYSdZueZM+
	ZJ1rLeqjZ+HCYfBg==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	Balbir Singh <balbirs@nvidia.com>,
	Peter Xu <peterx@redhat.com>
Subject: [PATCH v2 3/4] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Date: Thu, 10 Dec 2026 15:31:01 +0100
Message-ID: <0ace29016b9e64b2b1497f41bb52e7d4002bc419.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E99F4140018
X-Stat-Signature: kxobdhnd9c78zgpdgitxbrft7somz79i
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796913076-315041
X-HE-Meta: U2FsdGVkX1/p6U1f/bSS3BwfxliBzwHN1p+v8THuYk5PXmAbMAcsupod1dE+vTzeiSlIQXtGI0l0Aclx1Py9z/akCiUhJCCxvjk7peblysevaNOjZIhzMX3HX7W6JKiiSbhn7UozNW0vxvQzWw6mdQEuInMvHVnnVJur3om8gemjO6YP1mEcjQV45Ylt47j4PlvX/gwkKBLFdxz69qsV8+PJDlwiIQ0Ctq8VSPC9MImZa4MHa9ACWx9RL6xpSZ3qbUUqVbR8PnHHuEYbdmSB58Ry6a9qZoeGkHg0zHIfPM+Jf5YCTJYr0MtuxNhyxWyzbt7kbXqj2uHO7UJCzKNVjvwinKFW1Cgyb/gT2hp+8NuRsqtaWZh/hcTiI2J1aPrAp1w+yT2Xgu+gangmcMxE+BIDtvMyRVmNdFP9ygfxLuE9J2reY+9rqtu1wOb6Dp95L/vB/xIJbHKK0dRjV5OFklkWut5LuNrNE9HmolLkua5einh9TNQEM22L1PkKEAZSO73G0BB0VOgXXZXiri2WB0mqnDWHHie18Qdl41eVzRV/8LGGvaa9xMnkrISNoZuTL4ygR8RrR3TimkQiiWDKUxC8QTZwePFTlFb80ZZyHKBLzkjFbDRDIci5w47MNVAFefgTBVKBto7wVk27Zfd6J45RjSFrZSePUmy5jxSGcAoae/vijUhaHSOEO1Uzw/GlbO1lkLSVJWXsWNnOnyK35GwcVQGO6eMr5os4y+n1bnf2NuP/1meMznfx6gmCNGJOFB7tQEzq0u+C4YMFD02M8Fk2nPrO+Uzo4XIRE0LYdiBelbRaPEJFEinsstXEZaaKuKBxB4qZZmyh+CLIDwIy3JRS0FCvjz1dnZIjkiiaTlwgJthQJvRnAbcQ32flbhqOfqnCYQdeK7fUrl+l92hvpmSjBjC24wdRmbIwB+ww2gbl3isVpO3AiiMFyQahxbgMIvRrjrCyBLbI5eZNzp1
 cyh3RK5s
 pEaGEKjNdCrRCBd2dzqkUEh3lTZvnQvt1HDqP37cbSWS47yfAN04ZKOXrmuhgPwMetmqm+EYiuM7i0yiKExozMWeefJbeBYLFysumo3/EYCJa0vlr/mRleuvpWuJhXD8SLbP2FeQ+ZDrRHuwMOsc1f7HvKkrFl2Qvokd+H8p10AcFysky7cVYQNRhKL3rq6p9SZluBMZhoMckhTYxRBdgFHNHteh/fPZbESmAZAiY9Qg7j9QNOnQ8xM1ifyR7MUy2Q9tzZi5XsO9Bv4aZY2elSkfrk+sc6M5LjF+zv5YdkS/+qNefi2MpQ4hRNlFJChZsusdnaaZp1r5IEGOZk+K9GumemqqLb3O0dO/c7Z99xS9XQmaDOWnJhUbWjCjZTglsKemUA7YgeBOXW+2UlFz9iUpwZDyO11wfyciTYh0noknnOsNR/bng10hPjM5I1E+9H1osGFHm2StV8wXyh/g/Urqxc5Q2U7aC4i/KF2MVhTsERTDWfEHHcKbhH9UpjjPlwCkwfaW3odnwAg7VvP6r2/gEx9u2nlBjq8W+e7+orOa+p4KBG3XN+K+ahzJc6Q//2sHCZVC8wwPlUnT2ITveXO7wBe3XSBi1BGTYXEupHnDciJV4jP5cgsdwzdhUB75Rb1f/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PERF_COUNT_SW_PAGE_FAULTS is implemented by every architectures. This
complication is not necessary, as it can simply be done centrally in
mm_account_fault().

This slightly changes the event's semantic. For instance, before, it also
accounts for erroneous faults; now it only accounts successfully-resolved
faults. But it is unlikely that anyone cares about that. Before Peter Xu's
series [1] which made this event consistent across different architectures,
each arch implements this event slightly differently, and there was no
complaint.

Furthermore, it is confusing that PERF_COUNT_SW_PAGE_FAULTS_MAJ and
PERF_COUNT_SW_PAGE_FAULTS_MIN do not add up to PERF_COUNT_SW_PAGE_FAULTS.

Therefore, simplify by moving this event to mm_account_fault().

Link: https://lore.kernel.org/lkml/20200707225021.200906-1-peterx@redhat.co=
m/ [1]
Link: https://lore.kernel.org/lkml/20200707225021.200906-1-peterx@redhat.co=
m/
Acked-by: Balbir Singh <balbirs@nvidia.com>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Peter Xu <peterx@redhat.com>
---
v2:
  - correct comment
---
 arch/alpha/mm/fault.c      | 2 --
 arch/arc/mm/fault.c        | 2 --
 arch/arm/mm/fault.c        | 3 ---
 arch/arm64/mm/fault.c      | 3 ---
 arch/csky/mm/fault.c       | 3 ---
 arch/hexagon/mm/vm_fault.c | 2 --
 arch/loongarch/mm/fault.c  | 3 ---
 arch/m68k/mm/fault.c       | 2 --
 arch/microblaze/mm/fault.c | 3 ---
 arch/mips/mm/fault.c       | 2 --
 arch/nios2/mm/fault.c      | 3 ---
 arch/openrisc/mm/fault.c   | 3 ---
 arch/parisc/mm/fault.c     | 2 --
 arch/powerpc/mm/fault.c    | 3 ---
 arch/riscv/mm/fault.c      | 3 ---
 arch/s390/mm/fault.c       | 2 --
 arch/sh/mm/fault.c         | 3 ---
 arch/sparc/mm/fault_32.c   | 3 ---
 arch/sparc/mm/fault_64.c   | 3 ---
 arch/x86/mm/fault.c        | 3 ---
 arch/xtensa/mm/fault.c     | 3 ---
 mm/memory.c                | 6 +++---
 22 files changed, 3 insertions(+), 59 deletions(-)

diff --git a/arch/alpha/mm/fault.c b/arch/alpha/mm/fault.c
index 3dfeb854f196..c3a6798d527f 100644
--- a/arch/alpha/mm/fault.c
+++ b/arch/alpha/mm/fault.c
@@ -26,7 +26,6 @@
 #include <linux/interrupt.h>
 #include <linux/extable.h>
 #include <linux/uaccess.h>
-#include <linux/perf_event.h>
=20
 #include <asm/pal.h>
=20
@@ -158,7 +157,6 @@ do_page_fault(unsigned long address, unsigned long mmcs=
r,
 #endif
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/arc/mm/fault.c b/arch/arc/mm/fault.c
index 95119a5e7761..b92053b069e5 100644
--- a/arch/arc/mm/fault.c
+++ b/arch/arc/mm/fault.c
@@ -11,7 +11,6 @@
 #include <linux/ptrace.h>
 #include <linux/uaccess.h>
 #include <linux/kdebug.h>
-#include <linux/perf_event.h>
 #include <linux/mm_types.h>
 #include <asm/entry.h>
 #include <asm/mmu.h>
@@ -112,7 +111,6 @@ void do_page_fault(unsigned long address, struct pt_reg=
s *regs)
 	if (write)
 		flags |=3D FAULT_FLAG_WRITE;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index e5ded01033d5..169a39a6d9cb 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -17,7 +17,6 @@
 #include <linux/sched/debug.h>
 #include <linux/string_choices.h>
 #include <linux/highmem.h>
-#include <linux/perf_event.h>
 #include <linux/kfence.h>
=20
 #include <asm/system_misc.h>
@@ -383,8 +382,6 @@ do_page_fault(unsigned long addr, unsigned int fsr, str=
uct pt_regs *regs)
 					 mm, addr, fsr, regs);
 	}
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	/*
 	 * Privileged access aborts with CONFIG_CPU_TTBR0_PAN enabled are
 	 * routed via the translation fault mechanism. Check whether uaccess
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..56b0976d552d 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -24,7 +24,6 @@
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
 #include <linux/highmem.h>
-#include <linux/perf_event.h>
 #include <linux/pkeys.h>
 #include <linux/preempt.h>
 #include <linux/hugetlb.h>
@@ -684,8 +683,6 @@ static int __kprobes do_page_fault(unsigned long far, u=
nsigned long esr,
 		return 0;
 	}
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	if (!(mm_flags & FAULT_FLAG_USER))
 		goto lock_mmap;
=20
diff --git a/arch/csky/mm/fault.c b/arch/csky/mm/fault.c
index 7ff401108985..9eaa64be1734 100644
--- a/arch/csky/mm/fault.c
+++ b/arch/csky/mm/fault.c
@@ -4,7 +4,6 @@
 #include <linux/extable.h>
 #include <linux/kprobes.h>
 #include <linux/mmu_context.h>
-#include <linux/perf_event.h>
=20
 int fixup_exception(struct pt_regs *regs)
 {
@@ -232,8 +231,6 @@ asmlinkage void do_page_fault(struct pt_regs *regs)
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	if (is_write(regs))
 		flags |=3D FAULT_FLAG_WRITE;
 retry:
diff --git a/arch/hexagon/mm/vm_fault.c b/arch/hexagon/mm/vm_fault.c
index 3771fb453898..a62a00dc6240 100644
--- a/arch/hexagon/mm/vm_fault.c
+++ b/arch/hexagon/mm/vm_fault.c
@@ -19,7 +19,6 @@
 #include <linux/signal.h>
 #include <linux/extable.h>
 #include <linux/hardirq.h>
-#include <linux/perf_event.h>
=20
 /*
  * Decode of hardware exception sends us to one of several
@@ -56,7 +55,6 @@ static void do_page_fault(unsigned long address, long cau=
se, struct pt_regs *reg
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (unlikely(!vma))
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..8a30179051c8 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -20,7 +20,6 @@
 #include <linux/mm.h>
 #include <linux/smp.h>
 #include <linux/kdebug.h>
-#include <linux/perf_event.h>
 #include <linux/uaccess.h>
 #include <linux/kfence.h>
=20
@@ -214,8 +213,6 @@ static void __kprobes __do_page_fault(struct pt_regs *r=
egs,
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	if (!(flags & FAULT_FLAG_USER))
 		goto lock_mmap;
=20
diff --git a/arch/m68k/mm/fault.c b/arch/m68k/mm/fault.c
index fa3c5f38d989..1a76085371dc 100644
--- a/arch/m68k/mm/fault.c
+++ b/arch/m68k/mm/fault.c
@@ -12,7 +12,6 @@
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/uaccess.h>
-#include <linux/perf_event.h>
=20
 #include <asm/setup.h>
 #include <asm/traps.h>
@@ -88,7 +87,6 @@ int do_page_fault(struct pt_regs *regs, unsigned long add=
ress,
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	mmap_read_lock(mm);
=20
diff --git a/arch/microblaze/mm/fault.c b/arch/microblaze/mm/fault.c
index d3c3c33b73a6..8da8e2cf0bcd 100644
--- a/arch/microblaze/mm/fault.c
+++ b/arch/microblaze/mm/fault.c
@@ -28,7 +28,6 @@
 #include <linux/mman.h>
 #include <linux/mm.h>
 #include <linux/interrupt.h>
-#include <linux/perf_event.h>
=20
 #include <asm/page.h>
 #include <asm/mmu.h>
@@ -122,8 +121,6 @@ void do_page_fault(struct pt_regs *regs, unsigned long =
address,
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/* When running in the kernel we expect faults to occur only to
 	 * addresses in user space.  All other faults represent errors in the
 	 * kernel and should generate an OOPS.  Unfortunately, in the case of an
diff --git a/arch/mips/mm/fault.c b/arch/mips/mm/fault.c
index 37fedeaca2e9..9bee15a8d22e 100644
--- a/arch/mips/mm/fault.c
+++ b/arch/mips/mm/fault.c
@@ -19,7 +19,6 @@
 #include <linux/mm.h>
 #include <linux/smp.h>
 #include <linux/kprobes.h>
-#include <linux/perf_event.h>
 #include <linux/uaccess.h>
=20
 #include <asm/branch.h>
@@ -98,7 +97,6 @@ static void __do_page_fault(struct pt_regs *regs, unsigne=
d long write,
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/nios2/mm/fault.c b/arch/nios2/mm/fault.c
index e3fa9c15181d..64f2e7191155 100644
--- a/arch/nios2/mm/fault.c
+++ b/arch/nios2/mm/fault.c
@@ -24,7 +24,6 @@
 #include <linux/mm.h>
 #include <linux/extable.h>
 #include <linux/uaccess.h>
-#include <linux/perf_event.h>
=20
 #include <asm/mmu_context.h>
 #include <asm/traps.h>
@@ -84,8 +83,6 @@ asmlinkage void do_page_fault(struct pt_regs *regs, unsig=
ned long cause,
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/openrisc/mm/fault.c b/arch/openrisc/mm/fault.c
index 29e232d78d82..c701819f6f70 100644
--- a/arch/openrisc/mm/fault.c
+++ b/arch/openrisc/mm/fault.c
@@ -15,7 +15,6 @@
 #include <linux/interrupt.h>
 #include <linux/extable.h>
 #include <linux/sched/signal.h>
-#include <linux/perf_event.h>
=20
 #include <linux/uaccess.h>
 #include <asm/bug.h>
@@ -104,8 +103,6 @@ asmlinkage void do_page_fault(struct pt_regs *regs, uns=
igned long address,
 	if (in_interrupt() || !mm)
 		goto no_context;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	mmap_read_lock(mm);
 	vma =3D find_vma(mm, address);
diff --git a/arch/parisc/mm/fault.c b/arch/parisc/mm/fault.c
index f1785640b049..dac364e58e0e 100644
--- a/arch/parisc/mm/fault.c
+++ b/arch/parisc/mm/fault.c
@@ -18,7 +18,6 @@
 #include <linux/extable.h>
 #include <linux/uaccess.h>
 #include <linux/hugetlb.h>
-#include <linux/perf_event.h>
=20
 #include <asm/traps.h>
=20
@@ -289,7 +288,6 @@ void do_page_fault(struct pt_regs *regs, unsigned long =
code,
 	acc_type =3D parisc_acctyp(code, regs->iir);
 	if (acc_type & VM_WRITE)
 		flags |=3D FAULT_FLAG_WRITE;
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 retry:
 	mmap_read_lock(mm);
 	vma =3D find_vma_prev(mm, address, &prev_vma);
diff --git a/arch/powerpc/mm/fault.c b/arch/powerpc/mm/fault.c
index 806c74e0d5ab..df659d958df7 100644
--- a/arch/powerpc/mm/fault.c
+++ b/arch/powerpc/mm/fault.c
@@ -28,7 +28,6 @@
 #include <linux/extable.h>
 #include <linux/kprobes.h>
 #include <linux/kdebug.h>
-#include <linux/perf_event.h>
 #include <linux/ratelimit.h>
 #include <linux/context_tracking.h>
 #include <linux/hugetlb.h>
@@ -470,8 +469,6 @@ static int ___do_page_fault(struct pt_regs *regs, unsig=
ned long address,
=20
 	interrupt_cond_local_irq_enable(regs);
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/*
 	 * We want to do this outside mmap_lock, because reading code around nip
 	 * can result in fault, which will cause a deadlock when called with
diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..83fc2e93ca48 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -10,7 +10,6 @@
 #include <linux/mm.h>
 #include <linux/kernel.h>
 #include <linux/interrupt.h>
-#include <linux/perf_event.h>
 #include <linux/signal.h>
 #include <linux/uaccess.h>
 #include <linux/kprobes.h>
@@ -338,8 +337,6 @@ void handle_page_fault(struct pt_regs *regs)
 		die_kernel_fault("access to user memory without uaccess routines", addr,=
 regs);
 	}
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
-
 	if (cause =3D=3D EXC_STORE_PAGE_FAULT)
 		flags |=3D FAULT_FLAG_WRITE;
 	else if (cause =3D=3D EXC_INST_PAGE_FAULT)
diff --git a/arch/s390/mm/fault.c b/arch/s390/mm/fault.c
index 46d828926009..522c54f33165 100644
--- a/arch/s390/mm/fault.c
+++ b/arch/s390/mm/fault.c
@@ -12,7 +12,6 @@
 #include <linux/kernel_stat.h>
 #include <linux/mmu_context.h>
 #include <linux/cpufeature.h>
-#include <linux/perf_event.h>
 #include <linux/signal.h>
 #include <linux/sched.h>
 #include <linux/sched/debug.h>
@@ -284,7 +283,6 @@ static void do_exception(struct pt_regs *regs, int acce=
ss)
 	is_write =3D fault_is_write(regs);
 	if (is_kernel_fault(regs) || faulthandler_disabled() || !mm)
 		return handle_fault_error_nolock(regs, 0);
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
 	flags =3D FAULT_FLAG_DEFAULT;
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
diff --git a/arch/sh/mm/fault.c b/arch/sh/mm/fault.c
index 06e6b4952924..0bc39089fa87 100644
--- a/arch/sh/mm/fault.c
+++ b/arch/sh/mm/fault.c
@@ -16,7 +16,6 @@
 #include <linux/sched/signal.h>
 #include <linux/hardirq.h>
 #include <linux/kprobes.h>
-#include <linux/perf_event.h>
 #include <linux/kdebug.h>
 #include <linux/uaccess.h>
 #include <asm/io_trapped.h>
@@ -427,8 +426,6 @@ asmlinkage void __kprobes do_page_fault(struct pt_regs =
*regs,
 	if ((regs->sr & SR_IMASK) !=3D SR_IMASK)
 		local_irq_enable();
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/*
 	 * If we're in an interrupt, have no user context or are running
 	 * with pagefaults disabled then we must not take the fault:
diff --git a/arch/sparc/mm/fault_32.c b/arch/sparc/mm/fault_32.c
index 86a831ebd8c8..137c3b401323 100644
--- a/arch/sparc/mm/fault_32.c
+++ b/arch/sparc/mm/fault_32.c
@@ -19,7 +19,6 @@
 #include <linux/signal.h>
 #include <linux/mm.h>
 #include <linux/smp.h>
-#include <linux/perf_event.h>
 #include <linux/interrupt.h>
 #include <linux/kdebug.h>
 #include <linux/uaccess.h>
@@ -146,8 +145,6 @@ asmlinkage void do_sparc_fault(struct pt_regs *regs, in=
t text_fault, int write,
 	if (!from_user && address >=3D PAGE_OFFSET)
 		goto no_context;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/arch/sparc/mm/fault_64.c b/arch/sparc/mm/fault_64.c
index e326caf708c6..3825daa98a98 100644
--- a/arch/sparc/mm/fault_64.c
+++ b/arch/sparc/mm/fault_64.c
@@ -18,7 +18,6 @@
 #include <linux/mm.h>
 #include <linux/extable.h>
 #include <linux/init.h>
-#include <linux/perf_event.h>
 #include <linux/interrupt.h>
 #include <linux/kprobes.h>
 #include <linux/kdebug.h>
@@ -319,8 +318,6 @@ asmlinkage void __kprobes do_sparc64_fault(struct pt_re=
gs *regs)
 	if (faulthandler_disabled() || !mm)
 		goto intr_or_no_mm;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	if (!mmap_read_trylock(mm)) {
 		if ((regs->tstate & TSTATE_PRIV) &&
 		    !search_exception_tables(regs->tpc)) {
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index aa88370ce739..6e769477bf4d 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -12,7 +12,6 @@
 #include <linux/kfence.h>		/* kfence_handle_page_fault	*/
 #include <linux/kprobes.h>		/* NOKPROBE_SYMBOL, ...		*/
 #include <linux/mmiotrace.h>		/* kmmio_handler, ...		*/
-#include <linux/perf_event.h>		/* perf_sw_event		*/
 #include <linux/hugetlb.h>		/* hstate_index_to_shift	*/
 #include <linux/context_tracking.h>	/* exception_enter(), ...	*/
 #include <linux/uaccess.h>		/* faulthandler_disabled()	*/
@@ -1287,8 +1286,6 @@ void do_user_addr_fault(struct pt_regs *regs,
=20
 	local_irq_enable();
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 	/*
 	 * Read-only permissions can not be expressed in shadow stack PTEs.
 	 * Treat all shadow stack accesses as WRITE faults. This ensures
diff --git a/arch/xtensa/mm/fault.c b/arch/xtensa/mm/fault.c
index 16e11b6f6f78..9cce8611e120 100644
--- a/arch/xtensa/mm/fault.c
+++ b/arch/xtensa/mm/fault.c
@@ -15,7 +15,6 @@
 #include <linux/mm.h>
 #include <linux/extable.h>
 #include <linux/hardirq.h>
-#include <linux/perf_event.h>
 #include <linux/uaccess.h>
 #include <asm/mmu_context.h>
 #include <asm/cacheflush.h>
@@ -128,8 +127,6 @@ void do_page_fault(struct pt_regs *regs)
 	if (user_mode(regs))
 		flags |=3D FAULT_FLAG_USER;
=20
-	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
-
 retry:
 	vma =3D lock_mm_and_find_vma(mm, address, regs);
 	if (!vma)
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..381cf1978d11 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6855,9 +6855,7 @@ static vm_fault_t __handle_mm_fault(struct vm_area_st=
ruct *vma,
  * @ret: the fault retcode.
  *
  * This will take care of most of the page fault accounting.  Meanwhile, it
- * will also include the PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] perf counter
- * updates.  However, note that the handling of PERF_COUNT_SW_PAGE_FAULTS =
should
- * still be in per-arch page fault handlers at the entry of page fault.
+ * will also include the PERF_COUNT_SW_PAGE_FAULTS* perf counter updates.
  */
 static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *=
regs,
 				    unsigned long address, unsigned int flags,
@@ -6906,6 +6904,8 @@ static inline void mm_account_fault(struct mm_struct =
*mm, struct pt_regs *regs,
 	if (!regs)
 		return;
=20
+	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
+
 	if (major)
 		perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS_MAJ, 1, regs, address);
 	else
--=20
2.47.3


