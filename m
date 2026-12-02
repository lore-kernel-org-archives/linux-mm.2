Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DDB6606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWvnu1BE
Received: by kanga.kvack.org (Postfix)
	id 323DD6B05CC; Wed,  2 Dec 2026 14:57:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D3D56B05FF; Wed,  2 Dec 2026 14:57:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E9156B0619; Wed,  2 Dec 2026 14:57:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E8D6F6B05CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:57:45 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EA85616046E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:57:43 +0000 (UTC)
X-FDA: 85500103206.30.57B699A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3D1CC40009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:57:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lWvnu1BE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796241462;
	b=Dh0LbYgvITop6stH4NfX46X/ipDI2C1JHCg4wzdtha4FfrItbvj12QuFGj4gdDOFA1q3EU
	FFTyW4UDIuGVUyqfYhY2FhL7RcE5RtihTwmDguF1+NnRAeyeIyY4mhdFzDRxODnCw4C++w
	DYlVfUPiki+px2l4qheFCmwmIdqU2Xg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+LSkKTC8WrS9+ym6glwWp0UMi0IxYXL/19zSV3UkgHA=;
	b=S4AIjFxFvz4PpOxNw2Owx/TMbSu2zkEWrneEjB/9T53Jp8189bJy6Lk9A7kdbay6KlJOG/
	P4SbsGkJDksLdHuqadXiPFchVwwWDFySAAUlBEJzbvCeXvKT+vvbCCPCVOKiacggH8Div2
	brHGHm65Yi7PcE/v0nVOZPyE0yFpQcI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lWvnu1BE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C82B405B1;
	Wed,  2 Dec 2026 19:57:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC471F00897;
	Wed,  2 Dec 2026 19:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241461;
	bh=+LSkKTC8WrS9+ym6glwWp0UMi0IxYXL/19zSV3UkgHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lWvnu1BEi/FoyM+PSYomLZfpSInzmgWm3FORb3AB0mwzcB8P/XXyl8RHSYKEwSXkT
	 ctXQu88pZ2QKMu40vpE51syisJdO49k74tSe4DOMSA66c702PEE92O7TCnrwzLddS4
	 pZfdy3szpynVy/AhXE1k18+jyiPgoq8DYMmLaKw/mlxcZ4KOdrApOsGPARQ3nXIW/B
	 LD6Khw1G1GluoFhwtM9mL6TcQZpPtGjhTLt0JvhcZmeXOB8mFeE3fRZvnR5ouEN2Ze
	 kFWZfljZo6pT1SsnhqnouWbaCCpNxTlqKkHifMQS6mL9dfPpAOqFBN6i5Nc3SE3RUm
	 rqCUEMKpM2oPQ==
Date: Wed, 2 Dec 2026 19:57:36 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 09/10] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axB38vHgKASeJ3G4@gremlin>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-10-mhocko@kernel.org>
 <sashiko-outbox-246219@kernel.org>
 <axB3NJ9PXVomY081@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axB3NJ9PXVomY081@tiehlicka>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3D1CC40009
X-Rspam-User:
X-Stat-Signature: 9jodwj7g4i9bgefd45wd5s499tsrcist
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796241462-376463
X-HE-Meta: U2FsdGVkX1/2Wk91xWyLBrArCX/PEEBu7MSErO4XqOwjq1HDuAXSK9Mb2aMTpm6WNg9Bdv0IyWXPpEZSiCl7agb4RhvsBe/y5Js3U7ZDPbJUiyTFyp7CALeuprfU3UUfFQxKRFHsVe15VgRb4bgZoLPBZjGlRuxV30i0nN9q7mzB/DYpStFOLluJUWu6oT6TCF9Nk3+TBbdke2DZ3xc0cnpfFnAIooH6s+t/n+ZAvRjVjENwpTbjOLilpiNb72XvZnoLcNo7jHu1vUpCl7tQol+9ra7BjU2tffXXrCjn6bzewS/4WuRfOPMXfIoRC9ZNow7hj7d/Lwg3smI2umDeKydYzsqc0RjWTmAvekzub813Gd3K4T5jjKpNC+nWPHA7tf5y5TFu6vXQG+ILg2Pe40IJRRHxJ/uSONgwzy7ZIjeF4wQtQB3WIY1X0uYA0+a7v5tgtHDSKDX+b81MANx1EcbU6zd0VhloWYhSN7V6taHoqRHMNSkxCp0QQ5N4SFbtpfYLFDYDHU/Nw+bQZ0vRWLZ283yzlHH3m4mGAK1eKG/c1xWt+CePnxVBdS6x3TAdCTLPJ8b2sCEJFzuybzFuKTRVi2k4/1QfT+tqVzBT21kMJkc9vPq4grKZ2vnoesbsqd1XZu39kxCtSV67R8EYQnu3S64DjvZOgrB3Zjhq6z7W/ANc7TGFePhFNH4pBvCTjZfndfzfq5wNRIIghdSd7SBSzI2tZZBLFqpzb1HdLQb0AKGgkMZor3XqFMb0t8vhayW5NuDcJXkkonsdhUSZ4j9OSfhPg/HgfymMSunjdos2WBM0OMt8Urpc53/i+STUYQsRjqCbQVF2oSbo8PaUsNhxpdYBoSF3iLuuIQIhHV2BPO9PM5Pj1kumxpyeG+hKVHL5FfWvzIQ+zNjp8V7v/5Gav55Y4+qx7IDXt/B8/6HhrfC8bQaa/nh3kw0fE83/zI8pC7C8qwXxZL68SFP
 z+7TbHAh
 lRoEGlchaXJOa4KOJ4SgaHfZVtCRoCQzZUZZY1DBaWLb4uS2VV7mc7KJPdxEgR/X+XKASrMTqNQW8PLZL8K15S6C1qkbQ9I0/exRBO5GUt1Krrmc5WvjgY3xMfnUPe76+Vr8ozD3/TE+ZmdA3qlxN/u2tycNUI9hmnY7UMWN1UvWghiy/VlRcRCXNzrqVyHMka9HlHYY0RDrvC2G4iVwkHpndDToixC3nZxdoNdlmUE3tEASJDfuYne/1+6jMgynY9thK5pjQG8evKX3DpNz+nB3TAzH4m93v7Qj4UA6nZHzg90MgzibeV/bVsszvPBt/NERmucNuBB/kNubeKkhyzmTVXk0AHs+plgq/1vhPshHTleW/CR1J7ijMKDLBPxzJn6Idk8/lB/c0P36aK5jBZyqvjxkFU2c1hYrEK0SpoV5/X4tlDKRvF301pzVk39Ds+0QqzPsm3jLJLXYiDsc9axfnvMzoX6p7X6EiQ57K8R40hc20nzuY2zApCecx973t+LTDO4QtT7ydlnW8vqpLP8Nuky7lZaqO24gIk1wYspBXxBfttYUzYPQpntppBFuGx3uSYs7dMBuxKq5lsA7cQ0DWd+USWxdSKu3NBkIiTNE9xZM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 08:53:24PM +0100, Michal Hocko wrote:
> Forgot to CC Lorenzo, sorry about that.

Apology should be mine, sorry did mean to take a look at this off-list
previously, just snowed under!

I guess you'll respin given the below? I can wait for that I guess?

>
> On Wed 02-12-26 16:31:03, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] mm: exit_mmap() delays tlb flush and MMF_OOM_SKIP across
> >   free_pgtables()
> > --
> >
> > commit 1c8250a513b4c920254c3d354feba98a795ac23c
> > Author: Michal Hocko <mhocko@suse.com>
> >
> > mm, oom: add rcu_barrier before hiding victim from the oom killer
> >
> > This commit adds rcu_barrier() before setting MMF_OOM_SKIP in
> > oom_reap_task() and exit_mmap(), and moves the MMF_OOM_SKIP update in
> > exit_mmap() after free_pgtables() and tlb_finish_mmu().
> >
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index ec55ccbb88055..8974405faf490 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > > @@ -1317,20 +1317,8 @@ void exit_mmap(struct mm_struct *mm)
> > >  	/* update_hiwater_rss(mm) here? but nobody should be looking */
> > >  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
> > >  	unmap_vmas(&tlb, &unmap);
> > > -
> > > -	/*
> > > -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > > -	 * killer will only skip this mm if it's already freed all it can.
> > > -	 */
> > > -	if (mm_is_oom_victim(mm))
> > > -		tlb_flush_mmu(&tlb);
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
> > > @@ -1338,6 +1326,15 @@ void exit_mmap(struct mm_struct *mm)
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
> > [Severity: High]
> > Does removing tlb_flush_mmu(&tlb) after unmap_vmas() and delaying
> > MMF_OOM_SKIP across free_pgtables() leave gathered data folios unfreed
> > while blocking the OOM reaper on mmap_write_lock(mm)?
> >
> > unmap_vmas() clears the PTEs and leaves up to MAX_GATHER_BATCH_COUNT
> > batches of unmapped data pages queued in exit_mmap()'s on-stack
> > struct mmu_gather tlb until tlb_finish_mmu().  Once the PTEs are cleared,
> > a concurrent oom_reap_task_mm() cannot reclaim those pages from the page
> > tables either.
> >
> > free_pgtables() then runs under mmap_write_lock(mm) and takes sleeping VMA
> > and rmap locks (vma_start_write(), anon_vma->root->rwsem in
> > unlink_anon_vmas(), and mapping->i_mmap_rwsem in
> > unlink_file_vma_batch_final()), followed by rcu_barrier() still under
> > mmap_write_lock(mm).
> >
> > While exit_mmap() is blocked in free_pgtables() or rcu_barrier() holding
> > mmap_write_lock(mm), oom_reap_task_mm() fails mmap_read_trylock(mm).  After
> > MAX_OOM_REAP_RETRIES, oom_reap_task() sees MMF_OOM_SKIP still clear, emits
> > false "oom_reaper: unable to reap pid" warnings and lock dumps (regressing
> > 97b1255cb27c ("mm,oom_reaper: check for MMF_OOM_SKIP before complaining")),
> > and sets MMF_OOM_SKIP while the gathered data pages in tlb are still
> > unfreed (regressing a35b6312255d ("mm/mmap: free gathered pages before
> > MMF_OOM_SKIP")).
>
> OK, my primary intention was to delay MMF_OOM_SKIP primarily. But
> dropping tlb_flush_mmu seems just pointless (well, just to save one
> branch in the exit hot path) and it can actually do more bad than good.
> I will fold this in
>
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 87b081f85370..0b19c720473a 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1313,6 +1313,10 @@ void exit_mmap(struct mm_struct *mm)
>  	/* update_hiwater_rss(mm) here? but nobody should be looking */
>  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
>  	unmap_vmas(&tlb, &unmap);
> +
> +	/* Free batched pages during unmap_vmas ASAP for oom victims */
> +	if (mm_is_oom_victim(mm))
> +		tlb_flush_mmu(&tlb);
>  	mmap_read_unlock(mm);
>
>  	mmap_write_lock(mm);
> --
> Michal Hocko
> SUSE Labs

--
Cheers, Lorenzo

