Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A1C3606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDyRLk5E
Received: by kanga.kvack.org (Postfix)
	id 71D416B05B6; Tue, 15 Dec 2026 08:16:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A7946B05B7; Tue, 15 Dec 2026 08:16:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 596626B05B8; Tue, 15 Dec 2026 08:16:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DE88F6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:16:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 685D7A03AE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:37 +0000 (UTC)
X-FDA: 85546266834.27.525E2E6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9D8ED10001E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VDyRLk5E;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340595;
	b=i0YsHRj7o8suSGcUH5tkT0BVidmnasXfSC8ck+IELqxGIzedIyUKpcBpR7qA+SDdRVQSeX
	7izrkGPUdMFzR6TYhUgwbVF3Xwv3n4mcU1ucsDsQBKjoy6JADPJ4+NlKY7Vbkarg6/aQij
	gviAUH6jLJLnQ1NtYfu1bmxTk59iL10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340595;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z71nMC55Is0yjsdbbnw4qj3w+3bX8J/mjUfBTarnzWE=;
	b=H3VhyL2HbkArfZ2wMq0QG+35qHXM1W6eBZM2nhYSmrKpA+opONvQj92CPqoPCnycfxco6m
	gjfF+HD1tjEgLk2MDy3SlY4h2W4Qh3mWK8QYfLJMVStRykBcvlq/Axt4WjeQ9gKU4WfZgD
	tFthNgPnlV67kvMu6OE20la9tCTZ3xY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VDyRLk5E;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEC504057A;
	Tue, 15 Dec 2026 13:16:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BA71F00936;
	Tue, 15 Dec 2026 13:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340594;
	bh=Z71nMC55Is0yjsdbbnw4qj3w+3bX8J/mjUfBTarnzWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VDyRLk5EkgD4E22vku6ug/SdxurmvJGDjqpK0TwvST+zhDK9MqRAfb227iaipoJQG
	 21qa1FUJXJujz+bBI6T25bsLd6f9Q/7wl7xLKc+QNqUmRbD1LJpBDeze8Nxt4zzLZe
	 n5Zp2EQiPj4KjS5wZP3Sb1DU7a8azKGqLxal5b1xxuUEZ1pe9Ytsk9ovgf+4BC161s
	 ZN1Q9CDrbi8Mlh8jzITSg34WXYnuTg0w2DYdlc9pbSrm6TlIvLpMhUCzJ1EVLmoKoD
	 Epl0gTOi/tkbqe20jFR4ZRITMBwT7zr9Sw9eJAMYTotudiVXjkq2xCWul+2ux/bZa7
	 unkRYvsy0Rxdg==
Message-ID: <sashiko-outbox-270653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] mm: page_alloc: Add a "lazy" flag and use it to
 skip page migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Scally" <dan.scally@ideasonboard.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, hughd@google.com, kieran.bingham@ideasonboard.com
In-Reply-To: <20261214-lazy-cma-allocation-v2-1-699b2f27708e@ideasonboard.com>
References: <20261214-lazy-cma-allocation-v2-0-699b2f27708e@ideasonboard.com>
 <20261214-lazy-cma-allocation-v2-1-699b2f27708e@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:16:33 +0000
X-Stat-Signature: ah6pqbch14wyio7g5xbjqikgg71xgaf1
X-Rspam-User:
X-Rspamd-Queue-Id: 9D8ED10001E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797340595-649782
X-HE-Meta: U2FsdGVkX1/vcWEZLFu1k0+j+oWrl2Se4mld4hXYrDzAHedIvpY9QZ5xKxuCmwCJTPg5fcN5E2SNlgF7foivLCqSgH/WM75VxJrMgcK3PDTJMpQI8r1xT/P1abw+qnX0H3+1W5uLwWo/l12AunLirBBMP9tF+ZJlZB6BlZa3sTB1TJ/6Az2GZGGNLxqlAg/vWXS1vo38FfR8mLMBSzjPUs+g4gzDdZLOB/fOT3i6X0/U3xrnnnCpHdVbwbzjVIgMu5pyLl/6jp6ZeJ+7FIleeW1IfAy1VqZ86shYDKXfiD0/FiR6kgg/m5Ph9EZQWbXDPcUQafH6aI5Cd5kgt4jwNGffQUkT3Vb74GTUzMaHFlL/juGDXBFacbwHXZiXM1EVlW82K1ZtQN0UxIsFKnneXWXje/frgZuGMyo+8R1A9aLESxhds53iS1vFAW+pQrLlqrKSMZylo2RrFgQPOtaEr/p7CQGa0fMeary22ddU/xpXPxQabAheTZwDwX7BlIVS5CX7kdyhr3rPPcXhp1LXRupw3SAWoTblVtHeKoBdD/aWA+MMpYqN05R8QMFR/H0c+85lupUP+EGS8kjh43R4FcsVOC3sZRif81peIZWv/qWUA0d/MqiVF46k+DG0SkZIEWBA+4wYEdqbFCFW5lt0N1M1NI33tYxXq4aLtVjRoeRvr5JoUkHbXEGNwXVVjfPTrz42yFeZ2aQIWvGRJYD6gfuMBzrl78s4n5+YfjkmP2ezk40pdatHQPdIoCQeJ+sx12h0CaAZMHOIMqyrQ2CdyczR84j0WPS64oGnyQ2N2wXOO4fr3i5LVPYdv9dEPBM/+tN+Azl0oT1M5FFzu079BsZIpl8rkNBFn5bCHXWRWCoYb3Yw4oBJWllDVxZg5EryPx79W77Entu0MW9F4jgXWMzv8WuEOoZ/OWLIvRjnvd0rT1x2+PLGrvOetyK+5eDL/1+XFKMHangyl9jQWXf
 Y7Vt59H1
 tIGrBYGNnOsWkfv1BiqgXSGZ+9ZXEQq61/Xs/HcyDFKHY6cp1fLPFyJUgPAwB/P00wa8/MRw3vu/NtrQqN1oZKIptTUbDNUCvDzUMelje6hiBi7iiTDVfHzypqgIrEtdhZf0JqgKflwEhqhr5E8BvQ/cPDYWG8DTpfQeNpgd9KMIIvNGylkp9wX5SZTmdu7oKRq2xxJyFjJa25m76LsizTZZyiiWkZsw3U1aroAxrW1x7DweMmenVqh8Zf0ciGqUlL1eiwedZrQRfNwmh13PS0HKxxetR9+vI5JmpjUPNjZf4dxx8GpOZ/ijpamfjr/Wk77vP7tcSvOszCUQCVFyi3T1awpWYo1llqY62rAeYyOjajv6/ITH71w65w8O4Kw4iEs+2EYMY0Sx7+9YnB8TFIe9P3pYdrSO7KBbGDYlC3beE3zymPPbuhbffqeVieEe9jvfPUrNwnJftWM8he4y6jnt0nfv0DScA2e7bwky9T2/+QHAOQUMyVthNvMOlhW8YalpmPP6DExNLL7sGn4zEfSPSPYIcqHuPfkXe21+W4PzhwTp5spEce37nLojQdyQDk2g6R0uuIIYB58gRcA33oaO0v+aqI8T4hlXXi9FjMSMUAAtIs7oZobsghmprghc8KA3R6cu/sZk/LjdOCH0esbrwUo2+dt1olVaNe9QTG6jd/J4uXliqxlYlCrpa9dVBkmHxjO7zuOkvavWz2VOIOHXYT2J+7FA1nLre64YalYWkyUsHI/GIZheE/JXbC9FdYhJ2uDO5WQO96pb2XWGqSxHLoUtcc3vJ8NWnOKK3+lAf9ia1CzvN8uPD5MTNSHtf6CIqmCmvkhgr18hxoV4UveeR4nxfY1OjVJfyc535DK9tkmU8411uNlR2/wS/mODfQEBz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: ACR_FLAGS_LAZY still drains all PCPs and isolates blocks
  on busy misses
--

commit 81b79a6e74a503d8fad970c24d4d3b00f9225b6c
Author: Daniel Scally <dan.scally@ideasonboard.com>

mm: page_alloc: Add a "lazy" flag and use it to skip page migration

This commit adds the ACR_FLAGS_LAZY flag and skips
__alloc_contig_migrate_range() and replace_free_hugepage_folios() in
alloc_contig_frozen_range_noprof() when it is set.

> diff --git a/include/linux/gfp.h b/include/linux/gfp.h
> index 63a7654c725fc..b0d53ad7885ec 100644
> --- a/include/linux/gfp.h
> +++ b/include/linux/gfp.h
> @@ -386,6 +386,7 @@ extern gfp_t vma_thp_gfp_mask(struct vm_area_struct *=
vma);
>  typedef unsigned int __bitwise acr_flags_t;
>  #define ACR_FLAGS_NONE ((__force acr_flags_t)0) // ordinary allocation r=
equest
>  #define ACR_FLAGS_CMA ((__force acr_flags_t)BIT(0)) // allocate for CMA
> +#define ACR_FLAGS_LAZY ((__force acr_flags_t)BIT(1)) // take the lazy pa=
th
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..f62480b0faaa9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -7407,30 +7407,32 @@ int alloc_contig_frozen_range_noprof(unsigned lon=
g start, unsigned long end,
> =20
>  	drain_all_pages(cc.zone);
> =20
> -	/*
> -	 * In case of -EBUSY, we'd like to know which page causes problem.
> -	 * So, just fall through. test_pages_isolated() has a tracepoint
> -	 * which will report the busy page.
> -	 *
> -	 * It is possible that busy pages could become available before
> -	 * the call to test_pages_isolated, and the range will actually be
> -	 * allocated.  So, if we fall through be sure to clear ret so that
> -	 * -EBUSY is not accidentally used or returned to caller.
> -	 */
> -	ret =3D __alloc_contig_migrate_range(&cc, start, end);
> -	if (ret && ret !=3D -EBUSY)
> -		goto done;
> -
> -	/*
> -	 * When in-use hugetlb pages are migrated, they may simply be released
> -	 * back into the free hugepage pool instead of being returned to the
> -	 * buddy system.  After the migration of in-use huge pages is completed,
> -	 * we will invoke replace_free_hugepage_folios() to ensure that these
> -	 * hugepages are properly released to the buddy system.
> -	 */
> -	ret =3D replace_free_hugepage_folios(start, end);
> -	if (ret)
> -		goto done;
> +	if (!(alloc_flags & ACR_FLAGS_LAZY)) {
> +		/*
> +		 * In case of -EBUSY, we'd like to know which page causes problem.
> +		 * So, just fall through. test_pages_isolated() has a tracepoint
> +		 * which will report the busy page.
> +		 *
> +		 * It is possible that busy pages could become available before
> +		 * the call to test_pages_isolated, and the range will actually
> +		 * be allocated.  So, if we fall through be sure to clear ret so
> +		 * that -EBUSY is not accidentally used or returned to caller.
> +		 */
> +		ret =3D __alloc_contig_migrate_range(&cc, start, end);
> +		if (ret && ret !=3D -EBUSY)
> +			goto done;
> +		/*
> +		 * When in-use hugetlb pages are migrated, they may simply be
> +		 * released back into the free hugepage pool instead of being
> +		 * returned to the buddy system.  After the migration of in-use
> +		 * huge pages is completed, we will invoke
> +		 * replace_free_hugepage_folios() to ensure that these hugepages
> +		 * are properly released to the buddy system.
> +		 */
> +		ret =3D replace_free_hugepage_folios(start, end);
> +		if (ret)
> +			goto done;
> +	}

[Severity: Medium]
Does skipping only __alloc_contig_migrate_range() and
replace_free_hugepage_folios() defeat the fast-failure goal of
ACR_FLAGS_LAZY on busy ranges?

Before checking whether pages in the range are free,
alloc_contig_frozen_range_noprof() still calls start_isolate_page_range()
and undo_isolate_page_range(), taking zone->lock with IRQs disabled to
move buddy pages in and out of MIGRATE_ISOLATE.

It also calls drain_all_pages(), which blocks on pcpu_drain_mutex and
drains every online CPU's PCP caches for the zone, and
test_pages_isolated(), which flushes free_hpage_work via
wait_for_freed_hugetlb_folios() and fires trace_test_pages_isolated().

On a busy range, a caller that retries without ACR_FLAGS_LAZY pays twice
for this zone-wide work.  A caller scanning multiple busy candidate ranges
in a populated CMA pool repeats the isolation, all-CPU PCP drains, and
hugetlb flushes on every failed probe before falling back to migration.

Checking whether the isolated range is already free before calling
__alloc_contig_migrate_range() would avoid tearing down isolation on a
single-range retry, while multi-range callers would need busy ranges
rejected before pageblock isolation and PCP draining.

Separately, ACR_FLAGS_LAZY only says "take the lazy path" and its retry
contract is undocumented on alloc_contig_frozen_range() and
alloc_contig_range().

The inline comments in alloc_contig_frozen_range_noprof() also still state
that migration ran and all pages in [start, end) are free, which is no
longer true when ACR_FLAGS_LAZY is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lazy-cma-a=
llocation-v2-0-699b2f27708e@ideasonboard.com?part=3D1

