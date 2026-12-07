Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4DFD606A6BE
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJyGKS4A
Received: by kanga.kvack.org (Postfix)
	id DAC766B05B4; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D85F26B05B5; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C738C6B05B7; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A2C5B6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3EE931C43A2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:48 +0000 (UTC)
X-FDA: 85516994976.22.D1CBCA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 978E5120002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:46 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LJyGKS4A;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643646;
	b=l0QmK/t+YNy4TqLsgePMN8fbbty7xKrtaUFBpsMamMbFjuBM5tu6k6cQXhtZI0rhFVMfto
	AnwzbUNV1cpWFlwxMAIr7RXLbIEmVwaInho1qau86uk+mYSQpvVg3TdSmzG88s4xPlXrxs
	tDQPaKHfeE97B46OpRmhNUnkGay+ryY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643646;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GLR6gViosYwxZ57EmDqDKkKjOK8XWe/2W8FEfItczm8=;
	b=Ie5BpeyJ9yIjdM+5yRJ0cX0Il3p1z2wAI+Qh/a8z2oQHviFjeZhxkqIsM+VA1F21YJI6bH
	FKAOg+VF0UZo2Oe7IodQgJRevwzgZ+jshf3qZugwIKvh28HHxXn3XcG7M/xOsEBkALqGuK
	T8G31XV4Gu5P0Ioz6ZmZ0yANu0aiUlE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LJyGKS4A;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2D2D451FC;
	Mon,  7 Dec 2026 11:40:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EFB1F0093B;
	Mon,  7 Dec 2026 11:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643645;
	bh=GLR6gViosYwxZ57EmDqDKkKjOK8XWe/2W8FEfItczm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LJyGKS4Af/4OAzx4X7zJMZ8yaIemcn+xQ+kOowjwU2lg4ye4fwdJ/UBcLUwgogQux
	 u/BePHxttRaKfereqJ82j9F3HNJtQ9dhxh7e3ajk7I+WSlVXf2E51+35SegVWjGCGS
	 +w3pAUvOTlpHv6UMLyFCdD0U3FGoHcJPDWh8XDiPGEeto1rmW2lxQSI9pkGCnwN8GH
	 jF5ykpU+SJf/R4zgLLfTiewLWhvr0m4a42kFPw9lHJ6JmU/BeKGEyQZdRSj387fj+1
	 RNJ4e1sT8sU/hmTw2dYcZ3EFYq8U2lp0MqJ2mcOsvdv7R0vYvqfpj7ABeoL63OM51n
	 MUGjYKNntWDRQ==
Message-ID: <sashiko-outbox-253924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] mm/mempolicy: consult secondary MMUs when sampling
 accessed bits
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
In-Reply-To: <20261206-feat-numab-series-v1-4-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-4-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:44 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 978E5120002
X-Rspam-User:
X-Stat-Signature: 7i1gpkz1d5y6bp6617rmu9jkhy9phpqj
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643646-885768
X-HE-Meta: U2FsdGVkX1+f19z2I/GP3V82QV1UcAxtOTwetCiNgsc7e2BWsGaB73cS7o5CVXw0Sxzw8XtdtBfG7koIqtz8RYSVjUFqVzERLuLlej2ZBjdi3+PvNCZ7VLeapQ3i5lQAR6GZrJOkh5Et5ZYg3SpCoI/sfK56kMzS7BLPr8Iny1tfarxeddRyrmbD1NCJ/Utj/ZPpshZwhQ2lJyu/wcVjcAMgmRqqabfhh4JfO0a2emRwgBG9Df9E2o+ogZHSNeW7BagRilufmWVmnKQCqGClvsyo6f8+omo695EUqkKm3vQKwXJiQz3uq2Q5buPXb8bxPGw+ZU35Vxs8+L7nCc0cINTLNhVua5yFXKffrJa9bE+RFW0WqXi4dUk4hfDylMBMcXgAePWBL3oTx5lfcqNYOE1JZSKfWQkL6tGKZCiI/TcM3YzlsTsd3bc0DYhk/24hXoyn+zKvSfT79XzZqRxmQym7ucyyDCXLbiqSJtp/oXc4qs+1t43xX+QwRAqFUfl28q534Z8TQxYyqxbBLuYPd5PgSWUYrT52LJbJbjS5WOUQiKStuyeT+cut7tfnUkSaYM3LkWd7OgTQ4XoGkhXGKDw6op9fvytYYinAc9yUnd47Djc3xcAd299Fqehiv1ghXDI3huvWr/QIbBD4dzbR+LWI5uVgMTHSLEUQNRCy6rgTbr0oEmiDEq41RYHEzZFU4f3Z43MZjI4SFewlv7jveLreZ6AslvXy1Mr0ofWUZQ4Knnkyf0QbKWKCtwlP89odA7igO+JqIjF5s6xGSN93XtdjRPJLQdAY9jNr3fTYJw86WddJe4mNEzDK7MbxPMN+/QyzlT336Grj2jSUTHfvDSwXMbhGKwD5ezY5+AXaQa/D2CgDZbYRDzprWKUi3ygEQ1zQI9j/qyuNpM1yjS2GMRM/buBf1YoEWQSu+gsxdTUNkyEWMrBT3XeVie7ZOn6jKkXnRNRE3XQYKFiQhm7
 +Q0fGbdc
 WcrJCProQ1n5i25A0Jdjy0BEQu0+laLwG+A6d1bU7AJ7m80CG9AyZgjve/YTrqiO9nxh/2Y0Xdf2kMdFb5Dz4wPW2AETcz/BbUb4WbEYkYHGr3qN89XfuopOlcmMzste7/+auq8VU8sUDndYC8o7ng/XoDK6MENGN9yuLfOZmmeQdetSIMA5rsuQ20PmyyagT4NjGygAqRbKnAryG6svrY4tsu7VvGtb1Fh89RsM9yj4EQu/ftgqvSRayqD8of7iJjyJvGu+wEjePHDTOEX3IAxE7ZvmeY/jbzh3hi0hp/A3OHrWYSY3a9Fp7Q9HZkEQNf7LTNj8Ffn5kTjPzZ49HhJAUrHtEDaMMV1memCQcebqMzqTNsAW+8cWiZJk5USJvpXptEgb6sGyHfHxHbkfyqgJOBfpZcWowCXdY6LWaDRLhH/dh+TbyQVEieS4z2/+b8GehUx6MY9Yo01pKefeY0taWm6HrKYT9lP3DvzpT04XaPiigrkTKMZXFcFK0xxeE0eAB0QeQXdngl8Q2lVlGJvSza6kzD3UxCJBNAm15nZdpxJs3l92G4JNrS/PEhCuR0g7NV2re8oki6RR/uepG/veSMCIw9ZiH81kfDPIpkuZlcpr9lyOSzYDXSDeidG/ixd1RFkGjNFWFlB5JqOQgyF4qPLmDjcayd2iE6sxc0Em2pvB2r7BbuJGEUEdwLaJhHvneTv7/OKh4xHdnLY4dihVVFQmbPQu5cTjV8jA1K/s7QjjG58zbB9d6BPRLaKL/+6psQDTo7YTefpGK/T5/yRSMHJCDl4+2m/rR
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
- [High] mm/mempolicy: unconditional per-PTE mmu_notifier_test_young()
  under ptl
- [Medium] mm: sticky secondary MMU accessed bits in numa_sample_range()
- [Medium] mm: unconditional mmu_notifier_test_young() calls via bitwise
  OR
- [Medium] mm: overcounting gigantic hugetlb pages in
  numa_sample_hugetlb_entry()
--

commit 6e6deb0ebdd17d1ee5a43169b29c28708d2883aa
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

mm/mempolicy: consult secondary MMUs when sampling accessed bits

This patch queries secondary MMU accessed bits via
mmu_notifier_test_young() alongside primary page table accessed bits in
numa_sample_pmd_entry() and numa_sample_hugetlb_entry().

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index e69a4b38b136e..f4bb2a980072e 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -968,10 +969,13 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsign=
ed long addr,
> =20
>  		folio =3D pmd_present(pmdval) ?
>  			vm_normal_folio_pmd(vma, addr, pmdval) : NULL;
> -		if (numa_sample_folio(sw, folio) &&
> -		    pmdp_test_and_clear_young(vma, addr, pmd)) {
> -			sw->node_pages[folio_nid(folio)] +=3D HPAGE_PMD_NR;
> -			sw->nr_young +=3D HPAGE_PMD_NR;
> +		if (numa_sample_folio(sw, folio)) {
> +			young =3D pmdp_test_and_clear_young(vma, addr, pmd);
> +			young |=3D mmu_notifier_test_young(walk->mm, addr);
> +			if (young) {
> +				sw->node_pages[folio_nid(folio)] +=3D HPAGE_PMD_NR;
> +				sw->nr_young +=3D HPAGE_PMD_NR;
> +			}
>  		}

[Severity: Medium]
Should this short-circuit instead of using bitwise |=3D?

mmu_notifier_test_young() is read-only with no side effects, unlike
mmu_notifier_clear_young().  When the primary entry is already young,
calling it anyway under the page table lock pays for SRCU barriers in
__mmu_notifier_test_young(), notifier traversal, and on architectures
without CONFIG_KVM_MMU_LOCKLESS_AGING an exclusive KVM_MMU_LOCK()
acquisition, only to discard the result.

The same bitwise |=3D is used in the 4 KiB PTE loop below and in
numa_sample_hugetlb_entry().  Using "if (!young) young =3D ..." avoids
this redundant work.

[ ... ]

> @@ -991,7 +995,9 @@ static int numa_sample_pmd_entry(pmd_t *pmd, unsigned=
 long addr,
>  		if (!numa_sample_folio(sw, folio))
>  			continue;
> =20
> -		if (ptep_test_and_clear_young(vma, addr, pte)) {
> +		young =3D ptep_test_and_clear_young(vma, addr, pte);
> +		young |=3D mmu_notifier_test_young(walk->mm, addr);
> +		if (young) {
>  			sw->node_pages[folio_nid(folio)]++;
>  			sw->nr_young++;
>  		}

[Severity: High]
Can calling mmu_notifier_test_young() on every 4 KiB PTE under ptl cause
severe lock contention and scan stalls?

For DMA-pinned and DAX VMAs, change_prot_numa() yields nr_pte_updates =3D=3D
0, so task_numa_work() never decrements its pages budget and scans up to
2 GiB (524,288 4 KiB PTEs) under mmap_read_lock(mm).  This loop calls
mmu_notifier_test_young() up to 512 times per PMD while holding ptl.

On architectures without CONFIG_KVM_MMU_LOCKLESS_AGING (arm64, riscv,
powerpc, loongarch, mips), each call acquires exclusive KVM_MMU_LOCK()
in kvm_handle_hva_range(), stalling concurrent vCPU stage-2 faults;
arm64 pKVM also issues an EL2 hypercall per PTE.

Even for non-KVM processes using mmu_interval_notifier_insert() (RDMA
ODP, GPU HMM), mm_has_notifiers(mm) is true with no .test_young
callbacks, still incurring per-PTE SRCU barriers under ptl.

[ ... ]

> @@ -1011,17 +1017,26 @@ static int numa_sample_hugetlb_entry(pte_t *pte, =
unsigned long hmask,
>  	struct numa_sample_walk *sw =3D walk->private;
>  	unsigned long psize =3D huge_page_size(h);
>  	spinlock_t *ptl;
> +	bool young;
>  	pte_t entry;
>  	int nid;
> =20
>  	ptl =3D huge_pte_lock(h, walk->mm, pte);
>  	entry =3D huge_ptep_get(walk->mm, addr, pte);
> -	if (pte_present(entry) && pte_young(entry)) {
> +	if (pte_present(entry)) {
>  		nid =3D folio_nid(pfn_folio(pte_pfn(entry)));
> -		entry =3D huge_ptep_get_and_clear(walk->mm, addr, pte, psize);
> -		set_huge_pte_at(walk->mm, addr, pte, pte_mkold(entry), psize);
> -		sw->node_pages[nid] +=3D pages_per_huge_page(h);
> -		sw->nr_young +=3D pages_per_huge_page(h);
> +		young =3D pte_young(entry);
> +		if (young) {
> +			entry =3D huge_ptep_get_and_clear(walk->mm, addr, pte,
> +							psize);
> +			set_huge_pte_at(walk->mm, addr, pte, pte_mkold(entry),
> +					psize);
> +		}
> +		young |=3D mmu_notifier_test_young(walk->mm, addr);

[Severity: Medium]
Does querying secondary MMUs with mmu_notifier_test_young() leave
secondary accessed bits permanently sticky for hugetlb, DAX, and
unreclaimed pinned mappings?

KVM sets shadow_accessed_mask on first guest fault in make_spte(), and
kvm_mmu_notifier_test_young() never clears it.  Because hugetlb and DAX
pages are not on any LRU and MGLRU skips both in should_skip_vma(), host
reclaim never ages their secondary accessed bits.

Once a multi-node guest touches memory during boot or an earlier phase,
those cold pages stay young on every scan and can outweigh a smaller
active working set on another node in task_numa_fault(), while keeping
vma_set_access_pid_bit() set on idle VMAs.

> +		if (young) {
> +			sw->node_pages[nid] +=3D pages_per_huge_page(h);
> +			sw->nr_young +=3D pages_per_huge_page(h);
> +		}

[Severity: Medium]
Can gigantic hugetlb pages be overcounted here when accessed through a
secondary MMU?

task_numa_work() slices hugetlb VMAs into 256 MiB chunks by default, so
walk_hugetlb_range() calls numa_sample_hugetlb_entry() four times for a
1 GiB page.  Because mmu_notifier_test_young() leaves the secondary bit
set, all four chunks add pages_per_huge_page(h), counting 4 GiB.

This inflates node_pages[nid] relative to smaller pages and skews
task_numa_fault() weights, and interior chunks also contradict the new
kernel-doc comment stating only the first base page is queried.

Accounting (end - addr) >> PAGE_SHIFT instead of pages_per_huge_page(h)
would avoid the overcounting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D4

