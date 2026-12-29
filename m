Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94BBB606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 12:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcQl0ct0
Received: by kanga.kvack.org (Postfix)
	id 89FFE6B05B0; Tue, 29 Dec 2026 07:15:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8507D6B05B2; Tue, 29 Dec 2026 07:15:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73EFF6B05B4; Tue, 29 Dec 2026 07:15:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 508486B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:15:16 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C6C2512091E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:15:15 +0000 (UTC)
X-FDA: 85596915390.11.89A896F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 24E474001C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:15:13 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TcQl0ct0;
	spf=pass (imf07.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798546514;
	b=PNV/D0/QNKc8exz7qV3FgLsJuj81YwugWrt10yndpUDZDccGbRlatIuyN81ip/K5dEoIqI
	E3UmoCcZvk/+Q1urSAvZRux/W0zfRv50EApkQyl+aXfQm+FKqqxEQx0MddjySshlkWpP+G
	jKnPdVxpcS2yw3c5mLHVe6X/ZT4PmoY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798546514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/WTdIzwIwiHG0F3RBPrCrs+D5ta9euFKGpm2rL4B8Yk=;
	b=Rao9FauuPRurS6ZC7B/ogI6KSuUCTNMMiKX8S9H4OCOVZ/cXLbUBCXc4nuAFBW+YuRcvyn
	wRC8jyxUQyxnwjvf1hODcaU/R7LTWJAfdVRdew//S/mKt1Amd+s8CceX6VsZRolpa7s6BQ
	d+8SbXoQDTKPEpcpM9wURerod3kTroU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TcQl0ct0;
	spf=pass (imf07.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D32C601D5;
	Tue, 29 Dec 2026 12:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D937E1F000D9;
	Tue, 29 Dec 2026 12:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546513;
	bh=/WTdIzwIwiHG0F3RBPrCrs+D5ta9euFKGpm2rL4B8Yk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TcQl0ct0oc3ur7o1h8YB9xQtKqKDwQzfxoORxvc6M+9EP8f/tE+shXHcJ4CyBYZUp
	 s9QBREquhq7OX61033nhyETBYzkboCEyZ27e/Kuxa7Uus7JQiilMc/rVrV9y7TId81
	 5ytwJxV0/WXVqCclnGqCNFQbRHCjODdD9S7XpKWqv9jqFE73XRULknfcaCsvxZPoMC
	 K9eg+ZeEE4N+DUEhBp+Kq4CVqh5rBV8PRKObulIwomGE6yXPLlByPtl1fQELjTEMCe
	 RarHG5SnAyp0iTLxjpWeOfmvukiOrmv661kGbIfWzthBXHt7aAAIzNuMO/vZUrgCVL
	 ZwjEIFABT+S+Q==
Date: Tue, 29 Dec 2026 12:15:11 +0000
From: Harry Yoo <harry@kernel.org>
To: Astolfo <git@astolfo.dev>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	vbabka@kernel.org, hannes@cmpxchg.org, nat@pixelcluster.dev, 
	arunpravin.paneerselvam@amd.com, corbet@lwn.net, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: include shrinkable GPU pool pages in MemAvailable
Message-ID: <azOcmZFU3T1QxeIC@kernel.org>
References: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
X-Stat-Signature: ywepbnsgmicws5ryrjjoh6nahc4mke7i
X-Rspam-User:
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 24E474001C
X-Rspamd-Server: rspam01
X-HE-Tag: 1798546513-303649
X-HE-Meta: U2FsdGVkX19M+P2/RkN0DAYpnQ9boiWGa4w+JfIS7eaICzkgWfhYilNsowisfLrOpcoKOMqLoy/ugqAuvwqtQbtoVn18N/SOqeV94vM+7sARL5VcTmjQKpaL7jtXIGl8K936AQZoHjFiKqBTljWm2fW4ARmrH71bSO46BdcrPHbk7EETjgqFv7vRS7kgpqqk3/6SeQUSdugSJE2IL25FVrAEf1s+mH2eW5CVro26Ewusm0o4WBg1pP5/MPmSGVe/Zl96IA3jHVbagV7Uzq0+yFdWI3f/hjhFnNMsQAQWHA+f58mLjNv9DxLJT5TdQ8wRCeT0XWHxGgpVz1dmdczgmRAi2A2Ev7QNSqEVj2h1mcyX0SiI/RwPw/364N59jIvvdiot6k4nx2LVuroO54sSVk4Agm5aOJZoOx+hcB9/OLrQatghj6hCRidBEeuBqzuMhKoU3wP38t0g0c7WLQQhUwENXl7Zc9IxHjMZ9RwTfoe0NdkebnEc0KzzXDGW1kQUTiWpORooxihKQL6+DgZgImLnB8Xiikb5P+81/XD/IOXuvOwEWEy1HCJtLVbzo5/+F2LcuKIhMCsCkSfW3kr91atS9hIis/RBGFEU2HpmsyMn6Z3gA0vpa+VzR54Gp8t4XeHzpNwaiZ6SGRyM+BFcGgdjdysKjXuhZtl2HIrUPH2YTaKc2GqbWvo8lofTHu8P7EStmzKmYR6GF6zU6E5JVFD9uuncRZahXrckJVkLEWlP4h9ZMpd9lfBwSvhy5r7sZOcpJ814ibXL9KKMPJhbwF9/dmv8k5ozUiqhloVO7M85zOwU7K1PBhw8K2QEiVC7eGOKxbHAjxInsYDjgzqAN6jaKJ3ivQvgZM23weWCO2mw6rvpQyTQgApP8VHs8KSiylXxQvHfVNqx0K5e0C21xSQhVgUShkRppSFv671dnKC9RTGr6Xxlng6KndoE10EnaI9Rb62DpJg0dQixIvq
 G99PFVyh
 /ETECAWquxb4c1hIMOVldx6Qxrw06mFVmjdky7iIhkYoGOCyn+4GV0pu2sa+oJPk42a0HeooMlsY6gPMl6mN7SUEpJJW1Ku5SNmwUbHA1iXUgLzgmmy/unUXLRWLXCmqYG2+YhNHdEhmTJ58KgQJRj2pUplVVh5/e+I7ieFryyar7cKmbOC9OUkeydavgDs8DEQBn6h0/scpPy1PZMNNeQ1ssDAn3ZnFwCCoKwWLzhI9LujlfTev+Q4WUSe3snQnsjfqLvaMXlxll1CBxMzfpoZg82Y2mQD8B55zO1/rG6i5hQKSAeSaRr93Yb7Tp3/1NrQ/crGaXVXLbDYTA54sC9lO4djd4rAl6DrfUN9Kzdl+r61UGeh218kHlGLKJ69uPyv552ouDIGD5gKlf721SmoFud+u3auoY7sY81m/ISmfkU64D+bcFozz6JK1l2QtwGUj9rAFObvfx1oZG+rBgRwkBwWDKKlb3PL1iomWkcOsylNl++QmAbLdJf4CcNuGF0q4rYyr0PHRMlr8KHODuSNWLnQEXBk1iWeGl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 11:33:05PM +0000, Astolfo wrote:
> When a GPU workload releases its buffers, TTM can keep the backing
> pages in a pool for reuse. The pool shrinker can return these pages
> to the page allocator under memory pressure.
> 
> The kernel reports these pages as GPUReclaim in /proc/meminfo. They
> are outside both the file LRUs and KReclaimable, so si_mem_available()
> misses them. On systems with integrated graphics, the pool can hold a
> substantial fraction of system RAM.
> 
> Include NR_GPU_RECLAIM in the reclaimable kernel memory estimate
> before applying the existing low-watermark discount. This leaves
> GPUActive out of the estimate and keeps the reclaim policy unchanged.
> Update the description of MemAvailable in the proc documentation.
> 
> This change depends on fixing TTM's DMA pool accounting first. Stale
> GPUReclaim charges could otherwise inflate the estimate.
> 
> Codex helped investigate the discrepancy, wrote the reproducer and
> drafted the patch, changelog and validation harness.
> 
> Link: https://lore.kernel.org/r/20261008-ttm-gpu-stats-dma-v1-1-8660b659fe52@proton.me
> Signed-off-by: Astolfo <git@astolfo.dev>

You cannot contribute to the Linux kernel as an anime character.
Please provide your real identity (as mentioned in the process
documentation).

> ---
> I observed that reported memory usage remained high after a local
> LLM inference process exited. On inspecting /proc/meminfo, I found
> that GPUReclaim accounted for much of the apparent usage.
> 
> To test whether applications could use those pages, I filled and
> released Vulkan buffers on an Intel Arc B390 running Fedora's
> unmodified 7.3.11-300.fc45.x86_64 kernel. After three seconds, I
> began allocating anonymous memory in increments, touching each page
> and retaining all allocations until the end of the test. I did not
> invoke drop_caches.
> 
> The following measurements are in MiB, rounded down.
> 
>   Stage                      MemAvailable  GPUActive  GPUReclaim
>   Before GPU allocation             26347        947          50
>   GPU buffers filled                13020      14273          21
>   GPU buffers released              13069        933       13347
>   21504 MiB of CPU memory held       4897        696           0
>   CPU memory released               26441        483          23
> 
> The process touched more memory than MemAvailable reported just
> after the GPU buffers were freed. Sampled swap usage stayed below
> 1 MiB. A safety stop ended the run before the planned allocation
> target, by which point GPUReclaim had fallen below 1 MiB.
> 
> Is there a particular reason why NR_GPU_RECLAIM is currently
> excluded from si_mem_available()? Are there any concerns with
> including it alongside other reclaimable kernel memory?
> 
> Please keep me on Cc, as I am not subscribed to the lists.
> 
> Thank you for your consideration.
> 
> Best regards,
> Astolfo
> 
>  Documentation/filesystems/proc.rst | 4 ++--
>  mm/show_mem.c                      | 3 ++-
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index 7d5d3763d..06182ef28 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1130,8 +1130,8 @@ MemFree
>  MemAvailable
>                An estimate of how much memory is available for starting new
>                applications, without swapping. Calculated from MemFree,
> -              SReclaimable, the size of the file LRU lists, and the low
> -              watermarks in each zone.
> +              KReclaimable, GPUReclaim, the size of the file LRU lists,
> +              and the low watermarks in each zone.
>                The estimate takes into account that the system needs some
>                page cache to function well, and that not all reclaimable
>                slab will be reclaimable, due to items being in use. The
> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index ae85ff955..98239387a 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -64,7 +64,8 @@ long si_mem_available(void)
>  	 * low watermark.
>  	 */
>  	reclaimable = global_node_page_state_pages(NR_SLAB_RECLAIMABLE_B) +
> -		global_node_page_state(NR_KERNEL_MISC_RECLAIMABLE);
> +		global_node_page_state(NR_KERNEL_MISC_RECLAIMABLE) +
> +		global_node_page_state(NR_GPU_RECLAIM);
>  	reclaimable -= min(reclaimable / 2, wmark_low);
>  	available += reclaimable;
>  
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> prerequisite-patch-id: 57400b0d37cb4c4e455b89a9631d79f5b0e9a9da
> -- 
> 2.98.0

-- 
Cheers,
Harry / Hyeonggon

