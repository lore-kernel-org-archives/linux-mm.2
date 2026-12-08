Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CA43606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 07:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GvlMdgPo
Received: by kanga.kvack.org (Postfix)
	id 18A346B05B1; Tue,  8 Dec 2026 02:26:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13A9F6B05B2; Tue,  8 Dec 2026 02:26:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04FEE6B05B3; Tue,  8 Dec 2026 02:26:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CE1A76B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:26:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4492EC0BB4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:26:29 +0000 (UTC)
X-FDA: 85519982898.24.9732DAA
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0970540007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:26:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=GvlMdgPo;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf17.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796714787;
	b=4LCCQmxexPyyoRsXCTOT87r15PE6OAbuHko/0xZl6la3PlLJ2+Qf53u0+ILOcmCmBSaF4U
	Z3QJLOnOKPQygNx5kHzoJSM7P0kDy3RlUEcuulNzhCCDfcKgOucqDgyY64hEgsCoCfGpGO
	bdeS/mO8bbreaySVeH2FLkf4AXoSdqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796714787;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vDGTkg3lIq3oJ7l4A7CzNJwngoZomx94UNI+xd3tU48=;
	b=KBVkryqAskHsyHC5l/s556jYO2a/luFj49C/PTRtZTJhkq95l1OadIqPbYByD5DsQSpZd/
	VypTlt6TGbMtfR6CrK7m8HxAaZVW93jk7iQ5neuQoPhZkEQL4K0o3+aOog1eiDCEf/NVob
	Py/5DatJXhNJ5R2Zy2OTBRhwHOab3hQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=GvlMdgPo;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf17.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2A9721476;
	Mon,  7 Dec 2026 23:26:23 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 26F5D3F86F;
	Mon,  7 Dec 2026 23:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796714785; bh=MegPvz3qjXZjGSSOaXO2kku02NrEVoyrCWbe596QebU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=GvlMdgPogdnQ9BXWodiI9skv57DSbDMbEtXYh2feQcFv3yL76sSO79MCvkWFp+yg7
	 pucG9wxMRiygiDpo9by3T07jJQ+NvSuYkbrwyCDG5O+KHFbP++ZRGeGfYad3u40eN2
	 JBeOePWxLN4P+GrK3tRsecpuJSvRH2FeDwkPi1fg=
Date: Tue, 8 Dec 2026 07:26:20 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
Message-ID: <axexHF8G-ehr-WYp@e129823.arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
 <5tquqhc2n25vmdevfqsq76ws6r2cb4ifp2b3pz4fs6mrhjgio4@uktohq7tjr56>
 <axJ6F_epADx0JFqx@e129823.arm.com>
 <vu26lsrdoztheicqssi3a56va5zkgrbuut6pxfzvyscq7cbfb5@p4qdvowrvaiz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <vu26lsrdoztheicqssi3a56va5zkgrbuut6pxfzvyscq7cbfb5@p4qdvowrvaiz>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ohtxoefrby31h57ad5kzggoktzc7th8n
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0970540007
X-HE-Tag: 1796714786-347416
X-HE-Meta: U2FsdGVkX19HDq7+H/9kYM6H/1vz4DBjqGF9dcpgOqwOxxIoev+TdhOG9VltxReTQvi6Mjd7sb5FVzXCWOgB8EVH0+gtN80Lf7c3IDjBctrVpG6Gk1sdCK/mO9TqftaBtMsAiiE54MPiSiWS9+bpxrAm6xi+lZ5gLEzJzhyHA4Sebi4usp2c1o0eXcwUZXwWoskMalNIawRSdZhxhm2mJEfxWwflO9hq4o//88tly3PRuvayRm4av9YnhJM9LtZkRkY1buVOiZHcVW4Xkqi0hh7RR76QjimTj2gpP0wF8Y5p0AWBVbmkVH4qrN7mInM7+bx+HWyiATrd7fdJDPLrjyPUJyaiOAnGZ2NlaNIuu3tF4IGfpsP7c+HC/ZmTReUBR4d+sGb5z4ocGp0tvQShX+ZPs+gKrnxVvm7Pof/ghFo24sT8wXyI/Zkq7b+XJWNFXWpNq8kiv86SLPy97uBmCvWGHavjL/spYdOqu1w/UkVLscODm7q+45ORq/wslxhBLAep34k31kFb3dZwKfPo64rYVLvVHJX9gNTBD8wydiByyuSiLFIQ0z7rwaxdSxz3JDOizxPrsRr6n/iqwsndbKZdL/1eaSMotvyQSknmWxrcQMDxWMpHORd1sCo1Er9tTNRXLjfYOitU+mKXOE5mVhOioE2Gcjd53UXxV1FW7p/QWMRop1yMnjN66t8f/XbVZTlAAboLhg4L99r7HQMUMbKsZZvOpXSJQX37Z9DlIemOJ40zQKs0NX/c+HKGQfJ9+NFJAAJ7A22eecZX3GaljMZkGykFx6U/TawtqdGtMBQVCjdwpCqoagbZ8XmWWqlfDqC0nAxPcvgsM+xjG+/a1rpTqpvIASA1llCb9B3Aul2xiIagY/lgLinWCqE+/dEnO6c04lM/CUXx8vtNLIgfyiE+Tgt48xrjsU54pZVtNYOfLcXYKAxWuicQ8cMYNihPeG75lVaG+pezA2MVLnA
 Fh6uEWSE
 PkBIpaGGuvT+WX7StOnTJB6gJo51Coou0uPiH0cUAIbeloql8/KTMQwVtDpYaxljKHVGzpyS5MW38Vtz+/ppbWzyfzzggLHFc41tNxJ9Lo9uYumEZhJk4gAuoGSd+P5pCLEZXf+kXfZTjsvW3dXbITctpMhrcKQnCXx1FArlmVs5SYzNKUoYUnzMmnJW0E3OGM5GzUAAlTJhR5UOrueL5yWpex2s+2NTHVJzzXHv6FnMvWZklE2A0omyAPYGWGISB1ZTQQ3acDdRy0hQBCegBPn1yWt3Po84zc0G2EzibNvTQ3bkyCvO0CLtJs/kTmRardHNKQNqA6Z2A2fPn6bBuqk/lREhwxq7QHdJMjwXUFyAKFzKmJipYFXjv/l4mm71N2pbi7ChKj4ofsNv0Nlx9P0RSUa+jfwIKTsHj2SiwYqBzbenp/wlHbKy8JRf73ZHdv99ML6QxRcDcQolQM9pzoL68nU0nP77O76l5VdrUb3bfMePhWQWdLfYGTX2VouH1ygu73obHjUAKVtFlZuhamTvyUN0d4HK/5f9AKeOAuBAkk3TtwIZ/4r6f97hL0tVbl6DON+KnDxEd9eSVHPvjumGm2FOuyjZs1pCm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:52:18AM -0500, Liam R. Howlett wrote:
> On 26/12/04 08:30AM, Yeoreum Yun wrote:
> > On Thu, Dec 03, 2026 at 10:23:05PM -0500, Liam R. Howlett wrote:
> > > On 26/12/03 03:17PM, Yeoreum Yun wrote:
> > > > When populating a file mapping whose reads repeatedly fail,
> > > > __mm_populate() can retry the same page indefinitely.
> > > > 
> > > > On the first fault, filemap_fault() may drop mmap_lock before reading
> > > > the page and return VM_FAULT_RETRY without reporting the read error.
> > > > __get_user_pages() then returns the number of pages processed, which
> > > > may be zero. However, __mm_populate() retries the faulting page without
> > > > FOLL_TRIED, allowing this sequence to repeat indefinitely.
> > > > 
> > > > To address this, track whether __get_user_pages() dropped mmap_lock
> > > > After reacquiring the lock and looking up the VMA again, retry a single
> > > > page with FOLL_TRIED.
> > > > 
> > > > Fixes: 6b4c9f446981 ("filemap: drop the mmap_sem for all blocking operations")
> > > 
> > > Cc: Stable ?
> > 
> > Ah I missed. Thanks.
> > 
> > 
> > > 
> > > > Co-developed-by: Harrison Crosse <harrison@crosse.dev>
> > > 
> > > You are missing Harrison's signed-off-by here.
> > 
> > Yeap. Will do.
> > 
> > > 
> > > > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > > > ---
> > > >  mm/gup.c | 27 ++++++++++++++++++++++-----
> > > >  1 file changed, 22 insertions(+), 5 deletions(-)
> > > > 
> > > > diff --git a/mm/gup.c b/mm/gup.c
> > > > index ec0bc9920216..d2ff0b667e37 100644
> > > > --- a/mm/gup.c
> > > > +++ b/mm/gup.c
> > > > @@ -1886,7 +1886,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
> > > >  }
> > > >  
> > > >  /**
> > > > - * populate_vma_page_range() -  populate a range of pages in the vma.
> > > > + * __populate_vma_page_range() -  populate a range of pages in the vma.
> > > >   * @vma:   target vma
> > > >   * @start: start address
> > > >   * @end:   end address
> > > 
> > > Please add @retry: to the documentation, it'll create a warning for the
> > > docs people otherwise.
> > 
> > Okay. Thanks!
> > 
> > > 
> > > > @@ -1905,8 +1905,8 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
> > > >   * If @locked is non-NULL, it must held for read only and may be
> > > >   * released.  If it's released, *@locked will be set to 0.
> > > >   */
> > > > -long populate_vma_page_range(struct vm_area_struct *vma,
> > > > -		unsigned long start, unsigned long end, int *locked)
> > > > +static long __populate_vma_page_range(struct vm_area_struct *vma,
> > > > +		unsigned long start, unsigned long end, int *locked, bool retry)
> > > >  {
> > > >  	struct mm_struct *mm = vma->vm_mm;
> > > >  	unsigned long nr_pages = (end - start) / PAGE_SIZE;
> > > > @@ -1949,8 +1949,10 @@ long populate_vma_page_range(struct vm_area_struct *vma,
> > > >  	else
> > > >  		gup_flags |= FOLL_FORCE;
> > > >  
> > > > -	if (locked)
> > > > +	if (locked) {
> > > >  		gup_flags |= FOLL_UNLOCKABLE;
> > > > +		gup_flags |= (retry) ? FOLL_TRIED : 0;
> > > > +	}
> > > 
> > > An if statement is longer, but worth it here, imo.
> 
> You missed this one ^
> 
> This looks cleaner when written in 2 if statements:
> 
> if (locked)
> 	...
> if (locked && retry)
> 	...
> 
> The compiler will generate decent code for this and it will be less
> likely to be read incorrectly/missed by others.

Yeap. just for the simply concept to show without saving former address.
Thanks to remind.

> 
> 
> 
> > > 
> > > >  
> > > >  	/*
> > > >  	 * We made sure addr is within a VMA, so the following will
> > > > @@ -1962,6 +1964,13 @@ long populate_vma_page_range(struct vm_area_struct *vma,
> > > >  	return ret;
> > > >  }
> > > >  
> > > > +
> > > 
> > > double blank line.
> > 
> > Grr. Sorry. I'll get rid of it.
> > 
> > > 
> > > > +long populate_vma_page_range(struct vm_area_struct *vma,
> > > > +		unsigned long start, unsigned long end, int *locked)
> > > > +{
> > > > +	return __populate_vma_page_range(vma, start, end, locked, false);
> > > > +}
> > > > +
> > > >  /*
> > > >   * faultin_page_range() - populate (prefault) page tables inside the
> > > >   *			  given range readable/writable
> > > > @@ -2028,10 +2037,12 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> > > >  	struct vm_area_struct *vma = NULL;
> > > >  	int locked = 0;
> > > >  	long ret = 0;
> > > > +	bool tried = false;
> > > >  
> > > >  	end = start + len;
> > > >  
> > > >  	for (nstart = start; nstart < end; nstart = nend) {
> > > > +		unsigned long populate_end;
> > > >  		/*
> > > >  		 * We want to fault in pages for [nstart; end) address range.
> > > >  		 * Find first corresponding VMA.
> > > > @@ -2058,8 +2069,14 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> > > >  		 * Now fault in a range of pages. populate_vma_page_range()
> > > >  		 * double checks the vma flags, so that it won't mlock pages
> > > >  		 * if the vma was already munlocked.
> > > > +		 *
> > > > +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > > > +		 * the faulting page with FOLL_TRIED, so the fault handler
> > > > +		 * reports errors instead of making us retry forever.
> > > >  		 */
> > > > -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > > > +		populate_end = (tried) ? nstart + PAGE_SIZE : nend;
> > > > +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, tried);
> > > > +		tried = !locked;
> > > 
> > > if the lock is dropped and another thread unmaps or moves the page, the
> > > retry will look up the vma at or after the start address and will hit
> > > the wrong one.
> > > 
> > > The initial patch saved the retry_addr to avoid this.
> > 
> > You're right. I handled this in a separate wrapper in an earlier version
> > (See another attached code), but dropped that handling while simplifying
> > the code because the wrapper seemed overly complicated.
> > I'm not sure why I overlooked it...
> > 
> > Anyway, I think we don't need to save the retry_addr. it's enough to clear
> > tried when it's required like:
> 
> That does cover off the case of finding a vma at the wrong address, but
> allows for a new vma to be found that wasn't there before - which is
> probably okay?  Probably should say it's okay somewhere for others (and
> LLMs).

Okay. might be add small comment.

> 
> The code also uses a few different names for 'tried' or 'retry' or such,
> which is a bit confusing - probably due to different authors.  Not a big
> deal, but something to watch in future code.

Acked.

> 
> 
> > 
> > @@ -2028,17 +2037,20 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >         struct vm_area_struct *vma = NULL;
> >         int locked = 0;
> >         long ret = 0;
> > +       bool tried = false;
> > 
> >         end = start + len;
> > 
> >         for (nstart = start; nstart < end; nstart = nend) {
> > +               unsigned long populate_end;
> >                 /*
> >                  * We want to fault in pages for [nstart; end) address range.
> >                  * Find first corresponding VMA.
> >                  */
> >                 if (!locked) {
> >                         locked = 1;
> > -                       mmap_read_lock(mm);
> > +                       if (mmap_read_lock_killable(mm))
> > +                               return -EINTR;
> 
> This is part of the other patch (3?) and should stay in that one.

Yes. it's a mistake while to show other part.


> 
> >                         vma = find_vma_intersection(mm, nstart, end);
> >                 } else if (nstart >= vma->vm_end)
> >                         vma = find_vma_intersection(mm, vma->vm_end, end);
> >                         vma = find_vma_intersection(mm, nstart, end);
> >                 } else if (nstart >= vma->vm_end)
> >                         vma = find_vma_intersection(mm, vma->vm_end, end);
> > @@ -2050,16 +2062,28 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >                  * range with the first VMA. Also, skip undesirable VMA types.
> >                  */
> >                 nend = min(end, vma->vm_end);
> > -               if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
> > +               if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
> > +                       tried = false;
> >                         continue;
> > -               if (nstart < vma->vm_start)
> > +               }
> > +
> > +               if (nstart < vma->vm_start) {
> > +                       tried = false;
> >                         nstart = vma->vm_start;
> > +               }
> > +
> >                 /*
> >                  * Now fault in a range of pages. populate_vma_page_range()
> >                  * double checks the vma flags, so that it won't mlock pages
> >                  * if the vma was already munlocked.
> > +                *
> > +                * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > +                * the faulting page with FOLL_TRIED, so the fault handler
> > +                * reports errors instead of making us retry forever.
> >                  */
> > -               ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > +               populate_end = (tried) ? nstart + PAGE_SIZE : nend;
> > +               ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, tried);
> > +               tried = !locked;
> >                 if (ret < 0) {
> >                         if (ignore_errors) {
> >                                 ret = 0;
> > 
> > > 
> > > >  		if (ret < 0) {
> > > >  			if (ignore_errors) {
> > > >  				ret = 0;
> > > > 
> > > > -- 
> > > > 2.43.0
> > > > 
> > 
> > 
> > ---------&<--------
> 
> Please send the whole patch as v2 instead of fragments.  It's a bit hard
> to follow what's going on with the part of 3/3 in here, etc.

Okay. Thanks!

-- 
Sincerely,
Yeoreum Yun

