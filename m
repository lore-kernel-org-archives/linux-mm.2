Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 648AF606A6A4
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkUl3Ib+
Received: by kanga.kvack.org (Postfix)
	id F14416B05B8; Thu, 17 Dec 2026 05:19:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4E616B05B9; Thu, 17 Dec 2026 05:19:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D15E46B05BA; Thu, 17 Dec 2026 05:19:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9A1E26B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:55 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1AEBAC01AE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:50 +0000 (UTC)
X-FDA: 85553078940.02.55A064B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 759CE180010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:48 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KkUl3Ib+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502788;
	b=b5Ip0QQq+ksnM2uRjF/RRR3kYOVNkgA+prdKNCNs4pRldyH4tY2oFHC/BjFGtFg1xVywvz
	2DuUI2qD4Z8G84DzEfxjmFQ1W3n2Ur+jkmTnZDjtOofV4dJJgWhmdYZeGykTqzEZpcd9vV
	bakjNOegvyyMlYG+nINDpSlAiJsGHas=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502788;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=onKP16IRQT4RURCBQ91QVMsynkXJMbkvHRsJDWdpzNs=;
	b=CfNFjQzoP3Qf5OVTvZB1evIoQsCxpY8OZVCXn6tEdm4xTEkvhXHJ8vqf4hInPaAZ8vDWiv
	j70UO5LIl2lKQODxJyYX5QdLOTRxTXQJTghC+ew5rh8gC9Cl9lXg04lAKzIFhmvI4t/0DD
	hrjFkM4onS9kNgxYWEF9MUdCCdxpVQI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KkUl3Ib+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1444060619;
	Thu, 17 Dec 2026 10:19:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2731F01564;
	Thu, 17 Dec 2026 10:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502787;
	bh=onKP16IRQT4RURCBQ91QVMsynkXJMbkvHRsJDWdpzNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KkUl3Ib+BL5Okn49KGzofr/CLZRwoRRFn1gXrUNutcl31+fcsrMLF9eDykubzML8+
	 cSM5IeIhPHVT1aQKuNcaMz03NhcYkWSA61iiub+zGtIGHqlrLV+i1P8hJPDqf1FC0u
	 Q2DMtnLpoRuYFlVMXxpaQW3YmCd3q4eEG0/UrYbtQ7nRkW9JAsWdqSy/1DAx7Hd//b
	 XHrcTuawRf+FqXacUYw1RE4lybzSeKXdCdfpJ8EGw9d0mp5WPtHhiikI9yf7IQFcHH
	 1ZujIxbUuGp8PFPBgtONklS14+dixiy5aDbBe4MV9Yc0s3VqNqg6ubz46OAa71sRUu
	 Iz0IWut5T0CtQ==
Message-ID: <sashiko-outbox-274979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/40] nitro_enclaves: Add NE_MEMORY_SHARED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <61d9b2fc154e50e3ca3637d067ff6276992fe9cd.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <61d9b2fc154e50e3ca3637d067ff6276992fe9cd.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:46 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fohw1hqtqe365qo1amc5kr3ei5kau756
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 759CE180010
X-HE-Tag: 1797502788-25778
X-HE-Meta: U2FsdGVkX19Z2ZR9PcNY23NjrxSvm3n64jZ6R4y6kqyFwrEkUSgFVFqufMX6uzFITA6RjP/9LQhVTc+AWxffSCIMGnUOb2leOMgFgxFLdUjD4ehdn0ViFu8jfXZNmaxtD/YsjKCpX73dqrlB1mwaYfvZABmnY8MtOXUd65vFxrZZx6w5ZWkjAGD6jkAkVahWUDIRB0QQw0Zwjzqt2MEvaxBMb1PnICtuZdsol3mQdV5Rwq1cvIOcn1xvwtvH/xn1PLOhUa9kMiNDdcsoCDpp0kf/ZhOQqKtkuVzgbVApBNdNGn5QGWwekblfNxmaaglxv9Zio5nVorL5Nfje9N4CFWhN/a7OqbBgW+UI6MpvH4QDgwb4gLO+0RT6sbZAyKueTXmHtJuTmaVMRhbXTF3sFJjzYky18qG1prQVeI6LyeJXiyxhZN2zrVDaFWD7a/NBdGSf6h7wcYlRJWNxUq+dPTXc00KuhKMnLpf2EG8avC640VMt1vZHhGbhhe45BvCTR79JdTn8BoxE3MvY3RjkpoQIdT4vbke/bxXzqVGQcfjkrqNdyeRIAwRiPgk1808ACarMfSwuy1TGnsvAQjJOTg5R1SgqM2HBMFKCbZcelsPQw6Slj1d9HnLEEmg9C4xYt1mEcan9Um5W8zwJ+laK94hGQb78CsBjMfDDjz5imB7NMAe1+Kk4k5UT2nVVIW6pMBOUaVC3C/D0guN7nyUmbrr75fLZVJRVWEvwIrvKIJakhDqXmU2V60QiB+aF3bRkmWQiUlDghUsibezyI5qPJ3vEkF9QWv7Quy+KgtzM2f/BDQZjeWXOCyG84w/OP/hTLgzEVyt/wuAEq71MempOMRfKCP5jZ7oWGNmGTrGDIIwaa7Utq/m6+gAM9FWGhb0rcINKm9AGz9jOZFngooD7xSRLJ4ZyblDANid2nh+McF2BmjoDxMgmllxHKK/u46yzfWmjLcOObALoi1pqte4
 bjI4EOvo
 YzEDUPuNI5hMpRUTaIVknXHJFtGLj9+TtXQiFhHqfoSMgty7xDqJn5WAiKj27oH8GgGn0eBRTCnjUOCcCu9BwWW4UFy+I6nnl8G+uV9RVNbpNx9/bLiZD4M1VUI27ycyyqItmbWIWixfKf2RlgF6jVYlvY73zG5RMEdJs94fjDBBX+BaFBKj/P2SbJqwK9XDfVjdxJcMeoP/LCV0t9G+gDVkDx1Gaz829XL/6hlngnYzfMtVyEeEWPl3zClIQ3d0NdWb+IAmPz0ckpDxLWY0M0iv5MHFG44aeZ8mz560bRKy/xqVAo77aVzhINebjGWD7yg8MXXOMCzhBbQm9ueoia7YHUUoIGwAR3xe9HHQvAtVvLXG5f7JDO+5C/ppLd75AJr52tGaf2M7z26xJTuq1Egx4BGTO370xGYx8ND6lfggG8g+ZGwiNcZhRloP3QpAI4swulVOc0gALXNkoV9QoIy2S/MBi+HYPSgjt+smTz4BGmmF0bvHoH/WcAKT9KXoXJ8D5UE2c1XSvuDVo0onW4bOkltb0mpWbU6UPSKWcoXjsujlb+1XuXFfSJJdZUzHYwdWPs7o+QRvJDn4TyZDZ8z3HqYGpiA35ej38l9aiMI8Pi59ZDKmaV4whr5S3jp0kianamHkMqNNt+EB49AkgfVRfKLJBfpayVSoeXpthNle1qVpCoaDvz+9fWoYlLANJOh8zAC2L3YBODttxVBG0suFhIAzegZkIDs7XKKyOqYiMQQ5gRibzxP0PYON7AATaDjkmfPWehsphrpyH4q0/1FoSEZnzXgi53tweu7Gtlg41r9tf7Yq9OcBWVHjJ3uwAt2Ph
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: 2 MiB CMA align breaks arm64 16K/64K PMD huge
  faults
- [Low] nitro_enclaves: unnecessary VMA_HUGEPAGE_BIT and outdated THP
  comment
- [Low] nitro_enclaves: PUD_ORDER huge faults defeated by 2 MiB VA and
  CMA align
--

commit d9adec8ef450690a93fe893b392b38b9475e36d3
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_MEMORY_SHARED

This commit adds the NE_MEMORY_SHARED flag to NE_ALLOC_MEMORY so
allocations can be mapped via mmap() with demand-faulted VM_PFNMAP
entries, including PMD and PUD huge faults.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 7ec6ce2d72f53..fa4ab67a8d10e 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -2912,6 +2916,82 @@ static int ne_walk_allocs(struct ne_contig_mem *me=
m, u64 off, u64 len,

[ ... ]

> + * An entry of @order needs that much of one run behind it, at a matching
> + * physical alignment. A run is a power-of-two multiple of 2 MiB aligned=
 to at
> + * least 2 MiB, so a PMD sized entry fits inside one whenever the addres=
s it
> + * lands at is aligned too, and anything that does not fit falls back to=
 the
> + * next order down.

[ ... ]

> +	pfn =3D page_to_pfn(alloc->page) + ((off - alloc->off) >> PAGE_SHIFT);
> +	if (!IS_ALIGNED(pfn, len >> PAGE_SHIFT))
> +		return VM_FAULT_FALLBACK;

[Severity: Medium]
Can PMD huge faults silently fall back to base PTEs on arm64 kernels
with 16K or 64K pages?

On arm64, PMD_SIZE is 32 MiB with 16K pages and 512 MiB with 64K pages,
not 2 MiB as the comment assumes.  ne_alloc_contig_node() always passes
2 MiB alignment to cma_alloc(), so runs do not reliably land on a
PMD_SIZE boundary.

When a run is misaligned, IS_ALIGNED(pfn, len >> PAGE_SHIFT) fails at
every PMD-aligned address and demotes the whole run to order-0 PTEs,
multiplying faults, PTE allocations, and TLB misses.  Aligning runs of
PMD_SIZE or larger to PMD_SIZE would avoid the fallback.

[ ... ]

> +	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D PUD_ORD=
ER)
> +		return vmf_insert_pfn_pud(vmf, pfn,
> +					  vmf->flags & FAULT_FLAG_WRITE);

[Severity: Low]
Can the PUD_ORDER path actually be used for normal mmap(NULL, ...)
mappings?

ne_contig_fops uses thp_get_unmapped_area(), which in mm/huge_memory.c
aligns the virtual address only to PMD_SIZE (2 MiB on x86_64), and
ne_alloc_contig_node() aligns CMA runs only to 2 MiB even for >=3D 1 GiB
chunks.

As a result, 1 GiB PUD faults almost always fail either the VMA bounds
check or the PFN alignment check and fall back to 2 MiB PMDs.

[ ... ]

> @@ -3048,6 +3128,69 @@ struct page *ne_alloc_contig(unsigned long nr_page=
s, int nid,

[ ... ]

> + * ne_contig_fault_order() populates the mapping as it is touched. The m=
apping
> + * asks for VM_HUGEPAGE because a fault on a VM_PFNMAP mapping without i=
t only
> + * reaches ->huge_fault where the transparent_hugepage policy is "always=
".

[ ... ]

> +	desc->vm_ops =3D &ne_contig_vm_ops;
> +	vma_desc_set_flags(desc, VMA_IO_BIT, VMA_PFNMAP_BIT, VMA_DONTEXPAND_BIT,
> +			   VMA_DONTDUMP_BIT, VMA_DONTCOPY_BIT, VMA_HUGEPAGE_BIT);

[Severity: Low]
Is VMA_HUGEPAGE_BIT needed here?

In mm/huge_memory.c, vma_file_bypass_thp_tuneables() already returns true
for VM_PFNMAP mappings with ->huge_fault, so huge faults run regardless
of the global transparent_hugepage policy.

Setting VMA_HUGEPAGE_BIT unconditionally advertises hg in smaps without
MADV_HUGEPAGE and causes vma_thp_disabled() to override
PR_THP_DISABLE_EXCEPT_ADVISED.  Dropping VMA_HUGEPAGE_BIT (or updating
the comment if that override is intended) would keep them consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D7

