Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 291FA606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhPNl+TV
Received: by kanga.kvack.org (Postfix)
	id 0D73D6B00EF; Thu,  3 Dec 2026 22:29:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 061336B05B1; Thu,  3 Dec 2026 22:29:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6B956B05B4; Thu,  3 Dec 2026 22:29:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA49B6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:29:04 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 389DBA7881
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:29:03 +0000 (UTC)
X-FDA: 85504869366.01.CAE68FE
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf02.hostedemail.com (Postfix) with ESMTP id 775BA80009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:29:01 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=fhPNl+TV;
	spf=pass (imf02.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796354941;
	b=QJMbzlfUYxeia5+uJnxWzSCvrrYgp4ZmGm4ZkMKRFNJUiJc8reh8nt/71TWqqkL47UhEAz
	wIiapGA+zNdQZFzzmPxLUJLfJgTL3hYhKgQpBmg9tYkE0nOOakGgLXI+/eLKovDbpV2I97
	l15weWifXnTN085FyD5oDJyGMk5Vs1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796354941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=INEO5VeBIUmCJ0sLpOdepdJ5N7VkduI5WdKWwJ7e3jk=;
	b=MmFcyL9EvwgO5TFf8aDiQ1bmDekG98ZRlyySJfQn12syej/IPyqCLUPkeRNCJZ2Fhz6zM8
	f33yBq0Gg2aOoMd8tQ6a7XopfYyI6nSG2BVeRDuAsTz8B4Sr0oTtDNw8SoGyBAxm3DZtuN
	iBIwMMcc8A/tBaea165xQ1+RP8I8PdE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=fhPNl+TV;
	spf=pass (imf02.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=INEO5VeBIUmCJ0sLpOdepdJ5N7VkduI5WdKWwJ7e3jk=; b=fhPNl+TVT3MgvDB7hGir6TSST5
	6D0LZfWWZ/8DIT3hogZOsPwZEvIgmuc0DhNPsLQLJWG/RI6l7LygUo1p0aSue75m7c9uMNo6lbx3V
	0rK5a1LqR8Kub6FXl01GwMwDkecn3oqQe5UCcuNCgBIxptHPnfoaVNoxaHfdl+PZRxQ1FeamZ010P
	QITRbaD2qJMM0JLpjZcAGRXCgFHnt6yRX4Y30eGAG5sG1KJYem0C8tckXISe2zxMS1Ahvixok9tIh
	geVvXkutu4vJZWaKYdiXkhirHZzO+b691auE/jG463KOnNzGm0Ti+tafalENCh4Q5wtWCbR41Z5J3
	BbtogUgw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJyk-0000000GWz9-3Xwi;
	Fri, 04 Dec 2026 03:28:59 +0000
Date: Thu, 3 Dec 2026 22:28:55 -0500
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
Subject: Re: [PATCH 2/3] mm: gup: remove unused argument in
 populate_vma_page_range()
Message-ID: <3og3p45fvxyq6lzumt6v4oncaeg5ramgo2vkyaoggjiehql3n4@egk2i32d27f4>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-2-da5f1bccb3a2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-infinite_mm_populate-v1-2-da5f1bccb3a2@arm.com>
X-Stat-Signature: zhixa4757cq8dzaorec8i67ok395mxw8
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 775BA80009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796354941-945457
X-HE-Meta: U2FsdGVkX18aS6pt+QBDvnUH8YE4RnCW3yxIq6GzAxXjoCiInGAvfODvKYDbOqjhIJfpfh1/CiRtlKo9C90lgJIxG1UMX/JtwmEE348o6gHpusStXUbxlj6bJ7MNbwkmbgmeJqtyO/hZHnyBR83FSXZY04i2YQBUQYi4fUhH3kP3kTSaseZrM7+8W0fTgpOEuknw0WCNoQOmOwSL2h6gNKtlByiiBwZke3Sdf5zkdRJcHBMncIRoPyLxDM4bT8FL09FLqwA3ftDyDus8K24nrovtb2AcdEUrNflVrPfbMInC0ADgm4yTW6jSP5pipNHR7EHFPcuca48OVaXzfC+7VXHpSGXUX+OK378f4wcJwG/DeqGs+z3Tc7TQeT1v+RUtR/tgQnY5lXlMisC7JxnuQ7RIrz6yrMIutRUa0rSINYujOB9+bZBOqSBKt0kn5IDXJSYfSjqkNYM2wHfo3a/uhK3syaS6YcHZyn/oKL+qUGE35XP3nigMha2ozemSIFRD5hIHOCEDFi+lsFPEtW+T1EjvD/Tot1EZijRNATT/jY12AH7me4atIIZPNHvuGbeuC1fIAsH/ePgw/kTbR+kR0+hvmuj9QKWPwyTDk8R8o+kHH2L27cS5703gaEf68tCYM/laG4ntzbuEQHbTpUB3kWpNynqOOs5OPGYpt0TJfz3ix/WRvA0M1oFlZ8EQCr6eRDjEZAeKIUcjzEz4rrNllNl0gNrNMJS/CiZQ9UMY0+3SWiUMX6fIWoTSfZLE+D6xEhmEGsl+OeVuYVUcOyExJz6pgTxg/39xBubS8J6iZYXQSiJoMWRoPN5Yrn+YhNihZbWi1cordMWzngsBWJf7FvEXEWJJuLcenMHjq6c5urMbDIDDIxVCwh0YDAqWbsg7kUi4FF09V04iHknFib7t3lpLtZGcb5WZfV8wdNo1n1AbKWYuCqhf+D6LXVhnB4yWC9KtQ3L+/hu0kyJt7EJ
 BI+tgsMz
 vPdY7IUTcyNh7ZVdzB6muWDKVtoc4unVRUo4KbU+ZHIpR6N4zQ+EwTzHjJus7NdC4mojbm3aXyEAtFiMVEMgNlmR4XVHHnxAfI2vLK9guIM0CtjnGitmOwxvc0kx6xiU842I+TKGCoJMbSnGUovULl1Fh1jBVXBkB34hNsk/6bQoMt8g0wY7xyfRqswhh/g6zQyveFJrA5nKEi68szlSGxZ5roDXlOaG0PqknjLWPM5KOQr1B/ss6cR6ewgX0GChQshon/pe2vctXiyXymGkp28fRhI88AV2qk4IPPtCAQNW/eiqYmTmWsXXqtSQQXCrwBhMWsMhgDt80nCdsefhPfry1ERM7q688XCd0wM6GyPTLboalzVWe/0QO9iUPulzihy+Dw9qkHA72WCX4lrqRwNDSS3QVoQHTP4ncRmdn7cwUTAfyLSwJSLN2vxwOzrtZ5QRBscUFVwBbAnWiIVxLE1vHetc0u9T6i35OezUPD5OVM/t1fnYFHJMUliJYpn2KtRdkq9m/AIVYjQpg0k7lVQsNBftBf4mWhQ/OyDr1fWIho9WqMXnVPSYH7KcGdN8dePh0IilViPuN08tE9chkLz1Ar8Nz4x0vBGlexsPtr8OUc7e0Dg8I6Ug76vYANnrdgEdprOI+cBHaXBmoKmidCyMq4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 03:17PM, Yeoreum Yun wrote:
> Current users of populate_vma_page_range() set locked argument as NULL
> always. Therefore, remove locked argument from it.
> 
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

Nit, the argument is used, it's just always passed through as null.

This also sounds like you found an existing issue, but you've removed
the last caller that used to pass a non-NULL argument here.

The code looks good, though.

> ---
>  mm/gup.c      | 4 ++--
>  mm/internal.h | 2 +-
>  mm/mmap.c     | 4 ++--
>  mm/mprotect.c | 2 +-
>  4 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index d2ff0b667e37..4c0d00c37c21 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1966,9 +1966,9 @@ static long __populate_vma_page_range(struct vm_area_struct *vma,
>  
>  
>  long populate_vma_page_range(struct vm_area_struct *vma,
> -		unsigned long start, unsigned long end, int *locked)
> +		unsigned long start, unsigned long end)
>  {
> -	return __populate_vma_page_range(vma, start, end, locked, false);
> +	return __populate_vma_page_range(vma, start, end, NULL, false);
>  }
>  
>  /*
> diff --git a/mm/internal.h b/mm/internal.h
> index 2132dd593b44..6d1dccd03284 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -945,7 +945,7 @@ struct anon_vma *folio_anon_vma(const struct folio *folio);
>  #ifdef CONFIG_MMU
>  void unmap_mapping_folio(struct folio *folio);
>  extern long populate_vma_page_range(struct vm_area_struct *vma,
> -		unsigned long start, unsigned long end, int *locked);
> +		unsigned long start, unsigned long end);
>  extern long faultin_page_range(struct mm_struct *mm, unsigned long start,
>  		unsigned long end, bool write, int *locked);
>  bool mlock_future_ok(const struct mm_struct *mm, bool is_vma_locked,
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 7618e72766a5..4b104217a153 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -986,7 +986,7 @@ struct vm_area_struct *find_extend_vma_locked(struct mm_struct *mm, unsigned lon
>  	if (expand_stack_locked(prev, addr))
>  		return NULL;
>  	if (vma_test(prev, VMA_LOCKED_BIT))
> -		populate_vma_page_range(prev, addr, prev->vm_end, NULL);
> +		populate_vma_page_range(prev, addr, prev->vm_end);
>  	return prev;
>  }
>  #else
> @@ -1010,7 +1010,7 @@ struct vm_area_struct *find_extend_vma_locked(struct mm_struct *mm, unsigned lon
>  	if (expand_stack_locked(vma, addr))
>  		return NULL;
>  	if (vma_test(vma, VMA_LOCKED_BIT))
> -		populate_vma_page_range(vma, addr, start, NULL);
> +		populate_vma_page_range(vma, addr, start);
>  	return vma;
>  }
>  #endif
> diff --git a/mm/mprotect.c b/mm/mprotect.c
> index e18d4e12fc34..209efa869174 100644
> --- a/mm/mprotect.c
> +++ b/mm/mprotect.c
> @@ -851,7 +851,7 @@ mprotect_fixup(struct vma_iterator *vmi, struct mmu_gather *tlb,
>  	if (vma_flags_test(&new_vma_flags, VMA_WRITE_BIT) &&
>  	    vma_flags_test(&old_vma_flags, VMA_LOCKED_BIT) &&
>  	    !vma_flags_test_any(&old_vma_flags, VMA_WRITE_BIT, VMA_SHARED_BIT))
> -		populate_vma_page_range(vma, start, end, NULL);
> +		populate_vma_page_range(vma, start, end);
>  
>  	vm_stat_account(mm, vma_flags_to_legacy(old_vma_flags), -nrpages);
>  	newflags = vma_flags_to_legacy(new_vma_flags);
> 
> -- 
> 2.43.0
> 

