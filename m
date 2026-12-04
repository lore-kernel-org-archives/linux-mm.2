Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 841BA606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 05:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7nfHtpI
Received: by kanga.kvack.org (Postfix)
	id 45BFC6B05B1; Fri,  4 Dec 2026 00:11:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 433666B05B5; Fri,  4 Dec 2026 00:11:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3230A6B05BA; Fri,  4 Dec 2026 00:11:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 01B106B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:11:51 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A4B18160258
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:11:50 +0000 (UTC)
X-FDA: 85505128380.21.371C626
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9E431180008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:11:48 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j7nfHtpI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of luto@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=luto@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796361108;
	b=tWneFOORHOA0j9JPRcReNlPyFO/51WnO9eXIA4QsD5Wj2PLUm0ISHF9oWVAjV6Lnovmtgk
	zFfOgSLpzGSsfULtU4xOcXl/HOLRcJaOrTzp7aY1GRwgZu1jhq9TOqqfHeTE10j0XC/p0I
	suPlcJMQ/9r5Jfx6PgfNFh6LTvKEUnM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796361108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qIq28ub+MTMHYLzUSp4fOBoKbHMU2zHCqTqw7eyk0Ts=;
	b=EID848dNGFrfNCAZeFImU673DRExCEoTZECpRu5vuhilIBD3vKoxX2fdp3gj0vh4YEBop2
	lGJCwsSAJpA5QRM7QRbisIBtcJGfOC7NwAIEi/GT1nnfA3nGWaQ7nA/5SWOPUMiA3kWzWe
	S9fAaDRj5HVnSmtHz07i7OML0hLSHNQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j7nfHtpI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of luto@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=luto@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BDA4D60F8E;
	Fri,  4 Dec 2026 05:11:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276311F000CE;
	Fri,  4 Dec 2026 05:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361107;
	bh=qIq28ub+MTMHYLzUSp4fOBoKbHMU2zHCqTqw7eyk0Ts=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=j7nfHtpI9o3uE7hA6tjMuqi0a6NIPiI/hfL7sTC1hPUy9mfA2kE23kAbSKJ0qZ+Rn
	 Z2dc1rp0q2k0dTgFr1wcVHixSePmmUBBLKw5RZ2VTdtABZXva+vYhDljNP2bfnJoJG
	 XAI4zuykz0cBMe0FM9IYimi2ug/BNgc5C/XnV5Lj8mvrf3d99gxVb/q8bSBBKezB16
	 ykW1Kr+0bheRI7a8qkuyWgBjoE3wdA5StiwSVwFanjl6Ben0MEOCROtCqt5YLk/ONh
	 ntkxg5dM6I1nTFRPFz6PCANFcjFgm02NBR5u+Xx1cC8VBBxL46kaW7fC0chSegKN8n
	 kg93F816D7Tuw==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id 25495F40067;
	Fri,  4 Dec 2026 00:11:45 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 00:11:45 -0500
X-ME-Sender: <xms:kUsSa2kZ0wqRSdB7fhvg7ZV_VY3egqxFbgDePmt8kg2qqbwF3mkV_Q>
    <xme:kUsSa4r7EJtXYqbMm4p_9ybrNrRmS1nVF2s9qZ3Cy3z-iuo5Qxhq4gG_P9n-q-2LZ
    V0k7cy-rv6e_EV0nc1A4iJvRKE5gpzK-YbnEfpyQ7dN1ZnRaU-TbbZK>
X-ME-Proxy-Cause: dmFkZTFaIIxBbIh032DnhUxWAl16iXVhc2WhqFHkAvXrKIcN1wuPuN4eufPwKeLJgfp1oz
    gJbed1bpYTEgLH86CMIHU0TY7U2VBnEnHpx7dpHns7+eOmnoR6SOgE1ZMg7RnjJPVEtZQ3
    ALE3kh99ofUMkkQXVRkBRj0gMLJFdtTqn1xhLKdoxEY1ocYZgcgtYmryaBB6SSdNX3K5b9
    HF41Gjr7M/IVskBwnH/urulL1vB1VSRPKlG0yqhSWrZnixFVtKO3aN2TYbhFcIgv0jF1dy
    9qv5rrk1X1UeUJgK3TuKWLJX0sUjvjvDmUSK0MbvIXLBPAdZcqM0S/Mj/K2mG3NhoeWsCL
    VEE4p7JOfy8hCE5893MNO2XFL9ZxzsKDjQ3fJaLMEEDKrlSX8y5dr/l1tdvBbULaPjnpQY
    VyHZ4l7Rd6gv+9+ney9CVsXpWNJWQQQ15X4qdZs8z1h7Tq7ZKcjwefCrhIcvbtpF08XdA3
    Dln6KPij0Kpu7+4qgkl0+x3gRMRMhsQBOctui/6Eo3D0PHfQG9MarUGaxJhNyx5SoFpNaw
    K9JfhdZB3gE6X83tSKUAwFRtEFPjaHeGwWwIhAzOJ3FYdRvcyBUXEigxGakuGIl0r8tEE4
    JZVLWcShtg+5fING3xkszxbBSm5bLKu/fcK7oQxJ4ybJ973srtC7dBU3CuwQ
X-ME-Proxy: <xmx:kUsSayiW5183yyrwdMgXDKlv2PCHcxam8QJpHwXOEKUHrvCQLX9GTQ>
    <xmx:kUsSa8H01CheJHx0-RNf0nIwRdZ13IgHhgKYlWlQTPblxJzYWsWswg>
    <xmx:kUsSa9CyHql5nfBh1mlpINyztxrW73I8q6zIe1hCnZo0uvnknlAo-Q>
    <xmx:kUsSa4USJzHbxKxvp7iVYk5AEfJ7WnjVy0PEniksYJMn1U-eWq314Q>
    <xmx:kUsSa8zliznoGoei0XhmiR4iRAs_f09C_79SOg9TqG-PSRc9dKCn8A65>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E3578700065; Fri,  4 Dec 2026 00:11:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 21:11:24 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Valentin Schneider" <vschneid@redhat.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>
Cc: "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Mel Gorman" <mgorman@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Masahiro Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>,
 "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>,
 "Dan Carpenter" <dan.carpenter@linaro.org>,
 "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Clark Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>,
 "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Dan Beimborn" <Dan.Beimborn@qube-rt.com>,
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>,
 "Linus Torvalds" <torvalds@linuxfoundation.org>
Message-Id: <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
In-Reply-To: <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
Subject: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 9E431180008
X-Stat-Signature: ob1dqmxq4ikk9jpbofufjby95y6e6hqt
X-Rspam-User:
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796361108-870266
X-HE-Meta: U2FsdGVkX18cGTQGvx+s8KnyJbE3IFYEiaIIENke1+xUtBE1syrZm+/SnrAx/xrbw7H2KCq77X49UVCvR0sI1unpDEfX2XmkO8+MVc1pesXo/+dI0Ac9R8gaWeGle96v/8TOk4qVVM2vadX8mIi7bLkrZ5W7EB/iKlC4ux+RTErEizs/a1aNy4XhFgKUxNkAw8t3vlQ3Oo7b4SLPqhBWEdG849WU1j9Dt3k9giyYXacJOqKx5PhtRTFuUsauY9hPbmWf4KOwCJF5rtmmISqPY9RgKUSNrJM7ltoWHAglK/MvIOFNul8Yggo9lBSR07GsSGQi+IsHx1JNezL/QDOgqtSvsqpv6sWGx5qW8pZYLH1d96PK0LFHGmUNG4dHLszU/GSkk2f3K7eE97AmbQYlx40D8J0GPx4/uwllpYNAGe1GY3dB2o3pyCw4ibRCTY7dOXNpDZPN7V7TYBpLefls35cvRtoXIqJmKEC6goj+LdGQ2jyr9SSS07oprWFy2Mmq0Wa/pr5NsedPKzgmR4VC2JFJ2dshTWlDNpIccFtHcs3y/Q6O6ajxnyrmthN3f3+t/EqNTtC1NPxNlBfqfTLnNMbK1eM7PZG/N3+FyB1FxpwUSxWh9xFsuHQiF45hcliyqfzI5gN6uwhe2EJipMgC+dMcCxcpZXy8eVBqHsuStDtfm5ot6zqEzZX3dvpMXptnNBxBRuC1Gf/+MeJwb1nnBdD4BILkO39XTad06vujI5uwrogZDvGcLuDSct0IShlz/X6zgP9Hwlh3cXHf9VKd1+H30yi2iXDwAdgrPnJ6lNGdPy4M+dzf7Y0ptzcfoV3JVlcpM0fj+DROaMyeMThyQSY4zfH8zVQjgLT10QzengzCWPnUDVpw6PmpGt2rDpP/D/1YvS+cNfPknQs2ZHGc4e1QattuV0iys+nL7dyRskN1fXG2eXza/GzkoBDgC07Pfhbr3nB2kG9rjVNlaAO
 Jtf9linv
 l+ojDNkv4bU8BFUByzY+50H6vJRQkAMeVw4nbJ3eh5s6TvFmdrDmsQf5cl498LSel25dS/32mccQF/p1RBK13wR9O0DO2X8dED7YmmQ9lufUlbsbDsLuW/40FpK6nroOHDnALC9DmumTKZOq+gZYtubPO9PXzp66s9JXbTw8u7/D9AOgBYqSllfzm+1YD3eZdMM3edbfaUFCaxKSaCV+WPFT9jItpuu03/IkObiRzJtsAovi8qDLyvRs0QUWdfkdz4nV0iTF+0zFHZCKSkyrrqDcnMC1a2YBNzB8Y1VtX+4P1NWvocixE1LuFBFKGPSfynoj0NqyyiBPDni8W5EVhG+5e9YBGHbAFdF0KSjWj4oUCPv7wc8pLKigcDJBr+2nX16D5FqgLywH3KfFuVNmIKcfGh78rYFzrhwon4rKmTSUWgnSRDUFr0oLnMD/QDEDaRKCrIS8CwV6+cxeqyeZ5y4VuqGNZw0tE2bN9DoON+ltU8ClSKcczsYPIhmeezKfT7kgmyUFP9qVbADlN2z+NXywuoS2ZXc12MAgBkc5dov/R8fy+jaJoHLZJIqpxHluuhhih4Mo6V2n5i6EJYDIQXYNTx6pxINFehR+vaxef9siv0m9GTW1C8K21FVOj4uxuLt3+tsJo0qJmWlA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[long email here...]

On Wed, Dec 2, 2026, at 9:08 AM, Andy Lutomirski wrote:

>
> I think this entire sequence [EQS enter + exit] will be cheap enough that we should 
> seriously consider enabling it unconditionally.  Or *maybe* do it 
> heuristically where we only quiesce in the first place if we think it 
> makes sense, but I think it should at least be compiled into the kernel 
> unconditionally.
>
> If, on the other hand, we don't unify it with RCU, then we're starting 
> to multiply the cost by a factor of at least two, and maybe we want it 
> to stay conditional. Yuck.
>
> FWIW, this code can (I think) be fully shared with the RCU idle EQS 
> code, so long as we can make the same promises about vmap in the idle 
> path as we would in the userspace path.  That should be possible too 
> unless we have truly stupid driver code, and that's where objtool would 
> come in, I think.
>

I dug in some more.

Let's start this with a big warning, which I should have remembered earlier since the last time we screwed this up, I was the one who did it!

WE CANNOT DEFER IPIS WHEN FREEING A PAGETABLE.  It's not a code problem -- it's a fundamental architectural issue and it is incorrect for us to make this optimization:

https://lore.kernel.org/all/CA+55aFwfOavB9EEnhoXh95wRfCd3uC0SX_Th6s_38jZxQLKDLg@mail.gmail.com/

And let's keep in mind that we used to have a mechanism for queueing deferred work to be done on EQS exit:

https://lore.kernel.org/lkml/CALCETrWNPOOdTrFabTDd=H7+wc6xJ9rJceg6OL1S0rTV5pfSsA@mail.gmail.com/

But we also do keep track of whether we're freeing a pagetable, and we already flushes when not freeing pagetables for idle CPUs, except that we haven't actually wired it up for kernel flushes:

commit 145f573b89a62bf53cfc0144fa9b1c56b0f70b45
Author: Rik van Riel <riel@surriel.com>
Date:   Tue Sep 25 23:58:44 2018 -0400

    x86/mm/tlb: Make lazy TLB mode lazier

So all this discussion of whether it's safe to run, say, the idle code while we may have stale TLB entries is 8 years out of date.  We already do!


As for EQS, everyone seems to think that EQS is expensive, and we use it in idle where latency doesn't matter so much, and we don't use it for usermode except in NOHZ_FULL.  And little speedups to idle entry/exit won't show up in benchmarks (and no one really cares that much anyway), and NOHZ_FULL is only used by users who don't care about user->kernel->user latency.  So there's a chicken and egg problem here.

And there has been discussion of making EQS faster by weakening the ordering requirements:

https://lore.kernel.org/all/20210728173715.GA9416@paulmck-ThinkPad-P17-Gen-1/

Sadly that never went anywhere.


I think we can go farther than that weakening proposal I linked above, but only if we go all in.  So here's what I think we should do.

 We introduce a new mode, selected at compile time (probably as an arch opt-in thing) called EXACT_CONTEXT_TRACKING.  In this mode:

1. The API becomes ct_enter_eqs() and ct_exit_eqs().  Callers are responsible for never entering EQS when already in EQS and never exiting EQS when not in EQS.  Running noinstr code in EQS is illegal.

2. We make a rule: when a CPU is not in EQS, neither remote CPUs nor NMI may modify context_tracking.state.  When a CPU is in EQS, neither remote CPUs nor NMI may cause that cpu to stop being in an EQS (except that NMI may exit and reenter EQS).  (MCE counts as NMI for this purpose.)  As a partial exception, remote CPUs may modify context_tracking.state if the target CPU is somehow locked (e.g. hotplug).

3. The rules above imply that NMI must do, effectively:

bool was_eqs = ct_in_eqs();
if (was_eqs)
  ct_exit_eqs();

do actual work;

if (was_eqs)
  ct_enter_eqs();

4. The nesting and nmi_nesting fields go away.  Nothing needs then in EXACT_CONTEXT_TRACKING mode.  (This interferes with rcu_is_cpu_rrupt_from_idle().  Maybe we can just remove that, but maybe we can keep track of whether we interrupted an EQS and tell RCU about it.)

5. We do the weakening thing.  ct_enter_eqs() becomes a plain read followed by a store-release.  Note that, because of the rule 2, nothing else will modify context_tracking.state and thus cause a malfunction.

6. We change ordinary exit to usermode to enter EQS, unconditionally.  We consider making it conditional only if it ends up being a performance problem.  (It would be a performance problem if entering EQS always turns off the scheduler tick, so that probably needs to remain conditional.  I have not dug in to how coupled the dynticks code is to the EQS code.)

And then we DO NOT ADD DEFERRED WORK.  Instead we pause, review the code, let it soak in -next, maybe even hit a real stable release, and catch our breaths.

----------


And now we add deferred work for text_poke because it's simpler than TLB flushes.  text_pokes to anything other than noinstr code can be deferred, I think (on the theory that, in the new regime, we will never execute non-noinstr code while in EQS).  To comply with rule 2, remote CPUs setting the bit need to use CAS and not do it if the target is not in EQS.  But we need to be very careful: for NMI safety, we might need to leave the deferred work bit set until *after* the serialize so that an NMI that hits between the CAS and the serialize can notice the deferred work bit and do an extra serialize.  So ct_exit_eqs() does *not* clear the deferred bit.  Instead the various non-NMI-like kernel entry paths do something like:

bool was_eqs = ct_in_eqs();
if (was_eqs) {
  ct_exit_eqs();
  ct_do_and_clear_deferred_work();
}

(keeping in mind that enter-from-usermode, which is very hot, can just assume that usermode was always EQS and can skip the ct_in_eqs() part.)

and the NMI-like ones do:

bool was_eqs = ct_in_eqs();
if (was_eqs) {
  ct_exit_eqs();
}
if (context_tracking.state & CT_DEFERRED_WORK) {
  do the deferred work;
  // DO NOT CLEAR THE DEFERRED BIT -- see rule 2.
  // (this means we might serialize twice, which is fine.)
}

(This is totally irrelevant on non-FRED where NMI delivery is a serializing operation (very very clearly so on AMD).  But FRED does not obviously document it as serializing.)


HOWEVER!

There is more to the text_poke machinery's IPI than just the serialization.  It also synchronizes against smp_text_poke_int3_handler().  But now we come full circle: we don't defer IPIs if we're poking noinstr text, and if we're poking non-noinstr text, we do:

        if (do_sync) {
                smp_text_poke_sync_each_cpu();
                if (we deferred anything)
                    synchronize_rcu(); // <--- this!
        }

        /*
         * Remove and wait for refs to be zero.

Because we've already defined non-noinstr code as being an RCU-watching state, we know that synchronize_rcu() will wait for it.  Or, if this is too slow, we come up with some other clever scheme -- maybe we leave the text_poke descriptor in place until an RCU cycle and we only forcibly synchronize if we try to poke that address a second time.  Or we make the int3 handler recover by reading the text to see if it changed.  There are lots of solutions but I haven't found a trivial one.

----------

And then, if anyone is still feeling ambitious, we find and update every single code path that frees a kernel page table and all the kernel TLB flush APIs to track freed_tables just like we do for user mode.  And we audit the idle driver code and possibly update objtool to help out.  And we carefully set up a race-free way to do a non-freed-table TLB flush to a remote CPU that can be deferred (and not forgotten in the NMI path) and we wire it up through the EQS deferral mechanism.

----------

Or we decide that Intel needs to catch up to AMD and that INVLPGB is the future and we don't care about TLB flush deferral or about text_poke serialize deferral.  I still think that INVLPGB + TLBSYNC (on the executable mapping, not the temporary text_poke mapping) is adequate for text_poke *if we handle the synchronization with int3 some other way, e.g. using RCU*.  Even if we decide this, I still think the EXACT_CONTEXT_TRACKING thing is worthwhile.

(I seem to have convinced ChatGPT 6 Pro that I'm right about INVLPGB + TLBSYNC.)



Anyone want to try this?  Valentin?  This is a big project.  Also, Valentin, there is a lot in here that needs to be dealt with one way or another in any scheme that defers kernel TLB flushes or text_poke serialization.

--Andy

