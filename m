Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFD30606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 06:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLZUOiA2
Received: by kanga.kvack.org (Postfix)
	id BA97C6B05B2; Thu,  3 Dec 2026 01:16:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B80DB6B05B3; Thu,  3 Dec 2026 01:16:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABD896B05B4; Thu,  3 Dec 2026 01:16:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7FC916B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:16:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D6E7540584
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:16:11 +0000 (UTC)
X-FDA: 85501661742.18.F8525DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4694480005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:16:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLZUOiA2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796278570;
	b=lxvJmi0C92B9mJRBTC5EP/EYbljqPiM9MJLImlug613MtaE+trF6kWKSJaeNGtTZsYMFBV
	HLM88n48xM17iHsUZZN/VGuwjq4nskY/2qwjrIeNVwMWv3WKVIeASrCQu5/Ww/b8+i9HCO
	e+DWS2txtjcVmdRFHKqxCmv+x5CXxdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796278570;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pwIFsxJnEXwmmtT27XKmitzTrb+Sf5wHVFVzDeSynrc=;
	b=ay68W+KzUzG1CpLWiMJdJZfpNCAKnSgoCEcysquI9KP7pgDopUvWpA+Fkznigj9v/fsnYN
	lSuxUcwNeSe8LRl5zm6YZBHKL4ol408Wx1dZ2kMnX4sXf7mY6pEYxSlRYXUCq4KARvOCK1
	4GQ5K+SQcCI/0h8V7YRajjLV7ZoAtSs=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLZUOiA2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BB0F611AA;
	Thu,  3 Dec 2026 06:16:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800101F000C1;
	Thu,  3 Dec 2026 06:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796278568;
	bh=pwIFsxJnEXwmmtT27XKmitzTrb+Sf5wHVFVzDeSynrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLZUOiA2Cj477E+JMvgPgb2ZlEbAQoldxJKE4zZLWhqcG1WSub0deqBrjUxiAMBw/
	 8e3dfymQ5uYokFDxjfkqqj6d3fSAyHJdTnqvgdgs5tpiz4kZg1xKhG+W8qL21WfBaw
	 mH65Npq1MxDL/ScHas0J2pN3zrE8G2aiDF2XAZ0EPnZQt5wVk/9nxKuM4mWfl0WTs2
	 6iAlMdqyvBcS5nyjHQM6GYof7B4dJTnu1aa5fCeNCIqp2wqxEvCeB6LbjdeT8MTNJa
	 T/Q595rvQimPORYFHalgsQwqkQDs/uAvTCsb0fjvOlf4fVfxLiqHsfwy2Pzf1UKZNX
	 zMqvLIZiXqbUQ==
Message-ID: <sashiko-outbox-247223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lib/test_hmm: don't allocate device memory chunks under
 mmap_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Mokrushin" <a.mokrushin@ideco.ru>, "Andrew Morton" <akpm@linux-foundation.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>
Cc: linux-mm@kvack.org, lvc-project@linuxtesting.org
In-Reply-To: <20261202061535.38176-1-a.mokrushin@ideco.ru>
References: <20261202061535.38176-1-a.mokrushin@ideco.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:16:08 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 4694480005
X-Stat-Signature: okdk9w1o61tcqww667hkzdx8fs6xmgqg
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796278570-16980
X-HE-Meta: U2FsdGVkX18SDDDqEYn1GEdIK2vXGxHg+7gGanHm7SmMx9ZnDVuSrIX6XKbMM3CIfw/2PSnrzkyoEMFPVsEOW8Ruxo5H+kR2OyRZPvQGboEhmiPMcahF+YrvsziDevnk4FMh+cdxE/MwaBHUYIHz9OudohzNqizfXP8UajJgP/o2cYj3SbYPUtEuLpsPG5NbPDHztXaRDu6/2fgW8EZJyfnhsolEQsz4zNSY3f7cTj7y5iO2QIs0O5Huplk1mRxmGUFymOqt+y1jUsMDz7oHOgavnLI+Y/K548i8ihNzkNIC90JxHBQPrqThDHiqT45lqDBs+nRdS6IVYXv+hPWDPE5YAFIXmCdIm4jygW7VS/85sDdD9EU80ilvCrBUeaq9VzMzbDwUIacYv1oZ12Ennwg8ZsrBKxX5iPVOUD5eByAIV3KHKP8Dvi8XngKTC5E++WxXt1t+jHsjhU6fayoslS0Thfp3pUX9q+ZcsLn43fGOm9wlTXvGUG+Ih/XqnrgA6eGpTdEwWJUNppqkt0darQNjWRQkWuneK4xqgXG3lgRB35eu2z6zW188KBOM3Zw2l2Otw3SIR7fcidudOXXGLXOLcBMBthJXxMT1mTbWvOE7eFdPb3GR9q/lKDHHyRkZ85pYPQkC8NIR61Q5JpTzVNo1exs7qgpkzW0+Dp5fUTJsc3dAA1hlQEVppvKo4YA+DY9k60+suMvZ8wMYtQ/G0mYRNuDqZPiYgH2LWJKDlBFNiURIQueR5TSiD//72qG0sz+4zoop73MY47U2jQDWxhcQtESz9nkz51SXqeka5NGWcD2WimVCV0Lb782/9VyCx5VsFGzc4avRtWpXq707Z1zPRY9JLsFlIudwNbvud7H+BZHYm9YTe0v3vyXgVbpyS5ASYeogg2HhG7KKjI95ggJOKcnMnNK/DVokYFmzzwA72NeAKmpqg8neRJ8sVm+WRinuAKpehbN6ibKLe7X
 fyQecmq/
 +4GbJW2F3frD6lwEZWXIhkO1Oz9FRtZCDFuqOjHAOeJ+igLm9atTsJ8fBPVJfWo3dqpLLx5VwJGSIBZ+akjpZzGFDuQWYEDOtBTUxXFcE2c6lPHKeznqjDgEbAAC0k0uvAzXkHC41OjGieOvzDBt//wTHSOWnZPZ7IS2ij4ZGJ1EiNLSaDRC70TO8pugI2q3ZYgoBvsESUpEtgaPWdUjoTtXACfy06HqVCyEFJmpjn6D5ufVi2h3a30kxnMOM3t4aLP8kc9x9HcU8ZSlwFWEFm3FmU472Qd4NG2hbNhz24tl56sgj3cI9z3MiZlieEPyzPyd0vcrdn6a/0kwGjVoG7qyc83DBOHyaul82f19XV9LHF4PgnKzu37XerzTpEtmx+MoO0o5yN5WmmMVVdLLJsCGoIkBJl177ioB5RZ7N81a/dKt39TmXv6UCLW9QVqlunqw90oOXV6ahOIeOOz/OVzPXDu/EXLNP9MeZv4Vi6yH/sHBcyX6C+J5HVPmgYGnzt8p6jHsz1FxSyiAFjtpLL8SqWSREj3gEavy2WWNi6wC4cEObATKDi3RsGnPgHCUuepXa5Lh/oAbXM3pvf1gMypZK3Im7vrAUbvZTLaEa/ER7mhq/pcN2D5PcMZg9IJlrMDDrbIdrGf9EaGEF662C7nG5peuFfCLtGyGsjhrDKkf1p8b8nioFU8f4X4XpvARElYtRHAe1AFkv3CHcBH0mY7C5htdVDdMc2rHRh14u/+b967uiCmIhsG80xYYDIaFjhediPwnz0g8Yc7il1X8K81EhS2L0zDfE27g3aVIxVvWvHmFp+VVG36Tdypk029Fc21WBJtz6pqvC/rzUOGQPPVFHi2lhKRV5P+1mJwS4Fn48vJ6v/O6C6RYMsa58WDLPPObHHLcODIxsiiI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/hmm/test: broken base-page fallback in
  dmirror_migrate_alloc_and_copy()
- [Medium] mm/hmm/test: partial split crash or loop in
  dmirror_migrate_alloc_and_copy()
- [Medium] mm/hmm/test: unbounded chunk allocation loop in
  dmirror_migrate_to_device()
--

commit acf453213f1810f4cf9d9256c95b4bd7dcb938c3
Author: Andrey Mokrushin <a.mokrushin@ideco.ru>

lib/test_hmm: don't allocate device memory chunks under mmap_lock

This commit moves device memory chunk allocation out of
dmirror_devmem_alloc_page() so that memremap_pages() is not called while
holding mmap_lock, instead retrying the range in
dmirror_migrate_to_device() after dropping mmap_lock and allocating the
needed chunks.

> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
> index 893caab93bac2..8d9f51443d209 100644
> --- a/lib/test_hmm.c
> +++ b/lib/test_hmm.c
[ ... ]
> @@ -757,29 +757,9 @@ static int dmirror_allocate_chunk(struct dmirror_dev=
ice *mdevice,
>  		pfn++;
>  	}
> =20
> -	ret =3D 0;
> -	if (ppage) {
> -		if (is_large) {
> -			if (!mdevice->free_folios) {
> -				ret =3D -ENOMEM;
> -				goto err_unlock;
> -			}
> -			*ppage =3D folio_page(mdevice->free_folios, 0);
> -			mdevice->free_folios =3D (*ppage)->zone_device_data;
> -			mdevice->calloc +=3D HPAGE_PMD_NR;
> -		} else if (mdevice->free_pages) {
> -			*ppage =3D mdevice->free_pages;
> -			mdevice->free_pages =3D (*ppage)->zone_device_data;
> -			mdevice->calloc++;
> -		} else {
> -			ret =3D -ENOMEM;
> -			goto err_unlock;
> -		}
> -	}
> -err_unlock:
>  	spin_unlock(&mdevice->lock);
> =20
> -	return ret;
> +	return 0;

[Severity: Medium]
Can removing the !mdevice->free_folios check when is_large is true cause
dmirror_migrate_to_device() to allocate 256 MB chunks in an unbounded
loop?

On architectures where HPAGE_PMD_SIZE exceeds DEVMEM_CHUNK_SIZE (such as
64 KB base pages where HPAGE_PMD_SIZE is 512 MB and DEVMEM_CHUNK_SIZE is
256 MB), pfn + HPAGE_PMD_NR <=3D pfn_last is never true, so
dmirror_allocate_chunk(mdevice, true) puts every page onto
mdevice->free_pages, leaves mdevice->free_folios empty, and returns 0.
dmirror_migrate_to_device() then sets next =3D addr and retries the same
range until memory or iomem_resource is exhausted.

[ ... ]

> @@ -874,9 +890,20 @@ static void dmirror_migrate_alloc_and_copy(struct mi=
grate_vma *args,
> =20
>  		if (dmirror->flags & HMM_DMIRROR_FLAG_FAIL_ALLOC) {
>  			dmirror->flags &=3D ~HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +			fail_alloc =3D true;
>  			dpage =3D NULL;
> -		} else
> -			dpage =3D dmirror_devmem_alloc_page(dmirror, is_large);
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

[Severity: Medium]
Does jumping to next when is_large is true and mdevice->free_folios is
empty break the fallback that splits a compound migration into base pages
from mdevice->free_pages?

dmirror_device_init() allocates the initial chunk with is_large =3D false,
leaving mdevice->free_folios empty.  On HMM_DMIRROR_MEMORY_DEVICE_COHERENT
devices, dmirror_allocate_chunk() uses a fixed physical address range that
is already mapped by that initial chunk, so a later
dmirror_allocate_chunk(mdevice, true) call always fails.  Before this
change, that failure returned NULL from dmirror_devmem_alloc_page() and
fell through to the if (!dpage) block to allocate order-0 pages from
mdevice->free_pages; now goto next skips the split, and when
dmirror_allocate_chunks() fails in dmirror_migrate_to_device(), the
compound page is left unmigrated and dmirror_do_read() fails with -ENOENT.

> =20
>  		if (!dpage) {
>  			struct folio *folio;
> @@ -894,8 +921,22 @@ static void dmirror_migrate_alloc_and_copy(struct mi=
grate_vma *args,
>  				nr =3D folio_nr_pages(folio);
>  			}
> =20
> +			/* Split into base pages only if all of them are free */
> +			if (!dmirror_has_free_pages(dmirror->mdevice, nr)) {
> +				*need_chunk |=3D DMIRROR_NEED_PAGES;
> +				if (fail_alloc)
> +					dmirror->flags |=3D HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +				goto next;
> +			}
> +
>  			for (i =3D 0; i < nr && addr < args->end; i++) {
> -				dpage =3D dmirror_devmem_alloc_page(dmirror, false);
> +				bool empty =3D false;
> +
> +				dpage =3D dmirror_devmem_alloc_page(dmirror, false,
> +								  &empty);
> +				/* Only if another thread raced for the pages */
> +				if (!dpage)
> +					break;

[Severity: Medium]
What happens if dmirror_devmem_alloc_page() fails partway through this
split loop (either because another thread took pages from
mdevice->free_pages after dmirror_has_free_pages() dropped mdevice->lock,
or because alloc_pages() failed)?

If it fails at i > 0, dst[0 .. i-1] remain populated without
MIGRATE_PFN_COMPOUND while dst[i .. nr-1] remain 0; when spage is NULL (an
unbacked compound entry), __migrate_device_pages() then calls
migrate_vma_insert_page() across all nr subpages and dereferences NULL in
page_folio(migrate_pfn_to_page(*dst)) at entry i:

mm/migrate_device.c:__migrate_device_pages() {
    ...
			if ((src_pfns[i] & MIGRATE_PFN_COMPOUND) &&
				(!(dst_pfns[i] & MIGRATE_PFN_COMPOUND))) {
				nr =3D migrate_vma_nr_pages(&src_pfns[i]);
				src_pfns[i] &=3D ~MIGRATE_PFN_COMPOUND;
			} else {
				nr =3D 1;
			}

			for (j =3D 0; j < nr && i + j < npages; j++) {
				src_pfns[i+j] |=3D MIGRATE_PFN_MIGRATE;
				migrate_vma_insert_page(migrate,
					addr + j * PAGE_SIZE,
					&dst_pfns[i+j], &src_pfns[i+j]);
			}
    ...
}

If it fails at i =3D=3D 0, break exits the inner loop before src, dst and a=
ddr
are incremented, and the following continue re-runs the outer loop at the
same address without setting *need_chunk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202061535.3817=
6-1-a.mokrushin@ideco.ru?part=3D1

