Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E61D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1gNSuI0
Received: by kanga.kvack.org (Postfix)
	id 628606B05B8; Tue, 15 Dec 2026 09:04:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6009A6B05B9; Tue, 15 Dec 2026 09:04:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53DFF6B05BA; Tue, 15 Dec 2026 09:04:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 340C46B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:04:07 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AF6E11206F2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:06 +0000 (UTC)
X-FDA: 85546386492.21.0AC651C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id D1C521C0028
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:04 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d1gNSuI0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343445;
	b=Cysfz8UhNaK91Yh4DvHBwCG4rifc1u8dA3LBHAXjnYi8T5AvdGC75mvYgwR1dQIF9AqKfB
	Rssz92lll7W+QnSLHae5fr3LlPAlfViFjTAgm4q3bx00BVHSXllUD/jUFb09pisOoYQlCW
	zMg4VSbnXhEutIFr+djmByP5xc8NHjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343445;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sFcWhUMSQAIkAzlcjILpUWocCu77QR6/f4KNxCkKpNQ=;
	b=SmNMCOPegwvdiabXsyQl+7K9PRfR6SxtvCArY///umuo+76kmEG1/AHf5qv0dbsth8iuqT
	dRLSgdGQ2cESLkN42NU0zNRcM6YsgEdh4nVUwfABsP7wNygibzqfmeKr8lAjakL2oZLTO1
	II20yH292CPB/5X2RcGWvhVEru2hl3E=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d1gNSuI0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 299AB40875;
	Tue, 15 Dec 2026 14:04:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10301F01565;
	Tue, 15 Dec 2026 14:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343444;
	bh=sFcWhUMSQAIkAzlcjILpUWocCu77QR6/f4KNxCkKpNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d1gNSuI0aeQJJd71gPVJYY3yeqLg2XAKOknMW9XDvFo+hcl1oq2ObCBYs6VoU8qAJ
	 iW7yls66TRqca+eC2i49uqJdzFogJsx73Bq0BvFbZO8ksFxvRtLSfjuLi3VW222tJa
	 +KyhsuRiyvyjFcrDCA3w+u2Jus779MiPhPJkdvdeTDs1/f3EQq0eo3RCYPf+NqPSwr
	 M9X8Z8XN4T/JBnGLTHWyKiyIAUq0ipD8vZnlh76JLS3vdDx7dFKwzHar3fv+Ku9UXP
	 xWSjJFRatk4YLd8hAbOBORhwuMSM5obkGzoHLer9gPpeB9UYk38Ax1XrylpG9LUyKR
	 SHTPFeGdoM6mA==
Message-ID: <sashiko-outbox-270756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 08/11] mm: skip zeroing of pre-zeroed order-0 user
 pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Liam
 R. Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:04:02 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zhinjk6j9er8bkkhqsjcsx3i1wyr11o8
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D1C521C0028
X-HE-Tag: 1797343444-233097
X-HE-Meta: U2FsdGVkX18LxbiV5/HGJQIz5AdAWVrTQwq3Hx+nqrSqpkvnRZX1UO4geG92SYFi3Jt4QdRtYFrnJguGgLNJ70mhpf8D1njH9dHAwcL6O6jWPiJ6EhKxVcqGybANzzzxi6enzj8jCLvIRCFwbrtLk8MqWC4PqaPl1c3h1Y3AUSgNjLQCuXQVimrrLTNO8EB/Mzf4dbIxkq5hH1MWpqauF6OSsVXtpIzGrlAv0JIDhymLREjTlZH/LazZ7bC/Xv0RAg2yOT0d+9iWOiwknvtqLAJUq1b/pPXKrz5HH8jI+SxAvH1tC2Jzy8xrfSilnxXJ8nQHrKzu18Ex0/8UtHKeDyKsGWuhRjQ5ahYOUqVRwhrOEDfMNXWgHUDl9KlVq7DGywhv14td5TaJevIFTSRhpCmI3ui2FeGXt1kLzxx+ZpxN4sznVXBqjSVAGpaZ1oGPDCOLZ2Q5AYTP+YHoP1fnx9YXdgee6BqYZyCFzcrc4VrXdP2Scgpfxc1gUEtargoBRfpQ+g7yvJcQ5Skrmdy6hlGkXuVPtO7BAOrsIS18yHWPZxKuu2Ly+igR44xHPb+Tltw9upeGiKBsHK8kaZtcSNRPFsEEaPvfrqE6++3Y8dELRyE3+lI6h3vPEeFRe6tmhRdy85oYWVHxq4RgmenvRwf3hF/ap7ya+MSLFbWxaI3ExCVJZpl8086k8qybzScIqNuBkjUOACRCGaMrGacc9Bb1JHmLaAMEPJN2ArKuDkOC0JOEfqwBK7Jl0gAOlc5M2HFdvn3PZHKcALOWymWcefV7rl2L8St8mycYai0fVNFsKtF8jdHQwDKmLn4rA1wIGHcmbzqDViMgrbQ6vh5Ir+5fj5154wVF3NplEe4sejpsUdxrR/GDUNal+VA5kX22GLKLue6PAHhh9TvMzPFWhHwbhv1ZzylS/oM2TXprUJOxKEH0ZLoV2v/X2z21k8Typjo0UGIqn9jPXU5bsQR
 +PA8i+P8
 wx1ZH0iGgTtuLi3v5n2APY33JsMFOQ4PuxS/OX/IqoKG+vp8xgZRAMsf5EPg/2RkmHfb8chNjhHK4c/MKA1dUkz+3ZaNJ46s4qv/mtsUqZePTKbAIdsZT3Jeblccori0AjfgtwFJ2ojgOHo8ItIJehQAHNTtg7ZGbWnnFwrihLVbiG8gxouzPfW/JfWvAYrhV4ppJ6Okkc5swU+ZfK9soK09LCliS2Mdmho5yYPpvaU3NgAZhX44MPze45bPF2KMz7vegKU/GlB46yOELJyrjkmNBx+ThQRDshkbKgMOMy/Hhq2PmOzr/w8fgH9TCWyIjdAFZus1xV6lcL44LgB7D+H72PsNgg56e27Cw15aaOq7DvZC58+OsSvr5Vt4ynxuAFd5IE4Uktnv8VavDbHjWf5WjD7Ax66Wvch3CsYGQW//Xhr08NmR0F+CLawsZaR5AAoLvV6LHRKzykCLjLq+g/3BcWw7xNNNJtOk3tRlIO6vbPHgCg0clS0EamQpi6YaN1E0fyXrrvnqZLpJG38LmvHP8PPyZ3ztH8T8iwA8LF27igtwdNFAA1+kb6blTDW7FCXQ+jsLfBcWkK//chdQKMNIfdWF01rIUcQdbYqhnlXjii61OK5iGjEjsYrKsDPfCfXa5J3zAJQQvtetRVGrINw1mM1aTwuhlsX96EtA5C0Epn4lubnKawBLKf3ZLswK0XteWVMeh5CbYZqiJ1nqteD3V7OwwI6k+Jsujn0kJBtPObDXm/jfMFYqZWT1h5bEdLOPcmTwTzX5S8gBObRicYyFfud3taFmm2uH9K+GacXO2IkZs9sb1xnO3Bw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: unconditional folio_address() in
  vma_alloc_zeroed_movable_folio()
- [Medium] mm: post_alloc_hook() skips zeroing beyond order-0 user pages
- [Low] mm: take_page_off_buddy() leaves stale PG_zeroed set on hwpoison
  pages
--

commit 18f0e4423d69ae2a62d1f08804f3d26489302302
Author: Michael S. Tsirkin <mst@redhat.com>

mm: skip zeroing of pre-zeroed order-0 user pages

This patch skips zero-initialization for pre-zeroed order-0 user pages in
vma_alloc_zeroed_movable_folio() (while unpoisoning KMSAN metadata) and in
post_alloc_hook() when PageZeroed() is set.

> diff --git a/include/linux/highmem.h b/include/linux/highmem.h
> index 030917cad9b4b..348e38a50e60e 100644
> --- a/include/linux/highmem.h
> +++ b/include/linux/highmem.h
> @@ -346,8 +346,12 @@ struct folio *vma_alloc_zeroed_movable_folio(struct =
vm_area_struct *vma,
>  	struct folio *folio;
> =20
>  	folio =3D vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
> -	if (folio && user_alloc_needs_zeroing())
> -		clear_user_highpage(&folio->page, vaddr);
> +	if (folio) {
> +		if (folio_is_zeroed(folio))
> +			kmsan_unpoison_memory(folio_address(folio), PAGE_SIZE);
> +		else if (user_alloc_needs_zeroing())
> +			clear_user_highpage(&folio->page, vaddr);
> +	}

[Severity: Medium]
Does this evaluate folio_address() unconditionally on highmem folios?

vma_alloc_folio(GFP_HIGHUSER_MOVABLE, ...) can return an unmapped highmem
folio on 32-bit CONFIG_HIGHMEM builds.  Because the disabled
kmsan_unpoison_memory() stub is an empty static inline function rather
than a macro, C still evaluates folio_address(folio).

Under HASHED_PAGE_VIRTUAL, page_address() is an out-of-line call that
takes spin_lock_irqsave(&pas->lock) on every pre-zeroed highmem page fault
only to return NULL and discard it.  Guarding the call with
IS_ENABLED(CONFIG_KMSAN) avoids this overhead.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 3fd17dcfae5b7..f53f3e22d4cf0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1841,8 +1841,11 @@ inline void post_alloc_hook(struct page *page, uns=
igned int order,
>  				gfp_t gfp_flags, unsigned int alloc_flags)
>  {
>  	const bool zero_tags =3D gfp_flags & __GFP_ZEROTAGS;
> +	/*
> +	 * Skip zeroing if already done. Sanitizer handling still needs to happ=
en.
> +	 */
>  	bool init =3D !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
> -			!should_skip_init(gfp_flags);
> +			!should_skip_init(gfp_flags) && !PageZeroed(page);

[Severity: Medium]
Does adding !PageZeroed(page) here skip zeroing for more than order-0 user
pages?

The commit message scopes this to order-0 user pages, including x86
vma_alloc_zeroed_movable_folio().  In post_alloc_hook(), this check skips
zeroing for all __GFP_ZERO and init_on_alloc allocations of any order
across all architectures, including kernel page tables and slab pages.

This silently expands reliance on host-reported PG_zeroed pages from
anonymous user folios to all kernel allocations and init_on_alloc
hardening without noting it in the commit message.

[Severity: Low]
Can take_page_off_buddy() leave a stale PG_zeroed flag on hwpoisoned
pages?

When take_page_off_buddy() removes a free buddy block whose head page has
PG_zeroed set and page =3D=3D page_head, neither del_page_from_free_list() =
nor
break_down_buddy_pages() clears PG_zeroed (unlike __isolate_free_page()).

This leaves PG_zeroed (aliased to PG_private_2) set on a
PageHWPoisonTakenOff page, exposing KPF_PRIVATE_2 in /proc/kpageflags.
If unpoison_memory() later returns it via put_page_back_buddy(),
post_alloc_hook() and vma_alloc_zeroed_movable_folio() will skip zeroing.

Clearing PG_zeroed in take_page_off_buddy() keeps the flag restricted to
buddy pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D8

