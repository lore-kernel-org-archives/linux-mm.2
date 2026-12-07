Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A6DE606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uyPmrFBK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u3bNx2K1
Received: by kanga.kvack.org (Postfix)
	id 8D98B6B05BA; Mon,  7 Dec 2026 05:01:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 889BB6B05BB; Mon,  7 Dec 2026 05:01:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7510F6B05BC; Mon,  7 Dec 2026 05:01:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4244F6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:01:16 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 874AE120955
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:01:16 +0000 (UTC)
X-FDA: 85516744152.20.D06DE6E
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf16.hostedemail.com (Postfix) with ESMTP id D8EA0180017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:01:14 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=uyPmrFBK;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=u3bNx2K1;
	spf=pass (imf16.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796637675;
	b=zXBQwRBtog+l2k+r7eFwtcMT7UiEBqetQUVHEBIU1chqOgZOVVvqSOiELKpl7l1yj0Cj99
	k0uBjIKxO71f+DXZhQT1u+lJ8IjM0ytRQ1nMh9uYfnIYQ2n122cdAIOzjAhNPv2ebEgme4
	92Gyf/EAabnYEaR34IhFfK/KMNEqdkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796637675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=r0BuOsKNoI5GAcMcRe0vAynmqxGaGI3kL0YydcFoy+RsQS6ZI+TwWnduzI3dMdxfLwUDQa
	xgjPJIvW4yD1PZWt07PEfQ9iZVk9Q1fy4t10HWelWF+XmhMEDEWAaQUZdEJUJzxa46UaYW
	eufyBzGWPQP+YkQxLJ95MmY60DVmKwQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=uyPmrFBK;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=u3bNx2K1;
	spf=pass (imf16.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=uyPmrFBKoOIaApve7Ys4gpwrjnsirEWyNUeIBoWQl5l2+681mGkQKQzjq1moebmrlq1rT8
	obAOpFCYpFI5fuxiIdtSbtRz2Yuhomcz3Bg6AuPDWS2o79jWDBTjGC1IqpRpuOzvX2GtI9
	Va66sWrboFsKwbr7iwDrEfB/seZ/T+ZL+dSw8wIV83QeAnx6LroYQKMsRSZoFJ1IK+/jgN
	Gw0ig8u6N/3dae5CiC+nxcNH1n2M2gFAQnRJfuW4fWMAPmb7Y2s1a9yX5cvmKeCli7Dhk1
	p6u8ZA1bhegUPvTLu65LtS1WrqBoVDodsKfd0UICwz9949L9TRBaj6IYebvDAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=u3bNx2K13BXDrXwA+WF/40gx6pO/27r/YIer97QSlbZoTkHyDuRGp7tDPBD2PqZj3GGG6M
	8A42Jem3kG+PXPCw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH 2/2] mm: Generalize page fault trace points
Date: Mon,  7 Dec 2026 11:01:00 +0100
Message-ID: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
In-Reply-To: <cover.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D8EA0180017
X-Stat-Signature: p44n4zbysxduxze54zmgzfwt8dyyhwec
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796637674-454151
X-HE-Meta: U2FsdGVkX1+lkTCABpMJ9xOJXmp1682yH7lOmBYT+zs3gsKerQh4vgF0d/Y6PuVN5oK9ScZLMY9RuwOJR3uOYgPmYBwIUGAuNmz8XQvxL3bE/3togpRBhqo1LBE1YF04N5qw2Rq5RlIaKEFivdz5jfHLkCzf2FHzP4Fv8fz748zFNmp4WOqE+cxGtDUiZ/FQZ7xFthaZTZrMxsvT3baGwyd9uE8unw6ZrPXR7T8X9Vd7H1f7NL08vknWLz/pvtf1M0qqTM2bTcgYMfj+wOfgUykGnu8XpMshihaEC6nN04R3Vq0QjpH4UmNXIFDMP4od7qAiXu7AUUTRs2oWW9rslrO1DAUqSb98tTEzKLZ+vCHvztZaa+uCBuXFPHegRRvfm9k/V83WtX6PPQpl+xfAGy2r/1CHQaTyeisjXLuPBOcyem0hhz90I1ZdRx5HD4TjOzElF26w2DIYDu4XyxLzk+bSUnhjRuXi3kgb3kADt2TnIKWmvPIxNM9gP+hPL+AhUoo9rWyFZW9rhxVvrqzX3ISotPvLB4XP3z0lTZXH8CFKcDtk3FO+uybQQ5aizqHQ20rmfL4pY5LDCxT/Nz/hHjGnUxjmDfKYDWpJB2Dt6Bg2NRbGvt5yV2+rvgky0MVup17urb5UbcoQQQPi/EgsVAMi+I+3IKsP0HvHUxxW4Z7b1C+t2eUL/70m79vm8jdaJ+VLHa5R1LcszOGodIAV7AFali9drp3SkX2Gh9ZKmKpYp1aG0WzUTDQiTWyEOUApfh39/4cK+TY96HqR+D4h0HtQIaMO/f0byoq1N/23cmUKpVcpGhc6i7VQ9E5j+F1AKYml6AEQhsSA8/Tjb3CYNaCVTIXblFoxSRcOz12QKLUEfRDhLUcPhLnby9Htb0r1Pph+GiUV0bThsqCLv19aQk3+o2ZhrGXNcCi+0JXrljRyjvCmh3PPSXkmTD0zS9JVB7IUvFBBMJiOLnnfJjV
 fhS9ziGo
 dX+R6yXtVxUH5/jZG5+9gEikkDtMmjGoM8D7duSosB6SifWUaIOfWt2mhkpD7eeyH5nDAu7KwAIKSUNmjnZE7faDoaAqUJ0EDmGsUaA1YYHe6sNGxa237ipb8AJlIDHomdkcsuSoLBZ1eX3WbrE9VBk4cLvfpQmHrYkevlopodfSbWJJuo7UqmjMyvbBIhRJEuuskqm16lX7a5/2lyagQ5uDFXOuWyfLJNkiEPcFM3L4hhXTPvT5+Bo7sfi877BY+FldhyKC/yRkQeaZYs7NxfbfdsV5stuAvABCpn6klsiBOyEZIGQpZwB1pZ9OF5kXvCMQlkYvcbnLJw4ukpVqNKUe8JFvf7HsKLSymdny8zPiNiyoQndioRv/IGpXk0mIz2BmPBkdZfkvY2F378s3BsUaPTA==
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

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/
Signed-off-by: Nam Cao <namcao@linutronix.de>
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
index 2ea57d557f06..1afb5a1f87d1 100644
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
@@ -6902,6 +6906,11 @@ static inline void mm_account_fault(struct mm_struct=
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


