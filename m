Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F058606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbFh9aT3
Received: by kanga.kvack.org (Postfix)
	id E1AF96B05C0; Tue,  8 Dec 2026 21:27:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCB6E6B05C1; Tue,  8 Dec 2026 21:27:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBA696B05C2; Tue,  8 Dec 2026 21:27:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9A3756B05C0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:27:27 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0F505160298
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:27:22 +0000 (UTC)
X-FDA: 85522857924.29.4C45547
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 6411C1A000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:27:20 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZbFh9aT3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783240;
	b=Lfe/h8+wEdoxh7YJHqU7uQvQvtVNl6WRyf6VX6mprTsCuo1rvStVYMZeStJe8YUT67aAPs
	a33PIaOJQGlEeIOTvkjkVbmzX3/xsW3KCf/V7V8FBICH9SvCcPSXUnHxY8pLr6OqcJiopy
	vOgK0DaxQwOxhkQnANZOMSKkEN6MBw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783240;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IZib8c5PvF2QvDlZ89bJtLNMZxnPRPJw34TYnFERdq4=;
	b=8NfXqFWcIfwNX+v9i3FbHOH+az+c/AAgOIR14xCbsoJiVf/uTOOnBgRDn1We316J3xjusp
	A4cwpwlFxG3KmOTBOqsSamVM4xjMuHJa4GKkffR1Fa1ga6FtRXJ3uCk8mddI389IjZCvlD
	BhxEW/P6EDyVYyX/geXbaJ+WVQs5VIU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZbFh9aT3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE1ED61254;
	Wed,  9 Dec 2026 02:27:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E391F0092B;
	Wed,  9 Dec 2026 02:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783239;
	bh=IZib8c5PvF2QvDlZ89bJtLNMZxnPRPJw34TYnFERdq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbFh9aT3gcufk285uyDJqAyKJtxVUEO5V4sdP3YTiXhil9rmG00MDZV4dJOrZGQVb
	 7lJpJOKukIjN6r92nVq3PO5vJBviuk5Xmj6s1GPcwgSklh0oGJSRQ1wK/HLOh7lQFG
	 EcMNrBiyZUXzuqsYkau7xaL/QvgguvAAXlib+65u9aifnDVOeGkNyuTSf5k/Hg9kJ8
	 i8ISAdHLTjuzu0wERBSFVtZYwRdtGFUOQKyKL7ZNHt7Mn43uIcShX6zwsAIBeJoa1p
	 ec9dvHnJPPVAM5TUdiIGa+V9YXjwRKsCq4Xg6+JdDN4tVIuj1ugb3P0kZdVBnUdMUY
	 blB0bUZejnJeQ==
Message-ID: <sashiko-outbox-257885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>
Cc: "Luiz Capitulino" <luizcap@redhat.com>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261208133219.1559914-4-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-4-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:27:18 +0000
X-Stat-Signature: nyjptwiepap9oxd1gejykx7d5b8mhmre
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6411C1A000D
X-HE-Tag: 1796783240-423326
X-HE-Meta: U2FsdGVkX1+ijrSD0lMOZGIiOL95OrAnFJSJ0jppMb2WbAqTbYO5nAoAFA/gvKtN8SyIedvwC1m6BR61Tp3voufJQ/b33CQsQXkIzLDz9NUfhSXDrTwV3xk3NVz45Ha4D9Yq2Hff7D/k9rmgB9sBvBFFIpVUzDu+T7wO04gh96nT/WL5Jh8/2FtXZBioPkfk8XzKnnhN26MGs/1qE1jy7MFl6uz0Tvb3o9PaUHlJV3mQsvQGGukTRqZjgrMgSvfV6EO/wYQyEpa6dJnuhsgrREqokPzMonxxXa9BpddQDnmmsyuLA7ioxmlUROdWlfbf6/GvpC/6p+V57ZsGrH4TRJnotyVDlEXaTP3L2cgsNxlK9zn98j5Dju1IhkVQadrfEHsnsL6s0OXqnZvyfyrtCVpC4sz8uxMzlC/H6utVk/Pcq4hd597WW/G1IQtz1RdIVABDxfRmpDmSVboLnLKDu/R4bVNplMz093o47tEwXr4rmIcYk2M7ygx3Jp+wRBC0a9386GLPyDNl1XpjNyp3HMPBmSS4Z3iptYSIM3pX+qZ2N/3IERjLb2b4woDIcVIm0tAMxhhd9byjEAplJBTK0+DUSfW2fE+3mH1numqsZR5VRLVwCaqkmipOnjjbNtShXTJs89bg8geLHsmZi3j1YbVA3u9xxHjbBykIkaLV4NAEiBv0zkGfGsHIKoo8B9QY0YXhfJ06L3J4BggaUgcfqEB45GA+04gexFHM6mLOGFx6B1AY5hFm+nwFc75cEX15aVafsOtGmV7vRmtMUZeay9i7uGcqWdM4C0kXZSpD18DukkYK9OaP8tmsUJAefByoS1FaE+un7yLnql8hV7U/fCWgvRIt3+Dv9zjACSK9u7syJbadqffnOtWvTnobBWSZ5p1hEc5w9AjQY4LO6pH6+s2kt5VSzPEwoqd1qF4s6z7HH3tLcflSPzJDxbQPxksrpkBk6hfzJzhVLn6fYlk
 WOhXRUHI
 3EbYhM4qaw4bU2PGZQ0Bys4uKeZOK9ffIkMLtttUVeAkmUn03NrQZwhAYn+wdO1dI0YXF2vwFGKaNW2rzNA/P3WQtpXND6FtpbbSFZ7r8sajSiUbzcb4OFH6NMr7rUJv/qkJQHjuLfHzTOqOeT7trPaVE/0soGv32SzpXyUcBXq1zKx6xN/W8KFFGZ0cnddRefjLTjj4+e7XCHeW+jskQESFTTx+W0VcClgRdEFmy/z+OTYBUmlobadarq6l2JiJv3/KhIWGTxB2VLJBDMX3zeHZT8hoEl7oHvXwqGJ9SIC2Upy0+dqBycgxAeOSfV+IWrbjgB7LS1wITXHKxEpHPSxrjoQGbw1lQkLKd+G0wBUR8AZyoA/HXkPzQ3zkrfAxiq0UHxPGy3F5kDu/DSQ3rc6tlzWg+7CipIYcdDIBII1lAZFZdAn1bZShFVspiZ5ggKBy9SJp4gQoxgpJRUc9d9+mm4/SxO+PjtG+artzfYPem0GISJ2GXA1DP25iHP47b68YK7b5ke4uvT6HBcvQVWp0qx4nrnSPLjm6EDc5a/68v12g5/qBvhfpV5g4Y6wQbrsWXExpmOC/5W3JZpvt3pr4qfP9aqjeTdog9V6+EQxec5BRUnyFCJakum4yjDeWMJArzbp4VicJ8BmTbKLy79ksYtAOitlzrpEtSLgHiSkKysQxEwAByy84AxNCg0aJcrylV5sLEUFbaqhh770FPSrqAjVV8AAiYFksahQRIRQlC5O3tSkRxEum+wqaIqh8vj6rfohj0QzNclj1A/0ryNlsjcNT2bYgzBD51NnGuwzfOsGy3K98nGz9pHQ85g6GKw4Rl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] s390: vmemmap_populate() lacks pre-HVO support, corrupting 2GB
  bootmem pages
- [High] s390/mm: vmemmap_wrprotect_hvo() bypasses
  arch_vmemmap_replace_pte()
- [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
  paths
--

commit 6f1f6e7b3aad2eea76b41d6024c1d3f3266d832d
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

This commit implements arch_vmemmap_replace_pte() and
arch_vmemmap_replace_pmd() on s390 using ptep_replace_kernel() and
pmdp_replace_kernel(), and re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP.

> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
> index 7138d923d86f8..50969070609d5 100644
> --- a/arch/s390/Kconfig
> +++ b/arch/s390/Kconfig
> @@ -167,6 +167,7 @@ config S390
>  	select ARCH_WANT_IRQS_OFF_ACTIVATE_MM
>  	select ARCH_WANT_KERNEL_PMD_MKWRITE
>  	select ARCH_WANT_LD_ORPHAN_WARN
> +	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>  	select ARCH_WANTS_THP_SWAP
>  	select BUILDTIME_TABLE_SORT
>  	select CLONE_BACKWARDS2

[Severity: High]
Can enabling ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP corrupt 2GB bootmem
hugepage struct pages because s390's vmemmap_populate() does not support
section-based pre-HVO?

With 2GB bootmem hugepages and HVO enabled on an EDAT2 system,
hugetlb_bootmem_alloc() marks the 16 sections with
section_set_compound_order_range() before sparse_init().

s390's vmemmap_populate() -> modify_pmd_table() ignores
section_vmemmap_optimizable() and maps 32 unshared 1MB leaf PMDs instead
of 4KB PTEs pointing to vmemmap_shared_tail_page().

gather_bootmem_prealloc_node() still marks the folio optimized, so
prep_and_add_bootmem_folios() skips tail initialization and calls
vmemmap_wrprotect_hvo().  There, virt_to_kpte() -> pmd_deref() returns
the 1MB struct page frame address for a leaf PMD.

ptep_set_wrprotect() then interprets struct page bytes as PTEs,
corrupting struct page memory in-place and issuing IPTE on a data
address.

Tail struct pages beyond the first 64 also stay zeroed and
uninitialized, and sparse_metadata_init_nid() accounts only 1 boot
vmemmap page instead of 8192, leaking about 32MB if the folio is later
restored.

[Severity: High]
Does vmemmap_wrprotect_hvo() still violate s390 kernel page table update
rules even when vmemmap is mapped with 4KB PTEs?

For bootmem gigantic hugepages, __hugetlb_vmemmap_optimize_folios()
calls vmemmap_wrprotect_hvo(), which was not converted to
arch_vmemmap_replace_pte():

mm/sparse-vmemmap.c:vmemmap_wrprotect_hvo() {
    ...
	for (maddr =3D addr + headsize; maddr < end; maddr +=3D PAGE_SIZE) {
		pte =3D virt_to_kpte(maddr);
		ptep_set_wrprotect(&init_mm, maddr, pte);
	}
}

On s390, ptep_set_wrprotect() calls ptep_xchg_lazy() ->
ptep_flush_lazy().  On one CPU, it modifies active init_mm PTEs via
plain set_pte() stores and sets init_mm.context.flush_mm, which is never
flushed since flush_tlb_all() is a no-op, leaving stale writable TLBs.

On SMP, ptep_flush_lazy() calls ptep_ipte_global() before set_pte()
restores the entry, creating a transient invalid-PTE window where
concurrent CPUs accessing the vmemmap can fault.  Should
vmemmap_wrprotect_hvo() use arch_vmemmap_replace_pte() instead?

> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgta=
ble.h
> index a4ad6eb361d3b..bb833908890a5 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -2019,4 +2019,20 @@ extern pte_t *vmem_get_alloc_pte(unsigned long add=
r, bool alloc);
>  #define pmd_pgtable(pmd) \
>  	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
> =20
> +#define arch_vmemmap_replace_pte arch_vmemmap_replace_pte
> +static inline void arch_vmemmap_replace_pte(struct mm_struct *mm, unsign=
ed long addr,
> +					   pte_t *ptep, pte_t pte)
> +{
> +	ptep_replace_kernel(ptep, pte, addr);
> +}
> +
> +#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
> +static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, unsign=
ed long addr,
> +					   pmd_t *pmdp, pte_t *ptep)
> +{
> +	pmd_t pmd =3D __pmd(_SEGMENT_ENTRY | __pa(ptep));
> +
> +	pmdp_replace_kernel(pmdp, pmd, addr);
> +}
> +
>  #endif /* _S390_PAGE_H */

[Severity: Medium]
Do the generic HVO paths trigger redundant global kernel TLB flushes
after arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

On s390, pmdp_replace_kernel() and ptep_replace_kernel() already purge
stale TLB entries across all CPUs via crdte() or cspg().

On single-folio paths like hugetlb_vmemmap_optimize_folio(), neither
VMEMMAP_SPLIT_NO_TLB_FLUSH nor VMEMMAP_REMAP_NO_TLB_FLUSH is set, so
vmemmap_split_pmd() calls flush_tlb_kernel_range() under
init_mm.page_table_lock per PMD, and vmemmap_remap_range() calls it again.

Since flush_tlb_kernel_range() calls __tlb_flush_idte(init_mm.context.asce)
on s390, optimizing a single 2GB hugepage executes 32 redundant
full-kernel-ASCE global TLB purges while holding init_mm.page_table_lock,
plus another after the PTE loop.

Could the generic HVO hooks let architectures whose replacement helpers
already flush TLBs skip these flush_tlb_kernel_range() calls?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208133219.1559=
914-1-hca@linux.ibm.com?part=3D3

