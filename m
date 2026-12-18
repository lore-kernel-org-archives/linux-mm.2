Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10BAF606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgHaMN+F
Received: by kanga.kvack.org (Postfix)
	id C255D6B05D1; Fri, 18 Dec 2026 07:04:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFBC96B05D2; Fri, 18 Dec 2026 07:04:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B39236B05D4; Fri, 18 Dec 2026 07:04:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D9996B05D1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:04:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D47711C4099
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:04:03 +0000 (UTC)
X-FDA: 85556970366.10.AC5C90F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2754120013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YgHaMN+F;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595442;
	b=vcCjUgJDut4Yu9+h2PNAk3lb6eT6JPDfzxxod2WnauEsGAL9NI4F+0k/bBOkJPXsF7HGwt
	egnajaWReakkMyXrXg59uRAq36onpPCvgIPZnp7iq9yHsRG3k6YPLkAcu6ojBYGtaR9846
	eI/icAx/9G4RPd4owc02p7i5wo94Bio=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595442;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pLdSinUFOOT1lz4cKC65hIFSg6Kc1vhCgY++HdbpYwc=;
	b=S25r4vJRghIM9xMx8QnQDBk6R/J0vK4xdhSGaRgQuuNSetmn0IfJQNSkj5YxYr85L+J4CA
	eVsGQaJaUfukdw3BEgqlYaC8w+8Gz7AGpA+p7W6KmGtHPYzirNQADP3eSHTPIBArUfeMg6
	5D52j3YnV4qUS77QNFf1RtuLQbmSP+0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YgHaMN+F;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A7B04094A;
	Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756031F000D9;
	Fri, 18 Dec 2026 12:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595441;
	bh=pLdSinUFOOT1lz4cKC65hIFSg6Kc1vhCgY++HdbpYwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YgHaMN+Fs0DUOjCc3R1KRQMMP2MtFlaEGyO5bTo3E/OuO4r0tHS/itRvde4g2MOh5
	 D1AAK02GyMb6RjTebe87xt8GBMBN9Krmy9bQ9qhDA9Yy+4Hg2/vHAagTPAHcQfAjN/
	 OfBDBo9rU6NDZgR84A7dQKXFcHqZSwiyoTwOrEyQ86nQ+6bG5PH3V0DsWP8mIU4Tiq
	 zwtfK9Y4tYum4HwUiP6dNxRpLyOv1tEG5H7BqAGPa3hLpigTLDcAIiLAzP2aoVtvRr
	 s5wkcUHj/wyzOzAXNUATz6squq64zI5oZGRoY8C9WqDiXaDopnWOJ13PdkVnW2p3UN
	 95oK1UdNBU15w==
Message-ID: <sashiko-outbox-277537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/4] mm/mglru: hand off VMA locks without
 dropping the PTE lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuanhua Han" <hanchuanhua802@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Chuanhua Han" <hanchuanhua@xiaomi.com>, "Suren Baghdasaryan" <surenb@google.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Matthew Wilcox" <willy@infradead.org>, "Yu
 Zhao" <yuzhao@google.com>, "Kalesh Singh" <kaleshsingh@google.com>, "Hugh
 Dickins" <hughd@google.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
In-Reply-To: <20261217120221.4124777-4-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <20261217120221.4124777-4-hanchuanhua802@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:03:59 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: s9wd4t76367bot3uh1j4kwjpbphounew
X-Rspamd-Queue-Id: 2754120013
X-HE-Tag: 1797595441-726456
X-HE-Meta: U2FsdGVkX1+hnNUzJysaZaATDdP1HB+V+ThCpnvSdhSs8h+ec7jEMsznS1o3nvD1fECGjtXSV6dSqBHToMJUo1hS6l9obmuE3M0fsFxV3duwhSf2feGwViUsyDQSynPnsc+ahy9vpO9SV0mD/ndFEIXh1s+o2svY+cvT/fKNKfvI8buurPT+yP1qVHdKNMOawdid+y8meh9bwqa/E+T8fxhydjwQIJF6jWcIZ+SGCUGOX1TAuHaDlx4XzkqfgLnd19cBt0n6Y8m+bqMiefGQyosZMZXvrB50kFP8ZzzUrB4skQFmnBg/5hRuwwNS/B+s18eR75nExUFeBLCKDsR/ZX9LuEVNOXAMwCdrexfBELzEphGXG3T5tpX45/8W5FsCN9zSCZHXnbjIhRjJXrdNtlaHAQJTTx/cQjwGGi6WtK8bslnHsD7kLWjC9jvsKdKSI67iupma/sy9r0+aFx0HmzvrhuZQ9hGiPVYcWDNQMEXnVP8ox54NTkno09n2nCwmVQEFTZ/49ALqARYS7ZSHsARjHW8S6iVd5SV4dLdrDynF6RpsSyn9imhieNyh6pAPYAJtsG8gSmc5KRlc8AHsXwK8jABFMxVbAeD7kU3Efwp31FPtriSk+tiLCE8nrYWhPOpLy0RWTVdqtOoR2kWoE5h6JkNq4nD0ntiEFI/Pra34ON0XyItO8mSLSiDSD3/4kmaTO52cqjzIXtLnmjZJjNPogQH3VfDaw4Zq/6l54QREYtzTgjtX0XJ7mn3M2KQ/4KAOc7XJHbzBE6TSsXEcJvrqMgvTU/4BrycyHMXn8loEOHntq6I9n7N7LiTA6Wp7R4MgffUvB/CpLEGUjLf8SCH3kN4W2IzL/6xNcg5BSTIComMc+G3bUWYM9P/OfORTxC8qGM+LbBBt2l/tPjMK0YTPKe3LW3bdLX4nS/lnIv7znWDyKfaJLiHmmlalvbz3D8fjGZwTv5cKkagt7Xx
 xUZ1PUbY
 zFgMU6F6d/NedtWjZ6/SHFilh/4vK46LnJcg7uxWQu0/BSmmZOn/L00dQTV1pOsOcUXbTPd1KOhqV8khxnzGzA+v/PCqqyXEfRLWdtKIBEbpRB8iwj5ibp3ql7apWAij0USF+Y14pqGW1RK1UfKpXYrQ5cXae4VSpnN0A6xYyD1QOIBabNTBwGox4dh9i3GoKh3deIYTIETQXVTL+jFJWH9XnXHYrXTBFZYXXEHQ7PLF0ilXlRUkev06BIU42ax0rLVN6m+KFZLlbcZXk4lP5EuQIdZ02OLmYBfCC0UOdsNT5OmD+VaeAGxMKM+ADGynUdkHRnKz65nuzCPU+ytSYDvTrt8LLJyTOGBtTNG7eyq2utGzkVxJgGAio/aWOs8FnZc7iZG2rzjgng7Zwi1Rgxdu2OFps+7VIAc/no4bjyxZ+itihA/86weUUh4YurWBGfawxTzkE+Jz/Hj0dPXsUCqbgjEKTldeZdD8hc3Z50bpFYUdQjazTzaSH4LyMPh7aMDKlND9nCT/OEZBw0seYYxb13oks6lMmjj6EpkqFmZJCwY6smfXWloI2FOVr5IeXDD0+gQXyZVBGhv7O3nmQM2R8JOh/54Gbc4QABoVJLFMa1xBd0WHapThoclkvn+lf5ycnXA3rss1qZmAyuS5jUY6ukrpqbe5jU+YkQYY8Laa8Inum0W5CHk7ZBuJdIg1nZJ/ifjAHc66/GZngXb9jJoi4gSq1oSL+O2K+rxyBWBLtMaByD2OEWZBDDD5oIuj5tGB6l+7KDae5nYCN5UcGcrLIweasZt9AlOao1t2VfpsqGAc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: PTE lock contention feedback loop in get_next_vma_rcu()
- [Medium] mm: bloom filter eviction on -EAGAIN abort in
  walk_pte_range()
--

commit 7edd965c06eb441d5c16a0eca9ea98896cdee0f3
Author: Chuanhua Han <hanchuanhua@xiaomi.com>

mm/mglru: hand off VMA locks without dropping the PTE lock

This commit adds get_next_vma_rcu() so walk_pte_range() can hand off
per-VMA read locks across adjacent VMAs within the same PTE table without
dropping the PTE lock or remapping the table.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 11781fb1eb6d2..5413b467b9fe8 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3850,6 +3850,80 @@ static bool get_next_vma(unsigned long mask, unsig=
ned long size,
>  	return true;
>  }
> =20

[ ... ]

> +	for (;;) {
> +		vma =3D trylock_next_vma(rvmi, start);
> +		if (IS_ERR(vma)) {
> +			if (PTR_ERR(vma) =3D=3D -EAGAIN)
> +				return false;
> +
> +			/* skip a VMA which cannot be locked */
> +			start =3D vma_rcu_iter_last_end(rvmi);
> +			if (start >=3D end)
> +				return false;
> +			continue;
> +		}
> +
> +		if (!vma)
> +			return false;
> +
> +		if (vma->vm_start >=3D end) {
> +			vma_end_read(vma);
> +			return false;
> +		}

[Severity: Medium]
Can keeping the PTE lock across VMA handoffs create a contention feedback
loop with mmap_write_lock holders?

Previously, walk_pte_range() dropped ptl between VMAs and backed off via
spin_trylock(ptl) on contention.  Holding ptl across up to PTRS_PER_PTE
handoffs (2048 on 16KB arm64, 8192 on 64KB arm64) stalls a concurrent
writer such as mprotect():

CPU0 (aging)                      CPU1 (mprotect)
walk_pte_range()
  spin_trylock(ptl)
                                  mmap_write_lock()  /* mm_lock_seq odd */
                                  vma_start_write(vma)
                                  change_pte_range()
                                    pte_offset_map_lock()
                                      spin_lock(ptl)  <-- spins on ptl
  get_next_vma_rcu()
    trylock_next_vma()  /* -EBUSY */
    continue;           /* keeps scanning remaining VMAs under ptl */

While mm->mm_lock_seq is odd, vma_rcu_iter_maybe_changed() stays true on
every boundary, so trylock_next_vma() falls back to a root-to-leaf maple
tree walk at each VMA (plus a second vma_range_is_empty() walk across any
unmapped gap).  Continuing past -EBUSY on the write-locked VMA prolongs
both ptl and mmap_write_lock hold times for the rest of the table.

Because trylock_next_vma() has no upper bound, ending a VMA mid-table with
no following VMA in [start, end) also takes and drops vma_start_read() on
an unrelated VMA past the PMD boundary under ptl.  In addition,
vma_end_read() -> vma_refcount_put() can call rcuwait_wake_up() while ptl
is still held.

Stopping the handoff on -EBUSY (or when mm_lock_seq is odd) and bounding
trylock_next_vma() to end would avoid extending ptl hold time under
contention.

[ ... ]

> @@ -4031,17 +4110,12 @@ static bool walk_pte_range(pmd_t *pmd, unsigned l=
ong start, unsigned long end,
>  	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
>  	last =3D NULL;
> =20
> +	if (i < PTRS_PER_PTE && get_next_vma_rcu(args, &rvmi, &start, &end))
> +		goto restart;
> +
>  	lazy_mmu_mode_disable();
>  	pte_unmap_unlock(pte, ptl);
> =20
> -	/*
> -	 * Hand the VMA lock off to the next VMA in this PTE table. The table
> -	 * may be retracted while the PTE lock is not held: map it again.
> -	 */
> -	if (i < PTRS_PER_PTE &&
> -	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
> -		goto remap;
> -
>  	return suitable_to_scan(total, young);
>  }

[Severity: Medium]
Should walk_pte_range() return true when get_next_vma_rcu() aborts on
-EAGAIN so the PMD stays in the next generation's bloom filter?

When a concurrent address-space change makes trylock_next_vma() return
-EAGAIN, get_next_vma_rcu() returns false and walk_pte_range() cannot tell
that the table walk was cut short.  It evaluates suitable_to_scan() over
only the partial prefix scanned so far.

If that prefix was cold, walk_pte_range() returns false and
walk_pmd_range() skips update_bloom_filter(), unlike the !spin_trylock(ptl)
bailout which returns true.  The next non-forced aging cycle then skips the
entire PMD via test_bloom_filter(), missing hot VMAs in the unscanned tail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120221.4124=
777-1-hanchuanhua802@gmail.com?part=3D3

