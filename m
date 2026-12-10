Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A181606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY4CS/wr
Received: by kanga.kvack.org (Postfix)
	id 7E1B16B080D; Thu, 10 Dec 2026 07:36:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 792C56B080F; Thu, 10 Dec 2026 07:36:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D0B66B0810; Thu, 10 Dec 2026 07:36:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4FAB46B080D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:36:54 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DF3451A06AC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:36:53 +0000 (UTC)
X-FDA: 85528022706.29.884BD65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 28607A0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:36:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JY4CS/wr";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906212;
	b=K/fNePF5T5g+1WpEk0RCp4cNkWGPOHRBzEdjpJSPmMTiMLN0I9LtMGR98MTlX647Ob2Q4G
	GN+QcWN2xJxvmeae8UtW9QWtuTNX3jbRP5/kT3NPgcD2iI3OCURAnyPYIXY8ASJYoWWpAv
	YXCXILIeUAB8FyaWTd+BsF9zZjvMlDA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906212;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KQKCFgHt6j/n8hxTvBfh4+gfebmZJ6qV6ecxFk/gJ68=;
	b=oP6e+p3G35iLSJfiTJ63G8DSGGw+aiQGWBZR0I6Otnx2jZunTAtT1d+dvex8j81XUIaFK8
	TlQaZ/f2zbLgsgVTlfsqUO6cfP5lvW/ZrK6quyLED/glcgX7dGcoxbuc6Owmxl5wWuNmm4
	6+kj1WUBXyLn6NEXM1coBVMPflIB3Wc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JY4CS/wr";
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 574FC410D8;
	Thu, 10 Dec 2026 12:36:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6893B1F0092B;
	Thu, 10 Dec 2026 12:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906211;
	bh=KQKCFgHt6j/n8hxTvBfh4+gfebmZJ6qV6ecxFk/gJ68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JY4CS/wr6Oun0dxtJK5puj3pDE1A7zGsCk++6Ojk/iggFUOtVIdDhBRuvu5u9/Npd
	 y+Baymh/na2NegJe6xNxx+zNYmsnY86/eeyl4gCsBgNWzKgcDjvwV9uhzO20pwALgJ
	 kxCLejNI4RqzjhuFaOx58U0RzjsJHJWPx5CTHgjiog/oBpc2XJaEFjSRS0wyM94VfK
	 kCXWsd+mkFTueg92Gko5bhko3+9Hh34SEOz5ehbj8km/T+LWG3SnTxSCjXoVM5OL/p
	 UTx9d+aBcm2RBEVVgny7+Q9d09ypUVNbyV2Yx49sG8nhOkr+N/XVtMrbrsWfrFETTs
	 AQ6jVFQxoViLQ==
Message-ID: <sashiko-outbox-261060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] s390: Re-enable
 ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>
Cc: "Luiz Capitulino" <luizcap@redhat.com>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Arnd Bergmann" <arnd@arndb.de>, kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261210115613.2684136-8-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-8-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:36:50 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 28607A0012
X-Rspamd-Server: rspam03
X-Stat-Signature: 1wasp7sixj8w4yzhzeg6cw9ar61cu3d8
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796906211-454019
X-HE-Meta: U2FsdGVkX191lDTVpb9Gs3ZD4xyEjfYNI/IjJ+QVDX/yuVSNRh2fLwFogkAaYs4i4dkCvxs0WEkWI/KkpiGuOnU1k54HxbRiAxA1kLhnCnvgqxSTF7Phh35JeKWABQ3o0ErKx6TLfJJKFH7OILQCpMLjkvnkIPqtJXHOM4iAsnU0i25rdwpTxenFD1odjoYVEnRre7I0GYywPwBBYkbI5R7wV3FXQOHkSoyS/DojhRsbILfV6hXh72Gzc4IL/v+r1Q8cR1p1HvGT5Bz8KJM4C1hj3jEcwvU/psxOjwQOmE09M0YIEA05+dG2oPmKIfxGgWZtxuaPdScnZMbJnD7dSkRmpOTktD3G34ncHE5+GEzos543r2AlTwHKjRhAIHkNbny2Yd4fu4GJNcMOPExNMztPCw+L8wPYIOZhoNIDlZrscNil/SQvhCFX0WPPYZVIPF/SRz/C09JkMbvNgyysMx8+838iYf0JcpeHkTEtGmaecVbtI2vcmffBIp4p8KedS6mMSeKWyhPncr5bVKEBVf4JrzpLCiotuRn8xd5ZJ7ekrewgbmgQm3G0OYq3aJsVmZkwSrf0DTmkKNniQ5dOFnzyuO5GHGIuOGSUuXDEjtyCfkEQOn7BCrMbWfvZ5WjU+TlxYD0BTGGMEGDj+9+CPH8rX9K3hcOhBPzI6p07F7NsKjkKneHGQfS99sCBw/1j8yQu/j2chbKYybb4BBlqufs/yNsdmx4EL+YWZQ/j9m+pEKGgVfuR91oe3Cp7kCnEqACWUBgJb+k+lADqhBxQNLEzKCFBTmK9PetBuU4ZnynGbqBcyVnI6j3AC9Vkwqc6B3tBzIvDX1pXDyvmJeos7I/F+lce6K//HX+ECAfrx2Mx+/CHljzlPlLUSOp8fKG+eMkNIULooiLg3jWmonE7E9bOTLlO7j707JnLHUTWnpF2c5EWZ1MtYDTu8gCu5UtSUrZ6REMBuv9Uir2Bmkd
 4bNgdCQm
 zdYXWtvd3fcgvlksOZoN2miyrEfBztyaCy65Ii0V+dfneU+RIIfPNLTAcLV+Bc9c6bzsgfGPFDxLn3l2mMt4ekCp4VHOMXMb/CLb6zOiPNsHU7oDRZ2AGTrjE08qhcjWocu2OnFG1uuNnRJ6mza1GnLVtOlsSntLKKjB/iiYvHdtU8N/BwwiIKRafAT06c9j8hfj73QX3qmhqN2hNF1MGdiwF4CC0zoLYUPgtCLxxHT1MyIGbpG0LAVIOOgP7+6Ktbi+gs40F9yfIaraqopLNZNrzLPSxxWbwI3AwIamAOh/NJJHolgO7+rElkejHHvLeHJO9pTZLc4lTX9yIDjhfE+DJ2uBagbTgBzCSk1vrOLmiZu5tLWo60Afu9oEyo9DsjDn0ShtRCyt9vg4sIr8F3Phn7OLRyeNFaH7QShJELupa6QMC7AE0qZhZ6oZeQGyNvf+4dlLhmvQY1dQmp9KQTT61EWTKoeOMULCjGS+3EppKIFXSa5j3iAi80WSuuRdXHFThcezcaT7JImYfFtKmYIBUrrUoAhkNR28Qg/BbMDdNpgFR40S3HDNytRg49L8Ot8PTicVVOZzkw5kmMu+JRUchby1DVZeyEf9Nxj7BpDo/+Yw0evA7gcVGQSiyb98XAh63weqPVH4aFY/fQ0WmnW8SPO7aWnzg6Nir7AED+Jy/opngmVCD3eRpTtfCCaNrjuqqFWRXwAjWdSJMYPoFxEnJqHi2nkcr09fGK1hNs9DAqLC4m0IWVf7F46wTPw0PLX0Mu1hNzOxq/THDxSWVawPo8kv1/W6zCB6KtOVF9FmsuLNYtrj5x19DhHHUrUDHoz30
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
  after crdte/cspg
--

commit c91886297d70d1f258d3938885b0f8c74d74a0f5
Author: Heiko Carstens <hca@linux.ibm.com>

s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP

This commit re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP on s390 and
implements vmemmap_update_pte() and vmemmap_update_pmd() using
ptep_replace_kernel() and pmdp_replace_kernel().

> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgta=
ble.h
> index f7ebe667b9c62..e16be3c55a6a4 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -2059,4 +2059,18 @@ extern pte_t *vmem_get_alloc_pte(unsigned long add=
r, bool alloc);
>  #define pmd_pgtable(pmd) \
>  	((pgtable_t)__va(pmd_val(pmd) & -sizeof(pte_t)*PTRS_PER_PTE))
> =20
> +#define vmemmap_update_pte vmemmap_update_pte
> +static inline void vmemmap_update_pte(unsigned long addr, pte_t *ptep, p=
te_t pte)
> +{
> +	ptep_replace_kernel(ptep, pte, addr);
> +}
> +
> +#define vmemmap_update_pmd vmemmap_update_pmd
> +static inline void vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp, p=
te_t *ptep)
> +{
> +	pmd_t pmd =3D __pmd(_SEGMENT_ENTRY | __pa(ptep));
> +
> +	pmdp_replace_kernel(pmdp, pmd, addr);
> +}
> +
>  #endif /* _S390_PAGE_H */

[Severity: Medium]
Does this leave redundant flush_tlb_kernel_range() calls in generic HVO?

Both ptep_replace_kernel() and pmdp_replace_kernel() go through
pgt_replace(), which uses crdte() or cspg() to replace the entry and
synchronously purge stale TLB entries across all CPUs.  Generic HVO still
calls flush_tlb_kernel_range() afterwards in vmemmap_split_pmd() and
vmemmap_remap_range().

On s390, flush_tlb_kernel_range() ignores the range and flushes the entire
kernel address space TLB on all CPUs via __tlb_flush_kernel().  Every
single-folio hugetlb_vmemmap_optimize_folio() or
hugetlb_vmemmap_restore_folio() call hits this path because those callers
do not set VMEMMAP_DEFER_TLB_FLUSH.

When optimizing a 2GB gigantic hugepage whose 32MB vmemmap is still mapped
by 1MB PMDs, vmemmap_split_pmd() runs up to 32 redundant full-kernel TLB
flushes while holding init_mm.page_table_lock, followed by another at the
end of vmemmap_remap_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115613.2684=
136-1-hca@linux.ibm.com?part=3D7

