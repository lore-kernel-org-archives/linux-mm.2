Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3DB5606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF8uTdZG
Received: by kanga.kvack.org (Postfix)
	id C2A9B6B05B2; Sat, 12 Dec 2026 19:08:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD4E56B05B3; Sat, 12 Dec 2026 19:08:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC3186B05B4; Sat, 12 Dec 2026 19:08:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 847446B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:08:28 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 05EBD80DC1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:08:28 +0000 (UTC)
X-FDA: 85537023096.09.407C56D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 408F7140008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:08:26 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KF8uTdZG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797120506;
	b=j0trtc/YwFfmSejLwgKZNnz5OJpfs3hxPL6uLfn7A/q3FJpLUeG8Ik007lj+zuii5xFiAG
	F+kE6SByEQrPQJKYhzVUqSFh8i47s6sdeVUggW6N0JyjvEOgKZLgOenymrZUKjjhFeh49c
	KqGSUUOpDCXDJS4Uc4/yJTzHQLEvGrk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797120506;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s1XjuJ96+5c8xYRx0dgUHRpszmuCOLOwO0yLG7jmoXw=;
	b=S8e+ggev42YKFZdi+SGYZm9dRb+XK3G93xqUr9NtiHNNZwW+ob70gBXdEToxpU89XBuOMW
	gzU1p5cxyTVwMUvVz9Ca2LNxxAYHNcnfcK8TZ9SErbg/9M0fvPLMQw+4rMGhd/yo/gQNCP
	P1yXOHvD+ghybb947DDYyn/JVgWcn2Y=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KF8uTdZG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39BFF449B2;
	Sun, 13 Dec 2026 00:08:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7FD1F00936;
	Sun, 13 Dec 2026 00:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797120505;
	bh=s1XjuJ96+5c8xYRx0dgUHRpszmuCOLOwO0yLG7jmoXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KF8uTdZGRxaXLUM0XUSS7M1D5ROGUmpc1vK16jaI3Q/xwDTONomFoQqcWqYEEvB21
	 z1azo3yXfrzORc+ZzQPqfpvbbNmbrVKk00uc7G6GeGpVBd3+vtAtdnliFD1m8Ocsmi
	 jq4y2nYERVRgqvbZqGp8DgmRrndwZmyYlet+oJ6mctG9Y+weGj54j5oe3z60jS3Peh
	 poEFsF+xosOWcDcFm6ULT6AQRGVRL2MdQPTIj1Yn/pOznlBaiRxGTO8q2/qVIjEwH/
	 ESUb/ssyBt+o0IveCluGA+fjYB+eLFFY6S8p2gF+PrnT0LCXTLutwdILsw7R47mBBz
	 N1UAy0QZREnsQ==
Message-ID: <sashiko-outbox-266135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] mm/page_alloc: reject whole folio if it contains
 HWPoison page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaqi Yan" <jiaqiyan@google.com>, "David Hildenbrand" <david@kernel.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R
 . Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Tony Luck" <tony.luck@intel.com>, "David
 Rientjes" <rientjes@google.com>, "Jane Chu" <jane.chu@oracle.com>, "William
 Roche" <william.roche@oracle.com>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "James
 Houghton" <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, linux-mm@kvack.org
In-Reply-To: <20261212000759.1879770-2-jiaqiyan@google.com>
References: <20261212000759.1879770-1-jiaqiyan@google.com>
 <20261212000759.1879770-2-jiaqiyan@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 00:08:23 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 408F7140008
X-Stat-Signature: 3cdsox7y95ymhiakcmirudssorprjpo6
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797120506-567923
X-HE-Meta: U2FsdGVkX18bTOB87gymEgwnhb6DVPvpkXAF7Bd+U54wChW4DplDhkNI+3tuxtma11FNf0TRDrT84mL8xnac6O0K/XvDhzgqli/Hf93Nfruq93XZRGM/3cozDeGwU88AFNf3WO53j/2oLVOJUCgtVwYGYuRnyOjRjqR7NclQDexQrSaIGcEzG3OvqMUoP1r7u6MKo/co40vsLJlb55yfL79JXGMbKqV++Di5aCTDW2wetLEzA6WBJnAMp/jRuecPFpxsv0gZkbyJFqGk3NOywRjbZDjeKXBo3w7AYT7BtmjCqi7zF7Qe8tFshnXVY9Pdyw2iLjQkYfwZWdibQ4Tp5j+vL5HJwEnWh5IPhQHm2pAtcXWfQ2txx6zeCawcdmqvvEBe0gD32MrD6aQwdmLcg0Kxrjl2ZxjqAwzsMs6lOsYuv2PS5ekkmAvTMnLvJn/2PS6yBLnh03Gt/3rOQ0FRc776PhxqLMlvVUusipWR2qDM9G95ZJ5lrNipcjghaVy4YOnqPI252W4c46Q7TKJFEwzvsnLK6ut4sZxmZT6EvTo0pIiwxH4Z5CtxOIC/X6FzMOZX5fyFJ7oy7BUrlgQ/M0SxqQrpi6yQ0PXcTOVWgZKiv+DtlAlsh7nLd/zaNEhgIPXlku78HzYyd4jR1LopqlCtt5q12wV8QD3BDudTWPvAt5qygh4mLFPf/pQbBta9TN63/V6rTm7jc1K68xA9Ik+qmBUAa2yWmLe+vm7AhTZ48lsJSy6tOmjnwb311oGBFCmUBp0iakb7jF+fba3se9l3KYPQn+HUC5+D411oZRdTKlD/MXFsCRJm2rGvN6ptXHlWaqbKzbb3j9EYPTsFmFsHPvy0+WLB+a5spgaeBxrppR3+JPPt2RbOHuU8Dt7iZU4GpkmpKpLLWaRXX45Pl9WL4IW14B6o7ecZldtRtLeRTxh41itfBP/HRRI0bd4IglrKt/gN0TWt5v+Yj3R
 5XO5X4LR
 7XMaR9bo7nt+ZdnGPkonIfDODU86Y3iVkv0qV5xBlsKMni1Z1Ue1nhnQW6L6QcO2rM16fVu8lHeqSQhk9ek/wPsHeiA5GqtarzeerSnHxV6tPe5iMbzGKRpKwHp8W/5wqjFnX42n5EsPTdIWRWHy6DL1MeKwTw0EYEk2ymSGG0IzBScrCfYY5VJe8qeM8EgU/ge2erwYjsBEgBon5ezp3FV+Qdln1mv5wWHWL5iXNHHKlEAVmgvsox33k67BCi9P5Mk0TRHpjIGBahZMXNVtjU1RGhvS8nN9mblf9//a9ktJxxH78yG1N9f/FQJL6zV8WWpCPKrFsvcP8+qrOhTVJmm4ua1yV1cVaFKr4pL2mjaNDCcGo6LG1S2UbvP6PBKlN0ge3ak5Y3PqCQE3tZ7B0nd7XovXoCKu8e6a9UluASioNYTd4qPW/gEHOdU3d84CqBuMwh1qGfhXaerRAVWdUX7mF2xCA7b8Y/0g7Bv4apJoOaOutrdh2kd69rkhmmq/kjCT8CTr9WxCLGYBnRG+NCsv5pBfJSQ74A9cysdDHvEguv2HqQHfowCjKUwh+pFpim9hEDzUkHJzRInvYQD8ERI83/qQP+LzrD6jum65EAOyBA0WPOTssvGPIPTICXBKi2KO19Wb9LC9vMmzQjmTlIo88QgvcV/PwHWOl8HhSjkz3TA7h+rFO2zpBuf7pSXZpwF05cWSFlmDmha9TZ3SeBdKFUOilTiRGnP6UZaRcEPnY7vFZMyUZwwA29IgRuV6oTJFHK8gCYrPfkC874jwpEXxGcm9ztZ1rDcDzTUCm6EX6nShH2B4Hu745tgmwItrv6XaDrcA82uPJuKd8ATM8DXuhR0MzGUmeMu7tFDYRFMZStZz5N/apTcdXKBVtxGI19JqEYQwaSHzvmkg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm/page_alloc: leaking high-order HWPoison folio livelocks
  offline_pages()
- [Medium] mm/memory-failure: premature MF_RECOVERED before hwpoison
  teardown completes
- [Medium] mm: __page_handle_poison() fails when soft-offlining poisoned
  HugeTLB folio
- [Medium] mm: page_is_unmovable() treats leaked refcount-0 HWPoison
  folios as movable
- [Medium] mm: leaked HWPoison folio siblings fail subsequent
  memory_failure()
--

commit dd78d6d8c233ceea9dc20e494fc7688b3a0083db
Author: Jiaqi Yan <jiaqiyan@google.com>

mm/page_alloc: reject whole folio if it contains HWPoison page

This commit updates __free_pages_prepare() to keep an entire high-order fol=
io
out of the buddy allocator if any of its subpages has PG_hwpoison set.  It
also updates me_huge_page() and try_memory_failure_hugetlb() to call
dissolve_free_hugetlb_folio() directly instead of __page_handle_poison().

> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> index b215312f261b8..8ab5204a7c4b6 100644
> --- a/mm/memory-failure.c
> +++ b/mm/memory-failure.c
> @@ -1200,16 +1200,12 @@ static int me_huge_page(struct page_state *ps, st=
ruct page *p)
>  		folio_unlock(folio);
>  		/*
>  		 * migration entry prevents later access on error hugepage,
> -		 * so we can free and dissolve it into buddy to save healthy
> -		 * subpages.
> +		 * so we can free and dissolve it. The free path keeps the
> +		 * whole folio out of the buddy allocator.
>  		 */
>  		folio_put(folio);
> -		if (__page_handle_poison(p) > 0) {
> -			page_ref_inc(p);
> -			res =3D MF_RECOVERED;
> -		} else {
> -			res =3D MF_FAILED;
> -		}
> +		res =3D dissolve_free_hugetlb_folio(page_folio(p)) =3D=3D 0 ?
> +			MF_RECOVERED : MF_FAILED;
>  	}

[Severity: Medium]
Can me_huge_page() and try_memory_failure_hugetlb() report MF_RECOVERED and
release mf_mutex before the folio's hwpoison teardown completes?

dissolve_free_hugetlb_folio() returns 0 as soon as another CPU clears
PG_hugetlb.  Both __update_and_free_hugetlb_folio() and
update_and_free_pages_bulk() clear PG_hugetlb under hugetlb_lock without
holding mf_mutex, before calling folio_clear_hugetlb_hwpoison() and
free_frozen_pages():

CPU0 (memory_failure)             CPU1 (free_hpage_workfn)
me_huge_page()
  folio_put(folio)
  dissolve_free_hugetlb_folio()
                                  __update_and_free_hugetlb_folio()
                                    __folio_clear_hugetlb(folio)
    !folio_test_hugetlb -> 0
  return MF_RECOVERED
  mutex_unlock(&mf_mutex)

unpoison_memory(head_pfn)
  mutex_lock(&mf_mutex)
  !folio_test_hugetlb(folio)
  folio_test_clear_hwpoison()
                                    if (folio_test_hwpoison(folio))
                                      <-- false, skips teardown
                                    free_frozen_pages()
                                      <-- poisoned folio back to buddy

Once unpoison_memory() clears PG_hwpoison on the head page without draining
raw_hwp_list, __update_and_free_hugetlb_folio() skips
folio_clear_hugetlb_hwpoison(), leaks the raw_hwp_page entries, and can
return the poisoned high-order folio to the buddy allocator (or trigger
bad_page() for nonzero private when page checking is enabled).  Even without
unpoison_memory(), a poisoned tail page does not yet have PageHWPoison() set
when memory_failure() returns 0.

[ ... ]

> @@ -2150,12 +2146,8 @@ static int try_memory_failure_hugetlb(unsigned lon=
g pfn, int flags)
>  	 */
>  	if (res =3D=3D MF_HUGETLB_FREED) {
>  		folio_unlock(folio);
> -		if (__page_handle_poison(p) > 0) {
> -			page_ref_inc(p);
> -			res =3D MF_RECOVERED;
> -		} else {
> -			res =3D MF_FAILED;
> -		}
> +		res =3D dissolve_free_hugetlb_folio(page_folio(p)) =3D=3D 0 ?
> +			MF_RECOVERED : MF_FAILED;
>  		return action_result(pfn, MF_MSG_FREE_HUGE, res);
>  	}

[Severity: Medium]
Does dropping page_ref_inc(p) here and in me_huge_page() break
page_is_unmovable() for contiguous allocations?

With __free_pages_prepare() leaking the dissolved folio after clearing its
compound metadata, every page in the folio -- including the raw HWPoison pa=
ge
-- is left outside the buddy allocator with refcount 0.  page_is_unmovable()
returns false immediately whenever !page_ref_count(page) is true, before
checking PageHWPoison().

Previously page_ref_inc(p) kept page_ref_count(p) =3D=3D 1 so
pfn_range_valid_contig() failed fast.  Now non-CMA contiguous allocations
such as alloc_contig_frozen_pages() in ZONE_NORMAL scan the leaked pages one
by one under IRQ-disabled zone->lock, isolate the range, run
drain_all_pages(), and migrate live pages before test_pages_isolated() fails
with -EBUSY on every subsequent attempt.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 15ff5c1feef4f..031163c1da41e 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -1418,6 +1421,13 @@ static __always_inline bool __free_pages_prepare(s=
truct page *page,
>  	page_table_check_free(page, order);
>  	pgalloc_tag_sub(page, 1 << order);
> =20
> +	/*
> +	 * Keep the whole folio out of the buddy allocator
> +	 * when any page is HWPoison.
> +	 */
> +	if (unlikely(has_hwpoisoned))
> +		return false;
> +
>  	if (!PageHighMem(page) && !(fpi_flags & FPI_NOLOCK)) {

[Severity: High]
Will leaking the whole high-order folio cause offline_pages() to livelock?

By the time __free_pages_prepare() returns false, PG_head and tail
compound_head have been cleared, leaving all healthy sibling pages with
refcount 0 and none of PageBuddy(), PageHWPoison(), or PageOffline() set.

When offline_pages() runs on a memory block containing such a leaked folio
(or a free HWPoison HugeTLB folio that offline_pages() itself dissolves via
dissolve_free_hugetlb_folios()), page_is_unmovable() treats those zero-count
pages as movable so start_isolate_page_range() succeeds.  However,
__test_page_isolated_in_pageblock() breaks on the first leaked sibling page,
so test_pages_isolated() returns -EBUSY on every iteration of the unbounded
loop in offline_pages().

Because offline_pages() holds mem_hotplug_lock for write, pcp_batch_high_lo=
ck
via zone_pcp_disable(), and lru_cache_disable(), this stalls memory hotplug
and PCP operations system-wide until interrupted by a signal -- or
permanently when called from a kernel workqueue such as
virtio_mem_bbm_offline_and_remove_bb().

[Severity: Medium]
Does rejecting poisoned high-order folios break soft_offline_page() on free
poisoned HugeTLB folios?

If an earlier memory failure left a poisoned HugeTLB folio on
hugepage_freelists (for example after dissolve_free_hugetlb_folio() failed
due to !available_huge_pages(h)), PG_hwpoison is only set on the head page.
When soft_offline_page() later targets a tail subpage of that folio,
PageHWPoison() is false, get_hwpoison_hugetlb_folio() returns 0, and
page_handle_poison() calls __page_handle_poison().

dissolve_free_hugetlb_folio() then dissolves and leaks the folio via this
return, so take_page_off_buddy() always returns 0.  soft_offline_page()
retries get_hwpoison_page() on the leaked non-buddy page, runs three
shake_page() retries, logs an unhandlable page error, and returns -EIO
without marking the target tail page poisoned.

[Severity: Medium]
What happens if a second memory error hits a healthy sibling page of a leak=
ed
high-order folio?

Those sibling pages are left with refcount 0 and no PG_lru, PG_hugetlb, or
buddy state, so HWPoisonHandlable() rejects them with -EBUSY.  get_any_page=
()
exhausts three shake_page() retries, logs an unhandlable page error, and
returns -EIO, causing memory_failure() to report MF_MSG_GET_HWPOISON /
MF_IGNORED and return -EBUSY instead of 0.

Because memory_failure() returns non-zero, x86 MCE handlers such as
uc_decode_notifier() skip set_mce_nospec(pfn), leaving the newly poisoned
page mapped present in the kernel direct map where speculative accesses can
trigger further machine checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212000759.1879=
770-1-jiaqiyan@google.com?part=3D1

