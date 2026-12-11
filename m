Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CDF0606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRrGyjmK
Received: by kanga.kvack.org (Postfix)
	id 627A46B05B1; Fri, 11 Dec 2026 09:31:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D7C06B05B9; Fri, 11 Dec 2026 09:31:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C6AD6B05BB; Fri, 11 Dec 2026 09:31:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1478A6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:31:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0E13AC0A48
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:31:26 +0000 (UTC)
X-FDA: 85531940172.20.C02EA7F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5E4841C0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:31:24 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BRrGyjmK;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796999484;
	b=FbnW7MjUq6M1wsuHEZtsr9WzgQrTCGYCj+PBHS0iKRAHta/UKRJcojbk5qPaAyaHGzHyuE
	5gDm9L5FwaeL/GT5gUIMIUbcXOweooWpvJu1ctUkRiY8vxthF7wIg0oQZk270zUR8vjJLS
	C5/BtAOk+4w084anm4qUIk1BdJH+AY4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796999484;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PAGBJm2IuFp0XyYOyopy5oo6Bk41s06IoQ+nVdEKr7o=;
	b=ojnk0XlZBglX31XffAcmvqok/9JGlQ5j77P6cYCequK1Do0vpk3do76ShICvYypNmjanZp
	HOh0kfuwaob2VmTktEZAX+5LIlFKXikl3wH3zz9X+slf4njbGfkitryW4p44kKGh33Nd+F
	bopQ7ZWVBHZvmGYp/KdUm2nk+Hhug60=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BRrGyjmK;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD6E762D7C;
	Fri, 11 Dec 2026 14:31:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8962C1F01565;
	Fri, 11 Dec 2026 14:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999483;
	bh=PAGBJm2IuFp0XyYOyopy5oo6Bk41s06IoQ+nVdEKr7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRrGyjmK6tunBwiOzQwkf5CN+4i44cJeGwxWEPcjfCY+9NC9m6rCLGY25NI8+wW0k
	 9p7fA8lE1jKEGx35Y21V9fclovotSMhNhhugozX5gbbkrrrSmgrKILnCbr0Gxv2lz+
	 K8wR71nrbthg+bKkL0GvLh9bUKax9nuJyowRzOV60IWUBEg4bBCe7iFFsACq7GrK5r
	 JoRt4KnmM3I6hv9kcBh0IDXtIR+ej5AWzPRgbFleT0YMIMcMCvpLhMsbdeUzBOzc6g
	 EdWIDqt2610tJV1kaQYsHL1+22ThYbyEA+s87G/pFzaQDrYFxZ8Vw7DF6dIhmihKY7
	 f0/5DnGwlknyA==
Message-ID: <sashiko-outbox-263691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Justinien
 Bouron" <jbouron@amazon.com>, "Balbir Singh" <balbirs@nvidia.com>
In-Reply-To: <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:31:22 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5E4841C0012
X-Stat-Signature: gm1abjfgtrfdj1fza4ogrz5egwspdxih
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796999484-53926
X-HE-Meta: U2FsdGVkX18W4+HI/HjsfRFckpjgLz22x7dOy6NNvXvLCV0Y3EMGfdMDjSbwycivNHFlA4MEC66GIRZ176bRa5aDDE3yQyLL42j/qWzXX+w0HoBegFCO3dtJXrMkq2n8Vdx+Vx1tITk19zoWycx8j8ooQcHnfF8xx4YIL4W+YlypE1lIWzcMzn1921OECJC4rjNlF2HYPhihVtwrhW4Ju0YLbN7oZJ5FLpfc8K57qYJrUSVg1PmXWDoY33hnpufACq8Dn+K6Sq86Nh4vfEx/7cUA8OtjteXH+wgA7K7eoEypOH4lAt7oCVFPP3oFPWSn1pGw+LbYXBIx7dieE9BIlTkN8yN6ShhQfQ5vjUYyEPN4JQSe4aN9RBV5YdLlnOD+Xk3ekfCc43grmaKHj4f90fzmpXGBgmiWM0iJ/Uk5hPd9E9bAzt0niHCQRaT2ma9K/OAv1qkrdM+SkTVmKNVb7/y9cm4A8RJKtFxnCcbhMFV4HZgg5FPKhNrQx2M6Cjc1LahFuPjIGkRb6eJ02VQKUvLAe9nNgUk4Kn6CD907HPnQo9ApdBrZ/2/WOLJMBO0wS2iwnYFQ7GFgotpM6LIAQqh2g9jlmtHmSpcThLS0ZChILSyEbv+Eaq2FqqgXM+9EVJAPMZlVDJdKSYukFmLUxhMguyBQdCnS6yrsaZkhDyGa2oUc+z8xgXBnmp4lp78V9Mp6bTgFXGFIPKhtu40vs3zAYsb8w1UhmBJemo2Sg6d4oFEl0v1i1YmIJg3JM0MkQiYQsrDCvgi/VuQdiPs7s0/Dcq3Dq2SuAKQ3KxPouwA8+ijTbBqrAaQtDzdHGZGlchnOvenolyyRzTMsqMH2jf+kzX+YgHWWBShntGJIodiIKdBNk6OSHRy8xUjEC8JxkzV43ZL/xazcGo0FNXhoGBfetf7ZBW+lH+haaBdlGYy8Dx9J7LVIkYOiOPZ1vREp73LlxsrSq/qg8fhWnv5
 +TFmi6Oo
 qIUCKCnaro9TJ1io0zH8KAf0urwW3Ecb5NQCXHNbgr/K4Zs+Gy0JQ46fJDSuWmc7b8V26q/t0/JpT6oG11qbbuzy8j+J9byCq5AGSSHPxXnFtYq5HlAlEW2f6+g7jiLPGsAeJzLsCtpMawhiQPDbtKdT3cEUCoWW1u8xN9yjh69AQqQdItfj0Wa4GkTzs+ICfuslVgcf4mpYiSe40n2ccSvlzXq+37X2jd+1wcYrV3h1975ecKf3p+BB4CPy2xpENn7sXIJnNMk5FbppasdEnUd4nNNABNUK7HOpNexacvAqybGiS0q/F/0+LwIM0eHbaPVcy/GP3R0DLXy1oqWweFe4UQMifUDdEBH96/4E6yiGZ8MGSshdCRUzJPB5dajWt2IClSMguU8woKjcl2fm/BA2Uldmpn8auhjT84IdX6oCcxdIz2A4D381WpqCk83yk0RhcqaSgoXasRiXUJGWkUcZkIx2fPBrFK4/Kl5ta+sRsOdO8KGffnvN8WslhwiHBcLi6H08hGz4hYV/YWMTPELqW3WPasqkwgQlDAoP30iyLEfM4uf6aQ2Dknm/jU7TEvL0IFUctjW68d/IJwW5HuQd13wIBHiz1Wl4mGkuDLS0BdN1zSZo64nOBwMWCjTMMFKKlQ5eX3lM2qIkR0Do158r0kWhb6tDmxvm812aLyVrMlEX2nnmOHJVlOWZtvN7gYPIbzYWtbX3wfdFBec7d5vyVW7NsPBdVfbcjHogH4hI85+fmos1GtKawKn9VuxVgjedIJiWP/LFGeKJ9FMCYRqy+1wlfeRDkTWQx4W47V7UbI4rpQQ5xmrJMQt0FW36JMbYp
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
- [High] mm: mm_account_fault() drops kernel/non-VMA/failed faults and
  delays tracing
- [Medium] mm: post-fault tracepoint races with RT/PI-boost state in RV
  monitor
- [Low] mm: mm_account_fault() skips page_fault tracepoints when regs is
  NULL
--

commit 514f04491b8f742211d7c0edc83e62afeda6dc14
Author: Nam Cao <namcao@linutronix.de>

mm: Generalize page fault trace points

This commit removes the page_fault_user and page_fault_kernel tracepoint
calls from the x86 and RISC-V page fault handlers and moves them into
mm_account_fault(), passing the generic fault flags as error_code.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/

[ ... ]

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
Does moving these tracepoints into mm_account_fault() drop kernel-space
page faults and delay tracepoint emission until fault completion?

handle_mm_fault() only runs for user-space VMAs in current->mm.  On x86,
kmmio_fault() and do_kern_addr_fault() (including vmalloc_fault(),
spurious_kernel_fault(), and kfence_handle_page_fault()) never reach
mm_account_fault(), and RISC-V vmalloc_fault() is similarly skipped.

As a result, page_fault_kernel no longer traces kernel-space faults,
only successful kernel uaccess to user VMAs.  Valid x86-64
emulate_vsyscall_pf() user faults, atomic-context faults, VM_FAULT_ERROR
returns, and signal-aborted VM_FAULT_RETRY faults are also dropped.

Because mm_account_fault() runs at handle_mm_fault() exit, nested events
caused by resolving the fault (allocation, I/O, sched_switch) are
recorded before the fault event itself.  This also leaves blind spots in
the RV rtapp/pagefault monitor and lets blocking faults sleep first.

> diff --git a/mm/memory.c b/mm/memory.c
> index cf3030eeb3f78..ac1c5165220d5 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -6914,6 +6918,11 @@ static inline void mm_account_fault(struct mm_stru=
ct *mm, struct pt_regs *regs,
>  	if (!regs)
>  		return;

[Severity: Low]
Will this early return leave both tracepoints permanently silent on
architectures that pass NULL for regs?

UML's only handle_mm_fault() caller in arch/um/kernel/trap-mmu.c
unconditionally passes NULL, so UML exposes page_fault_user and
page_fault_kernel in tracefs without ever emitting events.  Sparc32's
force_user_fault() in arch/sparc/mm/fault_32.c also passes NULL.

The comments in mm_account_fault() still state that a NULL regs only
skips perf event updates.  RV_MON_PAGEFAULT in
kernel/trace/rv/monitors/pagefault/Kconfig also remains restricted to
X86 || RISCV.

> =20
> +	if (user_mode(regs))
> +		trace_page_fault_user(address, regs, flags);
> +	else
> +		trace_page_fault_kernel(address, regs, flags);

[Severity: High]
Isn't passing FAULT_FLAG_* as error_code a user-visible ABI break for
exceptions:page_fault_user and exceptions:page_fault_kernel?

Previously, error_code held the hardware fault code (X86_PF_* on x86
since d34603b07c42 ("x86, trace: Add page fault tracepoints") and scause
on RISC-V since a37c71ca412d ("riscv: mm: Add page fault trace points")),
printed as raw hex in include/trace/events/exceptions.h.

Passing internal enum fault_flag bits makes existing perf, trace-cmd,
and eBPF consumers silently misdecode every fault (on x86, bit 0 changes
from X86_PF_PROT to FAULT_FLAG_WRITE and bit 1 from X86_PF_WRITE to
FAULT_FLAG_MKWRITE).

enum fault_flag also exposes non-UAPI locking and retry state such as
FAULT_FLAG_VMA_LOCK while losing hardware details like X86_PF_PROT,
X86_PF_RSVD, X86_PF_PK, and X86_PF_SHSTK.

Keeping the existing exceptions:page_fault_* tracepoints in architecture
fault handlers, or adding new generic MM tracepoints with decoded flags,
would preserve backwards compatibility.

[Severity: Medium]
Can emitting these tracepoints after handle_mm_fault() sleeps race with
task priority changes in the RV pagefault monitor?

CPU0 (non-RT task)                CPU1
handle_mm_fault()
  __handle_mm_fault()
    /* sleeps on I/O or lock */
                                  sched_setscheduler(task, SCHED_FIFO)
                                    /* task->prio becomes RT */
  mm_account_fault()
    trace_page_fault_user()
      ltl_atoms_fetch()
        rt_or_dl_task(current)    <-- sees RT, flags false violation

kernel/trace/rv/monitors/pagefault/pagefault.c:ltl_atoms_fetch() checks
rt_or_dl_task(task) (dynamic task->prio, including PI-boost state) in
the tracepoint callback.  Promoting a sleeping non-RT task triggers a
false-positive violation and any configured RV reactor.

Conversely, if a PI-boosted task loses its boost while sleeping in
handle_mm_fault(), the monitor misses the violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796911662.gi=
t.namcao@linutronix.de?part=3D4

