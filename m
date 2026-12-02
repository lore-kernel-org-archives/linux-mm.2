Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50A71606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqq2sDHA
Received: by kanga.kvack.org (Postfix)
	id 08D006B0602; Wed,  2 Dec 2026 03:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03D856B0603; Wed,  2 Dec 2026 03:06:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6EF16B0604; Wed,  2 Dec 2026 03:06:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7CC166B0602
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:06:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B02FC1C2390
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:06:02 +0000 (UTC)
X-FDA: 85498309764.27.EC5EA2A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id C9F0D140007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:06:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqq2sDHA;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796198761;
	b=iwOvGnxY0yEvS+KjPFF+ZghD7rRwZ2MNTAclQrgdzeb+YqmJOIF/5Rb5r+qDn3TDovhgfl
	sSDs/Mrq2wlALcJcvmItqxkXEt2pIRw6uxrp5j3cduvM1j3e8/BYS3HLa9DvQ7q5m+A+b8
	cT+abnG8hhC6VMnIHkX9yCIRSLGsEGw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796198761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nQb3gbqwQYmIbszasTmXe52rP2jyCtCB7GBT1vlgsos=;
	b=sLJGGUnu8THKP3YrBkyS4fA8pwd9ft+voyxYkYEBdK55B5nUCwWnN1T88h8zceaoEV05Yw
	7K7DJ5zyVIWmTmJTSoZJyyavYcAaiaxrt8nsPTybobgJTnKHF+AZg5B7BoUXS+R8GIKmGF
	8LydVqRp3Bvow37E7OOpiJydv41x1SU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqq2sDHA;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DEF9942A89;
	Wed,  2 Dec 2026 08:05:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874DC1F00896;
	Wed,  2 Dec 2026 08:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796198759;
	bh=nQb3gbqwQYmIbszasTmXe52rP2jyCtCB7GBT1vlgsos=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fqq2sDHAng1O1l3Mr4O7MZm9duN089lGYYdxcSXM1Lh1diffyQIfGNuhRO4uAn+NS
	 Y192P/8IIlRNv3kqgqq8JqkHiXYM9etHTUitSJQyw1fyI0/r6ucmswMYmPM0SfQtcV
	 v2Oc+/LhUD20cdmeagEJnq4uW2LqVZRZojSPaMYdY9ysxeo8tzMwbh7y4luFwe6MNu
	 d8bTuexTB1frQsMWGoJ74ijQ1QqZCJbdLSDZzrPTunfVkSzJ5ZxjibKdrno+dQEMvv
	 zTlUvTInxZIhbPII0hr6AUueorffQ4VEP8UX/FvyboTOQ6WY5xemwMz+Ij/g654rKI
	 9+zbr2uDoLDug==
Message-ID: <aa390202-1978-44b0-b744-b6bdaf106366@kernel.org>
Date: Wed, 2 Dec 2026 09:05:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: don't allocate the replacement folio with the
 folio locked
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261201221305.93395-1-azpijr@gmail.com>
 <ecc37588-8324-4640-a094-e45dfd59633d@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ecc37588-8324-4640-a094-e45dfd59633d@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: C9F0D140007
X-Stat-Signature: 4mw65ctargmtfkd3oh4pt36bpm61w774
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796198760-90096
X-HE-Meta: U2FsdGVkX1/RHkpFo5Xyii+ROFfyNf+HA5M4LdGXW5hgH4AZd8+gZFn6OVEGoNAv02dfKn0ml39YeM5yTL9qaIBIMScyPJMVBBhiZEPAJ0vTiKai+ot5CPKj3ymJ0bqkMhYtbrvNLaMdj0MVdbdP4XdsHSVYmSx5k/ES16vzp16zunXYfu8vwuV0Lm8wiJ6knE0UZwEyGP3bHNq5o5cXCgxvh9d+tgZE0OrSLUHCa/2S/fJaNgufgdkNvgm2XUsTxO8SaJ9ki4nZ+OQOHeG0G2sUU2SkojfVFpwr84JIm35W/y2T51Bsc9u2nTk7hqTJxJK65eFkw40hBQA7whJKIp+OBRy5SOzd0IX0Ig05XEK6Kb7h5eK5hMW9FW9FUXLd4OI2sV9/J8qCyOjK+TWN55PctAiJgZOx2lrU4sY/H40BCBfr4DI89Hyd9pnWEccu4pkXjLS2wboYeWls8Gl+fZMDIHwj1bvrD1l+PF1lnNMcEl8cEDZkOyRIfPVxSU45HRpU9G43KL9h0oRq4KEZReZoYN3PDOUpftZdTMjRJQj5pJNdxREC+b98gR3ciglDBvp7v/b0Z0O0eUAdD8/Y5Zhr4jnOazJXDqT+1PypXacPdBiyIIx5u4nVP24siiXB9brPDahQ15lyBksT6RHocsAbjxD7/1UFhWU6OgKAw2HcqQGxcFTBvFraSJz1rYVdpYVGbTAuuls3jY8W4SuM4m2QKUJvoI0DaFm+Wu+q5Z9+5onMOTovXlIOUaBwWjN+xdQZ/lHZxGjUA20orrizZA0RiZke2OK+oybfWfdF8rrvGACEdNyWentSr2OhE0dObHdVwN+xjoF3O0uaj49PlsB0mar9siKvL8i3C5PrxHvkKi0HkXbOpmqoDXPQPFF8h+7SNzSPFPdi3LCfOpbvmTO70bL+j2kDc4fKGNF/t+fbzUgYnbO0o6wU48nL6WvMBTibwjDd78kJYFj0Era
 2CRJVVLu
 vRtu0IH0+uWFOhwI02QA+BE2dJt4E8WprPPoDAVN6I7d2Mu/shQg9egcRAQx6WhmWjeXCHOoYuLyeWBnxtKNp2loBRtyKQe7XUJgXn3MHpQRijohlWBmBtg207NFGhAHkFvbuyK7DmXMMP7GhcRrTwhkjdGbTj2irKUNfQkXpN9WeYf2eVZQn5X3G5oEJPXvWjT16xvyrtZxvWIJq0e0v4siCwSQJi5uSACrdBaZfS+Es4X/Kn2oUG3UIh2QyYWQpWKG/8QlHvDsO0Z22mo7sC1bzYMFvQsMRv/0miRZQGir6rvFLOx+V+AuYCoeOOh+anrELM0RH7Hhm73dFwBJzRVENhZ1mi+N/oconBgJdshBpnll/ZTW+Qg/5PnXdGmXxTvjRqB4U3q0tp1Vf/WOFL5PozxQvAUrtJUA2exfsE6EVil09VLvBBf3a1E50v2Ny5p5NKp6SwrkBp8RpPJJ64BV1Ghn/kYFixkknerZoBy9nepcuPng5uiv5nJoXZdN8jSfprpOR+ybFQsP8+NgM95sMzA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 08:45, Baolin Wang wrote:
> 
> 
> On 12/2/26 6:13 AM, Jose A. Perez de Azpillaga wrote:
>> shmem_swapin_folio() allocates the replacement for a swapcache folio in
>> the wrong zone while holding the folio lock, usually with __GFP_FS.
>>
>> The zone check doesn't need the lock, so allocate the replacement before
>> locking the folio. The folio can't be split in the meantime, since we
>> hold a reference to it.
>>
>> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
>> Link: https://lore.kernel.org/c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
>> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>> ---
>> Tested on x86_64 in QEMU.
>>
>>   mm/shmem.c | 46 +++++++++++++++++++++++++++-------------------
>>   1 file changed, 27 insertions(+), 19 deletions(-)
>>
>> diff --git a/mm/shmem.c b/mm/shmem.c
>> index e06dadd2be2c..3ffd54e4bfb4 100644
>> --- a/mm/shmem.c
>> +++ b/mm/shmem.c
>> @@ -2369,32 +2369,32 @@ static bool shmem_should_replace_folio(struct folio *folio, gfp_t gfp)
>>   	return folio_zonenum(folio) > gfp_zone(gfp);
>>   }
>>   
>> -static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>> -				struct shmem_inode_info *info, pgoff_t index,
>> -				struct vm_area_struct *vma)
>> +static struct folio *shmem_alloc_replacement(struct folio *old, gfp_t gfp,
>> +		struct shmem_inode_info *info, pgoff_t index,
>> +		struct vm_area_struct *vma)
>>   {
>> -	struct swap_cluster_info *ci;
>> -	struct folio *new, *old = *foliop;
>> -	swp_entry_t entry = old->swap;
>> -	int nr_pages = folio_nr_pages(old);
>> -	int error = 0;
>> -
>>   	/*
>>   	 * We have arrived here because our zones are constrained, so don't
>>   	 * limit chance of success by further cpuset and node constraints.
>>   	 */
>>   	gfp &= ~GFP_CONSTRAINT_MASK;
>>   #ifdef CONFIG_TRANSPARENT_HUGEPAGE
>> -	if (nr_pages > 1) {
>> +	if (folio_test_large(old)) {
>>   		gfp_t huge_gfp = vma_thp_gfp_mask(vma);
>>   
>>   		gfp = thp_shmem_limit_gfp_mask(huge_gfp, gfp);
>>   	}
>>   #endif
>>   
>> -	new = shmem_alloc_folio(gfp, folio_order(old), info, index);
>> -	if (!new)
>> -		return -ENOMEM;
>> +	return shmem_alloc_folio(gfp, folio_order(old), info, index);
>> +}
>> +
>> +static void shmem_replace_folio(struct folio **foliop, struct folio *new)
>> +{
>> +	struct swap_cluster_info *ci;
>> +	struct folio *old = *foliop;
>> +	swp_entry_t entry = old->swap;
>> +	int nr_pages = folio_nr_pages(old);
>>   
>>   	folio_ref_add(new, nr_pages);
>>   	folio_copy(new, old);
>> @@ -2426,7 +2426,6 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
>>   	 * cache.
>>   	 */
>>   	folio_put_refs(old, nr_pages + 1);
>> -	return error;
>>   }
>>   
>>   static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
>> @@ -2545,7 +2544,7 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>   	swp_entry_t swap;
>>   	softleaf_t index_entry;
>>   	struct swap_info_struct *si;
>> -	struct folio *folio = NULL;
>> +	struct folio *folio = NULL, *new = NULL;
>>   	int error, nr_pages, order;
>>   	pgoff_t offset;
>>   
>> @@ -2636,6 +2635,14 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>   		index = round_down(index, nr_pages);
>>   	}
>>   
>> +	if (shmem_should_replace_folio(folio, gfp)) {
>> +		new = shmem_alloc_replacement(folio, gfp, info, index, vma);
>> +		if (!new) {
>> +			error = -ENOMEM;
>> +			goto failed_nolock;
>> +		}
>> +	}
> 
> Why not just drop the __GFP_FS flag in shmem_replace_folio(), like the 
> fixes in your previous patchset? 

I think we should try to avoid allocating under folio lock wherever we easily
can. It just screams for bugs :)

-- 
Cheers,

David

