Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11088606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MLIkp+7f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zwBowv4T
Received: by kanga.kvack.org (Postfix)
	id 0F1E36B05B1; Mon, 14 Dec 2026 13:51:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A2BA6B05B6; Mon, 14 Dec 2026 13:51:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF9736B05B8; Mon, 14 Dec 2026 13:51:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B6A416B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:51:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 72C881604D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:51:11 +0000 (UTC)
X-FDA: 85543481142.02.9F104C0
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf17.hostedemail.com (Postfix) with ESMTP id C59174000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:51:09 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=MLIkp+7f;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=zwBowv4T;
	spf=pass (imf17.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274270;
	b=EGeOD+If3THJ8j9MaUc2IFO0X1XMr+WKpDS1u3Y2gTLrCaDKKRdqrnhJ78/mFBI5T5RyD4
	eUaNOiHUouX0oc6/cAySwX12T+x/UxDKBXOX9QwLGcdLRQnwtBbo2PW59XbXBUGO6h0sMU
	EDX1rMz1f5E2FM5qVYdMFbojf1grqg0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274270;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Mg/5WofBIGT2WF2SZqSRFolmbXULBb6gh6VfJZKoDs=;
	b=Cx7V+SiweKn4XwSUa2IGDp7r4SYSo5feG5ktRTEkoPcS8vPNjaKmftWuMZ0tLZUv9Cg6xt
	7OAfXZw+gsF5XBr+S+ObTQkgTRGXO3zMO7mLVuJWm1Hns8T5XMPLpB6gz7CObBtHNbnamB
	YzJKZodyhSWt+2IT6nC0ZtKsSjLOBiE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=MLIkp+7f;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=zwBowv4T;
	spf=pass (imf17.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797274267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5Mg/5WofBIGT2WF2SZqSRFolmbXULBb6gh6VfJZKoDs=;
	b=MLIkp+7fyQCq9GGFo+JR2jnibOUojxZSKxLZGzkAC1aFNNm6PsF52fAwMI9GydLNZEAzEa
	iF1A4VbvFKUqXGR0KHFOrW09bgNT5vkv/ZnxbNwwprPkgTeIyh53A29rX4vsA2GpdGUcKt
	wrRwevekl/aTm3XkYG4nhSDOYHfpyvBYxdr/VN49r2pWpH8Ghf8BdogqdCuOa0N2zs+1qf
	4RUxR/u5TpSBqqpRHLtagBJmGKlJGz326HUyUp3biISyTsI+SUSciNYVApPLfl1vrmlOaF
	3M+ho6u2Rjv3dtD1Ah3yBdioCvB+GNX5vZOu/FTPGLBzQ/DZ2yLlt42dkfIUVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797274267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5Mg/5WofBIGT2WF2SZqSRFolmbXULBb6gh6VfJZKoDs=;
	b=zwBowv4TYxcF3y2qrv6SlDtj0CiV+GQy5LT57duE6Vapo58JCxTF8Gv8YNtY4P9CKF/B2/
	Efyl4AX4pmgSTKAA==
To: sashiko-reviews@lists.linux.dev, Steven Rostedt <rostedt@goodmis.org>,
 Masami
 Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Mark
 Rutland <mark.rutland@arm.com>, Alexander Shishkin
 <alexander.shishkin@linux.intel.com>, Jiri
 Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, James
 Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, David
 Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil
 Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Andrew
 Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Justinien
 Bouron <jbouron@amazon.com>, Balbir Singh <balbirs@nvidia.com>
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
In-Reply-To: <sashiko-outbox-263691@kernel.org>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
 <sashiko-outbox-263691@kernel.org>
Date: Mon, 14 Dec 2026 19:51:05 +0100
Message-ID: <87ld5rvgpy.fsf@yellow.woof>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C59174000B
X-Rspam-User:
X-Stat-Signature: 8tbznpuquymxb4jf4k8gsx9bmhwfhzae
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797274269-213747
X-HE-Meta: U2FsdGVkX1+aL790UErJXc34lQzrAUkrTBlUItOv8fVD32ZOSYQGNVoU+dpE1fXJnrDND1PweQLV9542K8oPNYtulQIR0FJR6mwT+7bNnf94+BDtcpBLGyzsJ11MwrynwJ3Hd2uI8qje09j3zaEoByLDU5k/J3Knx1O5POogp1nRj0PKhpxdqiiGVS4dlqhvvpelknNFFbDTdIWprxhg4VUi+mXisOdapP+R0ROXLy233lhhTv8zL2vvbjMsrQLhxvG8byaP6bQHCcgq45dX1OZbcZtI67+LZ9eqrJhGjpie+EK4UFTIoezok3oKUApQtRBdjIE/aDInHqFbZQ6kFsP2t5Ke92O7uPbKstRSOgM3Z9ZT5LB3YFGlBI083IadD51i0ZvlyjAXFkA42Vuufl26f/OQWUPk36Myxhz9DPLKXeSqu2zJJIUmpX7Uj8maPw9XVslcOiWaOkiGgz6koZd5/5rfgYJ9Q4D1gr8zCViag8BXqf8xwhyx/YNx94aol1ueJgVcp6x1H7h7pMkcMYncJA8ZfLJiaT7qhv604hnvgm/LIFx+jgUCuYVEIDOYboxp1LbrGrpFjU3l85A51dv2DftEVpSl9K/D6sreW4yBDWseo1fbeRu9b+/NUnYbEMccF1Q8MyYPkFkMe11uQx7vRcD193Syei2jcFt5G0t6qJYbPBW7e8lnxAHz65LYOONKK4I9zpSF9E3oHcN6mlN8e7QBYJ34yLC5ywmBbOG6KIkdQmwnNVqniukPK5Up138UoflZxbZkTgUxPq86lIltfUCPU6PZJvP9B3GSyQ/nuYZzkJf5iDPoz1Gm9KKo/hFsrAK7VtwqNjlkXSiSyL66ljrX2nIAErWcWgXJYI0h3n/tY7qSO0znayyl3JYAQ5GRAVlek9Iju1niL4Otv5nUSSol5SrhVxSdSoj/RiIW72b7m8GXS/UeTbQIhv7IujI+O3FWzqzTik+FZEe
 NTWLo8ge
 fbAihHBexht6CS7NVLQiW5zHZW34MkZpXguqYhTSLBWJC2ioHQImRI2BwEMd/XmtRPzw6FpnkXUwbl29Z5wzsv283/AtbCViZEEoqo12tSo2rtqJcjjZ9/uC36OLGdv27DTQdmoNjGJXKUHUN6bLsWzyvZLJMj05Ujf3m9sDVq8oR0xJZ3S5JHhNtDESu4z8Hf8T1trxaAXrxJtTZZLoH2DrUWZpkyGQ6HNIQsu+f9EI1niSPX4KhZYtvmATvsRDEnqUc4wjOv8FMTMnrvBLMhSD85nksuApAi1GQepNt9IZnHi9AIbtHDZLJN9rMN8hPbEm0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
> Does moving these tracepoints into mm_account_fault() drop kernel-space
> page faults and delay tracepoint emission until fault completion?
>
> handle_mm_fault() only runs for user-space VMAs in current->mm.  On x86,
> kmmio_fault() and do_kern_addr_fault() (including vmalloc_fault(),
> spurious_kernel_fault(), and kfence_handle_page_fault()) never reach
> mm_account_fault(), and RISC-V vmalloc_fault() is similarly skipped.
>
> As a result, page_fault_kernel no longer traces kernel-space faults,
> only successful kernel uaccess to user VMAs.  Valid x86-64
> emulate_vsyscall_pf() user faults, atomic-context faults, VM_FAULT_ERROR
> returns, and signal-aborted VM_FAULT_RETRY faults are also dropped.
>
> Because mm_account_fault() runs at handle_mm_fault() exit, nested events
> caused by resolving the fault (allocation, I/O, sched_switch) are
> recorded before the fault event itself.  This also leaves blind spots in
> the RV rtapp/pagefault monitor and lets blocking faults sleep first.

That is true. But for users tracing page faults, those differences
shouldn't matter. For architecture maintainers as Dave pointed out,
there is plan to replace those with exception entry & exit trace points

> [Severity: Low]
> Will this early return leave both tracepoints permanently silent on
> architectures that pass NULL for regs?
>
> UML's only handle_mm_fault() caller in arch/um/kernel/trap-mmu.c
> unconditionally passes NULL, so UML exposes page_fault_user and
> page_fault_kernel in tracefs without ever emitting events.  Sparc32's
> force_user_fault() in arch/sparc/mm/fault_32.c also passes NULL.

Yes, but these tracepoints weren't available for the two archs in the
first places.

> The comments in mm_account_fault() still state that a NULL regs only
> skips perf event updates.

Right. Will be updated in v3.

> RV_MON_PAGEFAULT in kernel/trace/rv/monitors/pagefault/Kconfig also
> remains restricted to X86 || RISCV.

To be done later in the RV tree.

> [Severity: High]
> Isn't passing FAULT_FLAG_* as error_code a user-visible ABI break for
> exceptions:page_fault_user and exceptions:page_fault_kernel?
>
> Previously, error_code held the hardware fault code (X86_PF_* on x86
> since d34603b07c42 ("x86, trace: Add page fault tracepoints") and scause
> on RISC-V since a37c71ca412d ("riscv: mm: Add page fault trace points")),
> printed as raw hex in include/trace/events/exceptions.h.
>
> Passing internal enum fault_flag bits makes existing perf, trace-cmd,
> and eBPF consumers silently misdecode every fault (on x86, bit 0 changes
> from X86_PF_PROT to FAULT_FLAG_WRITE and bit 1 from X86_PF_WRITE to
> FAULT_FLAG_MKWRITE).
>
> enum fault_flag also exposes non-UAPI locking and retry state such as
> FAULT_FLAG_VMA_LOCK while losing hardware details like X86_PF_PROT,
> X86_PF_RSVD, X86_PF_PK, and X86_PF_SHSTK.

Yes. But for tracing, that should be okay.

> Keeping the existing exceptions:page_fault_* tracepoints in architecture
> fault handlers, or adding new generic MM tracepoints with decoded flags,
> would preserve backwards compatibility.
>
> [Severity: Medium]
> Can emitting these tracepoints after handle_mm_fault() sleeps race with
> task priority changes in the RV pagefault monitor?

RV does not handle such race. Additionally the patch does not make it
any worse.

