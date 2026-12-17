Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33C8D606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/AlQgRk
Received: by kanga.kvack.org (Postfix)
	id 632EE6B05D5; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BCD66B05D8; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 408306B05D9; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 010D56B05D3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:48 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 785541A0465
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:48 +0000 (UTC)
X-FDA: 85554560616.07.EC60ACF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9DC35180005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:46 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j/AlQgRk";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538066;
	b=f9XP/vgv/qGgqDd/GRWOSDyGkq7/yNsnzje9gS7NbCD8RW7Pr7JlF6nm66RUlAr/5rD7qq
	elCgUSZujuO+WQz+ZDCYEFV2y5lU+yMQZRNp6IKqO0MR/NYgbDVyz/WcjV1r+oZ7RNLv6U
	0P34aacvKkUOAA197bwVV/3XdVNh9NE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538066;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9IF8lLtGzFGrsmsff7fha9SCprLngZM1TOzcuK4JaWo=;
	b=UmHnb/GsSMjsAgO6TEi4EDvpYMc28QX5YoVAjbamYPSRm2M0+eHAtAoY5KuVzTLXC1SYz1
	wmM352fPYhh1Hr1c8x0mD+0JPqPQtpluatuC4j3KqA7XdfZTL8fAw5Wqko1/HIGNThRKOV
	wYEiVAOItJfpL59T/X4J0wiir1GZgSc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j/AlQgRk";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D646A45F22;
	Thu, 17 Dec 2026 20:07:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7331F000DA;
	Thu, 17 Dec 2026 20:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538065;
	bh=9IF8lLtGzFGrsmsff7fha9SCprLngZM1TOzcuK4JaWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/AlQgRkuXIRqQr2+uIpu8yFQPAPtrR/5yaUwbvkSWJaOqbUbmdGbnXZXUymdI+1t
	 s4WQLc8IuiosndAuLtRi2ZqsVTazX//U/nGWCDLyOp1fJZPWYkjdezWApSN7p6W02o
	 2Gz+OpGSsAyM5bDOjzkE149ZpjFJiZKLv6O9+hXtsjB/QNjg0/rXK9oOlMQlv2K3vZ
	 Lq4FZ47jdMP82l95gJWHuVHBur6LgvpKULdLCOvP30XD1U7+oigLJDxez8eOskTDY1
	 gYPrUV1khPeoH2EJ1YybE9j0tN/u380CsyFLAQTFhYG9UPWpbZjIai140bzVp5Z199
	 DjmKBYStj3xKw==
Message-ID: <sashiko-outbox-276134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 22/26] mm: skip rmap operations for
 non-rmappable folios/pages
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
In-Reply-To: <20261216-add_pg_folio-v1-22-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-22-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:43 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ywz3nscshpia1dcgg87pfzr1rbjbxc79
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9DC35180005
X-HE-Tag: 1797538066-981910
X-HE-Meta: U2FsdGVkX18RcFR0vJInmP8o90OgnfvS+jNiPM0B8+43kvikU5YQHboKst3DOwWP9qxUzC/b5RSqXXUcvK0Iv5AvTYl5MCZQRcQxLs5gJrLuirN6KZWN22aVrKZ+212+ZCJoh4SLhUd2ORIrAZnO9UnEqLruH8LWIt0e2Lr15i1FhbzMKmf4yH3C4VUnSfmNxbwEKr7OXfcsdVA0AOPdGcG6dFFrrtISxFIe1m55WoDumS7jAWlHGjZzk0b6RgabVbwDi4rkiLoIiWKoTHJ6l/MEtfb9QHxBdwXDvQJg4pBku3zwfi+I2dILpmggABV6dc0/7/8zwJTD+2I1IBj5zaHn4UHcjoGw4URArOta9k8732NyEnSoeNSnZgVvVX9eEPrHN+kjM3Wxj9ZzoWcknEsmolrhZ+2phnc4JA8gU3MXcXyp57efjt4GJAXWxBto67VYNN0pJfdR/4sfsKIu31Y/jzussmAZu2BoYgdJdLVcxaRoa96ZibQzkoOumdk1PjZLGRAeM8EcKBhP08iI2BQ+liy8uX94wsimeJoi6SsP+FpfnD8DisIqnZuLcHRg0WDGWKvvIITUfzsLK9m5KUgyUcV6Hv9hiWdA2xNaLHHMjx/XKtWBl+cFXuC2ItPLmNUL30MPYzyGEPOJl9cqv/Bb1ZdCrAvMLd7OvaARB1i+DFRP2C92m9MCqd2CvAOEueE2j8yrvbTTLYcmwk3h896inBEBbrWoeDZNgJQFdpggo8BDWe3++EK9pi61pbR/lVJxQvoag3MWPzgQA736aPPqmPYaZG1JLdH0Cifk0vrDBvFUt1YylDPyQwOSHvaINNCVHZrWYac/W0CvA3mzS+t/5saUpq88pcTApXe0StOZHk0D2zd26Ua2iwNGbnbydcxSyh3jXETyfpL3zMAzaFScthtZmk1NNTYvL/LZOOkGI3X1oO8p0c8vW8JoeZgy3lw3KNKeQQB+neT/qeB
 PKwNl+5Q
 esAaoPkUgdqUMWkjWYgRJ31JEFn3jJ5aDav/prjipvW6m0a1tn2klNVgVfU9rXUwNV/CuAQL2NWmA9RzQKz9VC8Xfyo1QAIuof2Acrlh8Zr8MI5s5xYAFAEd9CHENyfPRyK8lnMjIfxAXTBKPC/LGYv9e0WOyvTVNixlEXY0CTGXIv3uESWSlqsMTZcv+G4J6VfDy4bOrzj78AHeqCw4i6YgErDwURGtaZwULv07tsqN9CoE1slcK3org6YiCVAx7oZOtAKELCCeJD6DPNzRPKyCmya3NWYkyAF+/jdNWADf2oBztS0v2VI2fQDv4KjkwHIe8jmqt6yTDkcwmmxVRTw9WX34IDAC52HjEQi3h8Hm7/umTrxxSWua5JcYOvbtu7sfDxwBJIF5oG/WrRWkJm6kO4xBvwTBbJnIJr98VUYF+epnbYc58K+1b82WHxORlZ+qqKgvh0TBlcZSClQJwH78LK/TME5aoh6QfMm0MIpg+ycroUmfBD4tjIRl2b2a2xQD3bKoYn//y6q9ZjZvke8Tw6bBF45fx+JowMwVi/SguI6N2QIohFf5Te9LfKiC2T+HRVzY3ucheS/4Tk00WO2nBtI7nG2ivzjkr6BtIchG0BqZH0TFK0ObvkBpBDzewRVRdRgsAopoK4RdQ7X7VPQJqg8sWlA3q0+aRGKNZomUqPWTvu3NwHC6TxzSHEr3yigAjRIcx2KBvqXp75I49TuEFOu/rldL9cHnTImmY1O6lb2nZ63UVyOCofImYhJedQ6UACESZdd+Y0IUsXtuO0ztJhsLd0yMLFgbi/c9oPu5AZV38MqIZiYMh0Zmen32NR8JDnH/0xSuJwiDLtH7oXCjgX3NWeRXW4Tqqz/lKkBs8pvedGKwzQopwWGT6fGFpO1Td
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: zero mapcount breaks folio_maybe_mapped_shared() and
  traps vDSO in NUMA
- [Medium] mm: folio_maybe_mapped_shared() returns false for shared
  non-rmappable folios
- [Medium] mm: skipping rmap breaks folio_mapped() check in
  unpoison_memory()
- [Low] mm: madvise_cold_or_pageout_pte_range() fails to skip
  non-rmappable folios
- [Low] mm: zap_present_folio_ptes() sets *force_flush when delay_rmap
  is false
--

commit 76053ca8cfb2151023bd5151984f2f6d6dc4872f
Author: Zi Yan <ziy@nvidia.com>

mm: skip rmap operations for non-rmappable folios/pages

This commit gates rmap add, dup, and remove calls on folio_test_rmappable()
so non-rmappable user-mapped folios no longer update mapcount, while keeping
refcount and RSS accounting unchanged.  It also falls back to PTEs in
do_set_pmd(), skips mlock/munlock for non-rmappable folios, returns false
from __folio_page_mapped_exclusively(), and updates the mapcount
documentation.

> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 33712dfffd373..7149d263f5324 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h

[ ... ]

> @@ -2155,7 +2158,11 @@ static inline int folio_mapcount(const struct foli=
o *folio)
>   * folio_mapped - Is this folio mapped into userspace?
>   * @folio: The folio.
>   *
> - * Return: True if any page in this folio is referenced by user page tab=
les.
> + * User mappings of non-rmappable folios other than hugetlb folios are n=
ot
> + * tracked and this function returns false for them.
> + *
> + * Return: True if any page in this folio has a tracked mapping in user =
page
> + * tables.
>   */
>  static inline bool folio_mapped(const struct folio *folio)
>  {

[Severity: Medium]
Does returning false from folio_mapped() for non-rmappable folios break
the guard in mm/memory-failure.c:unpoison_memory()?

When tcp_zerocopy_receive() maps a non-rmappable RX page via
vm_insert_pages() and frees the skb, the user PTE holds the sole
remaining reference (folio_ref_count() =3D=3D 1).  If software-simulated
memory_failure() sets PG_hwpoison and exits because the non-LRU page is
not HWPoisonHandlable(), a later unpoison_memory() passes the
folio_ref_count() > 1 check and now bypasses folio_mapped().

unpoison_memory() then clears PG_hwpoison and drops the PTE's last
reference, freeing the page to the buddy allocator while it is still
mapped in user page tables.  That leads to a use-after-free and a
double free when the VMA is unmapped.  Any replacement check in
unpoison_memory() still needs to allow unpoisoning free buddy pages
marked PageHWPoisonTakenOff(), which also lack PG_folio.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 225e0335685e0..e4ee75f6dd5d8 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -1761,7 +1763,7 @@ static __always_inline void zap_present_folio_ptes(=
struct mmu_gather *tlb,
>  		if (pte_dirty(ptent)) {
>  			folio_mark_dirty(folio);
>  			if (tlb_can_delay_rmap()) {
> -				delay_rmap =3D true;
> +				delay_rmap =3D folio_test_rmappable(folio);
>  				*force_flush =3D true;
>  			}
>  		}

[Severity: Low]
Should *force_flush =3D true also be gated on folio_test_rmappable(folio)?

Leaving *force_flush set when delay_rmap is false causes zap_pte_range()
to run a synchronous tlb_flush_mmu_tlbonly() under ptl, call
tlb_flush_rmaps() as a no-op, and flush mmu_gather at every PMD boundary
for dirty non-rmappable mappings.  Checking
tlb_can_delay_rmap() && folio_test_rmappable(folio) avoids breaking
mmu_gather batching.

[ ... ]

> @@ -2548,7 +2550,8 @@ static int insert_page_into_pte_locked(struct vm_ar=
ea_struct *vma, pte_t *pte,
>  			pteval =3D maybe_mkwrite(pte_mkdirty(pteval), vma);
>  		}
>  		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
> -		folio_add_file_rmap_pte(folio, page, vma);
> +		if (folio_test_rmappable(folio))
> +			folio_add_file_rmap_pte(folio, page, vma);
>  	}
>  	set_pte_at(vma->vm_mm, addr, pte, pteval);
>  	return 0;

[Severity: Medium]
Does leaving folio_mapcount() at 0 cause folio_maybe_mapped_shared() to
return false for shared non-rmappable folios, regressing NUMA migration
syscalls?

vma_migratable() allows mappings created by remap_vmalloc_range() and
vm_insert_page(), so shared non-rmappable folios reach
mm/mempolicy.c:migrate_folio_add().  Instead of skipping them as shared,
migrate_folio_add() now calls folio_isolate_lru(), fails on the non-LRU
page, and increments nr_failed, causing mbind(MPOL_MF_STRICT |
MPOL_MF_MOVE) to fail with -EIO and migrate_pages() to report unmigrated
pages.

In mm/migrate.c:__add_folio_for_migration(), move_pages() without
MPOL_MF_MOVE_ALL also falls through to folio_isolate_lru() and reports
-EBUSY instead of -EACCES for shared non-rmappable folios including
[vdso].

[Severity: Low]
In mm/madvise.c:madvise_cold_or_pageout_pte_range(), does
folio_maybe_mapped_shared() returning false now send shared
non-rmappable compound folios into split_folio()?

For a partial-range MADV_COLD or MADV_PAGEOUT on a shared VM_MIXEDMAP
VMA backed by high-order __GFP_COMP pages (such as an af_packet ring
buffer), madvise_cold_or_pageout_pte_range() drops ptl and calls
split_folio() before checking folio_test_lru().  folio_check_splittable()
rejects the folio with -EBUSY, which falsely increments
THP_SPLIT_PAGE_FAILED and MTHP_STAT_SPLIT_FAILED in __folio_split().

[ ... ]

> @@ -5932,7 +5942,7 @@ void set_pte_range(struct vm_fault *vmf, struct fol=
io *folio,
>  			flush_tlb_page(vma, addr);
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
> -	} else {
> +	} else if (folio_test_rmappable(folio)) {
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);

[Severity: Medium]
Can leaving folio_mapcount() at 0 cause automatic NUMA balancing to
repeatedly trap [vdso] with PROT_NONE faults?

[vdso] is a shared CoW special mapping whose pages from vdso_fault() are
non-rmappable and pass the VMA filters in task_numa_work().
mm/mempolicy.c:folio_can_map_prot_numa() previously skipped [vdso] via
vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio), which now
evaluates to false.

As a result, change_prot_numa() marks [vdso] PTEs PROT_NONE on
multi-node systems whenever fewer than GUP_PIN_COUNTING_BIAS processes
map it.  Hot vDSO calls such as clock_gettime() then trap into
do_numa_page(), fail folio_isolate_lru(), record TNF_MIGRATE_FAIL, and
keep the VMA marked accessed so subsequent scan cycles re-trap it.
numa_migrate_check() also loses TNF_SHARED classification for VM_SHARED
non-rmappable VMAs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D22

