Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC3DA606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ep0UX0LL
Received: by kanga.kvack.org (Postfix)
	id C0ED66B00EF; Wed, 16 Dec 2026 11:17:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE6036B05B1; Wed, 16 Dec 2026 11:17:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFC1F6B05B4; Wed, 16 Dec 2026 11:17:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 885636B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:17:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0092080A8E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:17:34 +0000 (UTC)
X-FDA: 85550351670.08.4D4206A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2F90EC000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:17:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ep0UX0LL;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797437853;
	b=vwuFIlhL5YKloMhqUAPFXiuHBHNBGBU9oY5mL6DnBnfv8unpdNfrBPtvbfUDQDckjJreMG
	0OlrT6lXFGtjaKSx2CLHYSr8foKvEb7kbTS2rt1ona11EciyZcQrWYZO13dBw3Yf5n5pmP
	aYfoASkVxF7dSr1aEEOyigM7BoWlZA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797437853;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oEpxDRiId5dy2FGgZIy+X4bfWBPgDW9AG3GF2eBNLLw=;
	b=GwZFFqRSCbuGi0ua3pNEpvVwvi8yHqN1X4n6QDV5gzDYr2LAgVvRl6N8iwhYO/jt2nPsZ+
	PcGSswmdWY6WklciYjQxQJfius2BRWC8eL4K3oTGKErHHPjw4jRtw2J/iKnsRaGOLx1DGh
	HaHgK+0eSf5VOk8GqyluNttzx4nCANU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ep0UX0LL;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61CF1434F4;
	Wed, 16 Dec 2026 16:17:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D9B1F00936;
	Wed, 16 Dec 2026 16:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437852;
	bh=oEpxDRiId5dy2FGgZIy+X4bfWBPgDW9AG3GF2eBNLLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ep0UX0LL9VnLXrp8LtExR/pNP5o+Wj/+JHzK7AK8uZQq9CUJrnaZ+uHr+buIHWyT/
	 ACWQA7Ez4ehNC4APnM6uKh1pOqPAy2y0j+ZyCp/VgQgSOaAFmgaV3/1nmkY43J0i9V
	 gZDYJNb9w7jB4QLosw0Lo2ea6TNgiWJkE6WS/B2GkqZln09ZZ+VqL5FHd3+sN7OdMV
	 8ZsWVfIOv3oGCaVRs414ABdbnvIOk1TGTD5NrH0XN24ugatxP1NV2n/L9UJD8L8ttl
	 su33S/WTPPM9d0Now/hipbGch2fX8JsDnLLXd1EpfQlVjZzfeeJndGW4QlHe4wso5R
	 6na5dOR7lFylA==
Message-ID: <sashiko-outbox-273445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Hang Zhengyang" <hang.zhengyang1010@gmail.com>, "Rik
 van Riel" <riel@surriel.com>
In-Reply-To: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:17:31 +0000
X-Stat-Signature: k456urekx7bk5gpjkfnezfu81dtfe4rc
X-Rspam-User:
X-Rspamd-Queue-Id: 2F90EC000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797437853-813441
X-HE-Meta: U2FsdGVkX1+v3ukn9vp78gMiHte29140J2vXyfxGkZrY/41m0hqzc7mScj526YR79X9tUBSwMQuQMPfemhf+c3e9aSwgnkOmEfRVhOWfAxlK4G2QKA0fOS8Jt8iD5TEDh8GthiYTGeQQknKyAf3mvHMBSTIgzhbC5WPH0wkDOEU8F5KRxC7aDBENU7/Oj9mqSZz33jly7IZM3tyl2PsS/u5iUkpt85USdmkbttCVkFQ2BmNQ8lPWsx/wiCCE3LZoTJpcaf+mJvZfXnUu/yUtbIBZ3TzIS1dCaTuyiBgAbr0sCEWuSN1GGrpCUNROCLzK9y4mxTkw86fvrcg7O6vdR0cD7ICxhE+bxCOWfDHfYiAccPoQtlD/awgbEtSaJ8zDNPgZ7/KBFbTHlQqxzy9ol6LPo+glU/ttbkG+nNT6wGwU3sX+0U8FDgMKoMkELNxACzV2/X/mUr6WOvxYeOK615ijizWQxV6rJwLB3XQc5F46NGVgvneVrijfgRRhO1FS1ZgFh6wpmUU9cFeKOcAH0AGq9Qa+35dhb9XT24TD4FewHHrpMZ904rIftLtzWUAKSWE/dFsMDJXY0K1Em4A0sc/uE+c4mDRBs/4OTCD/UMvwC9zWEnfugFaBP9R7CqRYP6cEsIPySGP0JybqN+J/fUlKSDKpL4WnylgVdnrQ51Cri18v+sm069GYcAq+a8EtnPNHuJ7bZ+PCv0YxqmrzJbieS6+/0/vWjyOB8gOJaD9Ce4EfNJOONCx3tkFVrkJ8ndkFm6NqUa8Ah6ICUgmmGP0qAlonEGHDzjjxFMI1xLirrPUwy/2+oXHyQORmTqDT9fBVVYPYgFrQDoctSGdKK0tHVJAwIhv+kH5a+iU4qD+SJNeBOnFrdZoApoMa4ytcIBxiWAMQE81LXUmmFpk4byJ4EViMON+Sah5u7K94zLlHflfTE+kZhPiFmQbrNujdx1M+4ytMBidsYYFZYpk
 IHjb9pGL
 BPQKkwGJAToKd3+JD3H+XGxKRTiRuqHlFdDAoyqV6rkwQpgc1bLpFgKU/qRgV3HyBqzivglNa8yxDHSqhzziZzqLPlzr3KC9EUC7Fd/ls6XtLfKpUsaa8Q9TxqLTOauaMKAiIGCPKzzA5qxPYHdfavSWvKI/a9ZjxmA4QhyNMga8Eoe3O+fGFHwVQ+nNKUm/TIPOpQJN5hdb1IyQBHmXqsilTh1RV0NYqyvuJ4QJ5JZpSQY/zkxlBZEN0M5a2kzgXg0usplWlZsAYu40AqvrorcBjoPXo7teF1h4Mmmh/E2lo7tHDLyiqa5gHIGLmPI7oc4fRauPhVn4hibcKoS7kLPyln9kP5YuNTPyk0anc9RHwnlA603tLlYbCzxi6Dwq3i2TrKXyB5Nz4yfahwZf1x/Dhgtn1wxt6Eq4I56OFvl2peKloxRPvxUKh5yeoHH82ej6KymKQGmpSodtptQcsrwmiQeSDrSQP0YsMVzAtysScM4YAjPGVhOCiqb2CTNz6Su6veuCTeBEsvXODrfCiQnA0AKRaHMfokSMGNXD8xVy1cJEFJc8yLsV637Y8KjMavD88/6BHa0laEnK3dPx8LcYtQcy6JwN1nIFBwGxq4uIVd2hTbnu2AYhSXQd5E9lg6Urw3FsAXzwvzkf46g1nZ2mj7DrM3VnWz7nm+g3NKSxsPwV5AbLYakUQtHQTmOEy8uk6fatTyL+BY1rQQ6aLhSBBF8MEiHCYqe5O2KT3CKwUeMriyD/pRg5+fX/AdAtWGJA4dvjXJxZMxJpBvJA4KemF0InPsjPG/X7Ov/rpCfrygUQXkqdPhcUMszAWWssc7evQODJV5dhjnQ2EHpLXkZ0coSO0z4mNxKx1YNFHjnOmrZWphwA18w7n7P4azcif4UcX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: mincore_page() locks i_pages and re-walks xarray per
  swapped shmem page
- [Low] mm: shmem_swap_entry() omits locking and IRQ-enabled context
  docs
--

commit 66f76e25ff3879d9b7b3039ea03d22fc483318c2
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/mincore: use correct swap entry for large swapped out shmem folios

This patch adds shmem_swap_entry() to look up and offset multi-index swap
entries for large swapped-out shmem folios, uses it in mincore_page(), and
shares the sub-entry offset helper with shmem_swapin_folio().

> diff --git a/mm/mincore.c b/mm/mincore.c
> index 0fe50f8a7e629..1e4e8ab3bc573 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_spa=
ce *mapping, pgoff_t index)
>  		return 0;
> =20
>  	if (xa_is_value(folio)) {
> +		softleaf_t entry;
> +
>  		if (!shmem_mapping(mapping))
>  			return 0;
> -		return mincore_swap(radix_to_swp_entry(folio), true);
> +		entry =3D shmem_swap_entry(mapping, index);
> +		return mincore_swap(entry, true);
>  	}

[Severity: Medium]
Can mincore_page() avoid taking mapping->i_pages.xa_lock and re-walking
the XArray on every swapped-out shmem page?

filemap_get_entry() already does a lockless RCU lookup, which is then
discarded so shmem_swap_entry() can walk i_pages again under
xas_lock_irq().  This runs per 4 KiB page in __mincore_unmapped_range(),
including from mincore_pte_range() while holding ptl.

That turns mincore() on swapped-out shmem into a per-page IRQ-disabling
contender on i_pages.xa_lock, even for order-0 entries or when
CONFIG_THP_SWAP is disabled.  On large mappings, this doubles XArray
walks, contends with faults and reclaim, and extends ptl hold times.

> diff --git a/mm/shmem.c b/mm/shmem.c
> index a5713109c843c..783e4ac074718 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
[ ... ]
> +/* Get raw softleaf entry at specified index, and the order of the entry=
. */
> +static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
> +		pgoff_t index, int *order)
> +{
> +	softleaf_t softleaf =3D softleaf_mk_none();
> +	XA_STATE(xas, &mapping->i_pages, index);
> +	void *entry;
> +
> +	*order =3D 0;
> +
> +	xas_lock_irq(&xas);
> +	entry =3D xas_load(&xas);
> +	if (xa_is_value(entry)) {
> +		softleaf =3D radix_to_swp_entry(entry);
> +		*order =3D xas_get_order(&xas);
> +	}
> +	xas_unlock_irq(&xas);
> +
> +	return softleaf;
> +}
> +
> +/**
> + * shmem_swap_entry() - Look up the softleaf entry backing a page of a
> + * swapped out shmem mapping.
> + * @mapping: The shmem mapping.
> + * @index: The page offset within @mapping.
> + *
> + * Large swapped-out folios comprise single entries in the mapping spann=
ing the
> + * folio's range, so account for this by offsetting into the entry as ne=
cessary.
> + *
> + * Return: The swap entry of the page at @index, a swapin-error marker i=
f one is
> + * present there, or an empty entry if it is not swapped out.
> + */
> +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)

[Severity: Low]
Should the kernel-doc for shmem_swap_entry() document its locking and
IRQ-enabled context requirements?

Unlike shmem_partial_swap_usage() declared next to it, shmem_swap_entry()
takes mapping->i_pages.xa_lock with xas_lock_irq() and unconditionally
re-enables interrupts on unlock.  Calling it with IRQs disabled corrupts
IRQ state, and calling it under i_pages.xa_lock self-deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-fix-mincor=
e-large-shmem-swap-v2-1-c962f32550d3@kernel.org?part=3D1

