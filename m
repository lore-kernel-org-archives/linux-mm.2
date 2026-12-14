Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53455606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtS+ppqD
Received: by kanga.kvack.org (Postfix)
	id 2C80C6B05B1; Mon, 14 Dec 2026 11:16:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A1326B05B2; Mon, 14 Dec 2026 11:16:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B63D6B05B3; Mon, 14 Dec 2026 11:16:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E8B296B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:16:10 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7ACAC160423
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:16:10 +0000 (UTC)
X-FDA: 85543090500.27.A3B5C59
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id C22644001D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:16:08 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LtS+ppqD;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797264968;
	b=SY0zu2nm8r75eUTzmSKoNbF6iZa1ujRNhylvufOIB2Lb5uyY/YBwtjxpS/w4aEYw/LiBka
	6uVF8VO9V55v/N2rHP3cMvTCW1SKvDCtkf5PcD/5CK20hYvfwt2Bf3kLeerBscbNovxsnP
	5a7FW8Hj8udjgZ01FDazNPJq/JBDyj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797264968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zUOB8g8sFlx0IFOjv5UTHDDlhGKhk1+xG9udEhE7B5E=;
	b=zE09Qsx/dB9Zx2q/NsCjA8J/3UfRvyOZWqGvf2Nz5hLJuGdgVcPwy0LYC9ZCNa+Jr0blsr
	L4IgSUktA7BktSGUXtKLC2zjLpyPx264cGdCW8qxrdzE0UrUUD64TqaoAxrZTcDpJGPEUI
	iHPFFJ9ARw9XZKDa+uy5t6B9i6NOwtc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LtS+ppqD;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C214B622B7;
	Mon, 14 Dec 2026 16:16:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705631F01566;
	Mon, 14 Dec 2026 16:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264967;
	bh=zUOB8g8sFlx0IFOjv5UTHDDlhGKhk1+xG9udEhE7B5E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LtS+ppqDw9eR/v/2kDppbFhRtx+4VcaI4f56TDC7N2bDh/ADEFE+XiFca6oahi294
	 u3YR05sK8ETjy0MkuunF+I356zqO244SmlNUmIyKfU7I4x9Z8EAM+fp012y2C0NXBk
	 am+X4tmkMTHS6f4aBCatu3h7XXut8mdoDfRuLwuyOKNATyrE2nQQmkVT3JjR0F2Ck1
	 17U0XgJh8B6E+Y14JgkdcupXLCopNRycBvEhEwJ8jgnb1UnE6l31DnFWIw1nX/fOG5
	 cd6v+GVLEt53UOjoyW3FpLpcbfdg/H26VOoVDhL2WiPG6mO6gw75AiyF2J0uPx5t7a
	 n+jx05ai9pBVA==
Date: Mon, 14 Dec 2026 16:16:00 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yusuf =?utf-8?B?R8O2ZGVvxJ9sdQ==?= <gserdar734@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-mm@kvack.org, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R . Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>
Subject: Re: [PATCH] mm: vma: split only the boundary huge leaf in
 __split_vma()
Message-ID: <ayAUugSWiKD7eD8Y@gremlin>
References: <20261214160709.347134-1-gserdar734@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214160709.347134-1-gserdar734@gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C22644001D
X-Rspam-User:
X-Stat-Signature: 795rzmdty7ywhkuuppmu7dyhm1qiy7oc
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797264968-962994
X-HE-Meta: U2FsdGVkX19G7d2kSruJMdXcjAGQ2ELjqlg1ICAGg/Wh8+gfwHy/IgcnaS4IZ09FXnHr6JmzMX3RLnDHmdn1XADf36fgmKgKOqpLXSPwv3ZM1rOV8CRou0R2EDj3APuJMzEPQ0RxPFF9DbFQjWlzcK/xQa+7hlPS1UhonsnC0ZqanhvXvdPNikkr7H9QwLUqKc8CyMSKjFmrwSKW96s0ZNpckAMpxLwR/sj0sCsKxaGPZQUObUIrykel6tkLvKH4hETleHCNG8m9eUZ2sNEBPeAvTH7hOKZnZYWD6RkB3JQypnS1CD/zoVDermZYUcVCw4b3tIGL2Gua9FPkXnPfYO4Y83Rhlzgx27lyw2t3zPwVP1fxFskTTl4SvuSpHTBa2X8HTRCDXm0DSK0SFeioZUppt7jGM9Wn/HiFwwpE0l/cI/2HzsGIySZ3caEEMrNd7TCfn6KAfjYCCAiOzGkgST0xcUGPgeYkdxwwMVMICyeVYYTx5jMWUl4q0rpgvR80veKpYYWG75knDXqGWRorDJn67NsGbMh5qo2S4BCVIOKPELeLEMv7mpC5UDLqJpE1lSFAsNPH/Rvw59aHpEAAjB0AbPpRZqHjoH1tdyVrrhbDJot6UdOSrjhcQ7YfQAFH1r2ZeJsIQl5jrSba2Y/8NX//XGQuJ0qhmkvMtZpyJorVxVkf81/icDioToRUfepEXt6Lp6rvuGGLji7TNhEwxDmhs1l6ZVWF2PX4VhAWVnYKNBcOrrn4+NSvDXI4GhQeOdZ2fI4gmWtn/+cqRabjVTExumk2frISJYkvp6J9xehTSt0jKaMMJOCDaVNP4pwIalXVbSLfEOjJ08iPggMmYQXBm45BnHgYhF+S/z/jCV19aLcxZ3CKqw/onilV7hemLp9FkYqqGmQ1TYiUpoc+i5dNhyPUA8MfBtoD81e0vJl1leGwgN/gSttx0dzHIVtn1KoH32gODdDutxe3glB
 F04X3BPP
 4hHDBBnts6+KmCVqB4VblcTJvImeT3XZVbwpgeC/ywRulXdk6NgWsGD4/3A9sEmr6O9rEYBlPjLTcm2xp8lZdCaGHYkYKGw4aT7SB1qYw7TVOevbzZfDLoVnOxLU0NhqiOpDJ+nSAIBr4n3jTpojFSJwtVIDj7QvJXL0CLD2GlkFC9TIqFAYUj1zm1Sp9cFD1kpspztao8LPydvy9G8/mDk6lG7Os4IiIXclCTFwRUu0434dCwy75cvBz31T4e4oBdDCZrGTp7Xjcy6HzRsdmDehomRLbII810Wdn8AKREJ5e7gUeMnrUuY/V5PJyRWIv9IFXFnxl5jS6IZOZPwNjY2DNc6DnsYAfRL3J1Rh7+qiGBAnP9d+KGt15fY9rnWwPluZg9ecdTkfkMPwPDl5UPfcCtErKS5j4qaGnQqYYhBahZFCpjVCx1zzQIh9S8zmcBJ8VoNMyuY96FOpJgucjc8HIVBUXak+BgdYEU3XS3XRvqj54ldOO4ZixrLlbSuczhlmQYspbjAXDYwyasnY25t8Gzjl7rR0EekGC/QsqtmNriJ7cjA4rpJuW3vA40OWHhkJE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:07:09PM +0300, Yusuf Gödeoğlu wrote:
> __split_vma() only splits at addr, so calling vma_adjust_trans_huge()
> unnecessarily checks vma->vm_start as well. Rename split_huge_leaf() to
> vma_split_huge_leaf() and call it directly for addr.

What workload made this an issue?

This does a very basic check in [pmd,pud]_split_required(), and it doesn't
really make sense to export complexity to route around this?

>
> Signed-off-by: Yusuf Gödeoğlu <gserdar734@gmail.com>
> ---
>  mm/huge_memory.c | 9 ++++-----
>  mm/vma.c         | 2 +-
>  mm/vma.h         | 9 +++++++++
>  3 files changed, 14 insertions(+), 6 deletions(-)
>
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a9..01dc8ca88 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3567,8 +3567,7 @@ static bool pmd_split_required(const struct vm_area_struct *vma,
>  			    ALIGN(address, HPAGE_PMD_SIZE));
>  }
>
> -static void split_huge_leaf(struct vm_area_struct *vma,
> -		unsigned long address)
> +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long address)

This now exports an internal function... (I also don't understand the rename).

I don't think it's worth it.

>  {
>  	const bool split_pud = pud_split_required(vma, address);
>  	const bool split_pmd = pmd_split_required(vma, address);
> @@ -3608,14 +3607,14 @@ void vma_adjust_trans_huge(struct vm_area_struct *vma,
>  			   struct vm_area_struct *next)
>  {
>  	/* Check if we need to split start first. */
> -	split_huge_leaf(vma, start);
> +	vma_split_huge_leaf(vma, start);
>
>  	/* Check if we need to split end next. */
> -	split_huge_leaf(vma, end);
> +	vma_split_huge_leaf(vma, end);
>
>  	/* If we're incrementing next->vm_start, we might need to split it. */
>  	if (next)
> -		split_huge_leaf(next, end);
> +		vma_split_huge_leaf(next, end);
>  }
>
>  /*
> diff --git a/mm/vma.c b/mm/vma.c
> index c82e9306b..eca95238a 100644
> --- a/mm/vma.c
> +++ b/mm/vma.c
> @@ -588,7 +588,7 @@ __split_vma(struct vma_iterator *vmi, struct vm_area_struct *vma,
>  	 * Get rid of huge pages and shared page tables straddling the split
>  	 * boundary.
>  	 */
> -	vma_adjust_trans_huge(vma, vma->vm_start, addr, NULL);
> +	vma_split_huge_leaf(vma, addr);
>  	if (vma_is_hugetlb(vma))
>  		hugetlb_split(vma, addr);
>
> diff --git a/mm/vma.h b/mm/vma.h
> index 3fc3b47a9..1cfce0760 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -589,6 +589,15 @@ int split_vma(struct vma_iterator *vmi, struct vm_area_struct *vma,
>  	      unsigned long addr, int new_below);
>  #endif
>
> +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
> +void vma_split_huge_leaf(struct vm_area_struct *vma, unsigned long address);

You don't put stuff in vma.h that's defined anywhere but vma*.c :) The comment at
the top (maybe not entirely clearly) basically says this.

> +#else
> +static inline void vma_split_huge_leaf(struct vm_area_struct *vma,
> +				      unsigned long address)
> +{
> +}
> +#endif
> +
>  static inline bool vma_wants_manual_pte_write_upgrade(struct vm_area_struct *vma)
>  {
>  	/*
> --
> 2.56.1
>

--
Cheers, Lorenzo

