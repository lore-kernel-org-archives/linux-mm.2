Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 151CB606A681
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3DYGG06
Received: by kanga.kvack.org (Postfix)
	id 3580F6B0695; Fri, 11 Dec 2026 04:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 330B46B0697; Fri, 11 Dec 2026 04:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26C1E6B0698; Fri, 11 Dec 2026 04:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0588A6B0695
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:09:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8FEC91A0940
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:09:44 +0000 (UTC)
X-FDA: 85531129488.17.0EF4FE8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id CDE3C140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:09:42 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G3DYGG06;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796980182;
	b=IIe03EGdWQd+OexIelUsdEvl9vIex/Ehg8cGgp4B2tm1DIZ+tgYm9Uhh62bECcx7IWKWqk
	H7TO/gv3PxlvOCJo98meOkNv9jYwpZGJJEC0EKLSXJ0INUMw1+s9GrGPJtIIgjsRQuf1yE
	DLF0ZcySuM/1RaOCAZkt0cS1+aaVl7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796980182;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8vorNtBEq9S6c8Tc99BBCmK/ci/2M3B4/GD9mKp/znY=;
	b=lNWJnnc3ymq/gthc9STzIlV9WBaeqYQ71D6e3/iiksjp6crY3mTW5MXUgaPtrU1lOlBpSW
	gA2vm+Q+IAYXAXewDtmjkPP65HZG+chproKjQnPCg+pvgTDjbBE943dyksRvcPWznaWAca
	ra1wdKq9mrrxkAyJjNsIWR+mrlUwrx4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G3DYGG06;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D0B5624F0;
	Fri, 11 Dec 2026 09:09:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED42D1F0092B;
	Fri, 11 Dec 2026 09:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980181;
	bh=8vorNtBEq9S6c8Tc99BBCmK/ci/2M3B4/GD9mKp/znY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3DYGG06VlXCw7mUitoneiezEqj4EqdECmiLRF8hgasng/ewZ2HtxPihm/7FRsUiZ
	 koccDPft1zDc93I/KweYfpeMN9dCH8WcGbJV7aCI6RX9tmiXFVK5mFWqqLtBYo2S5K
	 XHcyICrmgYHznpidqHNIiuRgtwxecZ4iqIrEIBd6bj6VGgRXp5ouApJffROBNyZlnu
	 /83MJYDFarPJzQz5XcbzMdmifTNjaSAdnM+6nqURgbTQeoRrrto5z4GM02FGrCEAyt
	 3WXXXHNONj1HLpVD4lxg9XE5tvTLk+CTHbNHjCjxGDDzK0xZJ1E21GsiKxGgrp/OuX
	 no03GvhA86zCQ==
Message-ID: <sashiko-outbox-262960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, linux-mm@kvack.org, "Jan
 Kara" <jack@suse.cz>, "Josef Bacik" <josef@toxicpanda.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>
Cc: "David Hildenbrand" <david@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Harrison
 Crosse" <harrison@crosse.dev>
In-Reply-To: <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:09:40 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CDE3C140003
X-Stat-Signature: 6unagyxd6piswti5qj3xaumu6ua9rnjd
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796980182-7054
X-HE-Meta: U2FsdGVkX19UzSy78ZH1JlJ94ZzpP98s6afcVZG0i5w0xTZwT2nR71aZTnfky0IvPVb5XcOyOMkHqHwfe/q+wd4Iy628zwUAIio0yueHG8z70bIDNmA9xDSpEtPjP6cnhglGddmjOJj6jXcC68NZ8yhTeZ72ftapmwdznm7hX53hOuQlasWhMEnVgxmjd4W1VlMDh+FAYsSy3g+hEUoyMdWNAoWmINmRNIP/0Qy9MGbO2f63j/58C3FqHD4h8exLj3WJdDpM9i/s0ky4hW9b7RnadvuE+wPItbMl8aCgOeUSbK99iaZADFddVJvBJQcCmFIPPIJROBqSYP7n4bDfEh5YH3BFaO31ZB8An7+YYnKHY5EivrHOqT4OIQSEqx5nH4siMdK08jRNHeeY32FylCcL17Lt+fLeADU5mPYm2s6o8X/g7GroRqOdpEd7FIxTO8bhT2AKPOAHS9bFhiI1vUG+zVIf+O6Vr1c/wAFFvC6YdvjRr5lE2DNJllOPobQiTjAdG6O41G7mEdo+FtUh+TTovm/Jc0JFhqY2wI212TjICFjInbjvyHK8ZGSLGDLUR5/JP1Kf2b7mHP75VgFQhjGalFGtqji1GEQ/KJBIvaurDgY7zHHmFlscah8IpT+pF8EBu6BErxbX9EVtSA9pY3C7LX1WjU9j0mcIJ+k1WOGdQ/KR5eLFCtGmjMlFiaZ47HT4d4OiVrOOxeMztl+SvnlVJAZwFVjnyzsOFUCbFIfxKWiqAE21jP6kvcePCVY6S71db0CAOdGGMc1y3EU04F1ohkw/Hb8QYlKczQEu2oauvUtkIM2Q677kacNzd/6KfFm7o585Yhl5Qbtl+YaSMGmJvwQEr6fG16Uf3Qsj9SK2msUOOL2z37PHheoi1Q8Wve8cL0wuywL2YdVrcwZTUE3LxQlRti6xOIaVr8UInOP+YoYuqgVRwlox/6eMuK4tB+7QwgjeFuNPAHIJoV6
 gjt7DQBm
 Il3Ol9mRry/oyVPlrUD4/8tgdpMCiLnVZebWCtJzSTmQkYlZTyq8eY0Odzv65AErAce5UPJCazECZzhf9nk6asNHFEpE+m21K7wDhpmVmKfoKsuJAgUxf1ozzAVGAPFnTo/tjnFbyb550tQtHjqzlmf3RD5vNTs+4Oc+ISr1EXw35mTBmAX3XBGG/CXP+QICxrcJ/XRNHmUQtwdUp97SA1ksMGIRxqpvGvTK2lCIiB7W7wcv3HTJxMkuiY8YnLw8RBmzNWzjoQ8bWmuuUQKlmy2jtCXCDMzUC+benRGNAurH9iSLXy+Cqzka7IWFRBRiZSUtgMG/tWeuTiEQ4heCe3xQ6dWZzaFZ22S1Ij0tbV2TTCeiuqIQOeqNTylafo0uThEvKJAWv0aEWpUTTEfpa1pAnAPcTX//UPxafO0N51BocyLeEksYxB6Aorg22cWRz9axqKuJEm3CFl7rIY2iWZiRMe6KRnwynF2CdPD03Q+rAmZJXUZIh8j/6TiS4fqri0FJVgkWiA8ynrLmtUw/vEQ8YGxjTWHDboOFQKqnOu2nXQxO+65JHE1Y6sLvyySZfZD1a8lY2LPcvnrXTWfC7HecpE5cqbW2tDyIy20MNRHsuvDtbCGy+kN+Ua2UeN5fn1TTsuvW1s/BqJQj71/rXg3X9wuaqXfAlXXQVmxdfGuCtmcMf7CR93SkPT+TRVs7mY9KNJY2zZKIvRxTwjLlGP1Gd0CF69VKcgDt6mq1qmQ5C2LCACfrYVLBiZE9ytoXcj2GPk/fvKgaP7wIkceiB1ilFIKvTUb3r5tUpZ1mouzQZUixHoQagEqYAyay65EwbzbaKUSHb+V+M2Uev1sbVQ2obQZpYIo64awMg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: __mm_populate() drains LRU batches on every 1-page retry
--

commit 7264aed69ec7da95b9655a8c5db717236d555331
Author: Yeoreum Yun <yeoreum.yun@arm.com>

mm: gup: handle fault retries in __mm_populate()

This commit tracks when __get_user_pages() drops mmap_lock in
__mm_populate() and retries a single page with FOLL_TRIED via a new
__populate_vma_page_range() helper.

> diff --git a/mm/gup.c b/mm/gup.c
> index 00e61a5aebcf7..077d2b7e71fc6 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c

[ ... ]

> @@ -2050,16 +2063,31 @@ int __mm_populate(unsigned long start, unsigned l=
ong len, int ignore_errors)
>  		 * range with the first VMA. Also, skip undesirable VMA types.
>  		 */
>  		nend =3D min(end, vma->vm_end);
> -		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
> +		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
> +			retry =3D false;
>  			continue;
> -		if (nstart < vma->vm_start)
> +		}
> +		if (nstart < vma->vm_start) {
>  			nstart =3D vma->vm_start;
> +			retry =3D false;
> +		}
>  		/*
> -		 * Now fault in a range of pages. populate_vma_page_range()
> +		 * Now fault in a range of pages. __populate_vma_page_range()
>  		 * double checks the vma flags, so that it won't mlock pages
>  		 * if the vma was already munlocked.
> +		 *
> +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> +		 * the faulting page with FOLL_TRIED, so the fault handler
> +		 * reports errors instead of making us retry forever.
> +		 *
> +		 * The VMA may have changed while mmap_lock was dropped.
> +		 * This is acceptable since this function looks it up again
> +		 * and populates the mappings currently covering the
> +		 * requested range, rather than preserving the original VMA.
>  		 */
> -		ret =3D populate_vma_page_range(vma, nstart, nend, &locked);
> +		populate_end =3D (retry) ? nstart + PAGE_SIZE : nend;
> +		ret =3D __populate_vma_page_range(vma, nstart, populate_end, &locked, =
retry);
> +		retry =3D !locked;

[Severity: Medium]
Does clamping populate_end to a single page on retry cause
__populate_vma_page_range() to drain per-CPU LRU and mlock folio batches
after every single retried page?

When mlock() on swapped-out memory hits VM_FAULT_RETRY, the 1-page retry
queues a single folio into mlock_fbatch, and __populate_vma_page_range()
immediately flushes it via lru_add_drain().  That acquires lruvec->lru_lock
with interrupts disabled for one folio instead of coalescing across the VMA.

The following loop iteration also re-enters __get_user_pages() for the rest
of the same VMA while still holding mmap_read_lock(), repeating
gup_vma_lookup() and check_vma_flags().

Hoisting lru_add_drain() out of __populate_vma_page_range() into
populate_vma_page_range() and once at the end of __mm_populate(), similar
to faultin_page_range(), would preserve batching across retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-infinite_m=
m_populate-v2-0-e895230d07d5@arm.com?part=3D1

