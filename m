Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A393F606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQYG4Sst
Received: by kanga.kvack.org (Postfix)
	id 7E0B26B05E4; Mon,  7 Dec 2026 11:52:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B8B46B05ED; Mon,  7 Dec 2026 11:52:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CF5C6B05F0; Mon,  7 Dec 2026 11:52:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 47CB46B05E4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:52:25 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D874E140978
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:52:24 +0000 (UTC)
X-FDA: 85517780208.10.C744FE8
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf06.hostedemail.com (Postfix) with ESMTP id A66F8180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:52:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=oQYG4Sst;
	spf=pass (imf06.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796662343;
	b=ROksLgUR7VmqUoojRLhPQuNmtTvDKaIkq22oRue+W+NxamNpU9OWU+kObw82yKvFwiAnQ2
	20q6mRs60hqjhN7L5HhNJb9aSqh+VcuDQsKdJpaXK1DT+QoTc/1URTXGIU/hPY8CBuO9Cm
	qYHqD9Yg1BKdr4MXUuRQRZNSep1U02o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796662343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1vz1uSsmKaNfoZK8V82b/GTR+nGqXntkxab4G/UKgug=;
	b=B3au32sscOZn1Nk2rQa+NVl1x8TPMEGDmR5RFArohLrBXr6rOcQA3XhG4B0DOZsbWn5tfs
	Bt/jfcF1Dg0TlVFTIVJD3ozSR18PMOBLe+pBqSchoQI3qttvoYV2bh02MHTZLM225Wm1o6
	GVmqdmUeKaF8AHxCONZ+ycjpjdiSJ2U=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=oQYG4Sst;
	spf=pass (imf06.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=1vz1uSsmKaNfoZK8V82b/GTR+nGqXntkxab4G/UKgug=; b=oQYG4Sstku5ILbh5ypQCwzPT7J
	l44K2UvEhcwcyITXVx1ZoWqiZUVNbgkbOpKYu3OWSJvhpyD/5HB2MvMRDV/MYIzCA6rExWlbIBXZs
	YnCbodvhIrmCD/FE5kMjij1fBqBnp01hkLMXLOHtPbIAN2vp+XVPJs2CXm9+3NDPryXiKe+v1AKZH
	rjthhiFWuG9hfhF8xW/HpjDhJwrsOay96hNJAmKFLcns59jfTPfi6CYuQ77nZHnUxQdxPOVWrd9T7
	STTgcH5XVAlQ8dqPXc6TpRE+frJq9yXE6PO8Q4lU3827DcUveCoC/GaAsXG7e4ikhHecW068J9b0E
	HvtQHNMA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabwq-00000006XGy-2v5Z;
	Mon, 07 Dec 2026 16:52:20 +0000
Date: Mon, 7 Dec 2026 11:52:18 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
	Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
Message-ID: <vu26lsrdoztheicqssi3a56va5zkgrbuut6pxfzvyscq7cbfb5@p4qdvowrvaiz>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
 <5tquqhc2n25vmdevfqsq76ws6r2cb4ifp2b3pz4fs6mrhjgio4@uktohq7tjr56>
 <axJ6F_epADx0JFqx@e129823.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axJ6F_epADx0JFqx@e129823.arm.com>
X-Stat-Signature: qsgsy7ccym9neskkffbm141s5fk6ingb
X-Rspam-User:
X-Rspamd-Queue-Id: A66F8180005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796662342-232033
X-HE-Meta: U2FsdGVkX18eLILfNohpSwcwajQrRKntsQ5K6eMXfEsWk1P6D2JLwc9ukHT4FLepQ+UmYb0hBniukphftdLwjV7FcrG7WUoRmWQtLovGsA3yA9s84ZUTpvYor9t915FUKJeeh/t98U3/zU6EYiWY9dQzRk4rUQlAOr4benNHIPqMYXPGCLN5uGHH+2d3TkT6PW9++5oe0iVDD+tLZCCkSS4nte/v5gLxeou1T6qlQdTnh+FKQ7HREUocCPd5YTZ77nvQ8vMqbGhKCagRsH6yfnJvg59LPHaWYAaFXhsCrPcK4e3iFfwLksuS1OSUSkxgPCZODfs4SHR280KP1fPTuCrAf6HCsWGVmBabq51/6Yn/5B1b7OfUhCBNUUXQiqblWDidP1Lu5r4vBwU2UMczUoP4E6MvgmafiIYI8t7XbhfQ8SJP3qlIuzLrXqQF6FrEvAhCgvEyTE9NqfJKmfS3agEoSagLWGB6OkZKsU4m9d0kY84EDAXghNKSu9RBh/tBBZU1NgcZ2aSIB4qFDOatu/fMbG7VhF0HFWRQ7OXs7aBqI+VMx3uuii2ppJD+7Z5QIFEOnDmyb3PBE+9QTvKNQOHrpYECHNi5l+ZtnRRoxCtR3AKM/k2k3l0Fm/EMRoKSB65Cl/GmMjDq3XhTZf3BsoUP4XZWAtxuuzCxlAX842AXBOBLoY8QicZGL+frVzT2IP6U45cyTQ03O3rLhTy7cNEBEpeSDOy9XLflV7jlKc4yWTeTHoweqOYz7aCL0hIDDXaY6PrzBSrORl86hO9vabzTwWNMoWUH4Q3o+g1M2rUElGNDia2UKnf5gyrNqwQAcQpNlNSp4EllQsvREMMZ4VZmP1MJmCuo5w/H8wxmwUQC54aigByejNYLSY6sYq+P7rxOxxm53cqXuXD1d2/b+YaffgBSG25nHof9stiYLgqO3tTx+q4g44NspF/BfnBycYZ7m1g6jwyCmX96ZgF
 Gzbi/XsG
 Ll1VvYge1uP9+ghc2rRwGHZuXduwWNUr/zaXKo9u8ZWTdgoba79H1J2Xa8ogIz+bVC5M6lo9PJBtiG4cLrj78MgUJ0xIMuNOnFo11snJ3+pRwkEPifp8MtES1cmjUZGIFbhXfjlSD66biKfU6PlYXhk0jXDIwHGqLJENZDx+iC72sCnev8f03BeTYMAFek0C13rAVdcgKNWNQi4BHbWPzklCP4aBrjm5G6ji9iMGVdr2VubvrA6bMk/1QRjNTyMYZBKCAPgAygKKOyuXN/q/KHPL4aRWLrLAJwz6zEZ6GJGJrQSjR8yd2dBLCc7sO1kfSsBangnVqqeVGNUVU2gXi67t8EJ2KO4I0vIlZuIp8vyds8ktYkvBKllY/MEL5/BI9JrJzX+dQsa1EGMtIjI3IvxKjN+5jLEerWBRYqXrrZNqI8zRO4Q3NQVKTvV+DEva6On45q7c/GofD85TVCMkduLknd6U05XL11XX2Jg8YgWp2ZIoejkjMzQDJbysv5WK908lQ4SDoOKtUX1pbBcfUIjuK1CepaOy3jb32
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/04 08:30AM, Yeoreum Yun wrote:
> On Thu, Dec 03, 2026 at 10:23:05PM -0500, Liam R. Howlett wrote:
> > On 26/12/03 03:17PM, Yeoreum Yun wrote:
> > > When populating a file mapping whose reads repeatedly fail,
> > > __mm_populate() can retry the same page indefinitely.
> > > 
> > > On the first fault, filemap_fault() may drop mmap_lock before reading
> > > the page and return VM_FAULT_RETRY without reporting the read error.
> > > __get_user_pages() then returns the number of pages processed, which
> > > may be zero. However, __mm_populate() retries the faulting page without
> > > FOLL_TRIED, allowing this sequence to repeat indefinitely.
> > > 
> > > To address this, track whether __get_user_pages() dropped mmap_lock
> > > After reacquiring the lock and looking up the VMA again, retry a single
> > > page with FOLL_TRIED.
> > > 
> > > Fixes: 6b4c9f446981 ("filemap: drop the mmap_sem for all blocking operations")
> > 
> > Cc: Stable ?
> 
> Ah I missed. Thanks.
> 
> 
> > 
> > > Co-developed-by: Harrison Crosse <harrison@crosse.dev>
> > 
> > You are missing Harrison's signed-off-by here.
> 
> Yeap. Will do.
> 
> > 
> > > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > > ---
> > >  mm/gup.c | 27 ++++++++++++++++++++++-----
> > >  1 file changed, 22 insertions(+), 5 deletions(-)
> > > 
> > > diff --git a/mm/gup.c b/mm/gup.c
> > > index ec0bc9920216..d2ff0b667e37 100644
> > > --- a/mm/gup.c
> > > +++ b/mm/gup.c
> > > @@ -1886,7 +1886,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
> > >  }
> > >  
> > >  /**
> > > - * populate_vma_page_range() -  populate a range of pages in the vma.
> > > + * __populate_vma_page_range() -  populate a range of pages in the vma.
> > >   * @vma:   target vma
> > >   * @start: start address
> > >   * @end:   end address
> > 
> > Please add @retry: to the documentation, it'll create a warning for the
> > docs people otherwise.
> 
> Okay. Thanks!
> 
> > 
> > > @@ -1905,8 +1905,8 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
> > >   * If @locked is non-NULL, it must held for read only and may be
> > >   * released.  If it's released, *@locked will be set to 0.
> > >   */
> > > -long populate_vma_page_range(struct vm_area_struct *vma,
> > > -		unsigned long start, unsigned long end, int *locked)
> > > +static long __populate_vma_page_range(struct vm_area_struct *vma,
> > > +		unsigned long start, unsigned long end, int *locked, bool retry)
> > >  {
> > >  	struct mm_struct *mm = vma->vm_mm;
> > >  	unsigned long nr_pages = (end - start) / PAGE_SIZE;
> > > @@ -1949,8 +1949,10 @@ long populate_vma_page_range(struct vm_area_struct *vma,
> > >  	else
> > >  		gup_flags |= FOLL_FORCE;
> > >  
> > > -	if (locked)
> > > +	if (locked) {
> > >  		gup_flags |= FOLL_UNLOCKABLE;
> > > +		gup_flags |= (retry) ? FOLL_TRIED : 0;
> > > +	}
> > 
> > An if statement is longer, but worth it here, imo.

You missed this one ^

This looks cleaner when written in 2 if statements:

if (locked)
	...
if (locked && retry)
	...

The compiler will generate decent code for this and it will be less
likely to be read incorrectly/missed by others.



> > 
> > >  
> > >  	/*
> > >  	 * We made sure addr is within a VMA, so the following will
> > > @@ -1962,6 +1964,13 @@ long populate_vma_page_range(struct vm_area_struct *vma,
> > >  	return ret;
> > >  }
> > >  
> > > +
> > 
> > double blank line.
> 
> Grr. Sorry. I'll get rid of it.
> 
> > 
> > > +long populate_vma_page_range(struct vm_area_struct *vma,
> > > +		unsigned long start, unsigned long end, int *locked)
> > > +{
> > > +	return __populate_vma_page_range(vma, start, end, locked, false);
> > > +}
> > > +
> > >  /*
> > >   * faultin_page_range() - populate (prefault) page tables inside the
> > >   *			  given range readable/writable
> > > @@ -2028,10 +2037,12 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> > >  	struct vm_area_struct *vma = NULL;
> > >  	int locked = 0;
> > >  	long ret = 0;
> > > +	bool tried = false;
> > >  
> > >  	end = start + len;
> > >  
> > >  	for (nstart = start; nstart < end; nstart = nend) {
> > > +		unsigned long populate_end;
> > >  		/*
> > >  		 * We want to fault in pages for [nstart; end) address range.
> > >  		 * Find first corresponding VMA.
> > > @@ -2058,8 +2069,14 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> > >  		 * Now fault in a range of pages. populate_vma_page_range()
> > >  		 * double checks the vma flags, so that it won't mlock pages
> > >  		 * if the vma was already munlocked.
> > > +		 *
> > > +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > > +		 * the faulting page with FOLL_TRIED, so the fault handler
> > > +		 * reports errors instead of making us retry forever.
> > >  		 */
> > > -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > > +		populate_end = (tried) ? nstart + PAGE_SIZE : nend;
> > > +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, tried);
> > > +		tried = !locked;
> > 
> > if the lock is dropped and another thread unmaps or moves the page, the
> > retry will look up the vma at or after the start address and will hit
> > the wrong one.
> > 
> > The initial patch saved the retry_addr to avoid this.
> 
> You're right. I handled this in a separate wrapper in an earlier version
> (See another attached code), but dropped that handling while simplifying
> the code because the wrapper seemed overly complicated.
> I'm not sure why I overlooked it...
> 
> Anyway, I think we don't need to save the retry_addr. it's enough to clear
> tried when it's required like:

That does cover off the case of finding a vma at the wrong address, but
allows for a new vma to be found that wasn't there before - which is
probably okay?  Probably should say it's okay somewhere for others (and
LLMs).

The code also uses a few different names for 'tried' or 'retry' or such,
which is a bit confusing - probably due to different authors.  Not a big
deal, but something to watch in future code.


> 
> @@ -2028,17 +2037,20 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>         struct vm_area_struct *vma = NULL;
>         int locked = 0;
>         long ret = 0;
> +       bool tried = false;
> 
>         end = start + len;
> 
>         for (nstart = start; nstart < end; nstart = nend) {
> +               unsigned long populate_end;
>                 /*
>                  * We want to fault in pages for [nstart; end) address range.
>                  * Find first corresponding VMA.
>                  */
>                 if (!locked) {
>                         locked = 1;
> -                       mmap_read_lock(mm);
> +                       if (mmap_read_lock_killable(mm))
> +                               return -EINTR;

This is part of the other patch (3?) and should stay in that one.

>                         vma = find_vma_intersection(mm, nstart, end);
>                 } else if (nstart >= vma->vm_end)
>                         vma = find_vma_intersection(mm, vma->vm_end, end);
>                         vma = find_vma_intersection(mm, nstart, end);
>                 } else if (nstart >= vma->vm_end)
>                         vma = find_vma_intersection(mm, vma->vm_end, end);
> @@ -2050,16 +2062,28 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>                  * range with the first VMA. Also, skip undesirable VMA types.
>                  */
>                 nend = min(end, vma->vm_end);
> -               if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
> +               if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
> +                       tried = false;
>                         continue;
> -               if (nstart < vma->vm_start)
> +               }
> +
> +               if (nstart < vma->vm_start) {
> +                       tried = false;
>                         nstart = vma->vm_start;
> +               }
> +
>                 /*
>                  * Now fault in a range of pages. populate_vma_page_range()
>                  * double checks the vma flags, so that it won't mlock pages
>                  * if the vma was already munlocked.
> +                *
> +                * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> +                * the faulting page with FOLL_TRIED, so the fault handler
> +                * reports errors instead of making us retry forever.
>                  */
> -               ret = populate_vma_page_range(vma, nstart, nend, &locked);
> +               populate_end = (tried) ? nstart + PAGE_SIZE : nend;
> +               ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, tried);
> +               tried = !locked;
>                 if (ret < 0) {
>                         if (ignore_errors) {
>                                 ret = 0;
> 
> > 
> > >  		if (ret < 0) {
> > >  			if (ignore_errors) {
> > >  				ret = 0;
> > > 
> > > -- 
> > > 2.43.0
> > > 
> 
> 
> ---------&<--------

Please send the whole patch as v2 instead of fragments.  It's a bit hard
to follow what's going on with the part of 3/3 in here, etc.

Thanks,
Liam

