Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11174606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVHU2XRY
Received: by kanga.kvack.org (Postfix)
	id E1D2E6B05B1; Wed,  9 Dec 2026 05:30:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCDE16B05B2; Wed,  9 Dec 2026 05:30:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE47E6B05B3; Wed,  9 Dec 2026 05:30:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9A4676B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:30:45 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EB17DC034D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:30:44 +0000 (UTC)
X-FDA: 85524076008.10.DFD0719
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4674040012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:30:43 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HVHU2XRY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796812243;
	b=NZXJvQB93RcLahYdyU54QIYftLhvVi3Eh6vk+3yZdI1wWEr6gbS4xH04rl4iZwJYebH58L
	wTORdQJuFXlgGH1xy7YT4fDPdBsawPMp/HZFiANfSZN88GWQxnP/70ZTlXAV8uDIBJYpS9
	3SAata1jzvU9scP02ASdj6T+Y53fWGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796812243;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1X17B/9PFSb74Df5JoE8GSuYkuB63C9EDBQmrEt9gig=;
	b=MHdZN16Uvw88evw0YonPTas3DVrK0zRkYd4tDhqGHQl+iDyr9hlQcrelZZ7tLJ1aE4Wr/O
	7I4tUUbHbyWkhtdbGE/LVIPcc3uhj51OKM4mrAao66YBe4QSe6h7xUArmv56a5CZIkmrWq
	v0eP1ZSBMdn2WPbo9B7M+UnNdSuAxr0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HVHU2XRY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 961E8609E9;
	Wed,  9 Dec 2026 10:30:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08C401F0092B;
	Wed,  9 Dec 2026 10:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812242;
	bh=1X17B/9PFSb74Df5JoE8GSuYkuB63C9EDBQmrEt9gig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HVHU2XRYyhjT2pbksdJQJHHebXuNdAaFmWpsOCg++tVaZBNKpq9cdxv3NhaWr9BuS
	 BUkAEpAyas1zQSdeKx94k5uqpWye1kDKbnTzTd609gbgoZozLY/Jb6/Jk4U6PnfT9s
	 BekxkJd+ORnwoISQDy2U0gdKadC9vq92wEGbL34np0Hu8dLPmnNfu2EJrugP4PRPU3
	 +IKj4Ijzpe9IxXaSoXmEYFXStwDDkIRDc08vIR8czr9rSLLr/edovSR1itzz2raaRe
	 QZz2cVlFLWS+12VubbHM6AieBeJqjQajDiXyUHIoFCOssn4CHTjGDLHKS11qAGzctZ
	 ROLeXWr8GPZcA==
Message-ID: <sashiko-outbox-258514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] lib/test_hmm: don't allocate device memory chunks
 under mmap_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Mokrushin" <a.mokrushin@ideco.ru>, "Andrew Morton" <akpm@linux-foundation.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>
Cc: "Alistair Popple" <apopple@nvidia.com>, linux-mm@kvack.org, lvc-project@linuxtesting.org
In-Reply-To: <20261208103012.368377-1-a.mokrushin@ideco.ru>
References: <20261208103012.368377-1-a.mokrushin@ideco.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:30:41 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4674040012
X-Stat-Signature: afyxi6owbauuyrzwmz1hxezpcugirrab
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796812243-852849
X-HE-Meta: U2FsdGVkX19NVvdMzEB7TsbcKnlrniPMJ+3cTbZ7RvWjw+47xfZanBD8J/mNU14BjeNcjRCWfjVoaDWpbyhXbGhsFnB2pijOzFPyfWlHbdse+ISQuGyuTuZ8rSqf8aE/7XfGkTpSKxyg3fZIP6qhJNAn4MfKF5mROj76R4mHUrTFILEacb7fei/qwdQ9f7AmFZrDzrU1UyelQ9IUMQIpEmprbSkI+DJ8Nfoo8VNkRHskqAPuGVcZyI+yePS14b8pLIf9srOA4K4Kp7E8lgipPX374SLfCGpZpEsEZ9yZnyOkVurC18+CIYsnbBqLk3eVIwDWi5qKTjtVGvyr2gwgKWK2TZUY6BzOZr/pDzeKPRK3XAiWSKIMMNvt3Az56CoklSPxhyOQBWkf1kHCGX7R7x0I83AU9FuWBSkMinxfGEhosqoIxMhyTsWUpXXEQ5TMLM+1QSOI8ElGuDjnvcQ0Ifvfx7tKBFMcfwwUeQ/Iv8kqQYlTVsFEZtElex31sgdjK03PIJqrTic8UFzA1ZbXb51bgo22NKPMvfm6Do1Ho4y91wuttrVOL19oYG3xUyhsyzcTa2WWk/c/br9cHmOaFIKwM6KhYKn7Cu2s9LJDtkFgxArSFgNQd3pXniTj6vjNzOTxPHxi4jxOAs/YkTtMu6+ewgTdXT0TFLQdFQtNSjRMQCoI0gYTHiS6r36VFb12JIFCv7yl7Uz7X6sfJasSwvbd9ZfBoZBJZT/ds9lwVPGcNjjGs9pLJ4m354I2jsFk4P5JZzGQ8VJVWO7Uy/0HrwU8PVolb0xz8yvNAsk60+QGwcV02vCHEJsf7jjJQHAVJan/kRxKxUhBnee4GxA4mGvAcvvNvpmspescisTeRE7s6Yf83fNmRiwg7+qbB3ZTx5sWCo6QkYCOA+ab2mIZCpKbN96H+m9L+ZDlPhtQJCqyt+eQsWclj5hl6UlOWNAJIsPnOxSuojDcyb42T3Q
 8jIrKkTd
 erP1C3KXG/YWJyGuJD9/85MGcmmrNOf8iQnMLo8tVJOxWQEKo4saUEjbW+0frHXLtbFPuHK6ZvneArTd5l1y/KbM/D8zNFK3aQ092AY9LgFy4SOSx4/BoIZ+4fBsr+bwduw0tq4+KhtvGAyCiJFCLFiMgd1PVGJfdVyeoFA/kb4ZVnFM53f3yHKybZAsZJUbHEH1VUENSNoDijQUwWjJlR8v16BknZmsYeLpijCez5JIPeD++tSgqYEJzsNbp2dgsR8c3/Tiu0+pdJAb6zKPNA1dDLY7fAzA5lYUT6U3UjWpqwynv1PgoM+WZGNSk3446K3Z9dy2sseOJMBciCI/RCB7oPWjstqdkN6h9dm+vf4fdSzSHbu23VR3CooPntg5TEKYq7MgJ6o9ctFAPaKNOQ/caXZ3LPbqxxc5CJZJdgR+cXuCDFk1WECsncP0/BLnkhX85tJXdL6BEb4xpATP/wx7XQxvpGQatdwr2zm5n0Qp7PvnBdYvxhJ/+/34dvs8BN/ImkD8cWTVzbpqc3sYYksIC1OCWEcoohZl65MyAmsV31sIRA4GG52CvERqmNXYWvAZdeNyEb67Ehn1Gs1jjbnWzTKjM/7QauTuapDidrCfaSmagqeLnhZUo+a57aNba7qlUzeOuyMietJQfjjjbS1lwCdU6tD3iKppxOfflmTzL/Fdb4TOR34AIleVcKNwxGK+OTi0FxhwXbtXjVbzuqZt8sFEpHOlDrFScu1eEfG1WRRMBlGqWlRExg5bbAkrq5pbLjJMMlrkCCDJviikTkXarYXOio6cLyeWGk47WT0dqDcnCOsZ3dKH9DUTZfGrh65BYPbNXUMMtR/3cXPCOYSCT0KNZU/7o2Ev3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] lib/test_hmm: HMM_DMIRROR_FLAG_FAIL_ALLOC leaked when split
  fails
- [Low] lib/test_hmm: dmirror_devmem_alloc_pages() allocs before
  checking free list
--

commit 018329ab5390611d81738ec18a28dfeca87633fa
Author: Andrey Mokrushin <a.mokrushin@ideco.ru>

lib/test_hmm: don't allocate device memory chunks under mmap_lock

This commit stops allocating device memory chunks while holding mmap_lock
in dmirror_devmem_alloc_page(), instead returning to
dmirror_migrate_to_device() to allocate chunks after dropping mmap_lock
and retrying the range.  It also adds dmirror_devmem_alloc_pages() to take
base pages for a huge-page split all at once under mdevice->lock.

> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
> index 8ab6b3ea0e5f4..15c4659825a07 100644
> --- a/lib/test_hmm.c
> +++ b/lib/test_hmm.c

[ ... ]

> @@ -847,8 +869,75 @@ static struct page *dmirror_devmem_alloc_page(struct=
 dmirror *dmirror,
>  	return NULL;
>  }
> =20
> +/*
> + * Take @nr free device pages to split a huge page into, all or none: a =
partial
> + * split would leave some subpages of a compound entry without a destina=
tion.
> + * The pages are linked through BACKING_PAGE(page)->zone_device_data, wh=
ich the
> + * caller overwrites as it walks the list. Returns NULL if there are not=
 enough
> + * free device pages and ERR_PTR(-ENOMEM) if the backing pages can't be
> + * allocated. Like dmirror_devmem_alloc_page(), never allocates a chunk.
> + */
> +static struct page *dmirror_devmem_alloc_pages(struct dmirror *dmirror,
> +					       unsigned long nr)
> +{
> +	struct dmirror_device *mdevice =3D dmirror->mdevice;
> +	struct page *first, *last =3D NULL, *dpage, *rpage, *next;
> +	LIST_HEAD(rpages);
> +	unsigned long i;
> +
> +	if (dmirror_is_private_zone(mdevice)) {
> +		for (i =3D 0; i < nr; i++) {
> +			rpage =3D alloc_page(GFP_HIGHUSER);
> +			if (!rpage) {
> +				first =3D ERR_PTR(-ENOMEM);
> +				goto free_rpages;
> +			}
> +			list_add(&rpage->lru, &rpages);
> +		}
> +	}
> +
> +	spin_lock(&mdevice->lock);
> +	first =3D mdevice->free_pages;
> +	for (i =3D 0, dpage =3D first; i < nr && dpage; i++) {
> +		last =3D dpage;
> +		dpage =3D dpage->zone_device_data;
> +	}
> +	if (i < nr) {
> +		spin_unlock(&mdevice->lock);
> +		first =3D NULL;
> +		goto free_rpages;
> +	}

[Severity: Low]
Can dmirror_devmem_alloc_pages() check mdevice->free_pages before
allocating nr backing pages?

On MEMORY_DEVICE_PRIVATE, each chunk-exhaustion retry allocates up to
HPAGE_PMD_NR backing pages only to free them one by one.  On 64 KB kernels
where HPAGE_PMD_SIZE exceeds DEVMEM_CHUNK_SIZE, a single huge-page split
can waste two 512 MB rounds of allocations before succeeding.

Because dmirror_fops_unlocked_ioctl() holds mdevice->migration_lock across
dmirror_migrate_to_device(), excluding dmirror_device_remove_chunks(), it
is safe to detach nr pages from mdevice->free_pages first and return them
if alloc_page() fails.

[ ... ]

> @@ -897,9 +1000,22 @@ static void dmirror_migrate_alloc_and_copy(struct m=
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
> +				if (!dpage)
> +					*need_chunk |=3D DMIRROR_NEED_PAGES;
> +				if (fail_alloc)
> +					dmirror->flags |=3D HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +				goto next;
> +			}

[Severity: Low]
Can this leave HMM_DMIRROR_FLAG_FAIL_ALLOC armed when no retry happens?

When dmirror_devmem_alloc_pages() returns ERR_PTR(-ENOMEM), *need_chunk is
not set so dmirror_migrate_to_device() does not retry, yet fail_alloc
still restores HMM_DMIRROR_FLAG_FAIL_ALLOC on dmirror->flags.  The flag
then leaks into later migrations or CPU fault-backs on the same dmirror.

The same leak happens when dpage is NULL but dmirror_add_chunks() fails to
allocate a chunk and returns false.  Restoring the flag inside the loop
also allows a later entry in the same batch to consume it before the retry
runs.

Returning whether fail_alloc needs to be re-armed to
dmirror_migrate_to_device() and restoring it only when retry is true would
avoid all three cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103012.3683=
77-1-a.mokrushin@ideco.ru?part=3D1

