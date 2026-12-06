Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36B55606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNGbdxZN
Received: by kanga.kvack.org (Postfix)
	id F21F56B05B3; Sat,  5 Dec 2026 21:34:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF9DF6B05B4; Sat,  5 Dec 2026 21:34:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D73876B05B7; Sat,  5 Dec 2026 21:34:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B423E6B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:34:49 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 30F42A0587
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:34:49 +0000 (UTC)
X-FDA: 85511990298.23.AE6E536
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 867B9100007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:34:47 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNGbdxZN;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796524487;
	b=jZxr2EEaiIAra0CR5/EPORdV6LkyGHiUVq4/hSZFgIxYK/qk5BN+qaoExln4lqloDHNJtV
	vQvDH+VanDe9uq7av7dsmAeiW0YREZ93O9htXUUXcdQK7sLoYcmrHK1Zv2QrfkjTbzOOR9
	ipZafAINNPlkvLQYHC+X9CNpi6kEbZ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796524487;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jbwjfc/Js8onY8YnENdvbI3ag8DqktglHUjkqrf2rpM=;
	b=d5rJPrgi7K8N8wV+Kn2W/FocQGRvdpI2nxQD2jt7f2ENl+q1DdZ4V+04fQu+79gN2FEUpv
	IbX4N2xl4cibPe86CzNELQ29cPgIE662x8zyf+PxFXm6qkZ9rV554YnDZ0jE0CSIVzAKpy
	8pNmiPFpAt65c6Wkv971bOp6jXjHv+Q=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNGbdxZN;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CDE4C44DDB;
	Sun,  6 Dec 2026 02:34:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56441F0093B;
	Sun,  6 Dec 2026 02:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796524486;
	bh=Jbwjfc/Js8onY8YnENdvbI3ag8DqktglHUjkqrf2rpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eNGbdxZNttpryRA8qj1wrUvdyO006kRmcG9wZ1m4vz6pj1xbvZVz6FHii6B7qz/Kq
	 xeKT5pHKvdTamxh7BHfDiBITqoZgfiJiq0K+zhX3OhHGozg2z23llfwVLwtpGLmHxP
	 XUYHv/34NIdNvCt9dgWAQ3+oqJ7w/e5gBN1eFornHhzZ03YLURsji8U/Duz8TQqIbv
	 62CNiGYUuucZaMaH/JynZavgkBug+SbEYHV+9ankghOmRu7sfPkgiwghIUfOrzffEQ
	 /vpczMNps67RxyDnxpANlDeFNjSaqok20y/uWGOf9ZqNpJTbZwQvFQmmSycCYuuHOv
	 MoW4R9d6kaoZQ==
Message-ID: <sashiko-outbox-252069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND RFC PATCH v5 4/4] mm: swap: allow direct reclaim for
 synchronous multi-page swapin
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
In-Reply-To: <20261205023024.3718932-5-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
 <20261205023024.3718932-5-zhaonanzhe@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:34:45 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 867B9100007
X-Stat-Signature: fw6buxwxpn6swimrxi3b48jj4f854qbz
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796524487-236890
X-HE-Meta: U2FsdGVkX1+ZG1/hNnWar2MUQA5BfGI+D2HRw6wUbmLxOwBDuoi4W9ECXCTRRCcGQWvcxh2GlEnYJDBD0U4cU5q+PYYluSBfQf6bCVD0EbMFTiD+/NrpmJoetZc4MYK/24SmpwEAEjVNYPYpqGfn2NWY5/L4I9fugVoBl4DYCi8bJ507bkTl6rFVZ3/unOW3G2c/xy/XazHNTPUEiL+yVTLl07WBl5u/TljBcEXoqEA4ya3oE8o3Hs96LM/PuS+l1AVWpK8jjacG02Fzj6acMNTAiGyBrAf61eOXO3kOf0QAUhN5te1p/+x8MDzV4rlXCKP4Ad7wHvPprwAbM29RrmPJlJ4BLIu8iaZE/49xXZz5eOCqzgZwmJQJsLGatljORWOtT4cJ7Lmq+8kWWZsoqoozCty4f2rIblHesHctOpg/+mDmKLDBfHQCkjeOXyIXmDcgNUjqwCu7gP0DOF1adQxnO5WLD3JuSw5+PfIcURADCAaPeEpCsWi67w7c5psnvA786V62n+9B+31VU3IdtOTeuLLwhRghTSzpZwnNawY6sU5e8GvRxUzpg1Ao2mn0Op6FJtxRYWuYux/z3GZwnX8U7ZvPea/4wIk9eAEcyxrJqHaE46UTZA4notYm2/v3vYMVMai1Wgxf72/HiWxPcWF+n381NF7INUe42exZJj18eavXxHKEQS4ByrVjpoaxmWQ43wmJ2J3+7WKuqDidqf8WV9gYA9WNE2MGEOvSVCAP6hSE6gpkHM9DL1GI0qZm0lNwqukhM4Hf3H3dvZ2azxFWUKvGozPP8BlDmsJ6nHc+Z2e63REv/G0W0cxlW6ilI8+EccQP/xlfWESswQCznTqFm0P7g0xuZm7jCCQqcd3lRbp7c7hT1KMg3YVO9lgJ73dxLeB1y+uNaT3P9bp8qMwSJC9pq/ArljDmdY0d/zXX026tVp42CEL7BBreiJ3cAGbiQ5Ffga9f96vzkEi
 Usn02iGO
 OHlayj2teGIqQYx5aSl3i00MgLH5fh/gzZ56bj1bLqkWC0CXIZqeMemyKkoRSNOtsZs2dKCiuqUKJV+RzCCL1xWRxATwpw161b3w37DnvU5M7o5u8wIYS6SmnGRWYnb6sTCduOjKoA52oQTEVV77rF83fQPbgCT51hzIoM1JRJEpyt17XBN/G3B/Bo1IjyWqGFipknBKACbZo7b4GWAJpIEugbzwvW17ttg+48658PDUFi46x1WiaGrHc3iFH/GAbFD0+P4R1Pw5RhIkXgbym41xUamI1zGrMuuSwokD1r4UkCnF4x9lbN/hUATVAOqx5u+83ffO1kWRE9SMSp0DYdlWqn95Skn1euEpNNgBoBedMtfSWKqd8juvofm/KrxqgOrIHQ7kwoxwDIOxxlCK23+KS6ZdYHLg6c07dpwUCmtI8qa/sTvQByszA9/R/BPvZoSqdlwYVEG0vC7rS8BiLXs7oyRnO8LKcNTDxJOHR0KVaJQZPCAaHpnNVeu8XMy6BeiJUq1fn+4qYjEnNcXfJv98+xQjYm5q5JTQ6l1QZQ0QvKxzi7ufzE4u1IpUdK6N+UPiyG36vVMqDS8ReIzXy/6Yx/eQjnUkn/BZt78gHBMsGuFVkBQ23uh4pr6zLfcy22heJEE6k8Bwh3mhfthLucx4NA5yLzct3PMOw4Tuc/R0rV6xYaC/uAcrcbAdROjNx0ZDeFPtWdO+1fj3f9QNbu3xVNqORS7EvLHotgHLnFilIW1fG9kMfA0BAoqZi+rBFOMNfn5Z+xYoQJnrWo3GjuQ0bVUHoecCZcs+1ylwLOXsanp+Qw27gu4pQK6fO5Nz5Uxaw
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
- [High] mm: __swap_cache_alloc() overrides THP defrag policy and leaks
  __GFP_RECLAIM
- [Medium] mm: __swap_cache_alloc() forces __GFP_NORETRY on
  MADV_HUGEPAGE swapin
- [Medium] mm: __swap_cache_alloc() hardcodes order 2 and skips NUMA
  shmem swapin
- [Medium] mm: swap: order-2 GFP override in __swap_cache_alloc() skips
  NUMA shmem
--

commit e5465a1410b4bbd97a4d939989afee3dd31d2391
Author: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

mm: swap: allow direct reclaim for synchronous multi-page swapin

This commit adds __GFP_RECLAIM and __GFP_NORETRY to the allocation gfp
mask for order-2 folios in __swap_cache_alloc() when allocating for a VMA
fault without a mempolicy.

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

[Severity: High]
Does setting __GFP_RECLAIM here override the THP defrag policy?

With defrag=3Dnever or default defrag=3Dmadvise on non-MADV_HUGEPAGE VMAs,
vma_thp_gfp_mask() returns GFP_TRANSHUGE_LIGHT to avoid stalling.  Adding
__GFP_RECLAIM enables both direct reclaim and kswapd wakeups, running
synchronous reclaim and direct compaction in the fault path.

Mutating gfp in place also passes __GFP_RECLAIM to
mem_cgroup_swapin_charge_folio(), triggering synchronous memcg reclaim and
drain_all_stock() instead of failing fast to order-0.  Applying it after
thp_shmem_limit_gfp_mask() bypasses the caller's limit_gfp as well.

[Severity: Medium]
Can unconditionally ORing __GFP_NORETRY regress order-2 swap-in for
MADV_HUGEPAGE VMAs?

Under defrag=3Dmadvise, vma_thp_gfp_mask() already sets __GFP_DIRECT_RECLAIM
without __GFP_NORETRY for MADV_HUGEPAGE VMAs.  Forcing __GFP_NORETRY makes
__alloc_pages_slowpath() and try_charge_memcg() give up after a single pass
instead of retrying when reclaim makes progress, increasing order-0 fallbac=
ks.

[Severity: Medium]
Should generic swap cache code hardcode order =3D=3D 2 for zsmalloc multi-p=
age
compression?

CONFIG_ZSMALLOC_MULTI_PAGES_ORDER is configurable from 1 to 3, so when set
to 1 or 3 the actual zram compression order misses direct reclaim while
order 2 triggers it unnecessarily.  It also fires with CONFIG_ZRAM_MULTI_PA=
GES
disabled or on non-zram synchronous swap devices like pmem, btt, and brd.

[Severity: Medium]
Why is the order-2 adjustment inside the else branch of if (mpol || !vmf)?

shmem_swap_alloc_folio() passes the policy from shmem_get_pgoff_policy() to
swapin_sync().  Under CONFIG_NUMA=3Dy, shmem_get_pgoff_policy() always retu=
rns
a non-NULL policy via get_task_policy(), so shmem order-2 swap-in takes the
folio_alloc_mpol() branch and skips the override.

Under CONFIG_NUMA=3Dn, shmem_get_pgoff_policy() returns NULL, so shmem_faul=
t()
enters the else branch while non-fault shmem swap-in still skips it.  Moving
any gfp adjustment before thp_shmem_limit_gfp_mask() would keep NUMA and
non-NUMA shmem behavior consistent and preserve the limit_gfp contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205023024.3718=
932-1-zhaonanzhe@xiaomi.com?part=3D4

