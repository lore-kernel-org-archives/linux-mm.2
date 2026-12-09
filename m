Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAEF8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wJ7KybyI
Received: by kanga.kvack.org (Postfix)
	id B0B816B05B2; Wed,  9 Dec 2026 02:18:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE2916B05BB; Wed,  9 Dec 2026 02:18:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1F6D6B05BC; Wed,  9 Dec 2026 02:18:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 878476B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:18:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 22D0C1A0312
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:18:03 +0000 (UTC)
X-FDA: 85523590446.23.FA51843
Received: from mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	by imf24.hostedemail.com (Postfix) with ESMTP id F31E318000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:18:00 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wJ7KybyI;
	spf=pass (imf24.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.247 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800681;
	b=5WQd9NYoGeLKf3y9VJAdi8UfLiAlBdMqRJf/1TWG7skHXQ3iOA3IyLHdYbsVB54NZ1A/if
	tdxvzf+Hl2WgGAhsPRDGcDRnTn1Kp6ZvmTgoOP2Cuov2Pqz68tOWAWon9/fqdiwSTfxBmp
	k0uWOJO31SO/cGimrtxihnpMFghTr+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dGTuWHRFssUlLybWQ1prxwjpc9LDM/HFOdxMXKLTBwc=;
	b=MVGEv2SL0pv+lt6P8nEEYrqQHbc1gAFBumRxNewnWKA7UDwrCsX84uzxIKDvbHbUq5o0WA
	M8olB5c7OCb21MMvh9y+nRSQOvhAtp5CGk3ezqaYl0z7MtmE6ZEE6x6IOYsTQ9JhmoNFH2
	5EiuGzI/Po96PVKeu8/VWxD4O9EI6b8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wJ7KybyI;
	spf=pass (imf24.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.247 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FZGETbdkAN/D1npr4gNrFQUSv5LO0UrLHRbQB8A2Mfo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796800679; v=1; x=1797405479;
 b=wJ7KybyI1y1WDm3h5j5h0R0IajJd3kaOkE9NvYH68vkSynMudr3CJO9qvcYkWVHlDB9X1dbT
 77b0jL5lwOnXvPrpDe19vGLJW+tyZeBx4ZaNi44tFo9nDT5xvFaYzI55UVXPfxKQdvlMqrvW2o8
 yHf9w3BVy3XIMSN0q65oUxrc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b4cee13c23a300eb;
	Wed, 09 Dec 2026 07:17:59 +0000
X-Mizu-Trace-ID: b4cee13c23a300eb
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA
 splits and mremap
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
Date: Wed, 9 Dec 2026 15:17:46 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 linux-mm@kvack.org,
 osalvador@suse.de,
 akpm@linux-foundation.org,
 David Hildenbrand <david@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <25A1C67D-5D77-4763-ACD9-A59CD4F05FD1@linux.dev>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
To: Jianyue Wu <wujianyue000@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F31E318000D
X-Rspam-User:
X-Stat-Signature: tkmqujack73anug7sqe58sahqme5hd7a
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796800680-695205
X-HE-Meta: U2FsdGVkX189ry+zzYG9DBM5xRdrIttsrCJOKPhjjqg91LbAByfDihnaccOzoyh+K3O57dib4u/zJCvqUv7dADyQjh3IXLBUSDG+bPq/bsTp5l9COvM7F7viqBcFhGmkM/W1HXEK/kI+e3Bsut/z4jsQ8GmvQ9R0yi4hTWf4iN93JUGNqaoBT30W7gSONQad+nHxuhtZD3rGjKqJKSBEOXkF5NkgFmlsi6PTZJJfeyZ3qeAm1gnvq6zxK+sgQ0V1xBmrKh+LoDMp77IB7yqDitOXpn07U0ZFxHE+QkVlaae9L0Fu7Yh5KWmWhingcKX7yzgpIdaPuMFQSI3yyLq5UnQGZm2Beg7fwxhXJ1JFY5tQBqfCSH/5Dj9F9F8xsXi27nqYIanURwuyMXcbRDGQE/KyTdiRYUZu+RnTZJ2usYgt/M7//NBYFpSR4XvijI9ZLaZTthQd9E4nHVSrWiy+bcPhLvpPF3Ohmr/Q7CNn4bdOkuB3YsGKp/Tf0PLp8B/1x9Z425pN67glHOsmAr5bBPmL4w+oRgQhu5jdObMnZ7I4FYey2rNIkf6g35whzH6sKShRUZgJN5keystDyZ/Ah1x7SNDonRiLpOuMhtLLKaXYlxnNHmBXr+egfEiHXXBk5bXLDhkWAQOjn5KnE9pKPrGnRbwST+ySF43guivFzDfBt+ChX4b1YuNVgLsaze1bT3FyPTaEUsmlLqjjdbVpcb8v5vgYgwRldsixU0jFBJvedXPkMKyuB+5NAFNHbg7JI28UwBbtVr9kQtZvbJjjaKgU1bRkU9CpXkR2ALNfzn6iS3E5MdJHbUD4DQXHbnfA9qFiU2o6uo0pwWiINzB+VE6YKI9WwD+Xpa7rbg/kYMFUtgSfCN/thgEbLrNWc6r4qKy3Xue//SAm4CKn29/btLXa3uVZvDiGXVOt2eD2UxybbZQEJIAJmMDyQopbKL8HydbXYaQQyENc5f5Vcfc
 Zyj9ipzk
 5wT3YKPcrUaZKDuPPRz/CJ7XHZYWKGp0902TIhHf1gpVesk3BLyucFf8aJwcNjDe3Rst+9PzfRt6EeK2vHtaWW2Zws+AGiLPQRFtXac4S4cbg9JqBiwbyLQu3bQ/mnlSOKHTL0YZ4bgjvzpydutdR0g7I13W0GZ6oxujT2obHtKAlXNwLiPQmMY5RTl3pZhGlKS6b9QDGO9MdDyfJ8C0AE2N0YB5PItGp0wIScnBy7VYDu4KbTJHr/QOpHVP15jOtFcjMu0S5sRWzFaUgv7ARNVogufWPTkXSJsrnFsdCqbc8VWvjOO6oRLBrZvRs8RKRNsMvX9lLuUtp7IZSgCso8WuawzxqHF73n4XYpgu5pAxIi2Iptd8yIeYeMHk7uao9RX2NwpbvDkEsYiRc0zTL70kJq+Ehuzeml+EAfnk4ik+WHxvADAIjwTtSIlLaXkUm1IelkY+MOphCZjPrU4z+n3KFwq8oCnIjyAgn0OveegDnuBpPa95gpsrxDc6uL5hpKdHZJJJH/WOaukvGlWdrk/MLsbQmnEWabyWas1K9gZ6gEfYvzmk0WijK/STS4ZE62YMNrGm+OHPpfkCO+J7E5KIJ1n9RoO0G/h00
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 08:43, Jianyue Wu <wujianyue000@gmail.com> wrote:
>=20
> Based on akpm/mm-unstable 6e0881316159.

We usually don't put this kind of info in the body text. It goes after =
the
three underscores at the bottom.

>=20
> When the reservation owner cannot allocate a CoW folio, it unmaps that
> folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED on those =
VMAs
> so later faults return SIGBUS instead of silently replacing their =
data.
>=20
> A VMA split copies vm_private_data before it takes the file rmap lock.
> If the owner unmaps a folio in that interval, it marks only the source
> VMA. The new VMA can cover the unmapped address without the flag.
>=20
> The same problem occurs when mremap() copies a VMA. The owner can =
unmap
> the source after the VMA copy but before the page-table move. The move
> then skips the empty source PTE and leaves the destination without the
> flag. A later fault can silently return a zeroed folio.
>=20
> Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
> move_hugetlb_page_tables(). Both helpers hold the file rmap write =
lock,
> which also protects unmap_ref_private(). Copy the flag before =
completing
> the split or moving the PTEs. If the owner unmaps the folio later, it =
can
> find the destination mapping.
>=20
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process =
that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Closes: =
https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---

Here you can add any information you want to explain, and none of it =
will be
merged.

> mm/hugetlb.c | 12 ++++++++++++
> 1 file changed, 12 insertions(+)
>=20
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index a0f25fbb1a74..32277cafdad8 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -4982,6 +4982,14 @@ void hugetlb_split(struct vm_area_struct *vma, =
struct vm_area_struct *new,
> 	vma_assert_write_locked(new);
> 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
>=20
> +	/*
> +	 * The reservation owner can unmap folios after vm_area_dup().
> +	 * Copy the source VMA's flag while holding the file rmap lock.
> +	 */
> +	if (!(vma->vm_flags & VM_MAYSHARE) &&
> +	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
> +		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
> +
> 	/* Shared PMDs require a hugetlb VMA lock. */
> 	if (!__vma_shareable_lock(vma))
> 		return;
> @@ -5364,6 +5372,10 @@ unsigned long move_hugetlb_page_tables(struct =
vm_area_struct *vma,
> 	/* Prevent race with file truncation */
> 	hugetlb_vma_lock_write(vma);
> 	i_mmap_lock_write(mapping);
> +	/* Copy the source VMA's flag even if its PTEs are empty. */

The comment should explain why instead of what.

Thanks.

> +	if (!(vma->vm_flags & VM_MAYSHARE) &&
> +	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
> +		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
> 	if (anon_vma)
> 		anon_vma_lock_write(anon_vma);
> 	for (; old_addr < old_end; old_addr +=3D sz, new_addr +=3D sz) {
>=20
> base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
> --=20
> 2.43.0
>=20


