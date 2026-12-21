Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D13B606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrioLdoO
Received: by kanga.kvack.org (Postfix)
	id AA4DF6B05B2; Mon, 21 Dec 2026 01:03:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7BE16B05B3; Mon, 21 Dec 2026 01:03:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9931D6B05B4; Mon, 21 Dec 2026 01:03:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3C3216B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:03:45 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8B0E4813C6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:03:44 +0000 (UTC)
X-FDA: 85566948768.18.CC24CED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id C790540016
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:03:42 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lrioLdoO;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797833023;
	b=xzIHCKlZbXnl+io19HTNWAN3s8ABXvqGI+0IdW2jbP0EOpfhFvEN2ZKTIt3vx9IzUFBK96
	8wCsqKucjs3AmrYrCvCgDeSMWEkAfd6MrernwltViVzk2C2zXrnvfupGxxlMK4ZeO/zE81
	OazWSbsAFoWCJsM5HgJts0qoOeTGQwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797833023;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OX/DahgomJ+ePe3LigSv1Bsv5/51zvdxjlbvTA9vPpQ=;
	b=2hgOKMaAs8SNNKTYxij0a7R48awPGQCrlQxhtBBpE4AXVM1wZ8r06/a5lxTBB2YQosKW8D
	XhiGd/O6OoFzqtMALmXnd3HvnJMosBjJghx/mwKWv9JJMrl2q0gBgPFXgycKS7h/yCzscM
	8kIXpZZcNldfLzY8DDnkm7TiYRt8/XE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lrioLdoO;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D87740FDE;
	Mon, 21 Dec 2026 06:03:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6278D1F000D9;
	Mon, 21 Dec 2026 06:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833022;
	bh=OX/DahgomJ+ePe3LigSv1Bsv5/51zvdxjlbvTA9vPpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lrioLdoOgj6oRI7jZHjn1tvAVMHDXNhjdmAmOi3n/nMd1QzdD22xt584A7jDOBvXc
	 SUGNp/yUCO2OmFaaENMMdsH2sdJ2W1oaOWgqGQI9BSHGNi1d7CLuV8nrvXC/mp7UIe
	 U9bEmK33yDaafA07VQumzo1pmI5PjaBUw5QTFoORyGttYS6wJLbFaQcCNr6mSSgXSu
	 QKj7RJR+AhHJvjZy/kbjIV3vrdQQvn4tgf3Ul1ulbULjZKihw7tZdAjr7KwPLULwTb
	 x+ARc6IsRUjYaQwjAy7tUEHLL2cRclLX5wRILiwrhTFVZkm9pcA+/Sv4FQe6wnS+iJ
	 djO2Li2vRB6+A==
Message-ID: <sashiko-outbox-281002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/6] mm/mglru: track folio accesses across memcg
 boundaries
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, akpm@linux-foundation.org, linux-mm@kvack.org
Cc: kasong@tencent.com, hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, mhocko@kernel.org, wangzicheng@honor.com, ridong.chen@linux.dev, hanchuanhua802@gmail.com
In-Reply-To: <20261220060245.11903-7-baohua@kernel.org>
References: <20261220060245.11903-1-baohua@kernel.org>
 <20261220060245.11903-7-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:03:41 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: C790540016
X-Rspamd-Server: rspam03
X-Stat-Signature: hd96xrj6muhzsyxu3zxzjbjqkfhy3ibb
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797833022-942354
X-HE-Meta: U2FsdGVkX19w8q5cCS+ep6wB3NutAQ8mTY2U7n9kV5kSPanlwDh+lJonAzRa5iA+9/yPmd1Nm7diHWmXqQPcB/ATTyWB1Azjr0tAZNJhpyJoFjxbTynJJ1qEyqnwoiWrfFsTBIRXWr0q+7WvB9QBFyN4HrEGJN0QNMGShxlpOy19tZHOAPFRXGI1nzddaI4lZp9sGekbjV45Mpk278UemCOMEYAO6b6McEjirwpra2jTnH8F+klkH/xeqGKuQVpRu7yTmiiojphi3zzMAfHbzrTJsSNNgwhWNmqfWSjgVpe+4I8OkJElr4DajiFKke4P/1q6zeIfYa1thmJ4m57r+D6hPqvYCuhcGmBaGg53gK7yAU+a5Rs1WJohBULfZfuyfCrA5vkc5bTWHd5w4Jn4sf6tcKpMnp7ZFyJwOpYix3IyqQE8fVreCgLWrJRnQtuvDOb7A7Ea7M9lyaqGbn1DJMB5FbNxMcnbclSGSImrGGR498g+/A1CxlBEKioYf/NZMcCDBSHOomtj3WSdYq+ptjUcMHojOokuFU5mlwEZTWp0q+yzRlqrV38jGvlNxVUMURK5HRcQrXscrSVORY6DqnU3BLKkcjlTFu8fuR68t28AfIU296O+dX4CjZMNUqk/b/MXVMQAxst0DJBHTvL9SmK7yj2b9dA7L0KwUHaS65h1om78eTvbEw2HRLbnOGzK/Q+O0rzgXZ1xsh/E8nDH4s/4EhNmj7OkuLmoJiN+kCFszYetEBe82rpc0eMqisVODxSzaT816pp0Dz1qF7GjXOKQywuu4ETwm7StUHyIVJv6h4x7GfIagQPn+XixQxq3KHtUUk/1HMIqwsg4v5K4S3NCOqkiFkewg0nCw2ElQn5l8ciea+f8z5AzY89Qgjj4OtjX2nww5acAhHECdpkqxrirc8GeaSHKmn/FORkGEW6L1I+oTD1qtDDO2aRxkHvo5caJVjXdhlt4SoeoL7R
 2qUdqGvY
 k6eQ9q6nkQw5rzS4p2EaE9aBAn97KAX0nAGkh9dji6m/qBsN555RHleZ/NATIQ8g/Z0gqKgCkr8B8r81KFfL4dSKUjilexCm9Xa0jszlg11VsPVwdDu3/b/Rj4SSxd/Qi/zUqtt2ku/xuP5YtgTcwU3kU+5d+Tk43scv3SYlns01oeE0YjO42Kttls/ZboRzdQG/n3oFwZrNGhXgCHGbQynLJMyDAa3ARuDNUvl2kPKp8SvYuzTV2XR8Ie7O+WWc96vPQheUsKeA4l2W9LALLm9c1Rz45E1tGEdRK+jBj/IoRfjrvK+PgVDuycFp/63BDOsXLoHs3CysARPEOFOQ3KqyIN6FWn7uybddbt2ojW6HAYs+XTSZpM9NB+RX+Dv8nw58g07C5X1gXSzIW+0sWFjLXwqoYu3aRpv7a9YxNOo4IiNiA2pxNPJEAo0f4IFSYSNqY9q83HeavxPNicyPt1BNPcgvivRZPCh+tay3c3ztH22MBTvACQhQxAkQyXEEIcNQlGgNgZJ08/efYcgV27ydXyDEVTxtKVHAUhTwvmCsTu/VO/s9zlf7yk37z7qnuyggwEZDEOzxM+cPO9nO0q7qdhb2oe/Si5moQnnri97BcISL642PB54jdFWG0nihfpYC7SS1HiR77GHol8VAoP+RzEQxLSMn1oiHWaggwl7kwnPn46FmUGF2NM0nl+/F6fwlxIA0anJAPeiSCEg/Z7+P9ibZoZ7ICuKuIL9P3/8Z1faMKzzRNEtGVaeqE+Rfc4tfC2Vc/QzcJEtT8EDij+aqyDYaxIi71pKaYLPS44p2+3YbPpczTM6UKiw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: cross-memcg MGLRU promotion bypasses cgroup reclaim
  isolation
- [Medium] mm: cross-memcg young counting saturates scanning memcg Bloom
  filter
- [Medium] mm: unbatched cross-memcg folio_inc_lru_refs() atomic/stat
  work under PTL
- [Medium] mm/mglru: cross-memcg updates bypass walk->batched breakout
  in walk_pud_range()
- [Low] mm: outdated multigen_lru.rst docs say walkers ignore
  cross-memcg pages
--

commit f79007c2967f88580a9d7271f27a08619778b94c
Author: Barry Song (Xiaomi) <baohua@kernel.org>

mm/mglru: track folio accesses across memcg boundaries

This commit changes get_pfn_folio() to return folios charged to other
memcgs and falls back to walk_update_folio(NULL, ...) for them so MGLRU
page table walks and look-around can promote shared folios in their
owning lruvecs.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 9c422f7594de0..300d822c407f2 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3792,7 +3792,7 @@ static unsigned long get_pmd_pfn(pmd_t pmd, struct =
vm_area_struct *vma, unsigned
>  }
> =20
>  static struct folio *get_pfn_folio(unsigned long pfn, struct mem_cgroup =
*memcg,
> -				   struct pglist_data *pgdat)
> +		struct pglist_data *pgdat, bool *cross_memcg)
>  {
>  	struct folio *folio =3D pfn_folio(pfn);
> =20
> @@ -3802,8 +3802,7 @@ static struct folio *get_pfn_folio(unsigned long pf=
n, struct mem_cgroup *memcg,
>  	if (folio_nid(folio) !=3D pgdat->node_id)
>  		return NULL;
> =20
> -	if (folio_memcg(folio) !=3D memcg)
> -		folio =3D NULL;
> +	*cross_memcg =3D folio_memcg(folio) !=3D memcg;
> =20
>  	return folio;
>  }

[Severity: High]
Does promoting cross-memcg folios here bypass cgroup reclaim isolation?

In mm/rmap.c, invalid_folio_referenced_vma() ignores references from VMAs
outside the target memcg so another cgroup's accesses cannot keep folios
charged to memcg B alive during memcg B's cgroup reclaim.  With this
change, walk_pte_range(), walk_pmd_range_locked(), and
lru_gen_look_around() call walk_update_folio(NULL, ...) ->
folio_inc_lru_refs() against memcg B's lruvec without checking whether
reclaim is global or shares a cgroup hierarchy.

That promotes the folio to memcg B's max_gen (on the first access when
mapped with VM_EXEC in memcg A, or the second otherwise) and raises its
lru_refs protection tier.  When memcg B later enters memory.max or
memory.high reclaim, scan_folios() skips max_seq while sc->priority >
AGING_PRIORITY and sort_folio() moves promoted or tier-protected folios
out of min_gen without isolating them, so they never reach
folio_referenced().

Memcg B is then forced to evict or swap its own private working set
instead.  Under concurrent aging scans in memcg A, shared folios can be
re-promoted as memcg B's max_seq advances, starving memcg B's reclaim
and risking premature cgroup OOM kills.

[Severity: Low]
Should Documentation/mm/multigen_lru.rst be updated as well?  The
mm_struct list section still states that page table walkers ignore
misplaced pages left in the previous memcg when the current memcg is
under reclaim.

[ ... ]

> @@ -3901,7 +3901,8 @@ static bool walk_pte_range(pmd_t *pmd, unsigned lon=
g start, unsigned long end,
>  		if (!test_and_clear_young_ptes_notify(args->vma, addr, cur_pte, nr))
>  			continue;
> =20
> -		walk_update_folio(walk, args->vma, walk->lruvec, folio, pte_dirty(pten=
t));
> +		walk_update_folio(cross_memcg ? NULL : walk, args->vma, walk->lruvec,
> +				  folio, pte_dirty(ptent));

[Severity: Medium]
Can calling folio_inc_lru_refs() for every cross-memcg folio while
holding ptl cause lock and cacheline contention?

Passing NULL as walk here (and in walk_pmd_range_locked() and
lru_gen_look_around()) bypasses walk->nr_pages and walk->nr_activated
batching inside the ptl and lazy_mmu_mode_enable() section.  Each
promoted cross-memcg folio executes per-folio folio_lruvec_live_get()/
put(), two unbatched atomic RMWs in lru_gen_update_size() on the owning
memcg's packed lrugen->nr_pages cachelines, unbatched mod_lruvec_state()
and mod_zone_page_state() updates on active/inactive transitions, and
potential retry loops on concurrent max_seq updates.

When multiple CPUs concurrently age different memcgs sharing libraries
charged to one owning memcg, this causes cacheline bouncing on the
owning lruvec's nr_pages and longer ptl hold times against concurrent
page faults.

>  		young +=3D nr;
>  		walk->mm_stats[MM_LEAF_YOUNG] +=3D nr;

[Severity: Medium]
Should cross-memcg folios be excluded from young and MM_LEAF_YOUNG so
their PMDs do not saturate the scanning memcg's Bloom filter?

Counting foreign young folios into young makes suitable_to_scan(total,
young) return true for shared-library PMDs that contain no folios owned
by the scanning memcg, so walk_pmd_range() carries those PMDs into
mm_state->filters[walk->seq + 1] on every generation.
lru_gen_look_around() similarly inserts pvmw->pmd into lruvec's Bloom
filter based on foreign young PTEs.

Retaining non-reclaimable foreign PMDs in the fixed 32K-bit Bloom filter
(BLOOM_FILTER_SHIFT =3D 15) inflates false-positive rates for unrelated
cold PTE tables and forces repeated ptl-locked scans and Accessed-bit
clears across generations even when the owning memcg has no memory
pressure.

[ ... ]

> @@ -3971,14 +3973,15 @@ static void walk_pmd_range_locked(pud_t *pud, uns=
igned long addr, struct vm_area
>  		if (pfn =3D=3D -1)
>  			goto next;
> =20
> -		folio =3D get_pfn_folio(pfn, memcg, pgdat);
> +		folio =3D get_pfn_folio(pfn, memcg, pgdat, &cross_memcg);
>  		if (!folio)
>  			goto next;
> =20
>  		if (!pmdp_test_and_clear_young_notify(vma, addr, pmd + i))
>  			goto next;
> =20
> -		walk_update_folio(walk, vma, walk->lruvec, folio, pmd_dirty(pmd[i]));
> +		walk_update_folio(cross_memcg ? NULL : walk, vma, walk->lruvec,
> +				  folio, pmd_dirty(pmd[i]));

[Severity: Medium]
Does skipping update_batch_size() for cross-memcg folios bypass
walk_pud_range()'s MAX_LRU_BATCH breakout?

Both walk_pte_range() and walk_pmd_range_locked() pass NULL as walk for
cross-memcg folios, leaving walk->batched at 0 even while doing heavier
unbatched per-folio work and keeping those PMDs in the Bloom filter.  In
walk_pud_range(), yielding so walk_mm() can drop mmap_read_lock(mm) and
call cond_resched() checks only need_resched() || walk->batched >=3D
MAX_LRU_BATCH.

For a process with multi-PUD active cross-memcg mappings (for example
after memcg migration or with large shared file regions), a thread
sleeping on mmap_write_lock(mm) does not set need_resched() on the
scanner CPU, so walk_mm() can hold mmap_read_lock(mm) across an entire
P4D and stall concurrent mmap, munmap, or mprotect callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220060245.1190=
3-1-baohua@kernel.org?part=3D6

