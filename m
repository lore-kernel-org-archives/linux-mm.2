Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 286CE606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GA5Lv934
Received: by kanga.kvack.org (Postfix)
	id BF07C6B00EF; Sat, 12 Dec 2026 21:21:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA0A16B05B1; Sat, 12 Dec 2026 21:21:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8E276B05B2; Sat, 12 Dec 2026 21:21:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 81FD06B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:21:09 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2DFAB804D1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:21:08 +0000 (UTC)
X-FDA: 85537357416.13.942DCFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7EDC8C0010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:21:06 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GA5Lv934;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128466;
	b=k+Q72eiGyf3gkBzV8S1u+eG/GbxjlVWEqb/K21xU8nuUyNdH+tjBJ1OEiPfhnmHL2cnp54
	wU9BbhXzdepKf75LPLjwfFZCyCVl+/QWljLsvJPAdN6nX1507obtOvIzF11GKGX597qQ2q
	KMpWMZ8wxtGx5O1K6wrjkE3IHLsTvB4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128466;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9fwu9wXRCqXLRbTRjaJUTfC7V5tzkFryftsaU1GV0aA=;
	b=CVC5Migm/v0pzLEG5rhAYE/zafONeVoHO9DxZbsN88Hzl/AXWVjKxgGpiWUZPn5SAxaGiJ
	tSnPS8tR3qs93CVL/zTv8NOSAzPKZ0PF5965DVLoYGxddrZsWvBTfGWMgI2fWehv+LRdsi
	6UYhryNkoFSP4LYh8Yoc5QJkZDO/aFg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GA5Lv934;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5F48660261;
	Sun, 13 Dec 2026 02:21:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149A41F00936;
	Sun, 13 Dec 2026 02:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128465;
	bh=9fwu9wXRCqXLRbTRjaJUTfC7V5tzkFryftsaU1GV0aA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GA5Lv934+kEJfSw8RcUIe3bNhND9iKC6b1KotIICyJsL+NXROTBKUi0oNoAzwB04u
	 3vQgNfW7/6GRfyc+NVHUXTP127qMZNEWoEgGX/QwIssvVByDS8ynNy4Rb/NhOYtuqW
	 cU7sT8MXCEnJKvcGZiW5tQuaT5fCBIVfOXVXpW0F13kSvSxE2XOzFrW3dYmPHI22gL
	 hY8oxtHN2ptANi6kaGa5ktEVVe4XbtlJRRGFskJQlwzoxN1SymaUC7HZaOu062eWWY
	 1jabj2681WRh80jPDOzlJx0X1uV+1mPbFHwX5Qe5xPRNmBR3n6kRfkulA0TOuwWHwS
	 PCkq5Rp81xntQ==
Message-ID: <sashiko-outbox-266213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 1/4] mm: zsmalloc: support objects compressed
 based on multiple pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nanzhe Zhao" <nzzhao.sigma@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Nanzhe Zhao" <zhaonanzhe@xiaomi.com>, linux-mm@kvack.org, "Jens Axboe" <axboe@kernel.dk>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Minchan Kim" <minchan@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris
 Li" <chrisl@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Kanchana P Sridhar" <kanchana.p.sridhar@intel.com>, "Wajdi
 K Feghali" <wajdi.k.feghali@intel.com>, "Bala Seshasayee" <bala.seshasayee@linux.intel.com>, "Nick
 Terrell" <terrelln@fb.com>, "Barry Song" <baohua@kernel.org>, "Tangquan
 Zheng" <zhengtangquan@oppo.com>, "Bo Zhang" <zhangbo56@xiaomi.com>
In-Reply-To: <20261212110548.2540976-2-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
 <20261212110548.2540976-2-nzzhao.sigma@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:21:03 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: aq86yfk1z4h744xae5mixjqtr4rt8oua
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7EDC8C0010
X-HE-Tag: 1797128466-292037
X-HE-Meta: U2FsdGVkX19TgLZX/TniqLU8a0CXF30T4jmwdcUSR5dZa1v0HXNi5hqKRbAH3FgmVb6t4vuUQTfGbt6rqZtq/agJoCfgRsobaA+7KI+vexhIJRiwiu5aBUrRtr0fPIEhU9scQd1wqTTUFj+rd/4t+g9VsHe2CQ83Y8W+TVNNaf0wArZCu+hq7zwt87+dwf1NjGGhKJ/j7WHvWURb9HgQmH3BbrNe9cStXIccTOftn+RTDQELa18BGWE2VtiCjNYW4pmFOHGqdPlyCS9btxo3ldB8gAuVorq8HvYoMsbVDh7SSzEChCsaZEGICSyyW4Rdr/8q80AfbYfXiaigsmco1JjS4MTwzsm8nX/t1h6BxvcRs2+8W5Xhe7DG1dZNeav3ntDM6D92wf74Yo/ahmteqpHcTDenwb7ser/EmYtTTE7u6SD5QjjFxQJKGjrS5tdxtps/TFmq5MJ2dCG+0MIRJRum8RQJ/LLNWKqAOGlQdrrpcv+/z40IJaIa2T7CWUoNcn+qr/XCczABO+sWGbQ5jdT2DJR1V7kMPDMDRmuluIxWr+AvfEoYRfx/cjNg8JhS75ZLftaNBwJtA+brFsPLsWYp/gR3Qu58DqQg1Zpl8GfKmjjWWYOG+2M9U6RFudC5MXbQIBrujth4aBXj9Act4u5UVsi0GgpnC0TtIKgfgkH9NPEkikc272S+a2+FlN2HVlHsimGYm8+h7kcjnvAvkmcZmQLy65jpQ3FnSFy5PlEkDdStsOdmX3pPSkyZZXcxuJhbQuEd5bhfskxRCr24OQQ3VIfCRtwDmRI4SK1GTY8NWJM+ImJd78laNKU1ZtZqp7a+W4OeWrY5e72LtibD4qJZcJIx0xgFGfxfief3R2D1x48Gme/jLJmiCro/ztfaRngkiDsmOrTOXetAI9OvjZd4KC2zKxlM7FRVt+LqQeEd/hz0X6b9lQ9pHMGufC2/cINDd5GMCOF9QISCkaK
 /tQIaJap
 9TatX33mLqrQ2Vfnp4iLkaYmjL/gSzTsvF5lMwqwvRoVfneMBYXaeC9rJ8Tx4K6EqASftcFw04+ZRO1WN9LwMK9ZzQ1NtU3G2mbXHzwvPQ+1OusQEh9Izpixmrqyc0Lo18ssYum91/B/vLGC2QGAt9m8uXBWZTPwF6xaAPowvuS1n0kKkgeU75nvNaP5qHuHUKSSMoUbajw9J0B1Ot0isVJyIiM0oJYu108VOkXUNlQWVCjqtjqbt+ART5LJi+h1ja4A42SovvAblJ/f0S9/+v8l+lKwvvYk2tpW9olSmgXXOT20ErPdHygcoQ4lEiRAGV3oUbMqStGRv4Uqb5NwrxmSfe/ii8b0rOSWtQkHVwvojaiUP5Yjb6kH4a2GQGYky+jqmK0yxo0TtftxS9DCNOBJG2eF/3xXRp6m5oYEw472f0JDP68+dnTNo8mVM0hNfjozyqeBwttfFf62nUyvKzeAz/sHdQovyJbvAfxM1irf1AQvGUKw/Itonm/qw+pEzyKRHB5TTDOufKP2A4cMKfr0w31RncSU8hvoz3vuLWrGJlUihe6em1a5oSlk1aYr8WbvvthXGFmbfDdWpga6YMjXWjwhPpPp2JP2e+vzqFDIR0fygqK/Xbw4FkhHt4XX3msxLiNRYOTTvBbF+ufQUZ1IY6+WcNCAp+NHmYJCBC2mUq/6tbqLRFjzYmEmSsU1tkASlsZinbie/CtT/+0fuHazzKlm9jR0My9bAb9EkB9S2FnIEyqpzX1m+hI2QX1WGiYqEs3dN4xLh5KeZZ9u4Teb/v20+EU85JtgHrR7qSjp8de6pHjdxOM5aGedCwEHqFonJyPa0VWHuqHiLWVJMRfpv1Jm6BzNDipv+vNcPna9QHMwCRICSynn/4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: zsmalloc: migrate_zspage() holds pool->lock across 4x-8x
  larger copies
- [Medium] mm: zsmalloc: zs_compact() takes write_lock on empty
  multi-page classes
- [Low] mm: zsmalloc: obj_write() open-codes memcpy_to_folio() with
  head-page flush
--

commit 5e16ee06b03c8470a303a90813a1262de92fc9f3
Author: Tangquan Zheng <zhengtangquan@oppo.com>

mm: zsmalloc: support objects compressed based on multiple pages

This commit adds CONFIG_ZSMALLOC_MULTI_PAGES and
CONFIG_ZSMALLOC_MULTI_PAGES_ORDER to allow zsmalloc to allocate and store
compressed objects larger than PAGE_SIZE using higher-order compound pages
and additional multi-page size classes.

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d468..33ea76c63891f 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -194,8 +204,42 @@ static_assert(ZS_OBJ_IDX_BITS >=3D ZS_PAGES_PER_ZSPA=
GE_BITS,
>  #define ZS_MIN_ALLOC_SIZE \
>  	MIN(ZS_MAX_ALLOC_SIZE, \
>  	    MAX(32UL, ALIGN(_ZS_MIN_ALLOC_RAW, ZS_ALIGN)))
> -#define ZS_SIZE_CLASSES	(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - ZS_MIN_ALLOC_S=
IZE, \
> -				      ZS_SIZE_CLASS_DELTA) + 1)
> +
> +#define ZS_PAGE_SIZE_CLASSES	(DIV_ROUND_UP(PAGE_SIZE - ZS_MIN_ALLOC_SIZE=
, \
> +					    ZS_SIZE_CLASS_DELTA) + 1)
> +
> +#ifdef CONFIG_ZSMALLOC_MULTI_PAGES
> +#define ZS_MULTI_PAGES_SIZE_CLASS_DELTA	(ZSMALLOC_MULTI_PAGES_SIZE >> CL=
ASS_BITS)
> +#define ZS_MULTI_PAGES_SIZE_CLASSES	(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - PA=
GE_SIZE, \
> +					      ZS_MULTI_PAGES_SIZE_CLASS_DELTA))
> +#define ZS_SIZE_CLASSES		(ZS_PAGE_SIZE_CLASSES + ZS_MULTI_PAGES_SIZE_CLA=
SSES)
> +#else
> +#define ZS_SIZE_CLASSES		(DIV_ROUND_UP(ZS_MAX_ALLOC_SIZE - ZS_MIN_ALLOC_=
SIZE, \
> +					      ZS_SIZE_CLASS_DELTA) + 1)
> +#endif

[Severity: Medium]
Can expanding ZS_SIZE_CLASSES unconditionally stall concurrent readers
during compaction?

zs_compact() walks from ZS_SIZE_CLASSES - 1 down to 0 and calls
__zs_compact() on every unique class, acquiring write_lock(&pool->lock)
before checking zs_can_compact(class).  This adds 62 to 160 multi-page
classes at the top of the table for every pool, including zswap.

Under qrwlock on 64-bit kernels, those consecutive write_lock() calls on
empty classes push concurrent read_lock(&pool->lock) callers in
zs_obj_read_sg_begin() onto the slow path during reclaim.
async_free_zspage() also locks every empty multi-page class on each run.

Pre-checking zs_can_compact(class) locklessly in zs_compact(), as
zs_shrinker_count() already does, would skip empty classes before taking
pool->lock.

[ ... ]

> @@ -1218,13 +1290,20 @@ static void obj_write(struct size_class *class, s=
truct zspage *zspage,
>  	} else {
>  		/* this object spans two pages */
>  		size_t sizes[2];
> +		void *dst;
> =20
> -		sizes[0] =3D PAGE_SIZE - off;
> +		sizes[0] =3D page_size - off;
>  		sizes[1] =3D size - sizes[0];
> =20
> -		memcpy_to_page(zpdesc_page(zpdesc), off, src, sizes[0]);
> +		dst =3D kmap_local_zpdesc(zpdesc);
> +		memcpy(dst + off, src, sizes[0]);
> +		flush_dcache_page(zpdesc_page(zpdesc));
> +		kunmap_local(dst);
>  		zpdesc =3D get_next_zpdesc(zpdesc);
> -		memcpy_to_page(zpdesc_page(zpdesc), 0, src + sizes[0], sizes[1]);
> +		dst =3D kmap_local_zpdesc(zpdesc);
> +		memcpy(dst, src + sizes[0], sizes[1]);
> +		flush_dcache_page(zpdesc_page(zpdesc));
> +		kunmap_local(dst);
>  	}
>  }

[Severity: Low]
Should this reuse memcpy_to_folio(zpdesc_folio(zpdesc), ...) instead of
open-coding kmap_local_zpdesc(), memcpy(), and flush_dcache_page()?

Calling flush_dcache_page() on only the head page of a multi-page compound
zpdesc leaves tail subpages unflushed on architectures like MIPS64 with
cpu_has_dc_aliases.  Using memcpy_to_folio() avoids both the code
duplication and the head-page-only flush.

[ ... ]

> @@ -2052,7 +2141,7 @@ static unsigned long __zs_compact(struct zs_pool *p=
ool,
>  		fg =3D putback_zspage(class, src_zspage);
>  		if (fg =3D=3D ZS_INUSE_RATIO_0) {
>  			free_zspage(pool, class, src_zspage);
> -			pages_freed +=3D class->pages_per_zspage;
> +			pages_freed +=3D class_pages_per_zspage(class);
>  		}
>  		src_zspage =3D NULL;

[Severity: Medium]
Will __zs_compact() now hold pool->lock for much longer across multi-page
zspage migrations?

__zs_compact() holds write_lock(&pool->lock) and spin_lock(&class->lock)
across the entire migrate_zspage() call (and free_zspage() if src_zspage
empties) before checking rwlock_is_contended(&pool->lock).

With multi-page zspages 4x to 8x larger at the same chain sizes, one
migrate_zspage() call can copy up to 64-256 KB on 4 KB pages (or 1-4 MB on
64 KB pages) atomically, stalling zs_obj_read_sg_begin() readers pool-wide
and increasing scheduling latency.

Breaking out of migrate_zspage() when rwlock_is_contended(&pool->lock) is
true would cap the hold time to a single object copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212110548.2540=
976-1-nzzhao.sigma@gmail.com?part=3D1

