Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7597606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqYvlFJe
Received: by kanga.kvack.org (Postfix)
	id CC9C66B05B5; Wed, 30 Dec 2026 14:55:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C82E76B05BA; Wed, 30 Dec 2026 14:55:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B68886B05C4; Wed, 30 Dec 2026 14:55:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8F1FF6B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:55:24 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 02D55120B9A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:55:23 +0000 (UTC)
X-FDA: 85601703768.23.04A2E91
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2357410000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:55:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iqYvlFJe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660522;
	b=qHr6C4lFhaHvlvjQObRuPugZB3JRmY+XFf4EmNAL5tofUfITPyYYf7bt2GHK6BDFWpk1Q+
	5uYLbzUwIux7zD5gDMnqb35+4KED8h8RNiv9Q504SAwWS0QsdkQC7lsD3yvapdErr2QjGA
	SeiJlLnz2t0oFfxDGQoa+ADJbfXb3F0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OAPHqd2nBAiAbKyipTWn3sm70yOuGG51rcdHPygv+nk=;
	b=RHwETGea38jYzOPe+zIhoT1CDAzt0DGetQ0hqVm2/fASqpn+nlU3wL/98k035p8ezxez6Y
	buiKgzKWKnpj97/gKOL/FoszoNg0dtRYsPhWqgWlj6bylNq5QwfW+7ZpY1HZfzTzLpeuKm
	HgVY1PE6hL9VJLVSOzGkU/XoF9thkeM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iqYvlFJe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D217441FC;
	Wed, 30 Dec 2026 19:55:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5BD1F000DA;
	Wed, 30 Dec 2026 19:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660521;
	bh=OAPHqd2nBAiAbKyipTWn3sm70yOuGG51rcdHPygv+nk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iqYvlFJeZE5du/YOfajrV3kFOWWAbndo+emofK21W3is3IFhdGdDQQP+eenk60Jfd
	 zy744kpT8sGPvYzclKuU8kxvUFylnyM6Us8wvbEmbrVo5Wai0HnbP4NubK2EybSHTq
	 lEunRTeuR4SwJl+6PGNkclwG/MCrQ+FtVWQAxIGzrRWwnkaVrjfoF5ha2AJjGiLjP9
	 dYIrWrW/ZFA60spa0a1rjoOEN3RAnZxmr9yz40bbo99yZ9B6ZQ1VNJoPBTqT0NvNAO
	 5zx5FvMHS+xBY6Mmok7/YNF30bnY2DWtwZ7ByX+c+E+q2/IDo5fO1coqO5oKBMGTyi
	 pQ4Kr4pOeJ2ug==
Message-ID: <bbbb5a30-d3a5-4c79-9187-4a04facf1c7b@kernel.org>
Date: Wed, 30 Dec 2026 20:55:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] mm: zswap: allow large swap-in for ranges not present
 in zswap
To: mohamedalibouhaouala@gmail.com, vbabka@kernel.org, liam@infradead.org,
 rppt@kernel.org, mhocko@suse.com, baolin.wang@linux.alibaba.com
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com,
 akpm@linux-foundation.org, hughd@google.com, linux-mm@kvack.org
References: <20261230172014.17106-1-mohamedalibouhaouala@gmail.com>
 <20261230172014.17106-2-mohamedalibouhaouala@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261230172014.17106-2-mohamedalibouhaouala@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2357410000F
X-Stat-Signature: d7orix8mybgyjfsnj6c4iez5nomkzsyz
X-Rspam-User:
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798660521-912178
X-HE-Meta: U2FsdGVkX1+IsLWsVJMP1IKxYrajYMV5uWXRgUdOXB+JMmwJTzLLKyMwNscheYuPY0nBLZLJnChbplGrYwC4C3aydTGKUfhiEkjChvIYm6/jkJCx/xqWWBNPE4r0NkXDqIpluwFeI5WLhUw2VjPkywCtClPnC76h5sfcW7AhhOHek1GU3FPmj5uwkNvEJQEKOCssCYIaQQUWMLAdW715hgG6QXnECPH9d/utC58agyam7HUg9dfY5Kx3H8C3wwVMMRgAcQmk0UGSJ9I8QyV254bi9t0g2wDXYTInnQDlzSfeOvrzHNARHEfrDFRiNxkSNfkiQvfONoqfHNa3nFybrWUXJ4QprEwRbxko+xlaSJPQEsBaQrNnUut1vL7ikber1aSHB7T74kPj8J8GuofdaI605SRwdR7Zhs62ATcPNSnETKf+Z3DkMmd1KKG1FoOMOhPMfABAxYH8TR2uY/xjwxsDIpy2yyhTZElYDoLaMCzXiBuEW7x8fe4t6OSc0KjCJ/KbOgksfD8sMs6qMg3JaYrSCcO1KyJzcHM1U8h0SgbuuTvzbJRUn20/5jjZ1jDPjDpySAcmeGlSgrGMem8a5qjvOVDyMaCn5nVWz/dVc88H+XfVE+ZimULdyOgNK9aaTjyZqC5LXgZj46Vl484fk6vQdYB/PFo8+c0uflTMNxs1JME1iSxWsRFRU4LyATJYv/129c/88C7yDfxQ1FpocK/S1tqSKbeOmBSFWuMKczq1UMUIsDE2lRscgow2MApA+jw2NmoGgWYQgKPob4uwBI8Xw2pKBrqrGQI+4Y53PCOk6HqUQIW7pjDUNbKFDIOjNHWRbj55au9f3wF/ulb3pMhDXajWG2TKIFVa3aR/EPv6DjjMCO4wUvxvbeOp8FTC7e7E4mXI0I5qxCahJau0JBbMOGdEKGTfXJIE/SkHFMn9G7DEe3lidGHng938Ire+I/Pg6G4/qbisNmRAehH
 L1grQPSy
 5KmfnS7B9VyVWoK2TttzNq3PGRNOFT5H7hy0k02quClsHib6cQtmIPGY86lcu3KcO22RnkN731B7ecfsMPyw13SEB3tTuTNk1nJcttBZrkO4m17+Ewxq0OWYJ6ha15uP1qUGTz+Doaqpg7WIYx8+MVgLkMq3/uwa15Lp23umgqyNoEZCM3CzMGROtGTCIOXyOlRx4CmDs+GPeSO0ESOqHZs4UH9iTdAeBQLDrPG7Qsk55E8eZN68TDVQEsUYRgYd2EUZImBSd7dyBRb4q0+anRj2GGg8tlKEn4MBvq6qQLcbKrM2eL7m2SWf9WgUPCwIiG1B5+1umEmOfvgk0e+Uzmi3x/VlWgLvr2+SZlxPlixQYRSYBdqYFwxyD+yJAFPmXUgZJ9auq0CU20BEpYUKb3HLOe3JeS5jciK2jOcIiEL+0pNQTO1fwEpvgcugnOo8tBG1cV55n3OxPJRMcu4lVQmI4KHHcjngmCriSoYP5LbWJMLnOB/ZMGPg0X+kO4fNEw31+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 18:20, mohamedalibouhaouala@gmail.com wrote:
> From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
> 
> Both thp_swapin_suitable_orders() and shmem_swap_alloc_folio() use
> zswap_never_enabled() to determine whether large swap-in is possible.
> Since this condition remains false after zswap has been enabled, even
> briefly, large swap-in is conservatively disabled for the remainder
> of the boot.
> 
> Large swap-in remains disabled even for ranges entirely
> backed by the underlying swap device.
> 
> Introduce zswap_large_swapin_ok() to check the relevant swap-entry
> range and allow large swap-in when no zswap entries are present.
> Retain the order-0 fallback when any entry in the range is backed by
> zswap, since zswap cannot currently load a large folio.
> 
> Note: making the large-folio zswap_load() failure path recoverable
> instead of returning -EIO will be addressed in a separate follow-up
> patch.
> 
> Signed-off-by: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
> ---
>  include/linux/zswap.h |  6 ++++++
>  mm/memory.c           | 16 ++++++----------
>  mm/shmem.c            |  2 +-
>  mm/zswap.c            | 23 +++++++++++++++++++++++
>  4 files changed, 36 insertions(+), 11 deletions(-)
> 
> diff --git a/include/linux/zswap.h b/include/linux/zswap.h
> index 94746fb71bb6..0d8d33e4b601 100644
> --- a/include/linux/zswap.h
> +++ b/include/linux/zswap.h
> @@ -35,11 +35,17 @@ void zswap_lruvec_state_init(struct lruvec *lruvec);
>  void zswap_folio_swapin(struct folio *folio);
>  bool zswap_is_enabled(void);
>  bool zswap_never_enabled(void);
> +bool zswap_large_swapin_ok(swp_entry_t entry, unsigned int order);
>  bool zswap_is_present(swp_entry_t entry, unsigned int nr);
>  #else
>  
>  struct zswap_lruvec_state {};
>  
> +static inline bool zswap_large_swapin_ok(swp_entry_t entry, unsigned int order)
> +{
> +	return true;
> +}
> +
>  static inline bool zswap_store(struct folio *folio)
>  {
>  	return false;
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..5494c1e322a3 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4910,14 +4910,6 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
>  	if (unlikely(userfaultfd_armed(vma)))
>  		return 0;
>  
> -	/*
> -	 * A large swapped out folio could be partially or fully in zswap. We
> -	 * lack handling for such cases, so fallback to swapping in order-0
> -	 * folio.
> -	 */
> -	if (!zswap_never_enabled())
> -		return 0;
> -
>  	/*
>  	 * Neighbouring slots of a swap file can lie in two extents, and a folio
>  	 * is read with one bio. The flag is set in swapon() and stays, so the
> @@ -4947,12 +4939,16 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
>  
>  	/*
>  	 * For do_swap_page, find the highest order where the aligned range is
> -	 * completely swap entries with contiguous swap offsets.
> +	 * completely swap entries with contiguous swap offsets. zswap cannot
> +	 * serve a large folio, so skip orders whose range has a zswap slot.
>  	 */
>  	order = highest_order(orders);
>  	while (orders) {
>  		addr = ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
> -		if (can_swapin_thp(vmf, pte + pte_index(addr), 1 << order))
> +		if (can_swapin_thp(vmf, pte + pte_index(addr), 1 << order) &&
> +		    zswap_large_swapin_ok(
> +			    softleaf_from_pte(ptep_get(pte + pte_index(addr))),
> +			    order))
>

Yuck, that looks rather nasty.

But also, I really don't enjoy throwing around zswap specific checks. Is there
no way we can abstract and hide that properly?

-- 
Cheers,

David

