Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7241B606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHvuUnCq
Received: by kanga.kvack.org (Postfix)
	id 9BE956B062F; Wed,  2 Dec 2026 13:01:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96E4A6B0631; Wed,  2 Dec 2026 13:01:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85BE86B0632; Wed,  2 Dec 2026 13:01:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6353C6B062F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:01:16 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8E9B4120450
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:01:15 +0000 (UTC)
X-FDA: 85499809710.22.32442D6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id AA86BC0015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:01:13 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oHvuUnCq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796234473;
	b=Slsd6/3eyb22CJFpYutd1vvHlMg2PHhRS8dpFufoYkvnfis7tw6vbnel3K3pC8QJAWBfx6
	Xfx1opg0rbDE370NyM2e1nVRAcuoGbIC7nB6QHjRXqrDMvAEOs5bmipZNWXG7ZBSZNu+LM
	FI7f+iaG5Lr1lkXpFg/4aDQt8GLgLWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796234473;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eRivdVzFnhCgrlJnx71jsRFeI+SX7FrBsfT/5qepQ7k=;
	b=AdiqUeBmNwKZoVh8TF+e4kdCb/HKPvOrQG7AgwfAf3M/5iYQcfNo2FSW4MQsHbulz5nFy2
	9IpTWNoz1SL3kxi1ddJBJ93T0LNKBN6KHt3vdJhe8jFADujMX/muQ75+mK2rWOLwX3wpbQ
	iMsKS+9kzih3rX93S86vC5DyQEsx+jM=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oHvuUnCq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 713B840584;
	Wed,  2 Dec 2026 18:01:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6284B1F000C1;
	Wed,  2 Dec 2026 18:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234472;
	bh=eRivdVzFnhCgrlJnx71jsRFeI+SX7FrBsfT/5qepQ7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oHvuUnCqHEvVRYzwetAxFPsogP/cM0HzujZRRyY0Aw3cl1WZU+tPmDej4IIGhvFN/
	 c+2eHFtjXY/fYl2V/tKeRsfXbsJOhC+tBjN+KznZSqs/DGe9expIZXtpRfdDlUfAAd
	 H/AqQ3Llbfp4npr5EA1Oh/UPEUk470mPbZO3svwPC4jYEVN+29hVPopGyBkfqquZhZ
	 t1aZJGS2C/4eZWUCooE18GpeWDnAFFCZAUizxKVvp2YkfUL+ENaLuy7l+l0qLxMztH
	 7/LH9er0dN0ZXmbmlYaDSXeLo1CiRGnYFAlbjUcKfZSJt1j/vb83N/doXzffTT7UQi
	 DFYYW+ACq/Tlw==
Message-ID: <sashiko-outbox-246400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] mm: zswap: preserve the workingset shadow across
 writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Ghiti" <alex@ghiti.fr>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Joonsoo Kim" <iamjoonsoo.kim@lge.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261201175729.790028-4-alex@ghiti.fr>
References: <20261201175729.790028-1-alex@ghiti.fr>
 <20261201175729.790028-4-alex@ghiti.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:01:11 +0000
X-Stat-Signature: moo5mg77kbrok9fgsgwynaty1jnz5mgi
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AA86BC0015
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796234473-912651
X-HE-Meta: U2FsdGVkX1+bbZwSvaK6zntaSZz3MJpiAh6/XK7pASxdFead2OwdVS0DdJX9kr+JMh/6N7C9fru+ZWjS0jpCdj6MZht0etKO7wB34UiIuSDpphrk+RBr1i5g0CWyzdtO2t74tdbRIIXDBURidX6auNbCY2KgEYlxFHAL3MFEU7QVhLwxQrj4of3URixaTlIWxNcVXEb/3eZqiOnvXSgf1jasrackv60GHpnKK5bk/UVzvJ4hbVM6lH4RVLjmwI19K3Q+5VrLqbQui22f9p0ReubUUUrNecsq9YdxXTnUu92Zv0WCNOpKMs0BLMNwD52DEPf3jdJ+5OhxSdRqtRsQwLpjZ1+tEtGfJU0EU9Qwo+khGFXLhm2UsPoPbLgEiA2RPATW6KLsXxFmaY4gdq/fnYE/lLLiSbYRfex3H+N5keFGRx0KxNgGxN8MMThcyD+UpbXIhiTFNWiP8Gb5xc+EPiDCiidnPBhCVatv0pPMVOb2lK4NIq8ywH82X/epqXhcR//vZ7qI62qU9majR/iw2dbsvO2KNaSAHwJK97LDex3aaX3tEGHNHZZpT0FhaEoBgEN2d1FLTT2BTb0UKD/Z0PVBDwTU/674KRsCvJjpbz0U0RISqjnXjJ4/3OvYJfIZwQqYqOHlVxd49ANkVs05Zqiv1rRSTPCFSekZnHQEajfF1FZQ1v+rxLkZXwOVO6yc6uRFqeZEEKaBc5QwaP71H4M6X4xjbPX+bxFhIyKFTa/iwvvb3BWtSsG7D38FsqOXrKQqm2Gp/k7gBqNC5pmtc1jGgfSUSl5vkMW2zJSP9OZNG0GFpDIff3aHia6Fh8FILmrsdPTqNasyF6OBF+knwxvnaZPljtNLDY2rPstnF5PUai3scXoP0MIViGM5oQEtbzW+8ZsDCFdljvw5YuYwTlrUsQCpyA1N8qJiNd3oDITT2bJeZZ1LxUpQiwgjSfmMMdGA733L9mDHiOM6pAw
 xk2/jsMT
 Us3T8lAFUdy6VERLtd7R8cLVCblmED9/b01vq1V5miuAyoGeTYB0jwbryQ8ARHMr8bB8qfh5qZW2IUK8aUudP22m20dsmDrm7xmgg1RHhujKlIJ7eSOhZfzZ14mn57EtHLArrI2Ukfb+fU2Ec7LnY0BMq3q8ASuhsYFTqKFTIBzUarkLTWlCv1DbbC/mLn5MpMuHC+xYg1xZcWHWz1nCmJYDpBGJKEuzYZQBov3M094mDxB8Et2+4++IqIdJbK9vInLC60iuw00M6Rn7/oO1sBMSvAEG8/3+/mUlCrbC8TyzWMoat4ES/EmWBCKObtY0Iq6j1Ynl8MYyf34sosnoTFoIp+vJ86fqdEsUY66RNjy1TZYIXm/ehtNGUXUsgW1Yg4MD+Ai6hMnUtkPq5hwquiBThxo5JP6jKjaQ18972thk4W9O7S9QkIriVoeWuUFSmom1UYs0JBrXCvIhLDJ2LU+XHqG0rkcddSj3hmeMCCRNmZrzwslZGK8NIjlH4jVj+FgDdJqH8U50qXXQ2aTLFibeKTLSduJNxGuRiEqe7/54sKQfV+c5RhAL70FK7k0cXLOmeAf/NyozWc/izz/d5ninPcv8Pvi1PyNLVIWoxl/tByj0HODWeF78Qhmym7YBg+v/C1KQYN97oJjvyyRQO5XgRv4vbYv64IB/tNsSpn/9cL/nnEvRtkKArTP8SKXSDKTnI7geImCX8d+1X0Iz6F9z6w6TOTpQSUhN2g/uIF+w7RYdHSGCmjEvXcUKeqMEVe/+OFTWkj0fBvjZO0jlH3koDukw8sX7VY7OQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: missing zswap_swapin_writeback_folio() call in
  unuse_pte_range()
- [Medium] mm: zswap: unnecessary O(nr_pages) xa_load() loop under
  ci->lock
--

commit 7f5e8c1d5ef64588519452bf15c64dc4a8d5a95f
Author: Alexandre Ghiti <alex@ghiti.fr>

mm: zswap: preserve the workingset shadow across writeback

This commit preserves a swap slot's workingset shadow across zswap
writeback by parking it in the zswap tree in place of the freed entry and
consuming or restoring it when the writeback buffer folio is swapped in or
removed from the swap cache.

> diff --git a/mm/memory.c b/mm/memory.c
> index d477a4f986bc8..6fe6ab2ad315e 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5104,6 +5104,8 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
>  		goto out_page;
>  	}
> =20
> +	zswap_swapin_writeback_folio(folio);
> +
>  	/*
>  	 * KSM sometimes has to copy on read faults, for example, if
>  	 * folio->index of non-ksm folios would be nonlinear inside the

[Severity: Medium]
Should unuse_pte_range() also call zswap_swapin_writeback_folio(folio)
before unuse_pte()?

When swapoff finds a zswap writeback buffer via swap_cache_get_folio(),
unuse_pte_range() locks the folio, waits for writeback, maps it with
unuse_pte(), and calls folio_free_swap() without consuming the parked
shadow.  If folio_free_swap() removes the folio from the swap cache,
__swap_cache_do_del_folio() discards the shadow without evaluating
workingset_refault().  If the folio stays in the swap cache (for example,
the swap entry is shared across fork() and try_to_unuse() is interrupted
by a signal before the other process exits), the parked shadow remains in
the zswap tree on the now-resident folio, so later reclaim treats it as a
writeback buffer in zswap_is_writeback_folio(), skipping zswap_store() and
workingset_eviction().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 4f0a0afe534d3..4096abafaf2ac 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1062,6 +1062,122 @@ struct zswap_shrink_ctl {
[ ... ]
> +void *zswap_get_and_clear_writeback_shadow(struct folio *folio)
> +{
> +	swp_entry_t swp =3D folio->swap;
> +	unsigned long nr_pages =3D folio_nr_pages(folio);
> +	pgoff_t offset =3D swp_offset(swp);
> +	void *shadow =3D NULL;
> +	unsigned long i;
> +
> +	if (zswap_never_enabled())
> +		return NULL;
> +
> +	for (i =3D 0; i < nr_pages; i++) {
> +		swp_entry_t e =3D swp_entry(swp_type(swp), offset + i);
> +		struct xarray *tree =3D swap_zswap_tree(e);
> +		void *parked =3D xa_load(tree, offset + i);
> +
> +		if (!xa_is_value(parked))
> +			continue;
> +		xa_erase(tree, offset + i);
> +		if (parked !=3D ZSWAP_WRITEBACK_NO_SHADOW)
> +			shadow =3D parked;
> +	}
> +
> +	return shadow;
> +}

[Severity: Medium]
Can this break (or walk with an XA_STATE) when !xa_is_value(parked), as
zswap_is_writeback_folio() does?

__swap_cache_do_del_folio() calls zswap_get_and_clear_writeback_shadow()
on every swap-cache deletion while holding ci->lock (with IRQs disabled
from __remove_mapping()).  For a normal large folio whose zswap slots hold
zswap_entry pointers or NULL, using continue instead of break performs up
to 512 separate xa_load() walks under ci->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201175729.7900=
28-1-alex@ghiti.fr?part=3D3

