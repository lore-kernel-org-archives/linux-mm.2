Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54510606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khjs4zTv
Received: by kanga.kvack.org (Postfix)
	id 979686B05B3; Tue,  8 Dec 2026 05:01:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 950E16B05B4; Tue,  8 Dec 2026 05:01:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 866C86B05B5; Tue,  8 Dec 2026 05:01:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D91A6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:01:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E9278140AC0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:01:35 +0000 (UTC)
X-FDA: 85520373750.03.9AACA66
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 25333C0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:01:33 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Khjs4zTv;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796724094;
	b=1R/HwBit5lexCei7ZT8CXPlIDK05u8/kFgLgv6kXqjm/apwFZcTo3iMxN4hOQA1xeibPRf
	gseGE1dTAI7O1UKsP2xlsFX5f1IvvllwscUvY8DoI/CXaomhmLBltEJpZ7HHhmNpEQ5osg
	FI3/Vk8SKnqQGENGa5U58XVxuvI85cY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724094;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TeewtjwoBatxzQORmJ2cPKifSnZX20TRgLzi3U4MIFY=;
	b=gs/PaYjArDL0uDJMN73GDYUcWlXKMRt+sCOTLxQqXMTV0HSngdalfhSMfINbc86XVFVjk9
	a9JMBTcg8k+zQb74DrvUkETiYKFwju3Ick1lCOW91lIDtq97U5PKtC+Dnlh+3UbHyoAqXf
	KbbfatuscY92vA1TgilzdN9SyEhfoXE=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Khjs4zTv;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FDCB4409E;
	Tue,  8 Dec 2026 10:01:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA571F00A04;
	Tue,  8 Dec 2026 10:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724092;
	bh=TeewtjwoBatxzQORmJ2cPKifSnZX20TRgLzi3U4MIFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Khjs4zTvTXb/MGha4I/8iImW9i25D4Hlxy8uOYuT/Wz/3eNnjL6VaEQsOK+lTTpsa
	 T7ODytvpTdnWYCxi4MZJyD1iw8vOXjF+wImFZZ3zRyGNZ6M5Va/8yLiCXFUG8BZF0h
	 t6ZULVp2t4pNMV52+h+OkY/ovzEE7B1bVhTmczQfWc7q9fLbQ1GhLYLjgGP4m9DT6a
	 UYbt/ZN/ghlafSZiXDcvVbrSP8dRK4hKIbsln38Tyllbnke5XXd5TlIo5jvBFswQ9r
	 wWzAZv4zxKtpJ/iMJih+CdMJh6t2piINrgIc5Ht7DtnzOeMFl79/Vt4XHoJXHX3oRh
	 WGf7Nffegj8+Q==
Message-ID: <sashiko-outbox-256132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Justinien Bouron" <jbouron@amazon.com>
In-Reply-To: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
 <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:01:31 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 25333C0009
X-Rspam-User:
X-Stat-Signature: pepm98dp9rdmtucda1f53aj75gaxb3yy
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796724093-421114
X-HE-Meta: U2FsdGVkX1/7odffvHVqk4IFCb14xt/PeByHyzteS7REY771wEXS8LM5Ez/3pXkiannTIauVju4mURg+rS8DTLuCUj/JfohKP+xAkMoo1lDB424h3U8d/9RybvsGpUE4qE+l73NtI+mIuS4NB8ro/7iJSIam+V1oq/HMIsNZBg0BQSlB3XLEEMlV+EZvSXMtBHo5bjoRl+yTnpaBppRI5wkHUhE980btDoFcLqfMcp6ivWU89fWwvkLobs4ylBQdDQQovdy7eekqGy6eszyKKzw0xIYP496UIFPHTUgSvhVS06cUChpZ24E8jNWwGNCFwfSEzjNOLX92MqiVg7Nb8++n8cr8bGGCB8bAvW6+ebv0DUClYEjMHaX6LJLinBgmsp2Xilpw3z1m5LSyJxL21VJr6l2uM3Xi62PmcPOEevkA8XwnH3cBFIJWQ9tySAD6N+fqCAU3Ugj9gOkXZv/UiE+/A+AiYuGNX0UnbD4k9lk0ztr/W6l38GIwTt1m/vj2cc4qHovE84S+IRftsC9jRTmHldp8poNPN0r+hB0DvBQLLn3dqQVAga2RmD264omTNWDcLVhDuXGmURv5yR/+PFLkoY9VI46lv5jkgUgAt1MKV02+2QpOQBlNVvdYSBs7Vps+2tdMvUIe4n+TY02z9HbiVf4sXJAgLIdQS/yipfwpYCaHi2c6xSFeYyOdXpre0uugqE9q0nIDBMdHYVn8kOs+GTl3qp6XtS2CCpCPmGlWEJP5qn3xynreOUAevaKUDkmp/XqADFLM/JNfHB1aegzoNfwcxo2Uyvf4goj58H3FL+Msq0rXezoX3QBRokJ6wHFouZLe1kQwzk1txxmnkxeBeBt3YgciifpiTEfPU25XPL1ERfYbd1+rl20i0U8SlliKKT6NYePYQnojjjZKe3ndhcfr0kgHG4V2rh6H7wbgJDxqHGGCEU4azMxCjlR0HEfq55b19y0ZBvcaII1
 8D9pXiB5
 TMfSioXNMp687bwoUIBwiL7HXTh1Q7GwESIQ32XNkr/F3gCZWMzxQuSGAKRwEoxx4EgwEX0UBCSexJAlnmMUAo+baT61fEB8MPDtT2CuxMxJnEaYyUDED8jlbxNWfj5m7BHw2z0LFfpBj8McMWS6ZlgO6sTCdpd2a6thBVw+4alVgfhXWpXxrcDfqVT2WCwECSpSNpo1W4fnl86B/lstBEHrn44F8f1Ctkz3f1FrFxFbEqs6Gp0ogkhSmrCl4+mrHWHI5mzESHl1Khw1MePWr08FZvb5dHzOO2brWNEyGr5k4Bs0vHPsgIK4/rK8L/q4AhIcXEzbaRmSMAXjZYdiApDxYOJHF4JAgpg77On1yk1NMV+4xPoNAmEOsW0BxSxzNyHzpodUXP0dhFqKgEeYA2R8l0zTgNc2esSPdlZSQpS4abMXwxlE1fEgcONqMIY/F/W/xiveYP173KAFP4jCRp3hnovQf99smO7tfmRWjtwD+qnoNnnUGSyMGDGvzRtgygVCwETLn2n1KnsN9WreSo/IhZQhpaJ6fdrxodEuztoGZdAaMj8zbDZil6ouR1V3DGjpizOemMKNrKCzteA+fiP77qbn9zVFdoaXLq8H6cUmsoqZRfdt5kqrV5isBFM6KredOCoeZ3DKgFEFKf9cMCe1dhTiZOQho7p9lsnkXtH39DgHlJGA16g8vaXTshp7d86erTPnH2py9QgjrNSs+vsIgSTAGQiQ0PqN/nL5xjV7d9A/rqc3UjO1epoZzBiOX0TNOEw+chbz87vWefBDeDgGKy7YEwdyNzBLooLxFDCn1LUihk77XGtn1RCHGtgyNfIi7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm: passing FAULT_FLAG_* as error_code breaks page_fault
  tracepoint ABI
- [High] mm: mm_account_fault() drops kernel/failed faults and delays
  tracing
- [Medium] rv/pagefault: post-fault tracing races with RT/PI-boost state
  changes
- [Low] mm: mm_account_fault() skips page_fault tracepoints when regs is
  NULL
--

commit 3ee73ef90149400e18092dbc8fe5268e4ae5058c
Author: Nam Cao <namcao@linutronix.de>

mm: Generalize page fault trace points

This commit removes the page_fault_user and page_fault_kernel tracepoint
calls from the x86 and RISC-V page fault handlers and moves them into
mm_account_fault() in mm/memory.c so all architectures share them.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/

> diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
> index 6e769477bf4db..a6cda486ee153 100644
> --- a/arch/x86/mm/fault.c
> +++ b/arch/x86/mm/fault.c

[ ... ]

> @@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
>  }
>  NOKPROBE_SYMBOL(do_user_addr_fault);
> =20
> -static __always_inline void
> -trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
> -			 unsigned long address)
> -{
> -	if (user_mode(regs))
> -		trace_page_fault_user(address, regs, error_code);
> -	else
> -		trace_page_fault_kernel(address, regs, error_code);
> -}
> -
>  static __always_inline void
>  handle_page_fault(struct pt_regs *regs, unsigned long error_code,
>  			      unsigned long address)
>  {
> -	trace_page_fault_entries(regs, error_code, address);
> -
>  	if (unlikely(kmmio_fault(regs, address)))
>  		return;

[Severity: High]
Does moving these tracepoints out of fault entry and into mm_account_fault()
drop kernel-address faults, failed faults, and signal-aborted retries while
shifting the remaining events from fault entry to fault exit?

mm_account_fault() runs only at the end of handle_mm_fault() and returns
early on VM_FAULT_RETRY and VM_FAULT_ERROR.  On x86, kernel-address faults
go through do_kern_addr_fault() and never reach handle_mm_fault().

As a result, exceptions:page_fault_kernel stops firing for kernel addresses
(such as 32-bit vmalloc_fault() or get_kernel_nofault() fixups) and only
fires for successful kernel accesses to user VMAs.  RISC-V similarly loses
vmalloc_fault(), no_context(), and supervisor SR_SUM faults.

Faults rejected before handle_mm_fault() (such as !vma or access_error()),
faults returning VM_FAULT_ERROR, and retries aborted by a fatal signal are
also dropped.  This creates blind spots for the in-tree RV rtapp/pagefault
monitor and inverts trace ordering relative to nested kmem or block events.

> diff --git a/mm/memory.c b/mm/memory.c
> index f9dd5b084880e..a1a36dcdf0b2e 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -6915,6 +6919,11 @@ static inline void mm_account_fault(struct mm_stru=
ct *mm, struct pt_regs *regs,
>  	if (!regs)
>  		return;

[Severity: Low]
Will the early return on !regs leave these tracepoints silent on
architectures that pass NULL for regs?

arch/um/kernel/trap-mmu.c:handle_page_fault() unconditionally calls
handle_mm_fault() with regs =3D NULL, so UML exposes both tracepoints in
tracefs without ever emitting events.  sparc32 force_user_fault() likewise
passes NULL for regs and skips tracing on that path.

A few smaller gaps remain for the generalization: 32-bit ARM's
do_page_fault() passes addr & PAGE_MASK on the mmap_lock path instead of
unmasked addr, the comments in mm_account_fault() still claim !regs only
skips perf events, and RV_MON_PAGEFAULT still depends on X86 || RISCV.

> =20
> +	if (user_mode(regs))
> +		trace_page_fault_user(address, regs, flags);
> +	else
> +		trace_page_fault_kernel(address, regs, flags);

[Severity: High]
Does passing mm's internal flags as the third argument break the ABI of
exceptions:page_fault_user and exceptions:page_fault_kernel?

include/trace/events/exceptions.h records the third argument as the
user-visible error_code field.  Previously x86 passed the hardware
X86_PF_* error_code and RISC-V passed regs->cause.

FAULT_FLAG_* bit positions collide with those hardware codes (on x86 bit 0
changes from X86_PF_PROT to FAULT_FLAG_WRITE, and bit 1 from X86_PF_WRITE
to FAULT_FLAG_MKWRITE) and drop attributes like X86_PF_PROT and X86_PF_PK.

Because enum fault_flag is also an unstable kernel-internal bitmask encoding
retry and locking state, existing perf, trace-cmd, and eBPF consumers will
misdecode every traced fault event.

[Severity: Medium]
Can firing these tracepoints after handle_mm_fault() completes race with
scheduling or priority-inheritance changes in the RV pagefault monitor?

In kernel/trace/rv/monitors/pagefault/pagefault.c, ltl_atoms_fetch() checks
rt_or_dl_task(current) when the tracepoint fires.  Because handle_mm_fault()
can sleep, current->prio can change on another CPU before mm_account_fault()
runs:

CPU0 (PI-boosted task)            CPU1 (RT waiter)
handle_mm_fault()
  __handle_mm_fault()
    ... sleeps on I/O or lock
                                  waiter times out / drops PI boost
                                  task->prio reverts to normal
  mm_account_fault()
    trace_page_fault_user()
      ltl_atoms_fetch()
        rt_or_dl_task(current)    <-- false negative (sees non-RT)

Conversely, a non-RT task promoted via sched_setscheduler() while blocked in
handle_mm_fault() triggers a false-positive violation (and any configured RV
reactor) when it wakes up and completes the fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796634200.gi=
t.namcao@linutronix.de?part=3D2

