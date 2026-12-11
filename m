Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91EAE606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6xtq7wQ
Received: by kanga.kvack.org (Postfix)
	id 970AB6B0627; Fri, 11 Dec 2026 11:41:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FB756B0629; Fri, 11 Dec 2026 11:41:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EC006B062A; Fri, 11 Dec 2026 11:41:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 00CFC6B0627
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:41:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 55A02A0B32
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:41:21 +0000 (UTC)
X-FDA: 85532267562.13.E85816A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id A9E53C0005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:41:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T6xtq7wQ;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007279;
	b=iTJYjAn36cB1UQZ//y7qtPLXiZ/u/i7qq0chqZ28gOKGKrgaghgb/Gd7a4giUNKJlm8RQv
	NtriM39g3KJzECUQm5SslTIECIa90O+t7Yy/XKfimchAJOjiLOZMfHhg+OY2BCKxwvt5hp
	gt5PL5t0K9Bx9qlJqEBZ8X5LkfUkD9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EOCBcWxabeehQRRenGzDp5/TiN50gWlnWiBfvLDBifU=;
	b=SF/tXJJTqHzHruJzS1qTsnP9GL9MKrgH1hpkZ356RwoMPj5gCmK71KGaOyRFTaOl7wJ1Qy
	ZyIqM0k9ntSfN0B5upjF/QYDE1XMB/giTevCVqcGW9w1RZb0EGlbEzegvCuk8mMBKNmGTe
	acTHdMT0baB6NJJ6+AXnF8biewrnR70=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T6xtq7wQ;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF1044166A;
	Fri, 11 Dec 2026 16:41:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7718B1F01562;
	Fri, 11 Dec 2026 16:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007278;
	bh=EOCBcWxabeehQRRenGzDp5/TiN50gWlnWiBfvLDBifU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T6xtq7wQ7eyK4PdOXtD6twx8loMxWAAsT4vx2DiwBa+CXg+9fDQLxu9PkSdtD9vHx
	 9WEqZbjJ1hIeHnIWN8c4KKpMGBmAcc5TOH8zPXgHVjYG5UlZm1MCuHVHhAHiQe5fj1
	 /iWOrSayaFSW7UreKkQe0X7wz2cCUhmfGvSYjDsSKjByWczQValGjEQBmALFk2RY4/
	 XzwZm2lNPBmaQ0hcu0fEXmXnvgh7mByCHIa8DYrwmRm//j/t85t54Y10x8j9hL+o/P
	 ExJrSUdTYT4eLZTssj4ubC5TqzedBRA8C08yUkI11VPhMK3OeLoWUBox3l9W8m7vqw
	 0+KWnJSTgBd/Q==
Date: Fri, 11 Dec 2026 16:41:12 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
Subject: Re: [PATCH v3 06/10] mm/madvise: separate huge PMDs from the PTE walk
Message-ID: <axwm5xVLvhfI0Q4P@gremlin>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-7-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210031403.3567263-7-gourry@gourry.net>
X-Rspam-User:
X-Rspamd-Queue-Id: A9E53C0005
X-Rspamd-Server: rspam03
X-Stat-Signature: eynncrod5gq9bus61gk3urimqztyudkq
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007279-579323
X-HE-Meta: U2FsdGVkX19T3O9OcQRMOwfLtPNIs9PUrBsetNpPHxu8IxzlwdJju5TitENfOjvGhsEm222RliSkUcimEppB35oePNQFn9oYaK4seg7wQhxq2uB4O1WLbEteXD3rwQb5GpYh67R0BhC2c6kVNjvk/TsnjxYYWhuKAsPuKOYJ2tff4tfq34lNG1jd8qMtNwRUDsTLQETYNukMomXDcrCgzFMNmXtpMr97M1hVYSm7G3RVdcO1Goe5m0FpnY4LrRqzpKtnFjDQkJtsrO7XfHoy9++TZvPI8jh+UQDcQEj+m8+wpf7uW80Yy+LlpBt7fbTdSe40zAFQY9Paf4okdE1uXuvcacHqNLJZFU9NogaGbdJ2RqA3toJr9L+cckJLjhZqurAXB+D38c9TkdOFBM1PoR3mwJ1sRGwa3JRB42TeYYLMJ8BwX6JiOGfF1dpJ0vIS3IpSzS1CnESqO/pPHXcpl9s+nXFXdXjbl/QecaB0Ys1mDty7ZwRzHG+H/zoo1BeVp4mQiiWqmhUDxMdV020m7lMxijtaZj3jhN7v7B6rvK2cp5ZPRBlEIJoJ/+aGo1Uu8acQ3OZTLK/N4MNCH8UxP3I0X2UnyQB1bkrtax6VlNH/jOwM5VWtes4Hoo3wUkyn6IJYGaAyRA+VG45phVl7WuY6QuXdgsWhWP1EgNMU7YU3Ute4Nu7cuy8eMQtjX9IqK9IsRlcLtUarto6CCJfFRzHkP/ci5l6XIlDXUwr7XxMpxkyiomLukZbPOMMCWVUA2QFD9vuOh9Ep226wi0qM4zUlGiMaHDmBgGUdzWjX8TSAlXW/tCFUjW9n9TqSypGpdfderP8VLeBc/tk4lfkz4WFfHRTihWrbBzJcif1KvhciRzcOjuOcn7d04qespS3E0uXUqPIg7dX6UQAJQishGFYOb1nXZBdUp9MeljsIaral28XVz8QdcW7A8NNgrsK+iLIcExR70d6S4ke7lUL
 G7OThLo5
 D84HjkYjbyjNG9yfMm+mv1CszYc3EOYH8FWt9c8prc7UJKe6944PxMTMzUfFpvxAM/mtm2zuKXorHimAaAf36ZgiLr4UcI6Y0gg6yeI1hRYmExk05oaZSVa07buE+xit94URXQg7AVpo2iZ0uuAh0Qooh37AiWYHNotcTNIUlFGUWLUuuEeNngHZFidwAtsYEJe/SFwqVysEeYpBJeynCNAtY8NPWhf3QpXLs/UyyssVAvnttacKWc3SQ384rEb5F8gqSOKa8KcNKIaeBcwS8Qt1fgJzMTD6W3FwdNOfZk6opZZBENTdIdpiYPOG8l9iYEMSzs3h6IDshLAndPLHItMV5tTkvaPAkUDOKhUe77K/pJ4U4xnf68uH+b8bCZQD7q/hiEZ0R3YmTkk+jYMQTHaneleZDe8TAerX2YSAdBzwZbovlH+dmLW01EfJMYP0/ZeJVXJ/uMrmJ4Y5Y/wroplyu9pnXrMUNiUWhwkANr2mcHj0aQmSwK8bIm97Wuu8ombQVoQtsTgcT+SM+ovLoGiXj1rAw5eHmYlUB+8RN6KYXjGihQOpp+a3vl0jdauS1f9UZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:13:59PM -0500, Gregory Price (Meta) wrote:
> madvise_lru_pmd_entry() still handles a huge PMD inline, and jumps
> into its PTE walk with a goto when the huge-PMD folio was split.
>
> The PMD lock, the split and the reclaim of the advised folio all
> share a function with the PTE-table loop.
>
> Move the huge-PMD path into madvise_lru_huge_pmd(), which takes the
> PMD lock, advises or splits the folio and reclaims, and returns false
> only when the caller must walk the new PTEs.
>
> It uses the end address passed by walk_pmd_range(), which is already
> clamped to the PMD boundary, instead of recomputing it.
>
> No functional change intended.
>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

LGTM, one small nit below.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/madvise.c | 97 +++++++++++++++++++++++++++++++---------------------
>  1 file changed, 58 insertions(+), 39 deletions(-)
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index 37612ce7fba6..66c69d2b020f 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -469,6 +469,62 @@ static struct folio *madvise_lru_huge_pmd_folio(struct vm_area_struct *vma,
>  		return NULL;
>  	return folio;
>  }
> +
> +/*
> + * Return false only when the folio was split and the caller must walk the
> + * new PTEs.
> + */
> +static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
> +		unsigned long next, struct mm_walk *walk,
> +		bool pageout_anon_only)
> +{
> +	const struct madvise_walk_private *private = walk->private;
> +	const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
> +	struct mmu_gather *tlb = private->tlb;
> +	struct vm_area_struct *vma = walk->vma;
> +	bool pageout = private->pageout;
> +	LIST_HEAD(folio_list);
> +	struct folio *folio;
> +	spinlock_t *ptl;
> +	pmd_t orig_pmd;
> +
> +	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
> +	ptl = pmd_trans_huge_lock(pmd, vma);
> +	if (!ptl)
> +		return true;
> +
> +	orig_pmd = *pmd;
> +	folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
> +			pageout_anon_only);
> +	if (!folio)
> +		goto unlock;
> +
> +	if (!spans_pmd) {
> +		if (!folio_trylock(folio))
> +			goto unlock;
> +		folio_get(folio);
> +		spin_unlock(ptl);
> +		return madvise_lru_split_folio(folio) != 0;

NIT: could just be return !madvise_lru_split_folio(folio)

> +	}
> +
> +	if (!pageout)
> +		madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
> +	madvise_lru_folio(folio, pageout, &folio_list);
> +unlock:
> +	spin_unlock(ptl);
> +	if (pageout)
> +		reclaim_pages(&folio_list);
> +	cond_resched();
> +	return true;
> +}
> +#else
> +/* pmd_trans_huge() is always false without THP, so this is never called. */
> +static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
> +		unsigned long next, struct mm_walk *walk,
> +		bool pageout_anon_only)
> +{
> +	return false;
> +}
>  #endif
>
>  static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
> @@ -492,46 +548,9 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
>  			    !can_do_file_pageout(vma);
>
> -#ifdef CONFIG_TRANSPARENT_HUGEPAGE
> -	if (pmd_trans_huge(*pmd)) {
> -		pmd_t orig_pmd;
> -		unsigned long next = pmd_addr_end(addr, end);
> -		const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
> -
> -		tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
> -		ptl = pmd_trans_huge_lock(pmd, vma);
> -		if (!ptl)
> -			return 0;
> -
> -		orig_pmd = *pmd;
> -		folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
> -				pageout_anon_only);
> -		if (!folio)
> -			goto huge_unlock;
> -
> -		if (!spans_pmd) {
> -			if (!folio_trylock(folio))
> -				goto huge_unlock;
> -			folio_get(folio);
> -			spin_unlock(ptl);
> -			if (!madvise_lru_split_folio(folio))
> -				goto regular_folio;
> -			return 0;
> -		}
> -
> -		if (!pageout)
> -			madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
> -		madvise_lru_folio(folio, pageout, &folio_list);
> -huge_unlock:
> -		spin_unlock(ptl);
> -		if (pageout)
> -			reclaim_pages(&folio_list);
> -		cond_resched();
> +	if (pmd_trans_huge(*pmd) &&
> +	    madvise_lru_huge_pmd(pmd, addr, end, walk, pageout_anon_only))
>  		return 0;
> -	}
> -
> -regular_folio:
> -#endif
>  	tlb_change_page_size(tlb, PAGE_SIZE);
>  restart:
>  	start_pte = pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
> --
> 2.56.1
>

--
Cheers, Lorenzo

