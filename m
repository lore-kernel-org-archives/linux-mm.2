Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 361D3606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKWFGtbv
Received: by kanga.kvack.org (Postfix)
	id 5AB446B05B6; Fri,  4 Dec 2026 08:29:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55C896B05B8; Fri,  4 Dec 2026 08:29:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 498BD6B05B9; Fri,  4 Dec 2026 08:29:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 253266B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:29:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B8073A0404
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:28:59 +0000 (UTC)
X-FDA: 85506381198.01.27D2F79
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 119AFC0014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:28:57 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eKWFGtbv;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390938;
	b=Qs5DATADVmoNoPTphmLlfKxGthBPr7PD7ugTSvaBhgoK0AYZ2NKr5JXjE/WpkY5EDQTFIA
	mz8kf1DJOr9Npjy0T4qq9CjVdWNGL9JWycH4LBqg0Ob4uApOdjYo0sWxQgwas3ZPBSCZ/Q
	g5n+s7gbQWoymhb7JvwbYiwatsD0Dfc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390938;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cKzuTOPYFUTq53LtSi3OsEYoUwn7YD76XHK3ownjdII=;
	b=HAMsQlJz0nFQ5Zt1QXRHoNU+12Yf7ebq/ZN8vB2O5Q2B6hPzY7tLSI0HJFUezWa3xagmtR
	XOvo5PL/q4NqRiM2QH5ruhjtFcLJruXc3JvgOpBpVFgPkx1FKnFza8PVOeuJ7gUfMdY8el
	4/Neo4S9I8PSapgztd2JV/49oe/iD0M=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eKWFGtbv;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4DF1741724;
	Fri,  4 Dec 2026 13:28:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36641F00897;
	Fri,  4 Dec 2026 13:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390937;
	bh=cKzuTOPYFUTq53LtSi3OsEYoUwn7YD76XHK3ownjdII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eKWFGtbvem2wFdaVGR36bBMvps1KHnznZKMKQt4s2MpQoHUPgGA1Q36jISnghPVgC
	 bIJWCoKjYjAtEvOCEenGKZZGBOdGrWES9HG4fgD/4xde4pTOvz1/O7929zNN9O5vTU
	 D0dRtxJwlkxpwNYkGdS5PQuQnasGFnvbPMuRb49kELYd6JJPSguFxRNes4xLltU2+L
	 NfRUGW9dkcx2dyLjHzUorWGxCjX6XQ7UhS9Uggbb1Bs4zWoDrHjCgQHMNklx19mp4v
	 vbjlkJ3F7fy0SVIybRa0fumE+6VHUVX9xd5q7jvfjHQmH7FvBYQQUVR3QXIQ6DRfBA
	 aqQddZeoz5amQ==
Message-ID: <sashiko-outbox-249866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap
 restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Mike
 Rapoport" <rppt@kernel.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Joao Martins" <joao.m.martins@oracle.com>, linux-mm@kvack.org
In-Reply-To: <20261204122056.85384-1-songmuchun@bytedance.com>
References: <20261204122056.85384-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 13:28:56 +0000
X-Stat-Signature: 5yhyxkz317pmap7aunqxk5yba8goae1q
X-Rspam-User:
X-Rspamd-Queue-Id: 119AFC0014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796390937-560301
X-HE-Meta: U2FsdGVkX1+Guzm7/4M7ffhcnMGY+rJcTNNKgGotqchwnlSOH9VVSGWQ2Sya7qcnDhZ3Mh2DAKiIH/QcCGKlzq7YtGC6xxrA0SJpghO1OrRtuoXlGjNXNjsWERVZP3Ix453zM0c1sWONTn5M2WovtoRgTQFuClYkV+n0azgPpLN0S+LydW2vpV1NbEdLVxE5f0F9Wd5OjoKgpX2f4WShEsPNFpoRN5oM/k73XH6auHpFLrHw24hgge7QxTtkV2zA/uVZAdC5vBUV9Rk5vyFscbY4R7z9KZcH4egBINPShZ/9Q3/N37n7Oim37zHxAVx6/XlSZmKqzQ2t0/ETIIf3hLRATsnJdz4dC2m1dIAoS4JsOxV4HoTDrBDvu4SAnLdze/C3Rv4REVKDB2sExulPc83RATn+MPfUE3k/TCZ4Ozn3MXPftod/vb/R55PKWMmxBbH1xhBKKCLWiC+yijDHsECr6sq9LLGXlTgqjN1dPprAc3ENbwue5LjQCWVOcrdfEAbdM2WSNu3+k4hxEogp1295cGB3gF2rdu7KZf8Av5a54WUS6GHVOx3sQEC2wFbWdC0z5lFppCnLJjQyMVjTAy5y5aeUPdZK6RMrrjtWExpVOyBgpbvWighidZN8F/FuwPQXb1a953iEBXI3wz0YZoZxSE8QI66KMQl0bHSbhCuKT6WyNf3YLxHwT3IM/DxB9x4zgmjvKFNGxetcWvhiYqFh/L3xVvwH+jGpg4tDfJhdO8X3Vd5KZHevc9CxHCWmSkrjnRKn4ykkiU/ZXdUcZgtYR4Dd1lRmT3KU/GMVou10sBCd5mow0BOSPerW061uFJX8JkcboNIO7ZtBqQMYDnlXBCZ7/i2W4M28VipwFmmPRy7OZISfQLLoZIVlXnHn7kkBVkTN13vcSSeEr/cAFY2I6I63iTBTt7NTDNdJrOP//UdggPxXqC4N0WhQW8igKyDs4aGhBWJsy3PsH8O
 n15jH4+o
 /enqojljQP2GBBAz8noCkNuo8B/FNebUaHwQe3VLbXYfq9TgegMJo9z+hItTVD8hrfYgmzxIHLODuCgNoJhOjKwnxqL8mQN7N90c3DeHC65cs4akzwAYEkTS7cVGKrGiLSmH9Puh2qLSOCWkk6gla669OeRjy1cNEx+3w+6gnkaR1sOmxItumX6sj9MDUi/ZU94jZ/FSFL+khUrfl9/lJKu+u2RoXwrOjg8LMLjWtcZMG4LtTwnXqWyaMLt6z3CnfxrEbPMnVY7QM8ZOmK3o+7w43I74bbrELgRWcO+xOTIoPVA37eeIrXVO6MCv0bhdrVtFmZMsN3nYj9NJD6QX9aROymtd+91FuV+cpUHo8ZCXU2vSWkwUxSJoE2x+B/kJrrPRZQ3tlixsf6/s6J4yxsvcKIZRp0KrjmvFv8Ind8vVWx1Q5XuclYEfpBe8t3YPrKMGiEOSf5v/7scXLLG1ITSf6cfY1CAB4cy6Yr58jo/iApAUW6JdRse/qhau2dR/qSwxV3YWZNAYDGMtZ20vWyhV02yK1xfKrOYAW0tPxEpLcx9BQFJWer43aBF1Ujf233tJnAolkotZIijRO8XD8sXAUMbol9guIyKjiNwRb3OH0A01BW9h6KIcj1g2jtmnzAMYFe/IFhBkvLmdl+JqpTpx7clAlbM/Vwm9ztxnQd69hmQJNcF+dtufn0VBg7EEiAmvWXP4DQUrMkWhDzfvh5mDWy1a3CBza4P7jshpa8nQI3rx3LjvvQTpaG0yByhIkuwDdDjtGN1a8fH12fbvA1q7WiE7Y3+wN4wcJkSjwHxGnKwI+l1+0XanyWKHGZrruS1yXP2u0J7ZXaY3QqogvkAlpndaNyckn7gtqzPB8kwjqmGpY6qZb59Y31SE8Z/L4wQ7gPYXp6bWpOdTd1z1eUMfmUfjW0LF9pkaEtfthgeSwL9zfMVl7SFBCog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm/hugetlb: fs_reclaim deadlock on vmemmap_remap_rwsem via
  shrinkers
- [High] mm/memory-failure: folio_clear_hugetlb_hwpoison() sleeps in
  atomic context
- [High] mm/memory-failure: recursive vmemmap_remap_rwsem deadlock in
  hwpoison path
- [Medium] mm/hugetlb_vmemmap: vmemmap_remap_rwsem held across batched
  GFP_KERNEL allocs
- [Medium] mm/hugetlb_vmemmap: unconditional vmemmap_remap_rwsem lock on
  empty restores
--

commit a61abe88805bf09f0b488bd7991e61609b7ee6c4
Author: Muchun Song <muchun.song@linux.dev>

mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore

This commit hoists the vmemmap_remap_rwsem read lock out of
vmemmap_restore_folio() into hugetlb_vmemmap_restore_folio() and
hugetlb_vmemmap_restore_folios() so it stays held through the final TLB
flush, and takes the write side in folio_clear_hugetlb_hwpoison().

> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 336b1405cd6a3..66bfd46de2891 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c

[ ... ]

> @@ -391,13 +394,14 @@ static int vmemmap_restore_folio(const struct folio=
 *folio, unsigned long flags)
>  	int ret, nid =3D folio_nid(folio);
>  	LIST_HEAD(vmemmap_pages);
> =20
> +	rwsem_assert_held(&vmemmap_remap_rwsem);
> +
>  	start +=3D VMEMMAP_OPTIMIZATION_SIZE;
>  	ret =3D alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SI=
ZE,
>  				      nid, GFP_KERNEL);
>  	if (ret)
>  		return ret;
> =20
> -	guard(rwsem_read)(&vmemmap_remap_rwsem);
>  	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
>  }

[Severity: High]
Can holding vmemmap_remap_rwsem across alloc_vmemmap_page_list() deadlock in
direct reclaim?

Moving the lock above alloc_vmemmap_page_list(..., GFP_KERNEL) establishes a
vmemmap_remap_rwsem -> fs_reclaim dependency, while
folio_clear_hugetlb_hwpoison() now takes vmemmap_remap_rwsem for write.
Under direct reclaim, a shrinker that unpins user-pinned hugetlb folios can
drop the final reference to a poisoned non-HVO folio and synchronously take
the write lock:

hugetlb_vmemmap_restore_folio()
  down_read(&vmemmap_remap_rwsem)
  vmemmap_restore_folio()
    alloc_vmemmap_page_list(..., GFP_KERNEL)
      <direct reclaim>
        i915_gem_shrinker_scan()
          ...
            unpin_user_pages()
              folio_put()
                free_huge_folio()
                  __update_and_free_hugetlb_folio()
                    folio_clear_hugetlb_hwpoison()
                      down_write(&vmemmap_remap_rwsem)  <-- deadlock

This hangs the reclaiming task on vmemmap_remap_rwsem and triggers a lockdep
fs_reclaim circular dependency splat even across separate tasks.

> @@ -435,6 +439,7 @@ static int __hugetlb_vmemmap_restore_folio(struct fol=
io *folio, unsigned long fl
>   */
>  int hugetlb_vmemmap_restore_folio(struct folio *folio)
>  {
> +	guard(rwsem_read)(&vmemmap_remap_rwsem);
>  	return __hugetlb_vmemmap_restore_folio(folio, 0);
>  }
> =20
> @@ -458,6 +463,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head =
*folio_list,
>  	long ret =3D 0;
>  	unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
> =20
> +	guard(rwsem_read)(&vmemmap_remap_rwsem);
>  	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
>  		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
>  			ret =3D __hugetlb_vmemmap_restore_folio(folio, flags);

[Severity: Medium]
Will holding vmemmap_remap_rwsem across the entire batch loop stall writers
and cause a reader convoy under memory pressure?

alloc_vmemmap_page_list() allocates up to 4,095 pages per 1GB folio with
GFP_KERNEL | __GFP_RETRY_MAYFAIL, so bulk callers such as
set_max_huge_pages() can hold the global rwsem across prolonged reclaim and
writeback stalls.  While held, any queued writer such as memory_failure() ->
try_memory_failure_hugetlb() -> get_huge_page_for_hwpoison() blocks and, due
to rwsem fairness, stalls all subsequent readers system-wide.

Since vmemmap_restore_folio() skips the head page where
HPG_vmemmap_optimized lives, deferring
folio_clear_hugetlb_vmemmap_optimized() until after flush_tlb_all() with
appropriate memory ordering would close the race without holding
vmemmap_remap_rwsem across allocations or locking
folio_clear_hugetlb_hwpoison().

[Severity: Medium]
Does this acquire the global vmemmap_remap_rwsem on empty or non-HVO
restores?

Hot paths like hugetlb_vm_op_close() and hugetlb_unreserve_pages() reach
hugetlb_vmemmap_restore_folios() via return_unused_surplus_pages() ->
update_and_free_pages_bulk() without checking list_empty().  In persistent
pool setups with no surplus pages, every hugetlb unmap or unreserve now
bounces the global vmemmap_remap_rwsem cacheline and sleeps behind any
queued writer.

> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> index 227148d116dd9..32d13d216543c 100644
> --- a/mm/memory-failure.c
> +++ b/mm/memory-failure.c
> @@ -2023,6 +2023,8 @@ static unsigned long folio_free_raw_hwp(struct foli=
o *folio, bool move_flag)
> =20
>  void folio_clear_hugetlb_hwpoison(struct folio *folio)
>  {
> +	guard(vmemmap_remap)();
> +
>  	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
>  		return;
>  	if (folio_test_hugetlb_vmemmap_optimized(folio))

[Severity: High]
Can folio_clear_hugetlb_hwpoison() now sleep in atomic context?

guard(vmemmap_remap)() calls down_write(&vmemmap_remap_rwsem), but
folio_clear_hugetlb_hwpoison() is called from free_huge_folio() via
update_and_free_hugetlb_folio(h, free_folio, true) ->
__update_and_free_hugetlb_folio().  When a poisoned folio is not
vmemmap-optimized, update_and_free_hugetlb_folio() bypasses free_hpage_work
and runs inline even from atomic callers such as hugetlb_fault() under
vmf.ptl or bio completion in blkdev_bio_end_io_async() ->
bio_release_pages() -> folio_put().

This triggers a sleep-in-atomic bug, or a hard lockup if the interrupted CPU
already holds vmemmap_remap_rwsem.  At __update_and_free_hugetlb_folio(),
the folio is already removed from the pool and restored, so the lock is only
needed for the try_memory_failure_hugetlb() caller.

[Severity: High]
Is there a recursive write-lock deadlock on vmemmap_remap_rwsem when
get_huge_page_for_hwpoison() drops the last reference to a folio?

get_huge_page_for_hwpoison() holds guard(vmemmap_remap)() across its
out_unlock path, where it calls folio_put(folio) when count_increased is
true (for example, on concurrent madvise(MADV_HWPOISON) calls against an
already-poisoned non-HVO surplus folio):

get_huge_page_for_hwpoison()
  guard(vmemmap_remap)()                  /* down_write */
  hugetlb_update_hwpoison()               /* PRE_POISONED -> out_unlock */
  folio_put(folio)
    free_huge_folio()
      __update_and_free_hugetlb_folio()
        folio_clear_hugetlb_hwpoison()
          guard(vmemmap_remap)()          <-- self-deadlock

This permanently deadlocks the task while holding mf_mutex, stalling all
subsequent memory-failure handling and hugetlb vmemmap operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204122056.8538=
4-1-songmuchun@bytedance.com?part=3D1

