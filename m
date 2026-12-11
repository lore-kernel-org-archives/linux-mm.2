Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF281606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftzgs97H
Received: by kanga.kvack.org (Postfix)
	id 937E86B05B0; Fri, 11 Dec 2026 13:36:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E7FF6B05B1; Fri, 11 Dec 2026 13:36:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FE1F6B05B2; Fri, 11 Dec 2026 13:36:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 18D476B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:36:00 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 896F6160B27
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:35:59 +0000 (UTC)
X-FDA: 85532556438.14.132F407
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id B5AD94000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:35:57 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ftzgs97H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797014157;
	b=BltkZ+37eFME0QUMcFxFSJPGP/MnUP2VBwD3a0XduE5KOegP9NCC114Kd75OBsvfFFoAgD
	a3QKFbtXdcyiTW2TNHBX8I/3l2DIv4Fj788KRALEXw8E9EVvJ551qVUu4VvzwsV3R7Vdp+
	gHgtxWciE2X2nKyqdUbbsavYraEvwUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797014157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9rbNzASZBxVhHfoWGz3y3aEbgAwK1J2DhUlRi2EgDW0=;
	b=Bx82IvRe4oOmOxrqk1B0rGg8E8AE2cfcql1oEN+zOJQYWtAgqDTTsgJuCbtE9cwTFqetom
	fmfUq0fXSvm46ptOeimYypFMjVpwP5zW/NBopBOgIOczFi1Ar9FYWSXnpPy78p4ka9cgX8
	RTA6bO7V4hcDZg+t/HsFEYujhJM5uHY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ftzgs97H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E189945122;
	Fri, 11 Dec 2026 18:35:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6F11F01562;
	Fri, 11 Dec 2026 18:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014156;
	bh=9rbNzASZBxVhHfoWGz3y3aEbgAwK1J2DhUlRi2EgDW0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ftzgs97HLzH4N90hbis25qKdaz8uAkCPGgpg69JVZl5KWA+2vhMNaOu70A17iWuE8
	 sLoBUFJOqDPpLl59xV0dWadv+XRQ1uZK1F7XrNXzIJk6uLfMai+4pwtmGYBS7pviWv
	 XZkCeqcsbAr+fj21VTOPM08MsyILff+yQ6I+rIAq3WZzIHn795626g7evkX+iJ4RBv
	 GPrbmbCbT9A3QYo6rub7Y9qC0xKGuXcgOD8owVa0wqhiLWuLas2S8vBfvcrUpxHgXP
	 dhOIxLYBw5x8YH8StTcz/qPI37XpyY3fbB0jsKICSFIh/7ofpELNPL+mhsptF7RmM8
	 Cq8r4EjOwoc0w==
Date: Fri, 11 Dec 2026 18:35:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
Subject: Re: [PATCH v3 07/10] mm/madvise: separate PTE-batch folio processing
Message-ID: <axwn50dMVzxHpFpl@gremlin>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-8-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210031403.3567263-8-gourry@gourry.net>
X-Stat-Signature: 5hy1fwnk7w5y5j195osjmo4h1yjkjg3t
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B5AD94000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797014157-378797
X-HE-Meta: U2FsdGVkX19kEdZqmEyftRxl0hxhNZIiKy14UTfOQZBiaaoTuX6lrF221BIFTPfnAzoacECT8M9xCKOf3cTx6vZQAiW986s1Wy1aXiwtao4I+coToEPCtKEc2im4j5OZIK3CBqD3LYaIsgC9QhAz1+Q555Iv3oZcdZqEu7i2XCNstoKdCjermT7JB+KpgoqbkY12egNP2pZPyw5NZdCrRq6mNa2ES9GeKlCgTIq+U3HKII2DO71TVk4Vy/irmni2ErvI4WKV89LOZyvlaAVmJobNKISCXTYaTGrsx3lFbfS1QGUmld9PXUiq6HS/ptvPyVBKe29dejNK7TIDCsqfrwlDHbyZszsAV6nu8Ph8MRWgxykzAxwPH3/mi61qi25wqzWhbYdn1kEehW23Ii1iRz7bd+212AsTfrSLM96OVzoS9suuFpWcimSM3O9L0KnfrfXHrxiQGwok3ybBl/sBkX7pLf2sTiek7K10oPHHzgcyy4HgMCxCxUM13IVuh4+uAxlh4CoB+89XXfk86ETaORPNIbgC6wRt3nktrLEsxUNzQn0HxP1a0OsQrhx9bl0wg2bCG0AC+SDt40F1tsaAd/sJ3KTNyc0JoBlVtS8CbdNewUU//rTzf0xIIKi4HqhzkSwBcWmg4tMRJ2njM3Gd12x7bHQVi3bowaEcuunZk3gr1PUe2llk16+jgzHN61l/hP3IT/GkLcERkYRVJR7Pah7yspSCPXcqSCBzOz5c5iByWaH0RcWxueGFenrEiz/kgSHK/tDm/xZ6ys0oZ3YlVedg97BGVu6mXPV0le7eMt6k7KxC/8tNAG8BB3RiJ4LvExlN6rr2nGt0UVIxALpkIl9n7j0mDPyj69N8CbF5zpYaDvp7ex2+ZBqC7NjH/fcNK6xiyhqwpQa/+YOPeRyaU/Gr1FHsnbIjCwTobg7CR0dreirgbmNM3PnFip+byw9GVFRuU/QWpHGuxMokpjJ
 YjiM3dv9
 mhTZqj7CVJymEosUS2ch2SrRW0f8sbRjDT3xkKc+oXLMn0aqCMWmR+vsZrcdmDQSgPxDWdrc3y6fhYZcIJcMAqDmq49gYgiCTigOPTguO4sa1iwsPmjkBFfw52HWoXvktFi/7nOcdWMPfw8uCYAAfjvtS95SnG5/wqo1AAjloGE8YIQgdsoVJuyHtkCQ5QVW8BdamlFtsg8uV/X03a16/AJT21uVPYkJSGCJjvwTTYd1Xaj25Fts3dgZeUDfv5HMeCzX/6eT9uguF406oP8cIzpMb19z84+/1Y/V2BX1rHtPC1OuXgsk7zS6EaOrWLjWzwt5CtYmHk8l6QwtFmwNubXSh1Af75rY80zJN9yL10S5DY7HeQJZ2heVSCl2D25cy6MOXWqnlf064G+NGhDcr8IGpDHQxWlcPdtLr9+4TCVFWp+tp9K2N7/QX6+xJZWijBVYsniFCm18/iWO66fEiFDg8jY/jO3KxuLt44Oj15ltfqSDSTL+l7Prk4EIMSJvIyj5kkTOG7nxG/bfwUnMBsmk7+g+k8t4upeN0QWTu/Hr7fQSLyGN6jt1glA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:14:00PM -0500, Gregory Price (Meta) wrote:
> Each pass of the PTE loop validates the entry, batches the PTEs that
> map one large folio, decides whether a partly mapped large folio must
> be split, and ages or isolates the folio.
>
> The split path also drops and retakes the PTE lock in the middle of
> that sequence.
>
> Move the per-batch work into madvise_lru_pte_batch_locked(), which
> runs under the PTE lock and returns a folio that needs splitting locked
> and referenced.
>
> The folio lookup goes into madvise_lru_pte_folio() and the MADV_COLD
> young-bit clearing into madvise_cold_ptes(). The loop drops the lock,
> splits the folio and maps the PTE table again at the same address.
>
> No functional change intended.
>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

LGTM, thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/madvise.c | 151 +++++++++++++++++++++++++++++----------------------
>  1 file changed, 86 insertions(+), 65 deletions(-)
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index 66c69d2b020f..39279154856e 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -440,6 +440,77 @@ static int madvise_lru_split_folio(struct folio *folio)
>  	return err;
>  }
>
> +static void madvise_cold_ptes(struct mmu_gather *tlb,
> +		struct vm_area_struct *vma, pte_t *pte, unsigned long addr,
> +		int nr, pte_t ptent)
> +{
> +	if (!pte_young(ptent))
> +		return;
> +
> +	clear_young_dirty_ptes(vma, addr, pte, nr, CYDP_CLEAR_YOUNG);
> +	tlb_remove_tlb_entries(tlb, pte, nr, addr);
> +}
> +
> +/* Return the normal folio mapped by a present PTE, or NULL. */
> +static struct folio *madvise_lru_pte_folio(struct vm_area_struct *vma,
> +		unsigned long addr, pte_t ptent)
> +{
> +	struct folio *folio;
> +
> +	if (pte_none(ptent) || !pte_present(ptent))
> +		return NULL;
> +
> +	folio = vm_normal_folio(vma, addr, ptent);
> +	if (!folio || folio_is_zone_device(folio))
> +		return NULL;
> +	return folio;
> +}
> +
> +/* Return a split candidate locked and referenced for use after the PTL drop. */
> +static struct folio *madvise_lru_pte_batch_locked(pte_t *pte,
> +		unsigned long addr, unsigned long end, struct mm_walk *walk,
> +		struct list_head *folio_list, bool pageout_anon_only, int *nr)
> +{
> +	const struct madvise_walk_private *private = walk->private;
> +	struct vm_area_struct *vma = walk->vma;
> +	pte_t ptent = ptep_get(pte);
> +	struct folio *folio;
> +
> +	*nr = 1;
> +	folio = madvise_lru_pte_folio(vma, addr, ptent);
> +	if (!folio)
> +		return NULL;
> +
> +	/* Split a large folio that the range only partly maps. */
> +	if (folio_test_large(folio)) {
> +		*nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
> +		if (*nr < folio_nr_pages(folio)) {
> +			if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
> +				return NULL;
> +			if (!folio_trylock(folio))
> +				return NULL;
> +			folio_get(folio);
> +			return folio;
> +		}
> +	}
> +
> +	/*
> +	 * Skip non-LRU folios and folios mapped elsewhere. A large folio here
> +	 * is fully mapped, so it is exclusive if its mapcount equals its page
> +	 * count.
> +	 */
> +	if (!folio_test_lru(folio) ||
> +	    folio_mapcount(folio) != folio_nr_pages(folio))
> +		return NULL;
> +	if (pageout_anon_only && !folio_test_anon(folio))
> +		return NULL;
> +
> +	if (!private->pageout)
> +		madvise_cold_ptes(private->tlb, vma, pte, addr, *nr, ptent);
> +	madvise_lru_folio(folio, private->pageout, folio_list);
> +	return NULL;
> +}
> +
>  #ifdef CONFIG_TRANSPARENT_HUGEPAGE
>  static void madvise_cold_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
>  		pmd_t *pmd, unsigned long addr, pmd_t orig_pmd)
> @@ -535,7 +606,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  	bool pageout = private->pageout;
>  	struct mm_struct *mm = tlb->mm;
>  	struct vm_area_struct *vma = walk->vma;
> -	pte_t *start_pte, *pte, ptent;
> +	pte_t *start_pte, *pte;
>  	spinlock_t *ptl;
>  	struct folio *folio = NULL;
>  	LIST_HEAD(folio_list);
> @@ -559,9 +630,6 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  	flush_tlb_batched_pending(mm);
>  	lazy_mmu_mode_enable();
>  	for (; addr < end; pte += nr, addr += nr * PAGE_SIZE) {
> -		nr = 1;
> -		ptent = ptep_get(pte);
> -
>  		if (++batch_count == SWAP_CLUSTER_MAX) {
>  			batch_count = 0;
>  			if (need_resched()) {
> @@ -572,69 +640,22 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  			}
>  		}
>
> -		if (pte_none(ptent))
> -			continue;
> -
> -		if (!pte_present(ptent))
> +		folio = madvise_lru_pte_batch_locked(pte, addr, end, walk,
> +				&folio_list, pageout_anon_only, &nr);
> +		if (!folio)
>  			continue;
>
> -		folio = vm_normal_folio(vma, addr, ptent);
> -		if (!folio || folio_is_zone_device(folio))
> -			continue;
> -
> -		/*
> -		 * If we encounter a large folio, only split it if it is not
> -		 * fully mapped within the range we are operating on. Otherwise
> -		 * leave it as is so that it can be swapped out whole. If we
> -		 * fail to split a folio, leave it in place and advance to the
> -		 * next pte in the range.
> -		 */
> -		if (folio_test_large(folio)) {
> -			nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
> -			if (nr < folio_nr_pages(folio)) {
> -				int err;
> -
> -				if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
> -					continue;
> -				if (!folio_trylock(folio))
> -					continue;
> -				folio_get(folio);
> -				lazy_mmu_mode_disable();
> -				pte_unmap_unlock(start_pte, ptl);
> -				start_pte = NULL;
> -				err = madvise_lru_split_folio(folio);
> -				start_pte = pte =
> -					pte_offset_map_lock(mm, pmd, addr, &ptl);
> -				if (!start_pte)
> -					break;
> -				flush_tlb_batched_pending(mm);
> -				lazy_mmu_mode_enable();
> -				if (!err)
> -					nr = 0;
> -				continue;
> -			}
> -		}
> -
> -		/*
> -		 * Do not interfere with other mappings of this folio and
> -		 * non-LRU folio. If we have a large folio at this point, we
> -		 * know it is fully mapped so if its mapcount is the same as its
> -		 * number of pages, it must be exclusive.
> -		 */
> -		if (!folio_test_lru(folio) ||
> -		    folio_mapcount(folio) != folio_nr_pages(folio))
> -			continue;
> -
> -		if (pageout_anon_only && !folio_test_anon(folio))
> -			continue;
> -
> -		if (!pageout && pte_young(ptent)) {
> -			clear_young_dirty_ptes(vma, addr, pte, nr,
> -					       CYDP_CLEAR_YOUNG);
> -			tlb_remove_tlb_entries(tlb, pte, nr, addr);
> -		}
> -
> -		madvise_lru_folio(folio, pageout, &folio_list);
> +		lazy_mmu_mode_disable();
> +		pte_unmap_unlock(start_pte, ptl);
> +		start_pte = NULL;
> +		if (!madvise_lru_split_folio(folio))
> +			nr = 0;
> +		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
> +		if (!start_pte)
> +			break;
> +		pte = start_pte;
> +		flush_tlb_batched_pending(mm);
> +		lazy_mmu_mode_enable();
>  	}
>
>  out:
> --
> 2.56.1
>

--
Cheers, Lorenzo

