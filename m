Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CF29606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxNyY1n+
Received: by kanga.kvack.org (Postfix)
	id A99416B05CF; Thu, 17 Dec 2026 15:07:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A70DE6B05D0; Thu, 17 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EB326B05D1; Thu, 17 Dec 2026 15:07:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ECCC66B05CF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 65B608048E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:41 +0000 (UTC)
X-FDA: 85554560322.14.9170F8F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 95025C001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lxNyY1n+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538059;
	b=y+b01Zkmwgz/1MrBnABjwqJitl2W7OkzL4IQn1kmJy2zMbeyFWBwROIklsPObunoJ3x09Z
	ZJH5D4HoDju4x64kOQwqexMZ4ewII0K/zFYCYnyVFOIYNzV96axUAbYu9oFDgOhfFCr7fm
	N/lmhdsWrhsj/I9J7z4wtkADq/4sTr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538059;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y4TxnBFLY3Xz2ZM5sg4VNsQyYa8aowJ1Cunx65hEhTA=;
	b=JOqf7NPO7wqhsJbSC+zXO28SIoG1p+eSoMwkBiyqu45ik86Fu9uIYgoEvHSNP4brnPbHYc
	/GBCxIFa19gzoCon2Drn8B526Vksj7DN3NH9qbcuCPCd1sWQYLjMC6CDQ4/k3UP6ROmP69
	1AurcppNas4J3zQvUpQJmfAXdQ+Zdjg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lxNyY1n+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B5846247D;
	Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6083B1F000D9;
	Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538058;
	bh=Y4TxnBFLY3Xz2ZM5sg4VNsQyYa8aowJ1Cunx65hEhTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lxNyY1n+TY86aFp+88yQg85ik9leu+mK7gzdmEqXisR9xrvVppO/76fbpTnOPblyn
	 4QdLGo9nnMQ/6+bRMsLgU0oknJgDy20HKvBWXd8B/gBa/eHERjonLx1QvtiqLP0JSy
	 D8XV6pQQdLY5U6A+niyFJJTL8IuU0LEoOW3I/GVBwWO+mFuXjgafxiUdAtSfybamj/
	 gCNgb92vwMn0kOnsZ8Nbt7xHNkQkJbHiako1cx/RLge7dURZnYmauQV3Ofj8hMjoks
	 t0cJyyydFpzGEeV9PdZJ7LE+bL4FnaQnyUm5Ily2PwohyLhqimLL54gJTZFBiChLJS
	 7A9EgDMxHHRvw==
Message-ID: <sashiko-outbox-276125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:35 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: chkn76kgebe7s3kppmgfngoe731jcxjg
X-Rspamd-Queue-Id: 95025C001A
X-HE-Tag: 1797538059-187188
X-HE-Meta: U2FsdGVkX1960fYW5XUVof1F/T622y52/JltVMEWrN2gZPUGvRMaBwX6AkaD175dJPrAyKil3LGaLI/frAuWdP7uiRjFnjPqJCHkXYx6KwTkJY2sA2nR0kmof3IwFZOVymTwd03ASWAX00xLJaJAFNMHZlz+Uky7XkciZS7gXKw43bpFPUx3thWzLYSDvys4eZEzXtvpjizQEcSvMj8oFWhFSkt79gYg+9M71qKeBrpqd/cEfNvfeLeTc5CrSGSzJ9osuudccQGDiKfcoZHDTdB1VD5c8S44rcsa9BKPT8mwQ2qsoG1alFE9pqXYTxaH2XS2HCvIG3Gj9/bEgQksmQCyGFnnfGqQtnLJ9B7Uy3yq6qN7o/58RcwlmFvhN85fUscoK4am6OYV/g5pKA0tjF5vSPD8gaLi7jUInCrZ7Wyhr2NpZOWLec6vTu3qfwZMoMADCep7oby1pafa0C99cGWPYaR9COgUJVM1P75QrkbxVhsaFen2wGaCMTpsDjyZA0tTHxAt5PmHKvcsIBKYkmcWeDeRRBof3ZBQ5xZb9q0YLVU4ucqjJdWguux8Ctw/5jBNKeRqv7p62LNLLdFgzfXmStLpYzBy0PIGmFSJKTZr/LlZ0YKKibfifa3oFzNaqgMexfgq3i4J+KB3wPtnTBDlICtrl22llXvrlJOf7QgsS/eXK1mnW5ouQ4zG5q0gVWnmV0X9x9PYIRvXOJRIJxSmw5DGmI/yvPr34jxGlLBYgvj5ooaeBwFxPnv+NXmo/lsGP75inQGaFQ8l0qJbqNmF4ewwR6PbTn+cU1mIxOypCQy5bJ5n4giAvO2k15bRZiz7vgBghtZ/vACaxCD/7At5GPAGX5f4WEXdJHkq7bxGANTqIAvj9xglrwGUBR1Ws7/aw7Yv+UGzj6LUQPudnkqyb+N9vCFRtg/oJy++U6/ZNCk9WKU8uC01oAWEUauF+ZScQbwm2uxC0PbTRNq
 FgnjCcGd
 FpsAvIE8UQ+5kcFs7VMVGavd6b348Y7VqOMfRJi0RlF8JJcQMxwUu0uMZQThFCdFBZjw+SWiIzW3nPhUKn7SclgwYtHhbf4V4EGi+r7vbyg0WubkVTzV/uTrBZXvXIvEpqd/T9mor9zE92c07kpY+9loHlmLgEMbpuZY8wnkWKrLnbmivZNiELvhSFCR63gAYG3zJIsfQ8hXUaQCG/lDq1K7fKL4IjTXtNXdv7CmxVOEJy9je9yifBluIv1+feYo51KTc/IdOmz6NqmOKOkPrFV2n/Y3YmuhpaOrvitmts4BeDmlv0t8X4kuFU4pfofaO8s5SA1tQyyrNVQBNbr9dxX/YjsAOtyEp1iJYdAxo+WLaEp5PrtVcAZnwA8W+ZkpMcSlGCvHrkeDJBjhW2l2A75562hEeuGds1lcUZyJJdnoF37uIWGn0ZW1aZapnTXvg3XNRA1G9J5+RJfMVH3dQ/TqhAIieDmW2DP4AFkbHzdTYYH765hQ6D0f97hHB/CTSWE1oqPdQknoOMRcmW96Cj6JoAghcqp9FChfMJDlW58P4AmffXNU11qNBRATYTIQmzuuSqws0IWuIXqPgqJpRlbcr8sjM9aIGh4qk9z5M0Q0KHAnts8p5ziHJKCk28sUZ0n8BChRJUM/6UYxQX+nPwu5UR5DzyvZDbs6VtbTLbz0O/Xv7ax851vDgbE3tw5ylSbAnFRRrzhYUbBg86tt/VFlxXoLRd3aRWg5gpCZfW4WcYxIt6jeOUl39iWZqINMuRn6V3Mj9Z7Ur1IYdyWtLZil5OsSqB7f9N9NTsCG0wlH0WIj6PMYg0WisnGK9DRNmhXGoVZ1lssLSEalhEYffZsNOHdUVgrw/0OFfwHsAJ5E0qBI1nUuTYcyLBuBOSW2DUuEp3DTgpoHoVDexpFazrT5LIZL9IrGtl9VSnucV/jsirjJ5BO8cquaAVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: non-atomic __SetPageFolio() race in
  memfd_luo_retrieve_folios()
- [Medium] mm: duplicate tail-page pass and un-hoistable loop in
  page_rmappable_folio()
--

commit 67f268e3c05aa827b62f509390a5bc69ca92d30c
Author: Zi Yan <ziy@nvidia.com>

mm: add PG_folio for rmappable folios except hugetlb

This commit defines PG_folio along with PageFolio(), __SetPageFolio(), and
folio_test_rmappable(), sets PG_folio on every page of a folio in
page_rmappable_folio(), and propagates PG_folio when splitting large folios.

[ ... ]

> diff --git a/mm/internal.h b/mm/internal.h
> index 23c6b6d19b6af..eba5cff203763 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(str=
uct page *page)
>  {
>  	struct folio *folio =3D (struct folio *)page;
> =20
> -	if (folio && folio_test_large(folio))
> -		folio_set_large_rmappable(folio);
> +	if (folio) {
> +		int i;
> +
> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
> +			__SetPageFolio(folio_page(folio, i));
> +
> +		if (folio_test_large(folio))
> +			folio_set_large_rmappable(folio);
> +	}
>  	return folio;
>  }

[Severity: Medium]
Can __SetPageFolio() race on page->flags.f when page_rmappable_folio() is
called from memfd_luo_retrieve_folios()?

Unlike callers using page_rmappable_folio_unfreeze(),
memfd_luo_retrieve_folios() calls page_rmappable_folio() directly on a
folio from kho_restore_folio().  kho_init_folio() already runs
set_page_count(page, 1) without PG_reserved, so the folio is live:

CPU0                                CPU1
memfd_luo_retrieve_folios()
  kho_restore_folio()
    kho_init_folio()
      set_page_count(page, 1)
  page_rmappable_folio()
    __SetPageFolio(p)               memory_failure()
      __set_bit(PG_folio, ...)        TestSetPageHWPoison(p)
                                        <-- PG_hwpoison update lost

Because __SetPageFolio() uses non-atomic __set_bit(), it can clobber a
concurrent atomic flag update on any head or tail page.

A concurrent PFN walker such as do_migrate_range() can also succeed on
folio_try_get() before the loop finishes and see PG_folio missing or only
partially set, with no release barrier ordering the stores before
_refcount becomes non-zero.

Restoring KHO folios frozen and unfreezing them via
page_rmappable_folio_unfreeze() would close both races.

[Severity: Medium]
Does this loop add avoidable hot-path overhead to every rmappable folio
allocation by reloading folio_nr_pages(folio) on each iteration and
making a second pass over tail pages?

folio_nr_pages() checks PG_head via a volatile test_bit(), while
__SetPageFolio() runs __set_bit() (asm volatile with a memory clobber on
x86).  The compiler cannot hoist the loop bound, so even order-0
allocations reload folio->flags.f and branch repeatedly.

For large folios, hot allocators such as __folio_alloc_noprof() already
sweep all tail pages in __prep_compound_page() right before
page_rmappable_folio_unfreeze().  A second loop re-dirties every struct
page cacheline (32 KiB for an order-9 THP).

Setting PG_folio on page 0 first and branching once on folio_test_large()
with a cached count avoids the repeated loads on order-0, and folding
PG_folio into compound tail preparation would avoid the duplicate pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D13

