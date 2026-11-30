Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C17C606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5HZM5sr
Received: by kanga.kvack.org (Postfix)
	id B3A826B05B3; Mon, 30 Nov 2026 14:55:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEC666B05B4; Mon, 30 Nov 2026 14:55:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DA1E6B05B5; Mon, 30 Nov 2026 14:55:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6A6306B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:55:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E3993140BF2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:55:37 +0000 (UTC)
X-FDA: 85492840314.18.7DC838D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id CDAFB14000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:55:35 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z5HZM5sr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of luto@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=luto@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796068535;
	b=BCqnXbw9nQa1GzlLHJWBci/di5VW6nlwiRPaBMYQ2QGKWlCghsAUmEbTDxqD+RYlaVOX4n
	w1ZtQliFHtUGrs9Lzim+JmwsykYsu0PImMHiK0ePZzVvB4JNzGCfRK6oMNv9NObNywTjAj
	q/hgjIQ9hdgBQ/gfkVj5Bic0CTgWdKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796068535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qu/wVtWpC1CEdcVxKVjjndxyL4cw1R1nnw4XOvvo4FI=;
	b=53f/lyRD/Aeakge2p10bqYEOQ+cw54tc7RnZgdhH64CMpSP/lsMDDA0BK6Eew9jTA+u/+D
	JdbMIzvXmE8UFiuv3AKA1kegrw8UCZJW9JmryZcOTFXZ8FQKefsBrIhVxc2uT2PaDmy/S4
	+A+IWrSP/gZyxN0ASb+JQPOxOynhD1s=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z5HZM5sr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of luto@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=luto@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D10E062068;
	Mon, 30 Nov 2026 19:55:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1F541F008A0;
	Mon, 30 Nov 2026 19:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068534;
	bh=Qu/wVtWpC1CEdcVxKVjjndxyL4cw1R1nnw4XOvvo4FI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Z5HZM5sr/GTkl/qc6M5pvTu7Bq7+8BjHkHHXUhro6xv1lFMtbsHY1m1zeFP8/xcMa
	 OaCDVTIS6N50nWdHKujuEO1Qq82mXwZWnEIPaURUi8KcMjsnZEquk1bGGbI4tWO7w4
	 7H5sqLEVpt6UqPJj4pmtIlmLtc7oy/alavVUN8aiR0Krd/ACY/KK3qyUeXdqiedHE9
	 o/0118BIfYVtdKYecXYWSDR88biFd732/k6sonjt2G/AARSLdMJ8TgPWRThCVh2Fp+
	 xhwMZKRBhJCOO7juZKsQySqXSEG58IbkA4COg1VZRsjajwIKwGQexm2nvbf1+RW6m5
	 GQoAEnTbiXAdw==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id 9776AF40068;
	Mon, 30 Nov 2026 14:55:31 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 14:55:31 -0500
X-ME-Sender: <xms:s9QNa6K61SSwKKbYyIu3gLxvrXvo6cJsfqpuQZo-PZYCwyO7Kr4Nyw>
    <xme:s9QNa8_WlBnjttyzBWM0i44WIhVzopF-K9NhfpINSf3Yol_zd80zUbzzv_3nzyLih
    wqufZHvU4r0miLpFw6Apf_svNZCuFqlXo1yZEmob1EvbMNNI8wztCYB>
X-ME-Proxy-Cause: dmFkZTF+xr7Lnnzq97lxKUIW522mMatso0FPJw04e1BuJCHEkrRqtly2yoj5qrNJP8Hapj
    WFJatagP98XoLosG3vjnYdUlIPaa5wcrWxRQ2qZumdyG272AQGwNrdzSaYF5WVJloV+nva
    S8Edp6fFzVcTqEsHe6FyyKjr5uMh/hAt1DhFFcumndlfhtCs94oxkcSVZZDDiz5yxq9IzX
    QdWUjMzvTqTHo7bPNXFPj4pMD2ZXM35oLhh4Kx04BvQjSZADR+lKXf8+cEgw8WqdwnuS/3
    j3dyWUQ7RYAoG3lS+YxeMorItzwdSmICDuLNuSZ6AsGNNRGpKMr1weBQi/dhMgTuWGDwO+
    J84XBBwhoRgmpOU16srzCoYipSmxunjjuEd1l41cEZrtGp0pIdk72CrspYWofrduyUBY01
    SkQCC4Jckcizj0eOS0tfXowHN1EdEfXMMX+n9Xf1565YazjUkRxAHwqVivHeQH6cajp/aF
    RttFQy4fjVzfMXVgCgzalsZfmBGcc0xPyDKxEgpq788vnpSiutcDxHt3b8E1vON8jhr6ll
    GGRWv3pNcADudW0oslncj6aPrlHXPYtGLvS/7imgmrlNo8c1aje9NIGVYUl0GVtuLsBJWv
    YjF6Sz2RIb4TbVjhbvZV7zd1ghxVNBm4W3y9lBAgnCe4H9xALGKynGebRdqw
X-ME-Proxy: <xmx:s9QNa1s-oDIE845Jr2TLXj96GrqVpOzVFRK1Cl8LJtyru22p0hYXzg>
    <xmx:s9QNa05RjPsR2knT4AaSenJbLQJVjJRwA7z-Q2E2TD6QEEN0xvs1hQ>
    <xmx:s9QNaxnp4ZFJC8_QM8UEFPw-Y1qi9pkHZNnrg3EMoBnZ2_kk4KsM1g>
    <xmx:s9QNa7epWBYj-lelRK8G9sZo6NZ7-UgE4MHU7kWAA8cuTkVuUtCtNQ>
    <xmx:s9QNa3Q8qZeJpDqtd7USXf8hiYHG-VyrOb7k6Kn1YEdU7WATwLbUZxGj>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6BDD3700065; Mon, 30 Nov 2026 14:55:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ag4FU-lxcIVg
Date: Mon, 30 Nov 2026 11:55:11 -0800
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
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
Message-Id: <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
In-Reply-To: <20261127201221.434876-1-vschneid@redhat.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: CDAFB14000E
X-Stat-Signature: gcziwmdamcfct9fpjao1ajsapu6mf95h
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796068535-869947
X-HE-Meta: U2FsdGVkX18rlhhLF7sal+GltlOeIweLqxz4FlpXdjRX1cUbokZL2X/tv4xblumPxwCf+x6Hl/AxetbOFQBHtr/TMjLIcM29fBsbc1mBpKTgfaZN0MdQQbUKQSUnDg83qKsPg0t2r1oAa7SuSAfxVQxmFafEkrmzkXQzhPmBQKQ9KpeDEORHAMg8P1kkuu/1a3KcCq9J88cM3kOmXR/zDdGh7ZFccI7FxEEvaMM3rQz40VyBPrjEp6Pd5OVO8m6WzFg0edUQaHEO3OfMZXH8GAO0RNmG7jbzBeqL4rYviH7Jw95i9z0QE9t0V5MOOUDpAR2Aak3W0t79ejI1p1nEOLPoHg98esnfkEu9JTKSGWCRJMzoUPJ4G8QCQ3Md5IUp8KST71X8ELvIyL3jsab69CK4QP78eduD3xfQkpvT2YszEQGd120ARknrkkNbjuBKjctIPWql+JhllGtOPzYPs3PEYwZv69pFiaKZyxDB6uGZUbBrd2mWcBs7TdnkTzy/PtpWsWyoD37Q1APZKm7L0e+WXiM/trMfqYU9EQowP/7a9J14nG0VTL2XpVZ5wAstef/zH1oUG/UPxRwdSY5U2oeGHm5bvxkWZJolCapjq5HAAy6RSkym2wJw0+eKSjyrfzgArFv9O3gqr2RsDxWAoIO737LB3CXmow4DbvRo4Gda6UgBjgobpdKcSOkrVzORgJCfW3DuCa6E2g4JmIF/o+4eB1BeXG0RAR+l6I26yZ+cNqAk9rf++pKgv0REIp56+XUvgCljUabkT1OJDPRJGJoqwHfrit0jW/DZhUkG77IZTDFD1lVc23ZOMW+ZZm5ZTMBR/YzZN1ap1Ql5oShtDfAD2UhfuEKU6Z05XFQetPsZoBcOD/VBNB0gTUf8w/+figxsg0VtsQTlND5Y3+akOudZ1lVF1rZuA/Ah5lMbLv0JMYu2Qm5t8kAHA7ItmUpqU/mvBeLvItsJXO4VjDs
 rIjaaqWw
 0sZVry1iGkOWn+M9Bx0DzckCniZMzGEUa35TSA0tWd0O3rBRV8v1fuSU9xU+TrLUAWjBJ0Jsu5GMVk61Nl0dfJJQ1HWGNpyYvgcJ+H+zRELqHg93Ibd4qEies97s6//5zDiedazwSc2LjsTTB2jax2bF9SUPfGy0m3nBuTLTCvNtPrDSR/1AzJJagCZZtT0PZYxfjNrbIe4UNtXS/3HuG3dpge+tgBTqNPKgmUpt8G8iy4rTaOXem2Cr5cyC/tSdcQTl3ANbOz4HkX0143MKCIN2PCDpfaR8LO4BP8YusCR5L0sX+xf9F4Dn3d2yBUb2ZCoOs7b/K7ctE62yAB2IL6pZ4kXq971xx0Z8z/Qz1DFX/RYYkblOn1lWuCr97lA/4XXBCtOxOBvO5rWh2pTQdmVtiAlsMt5ogDij0sE2O8cH1SesbUOl2SMwPfqTwALVEjOJl5DvSI9Z+bm/3seA8wyXSqYl6Afk4WxVNDrs2puoHCEyKgp/Sy3cGp5c2MY/PPD04TnxM1rk5z1Ug5QTT+A+VekbAH6ZY/zc2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026, at 12:12 PM, Valentin Schneider wrote:
> Christmas comes early this year, here's v10!
>

> Approach
> ========
>
> The heart of this series is the thought that while we cannot remove NOHZ_FULL
> CPUs from the list of CPUs targeted by these IPIs, they may not have to execute
> the callbacks immediately. Anything that only affects kernelspace can wait
> until the next user->kernel transition, providing it can be executed "early
> enough" in the entry code as a postponed operation.

So I had a thought a while ago that I called "exact CT" (exact connection tracing).  Basically the idea was to promote CT from a sort-of-specialized realtime/nohz feature to a core part of the entry and exit path.  I probably sent some emails about it.  The complexity (aside from rearranging a bunch of code) sort of boils down to needing a kind of unfortunate full barrier, and it goes like this:

transition to user mode / quiescent:

we set a percpu [0] quiescent flag saying "I promise that I'm on my way to userspace [1], and I will not access problematic mappings or rely on RCU (or, with your idea) run deferred-pokable code until I transition back".  We need accesses that logically predate this to be logically synchronized with anything remote that reads this flag, so we make it a release.  No big deal, I think.

transition back from user mode / quiescent:

This one is far trickier.  We're going to clear the flag.  But a remote CPU needs to be able to observe that the flag is clear and therefore not IPI us, which (on every architecture I'm familiar) requires smp_mb() or the equivalent.

So I think we clear the quiescent flag and then read the "did anything happen that we need to handle bit".  This could literally be a write, smp_mb(), read, or it could be a CAS (and I haven't really contemplated whether it needs to be a sequentially consistent CAS on architectures (not x86) where this is a real distinction).

And here's why I'm bringing this up.  The unquiesce sequence is kind of expensive (tens of cycles! we used to care about this on syscall return!), but maybe it solves your problem too.  After all, a deferred TLB flush looks a lot like a deferred serializing operation, and those two look at least a little bit like a remote CPU relying on us being RCU-quiescent. (Okay, RCU really is different, since we probably want to increment a *count* of quiescence too, but I think this can be made to fit in.)

And one thing I hate about the current context tracking is that it's sort of glued on and RCU-specific instead of being a real part of the entry/exit sequence.  But maybe it's actually time to change this.

I call my idea "exact" context tracking specifically because I think this stuff should change:

void noinstr __ct_user_enter(enum ctx_state state)
{
        struct context_tracking *ct = this_cpu_ptr(&context_tracking);
        lockdep_assert_irqs_disabled();

        /* Kernel threads aren't supposed to go to userspace */
        WARN_ON_ONCE(!current->mm);

        ^^^^^ excuse me, what is this doing here?

        if (!context_tracking_recursion_enter())
                return;

       ^^^^^^ the x86 and generic code do not have recursion confusion any more

        if (__ct_state() != state) {


       ^^^^^ the state transition really should be a foregone conclusion

                if (ct->active) {

In the bad old days of the entry/exit code, we had lots of code paths that didn't really know the state that they were transitioning *from*.  These days we keep extremely careful track of exactly what's going on, but CT never got updated.


I would be absolutely delighted to help review this if you write it :)


[0] We have a weird tradition of actually using per-task flags on the current task for this kind of thing.  This particular use case might require either annoying remote acquisitions of the rq lock or actually using a percpu flag.

[1] There's nothing wrong with aborting the transition as long as we still do the reverse transition.

