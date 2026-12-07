Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FC65606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap4iFETz
Received: by kanga.kvack.org (Postfix)
	id E49266B05B2; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF9E86B05B3; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3A296B05B4; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B51516B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:45 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 492131C43A2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:45 +0000 (UTC)
X-FDA: 85516994850.18.CE37350
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 922D714000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:43 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ap4iFETz;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643643;
	b=qmZ/SxX+2IkQSUbI4/0CHZPH57cR3u/MRT5Xub/fNbEYXZ12OYt6Af2VH+tGA47NxWAPPw
	bYcKg7LKxL0cMQ2jPB2sNEm0/vr04+79MuAHvcIznWS83FV/hoE7CGMmt/crNDAVb2K3nM
	pykDpz2OJFcbtV5wSKbGrU425c+Q61o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643643;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qKg6zcTzoUJ/5tF1RQbhr2LmaQQ+dnami0NOcdtNlOc=;
	b=mbx76Kao+525HM/B3MG8tK5VGzKhuhARZuo+WbfHgTaG/sXCZU33FW+D0QCJQtHFMIQCRP
	osmXD5V6B6BO6EuNaDKrfPmYtxfKmkt+KciYTAI9U8r/jrpTK/vfNF9Jw5Z8bvZKQqv62t
	IGdq05B/298+D5rLVc7EubZ6IJ4Voh8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ap4iFETz;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E001843D9E;
	Mon,  7 Dec 2026 11:40:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D6A1F0093B;
	Mon,  7 Dec 2026 11:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643642;
	bh=qKg6zcTzoUJ/5tF1RQbhr2LmaQQ+dnami0NOcdtNlOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ap4iFETzRph5LQ1MACfz1RZrEuGnGu0PTSLlg0ld62aenTHZTHanfozhWYVbLeJul
	 jRPY4hd6ILyF23rl3YhGTEySbGyPBRuC9EWwG/4VHiWzWfOy7SBON/f7fKFQV5FxKT
	 xxZ8uDT4Pnn+wy3ogjPsxOKI1VQdE3CKWOGp5++YXNtROLNO6VeYdR+dIRr4j6JbrC
	 Y9L68vxLyPM/XengwZZm0sT/PHsFwf2/s5MBPbG06WJql5CnjVxHEYYlaLHcjkreBP
	 a4lgigIPq5JYUMdmzDQ5kUM9HpFrQHfHLfXG7GBgiIAHN6EdvpzFNQJz6y6kj+WpzV
	 r5jtBAFGWY03A==
Message-ID: <sashiko-outbox-253922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] sched/numa: Cover hugetlb mappings with
 accessed-bit sampling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Mel Gorman" <mgorman@suse.de>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Valentin Schneider" <vschneid@redhat.com>, "Zi
 Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Kefeng
 Wang" <wangkefeng.wang@huawei.com>, linux-mm@kvack.org
In-Reply-To: <20261206-feat-numab-series-v1-2-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-2-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:41 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 922D714000B
X-Rspamd-Server: rspam03
X-Stat-Signature: t3xuc7br3soz1yczuxrspi695g43oy6a
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643643-459291
X-HE-Meta: U2FsdGVkX19qU3XkZgOVvxYqW8F5KhAc/Oc0zoyWuTIIwQl0BwSbz1GU9MTDpzwtRelp8GNiXQi7r+En2ULttV5TbDOfaCUTthqJ0/FYsmanv8+9ZiZPrKzIDIcCs+CN5eBdHhXlVdFuo5RwDKmVP7Tae7vn8vGK8VQs/j4Tw/L2XCRr7MxxC0HbIK/t3JdzKvnNpYBJFgGoxGMWgVeYSOvdmh+dj63TwY3W+0sUaEuqvOHDVyyEdt8UdjgKHSzKn2bA3RDDE3PldigmygyJrrtyvdGTsfS8phU2dremODhmvr8uTrsUHBJxXm/TEG8Mngn8PuYSuHVRmJ9Vu3e8sCsvGbExm/p0lNt7NGdE/y3Xqk1p+L8PL8cX9jhGxYCVcsq0Euq+pRpWF2pf0R+gDGYux6SYkW8l66CGTQKJdpV0CKug3fX7t1eYQczR2/RmjW4e7blcA6xn2EvXSemk2UJZbo2gc1Vw3dUyCkbkouNzRxxBBLKa7TNLySHuNUo+X5lisN1jNXt1FCn0ic+VLEGuJZKMvF845gWDIY0rV2aLwIYsPk/Lh1Yl5invHpJVtpdehTzzgZ4mXU0fdK3aPgVS9bcR22fsj74dh9Rdim7bc/v1M769XzVhg7qxS6X31I9Z6ijdEq8mbICD59Gh3bWBnUGNaHL1oCaBSN8Y/cVTLjYwf3kHQnyuusEfeixi+wiZbEY1MyBPcEdB/zE+6BTZrJi8ASyRo3IfepwscMI+tu/XmfqPKKrnrtM9s+/QqymPOuiR86Y4VWWN2XqvKpehbNHxY746197ZdpWhhwB5iJ8xrddQxEAgypFteQvV8otW4tCu1CnAJ/6QYYP+ZxIJGDOcqbRvCDoov14EdxN1LSAsSIiO95NyV3hAZw8O30h6Refw6P2CqHWTz0tTDwPSK0C2jnYl+U60CxfYpzw+DTh5AuI5VfYG92jgmSSHeXjs5l9oKsb9spff294
 XjpU5930
 kXSU7Av6Lq/+bo8q5/RwAMBSPDpCFAz22HWfEHJGJ2bS0MFe5XC/JMLOoMhbakX9VnBsGgn90feDqCDKdFWfC4f/tx7IhgtAFpAEMWuJ9CudTCuE7RpjGw3MULcjjsS8W5/Ag1J3qk5t7XB5uSrellCSbfIOjNfYktwBpih6iZW1D8NHUZRdn7/oSefLEdgz3h02kj2l1EhJCjkOkCoDMbKTcdOEumvnySN+u1LcUR7F4XUXYsEqC8NmKZ+zkXaaQiq0Rg/CUvnlxPmFx7mFgXSLosSsgnpmBPkKua6fHXkwdEBRWCLNi2mwhqTdpSUhgZNGSAq86JfzhV0+A2JiKlCUqHQe7ITNOH9VLCbrPSXW/aUkI+49g7KHeDryMTBdeJG/2q2/1tX9bJmNpKLrtW0dzqpm1tS3GOXdyOzddoMOp3oKiVd9J+ZLMyGujFCaxC1EbyNf5WGf67meg2NY6QXKenIIrI146h/bMfhimVkrXw1H0ojnh5wHmueUWqTMHmKDkB9ynEZny0a0u+s1+15+Keo/7LX9hbxneU1BV05IcCLCMItPTxMzFYG+BF4LFwrduaJFzmSdfITrlcNjiUQNLqNSrZs2y/7q/YqwXIIV28nIUknZrXXlpy9LsZrwrTKpdqLgzfY18qHWgKp0nd67Q7ayk9kH3Xu15+5WVVO7NB6LIdXoRNfHRGjxG6RXj7IXal7KoY0I+RCWJyfAWn+mqCLOt8psCIUJUU3SMPp18O5lezmjXETgpeiPreuGd6sc5QvfjSkRM1JWsF8zuOBniapekDx/qc/K0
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
- [High] mm: unsafe live hugetlb PTE clear-and-rewrite in
  numa_sample_hugetlb_entry()
- [High] sched/numa: unaligned hugetlb addr and sub-page rescanning in
  task_numa_work()
- [Medium] sched/numa: task_numa_work() bypasses vma_policy_mof() for
  hugetlb VMAs
--

commit b3902b9b6f9c37a09aafdc6ea201a0e4a111f602
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/numa: Cover hugetlb mappings with accessed-bit sampling

This commit enables accessed-bit sampling for hugetlb VMAs in
task_numa_work() by adding a .hugetlb_entry callback to numa_sample_ops
and treating hugetlb VMAs as sample-only ranges.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 14a4a15ac2747..eaf8b77ecb6ac 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4378,8 +4378,11 @@ static void task_numa_work(struct callback_head *w=
ork)
>  	}
> =20
>  	for (; vma; vma =3D vma_next(&vmi)) {
> -		if (!vma_migratable(vma) || !vma_policy_mof(vma) ||
> -			vma_is_hugetlb(vma) || !vma_is_mm_managed(vma)) {
> +		/* Hugetlb pages are not migrated but their accesses are sampled. */
> +		sample_only =3D node_pages && vma_is_hugetlb(vma);
> +		if (!sample_only &&
> +		    (!vma_migratable(vma) || !vma_policy_mof(vma) ||
> +		     vma_is_hugetlb(vma) || !vma_is_mm_managed(vma))) {
>  			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_UNSUITABLE);
>  			continue;
>  		}

[Severity: Medium]
Should !vma_policy_mof(vma) still be checked when sample_only is true?

Short-circuiting the whole condition on !sample_only skips the policy
check for hugetlb VMAs.  For an explicit MPOL_INTERLEAVE mapping, which
intentionally leaves MPOL_F_MOF clear, task_numa_work() still samples the
VMA and biases threads onto a single preferred node on ties.

[ ... ]

> @@ -4475,9 +4478,12 @@ static void task_numa_work(struct callback_head *w=
ork)
>  			start =3D max(start, vma->vm_start);
>  			end =3D ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);
>  			end =3D min(end, vma->vm_end);
> -			nr_pte_updates =3D change_prot_numa(vma, start, end);
> +			nr_pte_updates =3D 0;
>  			nr_sampled =3D 0;
> -			if (node_pages)
> +			if (!sample_only)
> +				nr_pte_updates =3D change_prot_numa(vma, start, end);
> +			if (sample_only || (node_pages &&
> +					    mm_flags_test(MMF_HAS_PINNED, mm)))
>  				nr_sampled =3D numa_sample_range(vma, start, end,
>  							       node_pages);

[Severity: High]
Can end land in the middle of a huge page larger than the scan chunk,
leaving numa_sample_hugetlb_entry() with an unaligned addr?

With the default 256 MiB scan size, a 1 GiB hugetlb page is split into
HPAGE_SIZE-aligned sub-chunks, and walk_hugetlb_range() passes the
unmasked addr to numa_sample_hugetlb_entry().  Ignoring hmask forwards
that unaligned addr to huge_ptep_get_and_clear() and set_huge_pte_at().

Several architectures require a hugepage-aligned addr: on PowerPC 8xx
SZ_8M, set_huge_pte_at() writes *pmdp and *(pmdp + 1) from
pmd_off(mm, addr), corrupting the next PMD out of bounds in the upper
half; RISC-V misses leading subpages and Alpha hits VM_WARN_ON_ONCE().

On all architectures, rescanning a 1 GiB page across sub-chunks contends
repeatedly on mm->page_table_lock and over-counts pages_per_huge_page(h)
when another thread touches the page between chunks.  Aligning the range
to huge_page_size(hstate_vma(vma)) and masking addr &=3D hmask fixes both.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index d11c38828ee87..fcdcf69f8e6c7 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -996,9 +996,39 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigne=
d long addr,
>  	return 0;
>  }
> =20
> +#ifdef CONFIG_HUGETLB_PAGE
> +static int numa_sample_hugetlb_entry(pte_t *pte, unsigned long hmask,
> +				     unsigned long addr, unsigned long end,
> +				     struct mm_walk *walk)
> +{
> +	struct hstate *h =3D hstate_vma(walk->vma);
> +	struct numa_sample_walk *sw =3D walk->private;
> +	unsigned long psize =3D huge_page_size(h);
> +	spinlock_t *ptl;
> +	pte_t entry;
> +	int nid;
> +
> +	ptl =3D huge_pte_lock(h, walk->mm, pte);
> +	entry =3D huge_ptep_get(walk->mm, addr, pte);
> +	if (pte_present(entry) && pte_young(entry)) {
> +		nid =3D folio_nid(pfn_folio(pte_pfn(entry)));
> +		entry =3D huge_ptep_get_and_clear(walk->mm, addr, pte, psize);
> +		set_huge_pte_at(walk->mm, addr, pte, pte_mkold(entry), psize);
> +		sw->node_pages[nid] +=3D pages_per_huge_page(h);
> +		sw->nr_young +=3D pages_per_huge_page(h);
> +	}
> +	spin_unlock(ptl);
> +
> +	return 0;
> +}

[Severity: High]
Is it safe to clear a live present hugetlb PTE with
huge_ptep_get_and_clear() and rewrite it with set_huge_pte_at()?

walk_hugetlb_range() only holds hugetlb_vma_lock_read(), so a concurrent
fault on another CPU can observe the transiently cleared PTE:

CPU0                              CPU1
numa_sample_hugetlb_entry()
  huge_pte_lock()
  huge_ptep_get_and_clear()
                                  hugetlb_fault()
                                    orig_pte =3D huge_ptep_get()
                                    huge_pte_none(orig_pte) -> true
                                    hugetlb_no_page()
                                      VM_FAULT_SIGBUS  <-- spurious fault
  set_huge_pte_at(..., mkold)
  spin_unlock(ptl)

Before acquiring huge_pte_lock(), hugetlb_no_page() can return
VM_FAULT_SIGBUS (when HPAGE_RESV_UNMAPPED is set) or VM_FAULT_OOM, or
allocate and zero a spare huge folio on private mappings.

On ARM64 and Alpha contiguous hugetlb mappings, huge_ptep_get_and_clear()
zeroes the entries without flushing the TLB, causing set_huge_pte_at() to
see !pte_valid() and skip clear_flush(), violating Break-Before-Make.

On LoongArch SMP, huge_ptep_get_and_clear() is non-atomic and races with
lockless tlb_huge_update_modify, silently losing dirty bits.

On RISC-V SvNAPOT, s390, and PowerPC Hash MMU, this sequence performs a
synchronous TLB or HPTE flush on every sampled huge page, contrary to
numa_sample_range()'s no-TLB-flush design.  Clearing the accessed bit in
place via an atomic huge_ptep_test_and_clear_young() helper would avoid
these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D2

