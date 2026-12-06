Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D90F5606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTyVY0U+
Received: by kanga.kvack.org (Postfix)
	id 8E70A6B05B2; Sat,  5 Dec 2026 21:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8978F6B05B3; Sat,  5 Dec 2026 21:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D53B6B05B4; Sat,  5 Dec 2026 21:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1BAF66B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:20:14 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8A5171C3B69
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:20:13 +0000 (UTC)
X-FDA: 85511953506.06.461459E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id DD07B4000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:20:11 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WTyVY0U+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796523612;
	b=Q8bVwwhYPVS3U3pGZWjcLQtunYl5FzFtJXBv3QOKrNQsxvK3K4BRfYGMhDbwk6e8Rz96Mv
	loQ8F/EXJ2a+CVnfLtyK/gTcbGWrrOs0IYxrP25zdVbhIu0COUxCP4lJUsZ7HH57VIQpnH
	4anUgVc2eGTM/MyB+eTJV6gdkBEtdYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796523612;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BBSTWIQsL5a6m8rmycgdPX7HGqFnMJuYhwHxpkZk+JI=;
	b=38JieAusFiebdgJ9cfYcr9U8JKaSZSZVj9l+FYGvXqQK9rqAgpwm1qnf8Ue4qML7Tr4N52
	B4Fol06lTZrqzrqGrYIdZAvEMldxgd3v3X6Wo72y26EucR5afW84dlzQ8fMgvBRHpZZlU2
	e28aAxNb0/DZLuxXsX6OfqiyqfQz/UM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WTyVY0U+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F517402EA;
	Sun,  6 Dec 2026 02:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3877A1F0092B;
	Sun,  6 Dec 2026 02:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523611;
	bh=BBSTWIQsL5a6m8rmycgdPX7HGqFnMJuYhwHxpkZk+JI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTyVY0U+v43OcL6cgrK+ceB0JWtH2ncivlB3haE4qlW7vStcpCdDw4jgdXB3AJmmC
	 Zlhn5hAoCKfjD9fAkVUT+41y8kAk0C60hlgWEBtf4xcF/po4iNfUE8o7qahFH1HO8c
	 gMm5o8EoSmHwc6TeB7yTkDpvnuC54StL266isWyQnIrKUQ/lZ7KPfvXuGb0R4XCDaQ
	 BPUcoiXEQPtFj8HTgSqrTVzUxj1Xln51/nHgnQX0J8ZxtRwEcgvsdl98R7X+0uZt5M
	 XcrvmR+FeBuveQqn1ICRFDFHYKmUcY8V4ZMQGk685W4zTaJTiIJHBADe4NYZQIW3/L
	 XZpcIC7dO5m4Q==
Message-ID: <sashiko-outbox-252056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mm: swap: allow direct reclaim for synchronous
 multi-page swapin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nanzhe Zhao" <zhaonanzhe@xiaomi.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Jens Axboe" <axboe@kernel.dk>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Minchan
 Kim" <minchan@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Nhat Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris
 Li" <chrisl@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Ying
 Huang" <ying.huang@intel.com>, "Suren Baghdasaryan" <surenb@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Kanchana P Sridhar" <kanchana.p.sridhar@intel.com>, "Wajdi
 K Feghali" <wajdi.k.feghali@intel.com>, "Bala Seshasayee" <bala.seshasayee@linux.intel.com>, "Nick
 Terrell" <terrelln@fb.com>, "Barry Song" <baohua@kernel.org>, "Tangquan
 Zheng" <zhengtangquan@oppo.com>, "Bo Zhang" <zhangbo56@xiaomi.com>
In-Reply-To: <20261205021803.3704464-5-zhaonanzhe@xiaomi.com>
References: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
 <20261205021803.3704464-5-zhaonanzhe@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:20:09 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ofyctc77s4rc7gnep8wx8kror7r65kgh
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DD07B4000C
X-HE-Tag: 1796523611-241394
X-HE-Meta: U2FsdGVkX18kS6utSD859dzKA2Ir8CG/UAGXxdYbUdsGlJuouIVk8nhtYvSszloutJiMc4WFEl/GEaGwejPlXJJgDLxlxPaXbqjEtgHIwnqChcdV4xzwjv/j26joInLG1nZNo7tbgKAjfiutVc6exrzlhlaU2aa64lPAt34E2xdQCy5ahCbPBIf9BDsZ2G4NGAUfDQuTgUIFxue94dRr5bjRf5wet4V5Ane8R3P5XImGjBMsoxdGPjIxwwT2iAF8cmUqwQjRkWnrLPup0LxX1jY+s4avgUmaQ5/ZnqJ4htdbOziRK67/1NvELiaF72/Vez/ql4ByI4yc92W8YG5dvtZ1UAP+g3KrzrkAaCahU+H0pgizd4i9VggNY7nmtuX/Sq6W6E8b0Zii+LwxNteCE9OAPKl0wtpluqz928BG3Imff1UqaENy/p2XJ32RQpDVKdsT3ZWjriLkd46f+/BamjoWsjpcjNv3LXHcKPfU0cb3vTb0cSPn6aQGITYqGGigcSUPfeTaMI7bxz71puOJIvVn6RJCtbee41GEzqZP3Pt8i9rPOT2L+V2j7nmVm59FOCJwGjowHoCQjWz0jPAxOcL6w26NGREP9D7r+TTNWsT/cXbDM3yawtRgoqHIUUi+PgXx5HzdHRUSozbT5IHUQ8dNsGVUKkUjR20m5R8W355Hn5sLO589b424BBvuyiKQKcN5BYCKRmVKuSk0XaoSrMO3xZrB+9Otpo9uMe2927RyBSznLS4CnthZ0D6oVPablYJ/41g4aUaiNU5a7eA8N6LbcqCA6K0BXp+nSwIkTzjEcUmpeDGWHGKxMQ9XuYjhKgl109W52O/9rxJiWVoRJdGThVbBd6jyO0iXS1a6IuiQ16GQT1kYxU7pNuS3Gdla7EMxMghi+qtLFhltwdqyUNIimj2bX6EHrfrUdhzYvTXQmBmFbW5KxgNxEigspBjT09xptaUI2l/04uc/w4q
 7YshIxnC
 6NxZf6/MpaZfag3eHv6KvGJlqCgBsGLOIIV+ky/AskzaUrHFb5BLIILKhqIAa1zRbQstkQ6Zo6zlTQk0IcAEH7eojzTJ/KyR788EuWnfsEbf7Hf3N8PnuLyLB09hMOxGcOPYDjAG11VY9JxvC1EwbDucqItNA6UzugyqZauQBFpmNSHfN/VlbehUARtHSWPs3AvGEiti+ntl4F+JDrX9yBBmEFTJSqqlGEHwnuPNsHhVwrQodwwaOfaC4G/Hm+IiAiSO/LxmRWYUkA8KSLGPJ2Bnd9gtu8gkvAmBsjh3oeXF0n3LswzQfVuKdTn7zrJ3csaYHCqTr6em2VRn4rZBqPL5cHiDA/u+Fdzw+lXg7hYxkn4J38y8ZC3wXrWFQ+xmbi2ydMcJSHN7fvkWAAspg3RhW0bEKKtxBJmrZh//au7CxJdgGlQzfNjychnvauCTNN3DbgBHKcWKT7BjKGzO8vYZ7XX6Z+SA7btuGcRMiV7EU4P3czO7kmIed+fyWmZczG50uxfWLy+c/uA/WarLfG7Agsko93RH0VDfYxeORYWznMZJ0mvQ5pUINBwXCStsu0rKQdc8MuZINt53PsagC3W+YZq+NqE6sndcrjNhAKYN8OeAPnodCj18ih9642bcBLBfAXDMfMMGAMlW4kFkP+mML/icXk8G/uBXki6EwSjJj5qyN1G2e+PYthCms2Vzxu025Ftu0IRmeFO8T1eoHfI+i9hfU4WmXAZX4D2rcz6LBMMpswDC9L675uYcImQnB2PJtDyPfzDEkMcyUweJbfkITFTf6/HgPJZ316PYs0SpJI/GW9caC2Oz3Kg+ovmEZzuJk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm: __swap_cache_alloc() overrides THP defrag policy for
  order-2 swapin
- [Medium] mm: __swap_cache_alloc() forces __GFP_NORETRY on
  MADV_HUGEPAGE order-2 swapin
- [Medium] mm: __swap_cache_alloc() hardcodes order 2 ignoring
  ZSMALLOC_MULTI_PAGES_ORDER
- [Medium] mm: __swap_cache_alloc() order-2 override diverges for shmem
  by CONFIG_NUMA
--

commit b74f743bdab4a09e250301d1a8c1e37d3a3a1a0c
Author: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

mm: swap: allow direct reclaim for synchronous multi-page swapin

This commit adds __GFP_RECLAIM | __GFP_NORETRY to the gfp mask for order-2
allocations in __swap_cache_alloc() when allocating via vma_alloc_folio().

> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index da65d75ceead1..0e703dcc42105 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -462,6 +462,13 @@ static struct folio *__swap_cache_alloc(struct swap_=
cluster_info *ci,
>  	if (mpol || !vmf) {
>  		folio =3D folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
>  	} else {
> +		/*
> +		 * zsmalloc uses order-2 pages to store compressed data.
> +		 * Allow direct reclaim to improve allocation success and
> +		 * avoid partial reads.
> +		 */
> +		if (order =3D=3D 2)
> +			gfp |=3D __GFP_RECLAIM | __GFP_NORETRY;
>  		address =3D round_down(vmf->address, PAGE_SIZE << order);
>  		folio =3D vma_alloc_folio(gfp, order, vmf->vma, address);
>  	}

[Severity: High]
Does unconditionally adding __GFP_RECLAIM here override the
transparent_hugepage/defrag policy from vma_thp_gfp_mask()?

Because order 2 is within PAGE_ALLOC_COSTLY_ORDER, __alloc_pages_slowpath()
keeps __GFP_DIRECT_RECLAIM despite __GFP_NORETRY.  Under defrag=3Dnever or =
on
non-MADV_HUGEPAGE VMAs, faults on any SWP_SYNCHRONOUS_IO device (such as
brd, pmem, or single-page zram) will stall in direct reclaim and compaction.

Using __GFP_RECLAIM also enables __GFP_KSWAPD_RECLAIM, which GFP_TRANSHUGE
omits.  Mutating gfp in place also passes __GFP_DIRECT_RECLAIM to the later
mem_cgroup_swapin_charge_folio() call, causing blocking memcg reclaim.

[Severity: Medium]
Can unconditionally ORing __GFP_NORETRY regress MADV_HUGEPAGE VMAs?

Under defrag=3Dmadvise, vma_thp_gfp_mask() returns GFP_TRANSHUGE without
__GFP_NORETRY for MADV_HUGEPAGE VMAs.  Forcing __GFP_NORETRY here makes
both __alloc_pages_slowpath() and try_charge_memcg() abort after a single
reclaim pass, increasing order-0 fallbacks and partial reads.

[Severity: Medium]
Should this avoid hardcoding order =3D=3D 2 for zsmalloc in generic swap co=
de?

CONFIG_ZSMALLOC_MULTI_PAGES_ORDER can be configured from 1 to 3, and zram's
is_multi_pages_partial_io() checks against ZCOMP_MULTI_PAGES_SIZE.  When
configured to order 1 or 3, the actual compression order gets no direct
reclaim while order 2 stalls unnecessarily and still incurs partial reads.

This also runs when CONFIG_ZRAM_MULTI_PAGES is disabled or on non-zram
synchronous devices, and assumes a 4 KiB PAGE_SIZE.  Querying a swap-device
or block-layer property would avoid coupling mm/swap_state.c to zsmalloc.

[Severity: Medium]
Why is this override placed in the else branch of if (mpol || !vmf), after
thp_shmem_limit_gfp_mask()?

In shmem_swap_alloc_folio(), shmem_get_pgoff_policy() is always non-NULL on
CONFIG_NUMA kernels (via get_task_policy()), so shmem always skips this
branch.  On !CONFIG_NUMA kernels it returns NULL, making shmem_fault()
diverge from both CONFIG_NUMA and non-fault shmem reads (vmf =3D=3D NULL).

ORing __GFP_RECLAIM after thp_shmem_limit_gfp_mask() also breaks its
contract that the result never exceeds the caller's limit_gfp reclaim flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205021803.3704=
464-1-zhaonanzhe@xiaomi.com?part=3D4

