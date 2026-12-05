Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FEA0606A685
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmtxzglN
Received: by kanga.kvack.org (Postfix)
	id C3FA36B05C2; Fri,  4 Dec 2026 23:19:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC9BD6B05C3; Fri,  4 Dec 2026 23:19:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B068D6B05C5; Fri,  4 Dec 2026 23:19:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 741DC6B05C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:19:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B1BF9C02A0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:34 +0000 (UTC)
X-FDA: 85508625468.20.44D7416
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 01387A0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:19:32 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gmtxzglN;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444373;
	b=haT1M7hSUmrV6znz9jGFTjNcWADM8o5TNOEPPrK8KPUwWZ128iSrJ35xD26ZLuXgj1nHiX
	GitthkuJ8NcpP+kvww9AtCVRpC5D6zIXnuVcnSsS2TNmk6QaD9SZcS9KHXv6LAMY5Otfiq
	mPV/i/Ewa8QlIdleiKourGqtoK4CrGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444373;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mBKb+jyWp2JOSzhF0MgtXASWSeatmoakp/4rhhI/NIM=;
	b=Q5KoWFG5pCJM/6IQ4lMrY/jnYKIFkldQpxV74Sk/Ks5zV7AR44cr9ItMDripR2rFYeptpq
	mHfYkF1vWhGk92VzxrWqYoqEDWWxrg4HW0k9emJngaCzK4/Sk0es4wQAYC2b1jomgITt2Z
	RRFL+g0INu3zOrRdy/Z09W7ei2Avg48=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gmtxzglN;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38B5C402E3;
	Sat,  5 Dec 2026 04:19:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E2F1F0092B;
	Sat,  5 Dec 2026 04:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444372;
	bh=mBKb+jyWp2JOSzhF0MgtXASWSeatmoakp/4rhhI/NIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gmtxzglNjFf/QANLCJzLZwxsyl0bIHXc3EisqH08U77cGRE/Fs3C4CuTBJ+nGU3dt
	 DCKrLf6iEyOvMpPzHjMq0ALw1HF189Kc3e+j5QEcUVeq+CIxUWTvtgi1T1ycQ7LJU3
	 2Kb4jGkx9sxVmukJfiXGvyP3G5yYsvK2iHPWERzqGRzz4UgWXiHvKnPmPKqOqBBQZN
	 Aptyi91HGnuRzSt6+Upo2Z6ksxsXoZ1MnDeW42vbGNm7ExBFanClOdZgf+46VIPIfa
	 /cx8q2ps7RuXLCTHtlAVxYzkmkKuglXfa8/A6N1XGJgZJUFFzYOXkEhmKI2Mh8isTu
	 rEN6WexWz23oQ==
Message-ID: <sashiko-outbox-251075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Kyle
 Zeng" <kylebot@openai.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "John Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:19:31 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 01387A0009
X-Rspam-User:
X-Stat-Signature: d8ucx8o9r8g18kxqpa9dtn44ku4mq968
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796444372-638492
X-HE-Meta: U2FsdGVkX1/KEPcnnhH2ePuqdheP48UZp6a0NBvnjIEWW/mzU9Gfmd5HzNcT1IeOGRyArUzMP0myNCFUJ2bJnqLW99GaNpylS5EcySI1h7f0Ga+XnZbrTpvR1sD4EAS0Q6gmdhv58ivsaWiYlInJaj1xp3aQ1d43BRwwAEFFVwBz8vnB2nVQMb69/5V5842PVi0VZPoSrORj74btKGcZPCSi/icB3MCTyMMGaRGCX/b8DpDr7BkJQ/4WUOKZd9OQwyIkCZhIJfExSx4MLQir4LX1E4pudI7JN/Dn+wlFN7qsga4YrhuLM/rw5qi+VGjZl0SidNO1tPF7KmlmFySdWjHU6BlUH4GC88DnmByAC2du9RSpKNEfgz57gFQ1di2h3T7XH8ucwIg73aFg6jhC7pKnqws13HF14kkRxmx1atiFHb19G+wsYXgkeNyf7J+tk+A/5KqD+CCO8JbP42OA041nvRMGEHM83Bjn9KzcdvQmsFXwYgRG2UmrPn0gI60SnKuEkHfc6mdFQQU41Ah8ktrejogK7xrKSFbuENYAjb8iGQaE57Qyiu8LHXjsDikXhyAE6ak1jZL3jDSliSkpq8QkgkOj3HviQPI7JDotDlpdB+GkI4pQN4k8tLWePnlPo8sGUqsTF4mzElY8edywliz652vjp/yH5R4x2tDWiPnTc0K3Bde6UM1gc3UOajT+tIwwxT8XCfIK98RHn77mEmH7Mt5Rs3Foh61UXjmbbMaQr0+Fp28sgQTrB50QvyBSs1yMteLti3ZKI/OAgOXL0wIUT2BwHib3qV5lLnVojIfUQRqZN0Q/NoPCIT2ikV2H3AiM5qhG3ZuefVkEv4RrsAXrg3S832u9IZyCOe8FKtoWNqnUvMFGKVD6ggOLxGSMBSgjofE0FegGYwuw0M7gZfwmtWSYsaRI8HizEMNcduWOyBhhpEUtT/RpYgvgsfdK0QWN4mc8tL04ojRmDGY
 X4TKJ/8C
 sgcOg3Gd7C6QJ9MApwvtTFHdRn5jJ+S5SHazvgFdeAYOpcu+OoLBmPrcOFaydRmDz2Dl/7hU0F8fyFP37VIp/o+Dq+Mr3MReK667qash2ZmZK8aclkRTdP5/oEEphQW97x882+lTLUV/gEZ6qXpPSEj9ueycQk9O70kL0AwaSPhkaR2dRSkuyUCf/qDz+YuF8k7iq5LRVVhTYUuYI6hE8EHQa6U+2Cz5qPlnxGs8Ubj4owkGk3WOsIvUn2yhRe2S5jByDuGOIsMoeaxJjn+NlZGCTVlQXV7TUWIyz6oy4pMeDSafcCCMcNmZ8dNeGfSx9SsD9ELOuVBcGlaGO5J7OqDvoyM4pyQYnVArtjxg1iLPjr8dQF8BJTQo8yPM8iauZXlkvWpviEnVvC5hv/9mt8ZSzFj1QgmPPoetcIBaT9OcNedRHzncKzPdeSGQCIWgVXB2VYhDoxtyWltsv23/99RrV38ju/HoWSEaeURw2cMbldQIz27uEH3wtVW4jqIYCaB/CFRjzVE6U5m7sU7vGmBwU4WXaNBJeW/elnOF81Y4sssdrtgvR2iCESHO9gpcydRXUjQDiVJvnIbLX9CQjcTZlcUMTLiovLjJ7tVkGwlEgVBhK+mdviEGOlwibFUQunAFLDIWt6MXipxz0O749zwEEomlLp70RTilg0xb9324BP9W5V+7ftHuKJdXvcygCN84AUpG6+PPMrfua6NblEQ6FL/dG32lMkXvbl439qnfm5gknrxsCjUCMbXa7n2jH5cF/F9yoUIz1rvoUEJ0cnUa+vbdPgg/if2e9Xu0jMglDc4uFbv5UBlP7mz+30y/8k7ZEL/izXRM4t3xj1LOMBFURmBSjEwPRPjqE9mEyGV+ces4VoilfwG8IH0fd1aSgyqd1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm/huge_memory: pmdp_invalidate() breaks GUP-fast sync on
  32-bit MIPS
- [Medium] mm: doubled flush_hash_hugepage() on PowerPC64 Hash MMU in
  lazyfree discard
- [Medium] mm: doubled SMP TLB cross-calls on sparc64 in lazyfree THP
  discard
- [Low] mm/huge_memory: commit message omits that PMD discard is
  currently unused
--

commit eac5b1c8b38dc617c570fb7825525d02213dcb00
Author: Kyle Zeng <kylebot@openai.com>

mm/huge_memory: avoid transient none PMDs during lazyfree reclaim

This commit changes __discard_anon_folio_pmd_locked() to invalidate the
huge PMD with pmdp_invalidate() instead of clearing it with
pmdp_huge_clear_flush(), deferring pmdp_huge_get_and_clear() until after
the dirty and reference count checks succeed.

> Once the remaining VMA
> links are removed, the folio's positive mapcount no longer guarantees a
> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
> unprivileged user reproduces a KASAN use-after-free in
> folio_lock_anon_vma_read().

[Severity: Low]
Is the present-tense description of the use-after-free accurate at this
commit?

Commit 984c0700854e ("mm/rmap: don't discard lazyfree THPs at PMD level")
already removed the sole call to unmap_huge_pmd_locked(), leaving
__discard_anon_folio_pmd_locked() unused until a follow-up patch
re-enables PMD-level lazyfree discard.  Mentioning that context would
help reviewers and explain why Fixes and Cc: stable trailers are omitted.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 716bcf6873656..72322bb86ff4f 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(struc=
t vm_area_struct *vma,
>  		return false;
>  	}
> =20
> -	orig_pmd =3D pmdp_huge_clear_flush(vma, addr, pmdp);
> +	orig_pmd =3D pmdp_invalidate(vma, addr, pmdp);
> =20
>  	/*
>  	 * Syncing against concurrent GUP-fast:
> -	 * - clear PMD; barrier; read refcount
> +	 * - invalidate PMD; barrier; read refcount
>  	 * - inc refcount; barrier; read PMD
>  	 */
>  	smp_mb();

[Severity: High]
Can switching to pmdp_invalidate() break GUP-fast synchronization on
32-bit MIPS?

On MIPS, pmd_mkinvalid() clears _PAGE_PRESENT, _PAGE_VALID, and
_PAGE_DIRTY, leaving _PAGE_HUGE, _PAGE_WRITE, and PFN bits set.  Unlike
64-bit MIPS, 32-bit MIPS pmd_present() in
arch/mips/include/asm/pgtable-32.h only checks
pmd_val(pmd) !=3D (unsigned long) invalid_pte_table and ignores
_PAGE_PRESENT.  Because MIPS uses the generic pmd_access_permitted(),
gup_fast_pmd_leaf() still treats the invalidated huge PMD as present and
writable on 32-bit SMP kernels with THP and GUP-fast enabled:

CPU0                                 CPU1
__discard_anon_folio_pmd_locked()
  pmdp_invalidate(vma, addr, pmdp)
  smp_mb()
  folio_ref_count() =3D=3D map_count + 1
                                     gup_fast_pmd_leaf()
                                       pmd_access_permitted() -> true
                                       try_grab_folio_fast()  <-- pins folio
                                       pmd_val() recheck passes
  pmdp_huge_get_and_clear()
  folio_remove_rmap_pmd()

An O_DIRECT read racing against MADV_FREE reclaim can then pin and write
to the detached folio while subsequent userspace accesses fault in a
fresh zero page, causing silent data loss once PMD-level lazyfree
discard is re-enabled.

A prerequisite MIPS fix is needed before this change, either checking
_PAGE_PRESENT for _PAGE_HUGE entries in 32-bit pmd_present() or defining
a MIPS pmd_access_permitted() that requires _PAGE_PRESENT.

> @@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(struct =
vm_area_struct *vma,
>  		return false;
>  	}
> =20
> +	pmdp_huge_get_and_clear(mm, addr, pmdp);
>  	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
>  	zap_deposited_table(mm, pmdp);
>  	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);

[Severity: Medium]
Does calling pmdp_huge_get_and_clear() after pmdp_invalidate() double
flush_hash_hugepage() calls on PowerPC64 Hash MMU?

On Book3S 64-bit Hash MMU, pmdp_invalidate() clears _PAGE_PRESENT and
sets _PAGE_INVALID while leaving H_PAGE_HASHPTE set in *pmdp and leaving
hpte_slot_array intact after running flush_hash_hugepage().  When
pmdp_huge_get_and_clear() runs next, pmd_present(*pmdp) is still true
due to _PAGE_INVALID, so hash__pmdp_huge_get_and_clear() calls
hash__pmd_hugepage_update() before zeroing hpte_slot_array and runs a
second full flush_hash_hugepage().

This doubles the 16MB HPTE and TLB invalidations on every discarded
lazyfree THP, adding redundant broadcast tlbie instructions with IRQs
disabled or repeated H_BULK_REMOVE/H_BLOCK_REMOVE hypercalls on pSeries
LPARs.

[Severity: Medium]
Does this also double synchronous SMP TLB cross-calls on sparc64?

In __set_pmd_acct(), sparc64 checks !pmd_none(orig) and
pmd_trans_huge(orig) without testing _PAGE_VALID.  Because
try_to_unmap_one() does not activate lazy_mmu_mode, pmdp_invalidate()
triggers two immediate flush_tsb_user_page() and smp_flush_tlb_page()
cross-calls (one per REAL_HPAGE_SIZE half).  Clearing the invalidated
PMD in pmdp_huge_get_and_clear() (or restoring orig_pmd on abort) then
runs __set_pmd_acct() over the non-none invalidated entry and triggers
two more flush_tsb_user_page() and smp_flush_tlb_page() cross-calls.

Every lazyfree THP discard or abort on SMP sparc64 therefore pays 4
synchronous TLB shootdown IPIs and mm->context.lock acquisitions instead
of 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma_u=
af_fix-v2-0-3d4c746e8839@nvidia.com?part=3D7

