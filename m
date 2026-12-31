Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B629D606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m706C4jT
Received: by kanga.kvack.org (Postfix)
	id C3E7E6B05B0; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C15566B05B4; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B528A6B05B5; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2662A6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 83E4A1A0211
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:53:47 +0000 (UTC)
X-FDA: 85602758094.04.5288F26
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id C970BA0004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:53:45 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m706C4jT;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798685626;
	b=SnOFT+Wv/B0+5QB2nda5+UxYZ5DUHrIshymUt4VivJbofOgboNzL4Oh5k0zAUjrBl7Yc+n
	i3A71Fy7Ob7qJ6oZ2FBETyEqmNmBK+cc5Nhm6Hgvsjv7yqfmKmiWNJvv5Y2Cmt0N5NR5+e
	7m+Qn0BDPrSa7iPXJHrUDGrlyj6Zn9Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798685626;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E25OcTpvMa74b760YsIVTGILHDbGAhEq12Sms4+rr84=;
	b=a4kD0Tzp0GztnFrUL0qc0mYT2fEwa2/uz/P9jXb6BGXwvhWqppuPwHrBNdN+d/WfwgZZgk
	MuPPupQcJBGl4ET+xMVSrlGzW92M+cxxM5KdiqOd4zc4rJf3CSCKSrPQvAGL7KfINeAynJ
	9mykqjz3pan9LKT4kN+9bUf9KsJo/QA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m706C4jT;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F35E14327D;
	Thu, 31 Dec 2026 02:53:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812C81F000DA;
	Thu, 31 Dec 2026 02:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798685624;
	bh=E25OcTpvMa74b760YsIVTGILHDbGAhEq12Sms4+rr84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m706C4jTGqICEOe5nZ8PwbBpjMHltn5APZA6Y2Bk9p1M/qQxrcyr+3FYfyk8OzzQi
	 vvZThoj/wLPdnorH4KJZ5bRrrN7va3a7ONJZBcSZ+h2q+5NGJMCgg6HH/SXxnfOTG7
	 D2HUUhIpmSQoBU5zZQsNXE/rqoBBcILlTcDwlBvbmtaJsPHulHQrfIiOWp0mJaIJRh
	 hw6B3OI45n025iLrr3/3b9QkCnEXSqLKcxJ44GfP0iF1vRpvljxS5jE6MQVJAULDAC
	 cfqTWmOcUKuc5RBgtR3N93XrhSzLaemHHntP3kcn/HRg7hgAHfSs1NXiqkcdLRUBCX
	 QL50czH3EWkzA==
Message-ID: <sashiko-outbox-293510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mm/filemap: extend VM_SEQ_READ readahead below
 descending faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, =?utf-8?b?TWF0dGhldyBXaWxj?=
 =?utf-8?b?b3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vishal Moola" <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-2-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
 <20261022-bug-mm-mmap-readahead-descending-v3-2-30401a597474@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 02:53:44 +0000
X-Stat-Signature: 3hzcn6pnywje3p9w5gareyzema3grpxw
X-Rspam-User:
X-Rspamd-Queue-Id: C970BA0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798685625-102149
X-HE-Meta: U2FsdGVkX1+d2eqdQayONB9lREYbpBVl1szi5aKG59mYMrRjmhTzB/rLxphujXU5TmnChJtyc4u07/DAEb8BR2BhuklYeqmgXHk35sxRmK/U876DfJzz4eEkgAce5N4AvL49q/YyhKbPA5zGKRXJ+YxT5qQRvm0QSufEiBN39j0qJLzmpb0UUyYEmRCv7Sae2pjXzekXTepcKgEtsWyv0QfW7zzciSGdBie8UFUR96vJ+Fykfzr5bX/7aRJ6WM0NMv6aNP3MyvIT7C23k06X3BnxbittDe8mvTbnH9AUO0qoaHk1ho6+ze1a2BQw0CuzP2ZLb00HpwRlG/uU2lkTfeeYa59nO8P2KbYQZzYzMpUDtEr3ym1qiacJ9e5EwcjHNOODtgSj7RSrGTQSKosln0nRNU7dqYx3vbFKJOxta6rFFaFY5Ypa1c3ZRn0aGb0emAlhYhnrsJSfgnsNvx8y5nZ8SeRVfNofPwn9cwZA9Fn8aejPsGTPttAgdGQvZ/dHQ7o2Uwvu715l51HceOzbs+SfBvKUxgyvwQl3IQRbjAsHvVq6nD/qZDkfF9t2JiLrf/OgMuHcegWnXdZ5UM9ZW4y1Y5ra2DNf3Qf7bC9APLHY6rncACfB5/Ph9kcFlBznOruIYblZgeoadaDHoCKhBarQrcRHIaeh1C2Ly8FvNNzLJCXaVX4LrlNhPZkhfZsxgFIprZ2HqEezmztKEFnUhVhPVFe9oiK6w6c9VSucGk4X1lVKXXZvvuJbi8eyyntoHzLPR2HMh5O+65TfZ/zoW8WxE1zXYrRzZ6U0QtqlxntnjdGdqDs1a+FyTl2cPLZvC63ZmMIQ1KxxQqItfmsRRV1jg88zKlwtd+EbKdsVOlPN8hw1Q+FLl70mPeHaLLPE1srqiiB33QSduUaUgMjdRsepK6SL85AJyM7wmcIfoypHIv6ERDrNNBajBkoJm/Wrd0ppe8o2DNo8ZPlni8i
 XW8IuPao
 RTICRurT+g3jV2vRML2We1Eagpiq3h3o6/cARH3C6XGw2+wUFYw6Ndg38TayBxQNUbqWzScmPh/A5SxKSCagG/wiq5FxKIA0eOUOzgTBZtRx1PJCJMcDxY7SuaugH6YE+XqTUKVRX6ngVia3Sc/iAgmXDRd9rWbuvaM0W3EcI/bFzBhgPkzWBdezJiH60qHFs8g/4AohkGEmJApwPyeRv80wGXJBK0/OHGChj3selQNZGTECtPZZqJGJVvUHfNNkBTH7O7ZYXYGXInLUfKlrb05C/Rba4vpa1jIPgldkA+H90y6MNR4OC/zvDfutPcUE7lVcgZHjaxb23+Qeo5hGDkizQYwfSVwfRC29351VPstBMyujiziJm+RQMsEIJcDWPxgsK/k2W9ilbxmj3EjkqZmOUazGzcIa7hjyTJOHPpacdYjwDnGLiuqA9jor6kqko1y5gZx2cBExCh6bzsdG8cs612UD4GcKguGYZ2dEVsaVHR8wqrNHBfkc6mYm5dIBHtC5YMtLl0v2NSYKFUToB0qZ8W7/UZbGeKOivdQbnos8FDhVcjMvZAxnGdRETnLk0Tg7MtYBvQ/n6l2+xg5JuVKlB7lat9UbiaZzzw8VNTZgBRYLkZ+EbGRvUr0gTxhUCZl1QCMkYdsXZzTUxvTf65aBTQnMVGnlMdekflcoyXximDQOg3c4+Ri09KHT0mzalFdgd6zhjVDqDLO5+LMqfiGUsT2YwyElDfahspaBIe1kcobD8o1j167iWNo0r4IH2Ui/H8ey0whtE45IRlbZhccCiy6yrfLsqcrt/Y+PcgqydzDXqc9joWNPk+cOEtiAX0snpZFCBFS+UgZkIjxJycxc/kkWmmDlVmvf+rCWQOUhFZoPYm4XbbEgnP5bE8AksFuFcSTy9daR7OY/IcniZSvQLSOstbjL6uuG3RhzWGqQ2zRBttqDl74UI+z6Mlrq8JjY+FMInN0Wxii4V6KhJXnU+CiF0
 HTg6CIlE
 wUX+JUvrRhI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] mm: non-nr-multiple ra_pages breaks descending continuation
  and order growth
- [Medium] mm: rounddown_pow_of_two(0) UB in do_sync_mmap_readahead()
  with 256K pages
- [Medium] mm: unlocked ra_pages reloads cause rounddown_pow_of_two(0)
  and ilog2(0) UB
- [Medium] mm: unlocked ra->start reread in do_sync_mmap_readahead()
  underflows size
- [Medium] mm: unaligned descending window start defeats large-folio
  allocation
- [Medium] mm: do_sync_mmap_readahead() puts fault last in ra_pages
  window with no async
- [Medium] mm: weak 1-page probe and alignment check in
  do_sync_mmap_readahead()
--

commit e345b02e876abd16d71960167e01d25f0f1fa960
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

mm/filemap: extend VM_SEQ_READ readahead below descending faults

This commit adds descending readahead in do_sync_mmap_readahead() for
VM_SEQ_READ mappings.  When a fault hits an aligned boundary with the page
above cached and the page below absent, it reads an ra_pages window ending
at the faulting page and raises ra->order on extending windows.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 39f993845b7e7..016c8cf301ac2 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -3473,8 +3473,36 @@ static struct file *do_sync_mmap_readahead(struct =
vm_fault *vmf)
>  			return fpin;
> =20
>  		if (vma_test(vma, VMA_SEQ_READ_BIT)) {
> +			/*
> +			 * Expect a stream that runs towards lower offsets to
> +			 * fault on the last page of an aligned block. Random
> +			 * reads seldom do.
> +			 */
> +			unsigned long nr =3D min_t(unsigned long, ra->ra_pages,
> +						 VM_READAHEAD_PAGES);
> +
> +			nr =3D rounddown_pow_of_two(nr);

[Severity: Medium]
Can rounddown_pow_of_two(nr) be called with nr =3D=3D 0 on kernels built wi=
th
CONFIG_PAGE_SIZE_256KB=3Dy?

VM_READAHEAD_PAGES is (SZ_128K / PAGE_SIZE), which evaluates to 0 with
256 KiB pages, while bdi->ra_pages can still be non-zero via
blk_apply_bdi_limits() or sysfs.

Passing 0 to __rounddown_pow_of_two() executes 1UL << (fls_long(0) - 1),
causing shift-out-of-bounds undefined behavior (a UBSAN splat or panic under
CONFIG_UBSAN_TRAP) and breaking the alignment filter.

[Severity: Medium]
Can concurrent zeroing of ra->ra_pages trigger undefined behavior in
rounddown_pow_of_two() or page_cache_ra_order()?

file->f_ra.ra_pages is shared across threads without a lock and can be
reduced to 0 by shrink_readahead_size_eio() on read -EIO:

CPU0                              CPU1
do_sync_mmap_readahead()
  if (!ra->ra_pages) /* non-zero */
                                  shrink_readahead_size_eio()
                                    ra->ra_pages /=3D 4; /* becomes 0 */
  nr =3D min_t(..., ra->ra_pages, ...)
  rounddown_pow_of_two(nr)        <-- shift-out-of-bounds

If the zeroing happens later, after maybe_unlock_mmap_for_io(), the second
reload sets ra->size =3D 0 and calls page_cache_ra_order(), where ilog2(0) =
is
undefined and leaves new_order unclamped.  Snapshotting ra->ra_pages once
with READ_ONCE() before the zero check avoids both races.

>  			fpin =3D maybe_unlock_mmap_for_io(vmf, fpin);
> -			page_cache_sync_ra(&ractl, ra->ra_pages);
> +			/* A congested cgroup reads only the faulting page */
> +			if (blk_cgroup_congested() ||
> +			    !IS_ALIGNED(vmf->pgoff + 1, nr) ||
> +			    !filemap_descending(mapping, vmf->pgoff, 1)) {
> +				page_cache_sync_ra(&ractl, ra->ra_pages);
> +				return fpin;
> +			}

[Severity: Medium]
As reported by Andrew Morton on v2 [1], is a single-page shared page-cache
probe in filemap_descending() plus the nr alignment check too weak to
identify a descending reader?

filemap_descending(mapping, vmf->pgoff, 1) only checks whether index + 1 is
cached and index - 1 is absent, which concurrent readers or partial eviction
can satisfy.  On 64 KiB page kernels VM_READAHEAD_PAGES is 2, so the
alignment check passes for half of all offsets.

A misprediction turns a single-page read in page_cache_sync_ra() into a
synchronous downward read of the full uncapped ra->ra_pages window (possibly
past vma_start_pgoff(vma)), amplifying I/O and polluting the page cache.

> +			/*
> +			 * Read the window that ends at the faulting page, with
> +			 * larger folios each time it extends the previous one.
> +			 */
> +			ra->order =3D ra->start =3D=3D vmf->pgoff + 1 ?
> +				    ra->order + 2 : 0;
> +			ra->start =3D vmf->pgoff + 1 -
> +				    min_t(unsigned long, ra->ra_pages,
> +					  vmf->pgoff + 1);
> +			ra->size =3D vmf->pgoff + 1 - ra->start;
> +			ra->async_size =3D 0;
> +			ractl._index =3D ra->start;
> +			page_cache_ra_order(&ractl, ra);

[Severity: Medium]
Does checking IS_ALIGNED(vmf->pgoff + 1, nr) before checking continuation
break descending readahead when ra->ra_pages is not a multiple of nr?

When ra->ra_pages is not a multiple of nr (such as from a non-power-of-two
io_opt in blk_apply_bdi_limits() or sysfs read_ahead_kb), subtracting
ra->ra_pages leaves ra->start unaligned to nr.

The extending fault at vmf->pgoff =3D ra->start - 1 then fails the alignment
check and falls back to page_cache_sync_ra() for up to nr - 1 single-page
faults, each scanning the cached window above in page_cache_ra_unbounded().

By the time an nr-aligned offset is reached, ra->start =3D=3D vmf->pgoff + =
1 is
false, pinning ra->order to 0 on every window.

[Severity: Medium]
Does stepping ra->start downward by ra->ra_pages without aligning to
1UL << ra->order prevent full-order folio allocations?

On a file whose size is a multiple of 2 * nr (including the 2 GiB benchmark
file with nr =3D 32), the first descending window triggers at EOF - 32.
Because ra->start is never aligned to 1UL << ra->order (unlike
page_cache_async_ra()), every window stays locked to a -32 page offset.

In page_cache_ra_order(), the unaligned index caps the leading folio at
order 5 (32 pages), leaving only ra->ra_pages - 32 pages before limit.  No
full-order folio can fit for power-of-two ra->ra_pages in 64..512 (zero
2 MiB folios at read_ahead_kb =3D 2048), and 8 MiB windows fragment at the =
end.

[Severity: Medium]
Can rereading the unlocked shared ra->start to compute ra->size and
ractl._index underflow ra->size?

After maybe_unlock_mmap_for_io(), another thread sharing the struct file can
overwrite ra->start between the store and the reloads (for example under
CONFIG_KCSAN or register spill):

CPU0                              CPU1
do_sync_mmap_readahead()
  ra->start =3D vmf->pgoff + 1 - ...
                                  page_cache_sync_ra()
                                    ra->start =3D higher_pgoff
  ra->size =3D vmf->pgoff + 1 - ra->start
                                  <-- unsigned underflow to ~UINT_MAX
  ractl._index =3D ra->start
  page_cache_ra_order(&ractl, ra)

An underflowed ra->size causes page_cache_ra_order() to read up to EOF under
filemap_invalidate_lock_shared() and memalloc_nofs_save(), while a racing
store equal to vmf->pgoff + 1 sets ra->size =3D 0 and hits ilog2(0) undefin=
ed
behavior.  Computing size and start in locals before storing fixes this.

[Severity: Medium]
As reported by Andrew Morton on v2 [1], does placing the faulting page at
the end of an uncapped ra->ra_pages window with ra->async_size =3D 0 hurt
fault latency and prevent async I/O overlap?

page_cache_ra_order() submits folios in ascending offset order, so the
faulting folio is submitted last and the fault can stall behind I/O for up
to ra->ra_pages - 1 preceding pages (nearly 8 MiB in the benchmark).

Setting ra->async_size =3D 0 also omits PG_readahead, and
do_async_mmap_readahead() only handles descending readahead for
VMA_HUGEPAGE_BIT, so the next window's I/O cannot overlap with processing of
the current window.

[1] https://lore.kernel.org/r/20261227224653.0c5013ef4c3e02f3748ab255@linux=
-foundation.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261022-bug-mm-mma=
p-readahead-descending-v3-0-30401a597474@linux.dev?part=3D2

