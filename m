Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47E23606A33C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFqCMd2v
Received: by kanga.kvack.org (Postfix)
	id 65EC16B00EF; Tue, 15 Dec 2026 05:43:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6354E6B05B1; Tue, 15 Dec 2026 05:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54BD46B05BD; Tue, 15 Dec 2026 05:43:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2ED786B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:43:33 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C220DA8EF9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:43:32 +0000 (UTC)
X-FDA: 85545881064.07.AEF0A40
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0CF3CA0011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:43:30 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WFqCMd2v;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331411;
	b=62thCCxrT2jqGd6xH4H4ROtHhLB+Jz6DuMU9b8KV6sAL4GOya+ANqUH4P/KuXHSl1mhIyw
	C3oDw/UzLt5TKojree+W39RIcPeKVO8ZVSypqHJ4OK76cmajs1LJKhzIlP4A4CHqv7f+Ms
	e0CTAZKqusg6uqCLJZYwlPJf6qb9uNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331411;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vETwkK1Ca9FZ3xOEIC6j/5FFKruB9QJlfTYaDu8PAtI=;
	b=BAmduRZLiPAmRLbY7qLhsBkOvhu1MJ1OXHR3Y+YAn4EhEQV87dh4UOymgj5f9pTn5O6M7h
	ixgGbLRrGO4VWlUVoaAIioEkrcec6YGjQB2RCi9SqbmVyRg5ct4BJcc6wswLmQEfFyMggb
	JTOjAVj8Drxs8uavKlOVNaWXBCDXC10=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WFqCMd2v;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EAA7400F7;
	Tue, 15 Dec 2026 10:43:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E2E1F00936;
	Tue, 15 Dec 2026 10:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331410;
	bh=vETwkK1Ca9FZ3xOEIC6j/5FFKruB9QJlfTYaDu8PAtI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WFqCMd2v1ntIqhlE249LyWHOUbEzXv8s5NDUivShgqawmCj2xpEr8DACXAXSjk0We
	 OpCIzeZhTlWb9Xx69lEOBQvBImCgrKmGCUGHV9ruvyUGZwhWEGQgCbqwFjl1Mn9cn6
	 dO12XHUqmZh1PsIkr3p+zdWXLfPa8zdTWzNh60woblQOX+FSOL/8KW883jXROHcX3j
	 rcXShzNDvoF12g8PUSkoh+PM5l4KywfF0AtDD3HPEjDIauMM6ckMRhHgqQqBx9LSnt
	 w+mTrUXYD60a8n0iQfoU7GAaIWrvccIa5jQyzUEAcSoE2g9tcGti+fTbC/q7lSG5ww
	 Qsnkrcn9oujpg==
Message-ID: <sashiko-outbox-270411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] ksm: add only_merge_zero_pages to merge only
 empty anonymous pages
Reply-To: sashiko-reviews@lists.linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev, david@kernel.org, linux-mm@kvack.org, "Jinjiang
 Tu" <tujinjiang@huawei.com>
In-Reply-To: <20261214104219.403744-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
 <20261214104219.403744-1-xu.xin@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:43:29 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0CF3CA0011
X-Rspam-User:
X-Stat-Signature: y71otwapcy3cikqdcfxosckukhho6t17
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797331410-323970
X-HE-Meta: U2FsdGVkX18/xtbd8AmOeJAEwxJAkP072DoXDa9iX1smgLCKEz2krEaHkNaLXHSjgHgGaFGI0Dsm1svaJLWWlA4y/NbYfw6BRDca3N60v6dEjHLlssapZvBeWG+fj3x2Iuag/3op9yCOqXaom6J/5Lmpq23AU27vtZL2yW4yMDbDJPbwk6YXK4QdH3FmGCJRgbmFvmtgHI3+vF1AgS+HfCyp3Wwh9PlpNoFO9oKA5xS9p7QvZP+Hd7fKPl/8Szmw9ZFuV4on98WosZhXiB72ppDA1iQJ7Wvs5UMJ/9vJMFTIX0BDUUt7L+P/Nkc+qJzxp2wdYsojfHxcdmsZDP/ASCG5q3rv3eC6fPwxyy9xKryAehxJmCwSSkxbcIDbwvjC4Ns7FAJUUvTWGCc9ztaZoaD4JxyR0KoP1lngqGIge8HAWFiYA44Y1NxGSQt9AY+o9F76K7Exf3I57o13FDYkLTaqMRtN+xKaN38RJKAoEs5NUc+5b3KsoeZUH+vza8PyqM457CIMeRlu8Z1MrO/KTDfgkMSx4SaRH50L+aDwi6v9g4NDvnE3S3ov0B1TyvnFcy6a3VbS/ufsvk/8U5ZZCNJrVUxBj0ewn59s5Tgy1CzgBC5NLFSSPnj9A84eQgSOSuvp7826nIxrCB8Vg9+rEYiRZpeu9nLyUeihaG2iDMDFqCH61+eA2xzryvgUIAMMsbVPPP/EcXZumbRDTie90BSZRMKFMWospcFForAqBvs1aEE/pqGEjLaIIsSR7g2I5EIPAFvrEvHO3/13NIg4trRGsy+so9O/0+5Dvd0YeIlphqHyoAyfYuxJ4Q1GuWRn3ku+qrXttR3AYHpIuYpY0k0Hv5SU7Onar5Dlx0ozbVqwcDQNlrPU0jn98z1PNzcbkV70tHdHRI8DtZcWPm+ll/EKRhj9BTu8wJa0BNXaI/ze8Bwuve7wQ0QhYI43UGlNu5yg4gmEsV1xOYhetae
 ACkukVIo
 BDsfcSLUoyOfiI6ieoa8SstiEMzdhe/k/oUTLMInqVLR0pLtipuvcxQq7rrelDsiLBo3JbU9TNYWtW2TOr5j+8BgofWn7YOBESFyXoeNrbX8oz5EbG9su39Xj/ioEtsn0kNOOK3iJQ39jjQdY+DSBkDEH4FqCCw1stgCqBakY7WP6XQT4j/H3hah1eZBDB0uIVrzy0eLTWDdi7zco7Nec9QOX/Tu5x5tTwUmygjo0RlVdtLvaWwjNnMdnVl+QzaPyRfCBdbbGmbP/ISCKbPW/+ATmroqZxDq8hNQfiCzTM/aBxX0BiBq3IFTgUblFiAAklIkV90hLj6IEO04MMUlkcVEZrXg8xXbKLDsTBHTE1AcGYJvz4pxvo7l27sw0quwnvGxvUpL9qQ7U/xeyjHwzw1NccffrU3CY4fwB9cM+jaP8Sko7lKh7JaUaDFIwPyUlIxvTdHqrIdv8mOtDB39w+O9SJsPhd9LoIQWwEvuf1oNJmKoaQ8M6j3flqiX4xzVbs4Gs3c5uCbhxoKX2C5EJ83DEjZTJTjBAJAUeo1OxA+Px4g/bOLHDulSMs+QvcMoOCfDvd/uXK0NZlvcjqjsbtEpN/XyllR9JXnTsCfH58DGDmAeOKts9q80wQg4J9/kazCZ643ceFHb6Ws1eZghrN2LKTjSh1XlgUgxdy8CKz579VPOPs4dmw7rR6zEokszLKAufRB4j4nelWhbjxkllGNToJtFOxCJBYQdltfEnlmHyJvViF8a5JRVn4+rT7RdgYc69QMRJO3C8KoBP/KvOL/cvSEJ0S6Zv8s76
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] mm/ksm: scan_get_next_page() seqnr increment triggers
  BUG_ON(age > 1)
- [High] mm/ksm: scan_get_next_page() frees mm_slot without draining
  rmap_list
- [Medium] mm/ksm: live only_merge_zero_pages enable leaves KSM state
  unpruned
- [Medium] mm/ksm: use_zero_pages_store() ignores latched
  ksm_scan_zero_mode
- [Medium] mm/ksm: first-scan zero merging splits THPs and causes COW
  thrashing
- [Medium] mm/ksm: scan_get_next_page() bypasses smart_scan and bounces
  mmap_lock
- [Medium] mm: ksm: scan_get_next_page() rescans KSM folios that cannot
  be zero-merged
- [Low] docs/ksm: ksm.rst omits EINVAL and smart_scan/stability bypass
- [Low] mm/ksm: commit message contradicts rhashtable and checksum
  behavior
- [Low] mm: ksm: scan_get_next_page() duplicates
  scan_get_next_rmap_item() loop
--

commit 0805b05f900a2e673cd1c8547962d2d81d402d93
Author: Xu Xin (vivo) <xu.xin@linux.dev>

ksm: add only_merge_zero_pages to merge only empty anonymous pages

This commit adds the /sys/kernel/mm/ksm/only_merge_zero_pages sysfs knob so
that ksmd can scan anonymous pages and merge only zero-filled pages with
the kernel zero page without maintaining stable or unstable tree entries.

> Both store handlers take ksm_thread_mutex
> around their check-and-set so that a concurrent write to the two
> attributes cannot leave use_zero_pages=3D0 and only_merge_zero_pages=3D1,
> a state in which ksmd would scan and checksum pages but never merge
> any.

[ ... ]

> skipping
> the tree operations for data-bearing pages reduces both the CPU time
> and the rhashtable memory footprint of ksmd.

[Severity: Low]
Are these two descriptions in the commit message accurate for the current
implementation?

In ksm_scan_zero_mode, ksm_do_scan() neither computes checksums via
calc_checksum() nor checks ksm_use_zero_pages; it compares directly against
ZERO_PAGE(addr) and calls direct_merge_with_zero_page() unconditionally.

Also, mm/ksm.c does not use an rhashtable; its tree memory footprint comes
from the rmap_item and stable_node slab caches backing the red-black trees
(mm_slots_hash is a fixed-size hashtable).

> diff --git a/Documentation/admin-guide/mm/ksm.rst b/Documentation/admin-g=
uide/mm/ksm.rst
> index 079db28bfc5b4..80d0580348973 100644
> --- a/Documentation/admin-guide/mm/ksm.rst
> +++ b/Documentation/admin-guide/mm/ksm.rst
> @@ -131,10 +131,41 @@ use_zero_pages

[ ... ]

> +only_merge_zero_pages
> +        specifies whether ksmd should only merge empty (zeroed)
> +        anonymous pages, with the kernel zero page, and skip the stable
> +        and unstable trees entirely for pages that carry data. This
> +        requires ``use_zero_pages`` to be 1; it cannot be enabled while
> +        ``use_zero_pages`` is 0, and ``use_zero_pages`` cannot be turned
> +        off while it is enabled (the write fails with EBUSY).

[Severity: Low]
Does this documentation match the actual errno and scanning behavior?

only_merge_zero_pages_store() returns -EINVAL when use_zero_pages is 0,
whereas only use_zero_pages_store() returns -EBUSY, so appending "(the
write fails with EBUSY)" to the compound sentence omits EINVAL.

It also omits that zero-only mode bypasses smart_scan backoff and normal
KSM's two-scan checksum stability check, merging zero pages on their first
scan.

> diff --git a/mm/ksm.c b/mm/ksm.c
> index bf8ef2df1d040..db05db9803149 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c

[ ... ]

> @@ -2941,6 +2965,98 @@ static struct ksm_rmap_item *scan_get_next_rmap_it=
em(struct page **page)
>  	return NULL;
>  }
> =20
> +static struct page *scan_get_next_page(struct mm_struct **mm,
> +				       unsigned long *addr)
> +{

[Severity: Low]
This isn't a bug by itself, but scan_get_next_page() duplicates nearly the
entire body of scan_get_next_rmap_item() (cycle start/stop, mmap_read_lock,
ksm_test_exit, VMA/page iteration, cache flushing, and slot advancement)
while diverging on cleanup invariants and leaving an unused local folio
variable.  Sharing the common traversal logic or extracting helpers would
keep the two paths in sync.

[ ... ]

> +		while (ksm_scan.address < vma->vm_end) {
> +			struct page *tmp_page;
> +			struct folio *folio;
> +
> +			if (ksm_test_exit(*mm))
> +				goto no_vmas;
> +
> +			tmp_page =3D ksm_scan_vma_next_page(vma, ksm_scan.address,
> +							  &ksm_scan.address,
> +							  &folio);

[Severity: Medium]
Does scan_get_next_page() needlessly rescan already-merged KSM folios on
every cycle?

ksm_next_page_pmd_entry() returns KSM folios because folio_test_anon(folio)
is true, and scan_get_next_page() ignores the returned folio without
checking folio_test_ksm(folio).  For any all-zero KSM stable page created
while use_zero_pages was 0, ksm_do_scan() compares 4KB, calls
direct_merge_with_zero_page() (reacquiring mmap_read_lock and looking up
the VMA), and try_to_merge_one_page() rejects it with -EFAULT every cycle.

Skipping folio_test_ksm(folio) in ksm_next_page_pmd_entry() or
scan_get_next_page() would avoid this wasted work.

> +			if (tmp_page) {
> +				flush_anon_page(vma, tmp_page, ksm_scan.address);
> +				flush_dcache_page(tmp_page);
> +
> +				*addr =3D ksm_scan.address;
> +				ksm_scan.address +=3D PAGE_SIZE;
> +				mmap_read_unlock(*mm);
> +				return tmp_page;
> +			}

[Severity: Medium]
Can this defeat ksmd's CPU optimization by bypassing smart_scan and
bouncing mmap_read_lock on every page?

In normal mode with smart_scan=3D1 (the default), scan_get_next_rmap_item()
skips aged non-zero pages on up to 7 of every 8 cycles under a single
mmap_read_lock without reading page contents or consuming scan_npages.
Here, scan_get_next_page() drops mmap_read_lock and re-walks the VMA maple
tree and page tables for every 4KB anonymous page on every cycle.

On top of that, for every zero page, direct_merge_with_zero_page()
immediately reacquires mmap_read_lock and repeats the VMA lookup even
though zero-page merging never locks a second mm.  On workloads with aged
non-zero RSS, this increases mmap_lock contention and can increase CPU
usage and cycle time by up to 8x compared to smart_scan=3D1.

[ ... ]

> +	if (ksm_test_exit(*mm)) {
> +no_vmas:
> +		ksm_scan.address =3D 0;
> +	}
> +
> +	ksm_scan_to_next_mm_slot(mm_slot, *mm, ksm_scan.address =3D=3D 0);

[Severity: High]
Can this leak mm_slot->rmap_list and cause a use-after-free on struct
mm_struct when a previously scanned process exits?

If a process was scanned in normal mode before only_merge_zero_pages=3D1 was
enabled, its mm_slot->rmap_list holds ksm_rmap_item entries (including
STABLE_FLAG items linked on stable_node->hlist).  When that process exits,
__ksm_exit() sees a non-empty rmap_list and leaves teardown to ksmd.

Unlike scan_get_next_rmap_item(), scan_get_next_page() does not call
remove_trailing_rmap_items(&mm_slot->rmap_list) before
ksm_scan_to_next_mm_slot(), which frees mm_slot and calls mmdrop(mm).  All
rmap_items and their anon_vma references are leaked, and any STABLE_FLAG
rmap_item left on stable_node->hlist retains a dangling rmap_item->mm
pointer, causing a write use-after-free (rmap_item->mm->ksm_merging_pages--)
in remove_node_from_stable_tree() when that stable_node is later removed.

[ ... ]

> +	trace_ksm_stop_scan(ksm_scan.seqnr, ksm_rmap_items);
> +	ksm_scan.seqnr++;
> +	return NULL;
> +}

[Severity: High]
Will incrementing ksm_scan.seqnr here panic at BUG_ON(age > 1) in
remove_rmap_item_from_tree()?

If normal-mode scanning left UNSTABLE_FLAG rmap_items on mm_slot->rmap_list
(at age 1 after the normal cycle finished), enabling only_merge_zero_pages
and completing at least one zero-only cycle advances ksm_scan.seqnr without
draining those items or resetting root_unstable_tree.

When only_merge_zero_pages is later disabled or run=3D2 triggers
unmerge_and_remove_all_rmap_items() -> remove_trailing_rmap_items(),
remove_rmap_item_from_tree() computes
(unsigned char)(ksm_scan.seqnr - rmap_item->address) >=3D 2 and hits
BUG_ON(age > 1).  If 255 zero-only cycles elapse first, the 8-bit age wraps
to 0 and rb_erase() is called on a detached node, corrupting the rbtree.

[ ... ]

> @@ -2948,15 +3064,32 @@ static struct ksm_rmap_item *scan_get_next_rmap_i=
tem(struct page **page)
>  static void ksm_do_scan(unsigned int scan_npages)
>  {

[ ... ]

> +		if (ksm_scan_zero_mode) {
> +			page =3D scan_get_next_page(&mm, &addr);
> +			if (!page)
> +				return;
> +			if (pages_identical(page, ZERO_PAGE(addr)))
> +				direct_merge_with_zero_page(mm, addr, page);
> +			put_page(page);
> +		} else {

[Severity: Medium]
Does merging zero pages on the very first scan split THPs and cause COW
thrashing on freshly zeroed buffers?

In normal mode, cmp_and_merge_page() requires a page's checksum to stay
unchanged across two full scan cycles before calling
try_to_merge_with_zero_page().  Here, direct_merge_with_zero_page() runs on
first encounter with no stability check or accessed/dirty filtering, so
try_to_merge_one_page() immediately calls split_huge_page() on any
containing THP or mTHP and issues two TLB shootdowns.

On the documented target workloads (ART heap zeroing, calloc/memset
buffers), a single untouched zero subpage shatters a 2MB THP or mTHP and
forces immediate COW faults and reallocation when the application writes to
the buffer.

[ ... ]

> @@ -3837,12 +3970,53 @@ static ssize_t use_zero_pages_store(struct kobjec=
t *kobj,
>  	if (err)
>  		return -EINVAL;
> =20
> +	mutex_lock(&ksm_thread_mutex);
> +	if (!value && ksm_only_merge_zero_pages) {
> +		mutex_unlock(&ksm_thread_mutex);
> +		return -EBUSY;
> +	}
>  	ksm_use_zero_pages =3D value;
> +	mutex_unlock(&ksm_thread_mutex);

[Severity: Medium]
Can clearing use_zero_pages succeed while ksmd is still mid-cycle in
zero-only mode?

ksm_do_scan() only refreshes ksm_scan_zero_mode at the start of a new
cycle.  If userspace writes 0 to only_merge_zero_pages and then 0 to
use_zero_pages mid-cycle, use_zero_pages_store() checks only
ksm_only_merge_zero_pages and clears ksm_use_zero_pages, yet ksm_do_scan()
keeps calling direct_merge_with_zero_page() without checking
ksm_use_zero_pages for the rest of the cycle.

This violates the documented use_zero_pages contract and the invariant
stated in replace_page().  Either use_zero_pages_store() should also reject
clearing with -EBUSY while ksm_scan_zero_mode is active, or the zero-only
scan path should check ksm_use_zero_pages.

[ ... ]

> +	mutex_lock(&ksm_thread_mutex);
> +	if (value && !ksm_use_zero_pages) {
> +		mutex_unlock(&ksm_thread_mutex);
> +		pr_warn_once("ksm: only_merge_zero_pages can only be enabled "
> +			     "when use_zero_pages is 1\n");
> +		return -EINVAL;
> +	}
> +	ksm_only_merge_zero_pages =3D value;
> +	mutex_unlock(&ksm_thread_mutex);

[Severity: Medium]
Should enabling only_merge_zero_pages be rejected with -EBUSY while
normal-mode KSM state is still present, as merge_across_nodes_store() and
max_page_sharing_store() do?

Allowing live enabling while rmap_items, stable_nodes, and migrate_nodes
exist leaves those objects unpruned once ksmd switches to
scan_get_next_page(), which omits ksm_prune_migrate_nodes(),
ksm_reset_unstable_trees(), and rmap_list maintenance.  Pre-existing
rmap_items and migrate_nodes stay pinned indefinitely, KSM statistics
become permanently stale, and previously merged non-zero pages remain
shared in root_stable_tree, contradicting the documented guarantee that the
sharing state of data-bearing pages is no longer observable through KSM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103817.4023=
52-1-xu.xin@linux.dev?part=3D4

