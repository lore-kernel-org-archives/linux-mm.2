Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BA87606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUYrhwmH
Received: by kanga.kvack.org (Postfix)
	id B9AA76B05BC; Fri,  4 Dec 2026 02:23:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B71466B05BD; Fri,  4 Dec 2026 02:23:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A87246B05BE; Fri,  4 Dec 2026 02:23:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7D6E36B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:23:24 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10732A7A54
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:23:24 +0000 (UTC)
X-FDA: 85505459928.10.A70058D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6A480140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:23:22 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUYrhwmH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369002;
	b=T9JT1GcHMvrtz6bsKXSn5lcsMVISNkZJbEzz4SZ+ReZ/rCbHvegZRmlHxDO+JYAr882nDH
	VIg47BzAjoDZu9w3dBXtBxcHw8BiKLgRv7Kq3jSSgLFCPq0BJgDJAUaM+kNhcoZlOrs/lY
	R7Ihft7hlo18deGY1ADSrypSUd5ydhc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369002;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Pit1K1zvVy3SBe2GkVmFtoo/K/jtqR+cTttTuUuAC8=;
	b=QLztzTcs7vD8Fphiqiri4oC6RbBA6Ireq9VvYy+zOEBozracjwE3eo3z+3jNgdnMv+d60Z
	GlsdMwrSWJ64cGc8/tu7hHleoDho6excuO4adZwbdxfk35nkNciJE5nTUxL0QwGSFg8Xk0
	WdFVJE4lJZCguScBU78S+9vj6vEbaKw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUYrhwmH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D48E0621EC;
	Fri,  4 Dec 2026 07:23:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3901F000C2;
	Fri,  4 Dec 2026 07:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369001;
	bh=6Pit1K1zvVy3SBe2GkVmFtoo/K/jtqR+cTttTuUuAC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUYrhwmHz8vx1iafcg1UZFDGEXbo0SaT1VfqHBRmj8tvNBGIFobObeqTrIUX9dMhk
	 y9W9DHqaQySs78BBhbSnTG4TCfTLYLrWRtSm33LgT5TVU0T+0RD7OWUm6THxVleKoy
	 mPyES7IkHNiPHJsbYSphYt8t5eelgO2Y5FJTLm3MFFcsmdnyVTJKnYRJV5tJq3Y4gz
	 VD677+XGKxSjUTpQgycOwSX0vyY5gw1OnyIPfAY0ZqaQPBHieEGLRan8GLmBvmMrqI
	 dp9HUaYp44bsWCD9Bq6tR+HtS44mML1k+x/3U1OmamlWVMiaxpo1BZLHvLwbc0sXHV
	 GseD9Rg3SZa0w==
Message-ID: <sashiko-outbox-249307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/vmemmap-optimization: track optimization state
 in shared vmemmap pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261204065009.1392156-2-songmuchun@bytedance.com>
References: <20261204065009.1392156-1-songmuchun@bytedance.com>
 <20261204065009.1392156-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:23:20 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: hwzdioezbwzate5537s8ejbdnysrtij7
X-Rspamd-Queue-Id: 6A480140004
X-HE-Tag: 1796369002-834083
X-HE-Meta: U2FsdGVkX1/F8jYsZfbWnLPr99aM4ButrePSAMeGeTkWno1PNAaTbYWlx2yeAg8pTdRLxOtpkBXgsNmSad60+x0OmGMZk6IsKWILTlYOz5RXDo4a0gHr8YX0hntkt0jRg5u07QMCbBEaHPR5x2RZ9SdNIdnfUWby3PHtx7W2wKhpBzoCNoWZUabXJL9UWz5U0/hJnyDMT8hovUzwOn2xWaNijHPGr2Q1WukZhUrG5AF4bjblBBITeLoURBRzPWaOAyTDUQ8dDAH/idEkveVXvRiT2juC3SrmGEJ/mwpwWenICHDZnxn23V2Ciyu+Xo3k3w0Jp7BZn2WAHA2L7bTcjzdr/H6P2CN6XrjdfiZ5K0Ss7HYzTz+bFqLyZAbupLROI9qTOlAlCNBZSoTHYG8bED0mpUvPURR93lbMVbwlWC0vUg7XrCKLf6JxDH9cS3wD8wZA16eDN1RDGb2xcXQBK7qLsozf0SjSo3T9CONhJ6M81Cd5aXGLiKm/4+smOkPr82zVgs3v1Qg0DaS+5o9EOlfgseSxaLFsXBemmD5lOVbZR585KT8tuk5kf2fp7sEvXKRsXB3iIZ+B/niSj6ysEPUm+aoklcwJq0UlLiPkhCHNmYtzLXSpwf3fIHBPnrw1yLnXB6q3Q8cu07Y9cVkGIF95q337l5an7W7YrQRhW+3agpkQPQcUvsXwhd9o+SdKPR8Dfrrt9mTB9FsrbD9frUBsb24HSytSqHAvyrViQqvFNiqD207ihEvR380yMMpGitjCe6RL2lzE8f5M5umXqZWi2of5DfwNpA2h7Iz+2i3qC0YMOiRyuvcHhmcITthouCMabfrMFr51Itg4hTx6wMsamH9dCCTVqjh43UEeovG5x0jxfYJjc6K2W4oG4enIXWv8WkMDzMDAjRSqT8ddKTHoeWYJfbpg7f2Hoi+Cd/WZuOC9XaC2qok9kHSqhupsW25MmcWA9t45pemzjKp
 KL9kDO13
 IhOWQ7PKJGUG3fe7vKl4SKv32MXCW9SR0LtUCzPu8S8XVRCRDLLtshIbdpmCNAZKUWBOWpKpdUQGgu7PYg/NozU/fnhYqEN5W07o/QJJrgFYaS2alHWdn0eUgZTrJKpimtClCs5vRqiScvypEgp8RQ8a/vd8s92OwIlyWfHtPmDSdnTaLousCM2/7hfCj/H0Tt70+JIUYwXo5qtSDep2OlTLR0UF+npVyIZKaQDf5z0tr/vdskS/1V6aFu6rruojrDbBYYe0uMkdpLG8rBMT4tH6ySHqNJu2rxkgAmAM33bMRx4oOYZ060DzJGDNV0u0xvDzgPkMNrDISPlXBh1idUrrG9EsUkPPxwPQYl0nIlk9TAYb2ypym53271djCrevxHxEDac3/gC16543Mnx0OOMR9wB0xTcUiU93esDRZvphptzSIxq4UsRiSvbXPxbLTencpWmI3vyN75DmIxMo3gk11AwLKakUKmDq8li67l2MUBwhgzlqVHZjRIJCskG4iDQWlOiP2yRcZ08KWqm157NfOfBD7GfAco57GBvObhpEML70kfEAVJlsUWHMEODd9ZZbI/PkZOsAiSOqdr0bEMKkIxmhLiEWm4Cs7sil1UHX1dTrf/WNPxijFgDL/Juj4sgMYPl6dfQRnGe72BbZCppNGUdMfsyjFecM8N+IfwOzoBC9rI34dYivzi74twdOGtu+ZmBh2lX6cAWDqWmKyXFhMonnb1h2NTqs9lQOQFNeQeDxUMRSFruDmSYhvF18ZzVlTFjpQIS4LJB0MpDYgBvy158JhiXTtsgjAbfDMCIKdeEr/CqDPM2pqOWx06Yf5ZvfQzTv7w8fKKdAkSiWya+I4pu/bgftvptNVz4v57nEmpYjSHuo/3ocPokCOH8j453Bk3HZL4u7X1LQ=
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
- [High] mm: circular linux/mm.h include in vmemmap-optimization.h
  breaks LoongArch
- [Medium] mm: PG_vmemmap_optimized aliases PG_owner_2 causing THP false
  positives
- [Low] mm: vmemmap_optimize_folio() Return doc ignores
  VMEMMAP_DEFER_TLB_FLUSH
--

commit 57d69b737693aaf19d5ab0727dc8fe02907fcd34
Author: Muchun Song <muchun.song@linux.dev>

mm/vmemmap-optimization: track optimization state in shared vmemmap pages

This commit records the vmemmap optimization state in PG_owner_2 on the
first struct page of each shared vmemmap backing page and adds
folio_vmemmap_optimized() to query it.

> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 2b8582838a4e2..f284364bc845c 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -147,6 +147,9 @@ enum pageflags {
>  	 */
>  	PG_mappedtodisk =3D PG_owner_2,
> =20
> +	/* Set on the first struct page in a shared vmemmap backing page. */
> +	PG_vmemmap_optimized =3D PG_owner_2,
> +

[Severity: Medium]
Can aliasing PG_vmemmap_optimized to PG_owner_2 cause
folio_vmemmap_optimized() to return false positives on anonymous THPs?

PG_anon_exclusive also aliases PG_owner_2 and is set per tail page on
PTE-mapped exclusive anonymous THPs (after __split_huge_pmd_locked() ->
__folio_add_anon_rmap()).  Because those folios satisfy
vmemmap_optimizable_order(), folio_vmemmap_optimized() returns true.

Since MAP_PRIVATE HugeTLB folios are also anonymous, picking a flag never
set on tail pages beyond the first would avoid the collision.

[ ... ]

> diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap=
-optimization.h
> index 0ae8a96a08740..8277edbb03157 100644
> --- a/include/linux/vmemmap-optimization.h
> +++ b/include/linux/vmemmap-optimization.h
> @@ -11,8 +11,8 @@
> =20
>  #include <linux/align.h>
>  #include <linux/log2.h>
> +#include <linux/mm.h>
>  #include <linux/mmdebug.h>
> -#include <linux/mmzone.h>

[ ... ]

> @@ -115,4 +115,14 @@ static inline bool vmemmap_optimizable_pfn(unsigned =
long pfn, unsigned int order
> =20
>  	return (pfn & (nr_pages - 1)) >=3D VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
>  }
> +
> +static inline bool folio_vmemmap_optimized(const struct folio *folio)
> +{
> +	const struct page *page =3D folio_page(folio, VMEMMAP_OPTIMIZATION_NR_S=
TRUCT_PAGES);
> +
> +	if (!vmemmap_optimizable_order(folio_order(folio)))
> +		return false;
> +
> +	return PageVmemmapOptimized(page);
> +}
>  #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */

[Severity: High]
Does including linux/mm.h here create a circular include that breaks
LoongArch builds?

On LoongArch, arch/loongarch/include/asm/pgtable.h unconditionally
includes linux/vmemmap-optimization.h, creating the cycle:

  linux/mm.h -> linux/pgtable.h -> asm/pgtable.h
    -> linux/vmemmap-optimization.h -> linux/mm.h

When a LoongArch C file includes linux/mm.h first, the nested include is
skipped before folio_order() is defined, so folio_vmemmap_optimized()
fails to compile.  Including linux/pgtable.h first similarly parses
linux/mm.h before the rest of pgtable.h is defined.

> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 336b1405cd6a3..34d44ad1228aa 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c

[ ... ]

> @@ -331,7 +332,8 @@ static int vmemmap_pteify_folio(const struct folio *f=
olio, unsigned long flags)
>   * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is de=
ferred,
>   * the lock must remain held until the final TLB flush.
>   *
> - * Return: %0 on success, negative error code otherwise.
> + * Return: %0 on success, with folio_vmemmap_optimized(@folio) returning=
 true,
> + * or a negative error code otherwise.
>   */
>  static int vmemmap_optimize_folio(const struct folio *folio,
>  		struct list_head *vmemmap_pages, unsigned long flags)

[Severity: Low]
Is this return guarantee accurate when VMEMMAP_DEFER_TLB_FLUSH is set?

vmemmap_optimize_pte() accesses the old vmemmap mapping before
set_pte_at(), warming the local TLB with the unoptimized page.  Since
vmemmap_remap_range() skips the TLB flush under VMEMMAP_DEFER_TLB_FLUSH,
folio_vmemmap_optimized() can return false until the caller flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204065009.1392=
156-1-songmuchun@bytedance.com?part=3D1

