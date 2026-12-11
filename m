Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1BF4606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni0bQkvp
Received: by kanga.kvack.org (Postfix)
	id D2AAB6B05B4; Fri, 11 Dec 2026 12:58:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D02356B05B5; Fri, 11 Dec 2026 12:58:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3EC06B05B6; Fri, 11 Dec 2026 12:58:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 59F5A6B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:58:48 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BB1251C3CF0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:47 +0000 (UTC)
X-FDA: 85532462694.01.B4943B1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0A844100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ni0bQkvp;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011926;
	b=GNe7QnVL3uu/BGcYHZkgHZLml5KPGfhWS8e4562mYN2XSmiko78heOzrc7V6fW+jncQRYo
	IOOYd5g1i5upjPsRjHhak4e1nD+8gB0qkyqlS/HAfrqSU7Gt9fxSs8kpv91dqQxixOkMy+
	lbfJ2RBNkpVCOqAWDQkrmQ3j8gUfDPU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011926;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rg+LugedIJCyBq0KKd0zqPnkaN82bdIEcDpqOmeoCVk=;
	b=r6gVaPBFBLCckJmuPka5Jl/HnVKU2Vy5k0mpaS3QgtaGDgFxs2MbQbgjcV15t/VeXiG446
	9L9hkrKer8oSu8lHJj6i5xkKD3dv/pRlT8uObvI2cc36qGkTcEK8dCPgiuORVmPrdCYGJr
	zUiVbmFhQaH4NQoqFSZJmsayn+By6TM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ni0bQkvp;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 306C24696A;
	Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC671F01563;
	Fri, 11 Dec 2026 17:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011925;
	bh=rg+LugedIJCyBq0KKd0zqPnkaN82bdIEcDpqOmeoCVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ni0bQkvpZ3zYddV52q7Jr//1Qk3KslP2QUaZ27vlvRAuGwK0ZREk61HvyvIxwXUgk
	 4oQg47pyHodKT049AXhREbApddcPrZPfMiAJp6MQNRDz6ugjOQBo4aTX+O5Hj8UsmH
	 FwimrEbwJbtxVLmjmOe0JPgDE1fmLO+90gS+S/D39ls8ys5dMY6ezweA0wsKxt3+zf
	 9mDf/DIdqQNh5mYNQuIR4VFn5sFk/f14AcaQwGtem9wbonPRkGYvIPP3hs8kHEKNnH
	 uMUUhJ0PpRG7cVECkYuL3hzbEJF0/s+ExGDH0AHJRi8AL9V9KnvU7GSwxGTN8kvZcQ
	 re7ZeU5ecxDmA==
Message-ID: <sashiko-outbox-264191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
In-Reply-To: <20261210175209.224169-3-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-3-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:43 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0A844100009
X-Stat-Signature: s9x6n8pwhs8woes5db9bb6k5z9wsy5ii
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797011925-335132
X-HE-Meta: U2FsdGVkX18oIqaoYXbuVTCZQCJqS7pdQ7WRYtyn9f9XGoUiz658H1oo6ul85LiX9t2zrhEpanSHS15cZvKuTVsFGy0H5jvqZfOxslm/f7Bm1dp2uJtx/uRCc11ulbTfS/uQ/hVMqhcqr38yzbeZvBugpNiYdaFb/EGu03hrznOihYJq/N+9nP7dbiEDx913h73mpBLe0ub8U6lZ4C7WsMykH/fpLnxmlowwXJQ92g8P5I+4JBnzNrr+ESeGo9BbzomyUIEVY0F4F3LYKh+54RqKQZEXLlGIg0RJcMzOWy1KGrEUJZICGUcUGzLyoMv23iHJEv0++7/hrkvYP7OlrEScckb9Ha/9RpSaw2BEz2vCeX9u0jrheDZ6NEqcDHRgU/YIvVHvJm4dSYzEllbN4PK9HcSPKAkH2Fo3lA/efRxHXzoLC70VVX4tciBoIh8CYEt19SXpSBkHQpr0uz7Vcr7/HFazmC0VmtEGw3w8cg82dg7SoTtAWg6r7nnAMWOA4vRiBNikmlgmRS69nF6LGU+4jyQhZ4FzBIIsqhWykOryOFbWajrU5jWADvLM56d5qh/GNY+oHPDU3yDibNchWoO/94ue1Z01hRCX5hQF4TFfODfG+xdbMkui/m0MTPC8xAbN1kWPr0va8ADolr7viSxY96+wjcaNIcavYNZ6Zg3tMk6OLn/saphIad01JK5kzDBVS/Fl/+TCJctrsJM3ZQLreDw7hFntCQWLvb6UMRtUFMn3tB+/LxJZko+B8wOuLq6l7Fw8O6CS5M7/1QoMjHLNPHKe96NM/uEgqPpuIsHiJqWFM3vFcZhRZBHWPbZdEwOGkAg2y/cyKq/d6QtrfQhQvaJqMEEy3aIXESRhfZzGAmKbPWbZvGkq3A2XLRgIpaHwaacAJmZUFHB5jJA3nsoP36m1EJPFXDAkmV0w7UlGi/LRQryXsddNN8yXd+9wSNtbJXuoy/+m5j+E3+t
 Nq0K+Q31
 KUSg3jo2Kq9UU68D3e4lNBhr2FkYNfVkCdIQ0fIbj9nyFcF07L3uXMybNTnlEfz/BoU9YkcviVKT8cZuuGysPKChUcH17dP67xmHDraClw0BRma2Z29Kbi/CQ4/H6sgkL1IK3DlbR6lOONCAVNPq9+EQrd3jJpKxEZWRHo/WhW9D4DoZVHQ4ctJ9aQpVsTKTSLkAQ3M1Y4f1rvUgaZwqts5OudaYq+2p0g6BF3hu07v+Q3BSGmT25E97LeeQ3twn99WWJL8Z2YiLHTVXoTHG4CMgW8q7nVjPRJOaM/DDXWI75vkWVN3SjrhwO6kv635PHZqGd3NLNzf4s07r+Kba6u42Gg1rHhGPW7t7BdN3jEQEiLUTVIjar8Lvlw6B0S7K6bUzaJK9S++0aIl5AeE+yQ1H+FMur794PoTsHIhL2L44tl5HkFq0y1Hd3RHRfq0n8arY+ZhSlZUyiu+IcaQt6cxIG/Jrhq6yCebfNo0KfXqVLjoJjWBA7PAKwrEADJSlFY2uwlh9Xh2Itnt89akj/pb3duXD+rwedstS/DmoF5nKcKDjLZ13izAK7b/LXTc0+ox60ogWrboTP7XN+tiuwtChaS7wBbCJmLcEQd0YgOCn+EHV8omtxNpHykLUaBdNh6IJsy9BXo3SDnhH/Fiiqk7bx23dPa9j701nxLwm1BLold5bY0Bmf2T+pIVzjY4lvNuvmkMkRfW8gw1a/xIv1DdmDVo5KOmR2iX5J9ia8iNhwMHbwehddttPqMLpe45BQxdTrZ1morZ858wXCwVSmWRVKe5xWZgA/gg44y6TRmF2MT0vwavMdY1rXaon8mAbzTtkfJhH/sQRABCh3FWENgvYiBkh35VQIzB2paCWwZZgBFlxF/25iEKhsqW3pT/+bmOCESImqG9TB6o637wEmgPrKfk+C/0yS6w1sNAX2lxY4NGk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: mm: map_mem() maps MEMBLOCK_PTEMAP after kernel linear
  aliases
--

commit 4c41f4b786816194b864bbf6ca068246f21f3d80
Author: Vincent Donnefort <vdonnefort@google.com>

arm64: Add support for MEMBLOCK_PTEMAP

This commit switches map_mem() from for_each_mem_range() to
for_each_mem_region() and adds NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS
when mapping memblock regions marked with MEMBLOCK_PTEMAP.

> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 19459a4a870a2..f90138dcfcc2a 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c

[ ... ]

> @@ -1237,17 +1241,21 @@ static void __init map_mem(void)
>  		 * regions. The cost is at most one page of unmapped gap at
>  		 * each boundary.
>  		 */
> -		start =3D PAGE_ALIGN(start);
> -		end =3D end & PAGE_MASK;
> +		start =3D PAGE_ALIGN(r->base);
> +		end =3D PAGE_ALIGN_DOWN(r->base + r->size);
>  		if (start >=3D end)
>  			continue;
> +
> +		if (memblock_is_ptemap(r))
> +			rflags |=3D NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
> +
>  		/*
>  		 * The linear map must allow allocation tags reading/writing
>  		 * if MTE is present. Otherwise, it has the same attributes as
>  		 * PAGE_KERNEL.
>  		 */
>  		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
> -			       flags);
> +			       rflags);

[Severity: Medium]
Can mapping MEMBLOCK_PTEMAP regions after the kernel linear aliases
trigger a BUG_ON() panic during early boot?

When force_pte_mapping() is false, map_mem() maps [kernel_start,
init_begin) and [init_end, kernel_end) first without NO_BLOCK_MAPPINGS
or NO_CONT_MAPPINGS, installing block or PTE_CONT mappings.

If a MEMBLOCK_PTEMAP region overlaps either range, re-mapping it here
with NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS hits BUG_ON(pud_leaf(pud)),
BUG_ON(pmd_leaf(pmd)), or BUG_ON(!pgattr_change_is_safe(...)) in
init_pte() when clearing PTE_CONT.

For a static reg lendable-dma-pool DT node (added in commit
"dma-mapping: Introduce lendable-dma-pool"),
early_init_dt_reserve_memory() skips memblock_is_region_reserved() when
nomap is false, and rmem_lendable_fixup() does not check for overlap.

Mapping MEMBLOCK_PTEMAP regions before the kernel linear aliases,
alongside arm64_kfence_map_pool(), would preserve map_mem()'s
finer-before-coarse ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D2

