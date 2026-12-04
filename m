Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8040606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fmpByxjK
Received: by kanga.kvack.org (Postfix)
	id E11BD6B05B4; Thu,  3 Dec 2026 22:23:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC1E56B05B5; Thu,  3 Dec 2026 22:23:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFF736B05B6; Thu,  3 Dec 2026 22:23:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A2E8E6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:23:14 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 297E91A024E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:23:14 +0000 (UTC)
X-FDA: 85504854708.09.D5B9E3E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0FAD280007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:23:11 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=fmpByxjK;
	spf=pass (imf02.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796354592;
	b=TpBQbMGNMuyxivs00BQn3NQ+yzooJ5MehKTAWNbweqwnUdRcf3AHxgQfz5TjNgE/sEhxYJ
	bsZ7CHQKCHS7dAqnkF0V+9sXc0UI1O3OGGb3hBqoDP792gDkoUzJeRIBuSEsXgffwhFhIk
	A0JfbC9BCcUMMiP8+M1iQ+quD2a0w8A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796354592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=56FneCIReiUYhkPMhZZUNyJr0mfy5pAYJj1WwXeo3l0=;
	b=ysj4lQyhMZAL2Gqtf5vHYyX//YGcyCY1daalMABKvNURWCmTPomRDMW6eOpl/GYSb9SDNT
	+ntkJhM99L6xwkKDSLl5QKS+zkLiOFbckInSHIp7Bsilr8/mPK7FTaAnzMvVExfXbbItX6
	/vU0pyX+nlmhkBx3izzT+mFTDKnLteg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=fmpByxjK;
	spf=pass (imf02.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=56FneCIReiUYhkPMhZZUNyJr0mfy5pAYJj1WwXeo3l0=; b=fmpByxjKyUxmWjORdevFz9q0SP
	Fmo6KcoeaCPeWwgnn4ox5ti/pNzBcKyvddk1eYRacGrocilu5y0pJ7t1zBOHNQJ3/3Jh0AuP6Y5Xb
	LZ6qUzrnMv9sCRTnhp8Tt2mMfQ+spBSqTsXxX2H+3IPYEMv7uchSG8+IyRxwKdbiBJ70/qqSZ/R0m
	sDYcDKZ/mgbag8hfbma8SMzexxiUSOeT8MDiT1yXQtYPu4fEsmwlYpjK7RzoNyZGzDWU399e2pGUj
	jaCppr7nXOf4vCGnb9MBwdxSFZsaWreCldUwNlXSVhELproTBtvFxVFQvf0GHQl74YOWp5nIdgT4A
	TRAYegUw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJt5-0000000GWNr-3HDe;
	Fri, 04 Dec 2026 03:23:08 +0000
Date: Thu, 3 Dec 2026 22:23:05 -0500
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
Message-ID: <5tquqhc2n25vmdevfqsq76ws6r2cb4ifp2b3pz4fs6mrhjgio4@uktohq7tjr56>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
X-Stat-Signature: am3acmkapfkzadomgeu6k9e8mefw7hqd
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0FAD280007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796354591-137824
X-HE-Meta: U2FsdGVkX19gNEd0Gflk36TP6RbGqGu3DDQz6IF7vQVbOvPWrGf40IHT8tPAfKIuJ7+4gmifWgcwJ1O57Jvx9hibeG2XgFKkiwf4L2re5OUQYOoewpuFNVZSUQVIRYSLYm3Mu8BTZnisDCzv7D6GhP5BNbc/VCwNZOpAIXN3eZBgC0nOyyY2u4CesrPoH1LQuOBim688EbFdjs0k6aXDZhbAdlIWPvupnzizmt+ruB8ZxRLW39GGrNZ2z2R2+WKMopJXrpUjfgXi3fDQWwgPfBTtUecFUh5ShYITSPwZnAJguBBPV79Z4heVTnsBVOvPLIKhn6aacMEo3y/rGbnynz8x42dHGMT8YuYqD3uowE/VNuLxGMeOA/E5HbPVdoBncyegJ90gvp6nQBbWQ+QT2CZ8E2qAfSql9aSbR/lr3dlChtRJgugIC2oNaX1HXdOirv2yL6oc7s3tzj6oXUX6JUxIr/puryqk+8YHh4Ddfopyn42Luxt7k/QHHzurMyaA2hQhwuEU8MpIv0TswuVgzogP/pRDRKO+UVxnFAu6TJZ475pjb/smCWr4H+/rLMbJRo7K7/xPUyaQCk8K9iayTR8qGhbP4KeIsm4S5vqidNYeHG9v67iQgM2IAluhkeSvMt81zlOE1Gwov5liV/h3wEZk/auOhto/8wKXRHeOFqDYwHR7uSWVMab6/jGQwYxz79YXMwL6kLIZGtRJmLnO67NjMZnrm6VQ2rIN85TMD6JVFi/lbayyH8HDTeoKb4kIjcieVrDtq6An8o/5GVhEoqY2bsVIhItTnLucw1RWcmo1rONCFTQ0/d+E4HllP/+0zL0cCzoyLJO0fZNJz+85Yb/oacOEcYVS39KSCWbPqtoyQiVEbdcPMzgRBcIw0JoX32pQQbX2BUHBLF2wPPJqZPeY4D1NaEP5HI+BPybTTE19vqzt3UIqotmy+tt2/2b8ySpz+GTIU+FD9S8FaZ1
 lovNjAij
 +7u0U7EazyzRfp+chRujpkVFLbvyHiGMrtpuJ7NNpaqNzFi+EgbXoSEbQWyLvqhtYA3Md4Rkkl0ymBcj8Pooa90i536gOr46j35j8g0Faep9HLkjnYGh89f9XZLpxAjKm6JHNk8xg2zfHAI/5hAsj+IZKqbt/MCT0H28MbI1pZKvfKZ7v1ygSutBXuIBtIeS3oNnykqX/oGV591RB/s1fDhK/5J02pTy+ms14uYZBwaeEyb6bOtmylfpZIIzPvoQIgsfeyYTFy/Mon//dMwTozjwxwL6ElvYrbOTqSnsT6YObjBg8au9SXfdWD189XMXuxZa9upwWfLArsGXpYL1VRoyRpvwmYmLpYXhJZx2eZwDWPHxbdvq2Wb472DwUrRBz8+N+qSehhojdCVX8RsvgCVOMZNwWxFubVUrPnGPaupHcAPyT2kcu4a0btz7fRq9Jcm21U4YInAfixYIL8rbZHiJWYhvmoTHnfpqxcH1VgYMD2nl7+imL/HSkeSsXiqJfU32iKNEANhtfOISuBxxeBunHUN4wn0uoPBur5eJsEg7jikSbe72HYqTqUj9+PT8YGaeIegmCACcKZqBlyYCw6IGBBFPRMoWmgDxp+NUs9CKZYH0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 03:17PM, Yeoreum Yun wrote:
> When populating a file mapping whose reads repeatedly fail,
> __mm_populate() can retry the same page indefinitely.
> 
> On the first fault, filemap_fault() may drop mmap_lock before reading
> the page and return VM_FAULT_RETRY without reporting the read error.
> __get_user_pages() then returns the number of pages processed, which
> may be zero. However, __mm_populate() retries the faulting page without
> FOLL_TRIED, allowing this sequence to repeat indefinitely.
> 
> To address this, track whether __get_user_pages() dropped mmap_lock
> After reacquiring the lock and looking up the VMA again, retry a single
> page with FOLL_TRIED.
> 
> Fixes: 6b4c9f446981 ("filemap: drop the mmap_sem for all blocking operations")

Cc: Stable ?

> Co-developed-by: Harrison Crosse <harrison@crosse.dev>

You are missing Harrison's signed-off-by here.

> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> ---
>  mm/gup.c | 27 ++++++++++++++++++++++-----
>  1 file changed, 22 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index ec0bc9920216..d2ff0b667e37 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1886,7 +1886,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>  }
>  
>  /**
> - * populate_vma_page_range() -  populate a range of pages in the vma.
> + * __populate_vma_page_range() -  populate a range of pages in the vma.
>   * @vma:   target vma
>   * @start: start address
>   * @end:   end address

Please add @retry: to the documentation, it'll create a warning for the
docs people otherwise.

> @@ -1905,8 +1905,8 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>   * If @locked is non-NULL, it must held for read only and may be
>   * released.  If it's released, *@locked will be set to 0.
>   */
> -long populate_vma_page_range(struct vm_area_struct *vma,
> -		unsigned long start, unsigned long end, int *locked)
> +static long __populate_vma_page_range(struct vm_area_struct *vma,
> +		unsigned long start, unsigned long end, int *locked, bool retry)
>  {
>  	struct mm_struct *mm = vma->vm_mm;
>  	unsigned long nr_pages = (end - start) / PAGE_SIZE;
> @@ -1949,8 +1949,10 @@ long populate_vma_page_range(struct vm_area_struct *vma,
>  	else
>  		gup_flags |= FOLL_FORCE;
>  
> -	if (locked)
> +	if (locked) {
>  		gup_flags |= FOLL_UNLOCKABLE;
> +		gup_flags |= (retry) ? FOLL_TRIED : 0;
> +	}

An if statement is longer, but worth it here, imo.

>  
>  	/*
>  	 * We made sure addr is within a VMA, so the following will
> @@ -1962,6 +1964,13 @@ long populate_vma_page_range(struct vm_area_struct *vma,
>  	return ret;
>  }
>  
> +

double blank line.

> +long populate_vma_page_range(struct vm_area_struct *vma,
> +		unsigned long start, unsigned long end, int *locked)
> +{
> +	return __populate_vma_page_range(vma, start, end, locked, false);
> +}
> +
>  /*
>   * faultin_page_range() - populate (prefault) page tables inside the
>   *			  given range readable/writable
> @@ -2028,10 +2037,12 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  	struct vm_area_struct *vma = NULL;
>  	int locked = 0;
>  	long ret = 0;
> +	bool tried = false;
>  
>  	end = start + len;
>  
>  	for (nstart = start; nstart < end; nstart = nend) {
> +		unsigned long populate_end;
>  		/*
>  		 * We want to fault in pages for [nstart; end) address range.
>  		 * Find first corresponding VMA.
> @@ -2058,8 +2069,14 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  		 * Now fault in a range of pages. populate_vma_page_range()
>  		 * double checks the vma flags, so that it won't mlock pages
>  		 * if the vma was already munlocked.
> +		 *
> +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> +		 * the faulting page with FOLL_TRIED, so the fault handler
> +		 * reports errors instead of making us retry forever.
>  		 */
> -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> +		populate_end = (tried) ? nstart + PAGE_SIZE : nend;
> +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, tried);
> +		tried = !locked;

if the lock is dropped and another thread unmaps or moves the page, the
retry will look up the vma at or after the start address and will hit
the wrong one.

The initial patch saved the retry_addr to avoid this.

>  		if (ret < 0) {
>  			if (ignore_errors) {
>  				ret = 0;
> 
> -- 
> 2.43.0
> 

