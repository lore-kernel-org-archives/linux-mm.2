Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55EA9606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BsLLVH57
Received: by kanga.kvack.org (Postfix)
	id 81F966B05B2; Sat, 12 Dec 2026 21:21:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CF486B05B3; Sat, 12 Dec 2026 21:21:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BFE66B05B4; Sat, 12 Dec 2026 21:21:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7F3A36B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:21:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3FE9C160BB2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:21:14 +0000 (UTC)
X-FDA: 85537357668.19.56FC277
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8B792A000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:21:12 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BsLLVH57;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128472;
	b=J5A8pKtLbq/TbDibT14Or+QJV2WjUtqZqVFKKgVmLtTBXSgKQx6njO4apH5T4mxGuWFkwh
	gX3onu/bXVcnuDsbYSCIZS3ac6cx8+XJGtNWZouqkKxaX8BJzqwvWPmEJj4K64R7vQXmT8
	+3jxidPuzkwKU5QaqYPk1qoBdHI+YCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128472;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uLDVD3chPEh7GPbhtUSy907mRPAyutfdEX547CJkF4w=;
	b=WUnLaNwrMVEQXUxgb2XX/Y7DzrErdqy88Q637umPxlzoV2HPtSzcKSM3sVlZ7r3SHejMS5
	EhyY3JzYwjy/RLB68mnJlC3hzntzAeSCW7DINZXbwd+rNsJ3FoVRzoGbYA0moVBoXqbXjT
	PR63w9+FCkSIuxgbfuo1ielc3e+A+d0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BsLLVH57;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F88843C9B;
	Sun, 13 Dec 2026 02:21:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B231F00936;
	Sun, 13 Dec 2026 02:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128471;
	bh=uLDVD3chPEh7GPbhtUSy907mRPAyutfdEX547CJkF4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BsLLVH573hC9ToXMtYxI36JfuHWXfo+vTNoTXb+8jHgFvBJGrpKznQnh6Q8GMrk7M
	 YhbfGfcFLFj4PMACBPdI3thhrpxXvQI2W69t3ok/hZoscmVuQAC1GVXhxuEJR5Xqey
	 1d4enpwG70ocd0rXTP2e61iwZakITgpFDjJmrgN1uzeNCc//3SrG3fOKMAQVB8iomJ
	 JhCxe7goPRmtwImvyyE+3eTrh6IJrN1yY9TqmyyQcAEmQ9UsL2EJ6O2fj1v6yPsHRV
	 P66WQm2SYyFZ0sWCAox6vD60iA3NdavkZPMo/Dm7vKPsWV16Gyr8172KiBApnsc5cn
	 sB56xdlgx3l/Q==
Message-ID: <sashiko-outbox-266216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 4/4] mm: swap: allow reclaim for synchronous
 multi-page swapin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nanzhe Zhao" <nzzhao.sigma@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Nanzhe Zhao" <zhaonanzhe@xiaomi.com>, linux-mm@kvack.org, "Jens Axboe" <axboe@kernel.dk>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Minchan Kim" <minchan@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris
 Li" <chrisl@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Kanchana P Sridhar" <kanchana.p.sridhar@intel.com>, "Wajdi
 K Feghali" <wajdi.k.feghali@intel.com>, "Bala Seshasayee" <bala.seshasayee@linux.intel.com>, "Nick
 Terrell" <terrelln@fb.com>, "Barry Song" <baohua@kernel.org>, "Tangquan
 Zheng" <zhengtangquan@oppo.com>, "Bo Zhang" <zhangbo56@xiaomi.com>
In-Reply-To: <20261212110548.2540976-5-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
 <20261212110548.2540976-5-nzzhao.sigma@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:21:09 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8B792A000C
X-Rspam-User:
X-Stat-Signature: gj3wbbwfa1m5q3pm848e31doa8x6k86p
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797128472-39014
X-HE-Meta: U2FsdGVkX1+Q1cZJGEFlVSA1iuYWzIgA7YpTE7ad72wFTFmb4/zVNIx9125XAEJEC6zIa/pe41oX23vfMjF/CzQNyfibSB0Bi3KD3uE8NKxqwS5iNtwooInQuD/PUOQvUtUq6GzYB1g42u1fyNKLh4ylVgkkVvMuAiAcbZ5nZFRVGhEUYGQFDJt1X80c0hevToZK6AzOfzfEiXywY9g7FW7lPvF7IqqTUXKqvMR/VHELPgKFhLOcOtnYt85Ko68LL5EDFtOjiup8aycYbIgAo0a3G/PUZ8+pwdTHDQTipt3bAAP3qKI15Jij4UlHEFto2hF96JmekJT3fAWgXzuJMAZ2uSEXS0+yvQPjZ7CiFB8Zd55EkGhufwKqSNOsd1dY06wV+J92ZlOWgX4YRhfdMCijwGel0FAPnHZ9YtQ/y46dpZ7pMyuzbrO2Y1aSMGLqFHlZ2Q/xrNlQ7HfjV4z0VMP+HKxilSccsEiNjTWlMGQs4JelIbesJ0wQ8r94etFL+D98LAWexhRTzK2gFpVe6cPadp7lMoNAcToj8d3kuWb43QXkhett5cuijt0Ks6JxoaZLDJLKJWJsxv3AkFkQ/msA8uhkF424BoZ20VuNln5IQLqmJJ16hlsHTOF6NbMl0xYFWUvBqrW/SrlnFZilrPOjMFb7L++yW+KmkyKxRTHeLBOCk/FN+p9tYGd6NDbRlgbwOdcwDsBPhQZW4sozFidXiiFbv2fSo0MoZtyvXMGByqO4zRdbcGkzKOBTIGv/vkSn2h2aLSgRK6loBiJPHPToftCF0SVdAmJbJTEDT875TPzO9NzbectG7xScQvrKy+MUFKLBxgJd+QI+EjittMYF3Kp/Hxzp3ZCQhl1eLuzP4H3fN+HQh96xhS5tFU4gYzhb3sdH35UxiuRQT6253qK/eo4jvWVhITLGmulYm+iUE2TvnHEtwPpnY0Oey/nXZerkTQdGM1H4LjVQKWB
 GFHHyDFo
 VNl/CS/iNULOh65E2keq0f06OMU0Fv9OAETHZMwG65H5vZ7rdnj6Z5e/S54LmDylLkgH4BYGivra1U7MMY79wZ3qVNJBaakhODAw4xx90rxtSMb7+NrYs+ujHM7Gd4rKNIK5KgU2SeFZ8PmbpTcXwC8hSVtzy6WGHwWRPbmUc7lEHkDnc0Du2yyHyfK+wtI2WSrKl8jX+HTSmX8ZFocNvj9GxyqxVK5WRNAzRyoL+8IjlckrpLqqGyTzFtGGmjLBCZVhLQhCMxf0EwsPHwWAwOOqK2FLWoHJ1ckv0sP6ApYp/Jj9J2agCZuYCHyZMeOBHmTnk9pK5RTfFzBi6mPYmRfi+lItU1US1ZI4rI82eGDGJ3vZKf+Sz4vQYPOhazaH/+mYWzqIfwy/agv0+XndgBmjYQICKsowqatW9CUlbeu4v/7UKgz5wkLUMp3qX9kvCB/x0vy537r1BK/3iVqL4ryBSG08miK+q3WZvTEfnkuUW4uFdF30ynrxPkqNPnYhyhmQAgMShoS87Pgss56kKpHCO/GsxQHYpi5J96FyBBX77meeYsWd1t/56uZlv6Im70AOdNt0CUasg4RkhII7qLcN5yGxSqeW6PJoHJG/J/U/n5112UJ14K3Du+ZrmEvEw9WKcbY6HDsG9yS1sr3Id3CAlciMtOpA/theGpDne3PleBCYjSTpNP9mH+ofGvtvlZfhZlSp70fOoNmvwGMrmscsHiQMI8C0AkdEvTlXkO2HM5Ta35NbPUpCJg6YQ5/4gaWb9subD5eS9BItsyNuCC/wkA2bdCFQrDyzIPhiy0jfQXwPSzMmjMhqF3MysWMZdO2KR0fD6COjD4ciJPf6Xei2FtrKIEdnQLl0ifs2I7Wk+D+mh+5En/DBFHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: __swap_cache_alloc() __GFP_RECLAIM can trigger premature
  OOM kills
- [Medium] mm: __swap_cache_alloc() applies __GFP_RECLAIM to shmem on
  !CONFIG_NUMA
- [Medium] mm: __swap_cache_alloc() overrides THP defrag policy for all
  sync swap
--

commit b3710a3b9423b62d51979b17bb47cfb66055c91e
Author: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

mm: swap: allow reclaim for synchronous multi-page swapin

This commit sets __GFP_RECLAIM in __swap_cache_alloc() for orders up to
PAGE_ALLOC_COSTLY_ORDER when allocating via vma_alloc_folio(), so that
multi-page synchronous swap-in allocations can reclaim memory instead of
falling back to order-0.

> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index 886b58bea86ba..cc55089c59a98 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -462,6 +462,17 @@ static struct folio *__swap_cache_alloc(struct swap_=
cluster_info *ci,
>  	if (mpol || !vmf) {
>  		folio =3D folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
>  	} else {
> +		/*
> +		 * zsmalloc can store a compressed block in up to
> +		 * PAGE_ALLOC_COSTLY_ORDER pages.  Allow reclaim for
> +		 * those orders so the block is swapped in as a whole,
> +		 * rather than falling back to a partial read.
> +		 *
> +		 * This only applies to anonymous memory.  Shmem keeps the
> +		 * THP gfp mask and is left unchanged.
> +		 */

[Severity: Medium]
Can shmem page faults still reach this else branch on !CONFIG_NUMA kernels?

During a shmem fault, shmem_fault() -> shmem_swap_alloc_folio() calls
swapin_sync() with a non-NULL vmf and mpol from shmem_get_pgoff_policy().
When CONFIG_NUMA is disabled, shmem_get_pgoff_policy() unconditionally
returns NULL, so (!mpol && vmf) is true and shmem enters the else branch.

As a result, shmem multi-page swap-in on !CONFIG_NUMA gets __GFP_RECLAIM
set, bypassing thp_shmem_limit_gfp_mask() reclaim limiting and diverging
from CONFIG_NUMA builds.

> +		if (order <=3D PAGE_ALLOC_COSTLY_ORDER)
> +			gfp |=3D __GFP_RECLAIM;
>  		address =3D round_down(vmf->address, PAGE_SIZE << order);
>  		folio =3D vma_alloc_folio(gfp, order, vmf->vma, address);
>  	}

[Severity: High]
Can adding __GFP_RECLAIM without __GFP_NORETRY or __GFP_RETRY_MAYFAIL
trigger premature OOM kills instead of falling back to order-0?

Under the default defrag=3Dmadvise policy, vma_thp_gfp_mask() returns
GFP_TRANSHUGE_LIGHT for non-MADV_HUGEPAGE VMAs, which omits both
__GFP_NORETRY and __GFP_RETRY_MAYFAIL.

With __GFP_RECLAIM added for orders up to PAGE_ALLOC_COSTLY_ORDER,
__alloc_pages_slowpath() loops through direct reclaim and enters
__alloc_pages_may_oom() under fragmentation instead of returning NULL for
order-0 fallback.

Because gfp is modified in place, the same mask is passed to
mem_cgroup_swapin_charge_folio().  When a cgroup near memory.max has room
for an order-0 page but not a multi-page folio, try_charge_memcg() invokes
mem_cgroup_oom() instead of failing the charge and falling back.

Adding __GFP_NORETRY or __GFP_RETRY_MAYFAIL would let both page allocation
and memcg charging fall back to order-0 instead of invoking OOM.

[Severity: Medium]
Should this override /sys/kernel/mm/transparent_hugepage/defrag for all
synchronous swap devices and orders?

Unconditionally setting __GFP_RECLAIM after vma_thp_gfp_mask() bypasses
defrag=3Dnever, defer, and madvise, introducing synchronous direct reclaim
stalls on page faults even when the administrator configured THP not to
stall.

do_swap_page() routes every SWP_SYNCHRONOUS_IO device into swapin_sync(),
including single-page zram (CONFIG_ZRAM_MULTI_PAGES=3Dn), brd, and pmem.
Even with CONFIG_ZRAM_MULTI_PAGES enabled, ZSMALLOC_MULTI_PAGES_ORDER
defaults to 2, whereas PAGE_ALLOC_COSTLY_ORDER is 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212110548.2540=
976-1-nzzhao.sigma@gmail.com?part=3D4

