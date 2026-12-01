Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33673606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeXgGcrV
Received: by kanga.kvack.org (Postfix)
	id 420F96B05B7; Tue,  1 Dec 2026 06:57:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F8386B05B8; Tue,  1 Dec 2026 06:57:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3356A6B05B9; Tue,  1 Dec 2026 06:57:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17F2B6B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:57:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ADB4CA8D7A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:56:59 +0000 (UTC)
X-FDA: 85495262958.24.0E959DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 071A5140007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:56:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LeXgGcrV;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126218;
	b=0136VJyosjYpOThf4Xx5MbtQTm1IfrQeQISFq2/ZemwUme3WydZRQQ94O1dnWRVa4Ndsuj
	MV9rrlc0Mij3dpLW2+CdhJRi9AYxDRlq3Sia8pkhJTu/CbP9QwHL5ZzUSEg2aFcbZYzJIS
	1ZD82DlFYoGgv80GLVVVrFDSiG+Cr+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126218;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gkE5anAOhVoytmIz4xBJxQrnBnRTl2TkuPOBS728X/E=;
	b=mJFB3XNT7NYc07dD1a4MimgnCVxFWgPjt8zGleSLO7SbrM8rhJQsZGl0ruRu5uKWmgdGlT
	/VPfvLYN3AF3HD9OT6VPdPxIg+23XLpfLSOnfN3ZAKYN/anx9RGNRtz/tIKmE8sJ1k+R5F
	2DrTAxk0GLUTSjifikTf5GwgoHFmN4U=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LeXgGcrV;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7786844856;
	Tue,  1 Dec 2026 11:56:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C8C1F0089A;
	Tue,  1 Dec 2026 11:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126216;
	bh=gkE5anAOhVoytmIz4xBJxQrnBnRTl2TkuPOBS728X/E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LeXgGcrV6Gf4lH3cbep9dc9CSHE0THNeGfgCgl2zyuSQGvDs3pO/QxsvhWK/DTAQh
	 Dv1X31qN4tbvxuhQJPYuFN1O9FSyZbdL0tWJV5D+Fwa1G0do86LB01QGxAVtvmcBmN
	 /C84oh+Rx+nwLNrfVNKRpQ+cukWZEO7kvriunj5Ayz0NC3z3ChuH/QWDyoyyBTBVDh
	 GQw7stKo4gN1hlLIJ0Gwo3CSDSlIF9sLahY6J9KAhAWh4U2XUvlSB8xBX/CL6RzKvp
	 TYlyIWRV9SMxq6Cf91FwvuLUlh8Fg5BbesvnYiXhRUFQ90hB1G6tsqONwR1gsyFDCi
	 Ps11lTNVp73bA==
Date: Tue, 1 Dec 2026 11:56:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe <zokeefe@google.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
	Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
Message-ID: <aw619H7XeImSB5L8@gremlin>
References: <20261201115332.88194-1-azpijr@gmail.com>
 <20261201115332.88194-4-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201115332.88194-4-azpijr@gmail.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 071A5140007
X-Stat-Signature: uzzeckffkji7bbt4f7nwakdzc6ygtsf5
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796126217-405019
X-HE-Meta: U2FsdGVkX18aPlXXY5CbGOQqmz/Q/Y0TAsuyQF+4AW14jURYwQ+zhMkHNL5QCr/d1O4ESxy9uYkeHmM6CdWmUvoeVYd1MpXCOXEMrWRTadSrYBZVY47qLnVuM3EtaNewZY4V4sCh54+UmSgZ+TCt585Dk548ifJrxs0sBtn0rDyNxwPX40gwzmk/Q0W5HTfX7UfS7WAo99QMDmK+2QXb+cr3RzdXDKMo/F+F5fIW3btdC6h1PY6q3R67rvg08Na5+zdc1LPAZo2vgeLV/Z0a8DE/n/ZSYn7z6wdTW6g3qyR74DOs3ctttluQVIE1at/AsWrX8VuuvY1gor4quUmYwVgvYrwp+vHv/1r5hVbKqatIz113FMJ245CAtObkPpXM0hdMW+0SvTfLB06ghl3BqgBiQ543wTCKtLDoOwO8HPcLfAN/9FKVOeiYDYQWmmpLw0+9MX1D1+WetFksJJS2AVsFWsE+TnnguOzyYcPZkD+o/a6la2/gTPaeQTgprmhstXslh94hBgBJ+mizh5OOguHEwK2NY23gk6jzMwo3ehYOahGdNZvFasIqIJa7meG0fu+59n5pq/E5Mz101Y7jYAZi96LpIBS4io36UNo7mhAVMbVewzlMYfymVcVHi8HMeYn1XXAZT80jph7bPlohmqug2sAGoIBN8Hw+HXteoNa1X3p4wqpxNwJVM3gUniOaHMwWVOt45hJxtjEvLTksbyTegjccL5aXCzUkD8OF8TExmf7viC+cbMEEW/JD+gFclajvI1BbrhfLtXnUXKpWe49y6gjq9X3e2begeYxCZlf1xvdJwmi3MGDLDvNaxKoSQbKskSAJf20wP5msyIbY98QD0/H5YUqlSB8ctTN0+FXDkGUuJ7zh9t3anq4EyO1AGAluG5eUV4En2Z1j/iefMMrkuMSryM4QsqywG6dGIT+Jdl2QIGU5x5Nvvtory6KtYxSKGnq3AxYOiizFvjd
 pGH5sLN3
 CLGimrLadONqB4FexwDff6QVugtOuTJHPUMnUSf1jPU9E8CQA67D9K8avPCnHyJ2G1qVdL/m6AHETucnhvbQkZKyxZvGcEpHaw+ryCZmiSQSrXYmcsZ+yvAAicf5THI3ghjHhy3wP9+csO+rvnhj+rQclPjlzjdb6ToR8/w/YHmUuE34tw8cc15HuqDVflId7TRqeUZvun7Nr6Yi89Tnnb067eOx4hGVV3YMnjCtBuy8kCcFZ+AGOd/ng3402n6TOCHO+S28sfIL6RgGyAmsnlmmRNr/MsC6eq06lzklMfK3u4c8pkpHHrvS5tTBrm6RD78KEorL2G6chxcOWOAlFWDuf6QbFD5yMOcX5QtQcMYmQLxlJ9e5DQruH0lvciJ8aaMYrhG3WtSLv9qroUjp94Q2NW26z1C5vstXP7NNAJf9koTSvXFJVxSszwmjwh19dri1phBaqwkpJW96FqgMYsVAd132Vhs5N73Sa6JolasNEYF0uA+wFWinLTctyuQCjvKx1DmvqZrh12JV1GlYGo7xhlQdW1l2ZQYYIhX4BqP9DgqI4frfcNZIhSObgnOELAYxxKZ7XeiiQ2XjJQuy3+cM07OAa6k+g/GOk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:53:21PM +0100, Jose A. Perez de Azpillaga wrote:
> __do_fault() tries to avoid page table allocation in finish_fault() by
> pre-allocating one if the PMD is empty.
>
> However, it is no longer safe to assume that a page table found here
> (thus avoiding pre-allocation) remains in place, since
> retract_page_tables() no longer takes the mmap and VMA locks. If the
> table is retracted, finish_fault() allocates one with the folio locked,
> which can deadlock in reclaim.
>
> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
> as we already do when pte_offset_map_lock() fails. The retry
> preallocates the page table, so it only loops if the table is retracted
> again every time.
>
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

Thanks LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Changes in v3:
> - take Lorenzo's finish_fault() comment
> - note at the __do_fault() preallocation that it is best-effort
>   (Lorenzo)
> - reword the changelog opener, mention the NOPAGE retry, drop the
>   memcg v1 example (Lorenzo)
>
> Changes in v2:
> - return VM_FAULT_NOPAGE after trying do_set_pmd() (David)
> - drop the ppc64 sentence, do_set_pmd() is handled on its own now
>
> v2: https://lore.kernel.org/20261127091344.113688-4-azpijr@gmail.com
> v1: https://lore.kernel.org/20261125100058.15200-3-azpijr@gmail.com
>
>  mm/memory.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
>
> diff --git a/mm/memory.c b/mm/memory.c
> index aab038740a8c..4f4a11bca741 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5701,6 +5701,8 @@ static vm_fault_t __do_fault(struct vm_fault *vmf)
>  	 *				folio_set_writeback(B)
>  	 *				folio_unlock(B)
>  	 *				# flush A, B to clear the writeback
> +	 *
> +	 * Best-effort: the page table can be retracted after this check.
>  	 */
>  	if (pmd_none(*vmf->pmd) && !vmf->prealloc_pte) {
>  		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
> @@ -5997,10 +5999,14 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
>  				return ret;
>  		}
>
> -		if (vmf->prealloc_pte)
> -			pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
> -		else if (unlikely(pte_alloc(vma->vm_mm, vmf->pmd)))
> -			return VM_FAULT_OOM;
> +		/*
> +		 * Page table retraction can happen after we decided there was
> +		 * no need to prealloc and the folio is locked, so to avoid
> +		 * deadlock against concurrent reclaim, just retry the fault.
> +		 */
> +		if (!vmf->prealloc_pte)
> +			return VM_FAULT_NOPAGE;
> +		pmd_install(vma->vm_mm, vmf->pmd, &vmf->prealloc_pte);
>  	}
>
>  	nr_pages = folio_nr_pages(folio);
> --
> 2.56.1
>

--
Cheers, Lorenzo

