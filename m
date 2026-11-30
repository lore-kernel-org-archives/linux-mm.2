Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADE9E606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=g4NSegjj
Received: by kanga.kvack.org (Postfix)
	id CCB266B05B2; Mon, 30 Nov 2026 15:35:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C54C36B05B3; Mon, 30 Nov 2026 15:35:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1CBC6B05B4; Mon, 30 Nov 2026 15:35:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7AC326B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:35:06 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B7E3C1A0B3B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:35:05 +0000 (UTC)
X-FDA: 85492939770.24.4A02B23
Received: from relay.hostedemail.com (unirelay07 [10.200.18.70])
	by imf24.hostedemail.com (Postfix) with ESMTP id BDD9B18000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:35:03 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796070903;
	b=FJgGQiTUO/PSz9Qt0+E7VaIbel56bW5DrLnMEiCYRJ8BQXoTzdaCuXtaePVo/HOvaSMNbQ
	ebJrXyTCqafpLTeYUXytoKTWCIX99ujGJ+sW25qnSpa3OyjfNaYmkdvvMSkttDVmhhHVkK
	PiepoRIFyWkoowmTbr8uiGTo121SwGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796070903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j0bXZYLsJmLCKmLEoLChpO4hQnCkxEOpeUb86ZqK5lQ=;
	b=efVUfsd75/8rvsCeEep0tv1WCEe4azsLn1voACXC4/3liwKw31acSgT5GV1qIWLlxvlQyh
	x4yYFbDQedJ99XPu6LtMXACouMgdQiueeTwLBEoUpQE0V+FYsgx08tyFj8Wq+ig2Vy2d4y
	bh37DrvV6ANRDifpylJIsUSKtMgheuA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	none
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0CEB2160C27;
	Mon, 30 Nov 2026 20:34:59 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 9461819;
	Mon, 30 Nov 2026 20:34:47 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:34:46 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Andy Lutomirski" <luto@kernel.org>
Cc: "Valentin Schneider" <vschneid@redhat.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, "the arch/x86
 maintainers" <x86@kernel.org>, "Thomas Gleixner" <tglx@linutronix.de>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>, "Frederic
 Weisbecker" <frederic@kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 "Jason Baron" <jbaron@akamai.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Mel Gorman" <mgorman@suse.de>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Masahiro Yamada"
 <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>, "Rik van Riel"
 <riel@surriel.com>, "Jann Horn" <jannh@google.com>, "Dan Carpenter"
 <dan.carpenter@linaro.org>, "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli"
 <juri.lelli@redhat.com>, "Clark Williams" <williams@redhat.com>, "Tomas
 Glozar" <tglozar@redhat.com>, "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>, "Shrikanth Hegde"
 <sshegde@linux.ibm.com>, "Dan Beimborn" <Dan.Beimborn@qube-rt.com>, "Pak
 Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261130153446.56d07d33@gandalf.local.home>
In-Reply-To: <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+L4LcGHOTgyJP+wuzFwiWbz/Ia++H+W8I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=j0bXZYLsJmLCKmLEoLChpO4hQnCkxEOpeUb86ZqK5lQ=; b=g4NSegjjEB83/Ny6YaKlNCqoqa6C5iTHlnNaxqBUPwrnFC3wyDnUGY3IiZ4vF+d04Z7vPOsB09F5uwF3BWeooO4LAkI8D218zoS72GOqnIAQVX3oM5ukL7muhEsUrb8K1vQ5u/KbIRdRm6o693cD5qu/u1I6UYgiopdayMO+1Uw=
X-HE-Meta: U2FsdGVkX1/6Igtevuj8pPuDciLV+QsvqFBu5/Oqcuhd7nacdT68It8NNARzF5ZkJHYGUt63VKwdseFf6vl+ZAh84NQGyEWjxPpNCaRxVYF50ORnVu7A4Tmh1nqaZL+g99H7EYSYO4Ob21jFA/yqQrRDA/fmYg9aN5+wSVsYtlXNqhRaJdaplr+8Z7TFAFJfU2Hdg9TV5Fkxh3Y8xfaJXRrDK+Fuzry3Hq41vAyMP4maglHIYpC99+FkKG9Epn+rrWGdmyR0u9GQZCa/wecekG7IBBhoEIgewnN+hQlQPqvN1nMUXZYSuW2J9sYOY6cRvmIvrQCDrlsCRFwihOBF+4Wf3GV59scf
X-HE-Tag-Orig: 1796070887-364361
X-Rspam-User:
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: BDD9B18000E
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ct9h4nqpyb64wihbte3oynq6to13ytg6
X-HE-Tag: 1796070903-138652
X-HE-Meta: U2FsdGVkX18vajVZAnlmWXGkv9gmF6NcCUTJdVeVPWGJQ5SkLFCL9TBOhnZ7opI5Qo/8giDUflhlEODICj7M2t96AYgdgLXpTH5L6mDPEMnz7FBwTNJD/wNkeUEpTkSRxo+PGb7/nIu3cQYTxnS/SRHCX35TL484X53wRfoLypAJeLTNKm7nALT49e9e0PvHidBgmBCVt7fBAc1JJ2Yl7ko4h+BTgYjKEcghpV3dKz8tNhqHJBynjj+nZVFlfaYgNKp+PHdVlRWM2K6vB58fUB3xGO0PlLaSN3Jp2U66paEzVMA/7QNmyY2N7A5ED5Cfgwc8MN3mM+Yy1xdxYGnxjKwBUsnZlVM8drNcnfHo+V8cmMXGH6RssFf04r9S6bcGOHFNcxphrGkEVF21V245xxoNddPH/eHz3lz7/UT3SH0zXcUzdzVATCHMYuIj6DGbJ5DqB+LR+pKgZ+uvZoT0xAew+hXtSxM0/DgmH4MFSB0Ek+X5d3u1giq8wTF3BA8Y2vnDNVAB1z8eBmyDGidwHtLmMWQRaWB1keRx481+J0SaPaisPkYg9lobhtiUmVTtKu7umePGvC5lronjaL2OUOPe7INnQAteg8PwaKKFsg/bGpRiwchywADSQZ/2DkGUdTLi5t1is2WbNNTX3KfIcor5RJZ7BIkfAaAxNFvufmOgi9p0ODPJn/plFBtIRiYDL0rUX1nfWZyoXaywABu2sQAb4MeDy279R2oQrxsk8ERKlzBWrC/bIRaZfCINtHf4seAvGkw3bf7CwWDX+NML08AoGCn6l0mnLNSEsAMFvc782VFVMTiGaQNkwzNQusb9/8WQaISZnrDlcuQV7H2dGW1UJvL8nR0hfn2OLZz0yIsCppftWIPcURTvKkLVujnCzsYGoCVUBH76VphaLv2h+VMySFRPs4ioXXabWKbQXCPYZtK/2V8DJlidaxdnLHi57uvgxpQqHESmVezRbW9
 DGhfhvr0
 fx50eVOdO7LLC5X+tqqL+mUkcpaGD080A2TpID4MBlSim6ezijWbZvSlCOBYFd4so7ItI6T8qqr2B3vv/ULP+/mA2h2U1KnpHKKj7OofoWqkDcO+nhLCtROyDqSZ0PmOh+a9709gMXiLOADYRPPHSgBYybTeUo7c8c8gSzH/5G9wD/BBRY5Mz8bq3ACx9WR+g04ov417wuAsIXLpHcgfVx4uQY0qG0m3xezQQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 11:55:11 -0800
"Andy Lutomirski" <luto@kernel.org> wrote:

> On Fri, Nov 27, 2026, at 12:12 PM, Valentin Schneider wrote:
> > Christmas comes early this year, here's v10!
> >  
> 
> > Approach
> > ========
> >
> > The heart of this series is the thought that while we cannot remove NOHZ_FULL
> > CPUs from the list of CPUs targeted by these IPIs, they may not have to execute
> > the callbacks immediately. Anything that only affects kernelspace can wait
> > until the next user->kernel transition, providing it can be executed "early
> > enough" in the entry code as a postponed operation.  
> 
> So I had a thought a while ago that I called "exact CT" (exact connection
> tracing).  Basically the idea was to promote CT from a
> sort-of-specialized realtime/nohz feature to a core part of the entry and
> exit path.  I probably sent some emails about it.  The complexity (aside
> from rearranging a bunch of code) sort of boils down to needing a kind of
> unfortunate full barrier, and it goes like this:
> 
> transition to user mode / quiescent:
> 
> we set a percpu [0] quiescent flag saying "I promise that I'm on my way
> to userspace [1], and I will not access problematic mappings or rely on
> RCU (or, with your idea) run deferred-pokable code until I transition
> back".  We need accesses that logically predate this to be logically
> synchronized with anything remote that reads this flag, so we make it a
> release.  No big deal, I think.
> 
> transition back from user mode / quiescent:
> 
> This one is far trickier.  We're going to clear the flag.  But a remote
> CPU needs to be able to observe that the flag is clear and therefore not
> IPI us, which (on every architecture I'm familiar) requires smp_mb() or
> the equivalent.

Note, at least in our use case (and perhaps others), we do not need an
"exact" moment for not bothering NO_HZ full after it enters user space.
Heck, RCU needs a few ticks before it will stop bothering a NO_HZ CPU.

Could we take advantage of that? That is, we do not use smp_mb() until a
NO_HZ full CPU is fully registered after some time running in user space
(perhaps way for a RCU synchronization period?). Once a CPU has fully
registered that a task is running in NO_HZ full, then we can start doing
more invasive memory synchronizations from other CPUs when it needs to send
an IPI to this one.

As NO_HZ tasks tend to not want to ever go into the kernel, we do not care
if it is expensive when that task returns back from user space.

> 
> So I think we clear the quiescent flag and then read the "did anything
> happen that we need to handle bit".  This could literally be a write,
> smp_mb(), read, or it could be a CAS (and I haven't really contemplated
> whether it needs to be a sequentially consistent CAS on architectures
> (not x86) where this is a real distinction).
> 
> And here's why I'm bringing this up.  The unquiesce sequence is kind of
> expensive (tens of cycles! we used to care about this on syscall
> return!), but maybe it solves your problem too.  After all, a deferred
> TLB flush looks a lot like a deferred serializing operation, and those
> two look at least a little bit like a remote CPU relying on us being
> RCU-quiescent. (Okay, RCU really is different, since we probably want to
> increment a *count* of quiescence too, but I think this can be made to
> fit in.)
> 
> And one thing I hate about the current context tracking is that it's sort
> of glued on and RCU-specific instead of being a real part of the
> entry/exit sequence.  But maybe it's actually time to change this.

+1

> 
> I call my idea "exact" context tracking specifically because I think this
> stuff should change:
> 
> void noinstr __ct_user_enter(enum ctx_state state)
> {
>         struct context_tracking *ct = this_cpu_ptr(&context_tracking);
>         lockdep_assert_irqs_disabled();
> 
>         /* Kernel threads aren't supposed to go to userspace */
>         WARN_ON_ONCE(!current->mm);
> 
>         ^^^^^ excuse me, what is this doing here?
> 
>         if (!context_tracking_recursion_enter())
>                 return;
> 
>        ^^^^^^ the x86 and generic code do not have recursion confusion
> any more
> 
>         if (__ct_state() != state) {
> 
> 
>        ^^^^^ the state transition really should be a foregone conclusion
> 
>                 if (ct->active) {
> 
> In the bad old days of the entry/exit code, we had lots of code paths
> that didn't really know the state that they were transitioning *from*.
> These days we keep extremely careful track of exactly what's going on,
> but CT never got updated.

Looks like this code could use some TLC!

> 
> 
> I would be absolutely delighted to help review this if you write it :)
> 
> 
> [0] We have a weird tradition of actually using per-task flags on the
> current task for this kind of thing.  This particular use case might
> require either annoying remote acquisitions of the rq lock or actually
> using a percpu flag.

This should most definitely be per-cpu flags and not rely on tasks
themselves.

-- Steve


> 
> [1] There's nothing wrong with aborting the transition as long as we
> still do the reverse transition.


