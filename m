Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB172606A33C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kUZLft5+
Received: by kanga.kvack.org (Postfix)
	id E1B256B05BB; Tue, 15 Dec 2026 03:16:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCDC86B05BC; Tue, 15 Dec 2026 03:16:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE19D6B05BD; Tue, 15 Dec 2026 03:16:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AB6756B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:16:29 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 904DD1C42C7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:16:28 +0000 (UTC)
X-FDA: 85545510456.29.64F09BC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf04.hostedemail.com (Postfix) with ESMTP id B1EFD40006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:16:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=kUZLft5+;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf04.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322587;
	b=b7wXgH27Skz+anyS0kSQk2+jcDaGb1Fbr2Wwkzhj8s8VO4bburAX80ZJyBKZLIvIk9lxrL
	klN6Ycw5Uaz3IH5HVTYMIf78GbmmyKsZO2oGIQt3Jv55pToos6Bp6DJq7gTcOuSW/V3mPs
	jhL4x2b+ZkzEPjeYjglqmEbJLTPbguk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uXZrqamvim8XJTNuTCeli7ruybGRi6stq6oWF/6I6E0=;
	b=y2BHuJYhVvjWZxl6VMNyxGaqjUlgHQ0hV9dBzgv9VGVZSKhiEz/tLX49i6Sj5oof+g8Wca
	1kX3Xxe52Agsy6Hh/1Vxow9KO856I09jLIlxmm3aSpgI3oaWMmVi+TiJ+1yAFH+kNnfHC/
	diPiOqVA3HfQhK2hY8GnqfVeieq+vsg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=kUZLft5+;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf04.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 44D9A1477;
	Tue, 15 Dec 2026 00:16:23 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F2F083F86F;
	Tue, 15 Dec 2026 00:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322585; bh=/2p402BmJxK8sf8V5IO+t14NqZe7im3HnKeTVyzo1G4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kUZLft5+Sa9X3mBqo8+YWWBapC48kVB7l9FyfPR/Eg+EaR3VA4js6R5mQ9X6cUSj0
	 360pwenRu8vAEg3bNYSYC4KmTO01s8ba64rETUpVHFNaBLT1YV98k/J+09mdOo9pwU
	 NIczbEBI5yHdzEx3ZihSAm8DPWEMWK5YyB7HLtEg=
Message-ID: <6ac78092-685d-46a9-9e82-61ab4b0ebff9@arm.com>
Date: Tue, 15 Dec 2026 08:16:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>, David Hildenbrand
 <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: w9wboyuczurs6c7wkmm9ede74ibz8oyo
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B1EFD40006
X-HE-Tag: 1797322586-110509
X-HE-Meta: U2FsdGVkX1/bHlKMFRRr8fodUicC3okLPnv9zbPye9p+r0lvjtGt54mOtbPFea9wzwaO0tkc8PRv1vc0FA41k5IiCrqjS2VegmxJkMnYhlIVVp8keD3vnAllSpdbatB+QrMWuu8G59L8Cxjd79npNPxeEYMMwmG9w7uumEjMNE5xBT/uLt1H+GThZ+gFmF+fIwKLHYAke3lC7k/YxcIqG8Pf7jpPI0XTTaYfP0GwFmjzGT87J46FfM/3YznU8ta+NttibDiBA790Hqhma5aexjmXZaO5QAdHD/wbA3EXkq6s0aEiLHQEbvcKFoFmpgstkLw6PulJzN0OL2ivWComE/23WduaDVUrFvdLLpFrkN8rNdGU8utovNDAyvku0lw64zRApINUkTJzOUhl9Xk5OmJu/FzC9a1ZRYbF12RfsPQTnPlslI9OY0BPU+FRtHmf4XgeuXf6NQbQmtdzoOvdPD8GeL5sEf3YnYCf2VHJJTKynLDj1+cSbu5sTZEYqQ3EkwZ9v2+WknUqtGsL4KlBy5Ax3boN5p///4a7X0baRG4WhNuU0+JnZjzx0LKSKDrLm5QscSgMUUl8P53ulY3qOAvHkM2bn9CulnfctLNNfzErC3mtFMOOdjuuXTaG5J8IEA53C5y3gn8b7BWJ9/fEi2cdxPjaqkQuOVAe1pIpOkOKxCr5CR2E3rWz04UI7LAZDJ6hfqUS/DEmeT9GNg5U35ChTCLmCjtDRUgjHts+vnkbfIzVc/4ehAql/qtGaqsviYW7TlEFEXthzl4U35jkcKgNoBUeHEhJYHM2UeKDrUj0LauNgvAdWHt1wg5qZYzdOMCAxrJa3DzU/gu5Nc7IWizv9rH9srY5gcOJRW7CfXHkAwkG8vp0aMzHW2a4tlcqCOwJCjY7x0LJiFpyVmNTO2lUa5Gtobz0SzephJE7l5avyA/iMLhJpZza3UY89G3eVduQCB6tPnSx0pXNjqp
 DRZCMv/D
 YsI4sKzU5rdzZGb1fcsfKgZHVU5od/GhSo7NHs8jBZt014e7n4DGh72zOyuXcxpqFSUTA2AiMgf98Jt0Mp9OUl5Xry2FkWVyTeDDtHK5DxqVtR40MQlK1jhB40Hel3sgbNXKAH7LWuMiaGBCmqSoF9qhoc0TLn1q1duQyD4krLhCJsEbXtMW59x3FcyAz6IkXCDH/y4hrB4xVdoptqDQ7J2EVtFw0FkFCb+jfIzeGvKeebSVVcfoypPgohYX2Mcv42sSe86LX6oQlUF0WERkq5mxAhVpt5MHVwKTX1FJsDtKkKYIiTalEkaygvlcRkWno4UR4uC1g6UIzKduuqdL2dFmXH/UL6SIauhlC7pNrrERgrgvPUNoszVx2Soc4LvwhkoOxVz4yYExM/KIb6qKaOdwtH5trwvcYGIBknTbmmZPQTYXEaEy4R5lCSuPwAM3qGVnmjcyxOhPOd+j+fUx9liJbyu3mcjDYhOsF5mtRVGIGRC6QzTi0W/ll5iwcuvXLi2Wcl6iFiwuYQcM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 06:56, Linu Cherian wrote:
> A file fault racing with an invalidate would normally find the
> folio in page cache. But then, an overlapping invalidate could
> remove the now-unmapped folio from the page cache while the
> first invalidation's TLB flush is still pending. A fault can then
> install a new folio before the pending TLB flush gets completed.
> 
> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> takes care of CoW paths. Extend the pending-flush checks to
> non CoW file-backed PTE and PMD installation.
> 
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> ---
>  mm/memory.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index b0d84acd5e22..94db0d0681a1 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5857,6 +5857,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
>  	if (arch_needs_pgtable_deposit())
>  		deposit_prealloc_pte(vmf);
>  
> +	/*
> +	 * Concurrent zapping might have dropped the PTL but not flushed
> +	 * the TLB yet. Flush before installing a new folio.
> +	 */
> +	if (mm_tlb_flush_pending(vma->vm_mm))
> +		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
> +
>  	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
>  
>  	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
> @@ -5925,6 +5932,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
>  	} else {
> +		if (mm_tlb_flush_pending(vma->vm_mm))
> +			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);

Don't you now have this in both the if and the else? Why not hoist it out?

>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);


