Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 700FB606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 17:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef01lA44
Received: by kanga.kvack.org (Postfix)
	id 0C1986B05B2; Thu, 31 Dec 2026 12:21:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 071FD6B05B3; Thu, 31 Dec 2026 12:21:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA2D86B05B4; Thu, 31 Dec 2026 12:21:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6BD236B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:21:05 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9F79C0313
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 17:21:04 +0000 (UTC)
X-FDA: 85604943648.20.85B8BBD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 438EE140010
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 17:21:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ef01lA44;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798737663;
	b=3s9qFwZdh7rk8iiUgg5BV8XEAA4du1CrT2H24F77fs+8gf8E7WKxf5Q9JmehhHnrV1x2H7
	Ml3NcqkzfH18AEF19oZp5IQi2HMtPYWjRyirqFZUGD1Wei7djaRtZTp6PYE1VcBz1woxu/
	pkzWw8RN70fgxDGKeB7keV2rvYqoFlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798737663;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hg2HEf02LBnxzFUSxfFIyaRvXR2D5rGGc31sQsS8aXI=;
	b=oUtJt/pGa5Bj4xBEv6VpmgxrAFyBbNaQIwSFCo77yy7snVMBtY/qc1WI/W8qih0DZQJ0GH
	McZ9yd+y0PrP+Wr1WKPqZf0i1+vt1qclbFstVHivpulD5F5pMi6p71A8A8z7tQnx5IM8z6
	fvTesc/x6x5YvroEVv3fSswax/KCqK8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ef01lA44;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C691613AA;
	Thu, 31 Dec 2026 17:21:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C3691F000CA;
	Thu, 31 Dec 2026 17:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737662;
	bh=Hg2HEf02LBnxzFUSxfFIyaRvXR2D5rGGc31sQsS8aXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ef01lA44TuCfBdUpEWsJagcO/EGzRulORsa15qAVYa6miWf1+NIy4pcWaqaRg1vUS
	 AcNtXsbuNYkAhtBBp6gYP6GillLW2hIRz5d+McxpTFzOZCz0LiwiUDQ2bYVZ1/eINY
	 IvIS+JVH7LiscLbAi9O+bMTdze0iuAHv0i2SrNFdVZ5LNDEvwk7HTXI/K3vfMWYCpa
	 wnzH8zoWlkhKAH3Hj/Z/AuiO4FUrP0/BWNtDE2M0eMlhCwlbewc+fql4zMRrsiqkbR
	 QZa8oSteF988gsnV3X5xlJB8hWB3j/0vizo1skYwg1wxpsrKLm868ULRrbepYFMb+J
	 E1sbr9PIYY7VA==
Message-ID: <sashiko-outbox-294113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] mm: zswap: allow large swap-in for ranges not
 present in zswap
Reply-To: sashiko-reviews@lists.linux.dev
To: mohamedalibouhaouala@gmail.com, vbabka@kernel.org, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, baolin.wang@linux.alibaba.com
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, david@kernel.org, akpm@linux-foundation.org, hughd@google.com, linux-mm@kvack.org
In-Reply-To: <20261230172014.17106-2-mohamedalibouhaouala@gmail.com>
References: <20261230172014.17106-1-mohamedalibouhaouala@gmail.com>
 <20261230172014.17106-2-mohamedalibouhaouala@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 17:21:01 +0000
X-Stat-Signature: 9n85ewjhwzbfuan13pt5rod8sscz8kde
X-Rspam-User:
X-Rspamd-Queue-Id: 438EE140010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798737663-406693
X-HE-Meta: U2FsdGVkX1+4s7oHd67HIeW/mSXdrZpoeQ7AhHnKts9IgNXK6W932ww+7z5zySeyaZnyU3zDKmORYHsZbOnXicB9HxeYvrdanRuOlTdT0f0UFdVe2+hxopCKg2XJM9hV/YgNcbd/hwSM+WZdYi0rHv6Vfu79PzB/JDhGIjJYUspvqlNw8y49oAwothuQ9KMRFhmmR7K10+06wJMRMf1AOlvu228Fx5cmzdqoGHGK+cn4hlbxWWwruBBN7dU05d0ZPggzbfYp4G7IV1TjUChgyymSi+LfDBF2D5lfB1Upp80/GM5L+uIMP1axp8g/yN3ySs5/Ux0GOv3BcGi4zW01amRsmdKyq/+Urqz58tphAnAdQYTokTiTz0HlOIWhksoLYjE2lOHzvI8R8HcLkHeQ9AMbgeWnVOMPyToSzXHOVPFfEoJikP0h5xxF5s2z/9Uq7M39XSuUOPuEVqzu+Jcj+KpXKaGRkrVNJaWk/xg1ZMvi1xpXT5AgRp3sQqD/lWLal1qtTt0hPlrpYWm+eOs1JiffICqBDe6og0yjxmRmSSWxHMBAwdgDEDOhe2owfV07qSKxAzKHlvLxCgv3H3lEqIXXnL2cubKzJiDvbOmgRbfFK9WlVv/IECA+J24LHRBAwy+p04MAeaiXPYseBOmzQ+AuATlzmIKRnnAvW6t5A++jI1n4w5eRseeiZRfvbQE8dJtyoRXhk/V9JBfieJ+cEDRWpiDCPv4F0/s/dC9DNjFTDsofzUrpf8GeZb0EACtKrB2BigGWhpVOdAAzADaswJgxU+LixOq975pk8ulhDkghf/YhKklx0PldcJyNPBVvjBZelYhFBb+YrSiA/UDHlzG+rQQVVH/49YzYdBXmSQyStDkIlJoFJBCONWE2D6p5i0Gmn/9ltlPVU45RI/dcJ065veWuf7MLLfugSNDQeOmkXABI2+vpi0BjkOChmh8F5gAGwuqKdVAlaLYfLOk
 H8HpY9jM
 v0+s+5Vp+VbXt4UVP1/5+wwjxzewQwrFzFIKDKW+f1vNM+5te3DLRZJd7acKxpw5AP9nBmOel+nNmR4llpQkVxQmLKRjXFlI+Sh5CUe5V/ySEvv8jIT78JBOUoI8HxkK9ydRup4ey42S8A9TAt7E/HX0nrNdkiROgM7zYQVGDs9xuIeLco6hPlR1EnPTxWx0K8X68SDG9s6zV3Ln75fit3wE/0CVThquvEGZ7Th+ggkkZpDgFWaIWRD6d36YCGOkPbv5AXcDYsjz0dllh9W9tqVMquMhYpBldC8iAH0EBahfz2/SRb4D2/a2uykdGku7GmaIcml5CSOvmpuFvTEK2cLT+ISd8+2kgACpkWGIUf1hXcdzW9zeTvysoeGtUxE4tk8qatGXZKCTYUg1ZwRl1w6JIsqUdePCnf6hCC4Mu8lYzuXkzh2p7Y0V517Ob+0kfe9fisQ5tJ837bk5Poe4cZtxP74jIPjxeI1DyP60c2EO3jQ6nE1NonR/gDEbcHh7jxiPmn4NAXSzupHkdCP9pBtl71paVVHxSI+Y83xruxABOQFYSFl0iMPKVOI90Jbjudm+WpKP8r8HR5wk5sa16eUb9V+hl1ulxlrCQ5uGlebq/erOidD2hLPFiKNN272uRBicY34fWC9/PhBrRNSBRqX4UhAIPqMUUTYyWE7nZP+1qLkOtoWKj8lABeCLldDjr+FDjHL1OIPQUzdjiHVz8u3fRrRc5l+0HA12BfX1i+vOdyw4IJSUte9RV7WjWrfZiobqzy7y4bE0sNlc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: zswap: unpinned zswap_large_swapin_ok() race hits
  zswap_load() -EIO
- [Medium] mm: zswap: PTL contention and redundant scans on zswap-backed
  faults
- [Low] mm: zswap: inaccurate kernel-doc and missing context on
  zswap_large_swapin_ok()
--

commit 6895833a63f143e560f1eb0ce9524eec0d6ecc7c
Author: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

mm: zswap: allow large swap-in for ranges not present in zswap

This commit replaces the zswap_never_enabled() gate in
thp_swapin_suitable_orders() and shmem_swap_alloc_folio() with a new
zswap_large_swapin_ok() helper that allows large swap-in when no slot in
the aligned range is present in zswap.

> diff --git a/mm/memory.c b/mm/memory.c
> index 440dc5370b07b..795715e0b5d06 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4925,14 +4925,6 @@ static unsigned long thp_swapin_suitable_orders(st=
ruct swap_info_struct *si,
>  	if (unlikely(userfaultfd_armed(vma)))
>  		return 0;
> =20
> -	/*
> -	 * A large swapped out folio could be partially or fully in zswap. We
> -	 * lack handling for such cases, so fallback to swapping in order-0
> -	 * folio.
> -	 */
> -	if (!zswap_never_enabled())
> -		return 0;
> -
>  	/*
>  	 * Neighbouring slots of a swap file can lie in two extents, and a folio
>  	 * is read with one bio. The flag is set in swapon() and stays, so the
> @@ -4962,12 +4954,16 @@ static unsigned long thp_swapin_suitable_orders(s=
truct swap_info_struct *si,
> =20
>  	/*
>  	 * For do_swap_page, find the highest order where the aligned range is
> -	 * completely swap entries with contiguous swap offsets.
> +	 * completely swap entries with contiguous swap offsets. zswap cannot
> +	 * serve a large folio, so skip orders whose range has a zswap slot.
>  	 */
>  	order =3D highest_order(orders);
>  	while (orders) {
>  		addr =3D ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
> -		if (can_swapin_thp(vmf, pte + pte_index(addr), 1 << order))
> +		if (can_swapin_thp(vmf, pte + pte_index(addr), 1 << order) &&
> +		    zswap_large_swapin_ok(
> +			    softleaf_from_pte(ptep_get(pte + pte_index(addr))),
> +			    order))
>  			break;
>  		order =3D next_order(&orders, order);
>  	}

[Severity: Medium]
Does this add an extra PTE lock acquisition and multi-order PTE and XArray
scans on every zswap-backed anonymous fault?

do_swap_page() calls thp_swapin_suitable_orders() whenever
swap_entry_synchronous() is true, which on non-SWP_SYNCHRONOUS_IO block swap
devices happens only because zswap_is_present(entry, 1) already succeeded.
With the early zswap_never_enabled() return removed, every zswap hit with
mTHP enabled now takes pte_offset_map_lock() and loops through all enabled
orders running swap_pte_batch() and xa_find() under the PTE lock, even
though the faulting entry is already known to be in zswap and every order
will fail.

On SWP_SYNCHRONOUS_IO devices, zswap-backed faults hit the same
guaranteed-to-fail scans under the PTE lock, and shmem_swap_alloc_folio()
similarly repeats the XArray range scan when !(si->flags &
SWP_SYNCHRONOUS_IO).

Gating large swap-in on data_race(si->flags & SWP_SYNCHRONOUS_IO) (or
filtering orders with zswap_large_swapin_ok() before taking the PTE lock)
would avoid the extra lock contention and redundant XArray walks.

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869af..5a247761febe8 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1719,6 +1719,29 @@ bool zswap_is_present(swp_entry_t entry, unsigned =
int nr)
>  	return xa_find(tree, &index, offset + nr - 1, XA_PRESENT);
>  }
> =20
> +/**
> + * zswap_large_swapin_ok() - Check whether a large swap-in can bypass zs=
wap.
> + * @entry: Swap entry identifying the first page of the swap-in range.
> + * @order: Allocation order of the swap-in range.
> + *
> + * Returns true if the swap-in can proceed without requiring pages from
> + * zswap. Large swap-ins are allowed when zswap is disabled or when no
> + * pages within the aligned swap-entry range are present in zswap.
> + *
> + * Returns false if any page in the range is present in zswap.
> + */

[Severity: Low]
Does this kernel-doc match zswap_large_swapin_ok()'s actual contract?

@entry is documented as identifying the first page of the range, but the
function aligns it with round_down() and shmem_swapin_folio() passes a
sub-entry that can point into the middle of a large swap entry.

The description also says large swap-ins are allowed when zswap is disabled,
whereas the code checks zswap_never_enabled() and still returns false if
zswap was disabled at runtime with entries remaining in the pool.

As a new public helper wrapping zswap_is_present(), it should also document
its context requirements (holding a get_swap_device() pin against
zswap_swapoff() and whether the swap range must be pinned).

> +bool zswap_large_swapin_ok(swp_entry_t entry, unsigned int order)
> +{
> +	unsigned long nr =3D 1UL << order;
> +
> +	if (!order || zswap_never_enabled())
> +		return true;
> +
> +	entry =3D swp_entry(swp_type(entry), round_down(swp_offset(entry), nr));
> +
> +	return !zswap_is_present(entry, nr);
> +}

[Severity: High]
Can calling zswap_is_present() on an unpinned range race with zswap_store()
and leave a non-uptodate large folio stuck in the swap cache or poison shmem
data?

zswap_is_present() requires the caller to keep the range pinned, but both
thp_swapin_suitable_orders() and shmem_swap_alloc_folio() check it before
swapin_sync() -> __swap_cache_alloc() sleeps in folio allocation and pins
the range under ci->lock without re-checking zswap_is_present():

CPU0 (do_swap_page / shmem)       CPU1 (reclaim / swapout)
thp_swapin_suitable_orders()
  zswap_large_swapin_ok(S, order)
    zswap_is_present() -> false
pte_unmap_unlock()
swapin_sync()
  __swap_cache_alloc()
    vma_alloc_folio()  [sleeps]
                                  swap_writeout() -> zswap_store(S+k)
                                  evict S+k from swap cache
    spin_lock(&ci->lock)
    __swap_cache_do_add_folio()
    spin_unlock(&ci->lock)
  swap_read_folio()
    zswap_load(large_folio)
      zswap_is_present() -> true  <-- WARN_ON_ONCE, returns -EIO

Because recoverable large-folio handling in zswap_load() is deferred to a
follow-up patch, zswap_load() hits WARN_ON_ONCE, returns -EIO, and unlocks
the non-uptodate large folio in the swap cache.

In do_swap_page(), folio_free_swap() refuses to remove that folio while swap
slots remain referenced, causing persistent VM_FAULT_SIGBUS on subsequent
faults in the range.  In shmem_swapin_folio(), shmem_set_folio_swapin_error=
()
poisons all nr_pages in the mapping and calls swap_range_free() ->
zswap_invalidate(), permanently destroying intact swap and zswap data.

Making the large-folio zswap_load() failure path recoverable before lifting
zswap_never_enabled(), or re-checking zswap_is_present() under ci->lock in
__swap_cache_alloc() and returning -EBUSY to fall back to smaller orders,
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230172014.1710=
6-1-mohamedalibouhaouala@gmail.com?part=3D1

