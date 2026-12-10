Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EB49606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iq/qRGKo
Received: by kanga.kvack.org (Postfix)
	id B21166B08E6; Thu, 10 Dec 2026 12:34:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD1A76B08E7; Thu, 10 Dec 2026 12:34:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E75C6B08E8; Thu, 10 Dec 2026 12:34:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B7B66B08E6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:34:50 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 11182807E3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:34:50 +0000 (UTC)
X-FDA: 85528773540.10.E635F72
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 59DF520004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:34:48 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Iq/qRGKo";
	spf=pass (imf13.hostedemail.com: domain of "SRS0=3KZZ=J5=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=3KZZ=J5=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796924088;
	b=DwO38IFQtSibjIQfiZe+MW5D0R0sGNnz2yZIFp2Qo4VySPTIDTeyBAtq10eGP2sJvSgv6x
	6+tL/pWEkMcuJ5TxQ1wvUkv7EPMHK9RnAses2usdoAZ2DNrUo0QKomgfM0JbQXANo67klj
	5ggQRIqJI3mUt6ccq4OUYlOSdS4fgXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924088;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a5iK4NrWe34MZnRUeolk3cjhS1idanzvpHdoEay9/Cg=;
	b=sZyPg3caqVMIOuxE9NZeieT0J9aqhRjzM8kFYGF45pHf87px1wGh5L5SFVayMd+zO3prGd
	NdrsM+m7Ty+OL6nU5hpY3HhM+mQweIQrnWsG8H64hK2baKYFCKyAya4weypb/hvtBpGbwR
	tbHS4YrlTDQW3yS7yOFpDKLlEZetJnE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Iq/qRGKo";
	spf=pass (imf13.hostedemail.com: domain of "SRS0=3KZZ=J5=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.105.4.254 as permitted sender) smtp.mailfrom="SRS0=3KZZ=J5=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 44F19605CF;
	Thu, 10 Dec 2026 17:34:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDB31F0092B;
	Thu, 10 Dec 2026 17:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924087;
	bh=a5iK4NrWe34MZnRUeolk3cjhS1idanzvpHdoEay9/Cg=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Iq/qRGKonDyJkyCC7eHJQ9I/JIgCnWdt9He2Jj7ajQ8OhmjEVhWK9bTi3++T4iysa
	 NWmmkd88Q4sOrNP2EH+GMlEOqDS8hcut6thD5lpAbsDakZ9XOuf17fPBhZ/IeZOoGX
	 se+QqQ4cDwqCu0zhMrxeyUUwg1WUrhuZQE34jJKGqXt+JTGcTKd2QytdvIFJz1ZUxA
	 +BSHPAxu/6PjPvRQ4K7rAy+eYisSjMSZYZwb8BkYpIBCiFR9hNPNeD/U+lZm9SKRju
	 /rYVD7KRVLSYqtY11IhMyPVtTeusFEdoEmd50W0GGwssjz9yrR35kzJ+ceKGlNUTLb
	 fW+pGr+SXlvEQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A1D9ECE096F; Thu, 10 Dec 2026 09:34:46 -0800 (PST)
Date: Thu, 10 Dec 2026 09:34:46 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
 <axqbXhKs7_IlQuqb@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axqbXhKs7_IlQuqb@tiehlicka>
X-Stat-Signature: 6gortm3omm87esh3nt8bf3byjph7zi8p
X-Rspam-User:
X-Rspamd-Queue-Id: 59DF520004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796924088-813829
X-HE-Meta: U2FsdGVkX1/sUwgxW5DcqxigdVmnm5c+bTv58PpVhSJdSkB1rZfadaJ04sqSB4pH33bHPK6vXAVYZzokDdxl/Pd0G45QhaTnXdUfevgWi18yLzW4uDa2bZqRNQ3qQm77jHWhZ4mpv2KX4sQOajFFDSuaj6s/n6pAxNa59hOuIHH3IW7GxJLbfbBkjGrRgwoPsz3Y4bKXhQJYi47R7FWfYmyAKMuNKQ5cwUmyTWE6wija5VSh4eUOTXe8h8ty7yHnCn2ltsnZeett35xP3xq6Yl6bSw1pLxiNN0Wr4t2mqIrJvbe5dEl9vl21vIqXsXuFThgMNR7SKNysf9pum41qPrNzkRvsdRZUZPo6ZlUu6dwTEfmE4982YRgjhMYwxJbb382QrpwrRJpNWn/nWdvd0xTku0KkARmm+XojA9LsgbWsFXMjRn1eLzWAz/ROZEBIL0nmT/XwIFlfsDsWGUzWCqIoDyAqhf62EadXZuAS8bLbSptFw53w1uRGY9DHq9Hh9A6bN2vsGpEvvxs8xJ7mMawGr0zrxlUs2Dum/GdJDXXBp5J67E1WmJGGpsrC4z0Ot8rmkLZZv6oS0tC+tINf/axGnCQ+DyVCFlJKnYT+CujhIAfpIStjG4iB/F79z1cdy4GyUNv68n3MLv8HhdiIoAf5FaphcUm/A74Nr9ahJQQomMFMs9gtwj1VQYm5mGQaNe3zUdPoiXxS6OApPwMPJrddnkPNPoSl7LzaL4MI/z6MxleDWTog+tAiPRzyRazY39xfS9N1YtVLQdi00s7B2bLSan9WJTRtWDOpqdymF8d2YK8anGQzc/pbGs54LGvitoUOdJXypoh4hQvMZWj4Kda0ej53i6hLyFpibBdra3Wo2WXwlayg1PTM0H0eVJFRJN+kJAkTT2iQEQK9GA3LpC6qzZ1Bh+JwF5XVQmpvkcKkflwZItXAiULsxthUKsT1qcV72Btyf0vmfwtd9sL
 Xmceqo1Z
 pilGyi9/Dzj3yB7at9AFeS6DrqlxKutWM3uE/1Di/WR+cBIehM7CA5KRcfkD0ss7e6xffo7fk16acYGlwywzJOuRmI5amgA6ET4zkulNq/uQ61/PfKL4PlZ8xFl4QBZMRJonMGeyWLEFkuk87iGFpZ24A++BuXpdCwzOHIYiZr6WdQ2HMRdgnERiwOisgodVMnxWSsqYO9sL2Hu0pl34FFXt5R+6eyTNwlF70DPqsCaDytG+MNdoxSmpSyX0PCpBD2I+/RR8aN2NFXUqkDsAeovbtJsOG8kxlzVSfbE2i1DMClD+EfgqsA4+/M9IRKSWTDbWO05gyb8wlfJJG44TsOPcGX3bvoWMbKOH1A0iirooeUFekS0xRAVepyrDf2ENbX9OUIU2tRPD3LkInLTz8H5EfGWX9FdOgFHRFJBzH7WJrveHRhabMeLXJIUfHtGlPJ2GL9suYvwSWqsFfAUiYY1eKRSMyxqkbcwYEGDK/nAN7JdtbylCSCDq7ka4NTe8bhohK9h8Mde2LBA4ykslbDdPwN5d5PHhinJIjCyNMKv9JiTVpVimdYm0xRHiPqeNE8epvYdCy0/g/uROH2aOMpyQSZWlUd/1TMSt1DzxXTmKnf3xDtBBWgXKwTQQJhP9c8lu8QAjE7NPrdfr6jUhs/RAE86iUXJUahyMljOaOwk4Ntz2bHnchoi2vJAbLkTBMEPdLUEx2NWsQVRgRVXFRve6AjAkOtuD5bl+fIo2OfjuL/o4cCigbPiP7Ui+lXoKGPNikFg9qKjkSBpDEKf0DDIqBRiL56fQoM8CGs5shQMwFBdBHmoFoG2hmFT46tWa3eFDKcdBZLCpiDkJe3hh9QEhCP1CYEzYvaP/MSFUMmoeBRcX4EN8puhRnvnDUgU9FCs28GNW2lne6rSmneLsusN0+W7UZz2PgPI4xkLcvNSCLOxvMrOFGlOa+IuK79dnvXaQkmyhwM5zXDMHrE10rzsw+5H77
 ZjFKgoWd
 x9eNtpowube9cyC7VgCntA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:30:22PM +0100, Michal Hocko wrote:
> On Mon 07-12-26 09:38:48, Paul E. McKenney wrote:
> > On Mon, Dec 07, 2026 at 03:42:30PM +0100, Michal Hocko wrote:
> > > Let me add Paul, see the question at the end please. I am leaving the
> > > full report for more context.
> > > 
> > > On Sat 05-12-26 09:08:49, sashiko-bot@kernel.org wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > issue to consider:
> > > > - [Medium] mm: unconditional rcu_barrier() in exit_mmap() causes
> > > >   host-wide IPI fan-out
> > > > --
> > > > 
> > > > commit 9787fa5ac768ab0418163ad0ad5fc79777504b21
> > > > Author: Michal Hocko <mhocko@suse.com>
> > > > 
> > > > mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
> > > > 
> > > > This commit moves mm_flags_set(MMF_OOM_SKIP, mm) in exit_mmap() to run
> > > > after free_pgtables() and tlb_finish_mmu(), adding an rcu_barrier() for
> > > > OOM victims before setting MMF_OOM_SKIP.
> > > > 
> > > > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > > > index 43e2a1ede9b84..754e3efa73666 100644
> > > > > --- a/mm/mmap.c
> > > > > +++ b/mm/mmap.c
> > > > 
> > > > [ ... ]
> > > > 
> > > > > @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
> > > > >  	free_pgtables(&tlb, &unmap);
> > > > >  	tlb_finish_mmu(&tlb);
> > > > >  
> > > > > +	/*
> > > > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > > > +	 * killer will only skip this mm if it's already freed all it can.
> > > > > +	 */
> > > > > +	if (mm_is_oom_victim(mm))
> > > > > +		rcu_barrier();
> > > > > +	mm_flags_set(MMF_OOM_SKIP, mm);
> > > > 
> > > > [Severity: Medium]
> > > > Can calling rcu_barrier() unconditionally here cause host-wide IPI storms
> > > > under memcg OOMs?
> > > > 
> > > > rcu_barrier() serializes on the global rcu_state.barrier_mutex, sends a
> > > > synchronous cross-CPU IPI to every online CPU with pending callbacks
> > > > (including nohz_full and rcu_nocbs CPUs), and flushes bypass queues,
> > > > hurrying CONFIG_RCU_LAZY callbacks host-wide.
> > > > 
> > > > Because memcg OOM kills are not rate-limited and mark_oom_victim() sets
> > > > MMF_OOM_VICTIM on every victim, an unprivileged workload in a
> > > > memory-limited cgroup (especially with memory.oom.group=1) can trigger
> > > > repeated host-wide rcu_barrier() waves as tasks exit.
> > > 
> > > Yes, this is quite possible.
> > 
> > True, although concurrent rcu_barrier() calls will share a
> > single underlying rcu_barrier() operation.  See the use of
> > rcu_state.barrier_sequence for more information on how this is done.
> > 
> > But to your point, an unprivileged user-level workload could cause a
> > continuous back-to-back series of underlying rcu_barrier() operations.
> > Which would not be such a good thing.
> 
> It is not like unlimited run but a group of thousands tasks being group
> killed might exercise rcu_barrier synchronization and this is avoidable.
> At least that is my understanding of the Sashiko concern. How much of a
> real deal this really is I cannot really judge TBH.

If a thousand rcu_barrier() calls happened at exactly the same time,
with high probability there would be a handful (maybe as few as two)
internal rcu_barrier() operations that would satisfy all the requests.
Very large systems might see contention on rcu_state.barrier_mutex,
but similar setups have passed muster on 1000-CPU PowerPC systems, so we
have some reason for optimism.  (I am setting up rcuscale.c to test this.)

Oddly enough, the most stressful situation is where there are zero
RCU callbacks queued, because in this case each internal rcu_barrier()
operation completes quickly, reducing the number of requests that each
such operation services.

> > > > This also runs when MMF_OOM_SKIP is already set (such as by
> > > > oom_reap_task())
> > > 
> > > Yes, I will add the test. Adding a barrier when the oom_reaper wins the
> > > race is pointless.
> > > 
> > > > or when free_pgtables() queued no RCU-deferred page-table
> > > > frees.  Skipping rcu_barrier() in those cases, or using
> > > > rcu_barrier_throttled(), would avoid unnecessary global barriers.
> > > 
> > > Paul, is using rcu_barrier_throttled generally recommended.
> > > Documentation is not really explicit about that but talks mostly about
> > > tests...
> > 
> > In another thread, there was concern about rcu_barrier() latency, and
> > rcu_barrier() can be invoked directly from rcu_barrier_throttled().
> 
> Yes, that was latency (resp no fwd progress guarantee) in the oom
> reaper. Here we are in the exit_mmap path which is not critical (for oom
> victims) from that perspective. 

Very good!

> > But you are already invoking rcu_barrier() directly here, so presumably
> > this is OK.
> 
> Yes.
> 
> > Also, please look carefully at the rcu_barrier_throttled() function.
> > Is its brand of throttling really what you want in this case?  What
> > it does is:
> > 
> > o	Loop until it has been 1/16th of a second since the last start
> > 	of a throttled rcu_barrier() and this task successfully updated
> > 	the start-of-throttled-rcu_barrier() time.
> > 
> > o	Each pass through the loop waits 1/16th of a second, then checks
> > 	to see if some other call to rcu_barrier_throttled() invoked and
> > 	completed rcu_barrier() in the meantime.  If this check passes,
> > 	the rcu_barrier_throttled() does an early exit.
> > 
> > o	Upon exit from the loop, rcu_barrier_throttled() invokes
> > 	rcu_barrier() and returns.
> 
> OK, thanks for the clarification. It seems to be overdoing for what I
> really need here. Especially for the group kill I would be more than
> fine to wait for the first batch of rcu callbacks. This should free up
> just enough to not worry about delayed frees anymore. The problem is
> that I have not enough information to make that decision at that time.
> 
> So is plain rcu_barrier acceptable considering that in a group kill
> situation it might hit many tasks at the same time?

It should be fine.

And if we do hit scalability problems, we can apply the same techniques
that we currently use for synchronize_rcu() scalability.

							Thanx, Paul

