Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A6C7606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZLRavXi
Received: by kanga.kvack.org (Postfix)
	id B35206B05BC; Tue,  1 Dec 2026 03:36:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE4A86B05BD; Tue,  1 Dec 2026 03:36:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D3226B05BE; Tue,  1 Dec 2026 03:36:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1676B05BC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:36:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D2604A897E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:19 +0000 (UTC)
X-FDA: 85494757278.11.832BCB1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 118C6100006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:17 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VZLRavXi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796114178;
	b=WN1K73heBVyrno4jNkRN+5XCgYUhg86iglEzgYlooFGBSJ2RppvJMvpsQwVLCT8FcYR4a/
	ZPnM1h2C/oWez/plEkXKlK4CiMcS+C0IMCaKfOrgOqLP45YrzdZAM/x119aRkqY3Fo9bSk
	fdKBqR7R0Fx/tOtI5FlbFcVz3n3tdSE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796114178;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AzQ7yhsBhl4Kjp+0KANbpE0g0CBQG+UsdHDvstrMsxs=;
	b=pKJb0NHzFNYekFoIwgqoQWlapLTUg5okO+7RtgyvhzB2wGnwWeOWBHUUEtuVxQLZSX6Fen
	LaDWKIcM6JDzhOoZRQWElb+h9R8JbZcQR5p2g2qrxyvNQ/S2mAm2iNZjRVxy5Zj1BHACJP
	YV/VvPW8xGS8yFDVDd0HZW7kSSgt0yc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VZLRavXi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D4AFC42482;
	Tue,  1 Dec 2026 08:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2090E1F00925;
	Tue,  1 Dec 2026 08:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114176;
	bh=AzQ7yhsBhl4Kjp+0KANbpE0g0CBQG+UsdHDvstrMsxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VZLRavXi81TvW0MzziCksDlZ/nlXDzt8Bk8mvt0nsWyx8pKD5his6PcbBF1Q3eZuk
	 jgmyAPh+rBWWWTRMQ3BPlGMK2vSqd4kzLNN0e56PAqbwObRYqfFspd0Y7ZT9UwABq2
	 4dUoznVSpEEre21A6lcsqTsllYm2P24dB5OLp8py4gmHfICApJO49m0YZ9RVCjW7jx
	 i6fKZVSdxavBpM6ZqikkwzNzuheSJ1NFNfxM3J4bAU4fdKriDxT5bOo21luRK4/yLW
	 moMsZD3+DCgfHUWiEjbwfk59zADiyVFA9iNvPNRGR+yOW7Jn2B/eu3bytw+ywtteEl
	 taAeiBbJuZaKQ==
Message-ID: <sashiko-outbox-242855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 3/4] mm/volatile: purge volatile anonymous folios
 during reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hirotaka Yamagata" <hiro@pisnp.net>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, "John
 Stultz" <jstultz@google.com>, "Minchan Kim" <minchan@kernel.org>, "Alexandre
 Marciano Gimenez" <raging@google.com>, "Tatsuyuki Ishi" <ishitatsuyuki@google.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261130083407.2669584-4-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-4-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:13 +0000
X-Stat-Signature: ywmj4o6okjh3d8sn8tuiw7ca1oc7io9o
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 118C6100006
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796114177-956597
X-HE-Meta: U2FsdGVkX1+V0FSQ4dK0EvNE2pGq2QrP2/3CKh6XZ7+TC63csoL7oCJciuQ8aw+07/LqQXiSbbfNeTMDAKYBkXf9HIEjIIV4I4xP6uWce/1dXnrEaQTzhoZYtI9MMMla6XYRJqW5GSU51BDCkBCwnQgr3h1h3M3Hi8NQIZhx0myArWr4cLPdZRsU7wBh0hg4KH8cNEUdu0u/+TecrxakJxlacj93uU4KVmREa9Kbhi8Xq0QiNp9fLkD8UtMba0BjILDC3N9ae1TcVNDSivOZYaDqx30nPdbtEonpb/qedzeadcsEcmsiQhbHgkLhsvMtzPItghA4wc3pxu3+zV3fPTKHeOllyG9B4OSGXCZ7EpxEv/wRFW/uP/Xwygcuxl1kNZAs3gHixd/cV8GWQtBqxgsIFaVbx/piBHEYABK8zfQ2MpTyL4Cvutx3Nf/+68+re8ns+XiZ5brv/5E9ofpHeMkIzuyrAl1BFyvYsXs/6icaNghpTb1nw7HNI4VOm6nLcE3ai+fisRqR/d1bNbmD3vYLB30OfxlKU2Oh4b/uKEfNJfxPdP8GE1HO46sz/o1LgyR4TAtR8ZXUSR4RbL9T4Sl/gHIB+Is1pPj4amPmhSj30gIW74CmckNcGhXn59dTGHscvdZytEGiMtdyxUplX/ez2h32YwxtHNJT+aS4BfFulnzxJaAiZxG1inVqKuWYPyOjkA17EdqSp9ArOywuk0iWseHgUPD63vqh1MAWY8MgOI9KPm3yif28SVo+vKSTTof4V+GlobpwSaGkK/zry11DuF3RMZy0bzXp/77T28CtJ+BPJNK3EpcJ5blMEgWtwZpN3cuAVfztu/emfy9NN0h6FxIGh+y0AJjlVGGqA2mAyHhFJCoAN2hWR1bZHanNF57jk36OhNXB+QLcT8DrFHNfnFwFW+W7WGHSLHAvkYjdM+H4PGysGX5uxIrJz5ks14z7PN2HHCSCKOUO/81
 5s+LCBTX
 jK3jhbrYOynrtueVGZ4mAtHGYiPBD+9MLDnenOUX4SfbB2Rrqgnm/NUZOsH7Ly8IAHKgqPN/GrVAlHokfmeiV0RppvvA++vSCq6gqi5l5o/MH6EqvF20qHzuRAa9WRMzXqvZFUrhNd9m0hyCl5SEAnba1inEtCairPN9z70xQbj6qI4Ab3s0xwc1BmfmE/UuDUWjm5odk0LhEYifvo94EEvuDPHswyfhiKP7uvf1M3jDaVAvNvWw+Gh+ZpggbGMiw2a8RD1ZRUbku03OetEado8rE7q5i1opfjN1IFt5ao1Wwc/DnppWtMZfWnlVGA59hJ1qnbfFC5WRk4fQKmpTU36M6cA9hkd8G40t7+BjEFLTJ68jbyT99siFlFBHrFblM0y1vN8gAscuF5RPyLPWFzAZse4ivsjppzvRzNC4GBsapJvGPV52MHFGlT7/fVF5iWUl+aDWtzb4WFs7Am5uIf/Sh4i96nHxFxW/nFMNcRkM1PZZd5RMRuY3AdtdBsTQZ5pvw0t2vFj2G+fBDqGQ4dDcC7+d1ArMku8zB51BaAHlDuppddn4rEcUtv5vtXiRSkMxXHSb5JdgeH2AhRABcwke51yQoDJOYGmgHvoWV63EQ5kTB6Zlj3Dq8vwBZQIY9u/6F45OLxkiEFOM4z3tHQbgxBYS9JyAPb5A8pbbI1dGWtm5MxWpMal/+hAZQtFy1VAxeCOgB21l526zPnAxI/TWoD2xNY0x6k+aVm3mi5Azarpf7Tr7elG4tTmGozhsAeYV8PKd2FLaaKPrvZ4hRWengyJvt0AyjR5U1pTDaLsD9s8Nvzn7TJpdAYRt08bshfjnt/zh0Os8s9LGi+ZCqBj+3PkPeX+c+r6xv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm/volatile: TOCTOU race between __purge_volatile_folio() and
  MADV_NONVOLATILE
- [High] mm/volatile: permanent file-LRU folio leak on dirty !swapbacked
  PURGE_RETRY
- [Medium] mm/volatile: THP split and missing VMA write lock in
  mvolatile_walk_ops
- [Medium] mm/volatile: missing TTU_BATCH_FLUSH in
  __purge_volatile_folio() unmap
- [Medium] mm/volatile: redundant anon_vma locking in
  __purge_volatile_folio()
--

commit 5a06e394b8fc0014b7153297b7cd49e620e2f1c3
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm/volatile: purge volatile anonymous folios during reclaim

This commit hooks volatile anonymous folios into page reclaim via
purge_volatile_folio() and clears PTE_MARKER_PURGED entries during
madvise(MADV_NONVOLATILE).

> diff --git a/mm/mvolatile.c b/mm/mvolatile.c
> index fbe1028aaf5c3..c111bc4f111d4 100644
> --- a/mm/mvolatile.c
> +++ b/mm/mvolatile.c
> @@ -18,6 +18,46 @@
>  #include "internal.h"
>  #include "vma.h"
> =20
> +/* Enabled by the first MADV_VOLATILE, never disabled. */
> +DEFINE_STATIC_KEY_FALSE(volatile_ranges_key);
> +
> +struct mvolatile_walker {
> +	int page_was_purged;
> +};
> +
> +static int mvolatile_check_purged_pte(pte_t *ptep, unsigned long addr,
> +				     unsigned long next, struct mm_walk *walk)
> +{
> +	struct mvolatile_walker *vw =3D walk->private;
> +	pte_t pte =3D ptep_get(ptep);
> +
> +	if (!pte_present(pte)) {
> +		softleaf_t entry =3D softleaf_from_pte(pte);
> +
> +		if (softleaf_is_purged_marker(entry)) {
> +			vw->page_was_purged =3D 1;
> +
> +			/* Clear the marker, the next access maps a zero page. */
> +			pte_clear(walk->mm, addr, ptep);
> +		}
> +	}
> +	return 0;
> +}
> +
> +static const struct mm_walk_ops mvolatile_walk_ops =3D {
> +	.pte_entry =3D mvolatile_check_purged_pte,
> +	.walk_lock =3D PGWALK_RDLOCK,
> +};

[Severity: Medium]
Does mvolatile_walk_ops cause walk_page_range() to split all huge PMDs and
PUDs in the range, and can it clear PTE markers without a per-VMA write
lock?

When .pte_entry is set without .pmd_entry or .pud_entry callbacks that set
walk->action =3D ACTION_CONTINUE on huge mappings, walk_pmd_range() and
walk_pud_range() unconditionally call split_huge_pmd() and
split_huge_pud() before walking the base PTEs.  Since
__purge_volatile_folio() skips large folios, present huge PMDs cannot hold
PTE_MARKER_PURGED entries and do not need to be split.

Also, in madvise_volatile(), vma_start_write(vma) is only called when
vma_is_volatile(vma) is true.  If an earlier MADV_NONVOLATILE failed mid-
range after clearing VMA_VOLATILE_BIT on a prefix of VMAs, a retry (or a
range spanning an already non-volatile VMA) walks those VMAs under
PGWALK_RDLOCK without vma_start_write(vma), allowing concurrent per-VMA
page faults to race with pte_clear() and observe PTE_MARKER_PURGED.

[ ... ]

> @@ -137,7 +181,115 @@ int madvise_volatile(struct mm_struct *mm, unsigned=
 long start, unsigned long en
>  		prev =3D vma;
>  	}
> =20
> +	if (behavior =3D=3D MADV_NONVOLATILE)
> +		ret =3D mvolatile_check_purged(mm, start, end);
> +
>  out:
>  	mmap_write_unlock(mm);
> +	/* Outside mmap_lock: static_branch_enable() takes cpus_read_lock(). */
> +	if (validated && behavior =3D=3D MADV_VOLATILE &&
> +	    !static_key_enabled(&volatile_ranges_key))
> +		static_branch_enable(&volatile_ranges_key);
>  	return ret;
>  }
> +
> +/**
> + * __purge_volatile_folio() - Discard a folio only mapped by volatile VM=
As
> + * @folio: locked folio isolated for reclaim
> + *
> + * If every VMA mapping the order-0 anonymous @folio is volatile, replac=
e its
> + * PTEs with PTE_MARKER_PURGED markers, drop its swap cache and freeze i=
ts
> + * refcount.
> + *
> + * Context: Caller holds the folio lock; @folio is not on the LRU.
> + * Return: see &enum purge_result.
> + */
> +enum purge_result __purge_volatile_folio(struct folio *folio)
> +{
> +	struct anon_vma *anon_vma;
> +	struct anon_vma_chain *avc;
> +	pgoff_t pgoff_start, pgoff_end;
> +	bool mapped =3D false;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +	VM_WARN_ON_ONCE_FOLIO(folio_test_lru(folio), folio);
> +
> +	if (!folio_test_anon(folio) || folio_test_ksm(folio))
> +		return PURGE_NONE;
> +
> +	/* Like swap-out, keep a folio the pin holder may still be using. */
> +	if (folio_maybe_dma_pinned(folio))
> +		return PURGE_NONE;
> +
> +	/*
> +	 * An earlier attempt may have installed the markers and dropped the
> +	 * swap cache, and then failed to freeze the refcount. The folio can no
> +	 * longer be found through its anon_vma, but no PTE or swap entry refers
> +	 * to it either, so just retry the freeze. Lazyfree folios take their
> +	 * own path in shrink_folio_list().
> +	 */
> +	if (!folio_mapped(folio)) {
> +		if (!folio_test_swapbacked(folio) || folio_test_swapcache(folio) ||
> +		    folio_test_large(folio))
> +			return PURGE_NONE;
> +		goto freeze;
> +	}

[Severity: High]
Can a mapped, dirty, non-swapbacked anonymous folio (such as an MADV_FREE
folio rewritten after MADV_FREE) be permanently leaked on the file LRU if
folio_ref_freeze() fails and returns PURGE_RETRY?

folio_test_swapbacked(folio) is only checked when !folio_mapped(folio).
When the folio is still mapped, __purge_volatile_folio() proceeds to
try_to_unmap(folio, TTU_PURGE | TTU_SYNC).  In try_to_unmap_one(), if the
PTE is dirty, folio_mark_dirty(folio) sets PG_dirty before the TTU_PURGE
branch installs the marker and unmaps the page without calling
ttu_anon_lazyfree_folio(), leaving the folio unmapped with PG_dirty set
and PG_swapbacked clear.

If folio_ref_freeze() then fails on a transient reference and returns
PURGE_RETRY, the folio is put back on the file LRU.  On every later
reclaim pass, __purge_volatile_folio() sees !folio_mapped(folio) &&
!folio_test_swapbacked(folio) and returns PURGE_NONE, after which
shrink_folio_list() hits:

mm/vmscan.c:shrink_folio_list() {
    ...
		if (folio_test_dirty(folio)) {
			if (folio_is_file_lru(folio)) {
				node_stat_mod_folio(folio, NR_VMSCAN_IMMEDIATE,
						nr_pages);
				if (!folio_test_reclaim(folio))
					folio_set_reclaim(folio);

				goto activate_locked;
			}
    ...
}

Because the unmapped anonymous folio has no file mapping and is not
swapbacked, nothing ever clears PG_dirty, so reclaim reactivates it on the
file LRU forever without reaching the folio_test_lazyfree() check.

> +
> +	anon_vma =3D folio_lock_anon_vma_read(folio, NULL);
> +	if (!anon_vma)
> +		return PURGE_NONE;
> +
> +	pgoff_start =3D folio_pgoff(folio);
> +	pgoff_end =3D pgoff_start + folio_nr_pages(folio) - 1;
> +
> +	/*
> +	 * Keep the contents if any VMA mapping the folio, e.g. in a child
> +	 * after fork(), is not volatile.
> +	 */
> +	anon_rmap_tree_foreach(avc, anon_vma, pgoff_start, pgoff_end) {
> +		struct vm_area_struct *vma =3D avc->vma;
> +
> +		if (!vma_is_volatile(vma)) {
> +			anon_vma_unlock_read(anon_vma);
> +			return PURGE_NONE;
> +		}
> +		mapped =3D true;
> +	}
> +	anon_vma_unlock_read(anon_vma);

[Severity: High]
Can __purge_volatile_folio() race with madvise(MADV_NONVOLATILE) and
install PTE_MARKER_PURGED after MADV_NONVOLATILE has already returned 0?

CPU0 (reclaim)                    CPU1 (madvise)
__purge_volatile_folio(folio)
  folio_lock_anon_vma_read()
  vma_is_volatile(vma) -> true
  anon_vma_unlock_read()
                                  madvise_volatile(..., MADV_NONVOLATILE)
                                    vma_clear_flags(vma, VMA_VOLATILE_BIT)
                                    mvolatile_check_purged()
                                      /* PTE is still present */
                                    return 0;
  try_to_unmap(folio, TTU_PURGE | ...)
    try_to_unmap_one()
      set_pte_at(..., make_purged_entry())  <-- purges non-volatile VMA

Neither vma_clear_flags() nor mvolatile_check_purged() serializes against
an in-flight __purge_volatile_folio() that has already checked
vma_is_volatile(vma), and try_to_unmap_one() does not re-check
vma_is_volatile(vma) under the page table lock before installing
PTE_MARKER_PURGED.  Userspace is told that the range was made non-volatile
with no pages purged, and then gets SIGBUS on the next access.

> +
> +	/* Not expected for a mapped folio, but never purge without a VMA. */
> +	if (!mapped)
> +		return PURGE_NONE;
> +
> +	/* Only order-0 folios are supported for now. */
> +	if (folio_test_large(folio))
> +		return PURGE_NONE;

[Severity: Medium]
Why check folio_test_large(folio) only after locking anon_vma and walking
the rmap tree?

Once volatile_ranges_key is enabled, every mapped large anonymous folio
scanned by shrink_folio_list() takes anon_vma->root->rwsem and walks its
anon_rmap_tree here just to return PURGE_NONE, and for order-0 folios that
do get purged, dropping anon_vma_unlock_read() before try_to_unmap() makes
rmap_walk_anon() immediately re-acquire the same lock.

> +
> +	try_to_unmap(folio, TTU_PURGE | TTU_SYNC);

[Severity: Medium]
Should try_to_unmap() pass TTU_BATCH_FLUSH here?

Without TTU_BATCH_FLUSH, should_defer_flush() returns false and
try_to_unmap_one() issues a synchronous flush_tlb_range() and cross-CPU
TLB shootdown on every purged 4KB folio, even though PURGE_DONE jumps to
free_it in shrink_folio_list() which flushes batched TLB entries via
try_to_unmap_flush() before freeing free_folios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D3

