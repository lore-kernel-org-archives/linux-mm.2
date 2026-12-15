Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A69F9606A329
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LkIf3ujB
Received: by kanga.kvack.org (Postfix)
	id BF3086B05B3; Tue, 15 Dec 2026 07:03:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC9BF6B05B4; Tue, 15 Dec 2026 07:03:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADFF06B05B5; Tue, 15 Dec 2026 07:03:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8EC056B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:03:35 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 177C9A035D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:03:35 +0000 (UTC)
X-FDA: 85546082790.15.706B97D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id C4731180005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:03:32 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=LkIf3ujB;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797336213;
	b=b0MWJdTnCbLGjFDWY+3JMrQYagO/EUovIC5858g0Mcv1b8riLBw/P62ZUsow8SpqoA77qu
	7kv+ujc5mli91L3Azo4KM5+IU8UqjGpo2C76BetgB5IApvRCkhOCdBwv6TiKgLVgUOE5QR
	bprExiefwZNg7/rnWXwI7NcOS7PQSfo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797336213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mUZMsyY7uop6aSgOGWV9ku0HtHwWpm0xeTBwruW9jqA=;
	b=mC/+DnURgT+gj8lI9ArGF4ltxYmt8vustlBnyIb0qeplIH5Sk5dLRpgL5vlun05wMOqa87
	2c7X53nZJUH5w2muy/1iM/OlhmkczQsqKpBy5mGHL0L+oy8ohYrDxsB6/Ckxyrx9R7Sgj1
	SuiTWSwpbHdq/PtiTMyKcU1GxUYsbso=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=LkIf3ujB;
	spf=pass (imf06.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E949B2F;
	Tue, 15 Dec 2026 04:03:28 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E5A293F86F;
	Tue, 15 Dec 2026 04:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797336211; bh=q0URG1+RhRiNVR1hVCY+nAzoHXjM/1q42eF0zWme3XQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LkIf3ujBin4hSEE25AlTCoeQofxjJ9AnHDnw/wlTuQKl2pUqElf/WruN88rmWbb/k
	 6S3ZhIwBCtvz3FM4WAb1JxZLmFcDJXuZqU7mOHDh49A3c+6GS334yRWnPYJangH8Wk
	 B2Hw2NwP2IASpKqMEa4FX1f1Oc+A0Rn0qkKfDpYQ=
Message-ID: <41bb49e7-3cab-4acc-8892-36dde40119c7@arm.com>
Date: Tue, 15 Dec 2026 17:33:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>, David Hildenbrand
 <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C4731180005
X-Rspam-User:
X-Stat-Signature: eazsg7hyihhc3xi45rpawjgp17ae7djj
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797336212-827470
X-HE-Meta: U2FsdGVkX1/2/cIcOC8IqnaTEBasxY1nHaibxrN4ukF6rZGbw9VeE+n3DBl8pvvETDXMwLgI7hYUAirq1zeNn2BB6TSm7ECxbMUOlAwSWDWrGSu3JBTtU53wYNi2ndEZ8ul85MHc8pRGPXLq9sU8iuTmieCmU1Wo//v4DNiuVYskNqD4HVDQ7oLllede10STBjo+5lxz/b1OCd970S2X4QJ8ZAtLw39fjXy0itmDrx2rDTDlfd+t95W/OZ+YzufIvtUuCzpqZ2+H3QjMW1XSZeG/pZObTxtGArz62zREvw96lRKCLnYe/806OqQuV2/3vUVlWFhb27Jni/1bOGc2iJyZFcwlPiUROybH7cTLYWhLqaxFEKnotiwvblaxH8XWsa3dKIJhKGDUjQrOpV1JK9lvQG3bW9ejnmwDx6VkqZ6qFD+10cZpFXdbXM45B9qyvYRaQ4B42UJ44l6tgkoqSDreYAgdsJ8KqHW1lY6N+FDEFZgnjNjP09HPCgZGPxQa904YYVgmVlmaH2/tLVYui4R+uTwXra632qIUGqNKukK8vMx6QEIP/jCKqHWcrPCKIdw6kBdIoayk2qJ2A/fgccX6wWGKNa4Mm9JV4zJOGUJ9b152XfDRSOQfNWzPHoeHvwS2ldg3oX5yp5gI91RtDUpBtO+0RZGJ+TC5XICCsb4m/QdKmfPQ8k9KG5WAwgJPfyqYA2gZepcVIIMBboUkycqn614X9s8iJB+OK6XzO6pDA0b+6V/mqnYMbk0FtuwXwIjc/AZP+gBuncsft4HMk4lHvbHCrH1O8s95E8aNgjbz+7/c00qzt7wu9G56yoZ0aZN2ZnoyBPAgeCBZBJX13QGXJwSslYvgMQLtTGHVxKK1laIwbY4fXX6k8v4cvOKm1vaGnR7uBQNuMrn7MA7kdKAdO35pQwWKqhThVhMyIrjI5VXDelO4/I+eMJlsmFhNFD77tikLfibTSYkLxDd
 1sIdxSaf
 HsSQz/wyegww4ySlIgZyjUytW+2R799xcaZDoFN84OQLJrq2cR9U5SYTWe44jvNAKQClIlKNycfJvzyEZFJGE20qyYM94UFv63rMe7TfA/+dksCaEVRNSa9ZUiL2wEw82UUh3S01WyDp/8cyVP1hk6Ty4iQTuBmLk5S0ltd8YkTXKJID8+Nb0dwVHmlw+mKrejjFjSApXteS9fNVRzDyllzKW+A/I3vhETpdyESMfxxyDAb4YVX6sHD/iw05TInVxwPR57n5a4unpA2l00/vnOUVUl1u122dMU1+j1mVgPmkCtB1rJDIF9mbIqXGoUlx1vORbpFp18Omgsbgf2c2bqNUt8M9oDC5glUvYHOnh+6VSUI3pHU4CiQ828aDZH8VEi0BZ3K+h/J8ibT8lp4kiiUlI9bWsuqqfCzvXpkuh673duYK67W+MPQf0ilBnEIk2Ep7aGLuDQW4NAqwoXebtLPKgzlQ+soGXXb+xf/Hy/rEoyR5+cCabvUAjUAbdz924BifjlU5lJBxD9is=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 12:26 pm, Linu Cherian wrote:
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

I thought a lot about a fix in the invalidation path ...
with !CONFIG_MMU_GATHER_NO_GATHER, zapping does not drop the folio references
taken by the pte mappings before the TLB flush, so there are extra references
others would see. But folio_unmap_invalidate() ignores the folio reference.

And of course with MMU_GATHER_NO_GATHER we do not delay the dropping of the
reference.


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
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);


