Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B925606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2Wt0rxxL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OIVFJaJC
Received: by kanga.kvack.org (Postfix)
	id 69DAD6B085D; Thu, 10 Dec 2026 09:31:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64E3F6B0860; Thu, 10 Dec 2026 09:31:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F4EB6B085D; Thu, 10 Dec 2026 09:31:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23B6D6B085D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:31:22 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 69736A7CED
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:21 +0000 (UTC)
X-FDA: 85528311162.28.72B1456
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf19.hostedemail.com (Postfix) with ESMTP id A06571A001F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:19 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=2Wt0rxxL;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=OIVFJaJC;
	spf=pass (imf19.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913079;
	b=SqxwICitPRwpwaY5g+3Rl+9w1LfuGW3ZI0JUrpatWKVadSpB5hH5GCCZi9F6Y7y3bngdvG
	9DtAWCIvow86/+ydQW+HyhNv0Yr14twGm98rvNiRuSQgTcqA9N9zHew77Xe9cCIFR48XA9
	XcUogZGH3KOn4fvvFjKmqHnxnKaq/m8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913079;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AFF4Vub4foKA2Ok6mbbs6ireIvwuU8kw2DSXPyGrMeI=;
	b=s0RZ0jsRwcmBPS23ZOEHPeEifrzobG1zQFq9ndVvkZ1x9y0jcMI2ZbzM5/v+i2Px3DS1Vs
	zRafr/jkyUaIRJhMJ4ZwXYf1LVoBnCgQ036nchIiFnE/P6/halLDnYC9hFpqa67mTSQmHE
	7fkUguLW3Ue02N/zamrs8UWGII09YIU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=2Wt0rxxL;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=OIVFJaJC;
	spf=pass (imf19.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AFF4Vub4foKA2Ok6mbbs6ireIvwuU8kw2DSXPyGrMeI=;
	b=2Wt0rxxLV+I0k8hYPi4tcBmqOcmwRrffRxNgJi4+j2hwoLYGLexStyn9fFwiablVLeVnIz
	mxAluvrP6eXqN+5SWv7z1jy0VtsGj5tMFnU2bsc8RNICwg/Hd1FoI9RtbABciCZKulcL/d
	n3fWarsvUJR9mHFuhMKSV8xDfLpTtZhl+0X5XO1PUSbHqzPoHIT4Bv7gqyXWb/dAHC044W
	PNXY/ERCjwIC0JmvioViA7Tbayr8JP2aRkJaclCkJgXOaDEF0Zh8j1xHutZTq8y7VHJDe5
	2aAYo754gPWZFB+EXox7hK4kxI1Mm2xQdWgUWNzHaX6PYXzZ2HhWoB2cjIjycQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AFF4Vub4foKA2Ok6mbbs6ireIvwuU8kw2DSXPyGrMeI=;
	b=OIVFJaJCXO5lM9s3W92B3VF8tPpvUqHQm4ZcKwFTk4gw4nAlEt2pPbHpNnY8nW+pkVBKpo
	sT3iXdGtcMt851BA==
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
	Balbir Singh <balbirs@nvidia.com>
Subject: [PATCH v2 4/4] mm: Generalize page fault trace points
Date: Thu, 10 Dec 2026 15:31:02 +0100
Message-ID: <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A06571A001F
X-Rspam-User:
X-Stat-Signature: g6k3i89895itcizsqswxgupgrjckhqy9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796913079-992716
X-HE-Meta: U2FsdGVkX1+YeZOCHe5aeNSkHWXmNiD9fI2hVHH9NFC8eNgxsw1O89+SGIW7TvWvNnEUWeHo34fMcirxCi/W8NFCpukj+DzrcshbCfBGuHI3bhzv9AxsGwYMfJJD2zqTvIzzll5AdlH7cHtRoWOtDjml6sjr1kJ9phN0KtICuYmlITUliYzaCOOQ8hHyMlgJ4c5KaNFCLdlWW2qSaEtIDu53CFff2vaoFtFAluma17sCPMa0bvknOCOFV02EJ8sWGuk51KqeZmOGUmIcLnaYkXWK5/hnFSHzA4oHUJPp5pL2D5ueGr20G3yciBFQdVy+UFZDRa3iUIpj+xwYCJ2YKVtiPNAYP4dNyJ183AGboYhR/eR0AkWoZyHq1WqE5ZCYk7ONmryNbA4KvVmm/VRO+0qEqScLlsleUATwJB3gNSYmm5TMC+HKejrdk031ozzPKKeLrRdLz//77QYO+3GBMzc4+47IP6OZhpZewGQol6xTW85P5fXsFh5fFpBLECy/GH4WBBb2S0OCR28TV177Du9dg13+8zDFhZky26/RiU0sgEr0EeU3Viiz4b0nTjoYLcU0pkzRWZDcrCBGmaMJBgoMdBogYNrWRe+YzE5I4SEFwC8v5KaYpe4CHOLvkd4cf8y7MTp1QIIzHqWS5HS/Y/msK0SajRcScI8QOHOPxHrp0lTohmYuw1YX08wqVplTLfW2Dwfjeb2DYtPUqdvSsRyW/OQw9bVYrj+6lHuCFNZ11K9Tf2BAQUjYGDiNCISxkm5fqpao9fFGNnFU8G8H1L6MKxC3kAM7+5TqOKnKQdvgBy6dwamCnu2k2doQhqZOSNSAbmLuOvnEpiy/S1t5IpXR007f/VdS7XK4DFwjZCvyGD7Az+N3VgEPMCHPOBC11kIJgHq899r7fYB5pKT7JVjkOHMgU4UjsuvEymF+d/XD/i9le6lb//4dPULl3OEMeO78wzxj3FU7Dn2voFy
 rn7PDU0K
 lF6kMhpETfHRrG4s7Huj+zma2/Er5tgt2I3RFKxPL3SvsZ+GKlCVETByAATd2TcL3pmoMCyxMA4mOuLVtYVAzK4eJ3xeHtidgiJg1yhx2Xh+bWoZxks5a1a/AC3rWguC6/ygnCk100lG3saiMZqTfK+y3wqaJ+3NInC4wlq4DDtrSilqoW3tXBtS5eP3ZliVAeauOM/fDCav3yyY8vNhtv/S/O0x2c5VpOtinpR59MA9d/OF2JpE4wceIHDwsnXBLfqHzTNQVIWdgvSH24jQnZjFAsWRgr/HNVzmB1/sz1XseNcl1lYDiyWz3ATkrPs1jxnE5uAiRutrSEHHkm0nDP2d9IDRAlQ4oJz2tnidjHh2jb5B0hqKsQf45egaQ3mkunZQeIBz/mzu+wLJR4eFyMahqUDKzNE5FrZVXksCdJVYc+Ys85r33ebwnjZaY+h+f/U0SRgidixuvh2gZ9CKA/G1uedFzGX0RMxBw5x4IFGyub9aH9o89seF/dSps2tmtt8SEQXjjNba69tySNZcEivv/gRxtw/dYqE6r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The page fault trace points are only implemented for x86 and riscv.
However, there is some interest in adding this for arm64 as well.

Instead of repeating the same code for each architectures, move these trace
points into mm_account_fault() and make them available for all
architectures.

This slightly changes the tracepoints' semantic. For instance, before, the
tracepoints are also triggered on erroneous faults; now they are only
triggered for successfully-resolved faults. But it is unlikely that anyone
cares about that.

This also changes the tracepoints' "error_code" argument from the
architecture-specific error codes into the generic fault flags, which
should still capture all the interesting information.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/
Acked-by: Balbir Singh <balbirs@nvidia.com>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
v2: add extra info in commit description
---
 arch/riscv/mm/fault.c |  8 --------
 arch/x86/mm/fault.c   | 15 ---------------
 mm/memory.c           |  9 +++++++++
 3 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 83fc2e93ca48..aac99d23e86e 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -19,9 +19,6 @@
 #include <asm/ptrace.h>
 #include <asm/tlbflush.h>
=20
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 #include "../kernel/head.h"
=20
 static void show_pte(unsigned long addr)
@@ -293,11 +290,6 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
=20
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index 6e769477bf4d..a6cda486ee15 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -36,9 +36,6 @@
 #include <asm/fred.h>
 #include <asm/sev.h>			/* snp_dump_hva_rmpentry()	*/
=20
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 /*
  * Returns 0 if mmiotrace is disabled, or if the fault is not
  * handled by mmiotrace:
@@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 }
 NOKPROBE_SYMBOL(do_user_addr_fault);
=20
-static __always_inline void
-trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
-			 unsigned long address)
-{
-	if (user_mode(regs))
-		trace_page_fault_user(address, regs, error_code);
-	else
-		trace_page_fault_kernel(address, regs, error_code);
-}
-
 static __always_inline void
 handle_page_fault(struct pt_regs *regs, unsigned long error_code,
 			      unsigned long address)
 {
-	trace_page_fault_entries(regs, error_code, address);
-
 	if (unlikely(kmmio_fault(regs, address)))
 		return;
=20
diff --git a/mm/memory.c b/mm/memory.c
index 381cf1978d11..4a6a82ac38de 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -81,6 +81,10 @@
=20
 #include <trace/events/kmem.h>
=20
+#define CREATE_TRACE_POINTS
+#include <trace/events/exceptions.h>
+#undef CREATE_TRACE_POINTS
+
 #include <asm/io.h>
 #include <asm/mmu_context.h>
 #include <asm/tlb.h>
@@ -6904,6 +6908,11 @@ static inline void mm_account_fault(struct mm_struct=
 *mm, struct pt_regs *regs,
 	if (!regs)
 		return;
=20
+	if (user_mode(regs))
+		trace_page_fault_user(address, regs, flags);
+	else
+		trace_page_fault_kernel(address, regs, flags);
+
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
=20
 	if (major)
--=20
2.47.3


