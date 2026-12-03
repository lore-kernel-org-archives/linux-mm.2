Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDF03606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTva1xRr
Received: by kanga.kvack.org (Postfix)
	id DB00A6B00EF; Thu,  3 Dec 2026 12:39:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D622A6B05B1; Thu,  3 Dec 2026 12:39:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C77486B05B2; Thu,  3 Dec 2026 12:39:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A88856B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:39:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2BE641C3F9C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:39:56 +0000 (UTC)
X-FDA: 85503384792.29.3032422
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 5DE89C000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:39:54 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTva1xRr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of "SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796319594;
	b=fr4t8wbs6eJcCigF0cw88pahb2UEIxmhtZgvBwy/sldu6ziPk1I+i6HaR2DbpTXIbR6R07
	v0V5wuLgU090vM/qpILKIu/4Q/4BHjtKVLzExqlZE+Hud0RNKeK+9LvGqYpbNceMOthVsK
	MfVcxCVY1fIBxaBa124pdBURLPEkkrE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796319594;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OnqpdyhESKIDEev66tOX8dFiZucGe3NhMTlL36dw5ac=;
	b=ffRbP+QLfKzjHBSie63uUK6dYCTHO3SjrFfUQ1WEpb918oUKj45TEX1qekQDtGDyhDVNxG
	lVSoJpDNwE7xZg8FsOq57tFEmZr7zCmDRuZjF85zOVJQsMXvNnkybPEmSVzoPsCkw+nhYb
	8FAmdfs7Vu+fizZtbf4BRUgbYQGlqYA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTva1xRr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of "SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=RbF9=JW=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org"
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E656460CF5;
	Thu,  3 Dec 2026 17:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5B81F000C1;
	Thu,  3 Dec 2026 17:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319593;
	bh=OnqpdyhESKIDEev66tOX8dFiZucGe3NhMTlL36dw5ac=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=mTva1xRr4FFUebH22u0Sjo8hpd3Ym5jiah3Vw27JH88xR8i+5jRC+MwzpsAZWpPvc
	 dQ3oM3Z9Bza3wCU6hXvCO9HKdAVsEiTlR2qtRhTMzSUZYTu4NtB0yfL9LNVsdYvPfL
	 INi5pxFrdufnkHvNRoNSUZcJvZyUqqRTzRO9s9yo1xhyi8InJq9q0MvfmgyVA0jHLr
	 WhOBCScEXTCsLSubOOcLRlheEoADaZjZJ7UJXdJtgdAyAChCASV1hziuXmNMssiGrO
	 AXO8qt9VEG1p2p59ivhrcG6XhVHs2jc7Gwik6KpkexkMXZV3ZhSsSG3QPu8isL6POw
	 lFFZ++pCWdqQA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 53963CE06FF; Thu,  3 Dec 2026 09:39:53 -0800 (PST)
Date: Thu, 3 Dec 2026 09:39:53 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axE2JCDKYtHkXh0r@gremlin>
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 5DE89C000B
X-Stat-Signature: 1r4cpdpy89bbet3ab1989rwkrh8r1bfk
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796319594-448257
X-HE-Meta: U2FsdGVkX19LISlBE5iYCEmoO5iWlZVk7mWqj7Aih83WUO+miEhhREPM9DLCiwmv7WP3SfNJjOhWfIFkZZoceLB3y2QnQgU5lv6xkqHhBDV0N1W4qqH2XnHK3wTB53YZVtLedLcnUrDKsD6Pf1EgxL8V3HBbEcq4lU2tLsjYRzenk/yAJKvWiWNIkiMbMV6kg1kkgcQaRlWmPzgLVnG0rFzLhGg1Il/wqpgjnnDGaloA5Co3dcVBfLU7JJG6+FAogCV8FNJ+GAsNg6h4TbL8dGrT5vQ3I0yRVzZvu9hVfn19Zesef9UX+vcMdRT3aR8FmciQ5m0bz0wpHUMTq9cXsAIsRrNwoCVs3/O1yHMnIYvvGvpkLs4plKiwTRhP1aQF3hI2dmuSfMy7dJ7msCL1QF/NbS8AOrpir7UUNZH/+L4Lm2XVByF5vYkdNFl9PWdN4QxwsiJ99py3gcFcuhEKnVl/RsnwfNCD/FpED4gYvFOKrq563lK2TNnwonZMyyEwdiNSB2D9ssuCcVrpsLgXqC6j0aM8TafH1ysJhFzdmsShFwNpwNO3n6mlAkLr8F5ewSTH64/P3jaMRN94+YenIix+Um33lv+yzbO7SCc79u4KUOEnocN62wlC70ZouClXoKiHK9WWIux7YIxuav5NDqXEof+LI38rBnhehO7Y5fBmV0P8EOhQ3bkWNbrduVVJJSwOVI51eu5bGafwbV3Ivdya9hJsPdveZXKTpqYnfYKb5oB6aIPxFhHKJs9sW2PYLc23Rry+0loR6Ct2PG6yM8M5LvpgdbWBzk2FFJ3BFd8D4qgegbeKNRqGISBb/xhXlCKTT2x4zxDWnaPJgYIDsynGgvDZ2ZqJskvYCOvv0UaUx0Ose+KarHJdF4ak8GfwVsKDqIyiOJE80fvepgbp9Lr3G+obA/4dF3DVjbBNx0jDn7v2wIMNACLEy+ZmvAWsDEXNUO+yzpR/jbZPOts
 aRZ2H/Hn
 9jyDNS/OliYLCrMbEo4HglN4GFlqXVFqMfawLWwVfUqQOVuqr0qkg3Wu6bj68FsstbJgWVnqVHCXKa/HQ9a5UbxDZxu5K/isJEWZIIZLHYj0sfMzg5cpQpXhF9ZPuUp9cEcq+DsbirzLCEo/YRuiOC2OksL3pzsmRfdQazTw2PnRZ/TjY6HVBi3nhFCsLUaY2Os0jN8jvLlY2y0NDyW/yPezvgHO/Dswkfnc+QhlxNqs4ZmqT7XIrd/39UebTwgeKPUnI810l3Qj9At1YOGsnLf3gr1Awh8swQx2ep9717xA5MrU3HZBoi0S1RzbcopYn9mkdI3BIaQAqZHktGByjKe03ylu5TJ2qwAdGx+2Y6RJVJJSMt/oNj1vWfRVQ08BvJLerCpfgqrDmytY8b8qvd3gd9ogR414wiGtmpiL6jJkjYghs3axLSL/5D0/MDtJ2pnsnVWYuulQTicEZnFOX9ajTHn6vDCqwBskFzWlJM4UuaI647uYsAYgfFfqCzOIalXzpLMOLTRNlat0J8HzPc068meSeeH9UTVcuHpm9LtkCn8W3TACzisGvlNDTfT6RDywSdoauw2IyHCFymrXLLlKAjZ/5Gek29UxYfuez7elO5xXtOWeUuXgiJRTtGpsKsgU6X5Q50kPw2JIECPO+EOH4fKn/GvW5jdpaqqICN2KyVADWSc4yMxFH7LVdJlzgC1kFOfUzlPIR5hnC8ROnYCYiYLVxiAgxhbMk0P/I/wrRWvq4aLvZtr9I7R4EvrmEyyXBgVJgWTfA6yRIKVe8o7x2q5tiwzB6leutf4ddVCCkBO0TTU4nSpN+q1Oaala5s8pXe14IPIO5SVF57Cdt3Xlgxq98CiugVI+LfdwpJZj862IRF8knnUnSPoovSVon0EWOlIYiZX03K0Sy8gAUTFXcoskOhZuz63rESlFP0PK+4qk6jO7HQ3knLHpZQL7KCMV4AxgKf3VOWdAlVSw+q2yktGeG
 0Wf0GyiM
 70vN8l1A1NfUrEUdnwH7iQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:24:37PM +0000, Lorenzo Stoakes (ARM) wrote:
> OK so for this one I think worth bringing in the big guns, i.e. Paul :)
> 
> On Wed, Dec 02, 2026 at 10:21:47PM +0100, Michal Hocko wrote:
> > From: Michal Hocko <mhocko@suse.com>
> >
> > OOM victim could have released quite a lot of memory through rcu_call
> > path (e.g. page tables). Call rcu_barrier before setting MMF_OOM_SKIP
> > on the victim to wait for those to execute before the oom killer is
> > allowed to pick another victim.
> >
> > Also move MMF_OOM_SKIP in exit_mmap path after page tables are freed
> > to capture as much memory as possible to be freed. This is safe from
> > the forward progress POV because oom_reaper will run concurrently in
> > case the exit path gets stuck. We are going to see less memory freed
> 
> Ah OK sorry I only just read this, but commented below.
> 
> How certain are we of this though?
> 
> Both calls have no timeout and both take rcu_state.barrier_mutex I think so I
> fear that actually we _might_ have a forward-progress issue here?
> 
> Have you been able to somehow pressure test this? I hate to say it but AI is
> pretty good at coming up with this kind of thing and iterating on it.
> 
> We should definitely tread carefully here anyway.
> 
> > by the oom reaper because it cannot tear down page tables directly
> > but that should be acceptable.
> >
> > Reported-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > ---
> >  mm/mmap.c     | 19 ++++++++++---------
> >  mm/oom_kill.c |  7 +++++++
> >  2 files changed, 17 insertions(+), 9 deletions(-)
> >
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 4cb18b217048..0b19c720473a 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
> >  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
> >  	unmap_vmas(&tlb, &unmap);
> >
> > -	/*
> > -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > -	 * killer will only skip this mm if it's already freed all it can.
> > -	 */
> > +	/* Free batched pages during unmap_vmas ASAP for oom victims */
> >  	if (mm_is_oom_victim(mm))
> >  		tlb_flush_mmu(&tlb);
> >  	mmap_read_unlock(mm);
> >
> > -	/*
> > -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> > -	 * because the memory has been already unmapped.
> > -	 */
> > -	mm_flags_set(MMF_OOM_SKIP, mm);
> >  	mmap_write_lock(mm);
> >  	unmap.mm_wr_locked = true;
> >  	mt_clear_in_rcu(&mm->mm_mt);
> > @@ -1334,6 +1326,15 @@ void exit_mmap(struct mm_struct *mm)
> >  	free_pgtables(&tlb, &unmap);
> >  	tlb_finish_mmu(&tlb);
> >
> > +	/*
> > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > +	 * killer will only skip this mm if it's already freed all it can.
> > +	 */
> 
> Shouldn't we say this is paired with oom_reap_task(). Is it right to say that
> Paul? :)

You could say that an rcu_barrier() is paired with every callback function
that it waits for, and also with every call_rcu*() invocation that queued
one of those callbacks.  I hadn't really ever thought of it this way,
but it might well be useful when documenting and analyzing the code.

> > +	if (mm_is_oom_victim(mm)) {
> > +		rcu_barrier();
> 
> So this is a fairly heavyweight barrier I think, it waits for _all_ in-flight
> call_rcu() callbacks to complete.
> 
> Reading the rcu_barrier() code briefly suggests it does a _lot_ there.

Oh yes!  ;-)

For each and every normal-RCU call_rcu*() callback that has already
been queued, it waits for that callback function to complete executing
after having been invoked.  Among other things, this waiting time might
include up to (almost) two normal-RCU grace periods.  This waiting time
might also include the invocation of millions of RCU callback functions.

These are extremes, but they could happen.

> And this is a super sensitive point - will this always result in forward
> progress? Could it be significantly delayed?

Normal grace period latencies tend to be in the tens or hundreds of
milliseconds.  And RCU CPU stall warnings happen when a given grace period
extends for more than 21 *seconds*, so long RCU grace periods can happen.
On the other hand, grace periods this long are (and should be) treated
as bugs.

> Are there any lock dependencies that could be problematic?

Given that you are asking this, I am assuming that if this rcu_barrier()
gets stuck, reclaim also gets stuck.

You are not allowed to acquire sleeplocks in RCU callback functions,
and you are not allowed to hold spinlocks across an rcu_barrier(), so
at a high level, no.  One theoretical problem would be if RCU allocated
memory while doing a grace period, and the call to rcu_barrier() blocked
the grace period that its callback functions were in turn waiting on.
And there might be something like this that could happen when a CPU
was coming online for the very first time, especially if that CPU was
a rcu_nocbs CPU, which needs kthreads to be created.

No locks involved, but self-deadlock nevertheless.

So maybe make that rcu_barrier() execute asynchronously?  And/or do a
synchronize_rcu_expedited(), also asynchronously?

> > +		mm_flags_set(MMF_OOM_SKIP, mm);
> > +	}
> > +
> >  	/*
> >  	 * Walk the list again, actually closing and freeing it, with preemption
> >  	 * enabled, without holding any MM locks besides the unreachable
> > diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> > index 6ff1e93ec6e3..e0c2e3e647aa 100644
> > --- a/mm/oom_kill.c
> > +++ b/mm/oom_kill.c
> > @@ -628,6 +628,13 @@ static void oom_reap_task(struct task_struct *tsk)
> >  done:
> >  	tsk->oom_reaper_list = NULL;
> >
> > +	/*
> > +	 * Make sure that pre-exising call_rcu users will get a chance to
> > +	 * free up memory. This might have been exiting task itself as well
> > +	 * so call this before we hide the current victim from the oom killer.
> > +	 */
> > +	rcu_barrier();
> 
> Similar comments here. Paul what do you think?

If this can block reclaim, same comments as above.

Assisted-by: An allegedly well-trained biological LLM.  ;-)

							Thanx, Paul

> > +
> >  	/*
> >  	 * Hide this mm from OOM killer because it has been either reaped or
> >  	 * somebody can't call mmap_write_unlock(mm).
> > --
> > 2.56.1
> >
> 
> --
> Cheers, Lorenzo

