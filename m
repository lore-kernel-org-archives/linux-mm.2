Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6D17606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCbVJbAw
Received: by kanga.kvack.org (Postfix)
	id 699C66B05B1; Sat, 12 Dec 2026 21:21:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66FAE6B05B2; Sat, 12 Dec 2026 21:21:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 585FE6B05B3; Sat, 12 Dec 2026 21:21:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 200FB6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:21:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 65753120C86
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:21:12 +0000 (UTC)
X-FDA: 85537357584.10.D8645F5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id A79378000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:21:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mCbVJbAw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128470;
	b=giWcOWEwac5D0lQnmk3oqxWrz9BSwsnaWN8NkDBnW695wfnKV2Mg42/65Mw/FvlJYEwOgx
	GdX0DaK4U7w54Te3KheVXU7JW3T6UIKCuzvQNVVqytqmzDtOqRbpSj1P+YmmHqf0kX2yxH
	n5wrjVqbxE1NuDRujklaQGFqxm11sSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128470;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BTeDQ8uzFh5wDia+yy5dLrNR8aKTsoxcfX6epdlhpFk=;
	b=GbeMGDuRQ3ENHZt68ky+mkyirU3xx1cZcoGEG1jvj4Td2XSvZvoX7SCvzVv2zaZvQ4XoAU
	88f4PFYE5I/TQAvGvdY4RN8YalQQH9ugUTdjSBAhv0bMFuoMZ8BCBeNpzBJYeJ/ImVi2p7
	oT7hB41B41AtYk7fY4L7BZeZBX4/PmI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mCbVJbAw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22FC760D7A;
	Sun, 13 Dec 2026 02:21:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841D31F00936;
	Sun, 13 Dec 2026 02:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128469;
	bh=BTeDQ8uzFh5wDia+yy5dLrNR8aKTsoxcfX6epdlhpFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mCbVJbAwOXQIvKN35YKNNJdAdT5cuKF0Mnym8UUC5C7J4ozfn6LiqLlNTItEPpZqp
	 DdkrsYvFslfNBU6f3IfEJc1fWlNtdx+/wSnagFYcd2NIjswms5vy8J4vlxOb3wlYBQ
	 7csEdePdPZSoMxIAhc+AOcS8vJ10QeB/uzz7my0+gSyiVyHMVuOQE40yuoo+LBrpRM
	 dpr6Hf7oFHk/75IXXngzn3ZANsq6+ym3okVHj5CZdIPlcvjFqLqCqkiENWNJ++S5+h
	 LC8Yv9yuSCInqe7cNjGSiXmcQ2So3YE/srjzYuMvVj6sHTP7VJGmsoi+/f804DgbVj
	 LS3HJiVycH35w==
Message-ID: <sashiko-outbox-266214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 2/4] zram: support compression at the granularity
 of multi-pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nanzhe Zhao" <nzzhao.sigma@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Nanzhe Zhao" <zhaonanzhe@xiaomi.com>, linux-mm@kvack.org, "Jens Axboe" <axboe@kernel.dk>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Minchan Kim" <minchan@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris
 Li" <chrisl@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Kanchana P Sridhar" <kanchana.p.sridhar@intel.com>, "Wajdi
 K Feghali" <wajdi.k.feghali@intel.com>, "Bala Seshasayee" <bala.seshasayee@linux.intel.com>, "Nick
 Terrell" <terrelln@fb.com>, "Barry Song" <baohua@kernel.org>, "Tangquan
 Zheng" <zhengtangquan@oppo.com>, "Bo Zhang" <zhangbo56@xiaomi.com>
In-Reply-To: <20261212110548.2540976-3-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
 <20261212110548.2540976-3-nzzhao.sigma@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:21:05 +0000
X-Stat-Signature: rccw1ig1fesdpkxdqytyyb48bdnmaikn
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A79378000C
X-HE-Tag: 1797128470-274708
X-HE-Meta: U2FsdGVkX18bAmKCzDzMwG/yp03OEAUDmp+qyo5qJ3U7dgCas9eFMAq+Erg8NnhZsPxdE/6fwAIgAHO026huyIREUyfMK8sQXmoOg8BU8zzN2VFEMFud+4ougnJAwtjcL8clyyNHv0yWZSDriGmZVKzjfv14wmzn1ZSenhOcxzO784KkqZ+/tyP00W8WbbpSqiDFVIBv6pxy2S7jIM4igGDoCWQ/9hgrjmrlZyxo0Sz2l2pLWU6ckpxgs0JSJqVxespaQxWfns8knYTn443Oncra3YjLckYyXrd2OgjArO/2i/Z+/rMnA7+Wx+8+Z6WY1lveWvJkx5l7HMUfjfWJZjmgSaFTxEW1nn3fJMUjIPdvSmfxZjCpaln4IoLeIda5mlExFGO4G/uqmvybHxBfCRXR3HDFaRd6uzxBO97jry85hDspuKtiPzuhSazUwoBDOMYeeV+HSVI3BXlcknaCXFdlX3EKmK3+BF6m31m8y1rAtPZsJ1Kgz/eQw8TcL5mR3Mv0mK+oUPbYDS0yYJZJu59mn/iIEvu1n1P9yHPRZ7UpozY0VNbY4BQBUZqgkkELG1o2sKEtM3HBVoNkEJR61cDuBnNDgO3CzeC9RbIfA5bIYxUsMKU3nHfDaER75I+fD0T1oKdZRVKtB1obp04w8d+Wi8xzTe6JPBjkw3fuRDSUIVxsL/JRLi4NhdAL9qXDtrfljMBi6wqQo6QJy0ekyPXy/w3sifS54ucvSefBlL9wtpmDEVHOYFvbCFmU/NSgmBkcTDnBM4mSEi5fBHnwD0il4hg7sf5fcf0bKCm8gXQ5fiGbWGFrUCUnf2wo+SqKmcsXwo3kidR3r0Vtu/L63RoSRCsGhzBLjD936daCzhA/HKQfKkGBcFCRwp2DgboF88HrNLmCvw33Wf2JGNt9fiGBxL5ZaQDM6xEBbYM7BLz2ScK+3Cv50ty1p4N8BjW11aF5kpb/V2AJnZf68t8
 4DT8e6dB
 6X2UUftrKFfm6hZMNQRnJEmhs0y4eN5ElmdcuKaEE23PFvs7FoIoR4JbT3utjdI4x0/mmqWU1H2jKFxotXWKE1I+6tPTQblf57HAMF+W9ur//IcjN0Pdcy0NUExPv2PgQ4s6bPlX8mI4PUCp8nF8Vtjqcm+mH1prwebYvc3TewgIv7PDBC+DNgfITBIMEm/xeoaqE88nKkwwmlT10ytgz92vcJO5ukF/xi2/pN1IxLVn6tvjEk+IkEDS0UA2+879EIkiIz2VX4DKgYyGN1jp/KdcaAP7LkrkuH3oQcyYk/hHFMC1bJNmrSKf9E/mpQydNjmRE0oZ+/0da6cZkeSu21Om6SEWNUP93rsUAFQBJWMn63T4zGs7GqNGjRwDZKTkAxy6sIbSLm7sIaCN3uh6izvY1QBeWk3JrOXFluVc4IvDBYerIb0NQvB7c882RcP7U86bTqfqWasLpmsGZ2n2cFQSE8R/KlbbyHPtJXbh9qZ/3Y1ycTxmxj4F9Fteak2djVGKR9dygwXM1i4tyxSFiZGfZuwTr8CAoPH5wx69HepvSEh8EQx86Nwa2YvKp9PAmcDEDmO1rPe80MJHm54VyFij9TTuFMUoUNURG1Bb0wMRncGQKvOeT0oY3Fz9WXc2SGHiwdtiIFVstibiBOOtR2P2X0cm9ScGv5HrHK2JHsNN7optAV5DSSs/G5ES4PPVkFcxr2mfdZ2xTbgMLlRXgnx2anJpggTszjsfRSXx89HWlq4ynRqYKDnpAS4e1s9ZdvfZFiY55UDgY5hL3qllLGRJOOgyJOehjvxVhher4Bgqb9Q3/uafxn67kGkdodJg3D87gLpe+nQvgAKtLuCxzYNKbualYMgLGCnlQPeEoc+Ro6JkeaJ0COT+PDPXi7Sx9GsTM5EMUxRlBHaKbGkXHM5glDWUtE8reck97BXkioQl8s4o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] zram: read paths lack locked multi-page group recheck and retry
- [High] zram: zram_bio_read_group() only flushes dcache for the first
  page of bvec
- [High] zram: unconditional kzalloc_obj() and zs_rebind_handle() on
  every write
- [High] zram: missing group recheck in __zram_write_page() breaks
  zs_rebind_handle()
- [Medium] zram: single-page write lacks group recheck and keeps
  multi-page flags
- [Medium] zram: zram_bio_discard() frees slots before discard start on
  race
- [Medium] zram: zram_want_multi_write() checks iter->bi_size instead of
  bvec length
- [Medium] zram: zram_read_partial_from_zspool() forces
  ZCOMP_DSTRM_EXCLUSIVE
- [Medium] zram: zram_write_page() holds zstrm and slot locks during
  compression
- [Medium] zram: missed slot_trylock() pins multi-page groups and
  amplifies writes
- [Low] zram: multi-page bio stats incremented before -EAGAIN fallback
--

commit d3aef0958eba19a1c58b4d9f4be856729405d83c
Author: Tangquan Zheng <zhengtangquan@oppo.com>

zram: support compression at the granularity of multi-pages

This commit adds multi-page compression and decompression support to zram
under CONFIG_ZRAM_MULTI_PAGES, grouping ZCOMP_MULTI_PAGES_NR aligned slots
under the head slot's bit-lock and handle.

> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> index b733dd148f235..f528edb53c734 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c

[ ... ]

> @@ -2089,7 +2142,59 @@ static bool zram_meta_alloc(struct zram *zram, u64=
 disksize)
>  	return true;
>  }
> =20
> -static void slot_free(struct zram *zram, unsigned long index)
> +#ifdef CONFIG_ZRAM_MULTI_PAGES
> +
> +/*
> + * Count how many of the ZCOMP_MULTI_PAGES_NR slots at @index's aligned
> + * head still carry ZRAM_COMP_MULTI_PAGES, which is the number of live
> + * references to the multi-page group's object.
> + *
> + * The flags are changed under the head slot's lock.
> + */
> +static inline int __test_multi_pages_comp(struct zram *zram,
> +					 unsigned long index)
> +{
> +	unsigned long head =3D zram_slot_aligned_head(index);
> +	int i, count =3D 0;
> +
> +	for (i =3D 0; i < ZCOMP_MULTI_PAGES_NR; i++) {
> +		/*
> +		 * Check the slot's multi-page flag without lock as a hint.
> +		 * Callers will recheck while holding the head slot lock.
> +		 */
> +		if (data_race(READ_ONCE(zram->table[head + i].attr.flags)) &
> +		    BIT(ZRAM_COMP_MULTI_PAGES))
> +			count++;
> +	}
> +
> +	return count;
> +}

[Severity: High]
Can a torn lockless scan in __test_multi_pages_comp() lead to a slab
use-after-free on tmp in zs_page_migrate() or migrate_zspage()?

When a group starts with only slot 3 flagged, an order-0 swapout to slot 1
can observe 0 across the whole loop while the group stays continuously
active:

CPU0 (slot 1 write)       CPU1 (slot 0 write)       CPU2 (slot 3 free)
__test_multi_pages_comp()
  reads i=3D0,1,2 -> 0
                          zram_bvec_write_..._partial()
                            sets flag on slot 0
                                                    zram_slot_free_notify(3)
                                                      nr_multi=3D=3D2, clea=
rs 3
  reads i=3D3 -> 0
zram_bio_write_one_page(1)
  slot_lock(1)
  slot_free_group(1, true, 1)  <-- frees table[0], leaves table[1] & flag 0
  zs_rebind_handle(&table[1], tmp)

Because __zram_write_page() does not recheck __test_multi_pages_comp() under
slot_lock(), slot_free_group() frees table[0] (destroying slot 0's data)
while keeping ZRAM_COMP_MULTI_PAGES on slot 0, and leaves table[1].handle
allocated even after zram_slot_free_notify(1) later runs.

If a second order-0 swapout to slot 1 hits the same torn read,
slot_free_group() again leaves table[1].handle allocated.
zs_rebind_handle() then bails out early with WARN_ON_ONCE because the
destination handle is still allocated, and write_compressed_page() or
write_incompressible_page() calls kfree(tmp) while the zspage object header
still points to tmp, causing a slab use-after-free during zsmalloc
compaction or page migration.

[ ... ]

> @@ -2235,28 +2386,38 @@ static int read_from_zspool_raw(struct zram *zram=
, struct page *page,
>   * Corresponding ZRAM slot should be locked.
>   */
>  static int read_from_zspool(struct zram *zram, struct page *page,
> -			    unsigned long index)
> +			    unsigned long index, unsigned long page_size)
>  {
>  	if (test_slot_flag(zram, index, ZRAM_SAME) ||
>  	    !zs_handle_is_allocated(&zram->table[index].handle))
> -		return read_same_filled_page(zram, page, index);
> +		return read_same_filled_page(zram, page, index, page_size);
> =20
>  	if (!test_slot_flag(zram, index, ZRAM_HUGE))
> -		return read_compressed_page(zram, page, index);
> +		return read_compressed_page(zram, page, index, page_size);
>  	else
> -		return read_incompressible_page(zram, page, index);
> +		return read_incompressible_page(zram, page, index, page_size);
>  }
> =20
> -static int zram_read_page(struct zram *zram, struct page *page,
> -			  unsigned long index, struct bio *parent)
> +static int zram_read_page_size(struct zram *zram, struct page *page,
> +			       unsigned long index, struct bio *parent,
> +			       unsigned long page_size)
>  {
>  	int ret;
> =20
>  	slot_lock(zram, index);
> +#ifdef CONFIG_ZRAM_MULTI_PAGES
> +	/*
> +	 * A slot under swapin is alive in the swap layer, so the allocator
> +	 * cannot hand it out to another swapout.  A concurrent swapout
> +	 * cannot free this slot through zram write while it is being read.
> +	 */
> +	WARN_ON_ONCE(page_size !=3D PAGE_SIZE &&
> +		     !__test_multi_pages_comp(zram, index));
> +#endif
>  	mark_slot_accessed(zram, index);
>  	if (!test_slot_flag(zram, index, ZRAM_WB)) {
>  		/* Slot should be locked through out the function call */
> -		ret =3D read_from_zspool(zram, page, index);
> +		ret =3D read_from_zspool(zram, page, index, page_size);
>  		slot_unlock(zram, index);

[Severity: High]
Can a concurrent free or write between the lockless check in
zram_bio_read() and slot_lock() crash zs_obj_read_sg_begin() or leak stale
decomp_buf bytes?

A non-exclusive reader of /dev/zramN (such as blkid or udev) can race with
swap freeing or replacing the group:

CPU0                                CPU1
zram_bio_read()
  __test_multi_pages_comp() !=3D 0
  zram_bio_read_group()
                                    zram_slot_free_notify()
                                      slot_free_group()
                                    zram_bio_write_one_page(head)
                                      stores 1-page ZRAM_HUGE at head
    zram_read_page_size(..., multi)
      slot_lock(head)
      read_incompressible_page()
        zs_obj_read_sg_begin()  <-- NULL deref on get_next_zpdesc()

Both zram_read_page_size() and zram_bvec_read_multi_pages_partial() only
warn instead of unlocking and returning -EAGAIN when the group has gone.
When table[head] holds a single-page ZRAM_HUGE object,
zs_obj_read_sg_begin() with ZCOMP_MULTI_PAGES_SIZE enters the two-page
branch and dereferences NULL from get_next_zpdesc().  On a partial read of
a single-page compressed object, zram_read_partial_from_zspool() copies
from unzeroed zstrm->decomp_buf past PAGE_SIZE, leaking stale data.

The reverse race also lacks a recheck: if a single-page read acquires
slot_lock() after a multi-page group was installed, zram_read_page_size()
reads an empty member slot as zeroes or fails decompression on head with
BLK_STS_IOERR.  Both directions should recheck under slot_lock() and retry
in zram_bio_read().

[ ... ]

> +static int write_incompressible_page(struct zram *zram, struct page *pag=
e,
> +				     unsigned long index, unsigned int page_size,
> +				     int nr_pages)
>  {
> +	struct zs_handle *tmp;
>  	void *src;
>  	int ret;
> =20
> -	slot_lock(zram, index);
> -	slot_free(zram, index);
> +	/* Same replace-after-success pattern as write_compressed_page(). */
> +	tmp =3D kzalloc_obj(struct zs_handle, GFP_NOIO);
> +	if (!tmp)
> +		return -ENOMEM;
> +
>  	src =3D kmap_local_page(page);
> -	ret =3D zs_store(zram->mem_pool, &zram->table[index].handle, src,
> -		       PAGE_SIZE, GFP_NOIO | __GFP_NOWARN |
> +	ret =3D zs_store(zram->mem_pool, tmp, src, page_size,
> +		       GFP_NOIO | __GFP_NOWARN |
>  		       __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
>  	kunmap_local(src);
>  	if (ret) {
> -		slot_unlock(zram, index);
> +		kfree(tmp);
>  		return ret;
>  	}
> =20
> +	slot_free_group(zram, index, true, nr_pages);
> +	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle, tmp);
> +	kfree(tmp);

[ ... ]

> +static int write_compressed_page(struct zram *zram, struct page *page,
> +				 unsigned long index, struct zcomp_cstrm *zstrm,
> +				 unsigned int comp_len, int nr_pages)
>  {
> +	struct zs_handle *tmp;
> +	int ret;
> =20
> +	/*
> +	 * Store the new object into a temporary handle first, then free
> +	 * the old object and rebind the new object to the slot after
> +	 * zs_store() succeeds.  This preserves the old object if
> +	 * zs_store() fails.
> +	 */
> +	tmp =3D kzalloc_obj(struct zs_handle, GFP_NOIO);
> +	if (!tmp)
>  		return -ENOMEM;
> =20
> +	ret =3D zs_store(zram->mem_pool, tmp, zstrm->buffer, comp_len,
>  		       GFP_NOIO | __GFP_NOWARN |
>  		       __GFP_HIGHMEM | __GFP_MOVABLE, page_to_nid(page));
>  	if (ret) {
> -		slot_unlock(zram, index);
> +		kfree(tmp);
>  		return ret;
>  	}
> =20
> +	slot_free_group(zram, index, true, nr_pages);
> +	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle, tmp);
> +	kfree(tmp);

[Severity: High]
Does this add an unconditional kzalloc_obj(), double zsmalloc occupancy,
and zs_rebind_handle() to every compressed and incompressible zram write?

Even when CONFIG_ZRAM_MULTI_PAGES is disabled or when writing to an empty
slot, both write_incompressible_page() and write_compressed_page() now
allocate and free a slab object per write, hold old and new zsmalloc
objects simultaneously during overwrites, and call zs_rebind_handle(),
which reacquires size_class->lock and remaps the zspage header.  Under
memory pressure during swapout, the extra GFP_NOIO allocation and doubled
occupancy also increase swapout failures.

In addition, __zram_write_page() now holds the per-CPU zstrm->lock until
after slot_unlock() instead of releasing zstrm immediately after
zs_store().  Can the replace-after-success path be limited to overwrites
that actually need to preserve sibling slots in a multi-page group?

[ ... ]

> +	if (!locked)
> +		slot_lock(zram, index);
> +	if (same_filled)
> +		ret =3D write_same_filled_page(zram, element, index, nr_pages);
> +	else if (huge)
> +		ret =3D write_incompressible_page(zram, page, index, page_size,
> +						nr_pages);
> +	else
> +		ret =3D write_compressed_page(zram, page, index, zstrm, comp_len,
> +					    nr_pages);
> +	if (!locked) {
> +		slot_unlock(zram, index);
> +		if (zstrm)
> +			zcomp_cstrm_put(zstrm);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Does __zram_write_page() corrupt a newly installed multi-page group when
entered on the single-page path?

Between the lockless check in zram_want_multi_write() and slot_lock() here
(which spans zcomp_compress()), a concurrent REQ_SWAP write can install a
multi-page group at head:

CPU0                                CPU1
zram_bio_write()
  zram_want_multi_write() -> false
  zram_bio_write_one_page()
    __zram_write_page(..., PAGE_SIZE)
      zcomp_compress()
                                    zram_bio_write(REQ_SWAP)
                                      installs multi-page group at head
      slot_lock(index)
      write_compressed_page()
        slot_free_group(..., true, 1)  <-- frees head, keeps MULTI_PAGES

Because __zram_write_page() does not recheck __test_multi_pages_comp()
after taking slot_lock() and all three write helpers pass keep_flags =3D tr=
ue
even when nr_pages =3D=3D 1, slot_free_group() frees table[head] (destroying
the sibling slots' data) while keeping ZRAM_COMP_MULTI_PAGES set on the
group.  Writing a 1-page object into table[head] then leaves a PAGE_SIZE
object under ZRAM_COMP_MULTI_PAGES, causing stat underflow and out-of-size
multi-page reads, while writing into a non-head slot leaves table[head]
empty and orphans table[index].handle.

Rechecking __test_multi_pages_comp() under slot_lock() when !locked and
retrying through the multi-page partial write path would avoid this.

> +
> +static int zram_write_page(struct zram *zram, struct page *page,
> +			   unsigned long index, unsigned int page_size)
> +{
> +	int ret;
> +	struct zcomp_cstrm *zstrm;
> +
> +	if (page_size =3D=3D PAGE_SIZE)
> +		return __zram_write_page(zram, page, index, PAGE_SIZE, NULL);
> +
> +	zstrm =3D zcomp_cstrm_get(zram->comps[ZRAM_PRIMARY_COMP]);
> +	slot_lock(zram, index);
> +	ret =3D __zram_write_page(zram, page, index, page_size, zstrm);
> +#ifdef CONFIG_ZRAM_MULTI_PAGES
> +	if (!ret)
> +		set_slots_multi_pages(zram, index, page_size >> PAGE_SHIFT);
> +#endif
> +	slot_unlock(zram, index);
> +	zcomp_cstrm_put(zstrm);
> +
>  	return ret;
>  }

[Severity: Medium]
Why does zram_write_page() acquire both zstrm->lock and slot_lock() before
calling __zram_write_page() for full multi-page writes?

Unlike a partial RMW write, a full multi-page write does not read existing
slot state before compressing.  Pre-acquiring both locks holds the group
head bit-lock across 16-32 KiB page_same_filled() scans and compression
(widening sibling contention and the slot_trylock() miss window in
zram_slot_free_notify()), and keeps zstrm->lock held across higher-order
zs_store() allocations in write_incompressible_page().

Moving set_slots_multi_pages() into the slot_lock() section of
__zram_write_page() when page_size > PAGE_SIZE avoids taking either lock
early.

[ ... ]

> @@ -2762,49 +3016,369 @@ static void zram_bio_discard(struct zram *zram, =
struct bio *bio)
>  	slot_lock(zram, head);
>  	page_size =3D zram_slot_page_size(zram, index);
>  	data_head =3D page_size =3D=3D PAGE_SIZE ? index : head;
>  	offset =3D page_offset + ((index - data_head) << PAGE_SHIFT);
> =20
>  	if (offset) {
> -		if (n <=3D (PAGE_SIZE - offset))
> +		if (n <=3D page_size - offset) {
> +			slot_unlock(zram, head);
>  			goto end_bio;
> -
> -		n -=3D (PAGE_SIZE - offset);
> -		index++;
> +		}
> +		n -=3D page_size - offset;
> +		index =3D data_head + (page_size >> PAGE_SHIFT);
>  	}
> +	slot_unlock(zram, head);
> =20
>  	while (n >=3D PAGE_SIZE) {
> -		slot_lock(zram, index);
> -		slot_free(zram, index);
> -		slot_unlock(zram, index);
> -		zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
> -		index++;
> -		n -=3D PAGE_SIZE;
> +		head =3D zram_slot_aligned_head(index);
> +		slot_lock(zram, head);
> +		page_size =3D zram_slot_page_size(zram, index);
> +		data_head =3D page_size =3D=3D PAGE_SIZE ? index : head;
> +		if (n < page_size) {
> +			/* the request ends inside this object, leave it alone */
> +			slot_unlock(zram, head);
> +			break;
> +		}
> +		slot_free_group(zram, index, false, page_size >> PAGE_SHIFT);
> +		slot_unlock(zram, head);
> +		zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE,
> +			      page_size >> PAGE_SHIFT);
> +		index =3D data_head + (page_size >> PAGE_SHIFT);
> +		n -=3D page_size;
>  	}

[Severity: Medium]
Can zram_bio_discard() free live slots that lie before the discard range?

When a discard bio starts at an unaligned slot (such as discard_swap()
skipping the swap header at page 0) while slots 0..3 are single-page,
offset is 0 and the loop enters with index > head.  If a concurrent
REQ_SWAP write installs a multi-page group at head before slot_lock(head):

CPU0 (discard at index=3D1)           CPU1 (REQ_SWAP at head=3D0)
zram_bio_discard()
  slot_lock(0)
  page_size =3D PAGE_SIZE (offset=3D0)
  slot_unlock(0)
                                    zram_bio_write_group()
                                      installs multi-page group at 0
  while (n >=3D PAGE_SIZE)
    slot_lock(0)
    data_head =3D 0  (index=3D1 !=3D 0)
    slot_free_group(1, false, ...)  <-- frees live slot 0 before discard

Because the loop does not check index !=3D data_head, slot_free_group()
destroys live slots [data_head .. index - 1].  It also subtracts a full
page_size from n while advancing index from data_head, leaving the
trailing (index - data_head) pages of the discard request unprocessed.

[ ... ]

> +	} else {
> +		prio =3D get_slot_comp_priority(zram, index);
> +		zstrm =3D zcomp_dstrm_get(zram->comps[prio],
> +					ZCOMP_DSTRM_EXCLUSIVE);
> +		ret =3D zcomp_decompress(zram->comps[prio], zstrm,
> +				       ZCOMP_DSTRM_EXCLUSIVE, sg, size,
> +				       zstrm->decomp_buf, page_size);
> +		if (!ret) {
> +			dst =3D kmap_local_page(bvec->bv_page);
> +			memcpy(dst + bvec->bv_offset,
> +			       zstrm->decomp_buf + offset, bvec->bv_len);
> +			kunmap_local(dst);
> +		}
> +		zcomp_dstrm_put(zram->comps[prio], zstrm,
> +				ZCOMP_DSTRM_EXCLUSIVE);
> +	}

[Severity: Medium]
Why does zram_read_partial_from_zspool() unconditionally use
ZCOMP_DSTRM_EXCLUSIVE?

Unlike read_compressed_page(), this forces stateless backends (lzo-rle,
lz4, etc.) off ZCOMP_DSTRM_SHARED into exclusive mode, which scans online
CPUs for excl_lock and sleeps on comp->dstrm_waitq when concurrent readers
exceed online CPUs.  Using a per-request scratch buffer under
ZCOMP_DSTRM_SHARED and falling back to ZCOMP_DSTRM_EXCLUSIVE with
zstrm->decomp_buf on allocation failure would keep the shared fast path.

[ ... ]

> +static int zram_bio_read_group(struct zram *zram, struct bio *bio,
> +			       struct bvec_iter *iter)
> +{
> +	unsigned long page =3D iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
> +	unsigned long index =3D zram_slot_aligned_head(page);
> +	u32 offset =3D (iter->bi_sector & (SECTORS_PER_MULTI_PAGE - 1)) <<
> +		SECTOR_SHIFT;
> +	struct bio_vec bv =3D multi_pages_bio_iter_iovec(bio, *iter);
> +	int ret;
> +
> +	zram_stat_add(zram, ZRAM_STAT_BIO_READ_MULTI_PAGES, 1);
> +	bv.bv_len =3D min_t(u32, bv.bv_len, ZCOMP_MULTI_PAGES_SIZE - offset);
> +
> +	ret =3D zram_bvec_read_multi_pages(zram, &bv, index, offset, bio);
> +	if (ret < 0) {
> +		if (ret !=3D -EAGAIN)
> +			atomic64_inc(&zram->stats.multi_pages_failed_reads);
> +		return ret;
> +	}
> +
> +	flush_dcache_page(bv.bv_page);
> +	bio_advance_iter_single(bio, iter, bv.bv_len);
> +	return 0;
> +}

[Severity: High]
Does flush_dcache_page(bv.bv_page) leave the remaining pages of a
multi-page bio_vec unflushed?

On 64-bit MIPS with cpu_has_dc_aliases, flush_dcache_page() flushes only a
single page even for a compound folio.  On other 64-bit architectures such
as arm64 or powerpc64, bvec_try_merge_page() can merge physically
contiguous pages from distinct folios into one bio_vec, so flushing
bv.bv_page only flushes the first folio and leaves later folios stale in
D-cache or I-cache.  Every page or folio covered by bv needs to be flushed.

> +
> +static bool zram_want_multi_write(struct zram *zram, struct bio *bio,
> +				  struct bvec_iter *iter)
> +{
> +	unsigned long index =3D iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
> +	u32 offset =3D (iter->bi_sector & (SECTORS_PER_MULTI_PAGE - 1)) <<
> +		SECTOR_SHIFT;
> +
> +	if ((bio->bi_opf & REQ_SWAP) && !offset &&
> +			iter->bi_size >=3D ZCOMP_MULTI_PAGES_SIZE)
> +		return true;
> +
> +	return __test_multi_pages_comp(zram, index);
> +}

[Severity: Medium]
Should zram_want_multi_write() check multi_pages_bvec_iter_len() instead
of iter->bi_size?

When zram sits beneath a non-synchronous device such as dm-crypt,
swap_add_folio() batches order-0 folios into a multi-bvec REQ_SWAP bio
whose total iter->bi_size >=3D ZCOMP_MULTI_PAGES_SIZE while each bvec has
bv_len =3D=3D PAGE_SIZE.  Routing such a bio into zram_bio_write_group() hi=
ts
zram_bvec_write_multi_pages_partial(), which allocates an order-2/3
compound page before checking __test_multi_pages_comp().  Under memory
pressure, that unnecessary allocation fails with -ENOMEM and fails the
entire swapout bio with BLK_STS_IOERR even though the slot is not a
multi-page group.

> +
> +static int zram_bio_write_group(struct zram *zram, struct bio *bio,
> +				struct bvec_iter *iter)
> +{
> +	unsigned long page =3D iter->bi_sector >> SECTORS_PER_PAGE_SHIFT;
> +	unsigned long index =3D zram_slot_aligned_head(page);
> +	u32 offset =3D (iter->bi_sector & (SECTORS_PER_MULTI_PAGE - 1)) <<
> +		SECTOR_SHIFT;
> +	struct bio_vec bv =3D multi_pages_bio_iter_iovec(bio, *iter);
> +	int ret;
> +
> +	bv.bv_len =3D min_t(u32, bv.bv_len, ZCOMP_MULTI_PAGES_SIZE - offset);
> +
> +	zram_stat_add(zram, ZRAM_STAT_BIO_WRITE_MULTI_PAGES, 1);
> +	ret =3D zram_bvec_write_multi_pages(zram, &bv, index, offset, bio);
> +	if (ret < 0) {
> +		if (ret !=3D -EAGAIN)
> +			atomic64_inc(&zram->stats.multi_pages_failed_writes);
> +		return ret;
> +	}

[Severity: Low]
Is ZRAM_STAT_BIO_WRITE_MULTI_PAGES overcounted when
zram_bvec_write_multi_pages() returns -EAGAIN and zram_bio_write() falls
back to a single-page write?  zram_bio_read_group() similarly increments
ZRAM_STAT_BIO_READ_MULTI_PAGES before checking for -EAGAIN.

[ ... ]

> @@ -2864,18 +3435,57 @@ static void zram_submit_bio(struct bio *bio)
>  static void zram_slot_free_notify(struct block_device *bdev,
>  				unsigned long index)
>  {
> -	struct zram *zram;
> -
> -	zram =3D bdev->bd_disk->private_data;
> +	struct zram *zram =3D bdev->bd_disk->private_data;
> =20
>  	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
> +
> +#ifdef CONFIG_ZRAM_MULTI_PAGES
> +	{
> +		int nr_multi;
> +
> +		/*
> +		 * slot_trylock() takes the bit-lock of @index's aligned
> +		 * head, so this free serializes with every other slot
> +		 * operation on the multi-page group.  On failure, skip
> +		 * this free, same as the single-page path.
> +		 */
> +		if (!slot_trylock(zram, index)) {
> +			atomic64_inc(&zram->stats.miss_free);
> +			if (__test_multi_pages_comp(zram, index))
> +				atomic64_inc(&zram->stats.multi_pages_miss_free);
> +			return;
> +		}

[Severity: Medium]
Can a single missed slot_trylock() here permanently pin a dead multi-page
object and amplify subsequent order-0 writes to that group?

Because all sibling slots share one head bit-lock that is held across
16-32 KiB decompression and compression, a concurrent free on any sibling
can fail slot_trylock() and leave ZRAM_COMP_MULTI_PAGES set on index.
When the remaining siblings are later freed, __test_multi_pages_comp()
still counts that stale bit, so slot_free_group() is never called and the
compressed group stays pinned in zsmalloc.

Every later order-0 write to any slot in that aligned group then sees
__test_multi_pages_comp() >=3D 1 and goes through
zram_bvec_write_multi_pages_partial(), doing an order-2/3 allocation and
16-32 KiB RMW while keep_flags =3D true preserves the stale bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212110548.2540=
976-1-nzzhao.sigma@gmail.com?part=3D2

