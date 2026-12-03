Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA152606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKR+suwB
Received: by kanga.kvack.org (Postfix)
	id 0ABA86B00EF; Thu,  3 Dec 2026 16:36:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05D026B05B1; Thu,  3 Dec 2026 16:36:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB43D6B05B2; Thu,  3 Dec 2026 16:36:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C5DD06B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:36:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BCA21A0184
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:36:53 +0000 (UTC)
X-FDA: 85503981906.19.F42513B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id EA3CB180005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:36:51 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cKR+suwB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of "SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796333812;
	b=PAUjdAi6hlkscd/thNN8MR8ixqSJdk0hkk/PNqJmTyjcqRNn5znjiLV5T67nrbX6LaI7Yi
	QeCmygChCvoSuSL71QUjcY3R/r9BPPMjEeffyhQhj5eqzMdZEQIQ6s/u7rIwOlFLD9aSdB
	aeUjhQn6fheHZyoHKUNfyemgV5cPWM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796333812;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GLu2VRArok/F/eVVlVa0yxeOJjm9OKATV0pRJTVlD0k=;
	b=xt7eD28GnszmN6ZgbCiSUb7DKXr5Z/6CuIe0tPzRlCbNPQREWfO5KOEhgNqNpgwFqbReMb
	3IJduDIMYTVyXlLFZ7VIm/yHy/5a0vS6Dpbq4cxlgJtLDp9HSgBR5k4HBVPx3zeRX+6YEx
	raCYQBAO+ldQfqteqtWgM3GZxn/v9kw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cKR+suwB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of "SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 208504532D;
	Thu,  3 Dec 2026 21:36:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F22581F000C2;
	Thu,  3 Dec 2026 21:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796333811;
	bh=GLu2VRArok/F/eVVlVa0yxeOJjm9OKATV0pRJTVlD0k=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=cKR+suwB4uhWDMPs1rdF+FV1PgF6hwgwwqiZcV5RNqENCij2BRinp0ptTj6pea4oW
	 44FHLiJN8CU3XFP0BpSyDSiJEnrj0fcXMkcjRzExexUau4r1ARK4jFQSZsYkPhXfae
	 4Iiko+Jffe3e5ULWeW99lzQuvR2473PT7UEDHvSR0ZP1QDS0A7M0pOxUFoThxvwflY
	 +DkFPT+nzubdih1ZRA+0yIILuF9c4hkU38I0ngo2gaP9Sh03/1vlT6lDUBHoQWXLM1
	 NhI5DncraYUpZoNyM/EUaJ0VIg3SpsI1XX7kOcdOdlrARS2y5tXtjAn6I9KaxAAN3G
	 EYKQgWF8lZ3Gw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id BA5FBCE08CF; Thu,  3 Dec 2026 13:36:50 -0800 (PST)
Date: Thu, 3 Dec 2026 13:36:50 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axHUMPDrfaKgT7VR@tiehlicka>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EA3CB180005
X-Stat-Signature: f8y5refwfzstaoak5ct7kcrg3h634xr4
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796333811-275438
X-HE-Meta: U2FsdGVkX1/RbgCrg7EJpZkhlZBOPmFfdLH7SNkYbHw7ZovwjAhXUqGTuw2e7lbtLCZRLU4Vhlcj8N3IWWgl+OuReMExVkqVwn5QSjUz4zV4uqY1txBgOaHOcbVzYoCw/w4KbbFvDL4lkbtx7/pHP9eyJxVsBxlsKVYuinD/YWSc/yNbk5qIDwpNXbIYj1srENDIO46vA6Fke3L1KDob55uPmlSLLb7yYHGBs4ZVNemS7EkALLIbYnx4N1wGVLjEKwgAcTglnDW/C/WGzXLth86S9JTkS1wIDrKWyFsx5Q5Wq8cLMWs6vvY3ygaqJGJA5P2UDhgZGaswakQU8xWx7fVHarXyKuaBqmeHADyGp3chCUpmo3JvkOTdOL91lLDQP73tH4VRn0VRW6SYHlyKB7sZ2YyCoXvnxVvYa7a4XHIAYNs1hkrCnJ70uNRo6ui+4SMpxfvh+3R/ZpRISAfPiN/KG/PG0gKVQJNNgyh3TI2ZeA9qUY/rYbUADxcdUO3dUaQ3w9hmba/6KVDeEJV9Wgu72mMXdoiXLydfO37MO5h6E1yzEO8iNyJV+QbzF4g8s6XAXeGu28hrt4k+h+As3nfnP3YqEh8ljlBXbw4MqrHq7Gd5aQRLTyVlAVsFcr/An6/P8jncsyhYPY9p5II1w8wQcCo0TxXdo5BKYE8YrTcJkVMU0tQtaWmWN5/oXty30tgWN1JgqhOsolvvsOPI9gmDdnWEx0hLmMf6EgnWkFRRbmH6j0HUSpCYY26tK/q0a5fWG7XkaqHzGud3vqKrvceCdcJKzNGB7iuWCNv+VO/+Mc1yer0Mc6ERHav32dhXCiuvbx2HawyKLXcDZ6Qw0o7wqPv/R75o3VzUoQVH2rN1/t9NXhjXVUayNTIlxr8La4iFnXB0PITo4ZlEKaEHUCXpHV2iS9IzezR365r9O5b2ys9kWUBaFZAdKFN6u5BOMdQLo5muvys/xr0G0du
 2dZQpuX2
 Zq97WcvZi/qj93RlxQa4mfBWet1HiTx56IMgnVA9OOTJLmELkSGXNUofnhXfJJCqtL/wfDGd6QUBB4MbbNUq0d7dcVFVXGJRIILIPQ/pI0TDlMaBu79n84j0A62NSrq77l7ALeOE1tR4TbyCpTVWl+6g0YSae2QzBTNCa0tNe3mMXNm0p66uEFhrdUve6Jo2/4JFYX0j27vQs8OHqE9KYmAhzUV6CfHawuRNzvLO5L6Eh8uWNaPmCt+HdvVoyXDCOKna198GJ2zXya/NAH1MjZyJ14na3OxEQ6a9YZ6BB+IdaVPKbtpGUEeCzSaFLz/bDHnqiQpqEcNw87aBYvDwvGkZOgN7ZXiMGiaYiRP8PlrBYzytsW/loFgVmxyosmh+rgFM2nW6ZXpBdMOpD3Rg+VFUcytXCCLSMS+l7OT1c6T50Jo4myCX/sO2SZqfMVtcstkuyYb7eyh66a7ShxV/iBesJWcukYJb8KYrXUJyg9+hbc7PKnMOXFI1D8TvlAsBo1RTrrWmQ4cStuQ3G38uRQsIKACYePPnTIfDr7qbA6woVNc5oVk/X1SBHyKspyTBwPUy0iFNPrLNa3olEywyFl9bAsSgG5wQU37RsiyfKGmlsoSzOd7/kxK4obVVbO0B56uiriGDUeBIe4zpyVrA42ZZLh5Zp+LbSRO3Ejv8RQrmCa3yav9QD4/ULwYIm8CKim5g5oWd9Szs0u392XrnkGtPo02vgNVboKKrIqtRqOYmTRE51Or2X0zd1M8pb0r0/7IneM2gDCtNoB8Qd9ryM1SKSHslMgOP3brR/PLxAkxglOwVDOqbNNY+1h1OAeuXSRpbhQ7UZBPgfFnZPFrQ7AGaCLbjDrnSdBmssVGb9Sjr+wM8E6dqq08KcneokUxhi2ncRTbHrca5iiz6YkvElSUiUe+7trtCuJ2b/efbq7glJoKk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:42:24PM +0100, Michal Hocko wrote:
> On Thu 03-12-26 12:02:00, Paul E. McKenney wrote:
> > On Thu, Dec 03, 2026 at 07:11:39PM +0100, Michal Hocko wrote:
> > > On Thu 03-12-26 09:39:53, Paul E. McKenney wrote:
> > > [...]
> > > > > And this is a super sensitive point - will this always result in forward
> > > > > progress? Could it be significantly delayed?
> > > > 
> > > > Normal grace period latencies tend to be in the tens or hundreds of
> > > > milliseconds.  And RCU CPU stall warnings happen when a given grace period
> > > > extends for more than 21 *seconds*, so long RCU grace periods can happen.
> > > > On the other hand, grace periods this long are (and should be) treated
> > > > as bugs.
> > > 
> > > Yes, I guess it is expected that this can take a long time. And this
> > > particular patch adds it to two places: 
> > > 	- exit_mmap for an oom_victim
> > > 	- oom_reaper
> > > 
> > > The former is dying and if that takes longer while it is guaranteed to
> > > release its own memory from page tables which are freed through RCU then
> > > this is good. We do not even need a guarantee of a fwd progress here.
> > > 
> > > The latter is more sensitive as it needs the guarantee of fwd progress. 
> > > Although it doesn't hold any locks explicitly it ensures that the
> > > currently selected oom victims will be torn down - either through them
> > > exiting or remotely through the reaper. In either case they are declared
> > > MMF_OOM_SKIP in the end.
> > > If that takes longer then still not anything really earth shattering as
> > > long as this cannot block for unbound amount of time.
> > 
> > OK, good to know!
> > 
> > > > > Are there any lock dependencies that could be problematic?
> > > > 
> > > > Given that you are asking this, I am assuming that if this rcu_barrier()
> > > > gets stuck, reclaim also gets stuck.
> > > > 
> > > > You are not allowed to acquire sleeplocks in RCU callback functions,
> > > > and you are not allowed to hold spinlocks across an rcu_barrier(), so
> > > > at a high level, no.
> > > 
> > > Thanks for the confirmation. That was my understanding.
> > > 
> > > > One theoretical problem would be if RCU allocated
> > > > memory while doing a grace period, and the call to rcu_barrier() blocked
> > > > the grace period that its callback functions were in turn waiting on.
> > > > And there might be something like this that could happen when a CPU
> > > > was coming online for the very first time, especially if that CPU was
> > > > a rcu_nocbs CPU, which needs kthreads to be created.
> > > > 
> > > > No locks involved, but self-deadlock nevertheless.
> > > 
> > > Could you clarify a bit please? So this would be possible only during
> > > early boot while hitting OOM because RCU internals would be blocked on
> > > the memory allocation which cannot be resolved?
> > 
> > Also when bringing a CPU online during runtime, potentially.  There are
> > some oddball configurations that bring up only some of the CPUs initially,
> > and bring up the rest later.  One way to do this is to have qemu and
> > the kernel have different ideas about the number of CPUs that exist.
> > 
> > And yes, my concern is that RCU grace periods are blocked on reclaim
> > while reclaim blocks on an RCU grace period.  But maybe this code is
> > guaranteed to run in its own kthreads or similar?
> 
> Yes, oom_reaper itself is running in a dedicated kernel thread. Is that
> sufficient? I thought we could have an indirect dependency chain
> 
> RCU grace period			oom_reaper		oom_victim
> allocates memory						[blocked]
> 	looping in reclaim		rcu_barrier();
> 					[blocked]
> 					MMF_OOM_SKIP

Good point, RCU would need to do non-blocking allocations to avoid
that dependency chain.

> > Either way, I freely confess that I have not traced out an actual
> > failure scenario.
> > 
> > > > So maybe make that rcu_barrier() execute asynchronously?
> > > 
> > > Well the thing is that we need to use it to order MMF_OOM_SKIP setting
> > > in the oom_reaper case.
> > 
> > OK, that would rule out asynchrony.  ;-)
> > 
> > > > And/or do a
> > > > synchronize_rcu_expedited(), also asynchronously?
> > > 
> > > As this is mostly a best effort to ensure a lot of memory is not sitting
> > > to be freed in rcu callbacks then I would much rather just drop the
> > > rcu_barrier from oom_reap_task.
> > 
> > The main advantage of doing an rcu_barrier() would be in kernels built
> > with CONFIG_RCU_LAZY=y, in which case rcu_barrier() would "motivate"
> > lazy callbacks, potentially large numbers of them.
> > 
> > On the other hand, RCU does a shrinker_register() in that case, so
> > maybe those lazy callbacks are already covered.
> 
> That only involves k[v]free_rcu ones right? So for example page tables
> wouldn't fall into that category.

This one registers lazy_rcu_shrink_count() and lazy_rcu_shrink_scan()
in kernel/rcu/tree_nocb.h, which look to me like they are dealing with
lazy callbacks.

							Thanx, Paul

