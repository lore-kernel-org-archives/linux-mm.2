Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C45B606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C7nPgj7q
Received: by kanga.kvack.org (Postfix)
	id 125846B05B0; Tue,  8 Dec 2026 22:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AFB06B05B4; Tue,  8 Dec 2026 22:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBC546B05B5; Tue,  8 Dec 2026 22:53:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5232C6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:53:26 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C85B1402AE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:53:25 +0000 (UTC)
X-FDA: 85523074770.21.DCB00FC
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8CC85160008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:53:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=C7nPgj7q;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.126 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796788404;
	b=WMWBvU65y0bqYGOTOZrH/Pfx4OAHKT2eXXRJyPQRgynWVZfHWac6X++MlErlwGmhjYKKpa
	vIMga05q1kMQQxO4EljwOCw+zk8JVLuMs8YD2rrRSEzQhVzxTKLtuexvghgwIqodG4nAWE
	HeB/meEeoFFTluQOu2dLSZf+sRMPjeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796788404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ITwyQrdCYRlmy6em2hp44/uyy3npFbKsqJ1GXL5Np4Y=;
	b=rNxcXJqjN5lNOPruBxfGQ++EpQAfr5ja42velaySZhC+2tsa2fxPnDAnenuecegPGrQcGL
	RQwWzRNmwW18ehjloyGXregyTxPOnIF/Tl1cAuaoXxA7neT90KN6aWeY1yNu9Isz2HhGX9
	kbBzzo7geZ++fDSLpW7LUCnQ4G3cqm8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=C7nPgj7q;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.126 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cYwmS0t3wfyt/g65EPt9X+U+6+SbxrKK6LmKK4es2LE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796788401; v=1; x=1797393201;
 b=C7nPgj7qsYyyb6/kvRr6OwLSQ59NAKyYoz87OZDpGuwQlPs5kNT3ZZThc2xKJfapzrQQuaVM
 kWn5/XUmYcTfVE72Qi8tJHEKf6H2ZqPBnuzW3BTNqFpIFW6wdZGdxd2EcROiD8vg4i665dmZ3Z/
 A33bw+E/leaukUeGXJ6QfS5I=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d1540771c12ec1f5;
	Wed, 09 Dec 2026 03:53:21 +0000
X-Mizu-Trace-ID: d1540771c12ec1f5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-257885@kernel.org>
Date: Wed, 9 Dec 2026 11:53:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <FDFB8B59-A65B-43F4-872F-3E8958F0C5CF@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-4-hca@linux.ibm.com>
 <sashiko-outbox-257885@kernel.org>
To: sashiko-reviews@lists.linux.dev,
 Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Queue-Id: 8CC85160008
X-Stat-Signature: kj3mqr6uuhr4edrxra6bbg9pie4qtdes
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796788403-91389
X-HE-Meta: U2FsdGVkX1/TKVXXTczmH+1a21gZUSrh4BkWb051VMOtau7bEKNfRbF3yRRbKt8FztPN3UbJoLpL1bcPwWkGQTp7eb0ZvX2RcxgZBYqg64aLxEkcY/K689CWj5koY40YjwY1jrnD3DjDdT4KiihaVNviHuwVg9NylX/VWXaekT82D9RdI5B97v+fUsEo/C1Ei+m9F37Ej2V5w8eNafDYhlVlSUrL2ePyMZJWNFkZx6IZz2zBhHC7IxuV78F4j7iBs4X6AiCI89dC2EFqANIdfVBd+OEwalPmQPFERmr3SjKbnCvliIkG3S/c7p5H6aGntM6SK8t+UD6NRm0PDs6Q0wPJ2Jas4pD8bAfD0k6pkWSEBykka1s1Q327pPiK5OAmrxz4Kjp+qLsndIIuuDOdOlaDJhJj+BM0SXkh0nsHAgYbTxDEHlAtEI+OXXoDK8F9HAthXZuUZSBDkrrX8ZcG6vMwnAVOHQxP5iE60Z8YtDKSihFUGVBrSn+n2R0ddFVQQ+inHZbRrZBQKQaYm/rZn00EJaB+pBkw06KRb2zKZa7ETo49R5ov1Cd8WOKHyIHpYBi/ylSmYpCuqs3bDxhjANmpG75rGaHUFTLAV4Nu4jbdkMMOYROST+dE+FVq4RKiSZT6jiWzZxv9MMfvTfZVfjjo7Uz1Or0CxlZj8rguLuEa3hnPXlDRcjwYXrADeyoDzR2D9534WqalFn620Tfid078/Dd7uwWJHLjCK1prc7C8IcYwYApjcEYlExhpbeGZuYfdzUKHXd8U3jdN3vTjwkTnlJaKsMROEqJEQwvbZEBtEW9HvwPV7RxYlHKcqC2SR40m3YRKkjsvrDrcK2T3aAv9OcK11c0h6jRlarR/ww7kgz/0Qm9lMwqs1lSV1OkTHOKTGfPTi9+zhBqZDbERj/ahMDJ6fZOYJ1m8AMRS8hH34ELalR/gzdExhSEu+PrVlfvivOaV6XQH5waMINp
 /f56DVAe
 TSKC1HVBvRFutV//l1jcVqs2PqMZGNK7rkZhB71ATQ2aPysrIU0rvgvloA4fGnBgu4UNnAqljBlAhdYUF/ee1TWjouiJYlhKsO8xeMboHHXl81om1qrwU1QzzAGD5/yNH9sXmmUf9QmXIHYXyZZ2SdFLsB2nvJIJklZkSebZNmvHRRv2lXS1EJj/PIFZXXCx3LBSeFdxSCI19AUR+pjGBputNxl41L2W+VfN9eBJNMaPF4uLhoY+Zeea/IZ2JB5QF4thgQ83QGo0ymqPa3YqTITYmZRJ6w5dsXlCGwndUTyQ8WgrOabRxs/hEmuDFXPOJbxUFssV2JuREr/VkbJhluvWRMhwfMrowcK90RhPoPHDwDgixMqggMKD7Qplbp6nasO2xR4HKnXwHCNjo2tmBJbwvVkm6Xj3w7ttNUM7u1dSIv4AcZUc8hDU6PrhTOR7uDV5/q+lkAAG4qSgs6YapcuPD+FZM+MNCxzPt1Rvu8nazPiasTHfry1DBAICs+C6fkzDCZp30h80oVYEDY1F4s39l9+KBem4DSUkrrXU88Eite0vXYuuEowC+fUCDPOYot9LG07y7qV2+o37OrEsEX1cG0BSqbs2AdKINa2AQqvJnng1/X7qzv9TCDLMpEVS7pPoh3iBF68Ojlzl00wfBOE4bThJq4HTTEE+ZgLJ6kZ6NTnTxZhKs09UTDOm3Y64u2La4zD6K4gtlytwfRNcE/vPa7tq70tBdjgmxdCTFnYoN1EDYw/FM4t2/vd8li1Lt0ktD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] s390: vmemmap_populate() lacks pre-HVO support, corrupting =
2GB
>  bootmem pages
> - [High] s390/mm: vmemmap_wrprotect_hvo() bypasses
>  arch_vmemmap_replace_pte()
> - [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
>  paths
> --
>=20
> commit 6f1f6e7b3aad2eea76b41d6024c1d3f3266d832d
> Author: Heiko Carstens <hca@linux.ibm.com>
>=20
> s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>=20
> This commit implements arch_vmemmap_replace_pte() and
> arch_vmemmap_replace_pmd() on s390 using ptep_replace_kernel() and
> pmdp_replace_kernel(), and re-enables =
ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP.
>=20
>> diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
>> index 7138d923d86f8..50969070609d5 100644
>> --- a/arch/s390/Kconfig
>> +++ b/arch/s390/Kconfig
>> @@ -167,6 +167,7 @@ config S390
>> 	select ARCH_WANT_IRQS_OFF_ACTIVATE_MM
>> 	select ARCH_WANT_KERNEL_PMD_MKWRITE
>> 	select ARCH_WANT_LD_ORPHAN_WARN
>> + 	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>> 	select ARCH_WANTS_THP_SWAP
>> 	select BUILDTIME_TABLE_SORT
>> 	select CLONE_BACKWARDS2
>=20
> [Severity: High]
> Can enabling ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP corrupt 2GB bootmem
> hugepage struct pages because s390's vmemmap_populate() does not =
support
> section-based pre-HVO?

I'm not sure if s390 could use section-based vmemmap optimization =
infrastructure.
if not, we have two options to enable HVO.

  1) Use folio-based vmemmap optimization and disable HVO during vmemmap =
population.
     Please refer to:

     =
https://lore.kernel.org/all/20261201150801.2239894-7-jthoughton@google.com=
/
     =
https://patch.msgid.link/20261107043122.25650-4-songmuchun@bytedance.com

  2) Convert s390 to use generic vmemmap_populate_hugepages(). Please =
refer to:

     =
https://lore.kernel.org/all/20261205032627.4745-8-songmuchun@bytedance.com=
/

I'm more inclined toward the second option, if we can pull it off.

>=20
> With 2GB bootmem hugepages and HVO enabled on an EDAT2 system,
> hugetlb_bootmem_alloc() marks the 16 sections with
> section_set_compound_order_range() before sparse_init().
>=20
> s390's vmemmap_populate() -> modify_pmd_table() ignores
> section_vmemmap_optimizable() and maps 32 unshared 1MB leaf PMDs =
instead
> of 4KB PTEs pointing to vmemmap_shared_tail_page().
>=20
> gather_bootmem_prealloc_node() still marks the folio optimized, so
> prep_and_add_bootmem_folios() skips tail initialization and calls
> vmemmap_wrprotect_hvo().  There, virt_to_kpte() -> pmd_deref() returns
> the 1MB struct page frame address for a leaf PMD.
>=20
> ptep_set_wrprotect() then interprets struct page bytes as PTEs,
> corrupting struct page memory in-place and issuing IPTE on a data
> address.
>=20
> Tail struct pages beyond the first 64 also stay zeroed and
> uninitialized, and sparse_metadata_init_nid() accounts only 1 boot
> vmemmap page instead of 8192, leaking about 32MB if the folio is later
> restored.
>=20
> [Severity: High]
> Does vmemmap_wrprotect_hvo() still violate s390 kernel page table =
update
> rules even when vmemmap is mapped with 4KB PTEs?
>=20
> For bootmem gigantic hugepages, __hugetlb_vmemmap_optimize_folios()
> calls vmemmap_wrprotect_hvo(), which was not converted to

I deleted that function a while ago. It looks like you're not working =
off
the latest codebase.

> arch_vmemmap_replace_pte():
>=20
> mm/sparse-vmemmap.c:vmemmap_wrprotect_hvo() {
>    ...
> 	for (maddr =3D addr + headsize; maddr < end; maddr +=3D =
PAGE_SIZE) {
> 		pte =3D virt_to_kpte(maddr);
> 		ptep_set_wrprotect(&init_mm, maddr, pte);
> 	}
> }
>=20
> On s390, ptep_set_wrprotect() calls ptep_xchg_lazy() ->
> ptep_flush_lazy().  On one CPU, it modifies active init_mm PTEs via
> plain set_pte() stores and sets init_mm.context.flush_mm, which is =
never
> flushed since flush_tlb_all() is a no-op, leaving stale writable TLBs.
>=20
> On SMP, ptep_flush_lazy() calls ptep_ipte_global() before set_pte()
> restores the entry, creating a transient invalid-PTE window where
> concurrent CPUs accessing the vmemmap can fault.  Should
> vmemmap_wrprotect_hvo() use arch_vmemmap_replace_pte() instead?
>=20
>> diff --git a/arch/s390/include/asm/pgtable.h =
b/arch/s390/include/asm/pgtable.h
>> index a4ad6eb361d3b..bb833908890a5 100644
>> --- a/arch/s390/include/asm/pgtable.h
>> +++ b/arch/s390/include/asm/pgtable.h
>> @@ -2019,4 +2019,20 @@ extern pte_t *vmem_get_alloc_pte(unsigned long =
addr, bool alloc);
>> #define pmd_pgtable(pmd) \
>> ((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
>>=20
>> +#define arch_vmemmap_replace_pte arch_vmemmap_replace_pte
>> +static inline void arch_vmemmap_replace_pte(struct mm_struct *mm, =
unsigned long addr,
>> +					   pte_t *ptep, pte_t pte)
>> +{
>> + 	ptep_replace_kernel(ptep, pte, addr);
>> +}
>> +
>> +#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
>> +static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, =
unsigned long addr,
>> +					   pmd_t *pmdp, pte_t *ptep)
>> +{
>> + 	pmd_t pmd =3D __pmd(_SEGMENT_ENTRY | __pa(ptep));
>> +
>> + 	pmdp_replace_kernel(pmdp, pmd, addr);
>> +}
>> +
>> #endif /* _S390_PAGE_H */
>=20
> [Severity: Medium]
> Do the generic HVO paths trigger redundant global kernel TLB flushes
> after arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

I think we should run some performance tests. If the impact turns out to
be minor, I'd rather leave the code as is to keep it clean, unless =
there's
a significant performance hit.

Thanks.

>=20
> On s390, pmdp_replace_kernel() and ptep_replace_kernel() already purge
> stale TLB entries across all CPUs via crdte() or cspg().
>=20
> On single-folio paths like hugetlb_vmemmap_optimize_folio(), neither
> VMEMMAP_SPLIT_NO_TLB_FLUSH nor VMEMMAP_REMAP_NO_TLB_FLUSH is set, so
> vmemmap_split_pmd() calls flush_tlb_kernel_range() under
> init_mm.page_table_lock per PMD, and vmemmap_remap_range() calls it =
again.
>=20
> Since flush_tlb_kernel_range() calls =
__tlb_flush_idte(init_mm.context.asce)
> on s390, optimizing a single 2GB hugepage executes 32 redundant
> full-kernel-ASCE global TLB purges while holding =
init_mm.page_table_lock,
> plus another after the PTE loop.
>=20
> Could the generic HVO hooks let architectures whose replacement =
helpers
> already flush TLBs skip these flush_tlb_kernel_range() calls?
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261208133219.1559914-1-hca@linux.ibm.com?=
part=3D3


