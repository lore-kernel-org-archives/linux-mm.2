Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3C2D606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 19:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=EvaggwOY;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Q8KV68Rb
Received: by kanga.kvack.org (Postfix)
	id 99FC16B00EF; Sat, 26 Dec 2026 14:35:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 929546B05B0; Sat, 26 Dec 2026 14:35:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F17C6B05B2; Sat, 26 Dec 2026 14:35:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 523236B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 14:35:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3BAFE40368
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 19:35:27 +0000 (UTC)
X-FDA: 85587138294.24.2505E42
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5DCD240008
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 19:35:25 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=atomlin.com header.s=purelymail1 header.b=EvaggwOY;
	dkim=pass header.d=purelymail.com header.s=purelymail1 header.b=Q8KV68Rb;
	dmarc=pass (policy=none) header.from=atomlin.com;
	spf=pass (imf01.hostedemail.com: domain of atomlin@atomlin.com designates 34.202.193.197 as permitted sender) smtp.mailfrom=atomlin@atomlin.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798313725;
	b=NG/+4ftapYKPr7aUWozZhW6t7MekvnFn601uR+GcSY9pGOfpsr/wRfYRWQ/iFYH7V2PmCo
	NUq3viah+n5qrejXt05Zo22xcqpOCDrvrwEb9Zur7S8F0hYMZzH0mhLuAd7cCz01PtOKmP
	kgqVH67IguDdl6dflxdmQHiEBHYouqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798313725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=puXqy3X3PAKtlqiz1zn/kUXz5zJ8tqupkTHv3S1DMf8=;
	b=MzvyXkuulnscUB/v6va0wni7sP9/xq7h5MJq85Q24NZTiCsDNrYmZ3C+/IetotzKqDNl3r
	lks3eWt4k9cO+aJXrFRCTHmWGXyZNiVZB1dAxpAmA7c2SU/XNQKRQSC237TJQMSiKtVfNJ
	l+yWgD9t2wxssZJKD5KmeIysWDq8/TU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=atomlin.com header.s=purelymail1 header.b=EvaggwOY;
	dkim=pass header.d=purelymail.com header.s=purelymail1 header.b=Q8KV68Rb;
	dmarc=pass (policy=none) header.from=atomlin.com;
	spf=pass (imf01.hostedemail.com: domain of atomlin@atomlin.com designates 34.202.193.197 as permitted sender) smtp.mailfrom=atomlin@atomlin.com
DKIM-Signature: a=rsa-sha256; b=EvaggwOYSLiiTe6azZZQjFHlwoxqTG2bWVemoVz72EG8m/JVPR4Cq97OfJShHw94egUb/5gaywTDxrkyzps6AJSixTqUtY6p7nI8LtaxttvRHDLU2aYE2lIEH9CcU4l1kfxKrMAGxFWG2lD4ZyynrEa4c6OSZAVgy9hi8L40cOanTEr0QSYWkkJ3Ny5K07+HUtkT0l13PCyDCFrItJQ44EAwKDtT4JY5OpQ74jOg2JY0grrQhGbQy4wHL/DnDwxMe4H293d7cQ8ublFaakZbYg3J/bECvDkrqIJiWQsX0i6LX/wicLMuF7gnItKi93OoUyQwp9CWOCRgXaG4dtX9Vw==; s=purelymail1; d=atomlin.com; v=1; bh=8uD2LQEp9zzuFnkSsFc4LqDD8lHpqlTt+rMGvFus65s=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Q8KV68RbmCDYBSC1ovAZPI0OmBKihVOh0jpx4eA2mTnNWgmDrqSE8Z3W/OAfStpAQmwPAEmyoTQAowmZj1XID2gmZ9tboxtQETjUG/1dvvR48QWEM01UeIL86ZI+Nkz6Mx0o3ZvjmQui3BIZ1JAs94Lw6/nFkwXrplgm6WVpDhxKtk1Jx+Uogq3PZE0W8d5TIdiy/0BBQ35GDe2vsQzjJcmAql4lHTYAuRCoBd6dreD5yId5IZRGS98MzjvijuIv+O8lat2l28KOiHdlxSy2tbwjw80fJBU3GTVipdTBTcILChAFpbCJzJLATO+cqVBO7BO6n7GSGM3pPlhRdF947g==; s=purelymail1; d=purelymail.com; v=1; bh=8uD2LQEp9zzuFnkSsFc4LqDD8lHpqlTt+rMGvFus65s=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-mm@kvack.org
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 907140482;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 26 Dec 2026 19:33:52 +0000 (UTC)
Date: Sat, 26 Dec 2026 14:33:51 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Petr Mladek <pmladek@suse.com>
Cc: john.ogness@linutronix.de, rostedt@goodmis.org, 
	senozhatsky@chromium.org, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ruirui.yang@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, surenb@google.com, mhocko@suse.com, kees@kernel.org, 
	anna-maria@linutronix.de, frederic@kernel.org, tglx@kernel.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, brendan.jackman@linux.dev, hannes@cmpxchg.org, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 1/5] panic, sys_info: Fix duplicate and dropped
 all-CPU backtraces in panic
Message-ID: <tbc7bk2ic2tnwhlfd6zflinsgbz7zwldbzc62nwdggmxlk7lpj@75mov456rm2b>
References: <20261103024453.922373-1-atomlin@atomlin.com>
 <20261103024453.922373-2-atomlin@atomlin.com>
 <avshouTNBIeM5qtP@pathway.suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avshouTNBIeM5qtP@pathway.suse.cz>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Stat-Signature: b7rg65xuboiiwy61cqjuotpnpg5utwnu
X-Rspamd-Queue-Id: 5DCD240008
X-HE-Tag: 1798313725-703907
X-HE-Meta: U2FsdGVkX1++Kdha5Gz0f2miKQj0uzSc287MOXtqERdlZw3UooJ9nt2zvV1P4yAhpB8Yasoe57M7fmYXRaN/2OcSEbP5nu21cOikYV55GkwyuONQLaXKH+7PT/3HetYFzsdeUwgzVTixsJmXZgImnHQiICEa6EyJGRQM/cwzBSrpF68JMyFfcqs17LQQ8GFu5lClxQVLjY5J9hbFDzf+skpO0ITOalckbhIj87R3RP5+2sYIJuqXIsAe9eA9IYSM/wydPz22/los5PkpWFOiUpGzorfA5BieIaAQ+4Wmihnvysv6uDiGT/Q3hse0Szb5h9n4E0XO3mjlaT6y077EGAfRzFhaalNq8odGI8Crs46VCNt1kVfIH/dXsCnx2lEsn3R1AsfH8+SkfZcWPaqTW/cWlISrHPb7MJKBeHXJwGDnBXkRO8NVPjI8Ez5pttF2vQEY9yQ/Aap0Etw+pPRQ8LJ/7qUTeL4nn5s/oM32UfstibPb7DkUXbcwKVDWIVJywOCLZyXQ6oeJyGq3/2hNOOLvt1B0cbbJZtiFtcr2ykMOCkbCPP3lD01CTzsk3629yP4h43mztklIPm88JjMH5dO2zKAWX51haM2B+0h3ZpWP7uWTUfGGKxQgWuK5cz/DmkxqKRRpgcbU70c91aj9wAcBXOiaCTn5i4AI7k3Jn4o1kJEyPqxcR+yB5ku6+6W3YsJ0mL806QeAj9siVwUVDNtUacPADPVRMIVkIdV41iDSew/kUrpdJ6yrGuT3RaSiUyufkZLb+OSRLA8rYBfgxCO/TG/uhIcEAawUEv1ondRfoJ3yrlq5VHhx1GjaHDHMv03ss19xR6K0hs9sX+es12QfyYxGKSGIIGO6FmmYHW6iIddWxYcBc7DYD78UDKGEMNXUwkxDDrrhCPtMPcu2MDqbltlOCZpMxC5745WYUYCKhqp3d+t3itohrZPVxo4SAdS8M+xjp/qQBGDuP45
 E12ZfXTq
 Vn+ZBMdcySd5FUW6PzxgA1CkgV6UKeq6r2kw+fejaAWTE6H/aJWkraOsba50/WUm/YpR0ths6I9X/T0O00au0bNx7C1ubFOU/lT+uEO+z3C0FBwlMNp/nMyY7m7ymgvyxxNSxcWuuUWkuiywCbQI89pOST6jB8CHf8PcmPj1SikB49Jd3xk/vyopCPlJawzlD1/WOVB2+PjJbr9+cCNF3RKX9rExuF4U7AY15hCPTrcaP25/Hi3LXviUpaJpVhsdGGkT244z8gEsom+578uhOfqnVFCPwOUElThyc+ASJr3C33T9Z/FXNF/lmVsVNQMi+rrlFvYAZrGMI7qFexm7Hf2/3cfgNzDIPjDm5N56fgmi4hki0ai2RBqL/d5mEXvoR+uLfpjChYpvfS/X9GeYbIaYnoZA2AqxpTHXL15p6FMoB9kIawNc1He92HEZ64m9XOBnlPb2ov7tsRYurdHEovcybbAzlUd6zf+JxZ1q/tsy3Mo9NZhUQBMHkOa/OahWo8rPT2waPO/iUyLDDaUxxcfxPZ1WmLwO3T9dDUJBgCQmASVpSeC3DwJqF0XGfDETx/YJrMI1UoYVx15DgrkSK3sRneKbA6XGxpD9TnvTc0xR1enxQD6wQuGNdrhaXtlAUyT3/Jw5glHOxVUxXzFUJWVtPBeSAmvPaKioKT9L8OAJq4phVsDYstB6rXB16j3+PVPB1OXXvXXR416Dkacz1wuB+Fc2tfffnLJGtD/Qa/T8vAY1MmQ90QWWC9PTFqAPCAH/IWhpMAWuvZdt5u1E1CkYNEkJigvFemqrOfFq1GieFwkOKoBpUalw7wA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 04:30:42PM +0100, Petr Mladek wrote:
> On Mon 2026-11-02 21:44:49, Aaron Tomlin wrote:
> > When sys_info() was factored out of kernel/panic.c by
> > commit b76e89e50fc3 ("panic: generalize panic_print's function to show
> > sys info"), __sys_info() gained an unconditional call to
> > trigger_all_cpu_backtrace() when SYS_INFO_ALL_BT is set, while
> > panic_other_cpus_shutdown() retained its own call to
> > panic_trigger_all_cpu_backtrace().
> > 
> > This causes two problems during a kernel panic:
> > 
> >     1.  vpanic() invokes panic_trigger_all_cpu_backtrace() inside
> >         panic_other_cpus_shutdown() before stopping secondary CPUs, and
> >         then invokes trigger_all_cpu_backtrace() a second time inside
> >         sys_info(panic_print) after secondary CPUs have already been
> >         shut down, stalling for up to 10 seconds waiting for offline
> >         CPUs to respond to NMIs. Furthermore, if SYS_INFO_ALL_BT is
> >         configured via the kernel.kernel_sys_info sysctl rather than
> >         panic_print, panic_other_cpus_shutdown() misses it prior to CPU
> >         shutdown.
> > 
> >     2.  If sys_info(SYS_INFO_ALL_BT) is invoked on the panicking CPU
> >         prior to panic_other_cpus_shutdown(), calling
> >         trigger_all_cpu_backtrace() directly bypasses
> >         panic_trigger_all_cpu_backtrace() and leaves
> >         panic_triggering_all_cpu_backtrace unset. Because panic_cpu is
> >         already active, vprintk_emit() silently drops all NMI backtrace
> >         messages originating from non-panic CPUs.
> > 
> > Export panic_trigger_all_cpu_backtrace() with a panic_on_this_cpu() and
> > one-shot guard so all-CPU backtraces are only emitted once before
> > secondary CPUs are stopped, consult sys_info_get_mask(panic_print) in
> > panic_other_cpus_shutdown(), record prior Oops stack dumps in
> > panic_try_start(), and route SYS_INFO_ALL_BT in __sys_info()
> > through panic_trigger_all_cpu_backtrace() on the panicking CPU.
> > 
> > --- a/kernel/panic.c
> > +++ b/kernel/panic.c
> > @@ -451,13 +452,21 @@ bool panic_try_start(void)
> >  	old_cpu = PANIC_CPU_INVALID;
> >  	this_cpu = raw_smp_processor_id();
> >  
> > -	return atomic_try_cmpxchg(&panic_cpu, &old_cpu, this_cpu);
> > +	if (!atomic_try_cmpxchg(&panic_cpu, &old_cpu, this_cpu))
> > +		return false;
> > +
> > +	if (atomic_read(&panic_redirect_cpu) == PANIC_CPU_INVALID &&
> > +	    (test_taint(TAINT_DIE) || oops_in_progress))
> > +		panic_this_cpu_backtrace_printed = true;
> 
> This would be pretty hard to maintain. The complexity of the check
> shows how many code paths affect the decision. I can't imagine how
> to synchonize all the pieces this way.
> 
> We need another approach. I remember that I have already proposed
> something some time ago.
> 
> The idea was to enhance sys_info() API to remember what has already
> been printed. trigger_all_cpu_backtrace() and frieds should
> not longer be called directly. They should be called only via
> sys_info() API.
> 
> See https://lore.kernel.org/all/aj5tFiwhRqPkAkqU@pathway.suse.cz/
> for more details.
> 
> I think that this would be a better way to go.
> What do you think, please?
> 
Hi Petr,

Apologies for the late response.

I agree. The state-tracking approach is much cleaner and replaces
panic_this_cpu_backtrace_printed, panic_all_cpu_backtrace_printed, the
panic_try_start() check, and panic_sys_info_dumped in patch 5/5 [1].

I would add the following:

    - Track already-dumped CPUs in a cpumask alongside sys_info_done_mask
      and handle SYS_INFO_ALL_BT inside lib/sys_info.c (excluding dumped
      CPUs and toggling panic_triggering_all_cpu_backtrace on the panicking
      CPU), removing direct all-CPU backtrace calls from panic,
      oops_enter(), and the watchdogs

    - In panic_other_cpus_shutdown(), consult the effective mask (including
      kernel_si_mask) before calling sys_info(SYS_INFO_ALL_BT), then
      unconditionally call sys_info_done(SYS_INFO_ALL_BT) before stopping
      secondary CPUs

    - Use atomic bitops for sys_info_done_mask, ignore sys_info_reset() once
      panic_in_progress(), and only reset in oops_exit() for non-fatal
      Oopses

Does that match what you had in mind? Would you prefer this rework as a
standalone prerequisite series, or at the front of v3?

[1]: https://lore.kernel.org/all/20261103024453.922373-6-atomlin@atomlin.com/

Kind regards,
-- 
Aaron Tomlin

