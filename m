Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ED19606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/BZh0wt
Received: by kanga.kvack.org (Postfix)
	id 384406B05BD; Fri,  4 Dec 2026 02:23:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35C5F6B05BE; Fri,  4 Dec 2026 02:23:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 223B96B05BF; Fri,  4 Dec 2026 02:23:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E580C6B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:23:25 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 69FC5120284
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:23:25 +0000 (UTC)
X-FDA: 85505459970.18.1171122
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id BDE02A0002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:23:23 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J/BZh0wt";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369003;
	b=E0bRzAXnDqIXQuljRv01YiDHBVQiOahQrIH71YPXDjHfqPoEBJGKidgimjykT73muCLty3
	18Hz9nyS+2rCYCxNTj/cdjz2GkAUEhxc8nUs09UzLBPJ2XYvEMAuLmHxH1AGH/0/uyuvAT
	prkNj7rIzBciUKyTxZhdSj4HxoBwFa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369003;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2czK+pyoEnVpvTMgzsOJO/a8qffGLhZY9beUeRfwexU=;
	b=RYi6+AOVLotER2Eoyr+qWMGk7gswoC3GXWghK2R/h5StS4T9wb5Puo/td7YHbX1a6ohSAw
	GQqEUgeg9DlbR31x68nsVNoQslEu/aNdSMKzyOAQuhr/z0lwzBqCFWbYU5Obry1jnGi+iH
	f4hh7N6md2qsjkOpEvqaY8sg+clGDyM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J/BZh0wt";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D57E419DE;
	Fri,  4 Dec 2026 07:23:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1FF71F000C2;
	Fri,  4 Dec 2026 07:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369002;
	bh=2czK+pyoEnVpvTMgzsOJO/a8qffGLhZY9beUeRfwexU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/BZh0wtyGtcXRnuluWVyiW1luTx0z/iFJx5zV4WnDoHaze3g1bFucCqveksoA/qJ
	 cfaifxcck9PEQXYmaqKn53YdE2cYt0q1MTD84btXaSTixS6BT4K7eHjnbiO3VePJJq
	 RXfZC9A8Qw2Dfegwag4Olekbul7KBC4Qg1ez2EsP8SPmyST1LxybQDuVc87OD00Fq2
	 vSLjilfFzBrzqHaWGu9l5CYF8PEMOYxKlWYJmM3q427Xexq+FrB2a4jXNmWeZ3iBad
	 r9N6a0ahqJZnR4Y5wQCasD2gkj5ULqjD557W9dkI5TXTKarSbPOlan7ucQGQqWjkUL
	 5P2IkzBZ5busA==
Message-ID: <sashiko-outbox-249308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261204065009.1392156-3-songmuchun@bytedance.com>
References: <20261204065009.1392156-1-songmuchun@bytedance.com>
 <20261204065009.1392156-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:23:21 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BDE02A0002
X-Rspam-User:
X-Stat-Signature: dcj5eu61axomnh4bx799r5ysnwi48zj8
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796369003-606463
X-HE-Meta: U2FsdGVkX19sn0aXMh9aVRhKyJDgkalsnZbqq/6n/zdyOmbiDqHlX64dRczAxR0Vfk8mkugHJ3U9rcoN+oCpOVlFOSKORs1NAsngteCCSzl71GmwZaCIykSHQN6QJCBL7W9ySFGB3aCtHsU7mb00Hb3C6IaCQMB+oV4Bwj+ahSgIxUs709gBNLeBCBrqjj2PwxJTUfikas68P5+i/kHqY/ACcKh024amXdoAxYzLcSWcgzXxXBVKmKMkS92L+kbgOTVMTynUDBr1w+2q7syco1rIdSMyeGFxL0EOdNg8zGxPphOJT/OUrjQtNmeNDX6QYqukuzRX0aD7LQtwv7NnjpN6XgF+vL0qpoxNwneKoEArVqGJFLMTofikncQbxPBH4m7y9DhPOnReDZiuiGCrZzQPMyqpr1WmxIea6gCRWnGMuWEEYdLvXHD6oBWmG5uGOiOg68FthtUWmw8w6CBp1I6iq5BeTGAWb8JyBwV1Q3Q5DHmKZf/UzTPyuiDEofU76Qwmkmjmb+YBB9Ik4YRJPA9p5tTI9KEMMq8rdGc2S0sxZ925dQEaq6UFg92Dd4BTxUDTXjxsQjVzyehH9v+skEaAwhBo5j6uL1nXTHyaYchFNkAbBZUZadfLbqj5u04tCZ0Fq/Ik0YhRIDMah67YCf8N7uzIDv7Xy32V8nEEOBUHXxnGHykwiVaa408DQwWgshe77rrz3cwPyBYbgx8Nhmt2i1IFfO/JrKt5iGKxHvHMIGIxvkinsRdpWpg+rq0TEvMzoAvzej8IfN0pp80SC5Fb8fcPiSo9PM4h58pvNq7dTkaYnwPg1E/S9SKgHF/U1dE8TU2enQkk/BfZdl2Lrqo68rDjVHyy9Tm6eojkqMS96qyOpupqxZ5226JZOPN17ea9Eu+rXAP4uKwcDH+Q0z/NlVYXn1AgyObmp5R6MvuYBvtbTCei7K24vaLxkVaYo6/KqjjjOfAyPxO2Hga
 8aUrCty4
 QS4UXOPT+++gtQrwA4mkrgZPtbDe3zhwEObWyxmbgmKgrRpN9YfmwVFMOaKXKRU2jPMLso6PQKqdsFG5PovCoxCRCFDamSYO1//JfXofST8SkYv3yzGhktceS4umeG8+29IP/ah5kjsh1/wqSnGfkd/qY/CmURUAaBqemo5pZVmIwixmemxyKWLs3qg4aIW5K1yG6VFZRFL6dPJb2BCsGKxKt6T2KIM2pSWcGtKslZaKy0ZdH/5GA7Ad0cv2lZOxYygpKTQkmPhZiGKsKKCPmila4cwq1nqVtaLkCk0fNm9SkaXoIezm44TrQ4NRTh/6XDSauTLKSHcHOWwkLqUDYC9v/yr46yk2Dd1c8Eij9gNBScVnw3ltrJxfXYe5TvDOmO+IylyKFcrDXLfcGoMbGVtu0sypxXwlm+6Iui3ckPuMlanXTgTnc8JztIxWQj7umixYCgQMITLIDBhSLpLrzkK/XPvlnAM5hg27U2orZ8VwzhkxsRJYEbP3kURsevCWtPY07f5bE5Fo2wN10i+EVEMNEQ7vvXy0g65uD+NrM4fblUY8a0D/gt9TYHTSMsHmPItEcVuB9KX5RYyqtg9FlnpSfFvGpAQI5Jav+Aw+AmhPr6BWk23KMrj3XKTXM0qMzJhx4vvcHuoR81oNMGaKg+xT8Sy/omB130C6BBROXYt9RXRNlCnYrJ7GdrKsF6RuZnU3bTZhi5RJKwzJmkeKFcGROlxdOykRT3ep82hlVWaEnvrqIkzKDOQvZEt2LJW2Mb8nsWgPZ+8RtPIDCqqxHzr+0PpXlPG+dF+dcCpTx9tQuPSPyzdYkoBVPeIBQ5ZeCfoy4n85IUOoEef7Ce+A9TAD8boEwZsbxGKrv8lU/DffGJk+plBMANLo3UlVeasApjITYuDU7soqN4PPN3FgqF3EfndjD8Nl75l/N9mBFKjtU2XRLJgZ/T3rhLA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: circular header include breaks LoongArch build in
  vmemmap-optimization.h
- [Medium] mm: folio_vmemmap_optimized() flips too early during
  vmemmap_restore_folio()
--

commit 46c817b207bb4d732145a6484d9eb4524b9922cf
Author: Muchun Song <muchun.song@linux.dev>

mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

This commit replaces folio_test_hugetlb_vmemmap_optimized() with
folio_vmemmap_optimized() across hugetlb and memory-failure paths and
removes the HPG_vmemmap_optimized flag and its explicit updates.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 11ab74970738f..781e5a8a99d00 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -1503,7 +1503,7 @@ void remove_hugetlb_folio(struct hstate *h, struct =
folio *folio,
>  	 * pages.  Otherwise, someone (memory error handling) may try to write
>  	 * to tail struct pages.
>  	 */
> -	if (!folio_test_hugetlb_vmemmap_optimized(folio))
> +	if (!folio_vmemmap_optimized(folio))
>  		__folio_clear_hugetlb(folio);

[Severity: High]
Does folio_vmemmap_optimized() break the LoongArch build via a circular
header include?

In commit "mm/vmemmap-optimization: track optimization state in shared
vmemmap pages", include/linux/vmemmap-optimization.h switched to including
linux/mm.h and added the inline helper folio_vmemmap_optimized(), which
calls folio_order().

On LoongArch, arch/loongarch/include/asm/pgtable.h unconditionally includes
linux/vmemmap-optimization.h.  When a translation unit includes linux/mm.h
first, linux/mm.h -> linux/pgtable.h -> asm/pgtable.h ->
linux/vmemmap-optimization.h skips the nested linux/mm.h include because
_LINUX_MM_H is already defined, so folio_order() is undeclared when
folio_vmemmap_optimized() is parsed.

Conversely, including linux/pgtable.h or asm/pgtable.h before linux/mm.h
pulls in linux/mm.h while both pgtable headers are still incomplete.

[ ... ]

> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> index 227148d116dd9..2e39a6d453e4b 100644
> --- a/mm/memory-failure.c
> +++ b/mm/memory-failure.c

[ ... ]

> @@ -2025,7 +2025,7 @@ void folio_clear_hugetlb_hwpoison(struct folio *fol=
io)
>  {
>  	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
>  		return;
> -	if (folio_test_hugetlb_vmemmap_optimized(folio))
> +	if (folio_vmemmap_optimized(folio))
>  		return;
>  	folio_clear_hwpoison(folio);
>  	folio_free_raw_hwp(folio, true);

[Severity: Medium]
Can folio_vmemmap_optimized() return false before vmemmap_restore_folio()
finishes restoring all tail PTEs, causing SetPageHWPoison() to write to the
shared tail page?

folio_vmemmap_optimized() checks PageVmemmapOptimized() on the first tail
struct page at start + VMEMMAP_OPTIMIZATION_SIZE.  vmemmap_restore_folio()
walks tail PTEs in ascending order and overwrites that first PTE while the
remaining tail PTEs still map the shared tail page and before the TLB is
flushed.

Previously, __hugetlb_vmemmap_restore_folio() cleared HPG_vmemmap_optimized
only after vmemmap_restore_folio() returned.  With the flag removed, a
racing hwpoison_filter() rejection on a free HVO folio can observe
folio_vmemmap_optimized() =3D=3D false mid-restore:

CPU0                              CPU1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    /* free HVO folio, no ref;
       drops hugetlb_lock and
       vmemmap_remap_rwsem */
                                  dissolve_free_hugetlb_folio()
                                    remove_hugetlb_folio()
                                    hugetlb_vmemmap_restore_folio()
                                      vmemmap_restore_range()
                                        /* overwrites first tail PTE;
                                           remaining tail PTEs still
                                           map shared tail page */
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_vmemmap_optimized()
        /* returns false */
      folio_free_raw_hwp(..., true)
        SetPageHWPoison(p->page)  <-- writes to shared tail page

For bootmem-preallocated HVO gigantic folios whose shared tail PTEs are
mapped read-only, this write causes a kernel page fault.  For runtime HVO
folios with writable shared tail PTEs, it sets PG_hwpoison on the global
shared tail page, corrupting struct page state across all HVO folios in
that zone and order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204065009.1392=
156-1-songmuchun@bytedance.com?part=3D2

