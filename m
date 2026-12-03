Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39A22606A337
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=StlXgleh
Received: by kanga.kvack.org (Postfix)
	id 457986B05CF; Thu,  3 Dec 2026 10:14:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 407F96B05D0; Thu,  3 Dec 2026 10:14:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31E016B05D1; Thu,  3 Dec 2026 10:14:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 12B2A6B05CF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9C839140785
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:28 +0000 (UTC)
X-FDA: 85503018216.11.52ED454
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id F1CDFC000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=StlXgleh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310867;
	b=AoDRNymnb76EezzhKOx84TLHpV+co5p+zb5QTz30tTrRP3mBKrZyRCuSuoHM+HCl4nanZp
	0bqQjTHnd9KfLFA5EQsMgov56Yv2c3ev7CLS6Ha9qrXZOh4tILxO5T0fpiPxwxhZYkM4y3
	P+GuY237ENl507Ku2e47TtGeuF/aq0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310867;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+HV+No0BG6L1BbSZRlzZkGOAKBm7UJJfOtSphsy6LbE=;
	b=oJUf1Z+K1ulZY7kQGvtTBYokuNXMrYXAbXHt31oCxmyk5sknihQZ/E5CrDhVZN7e6d+yHf
	A7c7Vt3vIT6KLACz8R87lKL2REeSAw/VcyWWtqmN4+m3pDp9cRHHupZ30hx6GNWb/aPczN
	u5VBbI9exTBh2gw5A2BN3C5rPV9GzIE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=StlXgleh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69654611F5;
	Thu,  3 Dec 2026 15:14:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2651F00898;
	Thu,  3 Dec 2026 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310866;
	bh=+HV+No0BG6L1BbSZRlzZkGOAKBm7UJJfOtSphsy6LbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=StlXglehaSFKjiIO530pdAcTKXnYwpp5OedJkKY3yFNSs9BIxmBPkul4uBiQCZnDQ
	 kBnr3vTPChuzg/ZCc28vjXWqEFtZgSFdNVr3l55Gij567tEJMlJyGm2oVhpG5hY//i
	 Aome4d85gz07daAcF6m2weegnzmMOG/BhMnnVwGcYcjqxFV9E+T6Pvw/Q1ZofWfEIQ
	 qchp/40lcCL26Qme7sSC+Cp7/lpz5DSSL79PjDV9MaBRpM1gJ1yR5qyGLoYoZWRWeO
	 EPliIAWg++sodULzmMMILW992KXfpGcqbSbn+QfEAHeNZ34qDzmb+4Ccmio++Uee/E
	 JUXh1M94WGRHA==
Message-ID: <sashiko-outbox-248086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm: cma: Pass ACR_FLAGS_LAZY to
 alloc_contig_frozen_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Scally" <dan.scally@ideasonboard.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com
In-Reply-To: <20261202-lazy-cma-allocation-v1-2-af432f823fbd@ideasonboard.com>
References: <20261202-lazy-cma-allocation-v1-0-af432f823fbd@ideasonboard.com>
 <20261202-lazy-cma-allocation-v1-2-af432f823fbd@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:14:25 +0000
X-Stat-Signature: kfudgx5dp6ppigm7td35zn6z7tn77ii6
X-Rspamd-Queue-Id: F1CDFC000D
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796310866-518942
X-HE-Meta: U2FsdGVkX1/qYTGTBerqcGgz6GkzOC8DqyWmYNkmBK3EZLixea5ZQMjynwjbtXIh4RhOf4CpBusIuxtnwpYkQ62RtCQGrIRWxH1qv2YDMk2+4BX4dxlJyCyEp+axdmrWYEbcmYMH5+CngG2AgGfjjGSG0pMLqnr/oqsSBRBatLqE241kDMqA1XZx6rZcVMyF+3jPCxil2if/cy+0JmhM5wIjtKYuf+FbiwqQ6Zedm/JJ+iuQQom65d/Tzi4mG6MnwM+Z8f5/ywYyA1nNUZRiOfLq5oJR0zSwGkGTe+5AFnjQe/HGyFEw/pfKI7lTcgCUHmeJkJRNGR7dowSSxZY0VFA5PP6xKvmhbn1PlwoXtWpB+a1zRi/OQKZO8Ol/d6j/EXxkSXoZzIJIKVr/yNket830w7YH4xS7p7i6/TtVFfy5aHUf03AngmU5xAC494NzgcP/6CQDNZVJvt9fq8sQONVmWwHgE8/aw0hBZRQW0ygtqYK+2emG3qnU6ibYDMfG30VIWmQBd7YyKGvo6Xfv2F5THDYhKMvzpoOwYqufnbbuqE5/Q5UlgYkAxzYlSDhw1ugWC11Rzvk3Hh/xf2oIhHXBEYeO3IkZrfephtbSgx7WCBZ8lXonXMJhMhb2KEoSjUWl6eZNlWObRE92UD9fDQzCfmL96ApATpnFyvRdtjURiwbw6nUY9DRPNT3e9VfzKwMLCMW3Js/ktrCK8jyKCaHWu4tqygMbXv8GbnrXoH69C+u2moi4cOtWHtYwzh2ByiHgVGd0LvJ5fYYLRZEnkJVsY5z1NvGqz9C1rlwvbwEidlw0qmnG10F0F1eYKcZ9+/eOfr08hwHKznA474yCLEoFUpywMyYKjmhw9KTAcol53ms6nEVyKwUyO8nS5FISOV8tMdO5YR8cwhKEogPPdyqLbYjG5db4c1RFXGbLjuoaRry4mZTUYxCsrdhBVTRfhmBDAIHkqJggWa2l/tn
 NZ9VbgBN
 AYthc1ZRfyOMtQm8xUoFPHxgZl9q19edVTmcLIO8t2WjpSCNFpUN/D3o+tMqMKccs4mqCpSpT1YHKsL74gMy1Rn6F8TFn/4pkCdM0I6Ayo1bZSTTnldEhxdoDyWh90JWLMaTfNOWdoNtTtwOmJhsZwVPDdKePfGKUerEQAmuOLSTIS9feQjSC6jmC9OSofiTD3uMHndDG8/EAtCVA2XzIxTFKcKO717TWwKqYG0oSj4sV6MfnBWsoLHwzfLOiGnzW/OLzyaGtsZ41efxO1RgB+cOQkgqq9g8jTBg6QNrTn+3MGGVE0UygE13auepqQLCE0C0cc+/4Bl0clb2HyQ+eq/bydZf8E8jS13EZ0wu53Wu6GqdnESscOSCjMlSnsuJi/tzWjXM5wAflFyahn2PhTRIM6twTB40r699TBzJYS+sqQLgs3Rd3sVFHUlURgjfpRODf4QiT5iCsbkwz0rgMKulqTGOdaO7quMGPtvK0tQ0rXL++dur0TUW12WY6f40ittFpfN/zdc+oeDeOBlFr2vAMRFcuRj54b3HtAOi0W3FgxqPdy2lUOIIK+xDjPnv3lx7qqz8TORHI7kDPrF9M4h+I4CL2Kol6iwBw25BDGccAZvJ/5jv2T4WTOTBslZ8zUPeXGiaDvt8E/hLH2adX8J7vW2oppeoATMwaMjPWc/G5n64RA4z0QzMl9yrVukqA9Al0S1STUKOEloSYlIunMZOsrZQxlrkmhWLYWxN9OrCMswNgjn38xO8KFbzLGUXhbd84F3TwelKDLPE0srAO0PInIKF+DNrVR4tSNEqSBIYlNHr19egXdKV5TZRnoD1rdFiyJ/1mfqaKJ4ykL9hFROwSyhICEc0LaYo1sBaflqV1mxmQRyNJX8h39Kqg3gO1zlO4muIbUsAYh8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: cma: migration thrashing in cma_range_alloc() on
  ACR_FLAGS_LAZY pass
--

commit bff27908fdd0da13045bbc4d2d80382f106a9a63
Author: Daniel Scally <dan.scally@ideasonboard.com>

mm: cma: Pass ACR_FLAGS_LAZY to alloc_contig_frozen_range()

This commit reworks cma_range_alloc() to attempt contiguous allocation acro=
ss
the CMA range with ACR_FLAGS_LAZY first, falling back to a second pass
without ACR_FLAGS_LAZY if the first pass returns -EBUSY.

> diff --git a/mm/cma.c b/mm/cma.c
> index 0c97aadcfea40..22a9c203cafb9 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c
> @@ -706,9 +706,10 @@ static void cma_debug_show_areas(struct cma *cma)
>  	spin_unlock_irq(&cma->lock);
>  }
> =20
> -static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
> -				unsigned long count, unsigned int align,
> -				struct page **pagep, gfp_t gfp)
> +static int __cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
> +			     unsigned long count, unsigned int align,
> +			     struct page **pagep, gfp_t gfp,
> +			     acr_flags_t alloc_flags)
>  {
>  	unsigned long bitmap_maxno, bitmap_no, bitmap_count;
>  	unsigned long start, pfn, mask, offset;
> @@ -766,7 +767,7 @@ static int cma_range_alloc(struct cma *cma, struct cm=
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
> @@ -786,6 +787,21 @@ static int cma_range_alloc(struct cma *cma, struct c=
ma_memrange *cmr,
>  	return ret;
>  }
> =20
> +static int cma_range_alloc(struct cma *cma, struct cma_memrange *cmr,
> +			   unsigned long count, unsigned int align,
> +			   struct page **pagep, gfp_t gfp)
> +{
> +	int ret;
> +
> +	ret =3D __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
> +				ACR_FLAGS_CMA | ACR_FLAGS_LAZY);
> +	if (ret =3D=3D -EBUSY)
> +		ret =3D __cma_range_alloc(cma, cmr, count, align, pagep, gfp,
> +					ACR_FLAGS_CMA);
> +
> +	return ret;
> +}

[Severity: High]
Can the ACR_FLAGS_LAZY pass thrash page migrations across the entire CMA
range instead of failing fast when movable pages sit in per-CPU LRU batches?

In __alloc_contig_migrate_range(), ACR_FLAGS_LAZY only skips
lru_cache_disable() while still running the full pageblock isolation,
reclaim, and 5-try synchronous migrate_pages() loop on every candidate wind=
ow
in cmr->bitmap:

mm/page_alloc.c:__alloc_contig_migrate_range() {
	...
	if (!(alloc_flags & ACR_FLAGS_LAZY))
		lru_cache_disable();

	while (pfn < end || !list_empty(&cc->migratepages)) {
	...
}

When a window contains a folio queued in a per-CPU LRU batch,
alloc_contig_frozen_range() still migrates all other LRU folios out of the
window (or retries migration 5 times if the batched folio is file-backed and
already has PG_lru set) before failing with -EBUSY. Because
lru_cache_disabled() is false during the lazy pass, migrate_folio_move() ->
folio_add_lru() and folio_putback_lru() also place newly migrated and
put-back folios into cpu_fbatches.lru_add without PG_lru set. If those
destination folios land in higher unisolated MIGRATE_CMA pageblocks, later
windows in the same lazy scan fail test_pages_isolated() on the folios it
just migrated, and when bitmap_count > mask + 1, advancing start by mask + 1
repeatedly re-isolates and migrates overlapping windows across the same
un-drained folio while holding cma->alloc_mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-lazy-cma-a=
llocation-v1-0-af432f823fbd@ideasonboard.com?part=3D2

