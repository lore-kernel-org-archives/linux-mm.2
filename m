Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BBB4606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7llGLBW
Received: by kanga.kvack.org (Postfix)
	id 082AF6B00EF; Sat, 12 Dec 2026 21:05:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 033136B05B1; Sat, 12 Dec 2026 21:05:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E89C96B05B2; Sat, 12 Dec 2026 21:05:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 833ED6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:05:37 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 083E5A8C0E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:05:37 +0000 (UTC)
X-FDA: 85537318314.22.F15D822
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5544C180010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:05:35 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i7llGLBW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797127535;
	b=R3eMlzreDXbcY+K9RndEexCvyW0wF/cm8agCgBDVJ4T9S4FKAbjKNNnr/eYG7Gk1bIb/4N
	e0Kc9iqau1AhJfqNdp5Nglxp+xiWkl27lI5ZGAiDtXJ2luw31zRcyXaDYEKLMRdNZx/lgO
	nTjmaNuSEfKqsNfAP5JxuCNZm1johpc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797127535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=YYnZMvtSrOqOgsRqia4qy+h6kuFONilCAcEeiDu0Gbc=;
	b=kmbEi2ASSmDnyhLEaiUr9yosBTjE9pK2rxU+lI9HwLX6Rn+I+NAbxr7oGNXmJbWV8Fqhsb
	nUOoFFtBbP8KARl1kODpgOqMDf8vhmi4He6WFAVbsocVKvKLM1twujeXmM1ioweFIGVwGU
	bxg7SvD1SpSpvdrisNzgSEBK3j9PiH0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i7llGLBW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.182 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387609bc451so1852716eec.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797127534; x=1797732334; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YYnZMvtSrOqOgsRqia4qy+h6kuFONilCAcEeiDu0Gbc=;
        b=i7llGLBW0Wxo5EBr6TMRNIq6QsM4MrFeMjDFCIXY+rgw4vclH+DqVjwe2e1lhRQhwu
         sIqoZmtawktcy2seDI7Zy3iXRQ/TD6KObD6ryayurTokd09u0ZU8VZK3wRU/9wRVk7x5
         kCuqI/oMIi4OHKYsi13+hH71ah7uvsw6Vq7cAYqxLNo/Wf5NS4phI5tHCP2D8gR7LIQk
         B9c23eyiFrhcz3EvAPHPrcr05scnOY6n72oPQq9UC8+uRY8gEzhAcw671Tgwql5E3euq
         f06cc3iFh896+N3gbfe/RccK0woJXGr4I5NKewk4+OJxGrHpExXDDhvxHptEWZkRwLSO
         rIxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127534; x=1797732334;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYnZMvtSrOqOgsRqia4qy+h6kuFONilCAcEeiDu0Gbc=;
        b=CZs1nagFJxuMHYuZOEH9LdOWxsuItFKpVJj+wksmsWynN6u+jDJFVcCkD+KWTZGtXv
         tAuXN2lYmNxxr19P3WTkaIopD3PlkcjU3IVVC82BxYLZOHyv3dbD4o5IGQyT+Y1XHO94
         8rDb6aKrmx4/Gj+TRODpm2WyhW06ScQ8lXBc20NOtahOLEhFoaweWPfihnXA6ZsCP6mn
         tlBwkJkm+eBuCWuEYObelSemdl9Hh/+z8IoauXwWHtDNcGgzfXTLu2U8YP4zr4bdTA3D
         DZNKxFeY9/eKWJLPQodJUZINQgWXM9G2cONL+xH/9q7b74gm1FNS3uvAo5PqR0n8nJU9
         4FzA==
X-Forwarded-Encrypted: i=1; AL+hErHy4nWV0NCSO+oq6OldO/RFvk36B5n0S8S5k2rpeP/e30EZ82JkUNVqXAT1GApAe5xW7IJJ6V8C3w==@kvack.org
X-Gm-Message-State: APuU4Z/ZRRnpNXmp4knp1IALRb67w60oL6N4XLyaU7d+wYcLfjrc1qQU
	+FJO38gTjhan+tUdZVHHp8mF9gBcgSDChYtSBW+FJ+QmPJEc7nOh0h9VYbPohg==
X-Gm-Gg: AZFdTZcdO9ELYopxRRnvhXclplGK3JQiWxQRQlc9pGaVO1+yFs5uMdj615ahdoDUaL3
	V19KYeDTs97GpJO8Pq7sKzx9Q7fx9FG50c2Qw9ZQs/SD5hDL0rkcwAUK2AJjcEOYctVHo+j1RDL
	N5yOzS3QfFgXLXyj/XUX48JNVB3HChMrlOxsnUUPAwLixww0NnY7iYBCvST4aV4b69A4aAGaaA/
	lYQQ9DRr3NdZiPHD7FeFiW+Q6aGoAQtaIyrUYDeZLUtpT/fJ/CaYulvSOihNXTwWk9sWD7n542D
	9jYE04FgQPtJ9ie1cWYESbJK2trlqnVEjiU1awKzBsL2uFfM8TEjzr7SLMcrElxBV01wqcqtSm4
	rzZdOG/fWoyIQFur+Rue/E7B2yrVxGoTuSt0MC7vPuRjCpGP8L3qI0hZoRDMNYc4E7hgNFIoeoX
	uxGRF2vNfJR9RedoYQ3AGR1Vncjk0MgqokPQtvkY4d1xhaps+ojRXpDVpt9MiWoHSVZTvURHqug
	OYQEbCJzr9p1W4MpxMIMeMD6ZMUKymXyIfcRD9ubTVuLEPx73E/Q0ByTzSkyo8kkAWI5YFX98Lb
	cJay6PA8EVLLSgt+0RqkMBaETyb0qtKPbP7V5pwAqH5/259J
X-Received: by 2002:a05:7022:283:10b0:14e:61bb:ec3d with SMTP id a92af1059eb24-1b62169f999mr2345847c88.16.1797127533841;
        Sat, 12 Dec 2026 18:05:33 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm2863147c88.11.2026.12.12.18.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:05:33 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
In-Reply-To: <20261205032627.4745-4-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:20:30 +0530
Message-ID: <1p7muexl.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-4-songmuchun@bytedance.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5544C180010
X-Stat-Signature: 6qfmfkdir3wk8y9dz4ypda7c6iqort1n
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797127535-984340
X-HE-Meta: U2FsdGVkX19ZV8XAI7eD4B9BW7CRzaW0agW1YrTVRZ26m+x6Xu2p19S7IOFbwBQdRiw7ZJwiaYapxG3I6waN9a7wirdJHcfua+YN7feE6HYGx73kdLB9P6I5QvKCXVwPDlLFiEjRAPaLi09yIwse/DwMIoUpSGA8+ZO2Z/EqpYPI1wyyALRlfnT3Dxc+2pL1gJ5LIQ+OS1lD03sYsKHZpJw8+4gUTT1VXxgcwd7hlm0nvVQakkYm/WQHEp9pOjfK+tk+EIo9RuGOB3+y0ieQ4sqr+7/eVhyc++IcW/R0VRilY1KEu50y/Q+nnQSEhmJ6ZBsh7zVY8oNgEIv0IpqVXIgMf/a6lm1eM1qfatrpjoQExMPSCRSGW9O+OH/yTnl8zlIUs8U8YqlOKs9A9p+yuYoKAcYsGA613IkLlC4v1o/DdKYYsRJtNQz6IELVY5asetGhziTOuOROa8XKkNbhysF5jKXZ8pAlnpqt5m7a8n64Om7q4Nlqb/qMZW0KCaZEL3S0NNvoKXmqpG7BEA2cI2iXFMiuBR2JMT7ROyIdB2CbpwDxf79xGl3Z7Hb0BikIhXlWihlQKynycg0Otp3y8ALI8k1MzDv74yW6bOxcHncYoDy2KAUZy0SPJtmhHwzsSLBtvvebFGvvq00gVuYA+uXRRLdAu3ZVyz8KXr7tQHAvEMZm3OWZdokhyADndTvNS76xy2WaPcK5HPYrKHf1nGeItrDNCYSzxeYp/BUXQ4scZG1QUZ8uz6zy5OOfC1uMFlF7criks0oCh8gUegLyjcZBkEwN7EB0DlL9ghw7SzZdnkPQtzUH7W+UV3VCNCwzQ13B4lfOlp6nPOaB7bszvHufWNdvYvXCZGhmgvlKZfQs0YZ2v7x61/DnwYgWCPSsKovMMtbR/M5j/2UA+LqiLzCJ2IMa+A5KKhXLC3RdfkjWxHxOtpEIGA9oLCPkfUuninsjbXzo0awdPNjROHV
 Y6myKeAm
 QPo4UcUT9TWZUOR8VhWmR6bGYYzss8/ZbAqzinVLrhb/YxGzZJtDgu+AXi561W8pBGvjpWybYJavYbAvl74CtiyCo1ToUlRIsfXbb+fZINKK4w3s713ladrKfWFgUvZ5iY/EmH7yKyIcRhTRkFtHjcWXSk7xfJ8KY0ahQ5em7wXz7pByYMm4GKR/b2RY0Bky7UkLshWjkqU17S5sSQ2tTU7jorAXtUrQ+F5oV5SuvkfC0jw/8AadSi7kflrZT71Sy8g3YRfMRbjKGDUinDW3aghAVsiPQHdbIisCGz0soi/64EM4RN27hJMu9YYn90sflexXnC+o7e68iwuAzbskjcmvEMeS4bKbrcrajipZwLfFbuy9U1PuuGXlXXncqhTdWizvzY+wZ7xhePkNtTM1Ya//EpCU7NzsQeHGFS0r+kFrO6tagfsMbtTmybadBTyV0mjRS2Q+OokOdTs0eUyfCqEHqAnv/U8Aq9ZxfCfz7xFf86o7rMdYpW0jaNyte53m35khkY1MmAFVcnLESoN770GgScLzdSqv/Lx31JDyI02NMFrs8TKwEOM+S+xQQ7ULk7PWG+KrdAeba9f9Pg+vGV5eqQWz522ENActBSry7lXOadE/LNqlJciuhD/2CUzFiSEZXzoIS3WkO6pygDPEhEGTcQd79GhqPEDXhdLIVGG1KER7h9VP2okTrhJJ3VsmHKLKiHyONhd0tgMxHquHR16gPez2tMtxly29ODCY62zorliilya9VZCXrGHSiDnE3Ztmylt74gK9CBsg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> Generic vmemmap population rejects existing PTEs in optimized tail
> ranges, even when they already map the expected shared tail page.
> On PowerPC with 64 KiB pages, multiple sparsemem sections can share
> one vmemmap PTE, so successive section population may encounter an
> existing shared tail mapping.
>

Thats is correct. On PowerPC sparsemem section size is 16MB. So with 64K
pagesize on powerpc, we can have multiple sections sharing 1 vmemmap PTE
or PMD.. e.g.

vmemmap entry  vmemmap size  struct pages  memory described  sections
-------------  ------------  ------------  ----------------  --------
1 PTE          64 KiB        1024          64 MiB            4
1 PMD leaf     2 MiB         32768         2 GiB             128

> Allow an existing optimized PTE to be reused only when it maps the
> expected shared tail page, without acquiring another reference.
> This is needed before PowerPC radix can switch to the generic HVO
> vmemmap population path.
>
> Factor this handling into a separate helper to ease a later move of
> the generic vmemmap optimization code into a dedicated source file.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Warn once when an existing PTE maps a page other than the expected
>   shared tail page (suggested by Chris Down)
> - Collect Reviewed-by from Chris Down and Lance Yang
> - Collect Tested-by from Chris Down
> ---
>  mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
>  1 file changed, 27 insertions(+), 21 deletions(-)
>
> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
> index a82e88a22757..9bcde4f69523 100644
> --- a/mm/sparse-vmemmap.c
> +++ b/mm/sparse-vmemmap.c
> @@ -235,15 +235,14 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
>  }
>  #endif
>  
> -static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
> -		struct vmem_altmap *altmap)
> +static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
> +		unsigned long addr, int node)
>  {
> +	const unsigned long pfn = page_to_pfn((struct page *)addr);
> +	const unsigned int order = pfn_to_section_compound_order(pfn);
> +	pte_t entry = ptep_get(pte);
>  	struct zone *zone;
>  	struct page *page;
> -	const unsigned int order = pfn_to_section_compound_order(pfn);
> -
> -	if (!vmemmap_optimizable_pfn(pfn, order))
> -		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
>  
>  	/*
>  	 * Before slab is available, vmemmap optimization is used for early
> @@ -257,7 +256,10 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
>  	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
>  	page = vmemmap_shared_tail_page(order, zone);
>  	if (!page)
> -		return NULL;
> +		return -ENOMEM;
> +
> +	if (!pte_none(entry))
> +		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;

This is a stricter check - but I think it is good to refuse here rather
than silently reuse a PTE that does not map the shared tail page.

The changes looks good to me. Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


