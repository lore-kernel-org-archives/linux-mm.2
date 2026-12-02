Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6529F606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRD0bEpo
Received: by kanga.kvack.org (Postfix)
	id 73E166B0609; Tue,  1 Dec 2026 21:34:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EEE26B060C; Tue,  1 Dec 2026 21:34:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B67E6B060F; Tue,  1 Dec 2026 21:34:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 215FE6B0609
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:34:55 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 159A5160159
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:54 +0000 (UTC)
X-FDA: 85497475308.22.0F83288
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7BBE64000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:52 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRD0bEpo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178892;
	b=fTpOPmK0x0mXjN07mK2UrJ5CjkeI7oa9ttOz4zmsGQucON9rMNGoVK1V202bcMCDQGaF/6
	OkJ9FhVykDWBW2Ops3Ub03rD5mK/7hE121PyMIdljumUBcBWwGJzNvIOYK9KglRd8DCagL
	VjeN40xGTiEMVc5PHuATaGcVELz14XA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178892;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jMtR4nJDJF9hNoSdkqMVEJyMvpDE3h6zp4rsRKLPXs0=;
	b=qMsAd23Yum85Z6UyhfEI67mZYy0vLEbpqwHLEeWXmm6otOYuuwn02vJzllz2NPBAxmfBQv
	3/EVYnUuIuFVT/q1sWp5xeO8KT+7xN1X58U4ms9/bAvydl17jV0ZEeXaj7Ef2QpgAJUCTz
	zfrisK61Z6Fj3VcdvfWUE00ymVeMa40=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRD0bEpo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B37C61AE5;
	Wed,  2 Dec 2026 02:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E791F00919;
	Wed,  2 Dec 2026 02:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178891;
	bh=jMtR4nJDJF9hNoSdkqMVEJyMvpDE3h6zp4rsRKLPXs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRD0bEpo8GwuTYmxn1ow1mJbLpcq2Uyx8Au02XTkNdd273kZbP/q86u9rPWyhD2JT
	 3dtcMMIIqt+zeMGOJ75bFRJFMHhyaVCOLeh54ga4CzBZBZPuWokzKqnZWK0wguFgVh
	 Q816o74T3YlSbtM2IWlP/dDMdPa68w8f3gqLaMjSXO6y0vOtllkcr+p5Z0GLPi/Dka
	 uAAlaCpN0MNKqPKaIYSkQFYfkl+/1QTLmpbUQyyWdccwYnqk5Ou4M5LKBzd9I+AqI2
	 3DyRoHuwAdHKqK9blnZDHPbhpCWJeNrIzgHwJ3PTXkRsRunc/M4Xg8u+WxkqC4bndT
	 CsrnliEcUTkYQ==
Message-ID: <sashiko-outbox-244690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 30/43] arm64: Support runtime folding of the pmd
 level
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Nick
 Piggin" <npiggin@gmail.com>, "Peter Zijlstra" <peterz@infradead.org>, "Marc
 Zyngier" <maz@kernel.org>, "Oliver Upton" <oupton@kernel.org>, "Fuad Tabba" <fuad.tabba@linux.dev>, "Joey
 Gouly" <joey.gouly@arm.com>, "Steffen Eiden" <seiden@linux.ibm.com>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Zenghui Yu" <yuzenghui@huawei.com>, linux-mm@kvack.org, kvmarm@lists.linux.dev
In-Reply-To: <20261201015240.1017259-31-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-31-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:50 +0000
X-Stat-Signature: m99pxned87o8uwqngh5q195b93r35h9d
X-Rspamd-Queue-Id: 7BBE64000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796178892-944252
X-HE-Meta: U2FsdGVkX1/5DVet+wGaquN+vMXnDVu7QuiMsN1OdJ9UCbXiZ78BkUKI/69i20ZJqFf75lyvAWiFDdR6iFSNVdGPR+iFm9eN/fBkkDoGOrxVCxUgmNfXOAEPRjaG3rkMxG8DMteARYXpQucUdp4TXL5n6osbv/qXwQO+OiSQcvNflev0gWTtAQARY5h0D00PdU2DgBZlVTYnYI5aWCk7g+/rmdssER/OkcQjk4mbmrH90k37iu9MAxXIGiAxStqrknhCzidDlO/3VqmRahA0y68dXe/F0xsDkAu8hzPws8U1ALavwvBFaTWFW+s+U2PeUdD/R8KlVlNF5PQu0XDazSuLN0Zf9YtOVpXfj7RFuNsnF6S6uv7UdpzVOgdFoQVpDkRCXDevFmF+d2eTbq63XLsvYvh46IqgVUvRCXcQpobCgBC43DavOuZNGVRGd1Jp40f4IOnzYDmwIy6qTxizBSNiYDOfokITYeHaIl2YzSIWrZV+6jygf/wQL5OSVM38qMbMQaTSUfF8GX5AM3F4oRUB414yBHK7GDOuDXhV6Pn5811NAHovn3U034tXsgQ4QMkATgEKuXSkrcS0ZmYZUqtAdD0nm4d7SwOWqLPcOIeA2wA5flhpOfQBnyAuo3tlXin7liTYkCHHBnOyy8PlzNhom0eG4+hxMWK6aBRmyoge8wZ8CocfbSq0WskNJnBXN97psjDJf7XYV2K5T4c7PBSuLnDZ9HWXv6VyuRN9kGqmYikkE3kpUioPGbiBylLrGd2aZAd1ngZ9OQX1CYlBQYxEbDtWu+geI0j3+TnboT7stulS3ZBtxWNTfumxBNoD849NL47PaAmBvBES40UE4iOF31UHlKLaRYduiIfE10LgEqkuNDg01v058q4Q1d3IrB1W0+nxRYlEpES9bwlIT4GUfKl4+0b4Sx7YbOEqe1ROPRpdxICs7md7OEZQW4eyfBdEHJF4rSANAayI0nF
 QTqvRVMy
 elTKO8bh9bPnzRYgXbVa7xFlaY2ZgprgftE2AdrwEn1p3z50yTlLJUpY9Uf7sVqWI61cNgiqAzUasXerhbdmTNCgZ31quc8hHy/4dgls54mc9W/T1CftFF6K2s6JmH17urPFOJYG5nsMEzfHxUl5KiAEbmsfSEe8XBnLSZolzHRy3CV+w7Eu/YrbP6fVlhDu3fwidDObfd6/cuhYju1n2crp3uo6amFaVUrAr9yT54HCk0XlhMJDYb7qlao5ZC+WpBft30nR780jze5K4Nt/ds+kfMjO+YvW7QAOEKuUaO1LIT9zZYsvvRzXgJz1GH1WVt7xlPlRSqVgfUHsBKKxqXy9CNNdLtDz/SKd6mM+6OFzzOzmjHr8TLa7cHMI2+gsXKEZ+QhCIpP+2sKpBXhiiJ4zoLVe7W6Mo9OwE7C1fSq01H4sO4V2g4DowzqXFs+7EGNhACnA3qdwS+LH+BjDs2+upr5S7aGrbnhRa5N4ovoOf7XlEjoRjSYKLEuGtw3IZ+GDHQvER5MRDY1maxPBozsrRmUbgvKZDghQfGORRvRRFdwmZ4vaifaVzj8YuqjRxapjqThWbThjtQzcqdkY0nxDbU1CYPDgPhG/edomyK3lnoKTney4Z0khKkVVygM65f8PEh6m4iVs4SBNQ4Ne9+okQz+Lcam+SeTOEM1Bm1Bk/42uqhiBQeYVOutRtr045BAGVIaRyhM7i1O22TeOtFYcFUkVPWtRybYAbpWjSP/W44zvqJh9zWDzRFFwMVms7os+Ds9Dgqs+tZR7CYZKNLW8mfzUKdQrr0L7VI2eA+noVLiGJUlc4YfOT5/HYPQ2rMOmt0DwuXOHOAFCDI8pQhGY+cFUDaG4CnLJiKiMdx+Y3NcsnUnX57HB32Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: mm: pud_bad() always returns false on 64K-page 3-level
  page tables
- [Low] arm64: mm: pmd_free() and __pmd_free_tlb() call virt_to_ptdesc()
  when folded
--

commit 9faa9f281977facf401ec8fc439354baf39f91d3
Author: Ryan Roberts <ryan.roberts@arm.com>

arm64: Support runtime folding of the pmd level

This commit adds pgtable_l3_enabled() and updates the page table manipulati=
on
helpers, KVM stage-2 VMA size resolution, hugetlb, fixmap, KPTI, and ptdump
to support runtime folding of the PMD level.

> diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pg=
alloc.h
> index 1b4509d3382c6..c79c7f43234b9 100644
> --- a/arch/arm64/include/asm/pgalloc.h
> +++ b/arch/arm64/include/asm/pgalloc.h
[ ... ]
> @@ -33,6 +35,17 @@ static inline void pud_populate(struct mm_struct *mm, =
pud_t *pudp, pmd_t *pmdp)
>  	pudval |=3D (mm =3D=3D &init_mm) ? PUD_TABLE_UXN : PUD_TABLE_PXN;
>  	__pud_populate(pudp, __pa(pmdp), pudval);
>  }
> +
> +static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
> +{
> +	struct ptdesc *ptdesc =3D virt_to_ptdesc(pmd);
> +
> +	if (!pgtable_l3_enabled())
> +		return;
> +
> +	BUG_ON((unsigned long)pmd & (PAGE_SIZE-1));
> +	pagetable_dtor_free(ptdesc);
> +}

[Severity: Low]
Should virt_to_ptdesc() be evaluated after checking pgtable_l3_enabled() he=
re
and in __pmd_free_tlb()?

When the PMD level is folded at runtime and CONFIG_DEBUG_VIRTUAL is enabled,
calling virt_to_ptdesc() before the early return runs __virt_to_phys(), whi=
ch
triggers a warning if pmd is a folded pointer into swapper_pg_dir in the
kernel image (such as via kasan_remove_zero_shadow() -> kasan_free_pmd()).

> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index a474c9fb485ad..c625fe7f84526 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -760,12 +760,14 @@ static inline int pmd_trans_huge(pmd_t pmd)
>  }
>  #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
> =20
> -#if defined(CONFIG_ARM64_64K_PAGES) || CONFIG_PGTABLE_LEVELS < 3
> -static inline bool pud_table(pud_t pud) { return true; }
> -#else
> -#define pud_table(pud)		((pud_val(pud) & PUD_TYPE_MASK) =3D=3D \
> -				 PUD_TYPE_TABLE)
> -#endif
> +static inline bool pgtable_l3_enabled(void);
> +
> +static inline bool pud_table(pud_t pud)
> +{
> +	if (PAGE_SIZE =3D=3D SZ_64K || !pgtable_l3_enabled())
> +		return true;
> +	return (pud_val(pud) & PUD_TYPE_MASK) =3D=3D PUD_TYPE_TABLE;
> +}
[ ... ]
> @@ -824,22 +824,29 @@ static inline unsigned long pmd_page_vaddr(pmd_t pm=
d)
> =20
>  #if CONFIG_PGTABLE_LEVELS > 2
> =20
> -#define pud_none(pud)		(!pud_val(pud))
> -#define pud_bad(pud)		((pud_val(pud) & PUD_TYPE_MASK) !=3D \
> -				 PUD_TYPE_TABLE)
> -#define pud_present(pud)	pte_present(pud_pte(pud))
> -#ifndef __PAGETABLE_PMD_FOLDED
> +static __always_inline bool pgtable_l3_enabled(void)
> +{
> +	return true;
> +}
> +
> +static inline bool mm_pmd_folded(const struct mm_struct *mm)
> +{
> +	return !pgtable_l3_enabled();
> +}
> +#define mm_pmd_folded  mm_pmd_folded
> +
> +#define pud_none(pud)		(pgtable_l3_enabled() && !pud_val(pud))
> +#define pud_bad(pud)		(pgtable_l3_enabled() && !pud_table(pud))

[Severity: Medium]
Does redefining pud_bad() in terms of !pud_table() cause pud_bad() to always
return false on 64K-page 3-level page tables?

Because pud_table() unconditionally returns true when PAGE_SIZE =3D=3D SZ_6=
4K,
this reverts commit bfb1d2b9021c ("arm64/mm: Check PUD_TYPE_TABLE in
pud_bad()"), preventing bad-PUD detection when 3 levels are active with 64K
pages and triggering WARN_ON(!pud_bad(pud_mkhuge(pud))) in pud_basic_tests()
under CONFIG_DEBUG_VM_PGTABLE.  Checking (pud_val(pud) & PUD_TYPE_MASK) !=3D
PUD_TYPE_TABLE directly when pgtable_l3_enabled() is true, matching p4d_bad=
()
and pgd_bad(), would preserve the check on 64K pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201015240.1017=
259-1-ericcurtin17@gmail.com?part=3D30

