Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC89E606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzk0ajBY
Received: by kanga.kvack.org (Postfix)
	id EA3566B05B7; Mon, 14 Dec 2026 09:28:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7A876B05B8; Mon, 14 Dec 2026 09:28:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D907F6B05B9; Mon, 14 Dec 2026 09:28:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B552A6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:28:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4DB0BA8D18
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:28:58 +0000 (UTC)
X-FDA: 85542820356.20.FC0D4F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 864DDC0017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:28:56 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hzk0ajBY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797258536;
	b=RjpCMpVd17jKFais8knhLdemgTNfV39SP9EdRE0Lb/8bzP7nDhRnkXSXLsXCR82t3N0h2d
	xlPRNzav3+r/uHwlXstkOQGIBb8DdIKAc/CY5Q6tulUu/oaKpzoW47m3CPcHH745LbRbii
	Xpnxi43sp6ac6melJtb4CjiTAYuoqS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797258536;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YBBvSEUAVACNLeurEb95Opu/o3NrCoOwj6aboNHBIOc=;
	b=RhI3ufdnWUOPd0AAzFNAEAwqUQGqHX8jYvfLyhlu7yU0zlldlJNkMu04aH2RILccykOa2i
	0fItkUcCb7mw1ugOQujLp0IHzHho45SbO3LV8CjapU3X8zm1sHmqL7cZd+uVxsBIp4+oUq
	n+plj5/KDP5F8Wqb60Y+0YXqr89Ypns=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hzk0ajBY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A40EF452A0;
	Mon, 14 Dec 2026 14:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0727E1F01564;
	Mon, 14 Dec 2026 14:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258535;
	bh=YBBvSEUAVACNLeurEb95Opu/o3NrCoOwj6aboNHBIOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hzk0ajBYU+wY0PStGmi3ZN0tSQgu1zTW+j+LKOw77nU2KJDSh9zYYGIH/J9kT+NQ/
	 vD/gwYmXCCRCB1KkLJhOFmvdnxhKC33Hk2oLtlhUtNVP9Ze8xLtQN0Bm7LOb92T6Jv
	 itYsjOo9zplKpGKEbkJC6NC9JiGdPR6yaFghXvqAPgkFOJgQCajxJe4dzkX7L1XOA8
	 c8J/RygRAQj9jEOJUD16D4tBwZ1Gpb4+T+9bQYd/LRyVtOETbIhnwYwBHim2vVJWnr
	 uS4ma+LlNeugL4x+/WA9pQIlGdcU9XG0/venFrEwrTrm6aY/yCN9AuAVkL0MHaqlMs
	 sYgWvqsU6OyRg==
Message-ID: <sashiko-outbox-268693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] userfaultfd: drop the temporary hugetlb folio from
 UFFDIO_COPY
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Peter
 Xu" <peterx@redhat.com>, linux-mm@kvack.org
In-Reply-To: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
References: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:28:54 +0000
X-Stat-Signature: mkjp5d74dqzzyfzjggb1rpiqd1bg7sdx
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 864DDC0017
X-HE-Tag: 1797258536-26048
X-HE-Meta: U2FsdGVkX19Pu5lrbxUuG2Tfj1+59nIy1glEufXobryZoTnyV2GAZTSQO/MSU208qyILrNQBBNvuwcssYLpoLZYQwdwU0f9cYdgDElt7Zx+yCv0lW35fDjgCEMdJyrYbiG6H0USHO9e3AU/5n39gPwTkEV15dd9DeEkoTHE57tCZ7eoz8YdwG3RxqCDaCj/u1YYnq+DU8oAprEqlEXWmHdmB56gf6tXgC6HeKogKofZSkyfnPGjxM+8Q48symciBC4+FeVigjAM26BwSjfwH42oeqeWyxoHtywoAzp72aQQY93jmV19WhoZf4oMYeeXXa9LGlfUoP8qkslNNPGCvUQcfd2pA2f+gweZe1DWGyZHIRxrPcvA7XWa0OlUJRj3NctrDDnAIMiEejgVa7UVteTZe4LBFSN+k7QiY4KhofNNTuJuPY+U/MtEIL5NTpvOtIiWsXRvPLcojZ77zXYrsbeFC+t3IfBnvf2VtjdIZiqfP0YeU2rOkO8paoZffhijpMnJPdyQLa2s4Dubu8nLyPrf4LdR5sTZ3m2FvESnA6Jpbwi2q2WpLSRnJ6DrsHdjW2Q2s5hCOBN65l2PSnLJyi2ajUREJtRmbA3Pj/ha+i40cCp0T2pXhX/AzGErOFnYAh0xLf9DDhm9Elw+ns+0q3oCBMxwwXQnCK7xUbcMSObLZN0wkd8AwBoFUpfFgM2+io77MRHCPD7IJVeCJJulqk59XiU/Z6PpY8j0YrPtXXHiVQh7rRL6NCmbqvPeLUH23XS0Ud9UAH7nFgspkJFm/eT1cF1rZ+qdoQSZYczts6onpvEsFocHrhtaNzRJIoxF9AbF7StCa7tfhHVcuwIXeyxoJ1N2a0AgJpaQwCDK3tzAtC/RPqQOmQDn/lw0QOpIcUag2B6NO5CJzDw+d+kkSCWoyqTeGODJu4dG1I+7vb5zWr9dsEgndRtpw0q0UUwxQVVOmGhEAcyuiiOXuNhF
 K74akviJ
 PtNaoFozOopykLJilqF67L7C8/ASmnwvkMFemMd9WlsjuxjpBG7upqDQQ9sO+Ezo21drUap69JNuuT4giv5PaVGsx05R2aZbt0Q3dG0DD8GJAfsLQXuTfobYyqcPuokdRjBMTMOy/q6aNmyf3OHHt9s3fFRrrji90nMs1S+ecQssbdOyxiCNTAd7xqUMoooxaxfnkHznl9AafR/RBEDUkTNNavAyIY9N4GF9KnGuk6bvwjiGAqwbsNFw4iGjV+qXcJ2aQgRkqVyIe8v9YbhjXmtoPgvyVywTCYBv8SdsyjP4BUdwlY1nrKJtTgxXN6ERzg0MkZQdsvvV5mScgEfttsylW42V3z1brJ4AYG2JUg5M9871UnBsVccwwhFdOh/MfHPWhH/XlACCos7BxwKFuYpoUANPJajXJjqw4Gfs92IRcDWRiGvKtk1NPDKg+6L0pqosyTzGIBhXePLMAvonov5Yz8GEE7Ds/xjEG+Dnb9QjRBeaQ0+BIR7RxUxrdyNMklSFEh1Cue3t2D9OQhQZaBJINFqOcRvhK0aNelB8z57x43haWNAulcTkC++6BdtXV19ntD/DiIqxmyKGm25/xZjuPzpUJt+18dwSf+gZXJ2g6rtm6YS9QqhtQjAvKyy+NZQrpRTkDbsjdiEmT7IGmz7lLZQ8NSRjVqHc7RxOpsJL1FO+D3tVE5AhzD6NodqHrRJiOCBahlbGJhCFAjq4Dv+JwjAr32U5dFAahzS3spq7JniaWKlN3fXnP5lJRK5weZhZiVSBIwNttPG86sPFNHjDK9bZk3qGMwnXEKlRSDWelRx61NBkYWlALEMe4EC4/yiQxVMrkLLOWkHq9Azg23iJ6KCUPH83sImd9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm/userfaultfd: UFFDIO_COPY fails with -ENOMEM on hugepage
  source retries
- [Medium] mm/userfaultfd: fault_in_readable() misses sub-page faults
  like arm64 MTE
- [Medium] mm/userfaultfd: unbounded non-preemptible fault_in_readable()
  on huge pages
- [Low] mm: hugetlb: orphaned comment left above
  hugetlb_mfill_atomic_pte()
- [Low] mm: dead allow_pagefault parameter left in
  copy_folio_from_user()
--

commit 5121b9a9293b87d9b07b005877e30661a70b7cbb
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

userfaultfd: drop the temporary hugetlb folio from UFFDIO_COPY

This commit removes the temporary hugetlb folio used by UFFDIO_COPY when
copying with page faults disabled fails.  Instead, mfill_atomic_hugetlb()
drops locks, faults in the source range with fault_in_readable(), and
retries the copy up to MFILL_HUGETLB_MAX_RETRIES times before failing with
-ENOMEM.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 1247da08a90fb..b0c81b6ba275c 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -6559,29 +6559,6 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, str=
uct vm_area_struct *vma,
>  /*
>   * Can probably be eliminated, but still used by hugetlb_mfill_atomic_pt=
e().
>   */
> -static struct folio *alloc_hugetlb_folio_vma(struct hstate *h,
> -		struct vm_area_struct *vma, unsigned long address)

[ ... ]

> -	return folio;
> -}
> -
>  /*
>   * Used by userfaultfd UFFDIO_* ioctls. Based on userfaultfd's mfill_ato=
mic_pte
>   * with modifications for hugetlb pages.

[Severity: Low]
This leaves the old alloc_hugetlb_folio_vma() comment orphaned right above
hugetlb_mfill_atomic_pte().  Should it be removed as well?

[ ... ]

> @@ -6670,7 +6642,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  			goto out;
>  		}
> =20
> -		/* fallback to copy_from_user outside mmap_lock */
> +		/* Let the caller fault in the source outside mmap_lock */
>  		if (unlikely(copy_folio_from_user(folio, (const void __user *)src_addr=
, false))) {
>  			ret =3D -ENOENT;

[Severity: Low]
With the allow_pagefault =3D true call removed from mfill_atomic_hugetlb(),
this is now the only caller of copy_folio_from_user() in the tree and it
always passes false.  Can the allow_pagefault parameter and its conditional
guards in mm/memory.c:copy_folio_from_user() be dropped?

> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index d445749f97430..604ca09617aec 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c

[ ... ]

> @@ -858,23 +863,27 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
>  		cond_resched();
> =20
>  		if (unlikely(err =3D=3D -ENOENT)) {
> +			size_t left;
> +
>  			up_read(&ctx->map_changing_lock);
>  			uffd_mfill_unlock(dst_vma);
> -			VM_WARN_ON_ONCE(!folio);
> =20
> -			err =3D copy_folio_from_user(folio,
> -						   (const void __user *)src_addr, true);
> -			if (unlikely(err)) {
> -				err =3D -EFAULT;
> +			err =3D -ENOMEM;
> +			if (++retries > MFILL_HUGETLB_MAX_RETRIES)
> +				goto out;

[Severity: Medium]
Can capping retries at 3 cause UFFDIO_COPY to fail with fatal -ENOMEM even
when the source fits in memory?

On a 1GB gigantic page (262,144 base pages), any single transiently
invalidated PTE during copy_folio_from_user(), such as from an AutoNUMA
PROT_NONE hinting scan or page migration, discards all progress and
restarts from offset 0.

If that happens on three consecutive attempts, userspace gets -ENOMEM
instead of making progress or seeing a retryable -EAGAIN, in addition to
the regression for sources that cannot stay fully resident at once.

> +
> +			err =3D -EFAULT;
> +			left =3D fault_in_readable((const char __user *)src_addr,
> +						 vma_hpagesize);
> +			if (left)
>  				goto out;

[Severity: Medium]
Does fault_in_readable() miss sub-page faults such as arm64 MTE tag
mismatches, causing UFFDIO_COPY to return -ENOMEM instead of -EFAULT?

fault_in_readable() only probes byte 0 of each PAGE_SIZE page:

mm/gup.c:fault_in_readable() {
    ...
	for (cur =3D start; cur && cur < end; cur =3D PAGE_ALIGN_DOWN(cur + PAGE_S=
IZE))
		unsafe_get_user(c, (const char __user *)cur, out);
    ...
}

If a PROT_MTE source page has a matching tag at byte 0 and a mismatched tag
at a later 16-byte granule, copy_folio_from_user() fails and
hugetlb_mfill_atomic_pte() discards the failing offset and returns -ENOENT.

fault_in_readable() then succeeds without faulting, so
mfill_atomic_hugetlb() loops until retries run out and returns -ENOMEM
instead of -EFAULT.

[Severity: Medium]
Can passing the full vma_hpagesize to fault_in_readable() cause long
non-preemptible CPU stalls on gigantic hugetlb pages?

Unlike the previous copy_folio_from_user() fallback, which called
cond_resched() on every base page, fault_in_readable() loops PAGE_SIZE at a
time inside user_read_access_begin()/user_read_access_end() with no
reschedule or signal checks.

For a 1GB or 16GB gigantic page (262,144 to 4,194,304 iterations), kernels
with CONFIG_PREEMPT_NONE, or CONFIG_PREEMPT_VOLUNTARY when pages are
already resident, can stall a CPU for hundreds of milliseconds to seconds
and delay fatal signals.

Chunking fault_in_readable() into bounded batches with cond_resched() and
fatal_signal_pending() checks between chunks would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-uffd-huget=
lb-fault-in-v1-1-11c2f8393dff@kernel.org?part=3D1

