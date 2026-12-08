Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 553E2606A687
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzDr++jh
Received: by kanga.kvack.org (Postfix)
	id 0CA4D6B00EF; Tue,  8 Dec 2026 16:39:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 053836B05B0; Tue,  8 Dec 2026 16:39:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5EE36B05B2; Tue,  8 Dec 2026 16:39:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 593786B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:39:42 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D25E78024B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:39:41 +0000 (UTC)
X-FDA: 85522132962.26.3E28680
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1FE018000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:39:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VzDr++jh;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765980;
	b=6n40Hm/gmEe67H0x2c1uJ5PytJnlv/oTFrQEcA+5AEWzInmJGvpPkkol85scGxaHHR+tyR
	7lgJ+AgJB0bSjS7LcYbvzYRqcEXou96plHyzfDLn04UuLYPg7aurSQmehdAsV6r5hDTYPs
	cP5XVo//0fAyZ/swk1Lj0c+PKF+wTqk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q/HHYxlD5b3+h4zcHEHEVfA9VWqqWR03U6UbpTCr0dE=;
	b=BsFJQa5KYyZgg8mIsFh5Pqt62kAv+m17MaEs98kstYrzvyHAmK2oJWdOMeaAmy2gM+9ppo
	ThH6nNKjpRyYgpPTAma76Jgp1RLAUojFzdKOhgqxfACLNORR4T2vazPq7iOb6cIsVpc2Qx
	38DJzQsDiIRHJOFWV1v1HZvwOCgLf9s=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VzDr++jh;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C4084161A;
	Tue,  8 Dec 2026 21:39:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545BB1F0092B;
	Tue,  8 Dec 2026 21:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765979;
	bh=q/HHYxlD5b3+h4zcHEHEVfA9VWqqWR03U6UbpTCr0dE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VzDr++jhDT9Xel62OFQLzZNiR84jgooYFqZRCK4xXj2b9+Sz5elU1yw1TA4I8LRuv
	 QGUzJyI39kHkNnAN9BHYqMspTta5sQEKFjPvJarFXvTOWtxZKEBM9pQDts1DZs0IXB
	 BxQtAszKkIVUbNNoKY4y/CwIH+lduks2zLiQCbEkyGfBGpmjQZAYeaOJMefkbwYT5y
	 xPzI5gxJFgAN3p9IlhsUDn398avLfpOHoF12AStrvtmBzzC/rJ3Y/O53ZqZTxSD8dy
	 cwrLP2i7QWRMb3kVfotYmVciORAGrZvQIZ2JU+aGQzfl9gKH3JSVk20CspC070N5Lk
	 5Subl2b94vPOA==
Message-ID: <sashiko-outbox-257535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Kyle
 Zeng" <kylebot@openai.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Andrea Arcangeli" <aarcange@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Peter Xu" <peterx@redhat.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-9-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
 <20261207-anon_vma_uaf_fix-v3-9-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:39:37 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1FE018000C
X-Rspam-User:
X-Stat-Signature: 8p1x5crgthiemmasnubprc4cs4gbomrp
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796765979-934085
X-HE-Meta: U2FsdGVkX1+b4BUglTsUZL511dXbY2mFrkqqllAcU4pABQlrnw5sgkGot3WUmVh+z5BWW0Xha2Q3v6ZE8PEBNC2c1Ti7CLN6RLMjoSDZ3G1cqtaTgy0Bup+UVDxt1OuRC7sQ5pokrBXRBZZdpoWt/GvIETSj6VgINgH1aKA7mR0rf1F5osYZF5iE8P71iqGjcn9eY34YN0Ylt1rvAADi4OthiWj1yORfPaeMng1C4FZXSMbf6fduaUoNXBgr71E0c/4fKJQySlpPnd0v56+1mmt4A4j0qB5OOBWg39emRZl7C8V7upUqQA1ha0hRTd0h7EEH+SGDRaVzwASQYR4fR8IU9Rb5SPSd0BiZUKX4xP+qWO5GgBmQ818M64/AKZqpenBcB8fJg9HvqOFjU2/uV6uXyHToAInPNxJIjJQzTSyxJQfof3S9pcZLB2bmsTxUmGgfwh6XkWdQIIvNZQO3y9TGiuyQRSvPkPIN7mFhUcGnFAjUp/RsMK4jhzP03VLZZfPNTk8B1yONgMjX9hGxL72FhJbMFQFTrTBGqT4U9mi9CaaF3xdfj9X4l+jox0NAJHnpuAX47Pbc7fOc6nMWVS4jj1S3x4Flw7emxgKaczj4Vaj7qR+wKpt0unpXgknXwYdlY9NWyal48V404eZUXs4ISDeMyWIkoof94Cdhj2j7ufSEBlC/9UZVF6tELDgUSxVoFIWgw/GfjkkO9nrmAtcMuWI0s+7EDplzFNjsaoR5aSsJglko0mQWNB6AOuPk7Wb0uvBpZy9gzstiSrEKIlTl05T9SoOarSWJ3CvHLemOJK3YXVTCWPvasHBh1G+r822rLYGB8MwndfvRJHxOx5/6mkarzt6zjaBjVEfW5DFjiYkhv4XNAfijCU+RM2L8JZqIDamyAnKHK2Ys0VwJSyy6CMToqvBUYm8dyi0YX5mH+S9sZtko8u30s+GE4RjtgvonEh5mYq0//JTsgU7
 MAWZjn7R
 CK3uAOPzyFgZYm9JmKHj0Jy9MxVqnR/zc9twG5NDvnuEUhPdMLJmjhNUZiVUU6S8iE/vpj7IwHZg/OGekO4iT1Tpz4ZhwTtFAwFmqxEAKvgt5wEm9xor2eNIthaMMmgtn0E+U+6zB0piWpa0z8iHmjB3cJm6U/4inptF/QC1CNjk6ItH4lO6p8oW8N/UQs/41nE7EQeWnIPlRYl22TzvWscHaTopikXWczWzhwX71+srqQrVPk4pFtXlnQmelBfWcT/Ew3Mpt6LQMB7PUb6XSyFLz1fh5jMN2NjIpXXRVg+17CCrkZSGmXg71o3h0W4QzTqSBTYQLcIJq1uyUGltv8yuKDfTvDjY737D/avamjCPFcsKVmNJy17diRr81/SZOR37ctoypPKW0M+duymDcjVo+JyHMfYqLBZlDOCmuMIcNTMbv/cJuMGmEk9GJB8kvBYGN0zDRV8pBORH7jpTW/JmW0Fuoz+lLuiecaf288CcvbToavw1Am1Y2Yux3ot0KAaDjDhDfbFriHOONGSHMuyXGAu7+ALdm0ydM7w+fJasaaJMdnrwkmyj+mjWct+KJsTQsTeTfU3b9rr3sR6OtnhcHY8xNjmwuNJyjVuST06BInuRlIIU/D33V/FItqFeJn6gIYXBye8/xaY72wcz2+LqiQf1lOw1hChq3ptmprCgF+TrXotRoLmA81cy9AAZauBE7PFvuzlId8plMHiVv0Jn4ma00YrdDEgFfut0MjXGBGe/gNYN6c+jbD6fSjak6h+vWVz6xZvI/gEfcBlwcSbS9rHe0xp5f7/RrhWk3yKhT9tyuY/AkUynwRHtq/gJWzYJy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: move_pages_huge_pmd() lets 32-bit MIPS GUP-fast pin
  invalidated PMDs
- [Medium] mm: double HPTE/TLB flush in move_pages_huge_pmd() on powerpc
  hash MMU
- [Medium] mm: redundant sparc64 TSB and TLB IPI shootdowns in
  move_pages_huge_pmd()
--

commit d2593ab46fcaf5b6e37510000c808db3fa7d3817
Author: Zi Yan <ziy@nvidia.com>

userfaultfd: avoid transient none PMDs during UFFDIO_MOVE

This commit replaces pmdp_huge_clear_flush() in move_pages_huge_pmd() with
pmdp_invalidate() and an smp_mb(), clearing the source PMD with
pmdp_huge_get_and_clear() only after the DMA-pin check succeeds.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index a4d4ac74ddee1..da406bc8c40ed 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2993,7 +2993,21 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_=
t *dst_pmd, pmd_t *src_pmd, pm
>  			goto unlock_ptls;
>  		}
> =20
> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
> +		/*
> +		 * A concurrent zap skips none entries without taking the PTL,
> +		 * so invalidate rather than clear. The zap then blocks on the
> +		 * PTL until the move has either completed or been aborted and
> +		 * the entry restored.
> +		 */
> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
> +		/*
> +		 * Syncing against concurrent GUP-fast, paired with
> +		 * try_grab_folio_fast():
> +		 * - invalidate PMD; barrier; read pincount
> +		 * - inc pincount; barrier; read PMD
> +		 */
> +		smp_mb();

[Severity: High]
Can a concurrent GUP-fast on 32-bit MIPS still pin src_folio through the
invalidated src_pmd?

On 32-bit MIPS with THP enabled, pmd_mkinvalid() clears _PAGE_PRESENT,
_PAGE_VALID, and _PAGE_DIRTY while keeping _PAGE_HUGE and _PAGE_WRITE set.
Unlike 64-bit MIPS, pmd_present() in arch/mips/include/asm/pgtable-32.h only
checks against invalid_pte_table, so an invalidated huge PMD stays present.

Because MIPS uses the generic pmd_access_permitted(), gup_fast_pmd_leaf()
passes all checks on the invalidated entry:

CPU0                                CPU1
move_pages_huge_pmd()
  pmdp_invalidate(..., src_pmd)
  smp_mb()
  folio_maybe_dma_pinned(src_folio)
    -> false
                                    pin_user_pages_fast()
                                      ...
                                      gup_fast_pmd_leaf()
                                        pmd_access_permitted() -> true
                                        try_grab_folio_fast() <-- pins folio
                                        pmdp_get_lockless() unchanged
  folio_move_anon_rmap(...)
  pmdp_huge_get_and_clear(...)

UFFDIO_MOVE then moves src_folio to dst_vma while DMA holds a pin acquired
from src_addr, breaking DMA-pin exclusion and risking silent memory
corruption.  Checking _PAGE_PRESENT for _PAGE_HUGE entries in 32-bit MIPS
pmd_present(), matching arch/mips/include/asm/pgtable-64.h, would close it.

> +
>  		/* Folio got pinned from under us. Put it back and fail the move. */
>  		if (folio_maybe_dma_pinned(src_folio)) {
>  			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
> @@ -3004,6 +3018,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t=
 *dst_pmd, pmd_t *src_pmd, pm
>  		folio_move_anon_rmap(src_folio, dst_vma);
>  		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
> =20
> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);

[Severity: Medium]
Does calling pmdp_huge_get_and_clear() after pmdp_invalidate() cause a
double HPTE/TLB flush on PowerPC Book3S64 Hash MMU?

pmdp_invalidate() calls hash__pmd_hugepage_update() to clear _PAGE_PRESENT
and set _PAGE_INVALID, running hpte_do_hugepage_flush() while leaving
H_PAGE_HASHPTE and the hpte_slot_array valid bits intact.

Because pmd_present() tests _PAGE_PRESENT | _PAGE_INVALID,
pmdp_huge_get_and_clear() still routes into hash__pmdp_huge_get_and_clear()
and runs a second full hpte_do_hugepage_flush() pass before zeroing
hpte_slot_array.

This regression doubles tlbie() broadcasts on bare metal and batched
hypercalls on pSeries LPARs for every accessed huge PMD moved by
UFFDIO_MOVE.  Skipping hpte_do_hugepage_flush() when _PAGE_INVALID is
already set would avoid the duplicate flush.

[Severity: Medium]
Will pmdp_huge_get_and_clear() and the rollback set_pmd_at() also trigger
redundant TSB flushes and cross-CPU TLB shootdowns on sparc64?

On sparc64, pmdp_invalidate() clears _PAGE_VALID while preserving
_PAGE_PMD_HUGE and calls __set_pmd_acct(), which immediately issues two TSB
flushes and SMP TLB shootdown IPIs since lazy mmu mode is inactive here.

Both pmdp_huge_get_and_clear() and the DMA-pinned rollback set_pmd_at() then
invoke __set_pmd_acct() on that invalidated entry.  Since pmd_trans_huge()
only tests _PAGE_PMD_HUGE and not _PAGE_VALID, __set_pmd_acct() calls
tlb_batch_add_one() twice again.

This doubles synchronous TSB flushes and cross-CPU TLB shootdown IPIs from
2 to 4 per moved huge PMD on sparc64 SMP systems.  Checking _PAGE_VALID in
__set_pmd_acct() before calling tlb_batch_add_one() would prevent the extra
shootdowns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-anon_vma_u=
af_fix-v3-0-1f2bc85c5583@nvidia.com?part=3D9

