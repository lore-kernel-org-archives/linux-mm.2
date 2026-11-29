Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF227606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyaw8MuN
Received: by kanga.kvack.org (Postfix)
	id 0AD096B05B1; Sun, 29 Nov 2026 14:49:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05E046B05B2; Sun, 29 Nov 2026 14:49:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB6626B05B3; Sun, 29 Nov 2026 14:48:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7554F6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:48:59 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 05B49A85FE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:48:59 +0000 (UTC)
X-FDA: 85489194798.28.BE1A465
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 67FB11C0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:48:57 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fyaw8MuN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795981737;
	b=s2ElJyxWWLmd9mKbuUvdKK8UT5CWTnULHL6yiTQFqocyr42jOEAWpLL3SZS/NwdQprAEDc
	AICOE2xLDS6PQ5npD411RT7mL18SAb/33uz1iUym7OLw0f9QF1jby1KtLfyeh1Q1KPjPSQ
	UaoTS3+UDw5SPydwzQTprBiP5AscLI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795981737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R3Ve4QyxY+phXEH5iBcIBo/0RFaduPiV1250yCJyQis=;
	b=xDGC+Rq8WliRxHczodMoHKJpN6QggRnbaOvLOFbFfIa2U9JZTEKVS2EMpX8xURewY27hwQ
	ndATKeGd4WLsQJZ6fMIlVei2JmThDUvqBuVAsYmXUwhI28dyYsbCrRY34d2d6dPSGJGUph
	u5ueL/ATp1n2i36AqYusXKPHKAQTm6c=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fyaw8MuN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F41F460F04;
	Sun, 29 Nov 2026 19:48:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DEB1F00898;
	Sun, 29 Nov 2026 19:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981736;
	bh=R3Ve4QyxY+phXEH5iBcIBo/0RFaduPiV1250yCJyQis=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fyaw8MuNOq4gvgXe+8aYFs24BrZhsdNqEwPVeK0kW8OTOOECq7KUz55AFQmFBBIb8
	 OCRz8cUxHlk+kGNMD/G4ujxkYDPI4ZV9TM+9i564A0yGRaxIjycv2B4w06A4zb/kyW
	 7YlXaqMNF4FEsU6bkqI8NLmoRXRuRD8wLG7ZDwpsI0RMmwUAV9jIbnFIwxSyPx6uFF
	 MPlL+BiA3CZFco84XKS7Mx9/u12UArmFDHV3twtlHEB1SWyCp8cFRccl5HSgykugBB
	 aEQ/h5/yhRdPcgL8ADcoNojS6WvKEe8uoCUZWXRTy9ijCwWUf7dsl4Uo2rZk2f45Hi
	 hWI9awYbqj+kw==
Date: Sun, 29 Nov 2026 21:48:50 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	David Hildenbrand <david@kernel.org>
Subject: Re: [PATCH 1/2] kho: count bootmem in zoneinfo's cma after a KHO
 kexec
Message-ID: <awyBomQWXCtCdY5O@kernel.org>
References: <cover.1795928397.git.chris@chrisdown.name>
 <435620830fafd0b7458b583485967cdbbb848d3f.1795928397.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <435620830fafd0b7458b583485967cdbbb848d3f.1795928397.git.chris@chrisdown.name>
X-Rspam-User:
X-Stat-Signature: ffmfkawmskwq55bpy49hpuu7zdws9djm
X-Rspamd-Queue-Id: 67FB11C0003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1795981737-87839
X-HE-Meta: U2FsdGVkX19KEMJ8iz+TzrcT2KHC7QV9PItsWQVoJoD2EztFpdzvnkqTX+4KPIJ14iAvAqZRO3vTpr7E1Hhkt1UHhweV2BscVtmnEI+fBJ6pDtBZXRYv8ENzJw+Q67kkfV76KbbnYZJYp7Hqm5HdSkUHJuS1AVhZ8MX6jIoR4aWkff1qQ1vuUDvJxNubbAtZwv1BvuURHNLbBZc0LtLBn54J9TttjTfYrPltTRE4EVQuJjz2buUFMG3LRqrJ2naXiacMRgaNBEWa7tPcIqBO4UamvIalfusQ7wBTvt1x4pREatFbCHm0ynBlh7631FEpznR98LUmSwwhNnxDH6q42jhGypHud2dhYM3Uw85URqJ7ZqW33wUMI6UWtGyDFmZYYfOQ/ppCvEruNBH+cvHxecZ8YzHDohuY8kRMijFKDXa6dp13Gq5K2iJYDn4Cyqd9Bsohc5C5VsQ35MW2/ERXPYeulturQptZXIQkNRw+gsMlKcwK1YP6dZyjV59bEyRWnMkpqBLjps5RF995QVXQ7YjQgj0Dq3fAvR1kB3QJP70UnR5MsqqUQCxD8MRdWeCNlmnc6JKuzfarIWPRWjxr6ei6W7mXX5cLEUTswhfggEIH4TXNqJE9Yq6YRfGS7JX4s9ODZOrE5KUzndywuXuOT8qVLcRXd28e9AXI5Yv6cS6Zqxsc/GtwJefDgaAO6Gfm3YH7D7p1db1zLI0m3oxN4hy93cBgPbjYGCLAID+mJ+gdHfi0imsQlM8BypNw1GjBbHGwk9O/4WV1WdVgYbpQqybaOYU7q1hJW4c/seqwoIxXqdOm5ldUdjGflrJTiH4G4wVDF41cB+bmRdu4Yz5SMjEdcgLnmVS9basIfJfZEac9x9SFQ0W27kW3wGmPOh/q/4t8Cyy+dsKes4HF+vWAUrNtuzN93b/tgcSUbzUoW3DMmeDGxYYR5VJyl1gE9ATVVROLUaMv5NN/X9MSx9b
 MfsZ/k5z
 1Gbgmm1KWuSmzS29fr6Jo9fMaQIHMldTfx0TDZgFJJW80qVCE8Z8tgZ6LjUX0w5QmhFGkmEbPMbDahChg0CrZllKBRpWy8L4Aesyc5maGWh2QrGn/IQzyD7A9k0ACn5rSukI1qmNAHLCbce8TPy0xu+PL/EPNQdpXl/prtpCWRvbaHMQK5eOVAnP5bTJbZpdEGgUc8DTFqn3mJ9phBULmcp5BSMH+mN2tWQ5bVtE0SnTUa1Nayq29QhOdoohbiIjHTy1ag6lmNhxZj9jVK644Vd1BuBdHTZOanQU1PmGEmPutIwoyg+bGKJprwo2I+GQdEG516wSOEBiU0ZkSgZrtWWEtjdYTYGQnIfRQr77dwEm7LQ3b2YR9BGouaWtrexMu0kaU8HULWkVHoP5GxEp+p4uVLHiV7MwPa1NxwP6Vvo9BWh04a2R8kmP/gxZPDYo+rUemm2tfU4i5IB4kPQHIJ2++odc2JY6tqhV2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Overall LGTM, just a few nits below.

On Sat, Nov 28, 2026 at 09:01:48PM -0800, Chris Down wrote:
> On a cold boot, kho_init() releases bootmem to the buddy allocator with
> init_cma_reserved_pageblock(), which adds each pageblock to
> zone->cma_pages.
> 
> A KHO boot takes a different path, because bootmem isn't reserved in
> memblock:
> 
> 1. kho_bootmem_migratetype() makes its pageblocks MIGRATE_CMA during
>    memmap init.
> 2. memblock_free_all() releases the free pages.
> 3. kho_init() returns before it gets to the bootmem loop.

I'd say it bypasses bootmem initialization.
 
> Nothing adds bootmem to zone->cma_pages, so the cma line in
> /proc/zoneinfo goes to 0 after a KHO kexec, even though the memory is
> still MIGRATE_CMA and its free pages are still counted in CmaFree. For
> example, with 4 GiB over two nodes and kho_bootmem=32M,512M,256M, in
> pages:
> 
>                      cold boot   after KHO kexec
>     Node 0, DMA32        65536                 0
>     Node 1, DMA32         8192                 0
>     Node 1, Normal      196608                 0

It would be great to see "before" and "after" tables.
 
> zone->cma_pages is also what the auto-movable memory onlining policy
> treats as movable memory, so after a KHO kexec it counts bootmem as
> kernel memory instead.
> 
> Let's count the MIGRATE_CMA pageblocks in bootmem from kho_init() on a
> KHO boot.
> 
> You might wonder why we don't count pageblocks as they are made
> MIGRATE_CMA in pageblock_migratetype_init_range() and
> __init_deferred_page(). The reason is that, with deferred struct page
> init, __init_deferred_page() makes bootmem MIGRATE_CMA on a cold boot
> too, where init_cma_reserved_pageblock() then counts it again.
> deferred_free_pages() also runs in several padata threads at once, which
> would race on the counter.
> 
> Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kexec_handover.c | 33 ++++++++++++++++++++++++++++++
>  1 file changed, 33 insertions(+)
> 
> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
> index 38e65d210cb9..7cc87338df24 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c
> @@ -1860,12 +1860,45 @@ static int __init kho_kexec_metadata_init(const void *fdt)
>  	return err;
>  }
>  
> +static int __init kho_cma_area_intersects(struct cma *cma, void *data)
> +{
> +	phys_addr_t start = *(phys_addr_t *)data;
> +
> +	return cma_intersects(cma, start,
> +			      start + pageblock_nr_pages * PAGE_SIZE - 1);
> +}
> +
> +static void __init kho_account_incoming_bootmem(void)
> +{
> +	for (int i = 0; i < kho_bootmem_cnt; i++) {
> +		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
> +		unsigned long count = kho_bootmem[i].size >> PAGE_SHIFT;
> +		unsigned long pfn;
> +
> +		for (pfn = base_pfn; pfn < base_pfn + count;
> +		     pfn += pageblock_nr_pages) {
> +			struct page *page = pfn_to_page(pfn);
> +			phys_addr_t start = PFN_PHYS(pfn);
> +
> +			if (!is_migrate_cma_page(page))
> +				continue;
> +			if (cma_for_each_area(kho_cma_area_intersects, &start))
> +				continue;

A curious reader may also wonder why we need this check ;-)
A short comment would be nice.

> +
> +			page_zone(page)->cma_pages += pageblock_nr_pages;
> +		}
> +	}
> +}
> +
>  static __init int kho_init(void)
>  {
>  	struct kho_radix_tree *tree = &kho_out.radix_tree;
>  	const void *fdt = kho_get_fdt();
>  	int err = 0;
>  
> +	if (is_kho_boot())
> +		kho_account_incoming_bootmem();
> +
>  	if (!kho_enable)
>  		return 0;
>  
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

