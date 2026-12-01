Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBD8D606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbN4g6lS
Received: by kanga.kvack.org (Postfix)
	id 7A8DB6B0683; Tue,  1 Dec 2026 13:03:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 780296B0684; Tue,  1 Dec 2026 13:03:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 695B66B0685; Tue,  1 Dec 2026 13:03:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 317E26B0683
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:03:27 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9D8AA80D30
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:03:26 +0000 (UTC)
X-FDA: 85496186412.23.2230052
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id D676920015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:03:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kbN4g6lS;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148205;
	b=votslHDxZKIFVS1t2pn2/vMSz/F0+tt+8yqaxcgSj/pJuP98UxtdJRV6nE3f9qosE15NzX
	KiBhIAgdqWMZYoAgna0AFyXG4+x7iWJJnD5EJ8dx+UFbu1hhromCN/32FpCwRMyD0JbAFI
	oMRm9FxXbqsIsCREhnp+40iqr1trnl4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3rH4ESPTLoDZ1GPR1NPuPwgaIpi5lqd1P7HuxUasPbM=;
	b=DiSByeKOC7WPtRrTLfMbDFuYTM9yw4D29+eTOEbI2rV39LMwcEBc56gT2n24ANQfzM2Ngo
	C8emynIjE+I2MvGnAWPolqoAd2Yu+5+AQB4ULr+cvQuGE2Ips/Z55WgTb9B6yXj17Ft7U5
	W+rWmj+/DIWFhLJ1mnJ+zRE6Wg/fMLY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kbN4g6lS;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14E3E6121D;
	Tue,  1 Dec 2026 18:03:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C341F00897;
	Tue,  1 Dec 2026 18:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148203;
	bh=3rH4ESPTLoDZ1GPR1NPuPwgaIpi5lqd1P7HuxUasPbM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kbN4g6lSretIq8PXfdasGW3bmz5fatoR1tIEV2ZK65JqKzHWI+AhuPOAs6G+Ax6Rc
	 extFpPvSHu7+nJwVCotQaUjyTZ2C6qXic/2FFmHPpbcFjqr6FGWoL89zAoW65yJPJ7
	 D8Jkb2Nn0BC27OxsaZn7m0A265KO0r74s11fskgQ4+XWobyZkkaJVWlFN5lUm1d8dX
	 qtMXB1NiWEhGA0VuMP+VUfZRh/T1pQH4ftR7qCr9yKY1jIJ0MHX+wanRIeBneLpown
	 pW2t0t4w1hhT4bjB8HtRVzFJgzA6mqcYytYxAtY7AzOFm0KOGZp8kF+BHW2mwX8tKo
	 sYc/HBgSDBwcw==
Message-ID: <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
Date: Tue, 1 Dec 2026 19:03:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/huge_memory: set memcg_data before a split page
 leaves the folio
To: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>
Cc: Tao Yi <escape@deepseek.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261104-kpagecgroup-split-v1-0-f70e947fec85@samsung.com>
 <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: D676920015
X-Rspam-User:
X-Stat-Signature: f4rw7pq3nh3d6fjjded6i6fhpx9dni7j
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796148204-445827
X-HE-Meta: U2FsdGVkX1/+y3xs/f0/adZObe9berspbeN9FgG4o2UjczJ6XVpBFUKRXty5XTVNwwftbBBcriiF+J3E6oF0kf2c+tuYmKlNDm8h6nYBmvtdGHLV9J/DF8ODwRtmQtE6ie7Ehvw8Q7n8a68+cjZl4UjrSJTP5xAz7ZqSQWzRuX/6q5fl+cyTYGJ/WvmVFKGvYvrt9JCX9arIEiFrsv/nztNoEASlDBoXKswo8rlDcj7UyJ0Hn4SJsJI0JREwOLU78TtQ9ZM0AZozInyh84R94v8hIiZa2lal8Es6LuM7j66+WBmddRViOs3c0YicsFg8jOcSI7YcP8zUKT8qZ4M6QukU+P8oXyV9FC6LHXrwWyJ0OfTM6V+ZXZz4yFyjK8+B1yAG5vDicgu+hXZRG0du+Ou8+WRGt9jryyLEuTOy/4lRWNL4c0Xbbnt2a1WkkwFd2DZbpy+boM5SjbHPT0+op9CiGdhQebiA6CPen5ilaoRdswFpLd81vQo0Bkn2xOGImMwt9ZLMqSBa5gVYSoKnW5vsuDd+1Dz7XB4jA4ZiIJ3jzInIp52t9vZxSat1SAVAf1xj/l/HAIWElOOvw3fP64vLwatAmD43i6uWgWiK+WgFLEPODBSQgu72olSO5G7w3zQFVV7ebF5Pjce/PoeB2LwiLlj4mcrSGSyiwPo4/w/o3QmjBeCaO7V8PHS4NXfuV0ZuCeDe6OGMx5mYWwx7PPVmxb2VdSUMZDZ1HPmDgqjhK38T79yR9VFnTG1CYIzW6stILLkK5z2E8RqIu1stiZoJHHekxpKs/+eJ4BBl2YAOg7Yghv78lY543riAq7IhTTMRotQzFZ/MKp+8qUeBqDUfyr7FT0FK+vlZf4zlu5y+wcGQM03FT2rNVYJLzauwi/iAkfbLj3R65NspBAQBM98CYYA85ugf71Fr+YK5HzvmAqw5UptfT1oZ9wIXqsbi3RzT6CNKd0xv8PqAyGz
 nlvd1Sjb
 Xj2p0e6XO39y4v+32QHoBdq1aRTKgvFAPyhYafucdlS/pCJqHmLByAmduXJRCxNqM+P6/I1/Mrq5ThTt8tRBoZ8XlQB+tK60Tgu7Z4ni29xI6b2uF2SDdIczTgH97b7ulsBExiUuX/NAIuxXSf79UhTFt+mSmY3PihKwRkMrRh/PBVRGexmI2QpuKvRdHzsRb4PLrNDnAkKT9+3OBOU9SGqgFk5Vx38iB0Ch0DjMYMfStjiZVMQS1aOMWGHyL1u71JdckeD4Iu3OTnWOnDubm3aRJHAWLrNbkbbv6t5xpdwkOkA0VVDitfSrBN9+s1Dus5bsjLQ65ju2TQnTeQhMFxku994MhN9G/pVfNOzY1fxQkumI1w35ZVekPXh9+El6mAJ9MZEIufncFkGiIt7UhPfzspHLLfX5ZJbBJTlecTHnZZwCgyfuo0T4VzR3WG1ymbI15aV5kD7dwb8LurG6A78zjBjERlpEBxsHEP2y13ucRLmNeW/qtNp0RUt+q6gBwEyywFywa3f+NyXuylG3I/CFFsC1UXXErBwHm1ecRG3bHja8mA9PisTQIMhN5w/2M2tLU8QtyPCAQh7xW6+VxWXopAt6lYOVPWHMiSw4RS15AyWiNEU+g75X4IPdqwibWK+yX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/4/26 10:59, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> __split_folio_to_order() copies memcg_data to a new folio after
> clear_compound_head(). Until then, memcg_data of the first tail page
> holds the folio's _nr_pages. page_cgroup_ino() can see that page as a
> folio in the window and take _nr_pages for an objcg pointer. Reading
> /proc/kpagecgroup as root then oopses while folios are split to
> order 0.
> 
> Copy memcg_data before the smp_wmb(), as before commit fa23a338de93
> ("mm: separate folio_split_memcg_refs() from split_page_memcg()"). Add
> the paired smp_rmb() to page_cgroup_ino().
> 
> Fixes: fa23a338de93 ("mm: separate folio_split_memcg_refs() from split_page_memcg()")
> Reported-by: Tao Yi <escape@deepseek.com>
> Closes: https://lore.kernel.org/all/20260907124001.1544655-1-escape@deepseek.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Tested on x86_64 with KASAN (7.3-rc7 and mm-hotfixes-unstable) in an
> 8-vCPU QEMU guest: six threads read /proc/kpagecgroup for page 1 of 64
> THPs that debugfs split_huge_pages splits to order 0. Base oopsed in 6
> of 6 runs, 4 of them within 1.5 s. With patch 1, 8 runs of 300 s had
> no oops.
> 
> Before 7.4, page_cgroup_ino() and folio_memcg_check() take non-const
> pointers, so a stable backport needs "struct folio *folio" there. The
> hunk applies to those trees without a conflict, and the build then
> fails with CONFIG_WERROR=y (-Wdiscarded-qualifiers).
> ---
>  mm/huge_memory.c | 17 +++++++++++++----
>  mm/memcontrol.c  |  9 ++++++++-
>  2 files changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 14599d0fff..adc5a47ee7 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3768,7 +3768,19 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>  		if (folio_test_swapcache(folio))
>  			new_folio->swap.val = folio->swap.val + i;
>  
> -		/* Page flags must be visible before we make the page non-compound. */
> +#ifdef CONFIG_MEMCG
> +		/*
> +		 * In the first tail page, memcg_data still holds
> +		 * folio->_nr_pages. Lockless PFN walkers (page_cgroup_ino(),
> +		 * page_owner) read memcg_data once the page is not a tail.
> +		 */
> +		new_folio->memcg_data = folio->memcg_data;
> +#endif
> +
> +		/*
> +		 * Page flags and memcg_data must be visible before we make the
> +		 * page non-compound.
> +		 */
>  		smp_wmb();
>  
>  		/*
> @@ -3803,9 +3815,6 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>  			folio_set_young(new_folio);
>  		if (folio_test_idle(folio))
>  			folio_set_idle(new_folio);
> -#ifdef CONFIG_MEMCG
> -		new_folio->memcg_data = folio->memcg_data;
> -#endif
>  
>  		folio_xchg_last_cpupid(new_folio, folio_last_cpupid(folio));
>  	}
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d..c244d56446 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -375,12 +375,19 @@ struct cgroup_subsys_state *get_mem_cgroup_css_from_folio(const struct folio *fo
>   */
>  ino_t page_cgroup_ino(const struct page *page)
>  {
> +	const struct folio *folio;
>  	struct mem_cgroup *memcg;
>  	unsigned long ino = 0;
>  
>  	rcu_read_lock();
>  	/* page_folio() is racy here, but the entire function is racy anyway */
> -	memcg = folio_memcg_check(page_folio(page));
> +	folio = page_folio(page);
> +	/*
> +	 * Order the memcg_data load after the compound_info load in
> +	 * page_folio(). Pairs with smp_wmb() in __split_folio_to_order().
> +	 */
> +	smp_rmb();
> +	memcg = folio_memcg_check(folio);
>  
>  	while (memcg && !css_is_online(&memcg->css))
>  		memcg = parent_mem_cgroup(memcg);
> 


Looking at sashiko reports, we have something related (although less relevant
because  /proc/kpagecgroup I assume):

In page_cgroup_ino() in mm/memcontrol.c, locklessly inspecting a struct
page via /proc/kpagecgroup races with concurrent compound page preparation
of order >= 3, causing folio_memcg_check() to misinterpret the compound
page count as an obj_cgroup pointer:
CPU 0 (/proc/kpagecgroup read)      CPU 1 (compound page allocation)
------------------------------      --------------------------------
kpagecgroup_read()
  page_cgroup_ino(page) // page = head + 1
    folio = page_folio(page);
    // sees non-tail page, returns (struct folio *)page
                                    prep_compound_page(head, order)
                                      prep_compound_tail(head + 1, ...)
                                      prep_compound_head(head, order)
                                        folio_set_order(head_folio, order)
                                          head_folio->_nr_pages = 1U << order;
    folio_memcg_check(folio)
      memcg_data = READ_ONCE(folio->memcg_data);
      // reads 1U << order from overlaid _nr_pages
      objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
      obj_cgroup_memcg(objcg)
        return objcg->memcg; // invalid pointer dereference
When page_cgroup_ino() inspects an unreferenced page at PFN head + 1
before prep_compound_tail() marks it as a tail page (or when prep_compound_tail()
and folio_set_order() are reordered), page_folio() returns the page itself
as a folio. If that page is concurrently initialized as the first tail
page of a compound folio via folio_set_order(), writing head_folio->_nr_pages
(1U << order) overwrites the memory overlaying folio->memcg_data in the
first tail page. Because page_cgroup_ino() does not revalidate that the
page is not a tail page after reading folio->memcg_data, and the low 3
flag bits (OBJEXTS_FLAGS_MASK) of 1U << order are zero for orders >= 3,
folio_memcg_check() casts the page count to a struct obj_cgroup pointer
and passes it to obj_cgroup_memcg(), resulting in a kernel oops when
dereferencing objcg->memcg.


Daejun,can you take care of this as well?

-- 
Cheers,

David

