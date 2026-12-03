Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72D36606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 07:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeWxiuuQ
Received: by kanga.kvack.org (Postfix)
	id 9597D6B00EF; Thu,  3 Dec 2026 02:57:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 909176B05B1; Thu,  3 Dec 2026 02:57:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F7B76B05B2; Thu,  3 Dec 2026 02:57:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5CC436B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:57:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E44221A05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:57:30 +0000 (UTC)
X-FDA: 85501917060.11.39C4C52
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 35BCD140006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:57:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NeWxiuuQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796284649;
	b=16cH7+meOYQNcAGMNo1UD3LBtuxrdVbgabGt0Q88h7iI72VlP+37EeqiL9AJk+z//K2pP1
	jcHD9kp/R0D4b/1Sz/jAq8Mb/AdURK/Th/IIdyGjUAIXTcWrUEcrUMS9iMTL1dA9Cl2wlw
	XEQ/ZER/9YGdFEsS6B78hbdhxo/+VG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796284649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KWSB8ukGhcSS1zE5iC6FdyDvYcrMkQoRuEAIWjIO7as=;
	b=YxjPkXVA62MJH50pOv8g+RD4dhkupavh3tpqntUlvHmCLCMXQwXFAzgOMJ5kLh5bQ2fSFX
	gOw9+wuVV6grmneU5z/JG8HHFAAuIvXHJ8fw7NF5JqGGT5XGa/TflhmZklQat3Y7TIZBsb
	I002AZBwdGIedF2OyewkptkRrCNrmNQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NeWxiuuQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D88B61F7A;
	Thu,  3 Dec 2026 07:57:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0781C1F000C1;
	Thu,  3 Dec 2026 07:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796284648;
	bh=KWSB8ukGhcSS1zE5iC6FdyDvYcrMkQoRuEAIWjIO7as=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NeWxiuuQ79tVYTWz95jcfYWo4VwojefqMdh1CjPcH7SlxgnQ8tUH1ZNeVeIh5nx/x
	 tCZe40CVP+Hc9vCitj7z58yMXw9UUXnRPYnLEpy90D6Ok4ru92Rc/K/Wvbk58i0Qcf
	 g0SyHQDvN0ikNJvtWglmFLJnEpEo7jw/dnZjIMMAsYIgzUShTjirrXbyo+FiFaAqii
	 ed+B3f3pQqTyTZg+PxMjhtLJtCBbme9WRk59pzw0SMOXr+lywAsVZ46DJiLVPRjquh
	 ZKK7Njaq7KMv7WB3U9kkwXUT9Pa1TIutDHEE4uR9iSx/UcCBsSjjOwNhbJY+22KtCr
	 x+dBxkLXGUW4A==
Message-ID: <13336b7f-6ae8-4bf7-9017-d1cc3bbaf691@kernel.org>
Date: Thu, 3 Dec 2026 08:57:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: use softleaf_migration_mkreadable() in
 change_protection()
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Tal Zussman <tz2294@columbia.edu>
References: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: enqzsc9az7pnnc761yiibmgnsqocpntu
X-Rspamd-Queue-Id: 35BCD140006
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796284649-572257
X-HE-Meta: U2FsdGVkX1/TGl2yuGSHGlaLtID+9a1SD0SaXhc9dFA76g02Wv1BnqsBp+Zq8FQxkablJOCxAXHvuFgkCvDj0Jx9hf1J+mZLDfRgUsXtf9ZcfBLkMNIkEvZ4vbq0iOBkYTf6hOSAIIzdw5UmJ2GKgv91mbLZsM9Znf27FmPl6WH2nmAg0zzNEoQU3afUpm9nNfu4nuBdLUPTust66cZmOMXkcMZ4ErEkebkXjkDNUSrPPuAgHP2y4AzE9bn2+VJpzLDpyiGkH058W2LiL7qehs6QkdyGacP2Mx/i2Nua5B9R1C7TWgsWT2GsYMbPqeLTbcbtwPny59OdodlJ/EpS0Kjkoh1P2p2yzJhD5ycHX/A9rC5ZnGZzcjeTLk1m8du92c+QogWgIt3ASdkzlLit8Iwe3JNewkJWSnGeQRaAXoaZH/WcJXGUnwawcBgPCRlYwwga81hCIt9sGf/uJ8uizGfBj0q2ppbYPvluM0z6lsolI995ypaiMpWAp23pLJU/fZvJ1no7nmNSC7VjB+iPbp+WZUkbNDogrUGtYoGlxazxq4M3InHxNcEoRSOCrIWnq964BsFjvL5tNsjgIBZLbidMOeqpVbWP5Ja6w+AgcB2HuFmnwl529P0Hcm+az9OcYCLJbtOxO4LPYoEf2fkHTk3V6GBWuJyJjzyeylpZknMXcKJrNEc0Jc3/lA74lJ+Pk4pt5RboivNWDwwMvfMTfeU4fOfWE0tConISZjNAQLpshcIpW6uA/5uUemJVlii0/EWYI/piUHgRXSkhKXgfK56LDsA/qUlDLpZljFbMrJTKj/SlhU7mG98+XI+MVYkvWPFSkiuhhlBCWhhHGAuAcYNptqGUIgodaLRH1EqQmG4fLhMcJjpkzvrgMPd5oKBdZMXaJEdsMU36G+/AqB+sYp7DoMFQ8hzl0UkCG+lJvcFfuuApYGhSJSPquYHJ4DD2nto4fEwdY54eoFVWgf6
 wd4aZtQ0
 x/qsBchD9mAMjvqhZljI0Hcsr2S7GNfZmEl0uyzAEXReH+NpO2esXNJXhu6SV9Zej1Br7bZMeZ5lWKw0nn1tYB5h9+frkELhJ0zMPN/7Qf4lvBKL/llMT+Ksxk5wO/S6ltrP4r6rQD3s5EJJfyLs1XAgbh/ypGsJchO/vcWIQtet8zTgdLHrrhU3m4G30nsui+wG2XhlOWoeBNfn307iQSBn1SVu2OMt6M+v/fOwwh+IJItOroKO5C2+0Z3vcvlMmdRaViKpx1BRqZMNr1NRlFkl2fyfo4b3GyAb26KyGa4hSdlp+Q/Ha147uKS5DdndUkXsDXL4CdPMe+5XcOoc0Hc0anZhWkDJKMjqSVtKZCBLQICUdrWs8pbXj9QLLFgEtni5vpdddgRznLeLURF435H84Jbj1Y+iFKs+lIqtALFtSVZfIfffWLGoLf4JCyCtyaaH8Y5tgSFulyHDz+Gvkl3+/1vEirEVbbZL/5VSDzime2VPrEcN2vv8Vq8KNXtkyhrqVXE8qEDKsmme45Nqe9TKmY8c6jw3o0BtfB2s3gQSFwsM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 05:59, Chris Down wrote:
> change_protection() downgrades a writable migration entry to a readable
> one in change_softleaf_pte(), change_non_present_huge_pmd() and
> hugetlb_change_protection(). Each of them open codes the same choice:
> the new entry is readable exclusive if the folio is anonymous, since a
> writable anon migration entry implies AnonExclusive, and plain readable
> otherwise.
> 
> PAGEMAP_SCAN's write-protect path needed the same downgrade, so
> softleaf_migration_mkreadable() was added to leafops.h for it. Let's use
> it in change_protection() too. Each site still handles the soft-dirty
> and uffd bits itself as before. hugetlb_change_protection() only looked
> up the folio for this choice, so its local goes away.
> 
> The other places that choose between readable exclusive and readable
> migration entries, such as try_to_migrate_one() and
> __split_huge_pmd_locked(), carry over the exclusive state of the page or
> of the old entry rather than downgrade a writable one, so they are left
> alone.
> 
> No functional change intended.
> 
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  mm/huge_memory.c | 7 +------
>  mm/hugetlb.c     | 8 +-------
>  mm/mprotect.c    | 7 +------
>  3 files changed, 3 insertions(+), 19 deletions(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 4fc888ddfb69..ce028838bdba 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2704,16 +2704,11 @@ static void change_non_present_huge_pmd(struct mm_struct *mm,
>  
>  	VM_WARN_ON(!pmd_is_valid_softleaf(*pmd));
>  	if (softleaf_is_migration_write(entry)) {
> -		const struct folio *folio = softleaf_to_folio(entry);
> -
>  		/*
>  		 * A protection check is difficult so
>  		 * just be safe and disable write
>  		 */
> -		if (folio_test_anon(folio))
> -			entry = make_readable_exclusive_migration_entry(swp_offset(entry));
> -		else
> -			entry = make_readable_migration_entry(swp_offset(entry));
> +		entry = softleaf_migration_mkreadable(entry);

softleaf_migration_mkreadable() looks up the folio again from the pfn ... which
isn't particularly nice. We avoid looking up things again.

But that will all change at some point when we just use the swp_exclusive pte
bit instead.

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

