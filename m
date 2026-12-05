Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAE06606A681
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fflc5EKj
Received: by kanga.kvack.org (Postfix)
	id 9A8AD6B05C5; Fri,  4 Dec 2026 23:19:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 958776B05C6; Fri,  4 Dec 2026 23:19:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 895E66B05C7; Fri,  4 Dec 2026 23:19:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 492D56B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:37 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A64841C3BC0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:36 +0000 (UTC)
X-FDA: 85508625552.13.1C76FB3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 131CC18000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fflc5EKj;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444375;
	b=Wgc/s2JsRwe7JpLnZ48qzE2kCA+sWHSsXK+PiXhHpvN7d6n01k/RfR9VgVJuSaRsEdwuhJ
	YaXYalhHXnZ4PraOPk2TdWZilaGPUON5Kzu1+H0oDdtx4TmrTJxyN8zh117hv6r5sfCEWO
	jF01pKFKGizkxTJ6Wgh3QKwPh3OcvSk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444375;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n9xGt9NGnmAm/dCgHypoPsoG2YrGDPgpGaxEo4otz/o=;
	b=bUzQt3gmXDQfuDSlXhSF6kxCr37XGTzi5x4t6StFJCY1IKrnCPggmFHyVdeps2Pq4aHKZg
	tqBSzfeNSBSICFD3MzwSOF/oViI6ZAImEjUMdJKuP3aB5uaYGjdyV0/b3FLavn3ikmjotI
	Tv8eHOjouHqvxQxHWwf2sZv/lwszDGc=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fflc5EKj;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFACB61CE7;
	Sat,  5 Dec 2026 04:19:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F901F0092B;
	Sat,  5 Dec 2026 04:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444374;
	bh=n9xGt9NGnmAm/dCgHypoPsoG2YrGDPgpGaxEo4otz/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fflc5EKjESQU/aCp+eRhj1j5SW56s1pdVEIuk/N+3NpA9rHtEI+R0jQ25kJlBfEuc
	 ynz2/rcEmmtKbSE5dNgxrtTXkiEVN56uFthZdoC2/w4Gvl9MCyDTzS6frpDH1sOLJc
	 ffC71MowjmSswgYyM9tjNUasItVz7nZVGhzL4g00j+spdSizW/IO1/v57Zh0laoMD5
	 74yMWpbcYQipXagTqj8x9zaytdNmUoC8Bs73VOPwsabdvGMpmkwJvEz31tiJ4AWKj0
	 5UVHrO6W42QAUGnj8L3i20YYCRulxzTZhSxE0ekdR5bSP98BVBatL/VWf8ReySBJHO
	 wRAd2bjphYyGA==
Message-ID: <sashiko-outbox-251077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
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
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:33 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 131CC18000D
X-Rspam-User:
X-Stat-Signature: h6g7cdjxq5tjyx8brx4p17wcoaduir55
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796444374-45021
X-HE-Meta: U2FsdGVkX1/lX62v5tUbyqm3ybqr2bGnrZl/Ly3W6XSEJusl/GTGYTYRVfmxQqfNe2x3x0oefWhn3SmpwWpvBLch0Zyuj8OzLywHIUzS5WnE4UaGE4jWLNP+5g7eGXSmy0UkUWqMmmAZS2kmKS2LuzV7sWs7j7cW07Rn6A+jdvcGquNg6EjHEO4+uirQ7rI+lODH7+Jfld9v8ljn2+vM1REWTdLdqT8boaBjtg4lHWBEK+Q4DlTVfmAOrpm/yJUhFRjx1V9NXEHlA2VsxTPnjFdyd8jAb/IHh82xzHiMY5TVXLUknc7uqzRCAhXIaL1gn+3jscvqoxQd7/cEZiGgnaOgBCzlSf28FftT2l86f8l59Ihb75EtFj8sJR22rrJ0z+pDMzbt63yy0cIxxIzA+1Gay99SSTad03yb2eFLmLqwLHGsEhSG1t+2Ju2rjiKJRjAqckt2N1+CkT1tV+rashhqYVuMrAI56bbYCgjLt486ceeen+ksgj4OpdRWERIhLrx9kDnIWiiTs5GYMKpoZQbW6J7lEmUJ/dIyslLy5ioUzOGL2q9Q0/vZJKr8yRmRUFbgwBVv2lQHeQvJjyxgQF5eYmKjUNNvCW+FYXNnU5GOS7AwU/WXz+o4G84t/yWqXpDZs4N78bmT9zqWD1mphCTCM7vuVVeQFsRhMkOF79ulxohMOLGtNxnkcXKD+GjU2674/7wZqYsmUwnQgpOfpUZT/V/vH0lGsM2iqxiJ/BUuD4/B9n/PQIbeXv76wyChE3anzQ3CzIsghmLecbdxwBoj+iU4OEyQ1B6qbREFQeZNgujGhkiHFpgJSG8JXxsJPBGcmNQq0yylJ+9lQ9v18PUOa7f0ypJqO8lypuLId1+45KcI9Z9FewzTko61GpIpsx8ZAs2jgtiU3+Q/OsvlVZpCBHZoJV9wygEIB/4+gx28Pc0L1dTIAMYWsSKBne/LL0cpqQWIBoYpk9E61qs
 lcAQJO5l
 BA4j8a5QApg+QXQA9pVY0NZPuqOs/nASVjkBmXbM9dSfnGJ/m5YeEXJEBZ+kT/CdPKZY/a+o9/GQN+HJJYQZ/W6pfXyJ6YIntRFOYDbqSiSOoJH/gcqd+4PuH4NrQzerD68nTz7TErAVqH+4WCmXImquZNGZWTLU+mQdJsr4mbNGAJSU+EGAe6m9enXRm+K+WxaZ2gxNH2Jc+ijPwyceEfTjKZ9NOk8zUvGVftzXt0ccwRlvX+/H+oVLymTecT+3AXQuZBGreemSewRF9R/WjpQHoZno1Pc8ABThPRpyJ9nMC2Sbu7mfRoURAvZk5xy6jCTSxwg05tMdDpGLy0F9BCj9lGxGquP9w94Og137uJXQpP1xJLFq1s/yfEe0ulepboJr3F9BDzg5V4irN3VbuzM9w5DDox87FetIo1xDtpYTfcL4TtMjf6CiPQ07Gl6AEczoFCWNuejkQYrdfFSm63a+1EbQWo2G8B4DCUH9gij0WvXVkqlZ+jj9av+qbWqCgijJM7Z8WkIOjvBqp6e+LIphnj5FTUXIEIQcELIOO+Oop1AeVe5nkXWHRUbrCN5nfJf/qvd7hj6fM1fRRLOIqemil+wfHuy3XDyAkSagXkqn+0gp83Wpzf+QEn0KuuzyKj3e3Z7ImJzGTycFZWew6KpJK3NjSNfPwpVYHhduAfwfpVQX2HamV+M2PwJpV7Z3C6+AIBqmXQdoRmpw21pia3nW35uXFFVkk049ex6W99NmdMsAx+XYgublr9VQ3zRgaAtNny2A/sk+JuwGfeY9ljOsR/5nDxojXHrbihw8FMLKIC4zpvt6TwSzOaCuYoUocNDgOqqKZBEdtM0W/F6xIkxF6U313LnUy8vWjQ/h7xKhq/qQ=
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
- [High] mm: move_pages_huge_pmd() lets 32-bit MIPS GUP-fast pin
  invalidated PMDs
- [Medium] mm: double HPTE/TLB flush in move_pages_huge_pmd() on powerpc
  hash MMU
- [Medium] mm: redundant sparc64 TLB/TSB IPI shootdowns in
  move_pages_huge_pmd()
--

commit 620660dab391564b04de30b5d319a5382bec8aeb
Author: Zi Yan <ziy@nvidia.com>

userfaultfd: avoid transient none PMDs during UFFDIO_MOVE

This commit changes move_pages_huge_pmd() to invalidate the source PMD
with pmdp_invalidate() and an smp_mb() before checking
folio_maybe_dma_pinned(), deferring pmdp_huge_get_and_clear() until after
the pin check so concurrent zaps do not skip a transiently cleared PMD.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 72322bb86ff4f..6a9635c7e0b48 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_=
t *dst_pmd, pmd_t *src_pmd, pm
>  			goto unlock_ptls;
>  		}
> =20
> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
> +		/*
> +		 * Invalidate the PMD so that a concurrent zap does not skip it
> +		 * in case a restore is needed afterwards.
> +		 */
> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
> +		/*
> +		 * Syncing against concurrent GUP-fast:
> +		 * - invalidate PMD; barrier; read pincount
> +		 * - inc pincount; barrier; read PMD
> +		 */
> +		smp_mb();
>  		/* Folio got pinned from under us. Put it back and fail the move. */
>  		if (folio_maybe_dma_pinned(src_folio)) {
>  			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);

[Severity: High]
Can 32-bit MIPS GUP-fast still pin src_folio through the invalidated PMD
before pmdp_huge_get_and_clear() runs?

On MIPS, pmd_mkinvalid() clears _PAGE_PRESENT, _PAGE_VALID, and
_PAGE_DIRTY while leaving _PAGE_HUGE, _PAGE_WRITE, and the PFN intact.
Unlike 64-bit MIPS, 32-bit MIPS pmd_present() in
arch/mips/include/asm/pgtable-32.h only checks against invalid_pte_table.

As a result, pmd_present() and the generic pmd_access_permitted() both
return true for an invalidated huge PMD, allowing a concurrent
pin_user_pages_fast() (such as O_DIRECT) to race with
move_pages_huge_pmd():

CPU0                                   CPU1
move_pages_huge_pmd()
  pmdp_invalidate(..., src_pmd)
  smp_mb()
  folio_maybe_dma_pinned(src_folio)
    -> false
                                       gup_fast_pmd_leaf()
                                         pmd_present(orig) -> true
                                         pmd_access_permitted() -> true
                                         try_grab_folio_fast() <-- pins fol=
io
                                         pmd_val(orig) =3D=3D *src_pmd -> ok
  folio_move_anon_rmap()
  pmdp_huge_get_and_clear(..., src_pmd)

UFFDIO_MOVE then unmaps src_folio from src_addr and remaps it at dst_addr
with a new anon_vma and index while DMA holds a pin on it, risking silent
memory corruption.  Checking _PAGE_PRESENT for _PAGE_HUGE entries in
32-bit MIPS pmd_present() (matching arch/mips/include/asm/pgtable-64.h)
would close this race.

> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t=
 *dst_pmd, pmd_t *src_pmd, pm
>  		folio_move_anon_rmap(src_folio, dst_vma);
>  		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
> =20
> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);

[Severity: Medium]
Does calling pmdp_huge_get_and_clear() after pmdp_invalidate() perform a
redundant hash page table flush on PowerPC Book3S64 Hash MMU?

On PowerPC Book3S64 Hash MMU, pmdp_invalidate() runs
hash__pmd_hugepage_update() to clear _PAGE_PRESENT and set _PAGE_INVALID,
which calls hpte_do_hugepage_flush() while leaving H_PAGE_HASHPTE set in
*src_pmd and the valid bits set in hpte_slot_array.

When the success path reaches pmdp_huge_get_and_clear(), pmd_present() is
still true because it checks _PAGE_INVALID, so hash__pmd_hugepage_update()
sees H_PAGE_HASHPTE still set and runs hpte_do_hugepage_flush() a second
time before zeroing hpte_slot_array.

Every successful huge-PMD UFFDIO_MOVE therefore doubles the IRQ-off
tlbie() broadcasts on bare metal or batched hypercalls on pSeries LPARs.
Skipping hpte_do_hugepage_flush() in hash__pmd_hugepage_update() when
_PAGE_INVALID is already set would avoid the extra flush.

[Severity: Medium]
Will this also double TSB and SMP TLB shootdowns on sparc64?

On sparc64, pmdp_invalidate() clears _PAGE_VALID while leaving
_PAGE_PMD_HUGE set and calls __set_pmd_acct().  Because lazy_mmu_mode is
not active in move_pages_huge_pmd(), tlb_batch_add_one() immediately
issues two synchronous flush_tsb_user_page() and smp_flush_tlb_page() IPIs.

When pmdp_huge_get_and_clear() (or set_pmd_at() on the DMA-pinned restore
path) then overwrites the invalidated PMD, __set_pmd_acct() in
arch/sparc/mm/tlb.c checks !pmd_none(orig) and pmd_trans_huge(orig)
without testing _PAGE_VALID, issuing two more redundant TSB and TLB IPIs.

Checking pmd_val(orig) & _PAGE_VALID before calling tlb_batch_add_one() in
__set_pmd_acct() would avoid doubling the shootdowns per moved THP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma_u=
af_fix-v2-0-3d4c746e8839@nvidia.com?part=3D9

