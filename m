Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85D4C606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCEhn2gz
Received: by kanga.kvack.org (Postfix)
	id 8E9516B05B2; Sat, 12 Dec 2026 02:21:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89A4E6B05B3; Sat, 12 Dec 2026 02:21:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B03A6B05B4; Sat, 12 Dec 2026 02:21:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 449AF6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:21:37 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A5CBE1C459A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:36 +0000 (UTC)
X-FDA: 85534485792.17.E39E04E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id EBFF880012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:34 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DCEhn2gz;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797060095;
	b=wh5mZGwPpK3K62mipmqs0vDGzVSAokNvECiM2L+PjqCMWtfmBmbR9Rac5S9+fCcteP9CCL
	TAPhWJg7NcPhdgm7DAEsxG+C6c4OWubR6idr28+aZMrKbHRNN0/I4R7bFZ3LsmAOvSMErw
	+lg64jdlPAq+scoGBDellbFttQ9Os4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797060095;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y7h26SZcuDKj5q/UXqO3q3vVdexKZz9Ad+qwSng0sdw=;
	b=L/p83p0a4lKofPMUVgE9oN6emfe1ZSwkVxzSoKzzJ49c+9BdFBwcrVtKvittTciP1qF7US
	eCBvC2p6QyFgPA3YqBZdWNTtSYuGrZ5LLv7M6n/Q7EVfodYTjnCl4bD1yLDYl2RrS0Fcwv
	7Mi41BkPlgtqP8J5vKl6HPGRVKWkZUc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DCEhn2gz;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CCDBC433C5;
	Sat, 12 Dec 2026 07:21:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4B301F00936;
	Sat, 12 Dec 2026 07:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797060093;
	bh=y7h26SZcuDKj5q/UXqO3q3vVdexKZz9Ad+qwSng0sdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DCEhn2gznSbqb/GLbGvkHCXgHW57ZrAqe8+loo0SxfTCBqJkfgz+nTEQYr1VN/7mX
	 uwylLr/mCZv4PPTxz5IeG21td+DQ+nITcY0jllilR75QM1ikXeN4DT+ljbw/rzuIEn
	 kWEAebx+y1rn42yfwZu8KdsoD11TQ1qK6yA3EaWDDSGywyjqI1ryChT27iLinK5hQL
	 6A8ejjfQKDwrzWqWvN5e9oGNFwWcdXXX1hfKkWFnNdZg11lQLbFA4ysVd1Qmnn8HGK
	 vtGDMtghfRbQ1jQvxzn7Wb00JuMyGJqxx1bgvmKs8OKWAeC/fM+JfyXLuShbThY5RQ
	 N833IJi3Xf8+g==
Message-ID: <sashiko-outbox-265157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfeng Chen" <chenhongfeng0212@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Barry
 Song" <baohua@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Jens
 Axboe" <axboe@kernel.dk>, "Johannes Weiner" <hannes@cmpxchg.org>, "Minchan
 Kim" <minchan@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Yosry Ahmed" <yosry@kernel.org>, "Wenchao
 Hao" <haowenchao@xiaomi.com>, "Wenchao Hao" <haowenchao22@gmail.com>
Cc: "Hongfeng Chen" <hongfengchen@xiaomi.com>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Youngjun Park" <youngjun.park@lge.com>, linux-mm@kvack.org, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>
In-Reply-To: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:21:32 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EBFF880012
X-Rspam-User:
X-Stat-Signature: ifubg585fww6x7ey7d48dt7bszwba7g9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797060094-949795
X-HE-Meta: U2FsdGVkX1+nv1xLmhoCb1CgXkBIL4FYhhKPbjtvni53r9ndY/mwdhxNdZsF0GUI6Iv2ODrqK2dM0tNLU5O5U2cA4GRhedk++YiYxCJ4Bwxppyq7PKu+qGPp50YTHAoyRh2GUaus33ojSpKWf75iogFO+29ogAICqO5Jce9stdcM5mn7nfQuuG6QVvyvpO+/df4sL07MFE6roQaon/HV5p10dZXaDmUdxGPcb8k7l/vVTRhfOStJJPWTymAOOBqq82nyM5+NVwkLZCvo4caS740z6R092/4OEfdeTth71uw5AXj1ClLM2mh9TXUHYcw12taoBJQ5ER02pmlL2SzdTJWtPMs7RfDWZc+5cWx8oQCnV0wMTUYchsWAW9WFpFAhHBQPTxWN4PtoMmAJxMWdU+tzxXeqw/e0Fll3AoH4kXxV7mmPSVR1SkdjYbb2sFYyzEbFzOumKLnvdI12ccQjlyNZqeqd8qu/zIhxXi+db6skVBWgibtcDYGKyVSk6u/dFm3UsBZhtdT+qOcdeQ14gUdsjk1hYLQriuJErizuF8o+a2VLJYa8CvY9+1DBvGv82E8Kpe6lgC0tjXRlb59RGuBFOHL1Ilv/Za5vt8jQq4ZRrlsygB1yWZph1i6kzwYi2fb1Zgv1EIbjnGfiI3zMczb4AtyAWBD9FlBXeXXt/B4XE4YVRk7Xas0SOUE3VHdk2Owg4OU6djk+qb5MMLeOS+pHK99Usmy2t42Z1WUZNR0ykdXRr3Ub9JQiGvRqS7I5tdb97jZMiZ9xaq8LdkKyelaAmlL6pFtbyl11epSYP+Vh8GGF7K9mpRhE6jc6jhDlfkPasYG6af1RNWs6agE/mG+9U8GRw6MXboxKwFer6u7v6KeY3oUZoPid+thavE3sdfICNzF3/zmiW1IqJCGlahLdE8Ie+dKQ/Q3Ki9rXzp9UpkSh2hwjfsr13qr34PDGDN1xzD5UYDTzI/okDdL
 rBDLVSon
 59FDVBXjgovFbHX/3D0MKsMCg7XUJ1b87E9tKuK6YeHC4fX6/t5Y/oj2/boY15VXMOfQUfuBxhrl5Q2XqZvrywkLAz9rbfxOoiuimFtz+ExOWNieIIJ1PlGJGkaWjZXGb/oSAI6LvhBeUFkfhlWFF/WpqyFBbBHqvqICTaQA0Uchz/MY2pkFiBzVHGwlFtGTCzFTnMfZLH3yvG/T2BoYKI5PfOh9bc+P54Qk2wtBIcvV+BioL4+Ds7+I/gcwMi6yO8gVAf8F/qodv4BbTpAjIMW3uDbSVH7Wqur+aEz5clAr0SWwzNJij0rSStfAjE9X6ULuuBKQ+DXVzHtALZmXvBswv0bSLhUgJKPIIQKnFg1jSE0H28GIIR01CcM5SB8lXjmMb788GqX6EN8WwK1vNQUzIchpGwvlZ9Qcn7kBC8QbRDSUOBctPtquRfTfNrDM8ER3Ue54W5RIzZH/Gj6FCIWHVyneWVFjwDmn1EFqjKYkErIxVZhqGv//PVb3iQufA1vN86julYLCr3BCmm1SGmURQsfN5EG+iYTGDW1bInE/jxhc9pWgNDBouIg5yPLP1kmdlFE20gDadvSDOJjHkzQjypJp1LC4uCQUKOxL3+Qp2ybcJnxq/QcTOlbjoYBkZb/dwrnGY6AqZNd+1lEKkxj8tGJcqEJxU4ycuDANUQNsqABj2w6G+3TdCh+Gud0hcfwSGFak9dbT8MFx8d0Gf/RggiSSvzkxtT9TPnNZEcqmKFN+nI18LK2mY587A9KW4S+T0bRcfZOxLVLNCj9d4BUP3tCLN05lY2JtHsj8KYWMV1dMUGP+A3hhOpyQ+llKkO7B+ltW9kInM1Ef9X3uHNiXUrg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/zsmalloc: lockless page_address() on unstable PFN in
  zs_prefetch_obj()
- [Low] mm/zsmalloc: zs_prefetch_obj() prefetches unused data page for
  huge zspages
--

commit e13b12142e5f5ba00c2785b76d3d1d4e70b78e8b
Author: Hongfeng Chen <hongfengchen@xiaomi.com>

mm/zsmalloc: add zs_free_batch()

This commit factors single-object freeing into __zs_free_one() and adds
zs_free_batch() to free up to 64 handles in one call, prefetching the next
object and deferring zspage freeing and pool->pages_allocated updates until
the end of the batch.

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d468..d85bc8fc0ffe9 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c
[ ... ]
> @@ -1545,6 +1554,67 @@ void zs_rebind_handle(struct zs_pool *pool, struct=
 zs_handle *dst,
>  }
>  EXPORT_SYMBOL_GPL(zs_rebind_handle);
[ ... ]
> +#if ZS_OBJ_CLASS_BITS > 0
> +static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
> +					    const struct zs_handle *handle)
> +{
> +	unsigned long obj =3D handle_to_obj(handle);
> +	struct size_class *class =3D pool->size_class[obj_to_class_idx(obj)];
> +	struct zpdesc *zpdesc;
> +	unsigned int idx;
> +
> +	obj_to_location(obj, &zpdesc, &idx);
> +	prefetch(zpdesc);
> +	prefetchw(page_address(zpdesc_page(zpdesc)) +
> +		  offset_in_page(class->size * idx));
> +}

[Severity: Low]
Does zs_prefetch_obj() need to call prefetchw() on the data page for huge
zspages?

For huge zspages, obj_free() only clears f_zpdesc->handle in struct zpdesc
and never touches the data page, and __free_zspage_lockless() frees the page
without accessing its contents under default settings.  Calling prefetchw()
pulls an unused cacheline in exclusive state for every freed huge object.

Guarding prefetchw() with class->objs_per_zspage > 1 avoids the wasted
prefetch without an extra cacheline load, since objs_per_zspage sits next
to class->size in struct size_class.

[ ... ]

> +void zs_free_batch(struct zs_pool *pool, struct zs_handle **handles,
> +		   unsigned int nr)
> +{
[ ... ]
> +	zs_prefetch_obj(pool, handles[0]);
> +	for (i =3D 0; i < nr; i++) {
> +		if (i + 1 < nr)
> +			zs_prefetch_obj(pool, handles[i + 1]);
> +		zspage =3D __zs_free_one(pool, handles[i], &class);

[Severity: Medium]
Can calling zs_prefetch_obj() outside pool->lock and class->lock cause
page_address() to dereference an unmapped struct page?

As noted above obj_class_get_and_lock(), a lockless handle_to_obj() read
only guarantees a stable class_idx; the PFN can change concurrently under
page migration until class->lock is held.  During memory hot-remove, the
old page can be migrated and its vmemmap unmapped before page_address() run=
s:

CPU0                               CPU1
zs_free_batch()
  zs_prefetch_obj()
    obj =3D handle_to_obj(handle)
                                   offline_pages()
                                     ...
                                     zs_page_migrate()
                                     section_deactivate()
                                       depopulate_section_memmap()
    page_address(zpdesc_page(...))
      page_kasan_tag()             <-- fault on unmapped vmemmap

Unlike prefetch(zpdesc), page_address() loads from struct page on several
64-bit configs, including arm64 with KASAN tag modes (page->flags.f),
sparc64 and loongarch64 with CONFIG_KFENCE (page->virtual), and non-vmemmap
CONFIG_SPARSEMEM (page->flags).

On CONFIG_DEBUG_VIRTUAL builds it can also hit WARN_ON_ONCE(!pfn_valid()),
and loading from zpdesc right after prefetch(zpdesc) defeats that prefetch.
Computing the direct-map address from the PFN with __va(PFN_PHYS(pfn))
avoids dereferencing struct page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072047.1868=
714-1-chenhongfeng0212@gmail.com?part=3D1

