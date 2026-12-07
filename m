Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD952606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDHAM04A
Received: by kanga.kvack.org (Postfix)
	id 0D1C26B05C8; Mon,  7 Dec 2026 16:42:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0342E6B05CA; Mon,  7 Dec 2026 16:42:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E91D16B05C8; Mon,  7 Dec 2026 16:42:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6C1CF6B05C8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:42:01 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ED6DD160AB4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:00 +0000 (UTC)
X-FDA: 85518510000.05.C7C9078
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 43886A000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:41:59 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aDHAM04A;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679719;
	b=Ky9trx+EppmWSx9gYVtb80bnybCKN5uyKoCIDpBxKoKew65qY9O3OJDqyHz88WWr0QZTxV
	k5dw2z/GfuRT9TF1FZ6+qMJr4Jj0YApksVxHi1Qufe56DI4WRqQbUTVcs1a+R7NUU4eGBn
	nR9KVghrPA/yXwY6eMyh32ML7yhlV2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679719;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3ohnBWHYHjmND2K5/tyB1kqA3U5heQlFLA3M3cRBwlY=;
	b=3XVwTa0GD+BpDQGC5T6NdNkSCeNGX7s6SWXeSjBCW8WwBVXb3EYDH9aOGXW8RkoRDF+EYN
	M7PGBTBKPJ4XXiDbUSMkFcnfL07XdG8iQWmztM72AkTbRQW8OsEJq4we0GdZU4/NEXMuZQ
	h/xK5zshTe+VPB/FjjYIavTDmajC/Mo=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aDHAM04A;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 973A8441F0;
	Mon,  7 Dec 2026 21:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A410E1F00936;
	Mon,  7 Dec 2026 21:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679718;
	bh=3ohnBWHYHjmND2K5/tyB1kqA3U5heQlFLA3M3cRBwlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aDHAM04A7LJBuk2IVVJW4w2XBijvhmFAwFdXjtQVGsXVnD72Iugic2CaqQy4L29N/
	 mf0sk/5P8I6fQoPqBNzZ81mbWbiO/TPdfuTrF5xo0Iu+jCaufPddCUWtF+4g5evMZY
	 TKcfDHmqO9HqZ6/FP9tAbxjCeWgJGKlh1MQut+OkVaFfGD16t6bzj0MV/Bmwbtl34O
	 RSJEMriUCanD3MKvVDNG3Vkk/KN832rCZz02LJEMU2597pL+Q4tSZhR3j/UDqurrgg
	 OtWurEqLUbqI0qYw+NSh7jj6H4iKJQB5fPWsv6WxBLUTryFt0+iUMCv7nSO1hOUgJi
	 xaWchIn4Zi/Vw==
Message-ID: <sashiko-outbox-255195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:41:57 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 43886A000B
X-Rspam-User:
X-Stat-Signature: uoc4jcncotm1o8ee837ynz8jw6kponc6
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796679719-782769
X-HE-Meta: U2FsdGVkX1/SA1VyUEHW5psO7mKQrIXHLcRFxwnQC6usSrRyjciLtumBOYw8ieC1SvJZQZf/SAmdIEmt3q7k0unkFaACQ7G3Anz0u5Nf9l3UzHRpNN+9UOyErk6yJB22gRLjHHmO/sV9cQQHet4B+6sTx7Kt3wchcqG+adsErCcHZihE1w/kkeZHoCoiryH4Gqz3KKSKJXvlG2lJNUX9Amspxzbrm6cOlbwqiPArR0UaX8+fp5M3gJdl16F8O3TX0puV8iVKJoQQa6fhHcp/ePH0QCayHE06ulmI3FTb52GwbtCKldxg5xX/h24MMSCO3ZOym/+TGuMAuGXxaDQtdChr1qAXxISnzPiwibSvTeW0OUFAyU5vMMKqBm3ZhRgMLtXqpmbT7sxakR1oIrZ3pFhkAz5At5pAu1hjRd+qiuSNCZ2uukes9MxC1vTV1uV+efxPgs7aN5qCIPRUzpPzh3Nndzy4cOyBU37VobYlyzZ4SjuRsL9yJFVz0UWfthCDbhmh2mJ5CgFYeGLLBlxIveSIvL9qW2Qr/oNuBUpgL8Xh4Sbx4iAy3QOxHaQPKLh54+piZLVAvYwWz04dnjjpZyaFf5e15zBI8DEJvVYsyqw8pkEkuzQvPB3Oo/JygdHMu8Ygz0wgjfAR2oLGIZpz/6KhtavRJpH84xc/0kL7VLIAalxX7ZmVaZGN5qfgNHazqmbO3I3y7g3YG7Fe0nTDAtMIEGCkToTs0VS4nCTRPKcQ7AUoF2io72M8kx2uGhQrP5CLhQyEA8md7AxOsSVcrZLFBc2Xal0uW2ipcam/WsRkTcuhbEwFqfMac3LT/gIIu+fJFBm5diHTjATzCz00Tv7JqDizd09rIoxM20f026B3l42ReEL2Kl5qQbqFZZs9aVc4oZnf6IF3g6cedgcxQqD8aSPzxlR5cAVDvXHGFPbeTqETVZ259VfyBXw/TB4vnHI+nRvXr8iPteA/tWw
 AVlB8Ey7
 y561EMHuqyl7JSsSNi7gSJvrWU3WofiZj6bWfE6G/Ec064AKToqWX2RCNy2ADkHcwOASkK1lfgws8MsRHE8YHyp6qVMOtMINN8iiJ0XOygFZWezpbV8QB4cuFqyEZ6lo14IFGnFq26f8cGshk/DskIWKmWz0BYTxUxmc8e8oGJATTsMN+ZgcJ3rCR2HY5sRk4VIiPscoiE/tZBZtae32sxegMHNXjZt6r9V3o7996bdtsAIu4SMPtj8Uu1XzQOYr8gODWR7qCo1c/NCH5+i7M/RrqPQBR+TugDhSubm1rycYyoo77Cd1/F/GY/YMgLf5CyD0eHPVy05wEHqpRsyrGgZtjaZYwX08XUGDpOXPqJNlKhC3AiXhoHS52RTb+JYs/YZLBWzWYvK9ZIOhDHWsnkrwMBoEVU+FxcDaokyRz+meb02aLg344PyTz7i73HTCEyAQFIbLMXBfo3gm2p+VLCXQdgooWswsyQ+FaK4LPrkDS1rao7BPEr9rOQgXsrKkGlSMj4AvmuH7sKa/e3w1DGq+iFssXvyMocCAu6UGD+w0EG9yDstf4qDpHnT5mG7iNK9FkMKR5G8ntFqwgtDaOAuOD2tyv23rpPExLTGx9v1ic2x2qD1Ja2bhoNmtwb7aw0TRrg9E+gHLel1iRwWAbR5Kqyrckqv3pekt5zeF1NhwOHqEzIs8D13ivxs1j68yrovwVRpkSfZw43HePGL7tCo9+qki3/GkPH+yKyCcggvLnPVKPXm1hyb67EFr9TNP+Z9i/S/5dxF/db2BZ9rJT6CazXKwybFl/ahMf9jLhITihJrypq+McOF7QMXS913Qw6DsE78Q5u7ZKLsdAOJOdvLE7+A==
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
- [Medium] memblock: linear align-stepped KHO retry in
  memblock_phys_alloc_hugetlb()
--

commit 6996f8f3c17715435a63547c318a50c15c14d90d
Author: Chris Down <chris@chrisdown.name>

memblock: add memblock_phys_alloc_hugetlb()

This commit extracts the HugeTLB bootmem allocation logic into
memblock_phys_alloc_hugetlb() with explicit alignment and address range
parameters, and turns memblock_alloc_hugetlb() into a wrapper around it.
It also changes the KHO bootmem overlap retry to step by align instead of
size.

> diff --git a/mm/memblock.c b/mm/memblock.c
> index d81f2074e16e5..06636d2a04831 100644
> --- a/mm/memblock.c
> +++ b/mm/memblock.c

[ ... ]

> @@ -1782,37 +1791,63 @@ void * __init memblock_alloc_hugetlb(phys_addr_t =
size, int nid, bool exact_nid)

[ ... ]

>  found:
>  	/*
>  	 * HugeTLB pages can be preserved with KHO and no preserved memory can
> -	 * be in bootmem. So retry if found address overlaps with bootmem.
> +	 * be in bootmem. So retry if found address overlaps with bootmem. The
> +	 * next candidate is @align away from this one.
>  	 *
>  	 * Bootmem areas are normally not very large, so this shouldn't take too
>  	 * many retries.
>  	 */
>  	if (kho_bootmem_overlap(addr, size)) {
>  		if (memblock_bottom_up())
> -			start =3D addr + size;
> +			start =3D addr + align;
>  		else
> -			end =3D addr;
> +			end =3D addr + size - align;
> =20
>  		goto retry;
>  	}

[Severity: Medium]
Can stepping by align on a KHO bootmem overlap trigger thousands of
memblock_find_in_range_node() rescans when size is much larger than align?

A candidate [addr, addr + size) continues to overlap a bootmem region
[bootmem_start, bootmem_end) until the entire window of length size slides
past it.  In bottom-up mode, that takes up to ceil((size + bootmem_size) /
align) retries even for a small bootmem region near the top of the window.

For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with size
covering the whole per-node CMA area (tens to hundreds of GiB) and align
as small as 32 MiB on arm64 4K without PUD section support, which can
result in over ten thousand full memblock rescans per node at boot.

Since kho_bootmem_overlap() already finds bootmem_start and bootmem_end,
returning them would let memblock_phys_alloc_hugetlb() jump straight to
start =3D bootmem_end (or end =3D bootmem_start top-down, bailing out if
bootmem_start <=3D max(start, PAGE_SIZE)), bounding retries to kho_bootmem_=
cnt.

Also, both the comment above and the commit message state that retries
scale with the overlap or bootmem size divided by align, whereas they
actually scale with (size + bootmem_size) / align.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796592593.gi=
t.chris@chrisdown.name?part=3D2

