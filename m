Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A7EB606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeZrg7aK
Received: by kanga.kvack.org (Postfix)
	id 793D56B00EF; Thu,  3 Dec 2026 23:06:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 744A86B05B1; Thu,  3 Dec 2026 23:06:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65AE16B05B2; Thu,  3 Dec 2026 23:06:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3B0356B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:06:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9A7AFC026B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:06:25 +0000 (UTC)
X-FDA: 85504963530.07.7BA67E2
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf07.hostedemail.com (Postfix) with ESMTP id F3EFE40006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:06:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=qeZrg7aK;
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796357184;
	b=i1MnKyi1MzYRLQ4BFhKU1x12zL7U+7aO/j7T1Pk8spBWTfOTCGSi+FzkOZZm0XskXVyqvH
	nGHqWui2evJbckEoicRvlAuQ2BkNQibitewIH5czzkRaoR6S6VfP+feljalksBCov5cjDB
	TzOCan6hdnli/6evzAXGz1NSEGNcVnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bZBMpEh+mg0q6iIAHeCQ5Ts4DH/1X17xOdb6g57ZlhY=;
	b=e2+OFk1mYUulUhRgvtrG3LxppoF+/fEOpIqan25hk78k5QKMb6BG3XANtEXH20LiXw238A
	ML/f5MnVvwQ0sVzR8R1NuzYW84sPkbW7951n6ApnN0pZRoCEuwyMBdR0tFzYsvV2EWCPv4
	EfK33ZItyyHvT8+7oc69FTt/WrFtqSY=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=qeZrg7aK;
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=bZBMpEh+mg0q6iIAHeCQ5Ts4DH/1X17xOdb6g57ZlhY=; b=qeZrg7aK07f16sHmajQQpWkK1V
	qwFlNWHIjw8ZvIVrakv4TxvhJTjX1TrV7AVkokOfcu/a1aLpKbs5AHvl82l4FPEI3C0QVcv1+WoVe
	D1qRDQ7zCSUzevundy6aW/03niy+5kGX0dnhjtIc3+88iAHpLyDCONBO6mToJ79pYFDD+KiuNHUgV
	okh6z4Pyvc4geIMR56fkcQk80njznb7V1TtXEyba2FZWZl/uJaZrRbSmXAOgMt/34uOseqfqXA+U9
	GBWDzG1QmhUDi9xvPh/iida+J6b5aaM+8SfBsbQaVkohS4xCbqeK3Y0VzYbzESLA5/QBvIw2QzsRH
	GGoU3t9w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKYi-0000000GaTo-28Q0;
	Fri, 04 Dec 2026 04:06:19 +0000
Date: Thu, 3 Dec 2026 23:06:05 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <2opad4tkrq4pwriih5gld6elvqmi3o26zdptgxhj24gvhd7lrl@3k2lrcnjhrgj>
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <sashiko-outbox-246678@kernel.org>
 <axEsTXWnUA9cwArC@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axEsTXWnUA9cwArC@tiehlicka>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: F3EFE40006
X-Rspam-User:
X-Stat-Signature: 9cqodzk7wwakrgcz8g3b7nps13drzx5r
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796357183-591777
X-HE-Meta: U2FsdGVkX18Ppw+OZu3/2hugZD+wQhDuRvz+NQEJGbeAlzQf9AkxMSBub5mW2Gb+wtnVb+otCUJed/8MHEW1vTawcWAvUwsWUjoy1gS4FXmyLToNINQuYV/DpkBmaJC6s7tq1SqEVHDRpgsYNeOyhFvDhK8gpo9qOsL/ep87u4pa76fONOLVSY2nzdNTkahoj46riFgxmKwYQy+9+jUCfnss5BayhT7LpaAibAPWDFomZpaigsQvRWhKyj3t/11xzroHZ+qf39YNmYqAWBd3vNdUzX6gtU2Er9FjqAyy4MiDeP2KHtulPHWZobBPSubbvchGor/nD506frHKMWT/86GmfvaoHOkS8bxDcVWAr54xfmr0YodHQPNJ4NJrbwVn5KqFjcTnFjeYC42s9gDxbfZ+Kp6TYM/QWBqZFQWcm5tOjnhapFs1d5hFwYepSfON1PfzP+Asr46XjOlrbunBkDe/deG7O390rZ9fow3gc6FLihPc0ZbSBpva3BeFh7srd7Fzn5KXbc7IbJ88ad+DpcvXi3f9/RprfLEfRhkCNdjSWgOk005iAk70I3laAuW2xSPB24tbABeiOtKCT5vaSX3Tg8g6X6ZZ8us9o34rhHE4+R9lwfRt5ppjftCjGMBsBFuoHo5SPXOAgYicahPKcJrGXeAqV7moA4D8c8wDqkaXai/85qPRpKx2dg4CIr4VZCC9/i/TkFRtJW4y+vWjbxXpliNHghjaHn9I/lbDD5KQ4gv+gyzDNkjXPedfKCrEuNuzRtYEzcdlTlT80Dtvb3HRPDXG3X8lEMpgjqKL6hj6Jj/Uhu/Nn8Pl1g1nHpPAcm/noIU20BPnUEg1IjTzL0sF8gZ09IKvoNw8P3k1JIzjFSc7eAUnN6ICtRz4GXIe7CHkReNtOISNGBt2BasvB+ikg73KBgXvWvo6KAfFdsW5dz2JiyijO63Fs7DdkVgmNNxDkXtXM/b+mfngHxv
 I/SBIVWe
 YxfqLNqi6DngVsHXJLBJABILdwPRnbFZBy/Vn5jC7wWdhC1t1dRDvBWFxLNg/1UUm/HZy8woNM9QqqnkcxjOd4hfqPErXWK7a3XVRuQxnbrKUKNHB06vXFUCgm1QoToIahcqjfH3hOUDuOGyqaxItRINA1Pqx/Pf5fcsAxomojqymEzCu8eE1/Akm4HRo1bObsv3IVGDWatDJI7Mp4Y6Rw4ZU61twpQU4wQ0U4X51yfRl6oat/oISK96vTsJgVS/xNRx/DtTMI84it9G1EvKvy4Awpfr2zI46B+qXaFMcKVt72AUOF5dyvI4FvQHgez4j0wo4V5A/UCkKC4S1Iywny8AISJhmkcP0pTp1QcdKoyE2PKpCysczVI4ffkoLWHx8iHEDbO1qHSWO37jGXOUzrFDhwyqq11hg1kEqhn1EaIIyvKhC53jNu6hqaCJ5nuPbJyMpungBv1nYqHajyM/uROcOWoZEEp21uMIzkqmyM7nugrJQVfN+oprg/KdGpZLSM5ptX7zwtE/nanSOiKkyxf6xYrh8IyiTyZ41GcA+u/7G+W73bPIWG1gp7BXCUkpgi2RwcNuDE2ykKYuXhtFjFX7xQ3bJKoEDFPo2eCPm28/G7r6BCwDrXpL6ruLw5YXmbpK1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 09:46AM, Michal Hocko wrote:
> On Wed 02-12-26 22:08:16, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] mm: delaying MMF_OOM_SKIP in exit_mmap() breaks oom_reaper
> >   synchronization
> > - [Medium] mm, oom: redundant rcu_barrier() in exit_mmap() and
> >   oom_reap_task()
> > --
> > 
> > commit d8b9a20b6dcaba9ce0a826a457c923a1fe4ea9c1
> > Author: Michal Hocko <mhocko@suse.com>
> > 
> > mm, oom: add rcu_barrier before hiding victim from the oom killer
> > 
> > This commit calls rcu_barrier() before setting MMF_OOM_SKIP in
> > oom_reap_task() and exit_mmap(), and moves setting MMF_OOM_SKIP in
> > exit_mmap() after free_pgtables() under mm_is_oom_victim(mm).
> > 
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index ec55ccbb88055..deec8f3d20d05 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > > @@ -1318,19 +1318,11 @@ void exit_mmap(struct mm_struct *mm)
> > >  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
> > >  	unmap_vmas(&tlb, &unmap);
> > >  
> > > -	/*
> > > -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > -	 * killer will only skip this mm if it's already freed all it can.
> > > -	 */
> > > +	/* Free batched pages during unmap_vmas ASAP for oom victims */
> > >  	if (mm_is_oom_victim(mm))
> > >  		tlb_flush_mmu(&tlb);
> > >  	mmap_read_unlock(mm);
> > >  
> > > -	/*
> > > -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> > > -	 * because the memory has been already unmapped.
> > > -	 */
> > > -	mm_flags_set(MMF_OOM_SKIP, mm);
> > >  	mmap_write_lock(mm);
> > >  	unmap.mm_wr_locked = true;
> > >  	mt_clear_in_rcu(&mm->mm_mt);
> > > @@ -1338,6 +1330,15 @@ void exit_mmap(struct mm_struct *mm)
> > >  	free_pgtables(&tlb, &unmap);
> > >  	tlb_finish_mmu(&tlb);
> > >  
> > > +	/*
> > > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > +	 * killer will only skip this mm if it's already freed all it can.
> > > +	 */
> > > +	if (mm_is_oom_victim(mm)) {
> > > +		rcu_barrier();
> > > +		mm_flags_set(MMF_OOM_SKIP, mm);
> > > +	}
> > 
> > [Severity: Medium]
> > Does delaying MMF_OOM_SKIP until after free_pgtables() and rcu_barrier(),
> > and gating it on mm_is_oom_victim(mm), break exit_mmap() synchronization
> > with oom_reap_task() and process_mrelease()?
> > 
> > oom_reap_task_mm() and oom_reap_task() rely on exit_mmap() setting
> > MMF_OOM_SKIP before acquiring mmap_write_lock(mm):
> > 
> > mm/oom_kill.c:oom_reap_task_mm() {
> > 	...
> > 	/*
> > 	 * MMF_OOM_SKIP is set by exit_mmap when the OOM reaper can't
> > 	 * work on the mm anymore. The check for MMF_OOM_SKIP must run
> > 	 * under mmap_lock for reading because it serializes against the
> > 	 * mmap_write_lock();mmap_write_unlock() cycle in exit_mmap().
> > 	 */
> > 	if (mm_flags_test(MMF_OOM_SKIP, mm)) {
> > 		trace_skip_task_reaping(tsk->pid);
> > 		goto out_unlock;
> > 	}
> > 	...
> > }
> > 
> > With MMF_OOM_SKIP moved after free_pgtables() and rcu_barrier(),
> > exit_mmap() holds mmap_write_lock(mm) across sleeping anon_vma, i_mmap
> > and RCU barrier waits while MMF_OOM_SKIP is still clear, even though
> > unmap_vmas() and tlb_flush_mmu() have already freed the victim's
> > anonymous pages.
> 
> Correct
> 
> > If oom_reap_task() runs during this phase,
> > mmap_read_trylock(mm) fails repeatedly and oom_reap_task() finds
> > MMF_OOM_SKIP unset after MAX_OOM_REAP_RETRIES, emitting false "unable to
> > reap" warnings, task dumps, and debug_show_all_locks() output.
> 
> Right. This is likely unnecessary but I would consider it mostly
> harmless. debug_show_all_locks is nop without CONFIG_LOCKDEP which is
> the case for most production workloads. Dumping the victims stack
> is more noisy than necessary but I would rather wait for this being a
> real problem than developing a specific solution for that.
> 
> > Leaving MMF_OOM_SKIP unset between mmap_read_unlock(mm) and
> > mmap_write_lock(mm) also lets oom_reap_task_mm() grab mmap_read_lock(mm)
> > in that window, walk already-unmapped VMAs while blocking exit_mmap()
> > from starting free_pgtables(), and set MMF_OOM_SKIP in oom_reap_task()
> > before page tables are freed.
> 
> Yes. We cannot have both. oom_reaper is delayed to allow normal victim
> to finish properly before meddling with it.
> 
> > In addition, gating mm_flags_set(MMF_OOM_SKIP, mm) on
> > mm_is_oom_victim(mm) means processes killed from userspace never set
> > MMF_OOM_SKIP in exit_mmap(), breaking the MMF_OOM_SKIP checks in
> > process_mrelease().
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 0b19c720473a..eeb39eaeb23a 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1330,10 +1330,9 @@ void exit_mmap(struct mm_struct *mm)
>  	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
>  	 * killer will only skip this mm if it's already freed all it can.
>  	 */
> -	if (mm_is_oom_victim(mm)) {
> +	if (mm_is_oom_victim(mm))
>  		rcu_barrier();
> -		mm_flags_set(MMF_OOM_SKIP, mm);
> -	}
> +	mm_flags_set(MMF_OOM_SKIP, mm);

Since we don't set the MMF_OOM_SKIP first, doesn't that mean the reaper
may continuously find this mm to try-lock, then fail while the
rcu_barrier() is running with the mmap_write_lock() and rcu's
barrier_mutex?

>  
>  	/*
>  	 * Walk the list again, actually closing and freeing it, with preemption
>  
> > > diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> > > index 3fb70495f0826..6ff2650e1d58c 100644
> > > --- a/mm/oom_kill.c
> > > +++ b/mm/oom_kill.c
> > > @@ -614,6 +614,13 @@ static void oom_reap_task(struct task_struct *tsk)
> > >  done:
> > >  	tsk->oom_reaper_list = NULL;
> > >  
> > > +	/*
> > > +	 * Make sure that pre-exising call_rcu users will get a chance to
> > > +	 * free up memory. This might have been exiting task itself as well
> > > +	 * so call this before we hide the current victim from the oom killer.
> > > +	 */
> > > +	rcu_barrier();
> > > +
> > >  	/*
> > >  	 * Hide this mm from OOM killer because it has been either reaped or
> > >  	 * somebody can't call mmap_write_unlock(mm).
> > 
> > [Severity: Medium]
> > Can oom_reap_task() and exit_mmap() both run a redundant rcu_barrier() on
> > the same victim when MMF_OOM_SKIP is already set?
> 
> They can. Unless I miss something I do not see that as necessarily wrong
> thing to do. On the oom_reaper side of things this could slow down
> operation unnecessarily but this is not a fast path and it should
> provide a way to ensure we do not allow oom killer to go after another
> victim while there is memory being freed through rcu.
> On the exit_mmap side we are flushing after the victims active
> contribution to the rcu freed data structures from the page table
> freeing.
> 
> So I would say prefer a simpler solution for now.
> 
> Let's see whether there is a general agreement with those decisions
> before I send v3.
> -- 
> Michal Hocko
> SUSE Labs
> 

