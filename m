Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 601E4606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJyxv+He
Received: by kanga.kvack.org (Postfix)
	id 4A45E6B05BB; Tue,  1 Dec 2026 03:36:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47B696B05BC; Tue,  1 Dec 2026 03:36:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3934A6B05BD; Tue,  1 Dec 2026 03:36:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BAF556B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:36:16 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D95B61C4842
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:15 +0000 (UTC)
X-FDA: 85494757110.02.48D5F33
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3B667A0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:36:14 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PJyxv+He;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796114174;
	b=kws4HDmUCfSibhtUznxAB3zguKTxJHru8sdlitnaJCtCR8BxOuq73Tvs2fFz6ih1x3xTTi
	j0YQDV66VpgPh+V8zP6UvQheD/yAiJj+CHllubDhmtCRocvo0WpsutUtN64vIbk92S2+Xx
	kUV6t9KwXJonuIzqNm/HVN9DIT852gc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796114174;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sd049DX0U5efurdNPSlawEL3oFtfIn/xgFPJ99h68K0=;
	b=mK7Nl7OLYhctRUhcBX3u/PcQzdFMKrDV+MzBCHR4CR23/SHaDjV4ikQcH8KZ+YK3uOfE5J
	XmNP8QwuoTjniUTnAEcxISSNZOUHakcApScJ68gIZJoWWAaoxhYkznTc/6N9pKGmY+dhXX
	ao8rP5prkSEHv0RrXNFP07z0pRDmpXs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PJyxv+He;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4AC7623A5;
	Tue,  1 Dec 2026 08:36:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BFA1F00898;
	Tue,  1 Dec 2026 08:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114172;
	bh=sd049DX0U5efurdNPSlawEL3oFtfIn/xgFPJ99h68K0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJyxv+HexuxQtoZg1BQodEQmtT619IpCxylrGjDMawYCUnZcRdW4d2ZNo/ey54GHT
	 I/oYx9bM/ElOlpEhDguWZJ6rOC9OyrLcRUBJ/Y5RyrQTZ9MW1JI9RV4ioPxeXAlGWP
	 SpTQrvlTxwIx6egvA8VLwGKOiYlxw0CBsJs5FIOxip0IDzc+vVgSTp1NSpMChvTHxK
	 uotwBZeHJKFfyqi08u0PfpgLG8bXxEgVaCT1uxCF+ZUBxWEdGgVioRQ9xrZ+sem0nr
	 ppXOGBU70TP64+MFaHHAtF8jDbFVd4U8C+Efs7kjw9h2ngDQQtvPRMlth5phDJcfWW
	 HDhxVRftMja9Q==
Message-ID: <sashiko-outbox-242854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 2/4] mm: add PTE_MARKER_PURGED and TTU_PURGE for
 purged volatile pages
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
In-Reply-To: <20261130083407.2669584-3-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-3-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:11 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3B667A0009
X-Stat-Signature: r3phszc3m3a3xtpgm8xmihjziysafpde
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796114174-219073
X-HE-Meta: U2FsdGVkX195Nu/qgC73877Kdd8z+NH2h0JsjVSenphBxQFvF9qIr7xPnN9KwMlLsooGNCv3UWcL7XQynd5z9ZfqP4LFtamEFgBTFje8hE+egKTVIUjLbHuo7ArJJU7GtD/OoRvnrbaFwAkygD42UvXCe00HafX4/s8Hi3vl+3pnJnkNpY32lEpwXD8AFa5gJt2jHkpk7e1XgSYQ3mshfs79vTEZ8tbtqE4BAAuhfKiAv/7bWq+rpTBGHm1BXOe2FeZFwTje2blO++PfULHdnJBS1LiFYCOSD3Y8CC7sTnCLDOyI+dpasacFJUt/MkOBRZW73oH2GB5P2N+jMhxPqMTos+1Lu3OqgHCdBdvTBYQbzvfexSSBir53NliHESocIInG2YTSgACsrVwyWwoWV6+hvpmKEBGX6SZywt2YFe0SaFNVELWsuFkZ9JyxJBnMxEzIIyh+17ETt/pjj7jJp7e9e/1X+d3wiF/FrAR+khqdpgrXTVbImqlvtGFuv9gTBs6dJvy1FsYO0/+YPmbfa9b7kMEZLPR7hA9/8/Fcl1NagR50uTtHYXEPf/zdwnUa5dUMsHcmrxgedlNMm1F4TYJzO3GqOLfQvgqPkZwiN/6wDF34ef376hbnk3wka9/FLHsW3f26XgefLdywa1LkKi+7mr68/P8SqaBvl2gVIVvhycnG2IcDJO8v0jahaNNpRaBAA1GIJ2HSjiEFG6aD1Xf/sfoFcYRw125Yy8mHuSoQ6jfGZU05ciQCeE/juTxr1wY308m30Et8j2pZ4iHldKSUd7EMhI/zq3SSuaU0oIuUV92pHqvOiFkIQjx9SJsg+mJzMiV5WnhK9PFpODbyAKqLunQt1lr4wa/W6XgWX0fUFfuOJ0Bj/d9G5hNZvGcHbL+Ugt9akMgKSdtLcS2J3cm9AcUPf7EZx/KkLrO5AI7q4hlweYyBOcfYswlK3V7TIjs6URPLT+jVLLRCKH/
 luxzrJEj
 mu0coH7YEC+iI0DwP6SKD3FQhUpv5nHyJc0IZTz0hRYgRS9Ld3Qh4OTehOpXDtsue6wiPHJTZ5bA+zW23AsnC5NihbzNVlapi5ytSj68uGYgOiSZequH8gk0fRYMMaXyHsuXtWyb6aUT1P8lIq7AwRijyv87cefZanCQdLhV2ijlZ2Rnmf8D8JjcGcVm6VV1ciarOg8Gep0ttNJtmI/9+wje0EKh3dFLBAixw1DbQDcP2qUHISrMHsHAHowW9opGB7XSwAArMQ5pdnu3TuR36Ua7F/oF1z44hwX8IQD9SHFdO3R9he8Hforeu8xPQBqEidlOsProoRk6ZwwcyoA+RpLsBd4dZEExDyWApSq3ewhtyhKJqPPbpJnNoL7D1eXHAfBzfhpeTMRukGVBsqND+HN5uB2zAOgsAfouz8nTdAh/R1RHqDecpRw7wmOA3h28vNnGy46js2OA8Uq4iVboXaCmXQfRdl/Xd6WWhRxj5emNbOj4z4FCbz31Pxy40/VLSB4c2HNxxwBoDI8dh60TNfksupB6ZiCj7X7NuoUKG3OU4B0HoIPy1qFFF3SbPHczISVshMWleS+tHHsoX95TK6JblmCu6+q03yMhuJQRwTG9YWouB/sqsTpmyBD4jdWkGUTA2h40CFH+mMuzKteSzQluF0n5xVhxgvDKkKiTDsiLyveY7B4LLjcbyKrCceuUjlXpOKI0TcqrkkFVRtXcjdSmaTqDFNggPPtS2e15mJMYJGYsBOhjJ4Pup6ooCXnynoStaUn481n19/HLcVXGmJiY/XOliKcXYhmGDEUOA/C8hzZPoS7d/7jqSPNKZKXljbtf1I1Zk6IreDDJo55qgmOEW9rhO5gl3ik7wGSRxZ2hsPWRpYOxABHOBXuJ+LFp8GJpq3ud5sIhOmYA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/rmap: missing vma_is_volatile() check under PTL in
  try_to_unmap_one()
--

commit 72bf3612b141f201ae09c715262c4297b55bbf46
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm: add PTE_MARKER_PURGED and TTU_PURGE for purged volatile pages

This commit introduces the PTE_MARKER_PURGED marker and TTU_PURGE flag to
record when volatile anonymous pages are discarded under memory pressure.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index d1819fd699380..a3273a9a7d22d 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2359,6 +2359,20 @@ static bool try_to_unmap_one(struct folio *folio, =
struct vm_area_struct *vma,
>  			pteval =3D swp_entry_to_pte(make_hwpoison_entry(page));
>  			dec_mm_counter(mm, mm_counter(folio));
>  			set_pte_at(mm, address, pvmw.pte, pteval);
> +		} else if (flags & TTU_PURGE) {
> +			/*
> +			 * Like swap-out, back off if the page may be pinned.
> +			 * See folio_try_share_anon_rmap(): clear PTE first.
> +			 */
> +			if (PageAnonExclusive(page) &&
> +			    folio_try_share_anon_rmap_pte(folio, page)) {
> +				set_ptes(mm, address, pvmw.pte, pteval, nr_pages);
> +				goto walk_abort;
> +			}
> +			pteval =3D make_purged_entry();
> +			dec_mm_counter(mm, mm_counter(folio));
> +			set_pte_at(mm, address, pvmw.pte, pteval);
> +
>  		} else if (likely(pte_present(pteval)) && pte_unused(pteval) &&
>  			   !userfaultfd_armed(vma)) {
>  			/*

[Severity: High]
Can try_to_unmap_one() install a PTE_MARKER_PURGED entry into a VMA after
madvise(MADV_NONVOLATILE) has already cleared VMA_VOLATILE_BIT and scanned
its PTEs?

In the follow-up commit "mm/volatile: purge volatile anonymous folios
during reclaim", __purge_volatile_folio() checks vma_is_volatile(vma)
under the anon_vma read lock, drops that lock, and then calls
try_to_unmap(folio, TTU_PURGE | TTU_SYNC).  Meanwhile, madvise_volatile()
with MADV_NONVOLATILE clears VMA_VOLATILE_BIT without taking folio_lock
(or anon_vma->root->rwsem when no VMA split or merge is needed) and walks
the page tables under PTL:

CPU0 (reclaim)                    CPU1 (MADV_NONVOLATILE)
__purge_volatile_folio()
  folio_lock_anon_vma_read()
  vma_is_volatile(vma) =3D=3D true
  anon_vma_unlock_read()
                                  madvise_volatile()
                                    vma_clear_flags(..., VMA_VOLATILE_BIT)
                                    mvolatile_check_purged()
                                      lock(ptl)
                                      /* sees present PTE, returns 0 */
                                      unlock(ptl)
  try_to_unmap(..., TTU_PURGE)
    try_to_unmap_one()
      lock(pvmw.ptl)
      set_pte_at(..., make_purged_entry())
                                  /* later access to non-volatile VMA */
                                  handle_pte_marker()  <-- unexpected SIGBUS

Because try_to_unmap_one() does not recheck vma_is_volatile(vma) after
acquiring pvmw.ptl, MADV_NONVOLATILE reports that no pages were purged
while the page is discarded right afterward, causing later accesses to the
non-volatile mapping to raise SIGBUS.  Checking !vma_is_volatile(vma) under
pvmw.ptl in the TTU_PURGE branch (restoring the PTE and aborting the walk)
would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D2

