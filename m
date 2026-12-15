Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64735606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS4tpJbw
Received: by kanga.kvack.org (Postfix)
	id A51C76B05B7; Tue, 15 Dec 2026 08:16:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B4016B05B8; Tue, 15 Dec 2026 08:16:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87D016B05B9; Tue, 15 Dec 2026 08:16:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5EB046B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:16:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 587F8C06F7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:38 +0000 (UTC)
X-FDA: 85546266876.06.EEA4064
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9558F1C001E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JS4tpJbw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340596;
	b=L8Im7MKJ6R+564jyxEupnxkDmjSE9gibNkyhMf6Nr0q3Wgpt5AVcKU9fs443ugUorpkCJc
	hiZr/m6MhOedLuc8epFryEDigtIc6xhFqTkMr5lN8yLv3SAe/wUT1X+ogSe+SCDeOfBen7
	yhalKNTMuF4eKDQ2eYN/ct+qvw3iDdQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340596;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H1YV+rJlOEmWNN7QWlfqofUFyVPYdRe2xeA+vgK2hL8=;
	b=kKNqkNuL836/FxiaT3GEYxKWRfn5T9BoRqt8Cj3erMhcO5uDOf2hd5OEH5G/jyXIF3Du0Y
	uk1p43R0NTt6V7Tg1UH3Q0tFvXktC69sLDDbVNBJ9LBRWqZyHak8dCoizQolRwJ2+iYvgy
	Rp92tRr0Pfj/WkvdN3NXuA2A9lUvH9w=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JS4tpJbw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D709843EF5;
	Tue, 15 Dec 2026 13:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303381F00936;
	Tue, 15 Dec 2026 13:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340595;
	bh=H1YV+rJlOEmWNN7QWlfqofUFyVPYdRe2xeA+vgK2hL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JS4tpJbwLkqYC20JaLBFuPHdSQ1YSVsX0X5YaPs533mb76L+vbivIBEZmUxuSU+ij
	 pNNqMWo7700j5R0a3vIaFMZzygE5A9ealBkxkxnoGfOt5/wC3VKmxMwrMAhpnQcEmv
	 vWGcHUt/XibPFxk0H5ahTuYFTjTVyKgYPEkcdv5pPhovw+UIHvJXpSeYadSFNZOE3H
	 LDnh0uOugLYkb1m6MXFdEQKZw5u1gs/yvlOfGcRarOGCoLTbyDnvFq/JyfuZTP1J0G
	 XyV4QPQYEP8pKsTwVBcCrCeIl2mSE0G6NDnYu++dW1cjnrbC91CUF0ReGRNlnKgIWz
	 QafXKZslMmVOA==
Message-ID: <sashiko-outbox-270654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mm: cma: Pass ACR_FLAGS_LAZY to
 alloc_contig_frozen_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Scally" <dan.scally@ideasonboard.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com
In-Reply-To: <20261214-lazy-cma-allocation-v2-2-699b2f27708e@ideasonboard.com>
References: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
 <20261214-lazy-cma-allocation-v2-2-699b2f27708e@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:16:34 +0000
X-Stat-Signature: 3q3p6pmg7yoajedkos53kity13pra41t
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9558F1C001E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797340596-341287
X-HE-Meta: U2FsdGVkX19nM5iKT6z0ILr8678MlmsG0xoLNFfYUYER1yFbBnspydR6NDS7SAi6SYkBElaVgtmxjU87jQbLMxkSRZZ+JV8ecXAzlQepeXCLCkY4X1FO01KqWhmSqr829A5t6BXx27RUuSluA/xBMGwN2nL55V+SjnkaV1eSkbyFrpJy16pz2JlE3Ry10yNKaN7rUKHi7JmetSlcKpH/0Unf4+rk8BmDZREPJNS82bqMOJ1o92XeaTfzukMWlrWTCFnVC9dmrTzkb7Ve4hyI51SUExfAGueAvXBu5cf9BRAhKXaCsAr4PR3eSDEwQjfGJgL3pLVRRS6XmAh+zC8stpPVftLDRD5T30i7COiqLUZU2qmi7AW8O0brdpfQ+fqaqy5fu82ZT9hAMeUxuNjG/eBA1232l+7hXBvHjzxM04JvEA7DkMvbNgc4kJSFSJ5I7SXDk3dwkfq3u/OE3UE0Mxdx/iCPWKvkr+gI4n5+fA5QAEV6GX1IPRT2hz2ZcVxyKfDw6irfY+0QUXBRTf0YQ/fDxA7lq9JWgGsb0q7/Ng/uqAOnYAU0cD2kid/YJkJQsBtSzdlXS+zNb+roi/gNxd0QhxrFlsD9ogxWaXjZV7F2m/N/7N2IsWNbdQiJaZwMHvOFAXKEZKXmYmEMhRlaWdNGah38cZioBrQ3gqOKMY0vpbc+S/xxFIwcJQbnwSwyfMRoP05dkVIqjQV1BrAPZpRUdna3cU6gJVhpmR+hAzGHQgY5gOBsb3mZc7KssEqUlOIuGUQD9OxY2Ms5S4sf6O8mav6v0rAouJE1wpSA6RL6fnKNx63N7eolUdBpDaVfwwjpFY6k0DdmBmpOKZMhVJTVsdiDqhrsGWJ1XOqjOkZaLrPzzNTlGb6CRg4e4bRCbvmCHP+d6Ez6mWRbRud6AVXq7sEWIiWkZhnNTjxyOJg+7u+CZn/KvEbJ7h8iD73FqmWgcN87BZO/05luqvA
 wM+2+66c
 Ok2dDN2EG5/kEaH69x9W3XGApw3ru2PyWorbnConm3hDLr3i1G6cLXUUfa5Pau36mchsADBVCjn1B7XMoEsIHcfNTOtBGAkdYEoNpw7a0nKAf18zN8+7hcXKoSjDEXvseGK9PQ87382hGcR+uSLfshaZG4xEIG+eglhKMSqLHazJe/ZXtK75gpBG0dV8UveEybk+CwH0hi0477aQ7aaEHMiLreeXFqPfZy0AKiStA/JmKF/2KRSOYpDIvwGeIwSF/rek3LiTAsOKcPj7tbavJStvL+2pMIGUHfu6STUH9n1XCMF+M3oYZKCGI3cAiqBE8oC/phGNm7VDf7n3qOIcqOlsYb7/6kMrCkctAR2quA4mMMGt9WcSkCs8jWx14u4XnG1khCzD24vRWEk13IxL4YL4mnOImxlvM8MQFMGa4NwVxH2v/8k9A8iAxtVihi20u6PpuwfjxjQ7+w3U78PwIJAs/JZs+sWpmUNdQD+K8wQOJpVeZcILkJOegJkP/S7Ash8+6blbZgEbRIIJ9/+bPTvSDZV2oZmomJsDdMLsSQnNhZONWXv+qwNIFd5sHFlEv69IlN6RW0aUM8d/WJlk9QPycQWcKKuqmIqB7wZAxSS6JfTQToBeGmA5CWYAYKDDtJ1Z34TXcG8haUixRCV/f6goBVrZkLSJGGDfgT0jq+XKr5zX+FIiM4h0hZlFRZ52zD/Qt6N5lsLQ5/0/ZJl3ohkbM33BMHbK57UOCzWZzDz/1Q6+DOT44/7hL7/rhF0OmkuDQYXCONZpwaAdPYwZrBZM4VN6dpp/ute8swaWinSBKW1pyZOmJI0G8kh6gBw8ITpTrWlERxSVtn87/fkuTSGJyXEjnHAJ1DbhF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mm: cma: lazy pass in cma_range_alloc() thrashes isolation and
  PCP drains
- [Medium] mm: cma: lazy pass in cma_range_alloc() breaks packing and
  fragments CMA
- [Medium] mm: cma: per-range fallback in cma_range_alloc() migrates
  before later ranges
- [Medium] mm: cma: lazy pass in cma_range_alloc() ignores
  fatal_signal_pending()
- [Medium] mm: cma: lazy-pass bitmap reservations cause spurious
  concurrent failures
- [Low] mm: cma: cma_range_alloc() retries pass 2 after bitmap or
  capacity early exits
- [Low] mm: cma: __cma_range_alloc() emits cma_alloc_busy_retry on
  lazy-pass skips
--

commit fd604ff19dc47b50d68a3c41d5b9cb3ee1d6f599
Author: Daniel Scally <dan.scally@ideasonboard.com>

mm: cma: Pass ACR_FLAGS_LAZY to alloc_contig_frozen_range()

This commit splits cma_range_alloc() into a two-pass loop over
__cma_range_alloc(), first trying alloc_contig_frozen_range() with
ACR_FLAGS_LAZY and falling back to a second pass without the flag on
-EBUSY.

> diff --git a/mm/cma.c b/mm/cma.c
> index de35cfc023404..596ae03d05e02 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c

[ ... ]

> @@ -771,7 +772,7 @@ static int cma_range_alloc(struct cma *cma, struct cm=
a_memrange *cmr,
>  		spin_unlock_irq(&cma->lock);
> =20
>  		mutex_lock(&cma->alloc_mutex);
> -		ret =3D alloc_contig_frozen_range(pfn, pfn + count, ACR_FLAGS_CMA, gfp=
);
> +		ret =3D alloc_contig_frozen_range(pfn, pfn + count, alloc_flags, gfp);
>  		mutex_unlock(&cma->alloc_mutex);
>  		if (!ret)
>  			break;

[Severity: Low]
Will __cma_range_alloc() now emit spurious trace_cma_alloc_busy_retry()
events and pr_debug() messages on every lazy-pass skip?

Previously these only fired after migration failed on a candidate range.
Because TRACE_EVENT(cma_alloc_busy_retry) has no flag indicating a lazy
pass, tracing tools cannot tell expected lazy skips on movable pages apart
from real post-migration contention or pinned-page failures.

[Severity: Medium]
Can a fatally signaled task now scan the entire CMA range before exiting
with -EINTR?

Previously every candidate entered __alloc_contig_migrate_range(), which
checks fatal_signal_pending(current) and returns -EINTR so the loop breaks
at "if (ret !=3D -EBUSY)".  With ACR_FLAGS_LAZY, migration is skipped, and
even if isolate_freepages_range() aborts on a fatal signal,
alloc_contig_frozen_range_noprof() converts that failure to -EBUSY.

A killed task will therefore loop through every remaining aligned slot in
Pass 1, repeating pageblock isolation and drain_all_pages(), before Pass 2
finally returns -EINTR.  Checking fatal_signal_pending(current) in
__cma_range_alloc() or alloc_contig_frozen_range_noprof() would preserve
prompt termination.

[ ... ]

> +static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
> +			   unsigned long count, unsigned int align,
> +			   struct page **pagep, gfp_t gfp)
> +{
> +	int ret;
> +
> +	ret =3D __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
> +				ACR_FLAGS_CMA | ACR_FLAGS_LAZY);

[Severity: High]
Won't running a full-range ACR_FLAGS_LAZY scan severely amplify latency
and thrash per-CPU page lists on busy CMA pools?

alloc_contig_frozen_range_noprof() only checks ACR_FLAGS_LAZY after
start_isolate_page_range() and drain_all_pages(cc.zone), and still runs
test_pages_isolated() (which flushes free_hpage_work and takes zone->lock)
and undo_isolate_page_range().

When scattered movable pages leave no completely empty window,
__cma_range_alloc() advances by mask + 1 (down to 1 page for small
allocations, or capped at CONFIG_CMA_ALIGNMENT for large ones, overlapping
the same busy pages).  A single allocation can then trigger thousands of
isolation/unisolation cycles and all-CPU PCP drains under cma->alloc_mutex
and global pcpu_drain_mutex before still falling back to Pass 2.

[Severity: Medium]
Does the lazy pass break lowest-PFN packing and fragment the CMA range?

Previously cma_range_alloc() migrated movable pages out of the lowest
aligned slot, keeping long-lived non-movable CMA allocations packed at the
start of the range.  With ACR_FLAGS_LAZY skipping migration, any movable
page in lower slots returns -EBUSY and pushes small CMA allocations into
empty gaps at higher offsets.

Because those allocations stay non-movable in cmr->bitmap until
cma_release(), later large contiguous cma_alloc() calls can fail with
-EBUSY despite ample free CMA memory.

Checking whether the isolated range is already free before calling
__alloc_contig_migrate_range() (or deferring lru_cache_disable() until an
in-use page is found) would avoid the penalty in a single pass.

[Severity: Medium]
Can speculative bitmap reservations during Pass 1 cause concurrent large
CMA allocations to fail spuriously?

In a 64 MiB CMA range occupied by movable pages, a small 4 MiB allocator
sweeping Pass 1 temporarily marks a mid-range slot under cma->lock and
sleeps in alloc_contig_frozen_range().  A concurrent 36 MiB caller only
takes cma->lock to scan cmr->bitmap without waiting on cma->alloc_mutex:

CPU0 (4 MiB alloc)                  CPU1 (36 MiB alloc)
__cma_range_alloc(LAZY)
  ... fails lower slots ...
  spin_lock_irq(&cma->lock)
  bitmap_set(28..32 MiB)
  spin_unlock_irq(&cma->lock)
  mutex_lock(&cma->alloc_mutex)
  alloc_contig_frozen_range(LAZY)
    drain_all_pages() ... sleeps
                                    __cma_range_alloc(LAZY)
                                      spin_lock_irq(&cma->lock)
                                      bitmap_find_next_zero_area_off()
                                        /* split into 28 & 32 MiB */
                                      spin_unlock_irq(&cma->lock)
                                      return -EBUSY
                                    __cma_range_alloc(ACR_FLAGS_CMA)
                                      spin_lock_irq(&cma->lock)
                                      bitmap_find_next_zero_area_off()
                                        /* still split */
                                      spin_unlock_irq(&cma->lock)
                                      return -EBUSY  <-- spurious NULL

CPU1 fails both passes and returns NULL even though no pages are pinned
and 60 MiB of contiguous migratable space remains once CPU0's Pass 2
allocates at offset 0.

> +	if (ret =3D=3D -EBUSY)
> +		ret =3D __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
> +					ACR_FLAGS_CMA);
> +
> +	return ret;
> +}

[Severity: Medium]
Should the two-pass retry live in __cma_alloc_frozen() instead of
cma_range_alloc() for multi-range CMA areas?

__cma_alloc_frozen() loops over cma->nranges and stops at the first
successful range.  On multi-range pools such as hugetlb_cma_reserve(),
movable pages in ranges[0] cause cma_range_alloc() to escalate immediately
to migration on ranges[0] before trying ACR_FLAGS_LAZY on later ranges
that may already have free contiguous blocks.

Running the lazy pass across all ranges first, like
alloc_contig_frozen_pages_noprof() does across zones, would avoid
unnecessary migration.

[Severity: Low]
Does this unconditionally run Pass 2 even when Pass 1 never called
alloc_contig_frozen_range()?

__cma_range_alloc() initializes ret to -EBUSY and returns it on early
exits (such as bitmap_count > bitmap_maxno, count > cma->available_count,
no aligned free slot in cmr->bitmap, or !page_range_contiguous()).
Clearing ACR_FLAGS_LAZY cannot fix any of those, so Pass 2 redundantly
retakes cma->lock and rescans cmr->bitmap.

Tracking whether alloc_contig_frozen_range() actually returned -EBUSY
would avoid the redundant pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lazy-cma-a=
llocation-v2-0-699b2f27708e@ideasonboard.com?part=3D2

