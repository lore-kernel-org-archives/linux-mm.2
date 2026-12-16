Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40661606A68E
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiYreT2K
Received: by kanga.kvack.org (Postfix)
	id 22D0F6B05C5; Wed, 16 Dec 2026 05:14:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2056F6B05C6; Wed, 16 Dec 2026 05:14:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 142606B05C7; Wed, 16 Dec 2026 05:14:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D2EDC6B05C5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:14:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D4C68A0A1B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:37 +0000 (UTC)
X-FDA: 85549436994.15.3A26D1E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id EE29BC0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jiYreT2K;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416076;
	b=wJnmRfvjjjY5zLQCfcGrRUKAcfmvChQsF7bDKIx/2v8eBkkLn0WjcVcY27Z6LvpODtZhJW
	SISe6SV+D0D6lgj09+GfITWJktDmlYNz7NITA+mopkpalBdpIAVayAfLyrI/M5xYpEPguq
	idThDIZatQLYUdnxDJDtYseELmG4Axw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416076;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6oBcZn0+8/YB4vkV1T3rQkQnlfBrlxdzCcfpBqWTjfU=;
	b=L99Z/OsEVYvrmlp4KdqBOEQfsMN+eCx0fIqkcwBiTKlJ4UfGpJtRtLsgPkBfMpdQM/7OlH
	WWHBAw7YJ0tJ1Ce0Tw0RrWIHvdreVJ1nAt/lbFylOloLCwJjM/9LkK/o+7RrtrEJjLjbgg
	XyvThm4tzvhQTNi8G51EHRlFnGb4rpQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jiYreT2K;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 26C084246F;
	Wed, 16 Dec 2026 10:14:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B5A1F01565;
	Wed, 16 Dec 2026 10:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416075;
	bh=6oBcZn0+8/YB4vkV1T3rQkQnlfBrlxdzCcfpBqWTjfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiYreT2KPWcKfjTPy2sheR2ruvQ9j0kUk+Wd8gJbpTj2xo8A4880HR1V4jKkfPKU7
	 ctUr0bwzFTeC3/Si+knDp1zKvz9mfynKqQTZmP23L6pJWcPX4BlC/GS7bxwHyh1OmG
	 fmVAv4olICvjqxPJ0R6lZjze0F9ZMP00pJgPCMkeLJGdt/QbHQyQZ45Qp6ZMj4yNta
	 KWJsbVWxnJMvzBeqs00dQRDfRYZLxpEtW6FATafEBeOvPNAbQxYl0zAdRunScVSv1X
	 VRPyRrc43kfGSN3OvUrZKu1+LN4cYycXloqg9q8AX4r5UWQJMmYUE8cU9GCfRSy6gu
	 xqtx5KGIBARsg==
Message-ID: <sashiko-outbox-272721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] lib/test_hmm: don't allocate device memory chunks
 under mmap_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Mokrushin" <a.mokrushin@ideco.ru>, "Andrew Morton" <akpm@linux-foundation.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>
Cc: "Alistair Popple" <apopple@nvidia.com>, linux-mm@kvack.org, lvc-project@linuxtesting.org
In-Reply-To: <20261215101408.79581-1-a.mokrushin@ideco.ru>
References: <20261215101408.79581-1-a.mokrushin@ideco.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:14:34 +0000
X-Stat-Signature: yaofrepqqpyagij9xuyuk5eio95agxrh
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EE29BC0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797416075-703851
X-HE-Meta: U2FsdGVkX1/9S4Dm2ie7DPssmW/eNn3iRdwlqg1OqUl5OstYxnEArCI8f4QmQtGUxaHTGaXLwTw7q+Ws+iqK2c1gcuXby9so2dePbLPVDXgod/dmI+z2h7j6hM/n8pLUPZ1eVpSJ7FWyfskQWyJk8Y6hk516iwwwqROnpN13ZG0ysTI2iFA65R1aFOVvt0UGrID8DdPaHu6YkVyfTAedsnPmTYxF5vXxYUuXqiBvZJ2lJEZgYpMhFTGRi+r0qMxZc1TjVWlL6XKPH9hWapK3Tr1frrhE8oD0+16YxNXvf5DRfs4/HjTMDj5fd0G9WVOsl28kfQbauqodjXz83bz0sKX3QNr9zYWb3m7uupVdoDonT8zQxnEQXeaG9mbKMoGBQElfa52mv/ZKi+TJq9NUIFlAH2frv+jYehJZNyfX9SS7B/rYnwaTtL5zgCVeLywzGQxViZKcllM2ZUGWJucdH15i6uxR7kJLwo7F4oe3Eosc/eGyE7g77OFgZMaUPWxxZ/mcWWeo0LXWwdd5TfJXsbnnFRgtCL/RN1sQ5r9SMujafoxYtY3bv9N4cr7vBBCghWWxuYhV5u2YngwqsPAVp/zDGG13HxWFhXRqiJpBvfEB6Qir5hgWnR+HLNgohQ5YG2IyW219m3TaiVnBBmc2fNNEstyL65mnD6t0tz0McjEUaDygBhX4Ocz+Z4j1iP7d5i8oAULYzL+NvSvKJMDNZxC99e66fu6TdmRKK695lc/1QwWtUC4HN7xBb/9AvkheTLpSQo6HCxxglVo03viXK96KMw4y/Z9Bj95IveZRYlDkRdgZSNXCd0VT3fyItVpiYfIILQbU28nrw2BUMVZI8q/HUV0PIjYA1JmuYWgGkT1W2FQjS5jU7XkU5u0dqnQRDblKgv29CJaISOzF3b0LBP9gYd5lar++sUkLCoujoAmoW39J5KqufALZuf5x5lCnT8HKGBpOXoJqkv//qxb
 n/ME5YWt
 vMcCG0cNq/IkwONuiIfvpEhSA95RU4KQExF52yEbqI7RYIgeuxHdvn/1NA4/C+BqrcWoHyiHoDl6Tp8Amd+gWuUzaNIeJwtufnQhTPuCSHzj67gM5ZxqPWWxhLKN5IuDE97UnrHQtySLVS5fk9ceYI6mZJgICqqsmQd3ee2L5jeIojUj7bm52cyy29EtSKquLN+UB6/P0zfA+SMWT+nV/S7SH73SF+v2x/Z8J8EWZenmdUBsMZ5XkY/bjC4f5ng0G93OmKOW2lNQQH/sh3cUMCOPZ4BJrqLBFZ8NIxSp+mKs1xcihB5XtbrDmyOe0WjdEjK6xgi9JFfwH1phS6KFeFen4hri3ShpTNmqp5LjBKD7v4xD/jEWv5vlea2wzAwREzseMGNX5vofh0bUaA0wATTrWLqOCawgIKKdZfLNgy2qs999M9ZgZLqdJmn+t1g/uI1UV75s4u83vtrsu2kXd2rrOu2O31Ry/AOUA1y2g1WF63HI9jxECFaU1p8YBsc6MB6O4xH8W4n7t7wwetifwq+LldKyOKRcpul8OrY6SyNFM/ksCMyHlirQTDOa34Ocj/1YEZxOXAy0BWBp7QFpoZ4+dOlvIl+3AFITIBeX5Mq+loPmq7BMm2YJQWQkHTjSRGyPnK3mtkQpLvwypsVB61mLgpa80r3N2hp0afpNFinvifYJTl0ybVEoSmaeb56z6jxVaN8ofFGoNENoOTW8fuNPYMqlWWqQ9qKz2OjVSj7YRxrNifVufRU2dSMVwG4OvTW+Rj8SZl05wQxM5A0okGcTi6zpZtltmiLU2fsTQo/vxP65Fno8rAclOkC3cic4RlSwnHQpJhizIWqyGNpOHrsGTkppzdysCWq8u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] lib/test_hmm: batch retry loses FAIL_ALLOC injection on base
  pages
- [Low] lib/test_hmm: unlocked dmirror->flags RMW and leak when
  re-arming FAIL_ALLOC
- [Low] lib/test_hmm: wasted backing page allocations on empty free list
--

commit 361527782d00eef7973bb43de8655ad960fa58ae
Author: Andrey Mokrushin <a.mokrushin@ideco.ru>

lib/test_hmm: don't allocate device memory chunks under mmap_lock

This commit stops dmirror_devmem_alloc_page() from calling
dmirror_allocate_chunk() while mmap_read_lock() is held.  Instead,
dmirror_migrate_to_device() drops mmap_lock to add missing device memory
chunks and retries the current range, falling back to splitting huge pages
into base pages when no free huge pages are available.

> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
> index 8ab6b3ea0e5f4..24d18d471c285 100644
> --- a/lib/test_hmm.c
> +++ b/lib/test_hmm.c

[ ... ]

> @@ -828,8 +850,8 @@ static struct page *dmirror_devmem_alloc_page(struct =
dmirror *dmirror,
>  		spin_unlock(&mdevice->lock);
>  	} else {
>  		spin_unlock(&mdevice->lock);
> -		if (dmirror_allocate_chunk(mdevice, &dpage, is_large))
> -			goto error;
> +		*empty =3D true;
> +		goto error;
>  	}

[Severity: Low]
Can this churn the page allocator when the free list is empty?

dmirror_devmem_alloc_page() allocates rpage with alloc_pages() before taking
mdevice->lock, so an empty free_folios or free_pages list now discards rpage
immediately.  On a MEMORY_DEVICE_PRIVATE device, this also wastes an
HPAGE_PMD_ORDER allocation on the first THP migration.

Because dmirror_migrate_alloc_and_copy() keeps iterating after setting
*need_chunk, it repeats this alloc/lock/free cycle for every remaining entry
in the PTRS_PER_PTE batch.

Popping the device page under mdevice->lock before alloc_pages() (like
dmirror_devmem_alloc_pages() does) and skipping calls once the matching
*need_chunk bit is set would avoid this churn.

[ ... ]

> @@ -877,9 +976,22 @@ static void dmirror_migrate_alloc_and_copy(struct mi=
grate_vma *args,
> =20
>  		if (dmirror->flags & HMM_DMIRROR_FLAG_FAIL_ALLOC) {
>  			dmirror->flags &=3D ~HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +			fail_alloc =3D true;
>  			dpage =3D NULL;
> -		} else
> -			dpage =3D dmirror_devmem_alloc_page(dmirror, is_large);
> +		} else if (is_large && no_large) {
> +			dpage =3D NULL;
> +		} else {
> +			bool empty =3D false;
> +
> +			dpage =3D dmirror_devmem_alloc_page(dmirror, is_large,
> +							  &empty);
> +			if (empty) {
> +				/* Retried after a new chunk is allocated */
> +				*need_chunk |=3D is_large ? DMIRROR_NEED_FOLIOS :
> +							  DMIRROR_NEED_PAGES;
> +				goto next;
> +			}
> +		}
> =20
>  		if (!dpage) {
>  			struct folio *folio;
> @@ -897,9 +1009,24 @@ static void dmirror_migrate_alloc_and_copy(struct m=
igrate_vma *args,
>  				nr =3D folio_nr_pages(folio);
>  			}
> =20
> -			for (i =3D 0; i < nr && addr < args->end; i++) {
> -				dpage =3D dmirror_devmem_alloc_page(dmirror, false);
> +			nr =3D min(nr, (args->end - addr) >> PAGE_SHIFT);
> +			dpage =3D dmirror_devmem_alloc_pages(dmirror, nr);
> +			if (IS_ERR_OR_NULL(dpage)) {
> +				/* Retried after a new chunk is allocated */
> +				if (!dpage) {
> +					*need_chunk |=3D DMIRROR_NEED_PAGES;
> +					/* Fail the huge page again on the retry */
> +					if (fail_alloc)
> +						*rearm_fail_alloc =3D true;
> +				}
> +				goto next;
> +			}

[Severity: Low]
Will a batch retry silently undo HMM_DMIRROR_FLAG_FAIL_ALLOC on a base page?

When HMM_DMIRROR_FLAG_FAIL_ALLOC triggers on a non-large page, the flag is
cleared and the !is_large check skips migration without setting
*rearm_fail_alloc.  If a later entry in the same PTRS_PER_PTE batch runs out
of free pages, dmirror_migrate_to_device() rewinds next =3D addr and retrie=
s.

On the retry, that earlier base page is still in system memory and gets
migrated instead of failing.  Recording the first address that hit an empty
free list and retrying from there would avoid revisiting earlier skipped
pages.

[ ... ]

> @@ -1350,10 +1481,32 @@ static int dmirror_migrate_to_device(struct dmirr=
or *dmirror,
>  			goto out;
> =20
>  		pr_debug("Migrating from sys mem to device mem\n");
> -		dmirror_migrate_alloc_and_copy(&args, dmirror);
> +		need_chunk =3D 0;
> +		rearm_fail_alloc =3D false;
> +		dmirror_migrate_alloc_and_copy(&args, dmirror, no_large,
> +					       &need_chunk, &rearm_fail_alloc);
>  		migrate_vma_pages(&args);
>  		dmirror_migrate_finalize_and_map(&args, dmirror);
>  		migrate_vma_finalize(&args);
> +
> +		/*
> +		 * Out of free device pages: allocate a chunk without holding
> +		 * mmap_lock and retry the rest of this range.
> +		 */
> +		if (need_chunk) {
> +			bool retry;
> +
> +			mmap_read_unlock(mm);
> +			retry =3D dmirror_add_chunks(dmirror->mdevice, need_chunk,
> +						   &no_large);
> +			mmap_read_lock(mm);
> +			if (retry) {
> +				next =3D addr;
> +				if (rearm_fail_alloc)
> +					dmirror->flags |=3D
> +						HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +			}
> +		}
>  	}

[Severity: Low]
Does writing back to dmirror->flags here introduce a data race and a flag
leak?

dmirror->flags is a plain __u64 with no single lock covering all accesses.
Re-arming HMM_DMIRROR_FLAG_FAIL_ALLOC after sleeping in dmirror_add_chunks()
races with an unlocked HMM_DMIRROR_FLAGS ioctl:

CPU0                                 CPU1
dmirror_migrate_to_device()
  mmap_read_unlock(mm)
  dmirror_add_chunks()
                                     dmirror_fops_unlocked_ioctl()
                                       dmirror->flags =3D 0;
  mmap_read_lock(mm)
  dmirror->flags |=3D ...              <-- data race, resurrects flag

A concurrent dmirror_devmem_fault() or dmirror_migrate_to_system() (neither
takes migration_lock) can also steal the re-armed flag before the retry run=
s.
In addition, if the VMA is unmapped while mmap_lock is dropped and the retry
exits at vma_lookup(), the flag leaks into a later operation.

Passing a local bool into dmirror_migrate_alloc_and_copy() (like no_large)
would avoid writing back to shared dmirror->flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215101408.7958=
1-1-a.mokrushin@ideco.ru?part=3D1

