Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFADD606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBqnLCw9
Received: by kanga.kvack.org (Postfix)
	id DD0E16B05F8; Tue,  8 Dec 2026 09:50:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D81DF6B05F9; Tue,  8 Dec 2026 09:50:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C974C6B05FA; Tue,  8 Dec 2026 09:50:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9A7D6B05F8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:50:59 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2D9C4160C2A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:59 +0000 (UTC)
X-FDA: 85521103038.24.49DA374
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 70C20140014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:50:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZBqnLCw9;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741457;
	b=Ph9rUrY7pJma44H3ptqjM3kV45iLRQa4VPWK2AD/FUe1ASFPd65+WOTE6MTDCZHlWq8XSZ
	lsYbYNalSoHvVxJQvjNMrKzugwO0n5SxPhuLRIYT9kg/KAhXr5+DsQ5pxp9CP0O0bXKtS8
	k/vc6JwRYY+lcKzmQtb0ASqtas1nPCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741457;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nzXn74XjXvMBP/Ifd2liDR2tGfBmd/MhnVxHb97YSyQ=;
	b=KBSgAoyneAofN55LBT/GoF/f9zjnhCz6Ls46jamxikhGUyivc503YxP5sdgIr7sA4dt0W/
	TeNdO3XDvCVW1mOhOMBiNJo2LTxVs7U6ZsKGI7AUotpCTQOKR1JB8gjyr12vXsttKyDPmz
	MwyONLtCqI8Kr4zemXCSQgURVgXfa24=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZBqnLCw9;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB29245385;
	Tue,  8 Dec 2026 14:50:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2057D1F00A04;
	Tue,  8 Dec 2026 14:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741456;
	bh=nzXn74XjXvMBP/Ifd2liDR2tGfBmd/MhnVxHb97YSyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZBqnLCw9cP+OGU67pDCJ9tSmPQCRWhvc0Dh+g3XS6JB/dm0tJyDOmtp0lIbTiKtzo
	 ws+u6tWdvxBODGspfRG3zpTNgE39ZSMW2BhAMFrw/t2JRZbFE8zSTwjsAlIfJ7WF80
	 Jz08qo0LEJO747TAswJRPDddXawAfjh3PTJwJDqLXg46YbQw4oCEZxhKj0DcMDuof8
	 L8sQdkbOAgxsW6GVhhWN1z94Ton/zHOrlASnhbK1CvTrpECGYuoX9fGD4nH3FInWR9
	 lRe5/zfOS7BVv8eQxuT3w5ffBOgb6il9QgqZGtzo0q0CneRkNhpwNLGgN2vuYIGBBZ
	 RbS+hwTIHIE4g==
Message-ID: <sashiko-outbox-256800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm: shmem: poison the full folio range on swapin
 error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baolin Wang" <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org, david@kernel.org, hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, linux-mm@kvack.org
In-Reply-To: <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
 <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:50:55 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 70C20140014
X-Rspam-User:
X-Stat-Signature: 3xcnftn3icyu3zac81iss9sr577xqsrw
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796741457-615798
X-HE-Meta: U2FsdGVkX1+wrRFaXNMsg11ELXfts17QlXqpZ/vMVdD4lEZ/ZwguFhkGHm1at/klEL8njmcb88fKjksoIc838wW2zlISXOB9y5k2wjptsON0zH57fyMl5qu1UyqQMzLDCk7KdSRUzOsBNY3U9Z6Vw5UBvXpZIcny0+wu1SLiYHwWuEUULScGp9FE6PMrggQr2pQHqxGwtb6k6uCP0Ya9qPKKef7bIofTrp6qdIDpGIES3gg9p/BkoWETPQtqdZDP+aPL8Uw1MjWRAVJir3NOQJsrcq1DJpsDUOTzsyN7KmUT53TdhwJZ6RHbkRrKiBd1I9mRC8PhrqXeT9LSEsmSSOlNYvmXxQI4B4/Bjg+/8WNdEviTD+XyVhf08reoKXFOhp2FPY6xIhLgz7hrjssGVBURy6tUyKcMeLjXQRz4SHwXL4CsqOAt8eMA27v24GrDUpylXSS79MDPC0c2B/S8xQ5EZ+HiKlD4E0iopeiPATHbymnzEvJ4Nr63MVPz8wAjasW0UXR+3AFcYPe/ls4I7WWB5/bHfSQRmsqncl8IgzFb0ZYgUOUu9nTs9lifPxuicqnrPmzDxpoqGgxKTsYkuZlGfVvPOWlM3Q9li1HU+JsKLvHELRMaYtj3rQlgfEDwwcp2xBD23q+qT5Zv7zdtcPEIVpROawkqChjXQ4hzwgw2CYQMBW16EX4pQEWhgo0lsdsoirDWBWXi/L7Ft+fzY7v44AWAdIdUDe2xDY+YGU+mznwGr4JS0rDRpfOOlaZKruW6Nt0/2RlwXLTeAG89IEPJdRqnjwRH9sX5kP+So1PnxUbdLR5u9dLghx7pZsdHd4qz46RCRtjunGl6FWT3RctbinO1r+8btv00vil2YXtUXZoZB7wJ1VexwKFs+bxPN6FRWIyH+kezox4PcdYqVLZQn9+BHAWmdDbf5x9U9LL5RcFl+5SlSSmNUcGclCAtcUg6MRYvN/d1YNYS44w
 zo0PZt1Z
 QSv5gn59cUnYTYl9DllY/1IkoH9pDJYV3Ng1fvxrILAUQUaqycsj1T3D6xgkbzdRGJRPWwKqNZaSFN2bhHWOYwaaU088EcU0cIqsf3LceyOdmQbC9qw5Imeg/UfEp/NIqGkUo1+oM07i0BksqGBpLtNgHS18JevEcS+pK03s6LYbSTabeJTfzWuXuuS/jLpE046XCJT5KGs8fiISEBkKJcJpvjmMhHgvcD33Xi1w7K2sd5aCYhlFUhMlt1pmuUjAr7L3jxF9x5LIH7B7va3vBWcGnMoTq3hM/0UqgBb5T1geHTOzKLnW6Gryszzq2VsfGyL9az6Lhaf6UFlY4xUn/EOHrs7gmoUknunjgQ5GBZaSNE+wkyQCjp93JAUwOeYsIEzoWlpOXFMHXzpb/ZW4i+nSXGIAxIbmolLAw97UR07ejl+Jp+upqD9zRdeMeGuAENm8TVo30+9zE2ZhqU3xEm1bbw1fLcQJndDeYicePf0vGTkQa5dJkqbVgZyObW7Ceyo9zIz7Ym8GurYO++ptzm0cFlr3A5O7Kix95nvDu0PLElWLjWR1jHnJ+kgva7eNLMkT/mJ45S3stIDJOwxjWQkJho0nDlGFm4Ms5GhJnSN1oFx90LeaJOd1gkna9bg+hHUikk0eldvzRHGV9iw/kFmens+l5MQ81WpQaypCGbDwm4d2sO8a7xILylZ4pe0wvRKV/GI5I3nS4sKckwM5BW+UPOezp+La2JIEyPNwVM0Zr++bHXze9Vj/gy2777Kz13SDfohARFDqz88w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: shmem: shmem_set_folio_swapin_error() drops -EEXIST,
  wedging swap cache
- [Medium] mm: shmem: missing xas_nomem() retry in
  shmem_set_folio_swapin_error()
--

commit f42f8697e3a2fa5c012f37aeba5bbaeb4d2007fd
Author: Baolin Wang <baolin.wang@linux.alibaba.com>

mm: shmem: poison the full folio range on swapin error

This commit updates shmem_set_folio_swapin_error() to validate and poison
the entire folio range under the xarray lock before releasing swap
references and updating accounting.

> diff --git a/mm/shmem.c b/mm/shmem.c
> index c9392312d6ad5..ba0a990656216 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2474,18 +2474,34 @@ static void shmem_set_folio_swapin_error(struct i=
node *inode, pgoff_t index,
>  					 struct folio *folio, swp_entry_t swap)
>  {
>  	struct address_space *mapping =3D inode->i_mapping;
> -	swp_entry_t swapin_error;
> -	void *old;
> -	int nr_pages;
> -
> -	swapin_error =3D make_poisoned_swp_entry();
> -	old =3D xa_cmpxchg_irq(&mapping->i_pages, index,
> -			     swp_to_radix_entry(swap),
> -			     swp_to_radix_entry(swapin_error), 0);
> -	if (old !=3D swp_to_radix_entry(swap))
> +	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
> +	swp_entry_t swapin_error =3D make_poisoned_swp_entry();
> +	const unsigned long nr_pages =3D folio_nr_pages(folio);
> +	swp_entry_t iter =3D swap;
> +	void *entry;
> +
> +	xas_lock_irq(&xas);
> +	xas_for_each_conflict(&xas, entry) {
> +		if (entry !=3D swp_to_radix_entry(iter)) {
> +			xas_set_err(&xas, -EEXIST);
> +			goto unlock;
> +		}
> +
> +		iter.val +=3D 1UL << xas_get_order(&xas);
> +	}
> +
> +	/* Require complete coverage by the expected swap entries. */
> +	if (iter.val - nr_pages !=3D swap.val) {
> +		xas_set_err(&xas, -EEXIST);
> +		goto unlock;
> +	}
> +
> +	xas_store(&xas, swp_to_radix_entry(swapin_error));

[Severity: Medium]
Can xas_store() fail with -ENOMEM here when replacing split swap entries
with a multi-index poisoned entry?

If an order-XA_CHUNK_SHIFT swap entry at index 0 is split into order-0
entries and higher entries are deleted, xas_shrink() collapses the root to
the shift-0 node.  xas_for_each_conflict() then leaves xas.xa_node =3D=3D N=
ULL,
so xas_store() -> xas_expand() allocates a new node with GFP_NOWAIT.

Under memory or memcg pressure that allocation fails and the function
returns early without poisoning the range, releasing swap references, or
evicting the !uptodate folio.  Wrapping the scan and store in a xas_nomem()
loop (resetting iter =3D swap) like shmem_add_to_page_cache() avoids this.

> +unlock:
> +	xas_unlock_irq(&xas);
> +	if (xas_error(&xas))
>  		return;

[Severity: Medium]
Should shmem_set_folio_swapin_error() return the xas error instead of
discarding -EEXIST?

If a split large swap entry still has its head slot at index while a tail
slot is concurrently punched or reused, shmem_confirm_swap() in
shmem_swapin_folio() only checks index and leaves error as -EIO:

mm/shmem.c:shmem_swapin_folio() {
	...
failed:
	if (shmem_confirm_swap(mapping, index, swap) < 0)
		error =3D -EEXIST;
	if (error =3D=3D -EIO)
		shmem_set_folio_swapin_error(inode, index, folio, swap);
	...
	if (error =3D=3D -EEXIST && folio && folio_test_large(folio) &&
	    !folio_test_anon(folio) && !folio_test_writeback(folio) &&
	    !folio_test_dirty(folio))
		swap_cache_del_folio(folio);
	...
}

Because the -EEXIST from the tail mismatch is dropped, error stays -EIO
and swap_cache_del_folio() is skipped.  The !uptodate large folio remains
stuck in the swap cache, causing later accesses to surviving sub-pages to
keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().

Propagating the non-zero return value from shmem_set_folio_swapin_error()
into error in shmem_swapin_folio() allows the error =3D=3D -EEXIST path to
evict the mismatched folio and retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796703590.gi=
t.baolin.wang@linux.alibaba.com?part=3D2

