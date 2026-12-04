Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BB6F606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=h2LU8OEV
Received: by kanga.kvack.org (Postfix)
	id A57FB6B05BB; Fri,  4 Dec 2026 10:06:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A30186B05BC; Fri,  4 Dec 2026 10:06:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91FA16B05BD; Fri,  4 Dec 2026 10:06:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 670AA6B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:06:16 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ECE891C3C6A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:06:15 +0000 (UTC)
X-FDA: 85506626310.15.4436368
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	by imf15.hostedemail.com (Postfix) with ESMTP id 480DEA0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:06:09 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=h2LU8OEV;
	spf=pass (imf15.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.2 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796396774;
	b=NCck2M9Kbk16G5YOeskGGEAicrmV6Iax6pufiUZTKdY5z/oOsUbF1XmArOQ9Lz/fIBeNq7
	64GV3tfWR0x896N1E7yn2v+Pr97HB4znJ4EVCuL9hJJJ0gFi4J/Pbtifoo0sEp1FgYTv+l
	UKXUkqa9RgYNGM4aFClsJ6Oz0U+6qSM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796396774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nEC8EjmgKUZJQ7p4UP8xGq0tCbLdZynDBqTJBSPxK+k=;
	b=kHQ8QrIdwmmsP42DwJQid2SL8l2tc+VWhmKKBtyDHgpiQNDk9ZcaD4khk4NsLzyr7gY3W6
	chHmqq4TzwFTIMe1xc+J7wYO+eSCHE0eoo4FuOj9IHjuJbmMyD2/fBHNVJbZ7FCRwZMEQH
	xqYx+cJRVp9lpDAEd6rSk0rMOW+ZZ9c=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=h2LU8OEV;
	spf=pass (imf15.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.2 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=OchZQP4T4YX9jK7xbfQcAFdOanRxNGWTxOoY9oHnJOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796396766; v=1; x=1797001566;
 b=h2LU8OEVBjyiaeQCx8j8DLcewMYdHeia5CQPxJfv/ZXzo1U0TiabObMqf95AB5r6IV5Et7q3
 CoPHCQlO5SvNqP8yR4H87i6KGRM6AMIJSaZMfTIq+02DsXqdi0GInHLbFHpOdilf0eE1Vn6OOG+
 +Py6tCxLffJQ12mh6P50dfUQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 85d70a2a86b2c7d7;
	Fri, 04 Dec 2026 15:06:06 +0000
X-Mizu-Trace-ID: 85d70a2a86b2c7d7
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap
 restore
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-249866@kernel.org>
Date: Fri, 4 Dec 2026 23:05:48 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <7F77C8BE-E5AE-494E-AE36-D3905C8C283C@linux.dev>
References: <20261204122056.85384-1-songmuchun@bytedance.com>
 <sashiko-outbox-249866@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: zgbzsrputa6z4hr8asmzq6fpwc4bcjuy
X-Rspam-User:
X-Rspamd-Queue-Id: 480DEA0007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796396769-225281
X-HE-Meta: U2FsdGVkX1/dMHbSyTpxbaq7nO092U34bWzBsUhtKXC1LqXSiunI+4WHFWxaz9zNXGPZnFd91vLs2pv09mhttTfzclcpFive7z/HZwEFS71dMWPCxHb6GPp9cPPCjCbwRYj5gwYGvuKMqXe8C9uhA9+9DCpdJd/OGWUslaxoLNVCN5RGX6268CdtCkFzg5c3TiS9xfcLTZlNVp8ZJJbaTGbdA8O633NxvW6fGw4qLV8jYLDu4mXsgUn1BuoxIqU6DzThk3mCslXS+zzqyeRs9hwz3d9mgiLmyV3WtEtRP4kp9WL74y+WpCXqE/3Vfc6WPAEfH92XjlPrjdwUb6IzN5+Ea/17fhvIOXqpejpwcVRPrVeANgjBeKYWS8rD5YaHDvcClxYeVVDPZH/mpNSpO+LdAt7F6+GSIYos1793hpXbaeY9Do75OQJ6sORyjGk8BLNxTwv7oLLBPuv4aAhyXD1B9JdDKBjZmGAw+MUUCInD+mPI69K9Y+2vVFeKn9BxgT7oK4cXtcDcE5toyLUb4dSZVKSCXZMjf+u9kF77dDGf1exMEf10ekBtPK397JmaUbYqAPT4u5Qp5hF6wIXcDe7tbSc3AF8mzUpjePUiO0hjKcWP+hOy4U++AL7kpWhVn2kMdB0+mFvB3ps5BmKc6OtM0frgLRWCQl5r1yuA8qb0RSoemSb8/pmbXeDb8b9iN2FY20E7OAJTtOuYD7EBcRNR+Ard5hUTVWrVQk1tuxSsKO+IR+MBz9rcL4UByCg8WIcJ5mmsjlhcd08Eeq0v1NigaF2z92F2qHBvxt/ig9/GgeUG1j8W/3WE8wJnw2E4dFGpj2RB6vpj2owRGBenqTVHtjhLk28F9QOB/qsFe7/j1+zWn2Wa3DR91ODp6GnL69Oroc3hHuH47246tRZhzptqW+TEFLRB5c9nFP92y3Cj35bJeGiCZyMlk3V3og753BLfq1bQRboBDX3begk
 haYLJ741
 43ke+MSgTlZFmBdFPBbwfSMBFkNhsaQ8gx4JfB5x3zLqKhfoknj08OzenGZY6W2AtRrjdEqTEAobcXUHp02lRhU7V7x5MoQhdUoFujbP1GyqccEyi4UxAznDK83D23LOyeDLH3lEnaqnlDiDZuyUeGoZ9DdP/rmOzhoYapBvh1ZVeT/CaFWMeH6DnAKGRkK2YiUJWNSg4MQSPfffku0ECFutxhx8yMHmbQi3m5ifrEngd7lrWbZ3NMuDzvi97zXYvy2g/sxcZYWnr6vXHsC7ophaiaj6FNv5A+13r/qGT7wizzUGWVVDY//xoeWQvOpd5NQr5QZlf/2xG5cAMulRMtpHaUqw5/wnd/6oXwYhg524PIhawAKgmDwnnsaenr4AbIzl9U8WtM7vqIlHTqPCN+igsRlc8h2vamawUjtCYdm1vQmGtCdEjQsu0sfOTp70sKV4sTnnR4D3kderYfaxsaNmbYGw9Nd+pKsnFIwi0A8Ymhp3JItN6t4gmflfRb/3RmrtYafxrqLLyfKKUQgWk3tyLEDscg+1JMSl2+BLSHmbU9ukqggYp6DsvA7TFEOmQLiA1dq0UYUpMRSudl7QranP/Ii1UMTCnymj7QatwdBeEINIxF8h2iYiOlcHg7CHzGaS2K2DOJzuFABJngeudb37ZI2b+RZ8vyalZ9kMmmLXqdvqluj0MIupmo24EE5S6QkWdjaaWCkgTzgo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 4, 2026, at 21:28, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 5 potential

That's really awkward.

> issues to consider:
> - [High] mm/hugetlb: fs_reclaim deadlock on vmemmap_remap_rwsem via
>  shrinkers
> - [High] mm/memory-failure: folio_clear_hugetlb_hwpoison() sleeps in
>  atomic context
> - [High] mm/memory-failure: recursive vmemmap_remap_rwsem deadlock in
>  hwpoison path

I'll fix those 3 high issues with following diff:

diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 32d13d216543..4f313881e65c 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2023,8 +2023,6 @@ static unsigned long folio_free_raw_hwp(struct =
folio *folio, bool move_flag)

 void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
-       guard(vmemmap_remap)();
-
        if (folio_test_hugetlb_raw_hwp_unreliable(folio))
                return;
        if (folio_test_hugetlb_vmemmap_optimized(folio))
@@ -2140,7 +2138,8 @@ static int try_memory_failure_hugetlb(unsigned =
long pfn, int flags)
        folio_lock(folio);

        if (hwpoison_filter(p)) {
-               folio_clear_hugetlb_hwpoison(folio);
+               scoped_guard(vmemmap_remap)
+                       folio_clear_hugetlb_hwpoison(folio);
                if (migratable_cleared)
                        folio_set_hugetlb_migratable(folio);
                folio_unlock(folio);

> - [Medium] mm/hugetlb_vmemmap: vmemmap_remap_rwsem held across batched
>  GFP_KERNEL allocs
> - [Medium] mm/hugetlb_vmemmap: unconditional vmemmap_remap_rwsem lock =
on
>  empty restores
> --
>=20
> commit a61abe88805bf09f0b488bd7991e61609b7ee6c4
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore
>=20
> This commit hoists the vmemmap_remap_rwsem read lock out of
> vmemmap_restore_folio() into hugetlb_vmemmap_restore_folio() and
> hugetlb_vmemmap_restore_folios() so it stays held through the final =
TLB
> flush, and takes the write side in folio_clear_hugetlb_hwpoison().
>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index 336b1405cd6a3..66bfd46de2891 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>=20
> [ ... ]
>=20
>> @@ -391,13 +394,14 @@ static int vmemmap_restore_folio(const struct =
folio *folio, unsigned long flags)
>> int ret, nid =3D folio_nid(folio);
>> LIST_HEAD(vmemmap_pages);
>>=20
>> +	rwsem_assert_held(&vmemmap_remap_rwsem);
>> +
>> 	start +=3D VMEMMAP_OPTIMIZATION_SIZE;
>> 	ret =3D alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / =
PAGE_SIZE,
>>     					 nid, GFP_KERNEL);
>> 	if (ret)
>> 		return ret;
>>=20
>> - 	guard(rwsem_read)(&vmemmap_remap_rwsem);
>> 	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
>> }
>=20
> [Severity: High]
> Can holding vmemmap_remap_rwsem across alloc_vmemmap_page_list() =
deadlock in
> direct reclaim?
>=20
> Moving the lock above alloc_vmemmap_page_list(..., GFP_KERNEL) =
establishes a
> vmemmap_remap_rwsem -> fs_reclaim dependency, while
> folio_clear_hugetlb_hwpoison() now takes vmemmap_remap_rwsem for =
write.
> Under direct reclaim, a shrinker that unpins user-pinned hugetlb =
folios can
> drop the final reference to a poisoned non-HVO folio and synchronously =
take
> the write lock:
>=20
> hugetlb_vmemmap_restore_folio()
>  down_read(&vmemmap_remap_rwsem)
>  vmemmap_restore_folio()
>    alloc_vmemmap_page_list(..., GFP_KERNEL)
>      <direct reclaim>
>        i915_gem_shrinker_scan()
>          ...
>            unpin_user_pages()
>              folio_put()
>                free_huge_folio()
>                  __update_and_free_hugetlb_folio()
>                    folio_clear_hugetlb_hwpoison()
>                      down_write(&vmemmap_remap_rwsem)  <-- deadlock
>=20
> This hangs the reclaiming task on vmemmap_remap_rwsem and triggers a =
lockdep
> fs_reclaim circular dependency splat even across separate tasks.
>=20
>> @@ -435,6 +439,7 @@ static int __hugetlb_vmemmap_restore_folio(struct =
folio *folio, unsigned long fl
>>  */
>> int hugetlb_vmemmap_restore_folio(struct folio *folio)
>> {
>> + 	guard(rwsem_read)(&vmemmap_remap_rwsem);
>> 	return __hugetlb_vmemmap_restore_folio(folio, 0);
>> }
>>=20
>> @@ -458,6 +463,7 @@ long hugetlb_vmemmap_restore_folios(struct =
list_head *folio_list,
>> 	long ret =3D 0;
>> 	unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
>>=20
>> + 	guard(rwsem_read)(&vmemmap_remap_rwsem);
>> 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
>> 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
>> 			ret =3D __hugetlb_vmemmap_restore_folio(folio, =
flags);
>=20
> [Severity: Medium]
> Will holding vmemmap_remap_rwsem across the entire batch loop stall =
writers
> and cause a reader convoy under memory pressure?
>=20
> alloc_vmemmap_page_list() allocates up to 4,095 pages per 1GB folio =
with
> GFP_KERNEL | __GFP_RETRY_MAYFAIL, so bulk callers such as
> set_max_huge_pages() can hold the global rwsem across prolonged =
reclaim and
> writeback stalls.  While held, any queued writer such as =
memory_failure() ->
> try_memory_failure_hugetlb() -> get_huge_page_for_hwpoison() blocks =
and, due
> to rwsem fairness, stalls all subsequent readers system-wide.

memory failure path is not latency-critical and rare. So I don't think =
this
needs to be addressed.

>=20
> Since vmemmap_restore_folio() skips the head page where
> HPG_vmemmap_optimized lives, deferring
> folio_clear_hugetlb_vmemmap_optimized() until after flush_tlb_all() =
with
> appropriate memory ordering would close the race without holding
> vmemmap_remap_rwsem across allocations or locking
> folio_clear_hugetlb_hwpoison().

It is not an elegant approach, because it requires traversing the list =
again.

>=20
> [Severity: Medium]
> Does this acquire the global vmemmap_remap_rwsem on empty or non-HVO
> restores?

Will fix it.

>=20
> Hot paths like hugetlb_vm_op_close() and hugetlb_unreserve_pages() =
reach
> hugetlb_vmemmap_restore_folios() via return_unused_surplus_pages() ->
> update_and_free_pages_bulk() without checking list_empty().  In =
persistent
> pool setups with no surplus pages, every hugetlb unmap or unreserve =
now
> bounces the global vmemmap_remap_rwsem cacheline and sleeps behind any
> queued writer.
>=20
>> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
>> index 227148d116dd9..32d13d216543c 100644
>> --- a/mm/memory-failure.c
>> +++ b/mm/memory-failure.c
>> @@ -2023,6 +2023,8 @@ static unsigned long folio_free_raw_hwp(struct =
folio *folio, bool move_flag)
>>=20
>> void folio_clear_hugetlb_hwpoison(struct folio *folio)
>> {
>> + 	guard(vmemmap_remap)();
>> +
>> 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
>> 		return;
>> 	if (folio_test_hugetlb_vmemmap_optimized(folio))
>=20
> [Severity: High]
> Can folio_clear_hugetlb_hwpoison() now sleep in atomic context?
>=20
> guard(vmemmap_remap)() calls down_write(&vmemmap_remap_rwsem), but
> folio_clear_hugetlb_hwpoison() is called from free_huge_folio() via
> update_and_free_hugetlb_folio(h, free_folio, true) ->
> __update_and_free_hugetlb_folio().  When a poisoned folio is not
> vmemmap-optimized, update_and_free_hugetlb_folio() bypasses =
free_hpage_work
> and runs inline even from atomic callers such as hugetlb_fault() under
> vmf.ptl or bio completion in blkdev_bio_end_io_async() ->
> bio_release_pages() -> folio_put().
>=20
> This triggers a sleep-in-atomic bug, or a hard lockup if the =
interrupted CPU
> already holds vmemmap_remap_rwsem.  At =
__update_and_free_hugetlb_folio(),
> the folio is already removed from the pool and restored, so the lock =
is only
> needed for the try_memory_failure_hugetlb() caller.
>=20
> [Severity: High]
> Is there a recursive write-lock deadlock on vmemmap_remap_rwsem when
> get_huge_page_for_hwpoison() drops the last reference to a folio?
>=20
> get_huge_page_for_hwpoison() holds guard(vmemmap_remap)() across its
> out_unlock path, where it calls folio_put(folio) when count_increased =
is
> true (for example, on concurrent madvise(MADV_HWPOISON) calls against =
an
> already-poisoned non-HVO surplus folio):
>=20
> get_huge_page_for_hwpoison()
>  guard(vmemmap_remap)()                  /* down_write */
>  hugetlb_update_hwpoison()               /* PRE_POISONED -> out_unlock =
*/
>  folio_put(folio)
>    free_huge_folio()
>      __update_and_free_hugetlb_folio()
>        folio_clear_hugetlb_hwpoison()
>          guard(vmemmap_remap)()          <-- self-deadlock
>=20
> This permanently deadlocks the task while holding mf_mutex, stalling =
all
> subsequent memory-failure handling and hugetlb vmemmap operations.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261204122056.85384-1-songmuchun@bytedance=
.com?part=3D1


