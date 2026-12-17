Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1E1C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+kKcX24
Received: by kanga.kvack.org (Postfix)
	id 428996B05B4; Wed, 16 Dec 2026 23:25:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FFC76B05B5; Wed, 16 Dec 2026 23:25:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 279DE6B05B7; Wed, 16 Dec 2026 23:25:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EAC326B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:25:39 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6DD3A1601C6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:25:39 +0000 (UTC)
X-FDA: 85552186398.10.9207E02
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id BF8F21C0012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:25:37 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M+kKcX24;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797481537;
	b=sephjlYzjS/DvptwHMbu+i0EFRW646xAlHyhsF/tEUeegqd1mAQ+fPUWOFYgcCr016NVNA
	62UtwC7T+uJte+XzlCZRbUXz+2t0ftYDPY+ZDmGqNGk3V2eO32qWueOqDxwslZ3S38ubq7
	50OaG5uCRhKO4j2cCg9Lev751kfLXqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797481537;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eoGPR6IqM5JCDbxYTrTk4+ZoqgGgwBKfOydtppWWe00=;
	b=8mv88QC9T76whIX3G7O0iAdl40CdKtBLFE5qsDlEDm+ypq7XxDtZSK1q86nPeBUBfBUreg
	7ncY0LBIK+AaIjx7nkNAqHGzU9daJc/a4HCGKgF2PlhKMxsUaWcNmRtyD+jPKDeXt8XnCr
	UBR8l08wQcP42j/dKCBRT8LDiwSULUI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M+kKcX24;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50F6761E6F;
	Thu, 17 Dec 2026 04:25:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BBF1F01566;
	Thu, 17 Dec 2026 04:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481537;
	bh=eoGPR6IqM5JCDbxYTrTk4+ZoqgGgwBKfOydtppWWe00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M+kKcX24m1aH+x/xhmZjDXxIEPkyxDscfDa+6Yp0pG03swuN+2/7bSu60OMjaxuPp
	 MNXLCiEQ/rFu633PIsQu7NerUDNKpJb/r2AkeON9DF7lc/+jVbcmpYElhsMpKsMkw4
	 1FrVc+WX4y9sK6UrM03VUbXt2BxunH6tpJ298OdmJTOZf5f/FDXPZgdOzeXS3puKoj
	 p0uOcO4Ji7VTu3CXyc2+lA3aLa82v6Ah2lv96dlcZbnBwDgxP4Wc2jph5i1V494MOE
	 wOS71rce4etGfOJW54ZadRB2LlKt4fg1v+tCDIdrCHaKUxfSvULm1nGP9VcQFN9dJx
	 A8eA3S+JrsOWg==
Message-ID: <sashiko-outbox-274466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] mm/mlock: wait for migration entries during the
 mlock walk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com
Cc: liam@infradead.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216042430.3383748-2-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <20261216042430.3383748-2-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:25:34 +0000
X-Stat-Signature: yaz68ytg3i5oqw5ohihqbk6jdq61r9yk
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BF8F21C0012
X-HE-Tag: 1797481537-783029
X-HE-Meta: U2FsdGVkX18RrFyyuBhpvn4MLE8MlABRM+Uck7nfzc06bM2NwSHlulYZ91PCTp04LM6waoSffuXVPp4mNRg2jFSi8XIMceIea4Vx13ksit1eWe3/nwPaXz31r3Ow6CU8H54Kk9Ra38WCK0fb9ULX/TvO7wn5Rv3Erfhv9VzBbJyehBbhQp7boM+NI7q7zRiwHRZMZ+V2wXeegg2yoADqZJontx4NPKaQk58CyWFFd7JMZN6u04Q5XkiMYuc41nX0Jv1QwIn3TFP/oACFw4LKzAj7vlVB2HWDJOlAh7wPA8WdSeUz0r2067g7oUCjWEPQDcDVnwnUC0v1ic/ps0blwG9+Z4DKmlxi7sOfQwUVGS59mjZUA1VRoKkj8lUSfo1Kj181uBM14FzCD4tGuCAKdVtE8wjYyzKdqnpSq94maAe930RMXCpDpPcoAfeqsFEIJPLMgkpSjaTZKwHb53997CB+euCCgdv3rhCaCqVatqANa2t9Hlo4XpJZrZZG8jVHh8gHtoN48I0AthKw2V5zyuAyabsh4KboPygHzJ9IsQCykB8BtC1jfuCBZ1GJgP7wHq8Ukkk04aAuJFA6tPl6xcZK8um4fqrEkLsFCS7z6ptlhWKeZKx4RiGOglxHZYtoTk6drbB53B2BT0pJFmnjfeQKjdWTKgeaKU3ANPcwHsRKDfv93ENk6nDhYk0c4GPPg37+DNHA4TwYvA90KNrZA3rVzsiDnWZUVNhnAbqeWAOde/e/CIuU6iWVplKSx/SbDbkuGZGFj9CN29a1mNSEaSyOx1Dq08V806Qo1edbVJGCM5vr4IKul/XA5T+r1DgyfCXx376sAr3F0wBhlCpCiS+BGXy0B+UbKJfqflhwOtggIG9MSNC5ROjCszwimUKV/yUD1i5T73BIJxQKvgRz1hU2Dv1dKuu6ew/okEwD40R5WOGYf6nuwULKbZFNYRPm2EUaIkyb5rYeUxp5T11
 U2t3Vpm7
 +dSMaoKthW7DLI4ivK06VfpUOJee+AR+I1Ed+MpHcQcH2NTrzg9ufNKhX69lrgWga0zJ1oiC5N2BM8TA0Vtrl9ktoFLJ2LehvrU2KqbLH4gef43604MnKLnkuNycCYMeb5ioyIYSZQKa5pXWPCHkgU+lZL88gZhPbFo2BLN4usMJoEWZhaSWdI/hBs57Sv++nR2aYxUzUMZwQejA1lDTZag7B3ECKU4LTdsC3REbwc1OtL0qkfXhmsnqRFFJ/AgJfDAxqPILJLHlblv1CxJKw8IQG7ayEFeAr29FSpweQBj63Y0ttCQShus3d9kMfqLiur3ExnOnKevIUjHSeTSceoJU5tRoLELhxm+khY7+4jVyGGJElrwJJPu/EO4fdQ6aGhHzfhAqZ/PBpiPJObeaKDNtCzq5/GvetTSMEA34GQE6B46JxvVzEorWS3zlIoDt6z6MCxcZD9bxbuZ5LrdBbXWV66adjbN4kMtETEZQ2gaouFzr4HHizVvghoGXkZ9M6RKs45Iu9LDaLpnsNtJe33R0RTeWJpPSEvWgsMyt4YcyagmjiiW3aycz8ZVGAsvZWrnwmyvYbE1d9RWmKHdHhRMw+BFyc8m4MO1BzQmPyl9vuU0uT3ZnoKK7NkQBh+czV3fZvG3tvwbjMr+DoupDNT3pU5q/NhbrhYbL+acPFFs5fy4DQtsbMy+zYoSwK+qTuef1BUlT4LDtvx4oQC8GxoGR3hTxeBs7nT4tGPnrGNJuHCz2lVxMCxc1YKbksI64GBza9c1vJ3cRf0PtWVRcMVy18LS7BDR/sLZ1cif2eKCU4AVrHCDVsYeTjJf5snQCsPPe1arF0+Et5D2CvB3w8QyWbcVQQ2znRv8oE08tH/u1AfKlzo2vJlgYam//go+0JUidGzpDURVSCTt4zO53/XP0PBohXwgel5q6yVKTysmzAY6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: duplicate pte_is_migration_entry() definition in leafops.h
  breaks build
- [Medium] mm: mlock_pte_range() sleeps uninterruptibly on migration
  under mmap_write_lock
--

commit e4c1e3057d8ee864b1c1c0602d79c898f04b1656
Author: Wandun Chen <chenwandun@lixiang.com>

mm/mlock: wait for migration entries during the mlock walk

This commit updates mlock_pte_range() to wait for PMD and PTE migration
entries during the mlock page-table walk when compact_unevictable_allowed
is disabled, and adds a pte_is_migration_entry() helper in
include/linux/leafops.h.

Link: https://lore.kernel.org/lkml/c8793c0f-7156-4cb7-9e6e-7909397e2fff@ker=
nel.org

> diff --git a/include/linux/leafops.h b/include/linux/leafops.h
> index 50e2f5ae4919a..32452ff4a9982 100644
> --- a/include/linux/leafops.h
> +++ b/include/linux/leafops.h
> @@ -688,6 +688,17 @@ static inline bool pmd_is_migration_entry(pmd_t pmd)
>  	return softleaf_is_migration(softleaf_from_pmd(pmd));
>  }
> =20
> +/**
> + * pte_is_migration_entry() - Does this PTE entry encode a migration ent=
ry?
> + * @pte: PTE entry.
> + *
> + * Returns: true if the PTE encodes a migration entry, otherwise false.
> + */
> +static inline bool pte_is_migration_entry(pte_t pte)
> +{
> +	return softleaf_is_migration(softleaf_from_pte(pte));
> +}

[Severity: High]
Is pte_is_migration_entry() already defined earlier in the same CONFIG_MMU
block of include/linux/leafops.h?  Adding a second definition causes a
redefinition compile error on every CONFIG_MMU build, so this hunk can be
dropped.

[ ... ]

> diff --git a/mm/mlock.c b/mm/mlock.c
> index 0e9d8c1101525..c56e4abd31d91 100644
> --- a/mm/mlock.c
> +++ b/mm/mlock.c

[ ... ]

> @@ -341,6 +342,7 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long =
addr,
>  {
>  	struct vm_area_struct *vma =3D walk->vma;
>  	const bool lock =3D walk->private;
> +	const bool wait_migration =3D lock && !compaction_allow_unevictable();
>  	spinlock_t *ptl;
>  	pte_t *start_pte, *pte;
>  	pte_t ptent;
> @@ -348,13 +350,22 @@ static int mlock_pte_range(pmd_t *pmd, unsigned lon=
g addr,
>  	unsigned int step =3D 1;
>  	unsigned long start =3D addr;
> =20
> +retry:
>  	ptl =3D pmd_trans_huge_lock(pmd, vma);
>  	if (ptl) {
> -		if (!pmd_present(*pmd))
> +		const pmd_t pmdval =3D pmdp_get(pmd);
> +
> +		if (!pmd_present(pmdval)) {
> +			if (wait_migration && pmd_is_migration_entry(pmdval)) {
> +				spin_unlock(ptl);
> +				pmd_migration_entry_wait(vma->vm_mm, pmd);
> +				goto retry;
> +			}
>  			goto out;
> -		if (is_huge_zero_pmd(*pmd))
> +		}
> +		if (is_huge_zero_pmd(pmdval))
>  			goto out;
> -		folio =3D pmd_folio(*pmd);
> +		folio =3D pmd_folio(pmdval);
>  		if (folio_is_zone_device(folio))
>  			goto out;
>  		if (lock)
> @@ -366,14 +377,21 @@ static int mlock_pte_range(pmd_t *pmd, unsigned lon=
g addr,
> =20
>  	start_pte =3D pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
>  	if (!start_pte) {
> -		walk->action =3D ACTION_AGAIN;
> -		return 0;
> +		if (pmd_none(pmdp_get_lockless(pmd)))
> +			return 0;
> +		goto retry;
>  	}
> =20
>  	for (pte =3D start_pte; addr !=3D end; pte++, addr +=3D PAGE_SIZE) {
>  		ptent =3D ptep_get(pte);
> -		if (!pte_present(ptent))
> -			continue;
> +		if (!pte_present(ptent)) {
> +			if (!wait_migration ||
> +			    !pte_is_migration_entry(ptent))
> +				continue;
> +			pte_unmap_unlock(start_pte, ptl);
> +			migration_entry_wait(vma->vm_mm, pmd, addr);
> +			goto retry;
> +		}

[Severity: Medium]
Can calling pmd_migration_entry_wait() and migration_entry_wait() here sleep
in TASK_UNINTERRUPTIBLE while holding exclusive mmap_write_lock and
vma_start_write(vma)?

mlock_vma_pages_range() holds mmap_write_lock and write-locks the VMA across
walk_page_range_vma().  Both wait helpers sleep via io_schedule() in
softleaf_entry_wait_on_locked(), stalling other threads in the mm (such as
concurrent page faults or oom_reaper) and blocking SIGKILL until it finishe=
s.

This also regresses non-ONFAULT mlock() and mlockall(MCL_CURRENT) when
compact_unevictable_allowed is 0, since do_mlock() previously dropped
mmap_write_lock before __mm_populate() waited on migration entries under
mmap_read_lock.

In addition, the goto retry paths bypass cond_resched() at the end of
mlock_pte_range() and do not check fatal_signal_pending(), so repeated
retries when entries clear before sleeping or are installed by non-compacti=
on
migration (such as CMA) can loop without rescheduling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216041725.3378=
564-1-chenwandun1@gmail.com?part=3D3

