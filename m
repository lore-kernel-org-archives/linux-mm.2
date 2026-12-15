Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CC3C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3ak60+5
Received: by kanga.kvack.org (Postfix)
	id 368196B05B4; Tue, 15 Dec 2026 09:04:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 319C16B05B5; Tue, 15 Dec 2026 09:04:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 230376B05B6; Tue, 15 Dec 2026 09:04:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AEC9A6B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:03:59 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D9101406D1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:03:59 +0000 (UTC)
X-FDA: 85546386198.29.708535D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5BC97160021
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:03:57 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A3ak60+5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343437;
	b=58ukyEKcfh4F66dRfyR3dmtZg2IiSi+beCRcPtnA6vR7lRzLElJ2M9JfjUGYo3CX23qOsA
	tHN3XIqjQpkH5q/or2l64QAXnA3lUNB/XxAbkypG814YqkskwhrSzFP73dCQkNRkI1vqYc
	5TVzUXZ44Pj46Ije9vxVjB6XvH6SdQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343437;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B6LZVCevYVWDpXWf4Dt7GDtfDWsiZSjElcq8UBEUGJc=;
	b=wQg7cdMWVE3WiEJzcfWk6nelKbGahcsz1z/O7bV62INpxhfaJ0/3hXTMSYED2iuwrnckfK
	uaZPtafxuu1MwPRWIQJEoSnhJIOzs5d2aRtQLlAdZ7zQi4l1lQSkwwX06WFDWvD/+njrCY
	vb8fHvIPbgQwr7jzcQqYjvotRTfIkSw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A3ak60+5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2B4145397;
	Tue, 15 Dec 2026 14:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8875A1F00936;
	Tue, 15 Dec 2026 14:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343436;
	bh=B6LZVCevYVWDpXWf4Dt7GDtfDWsiZSjElcq8UBEUGJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3ak60+5gP0+aWyV3xAxuezwG0f0Y+ciEjjmDoi9SQjJ1w5688ErShPceJ8un0Ec6
	 K4/TI6QMfBn+ESKH3T/mD6lCSh4qLGaFvO2kZh3cQuny3wVxOPAP0RjtQDKPM2a7aS
	 6jmryZ7sWMrJBbhflj9ucmSHe+W8a7nFtwxL+E7z6e8f0sWuSEWm38HY1ZWSWn66/9
	 YsfphppvUzYDngKtKRFBHOmaoc49gwwaRBQuCx0+mT3OLNq+jRLSo2NjHe3y1N4wfl
	 tDoKfx4gTZiIxkqvtqbjYkZlY8nkON3/4vGmtZFQ8Zf2O4yX0F1wd2dnzaiWtKnPSj
	 +wmmWkm3/UjoA==
Message-ID: <sashiko-outbox-270752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 04/11] mm: add PG_zeroed page flag and buddy merge
 tracking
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
In-Reply-To: <745dfb0ebae9f8dbb5863e9a6353f708589902a8.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <745dfb0ebae9f8dbb5863e9a6353f708589902a8.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:03:55 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5BC97160021
X-Stat-Signature: 73mwmdd7w5moao3yksxxyrgjgyihezz5
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797343437-346059
X-HE-Meta: U2FsdGVkX1/S7DDN4Hl/3GZ91h80sE9aLt52bCCf3RMQMLv+WDRcmS19SQ3WW2MaFLy6i+Ztmg0gMAxtxhG4EoX/L0JpyABq+KwRa2NDrI5zSJ613CwJnAbGqBzz7Rw6X4ayCKl8gI58F2KRNfeFpkG0VRL/RBtJhhdWMifZNkgmDTGtbL12vDRW6sdCUNYvB9wTimAX1yrhmNxi5QHeU/rJsVq3N0EVjyikntzWUj3zicdprEVTC2dzSx4YThmIqcZIcPaGa5tJr7N91B43VV8ljWH25i6YY9hZslMdzxwjr1hTb49j9r0rdeGc1/uwn2lW8RigTIGKSxi9uiP/UskCuu3WPutDcpxjsxeQ02CXUgGZiu2GXVN2oBg4z6B9Wd1L3UPPtn0wfFoQtKqV2rz2I+6MNtKMWunyMFK25ElhMya+lcAGPTIxXydopkEc7GiulqiFcgtS+rutjcqTFdy75qCvKqLZEAXXEgOYQzDxWnWU/JlhB/TvIdAINulUg4xPWoZj95Qf375+0ZxgywrLNOvQTnl6/zfjxND0WYXssYmTmbe7dQayrtJMSAQRKLWCHmax1iSIZAqE5hpkQJyR4FNOWmUJ4g0mVh8eHiVUbBqO4twl3U9rm1mFVyLtuhURj4TzZcYvP3409MeQ7OudnDk4bStdpf9FfmM8gLv4wTO9BJ2Kc/jdDGFRQvBTs1o0oAvfbdKJ3j5nyH2OMWgLqFwRixTPuLzK2plopvLoMyLYnFgaR8rL2NLMh9CSkG37xSz1i51Pq+F5VYtg3reF6/eoGk3ZSIqpCD7fkwqtlczU+fvURuOHcLODizWZSVNcHhYdMvuD1j+tk53dsGid6BHITEokMD4kxIvLTbPMDQus6wmebkXi9bO7E0/2xp+pgnFpTiX0UTAARF1048wZsUpa/TaVYv6E8zKGt/3C/tD+ceDJ76DDG3mmhdBWI9ghd8Tr5iMv4TY42Rk
 dunhpmX+
 1dPyh23OaFFjQYN6sM2MTGtOsv+ayedMuyXrQKCeAEK0EANsAehULUZyC3WoUdzl6XBS4df0lpPMzgx42rZvS38Ft+IZ24YP4a9eESRuxSm0Bbn8z7FR7yVlMiCLcPfuwcEhoqDF00WOjNejG0ZFtWCs6tRmP2wocD96yZGUqPBklCuaOF4a4MAjTdlQAsolJ1hzhM4XDkdGTAXZqqmYIcPVV+Hlgp7qQnt5Pa97FUlsOTGYCL5Yw9fza5RSkyxEbepp5UuD7C9Al8UqOg5G9Paaz83hcRKBIrT1+zj6LJy/488hMNscS89b8939c0wNcqhxF9T9CVmGRFuF7qHEEj2m6LEw1T1i+EZngceJ9uNCUugAEp/uGzk1UOFlmYIqAP1lYPOzkS/p6k057Ow/fZ4rCQ6R4xZ9nm5n1tMJCk93JGP1HN7uwkb2u9aRL+/uD2Hrx9ZjZqOWCORLAiACdn7qURbvslzeP/YAk4ftwJHH/PSsMgJkYcsAJsT5kqePJNHqybi//jf+KCIzmUPbSPO6bbrWZOBnlqJhAAALuNkhlYf6ud0huce+/W1mffak2f8nBqm5CT2iWNYIPbGaYDb+udFNA7QQPXH/BYDqu/NoNyqNvgpzOxcHU/qdHJCZQTPEgDgrlhQ2p/IxFcrPDzRkHQXO5Cx4HI3SE5G74TbfncJyTl7bbe2i0C2VlqYuwBrJSFVkn772pOsKw8676l7DPNZ3lmOYSmMZ6IGBKXiDC5cN9slWob76VOrO1BTW7pURLmMe+6IGeL8SaUFxaf3EGCt6H7FA3fN8MU0yT5a/MBJKDo753d9I2E0Q2zJmWumBkER9D/vvmNurpwutXHJKSbmQ9EI384GefEAEHzA8zot4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] mm: excluding __PG_ZEROED from PAGE_FLAGS_CHECK_AT_PREP
  weakens mm checks
- [Medium] mm: hot-path PF_HEAD loads and redundant flag writes in
  page_alloc
- [Medium] mm: take_page_off_buddy() leaks PG_zeroed onto HWPoison and
  guard pages
- [Medium] mm: non-atomic PG_zeroed updates race with HWPoison in
  memory_failure()
- [Low] mm: folio_init_user() calls page_address() spinlock on HIGHMEM
  without KMSAN
- [Low] mm: asymmetric PF_HEAD policy and conflicting
  folio_test_zeroed() API
--

commit 4e4aa09598abbd2fc83a893dd2d1253e87f1361f
Author: Michael S. Tsirkin <mst@redhat.com>

mm: add PG_zeroed page flag and buddy merge tracking

This commit aliases PG_zeroed to PG_private_2 to track free buddy pages with
known-zero contents across merges and splits, transfers that state to BIT(2)
of lru.next on allocation, and adds folio_init_user() to skip redundant
zeroing.

> diff --git a/include/linux/highmem.h b/include/linux/highmem.h
> index d7aac9de1c8a4..030917cad9b4b 100644
> --- a/include/linux/highmem.h
> +++ b/include/linux/highmem.h
> @@ -303,6 +303,29 @@ static inline void clear_user_highpages(struct page =
*page, unsigned long vaddr,
>  #endif
>  }
> =20
> +#if defined(CONFIG_TRANSPARENT_HUGEPAGE) || defined(CONFIG_HUGETLBFS)

[ ... ]

> +static inline void folio_init_user(struct folio *folio, unsigned long ad=
dr_hint)
> +{
> +	if (folio_is_zeroed(folio)) {
> +		kmsan_unpoison_memory(folio_address(folio), folio_size(folio));
> +		return;
> +	}

[Severity: Low]
Does folio_init_user() still call out-of-line page_address() on 32-bit
CONFIG_HIGHMEM kernels without CONFIG_KMSAN?

When CONFIG_KMSAN is disabled, kmsan_unpoison_memory() is an empty static
inline function rather than a macro, so C still evaluates its arguments.
Under HASHED_PAGE_VIRTUAL, folio_address() calls page_address(), which takes
spin_lock_irqsave(&pas->lock, flags) on page_address_htable[] for every
pre-zeroed highmem folio only to pass a discarded NULL.  Guarding the call
with if (IS_ENABLED(CONFIG_KMSAN)) would avoid the spinlock overhead.

[ ... ]

> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e230..9b772659ab375 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h

[ ... ]

> @@ -689,6 +692,16 @@ FOLIO_FLAG_FALSE(idle)
>   */
>  __PAGEFLAG(Reported, reported, PF_NO_COMPOUND)
> =20
> +/*
> + * PageZeroed() tracks pages whose contents are known to be zero.
> + * Set on free-list pages by the balloon driver or page reporting.
> + * The allocator uses this to skip redundant zeroing.
> + */
> +__PAGEFLAG(Zeroed, zeroed, PF_HEAD)
> +SETPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
> +CLEARPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
> +#define __PG_ZEROED (1UL << PG_zeroed)

[Severity: Low]
Should __PAGEFLAG(Zeroed, zeroed, ...) use PF_NO_COMPOUND to match
SETPAGEFLAG/CLEARPAGEFLAG and PG_reported, rather than PF_HEAD?

PG_zeroed is only valid on non-compound buddy pages, and using PF_HEAD
disables VM_BUG_ON_PGFLAGS(PageCompound(page), page) on PageZeroed(),
__SetPageZeroed(), and __ClearPageZeroed().  Testing and clearing PageZeroe=
d()
before prep_compound_page() in prep_new_page() would allow PF_NO_COMPOUND
everywhere.

These macros also implicitly generate folio_test_zeroed() (and set/clear
variants) operating on PG_private_2 in folio->flags.f, which collides in
naming with folio_is_zeroed() in include/linux/mm.h operating on BIT(2) of
folio->lru.next on allocated folios.

[ ... ]

> @@ -1192,7 +1205,7 @@ static __always_inline void __ClearPageAnonExclusiv=
e(struct page *page)
>   * alloc-free cycle to prevent from reusing the page.
>   */
>  #define PAGE_FLAGS_CHECK_AT_PREP	\
> -	((PAGEFLAGS_MASK & ~__PG_HWPOISON) | LRU_GEN_MASK | LRU_REFS_MASK)
> +	((PAGEFLAGS_MASK & ~(__PG_HWPOISON | __PG_ZEROED)) | LRU_GEN_MASK | LRU=
_REFS_MASK)

[Severity: Medium]
Does removing __PG_ZEROED from PAGE_FLAGS_CHECK_AT_PREP globally weaken
PG_private_2 validation on tail pages and break THP split flag stripping?

check_new_pages() calls check_new_page() on every subpage, so omitting
__PG_ZEROED silently accepts stray PG_private_2/PG_zeroed bits on tail pages
even though prep_new_page() only clears PG_zeroed on the head page.

In addition, __split_folio_to_order() in mm/huge_memory.c strips
non-persistent flags from split sub-folios with ~PAGE_FLAGS_CHECK_AT_PREP,
so a stray PG_private_2 bit would be preserved onto split sub-folios, making
folio_has_private() true and tripping PAGE_FLAGS_CHECK_AT_FREE on free.
Keeping __PG_ZEROED in PAGE_FLAGS_CHECK_AT_PREP and masking it only at
buddy-head check sites would preserve the invariant.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..3fd17dcfae5b7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -998,10 +998,21 @@ static inline void __free_one_page(struct page *pag=
e,
>  			change_pageblock_range(buddy, order, migratetype);
>  		}
> =20
> -		combined_pfn =3D buddy_pfn & pfn;
> -		page =3D page + (combined_pfn - pfn);
> -		pfn =3D combined_pfn;
> -		order++;
> +		{
> +			bool page_zeroed =3D PageZeroed(page);
> +			bool buddy_zeroed =3D PageZeroed(buddy);
> +
> +			__ClearPageZeroed(page);
> +			__ClearPageZeroed(buddy);
> +
> +			combined_pfn =3D buddy_pfn & pfn;
> +			page =3D page + (combined_pfn - pfn);
> +			pfn =3D combined_pfn;
> +			order++;
> +
> +			if (page_zeroed && buddy_zeroed)
> +				__SetPageZeroed(page);
> +		}
>  	}

[Severity: Medium]
Can these non-atomic __ClearPageZeroed() and __SetPageZeroed() updates on
page->flags.f race with TestSetPageHWPoison() in memory_failure() and drop
PG_hwpoison?

CPU0                              CPU1
__free_one_page()
  __ClearPageZeroed(page)
    load page->flags.f (hwpoison=3D0)
                                  memory_failure()
                                    TestSetPageHWPoison(p)
    store page->flags.f (hwpoison=3D0)  <-- PG_hwpoison lost

memory_failure() holds only mf_mutex (neither zone->lock nor pcp->lock) when
marking any online PFN with TestSetPageHWPoison().  The same non-atomic
read-modify-write race applies in split_large_buddy(), expand(),
__isolate_free_page(), and locklessly in prep_new_page() after
check_new_pages(), allowing a hardware-corrupted page to be handed out and
later reused without quarantine.

Note also that include/linux/page-flags.h exposes both atomic and non-atomic
Zeroed mutators without documenting a locking contract.

[ ... ]

> @@ -1892,6 +1910,13 @@ static void prep_new_page(struct page *page, unsig=
ned int order, gfp_t gfp_flags
>  		set_page_pfmemalloc(page);
>  	else
>  		clear_page_pfmemalloc(page);
> +
> +	if (PageZeroed(page)) {
> +		__ClearPageZeroed(page);
> +		set_page_zeroed(page);
> +	} else {
> +		clear_page_zeroed(page);
> +	}
>  }

[Severity: Medium]
Does this add unnecessary compound_info loads and redundant flag writes to
the hot allocation and buddy-merge paths even when PG_zeroed is never used?

Because __PAGEFLAG(Zeroed, zeroed, PF_HEAD) routes every PageZeroed(),
__SetPageZeroed(), and __ClearPageZeroed() through _compound_head(),
prep_new_page() executes a volatile READ_ONCE(page->compound_info) right
after set_page_pfmemalloc()/clear_page_pfmemalloc() wrote the aliased
page->lru.next word, and then performs a redundant clear_page_zeroed(page)
RMW even though BIT(2) was just cleared.

Similarly, __free_one_page() performs four volatile compound_info loads and
two unconditional flag RMWs under zone->lock on every buddy merge even when
neither page is zeroed, and __isolate_free_page() clears PG_zeroed
unconditionally.  Using PF_NO_COMPOUND (by handling PG_zeroed before
prep_compound_page()), dropping the clear_page_zeroed() else branch, and
guarding __ClearPageZeroed() behind PageZeroed() avoids this overhead.

[ ... ]

> @@ -3156,6 +3181,7 @@ int __isolate_free_page(struct page *page, unsigned=
 int order)
>  	}
> =20
>  	del_page_from_free_list(page, zone, order, mt);
> +	__ClearPageZeroed(page);
> =20
>  	/*
>  	 * Set the pageblock if the isolated page is at least half of a

[Severity: Medium]
Does take_page_off_buddy() miss clearing PG_zeroed after
del_page_from_free_list() the way __isolate_free_page() does here?

When take_page_off_buddy() removes a PG_zeroed buddy block whose page_head
is the target page (always true for order-0 pages), break_down_buddy_pages()
leaves PG_zeroed set across SetPageHWPoisonTakenOff(page).  If
unpoison_memory() later returns that page via put_page_back_buddy(), it
calls __free_one_page() directly without __free_pages_prepare(), so the
formerly poisoned page re-enters the buddy freelist with stale PG_zeroed set
and a subsequent folio_init_user() will skip zeroing it.

In break_down_buddy_pages(), splitting a PG_zeroed block when
target >=3D &page[size] can also leave PG_zeroed set on a
CONFIG_DEBUG_PAGEALLOC guard page if set_page_guard() returns true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D4

