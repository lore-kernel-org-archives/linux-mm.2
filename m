Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD3EA606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkKo5riu
Received: by kanga.kvack.org (Postfix)
	id 8B7F06B05B4; Tue,  8 Dec 2026 00:44:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 868A06B05B5; Tue,  8 Dec 2026 00:44:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77DF86B05B7; Tue,  8 Dec 2026 00:44:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2DA2A6B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:44:28 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ADEA040BCD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:44:27 +0000 (UTC)
X-FDA: 85519725774.10.9BFB439
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id ECD04140003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:44:25 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkKo5riu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796708666;
	b=l1uThHQtNxYxcqG1lK2FUK1HxCLIxHa52qb8m7RJCoBp4iPGr4H1Z98v43N0BfAC1q40QD
	4sIrOvjsAHc3zygbWIMwUVJZ4RdWhLQe78Iukxk+0HfYceoAA1C8uPV6CTrDLPae914JYl
	btPqKIwqPRHwDNdqqsUhHaItlwX/nNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796708666;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Fpwq9MF2fezq1WMTpi72cp5bfho6Ha3qOoLrVPqJCw=;
	b=rWcywvIH01EyNdomP9qG74JwNNpOZHhRfzdA0uvxhy4OAnJ/1vuiH8quImgsAPXaFoVfvI
	TFc22aymMXPtTnQ2ah9fnq2crxczZPlPH6ZvG3CUrHdIGWtgpaE0gybuZBsmsmEpXvjFAq
	GKDtdSOCz9gzMHrfG+iBM5aKV6cSGoI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkKo5riu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75A8245479;
	Tue,  8 Dec 2026 05:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1DCB1F0092B;
	Tue,  8 Dec 2026 05:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708664;
	bh=9Fpwq9MF2fezq1WMTpi72cp5bfho6Ha3qOoLrVPqJCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YkKo5riuyMbRlruEbVofaIc80DMRx6TRYbkeZ6RrrH4hWEECiQDbq42UqjEQMDkIC
	 O6Vn2ItTbQK9drC8GsofNiz02l4cukbbFF8sxoMXqBx9ljvC4EavMp5lE/3O+cU/Lt
	 S+InIeOPzh8Ocu8m74XBqDBwOdqRo7P2zfrm0E8kP5Ddg9GZcIk6GANU19YgkOjDzR
	 k1rxh0j57LQdx4b8+snX/zrIviEg83TLSFi5cfGkITCCyV7p/QAO44D8IG1BVz6g6z
	 FDhy2sIj7xNLML6sIZ4SOD3DMSWuxY1txrlDbP5jpxQ8P3VGLE9r8wJY2VXbaUhKQI
	 kC7SdmU+tSLgg==
Message-ID: <sashiko-outbox-255823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v0 3/4] mm: Asynchronous hot page promotion - pghot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bharata B Rao" <bharata@amd.com>, linux-mm@kvack.org
Cc: jic23@kernel.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, ying.huang@linux.alibaba.com, dave@stgolabs.net, yiannis@zptcorp.com, kinseyho@google.com, joshua.hahnjy@gmail.com, yuanchu@google.com, linyongting@bytedance.com
In-Reply-To: <20261207054318.416224-4-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
 <20261207054318.416224-4-bharata@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:44:23 +0000
X-Rspamd-Queue-Id: ECD04140003
X-Stat-Signature: ukimfkaa4krdc6ndzfxo54yn6gt7nuuz
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796708665-936702
X-HE-Meta: U2FsdGVkX19X3fc6Edvy+q7H6h97eYBvz/KdGLkps/pKaUEhp0hNodY+iQpgGyfQAduV9NbvKs4Q6+LMSdz2dOsn6UnElydVJ3aroxSCFgigQObQ7qVceGba5ZdZVxock/4ySh2I4esTzoSwb/dc66sdI68tmp/oF8kxb5APSv0i6UWRB0Ng5XLVrf/yLBDLcNqCUIQIvZ9v0drEToEmazWAu+sIKPOIiuiI++NrftZkKn3aWu7SBerypEt72+hKkKjr32vd+WbroRJbOvczZQmFQ6nmzoQoAbVWUrKWXK9ygaa+ytBmN08Tu9/JJvYgdVyOw8/zvZJceQwWQGwXMCn2wkd1UnXMnv4anA6uUPFlZUp16OX/t4aWGd8kBuzxyofm8SV1ZplqwRQ8qgEqLYt9scDpFljifZEK0bTfkLfmcPfjZsEUeIryZeQKHq8gwAJQfbqYbGuoHuJOJ8T6jx/gFi+HRC5SLwJ9BHEpBjhR443ocAz4QCYpEqoWPimrBObjyVXIwRYOLB90e6VSrS588GIyz4t+kF7veH39aRukETQArU371sZ+x1KrqnBjAU7Gc2jS137kXwFW88Q908InO7ZxQMhVsCTZqELJ2etx+O8VnHmMYSsNqfWeWTFBPWE/EyaN6BOZbf2QN/E6O69PmJ/gtFCP9lKR43OkjAfbzr83e+kMC6ZTrD693H3X1qcoclZxpoW8D/FMf9oLR+eCLCflgNY9cH+n5XBOLk3QoBXWV9Y7MKYE5BwLO98neSjMDSiQ3gmZc5sue2TImIZD+qnXoqx8YBJBh4AChnw3Vxu1JEPNOhbS2pTfq1iuqrZgn3gielGR5/Kp/G1lKOQQmupDJVQxoPJlakoKkxcPr9x56IR/okrMR+5EQSW24nmyKg+SzNE3eUAmrB3f4Rz4k/M84xVgJ1nt9OjUfZGw3Sw5ptASUh8sXDiB3N3/ba5VeLa4xhZPey+1zFO
 5PSwybrX
 zjmaCO2iAv2k+e37elUYimlTrbT26AHLtLCvBQmqMvrSd2/FT46W/dJOQhQiiVLVyg4OGM+Ovaz6aogpI17AD4GvXvy7qNj0IWJwO9lZp/vGRqgkvy9BqVQnrPuezYZ26RaqDyypHTsDgj6vgrpw3riWz8JFibmSwxZMJX5f71/jAx7ZpekYNbZlHSlZMBMdWUaHVc/HZ1KlsEa8pT4ksty0zS6sOUfrHXn+qLGxu7uQArAWThnKQYEUjnnc2XVf26JdoOnZkl67m1HC/FFDgd11oWVWyM1Rx0G9LCP8KI2x6hDPeMiEZQJZ040DMEX8cczcen1wKsoPdB3giHzWPt+jaRc91gQ+ghZpidDIC8RczEXD19nw9Jfv/1oJ+azJ7l9Q1DF24JJPkbB48HYtIwBa7D/EIIRIr6tGbgBsgIY3xX2g/Iu/CwmF7oXfbAlTOvRtTPuZXnI+krlH6stftu933cSwGl3DpWh6U9XU0p05Fsuimgh4kymmwebU21NOFR8rXa4gf+ETGJnDHIo6Rcla+42cEFK87k4qgleC8lICng1BVpGzIu+PRHOK2Jz1QeLjzcqKepW0e9K/FyM2+P/KMGgZph2NajbLzaSUEBws7JukRiayVkWTdGFgKTesaTvGrUQHUFRhdIr484BHBZeCr5HPS+1jIgH+YC4Vz2KqeFKxBO97YzG5TAHgNo7SD6d/jWwAHpjfUiVotAXndACwQcb0qvbgBFBTTJAl0GDgzY9tn1MYbYFh8ZHUf5oPePlhxqRfzbDC3XlFCLsxoU4kkVgeLmxT7HqJHmPlPodXLBWhzl3zvE1EP/sSgFgysvbgBRJMQ+tInUxZr3ObGPhL0EQ5zKDY4prIvmGOGGpFl2nOZVgJ8qxkZQzZ8svpKRrQejH22ZpJDpgB1c/qPFK4aGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] mm: kmigrated() bypasses sleep/freezer under load and polls
  when idle
- [Medium] mm: pghot skips sections whose start PFN is outside the node
  or invalid
- [Medium] mm: unpinned batch->memcg in kmigrated_walk_pfns() races with
  reparenting
- [Medium] mm: kmigrated_do_work() missing barrier and torn span read
  stall promotion
- [Medium] mm: pghot_init() starts kmigrated and node notifier without
  get_online_mems()
- [Medium] mm: stale PGHOT_MIGRATE_READY left on skipped PFNs in
  kmigrated_walk_pfns()
- [Medium] mm: lockless pfn_to_nid() in kmigrated_do_work() races with
  memory offline
- [Medium] mm: pghot_setup_hot_map() leaks hot_map for full self-hosted
  vmemmap sections
- [Medium] mm: kmigrated_walk_pfns() takes folio refs on cold PFNs
  before checking phi
- [Medium] mm: unconditional test_and_clear_bit() on cold sections in
  kmigrated_do_work()
- [Medium] mm: missing cond_resched() in pghot_setup_hot_map() and
  pghot_destroy_hot_map()
- [Medium] mm: unconditional PGHOT grows struct mem_section to 48 bytes
- [Low] mm: include/linux/pghot.h misses linux/errno.h for -EINVAL stub
--

commit 43525d3cd9e8e2da44daa063ddaecee44c8ea46f
Author: Bharata B Rao <bharata@amd.com>

mm: Asynchronous hot page promotion - pghot

This commit introduces the pghot subsystem for batched, asynchronous
promotion of hot pages from lower-tier memory nodes using per-section
metadata and per-node kmigrated kernel threads.

> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 72ffb2959c4ff..83b1775a71300 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h

[ ... ]

> @@ -2066,6 +2072,14 @@ struct mem_section {
>  	 */
>  	unsigned int compound_page_order;
>  #endif
> +#ifdef CONFIG_PGHOT
> +	/*
> +	 * RCU-protected pointer to this section's struct pghot_hot_map,
> +	 * which holds the per-PFN migration records and the section-level
> +	 * flags.
> +	 */
> +	struct pghot_hot_map __rcu *hot_map;
> +#endif
>  #ifdef CONFIG_PAGE_EXTENSION

[Severity: Medium]
Does adding hot_map unconditionally under CONFIG_NUMA_BALANCING regress
struct mem_section layout and __nr_to_section() on hot page-free paths?

With CONFIG_VMEMMAP_OPTIMIZATION and CONFIG_PAGE_EXTENSION both enabled
(common on 64-bit distro kernels), adding an 8-byte pointer grows
struct mem_section from 32 to 48 bytes due to __aligned(16).  Under
CONFIG_SPARSEMEM_EXTREME on 4KB pages, SECTIONS_PER_ROOT drops from 128
to non-power-of-two 85, preventing shift/mask strength reduction in
__nr_to_section() (called on every page free via
get_pfnblock_migratetype()) and causing half of all mem_section entries
to straddle a 64-byte cacheline boundary.

When neither option is enabled (such as arm64 defconfig),
sizeof(struct mem_section) doubles from 16 to 32 bytes even on single-tier
systems where hot_map is never allocated.

> diff --git a/include/linux/pghot.h b/include/linux/pghot.h
> new file mode 100644
> index 0000000000000..8d9727f992f45
> --- /dev/null
> +++ b/include/linux/pghot.h

[ ... ]

> +#else
> +/* pghot not built in; request not accepted */
> +static inline int pghot_request_promotion(unsigned long pfn, int nid)
> +{
> +	return -EINVAL;
> +}
> +#endif /* CONFIG_PGHOT */

[Severity: Low]
Should this header include linux/errno.h for the !CONFIG_PGHOT stub?
Without it, any translation unit or standalone header check that includes
linux/pghot.h before linux/errno.h under CONFIG_PGHOT=3Dn fails to compile
with an undeclared EINVAL.

> diff --git a/mm/pghot.c b/mm/pghot.c
> new file mode 100644
> index 0000000000000..484b81f4980a7
> --- /dev/null
> +++ b/mm/pghot.c

[ ... ]

> +		page =3D pfn_to_online_page(pfn);
> +		if (!page)
> +			goto out_next;
> +
> +		folio =3D page_folio(page);
> +		if (!folio_try_get(folio))
> +			goto out_next;

[Severity: Medium]
Can kmigrated_walk_pfns() check hot_map->phi[] before calling
pfn_to_online_page() and folio_try_get()?

As written, scanning a sparsely hot 512-page subsection performs
folio_try_get() and folio_put() on every cold folio before checking
pghot_claim_promotion(), dirtying cold struct page cachelines and causing
speculative refcount bumps that can fail concurrent folio_ref_freeze()
callers (such as split, compaction, or reclaim).  Since
pghot_request_promotion() always writes the record at folio_pfn(folio)
inside the claimed subsection, a read-only check of PGHOT_MIGRATE_READY in
hot_map->phi[] first would skip cold PFNs without touching struct page.

[ ... ]

> +		if (!folio_test_lru(folio)) {
> +			folio_put(folio);
> +			goto out_next;
> +		}
> +
> +		if (pghot_claim_promotion(folio_pfn(folio), &nid)) {
> +			folio_put(folio);
> +			goto out_next;
> +		}

[Severity: Medium]
Does jumping to out_next on free or non-LRU folios before calling
pghot_claim_promotion() leave stale PGHOT_MIGRATE_READY bits in
hot_map->phi[]?

If a marked folio is freed or leaves the LRU before kmigrated scans its
subsection, folio_try_get() or folio_test_lru() skips the PFN without
clearing the ready bit.  When that PFN is later reused for an unrelated
cold folio on the same node, the next scan of the subsection will claim
the stale record and spuriously promote it to the previous owner's target
node.

[ ... ]

> +		rcu_read_lock();
> +		memcg =3D folio_memcg(folio);
> +		rcu_read_unlock();
> +		if (batch->nid =3D=3D NUMA_NO_NODE) {
> +			batch->nid =3D nid;
> +			batch->memcg =3D memcg;
> +		}
> +
> +		/* If NID or memcg changed, flush the previous batch first */
> +		if (batch->nid !=3D nid || batch->memcg !=3D memcg) {
> +			kmigrated_batch_flush(batch);
> +			batch->nid =3D nid;
> +			batch->memcg =3D memcg;
> +			cond_resched();
> +		}

[Severity: Medium]
Can caching the unpinned folio_memcg() pointer in batch->memcg mix folios
from different memcgs into one batch and trigger the VM_WARN_ON_ONCE() in
promote_misplaced_memcg_folios()?

LRU isolation stabilizes folio-to-objcg binding, not objcg-to-memcg
binding.  Because batch->memcg is retained across cond_resched() and RCU
grace periods while memcg_reparent_objcgs() updates objcg->memcg pointers
sequentially without excluding RCU readers, either concurrent reparenting
or slab reuse of a freed memcg can violate the single-memcg batch
invariant:

CPU0 (kmigrated)                  CPU1 (cgroup offline/create)
folio F1 (memcg C1)
  batch->memcg =3D C1
  list_add(&F1->lru, &batch)
cond_resched()
                                  memcg_reparent_objcgs(C1)
                                    F1's objcg->memcg =3D parent
                                  kfree(C1)
                                  C2 =3D kmem_cache_alloc()  /* C2 =3D=3D C=
1 */
folio F2 (memcg C2)
  memcg =3D=3D batch->memcg  /* ABA */
  list_add(&F2->lru, &batch)
kmigrated_batch_flush()
  promote_misplaced_memcg_folios()
    folio_memcg(F1) !=3D folio_memcg(F2)  <-- VM_WARN_ON_ONCE / wrong stats

Keying the batch on folio_objcg(folio) would avoid both pointer ABA reuse
and intra-batch divergence during reparenting.

[ ... ]

> +	/*
> +	 * The fully ordered test_and_clear_bit() of each section bit below
> +	 * orders this clear before the section bits are read. Pairs with
> +	 * pghot_request_promotion().
> +	 */
> +	clear_bit(PGDAT_KMIGRATED_ACTIVATE, &pgdat->flags);
> +	if (node_is_toptier(pgdat->node_id))
> +		return;
> +
> +	/*
> +	 * Don't take get_online_mems() here. offline_pages() holds
> +	 * mem_hotplug_lock for write and, when the node loses its last
> +	 * memory, calls kthread_stop() on this thread. Waiting for the lock
> +	 * here would deadlock with that. A stale span is fine, as offline
> +	 * sections are skipped below. Start and size update separately, so
> +	 * cap the end at the highest used section.
> +	 */
> +	node_start =3D READ_ONCE(pgdat->node_start_pfn);
> +	node_end =3D node_start + READ_ONCE(pgdat->node_spanned_pages);

[Severity: Medium]
Can a torn span read or missing memory barrier after clear_bit() leave
PGHOT_SECTION_HOT_BIT set while PGDAT_KMIGRATED_ACTIVATE is clear?

Because pghot_request_promotion() only sets PGDAT_KMIGRATED_ACTIVATE on a
0-to-1 transition of PGHOT_SECTION_HOT_BIT, any section skipped with its
hot bit set stalls promotion for that section until another section
activates kmigrated.

First, update_pgdat_span() writes node_start_pfn and node_spanned_pages
separately when offlining a block at the start of a node, so reading them
without pgdat_resize_lock() can combine the old node_start_pfn with the
smaller new node_spanned_pages and truncate node_end before live sections.

Second, on weakly ordered architectures, clear_bit() is unordered and the
subsequent test_and_clear_bit() is never executed if the span,
online_section(), or rcu_dereference(ms->hot_map) load is reordered ahead
of clear_bit() during concurrent memory onlining:

CPU0 (kmigrated_do_work)          CPU1 (pghot_request_promotion)
hot_map =3D rcu_dereference(...)    /* reordered early: observes NULL */
                                  /* MEM_ONLINE publishes hot_map */
                                  set_bit(PGHOT_SECTION_HOT_BIT, ...)
                                  smp_mb__after_atomic()
                                  test_bit(PGDAT_KMIGRATED_ACTIVATE) -> 1
clear_bit(PGDAT_KMIGRATED_ACTIVATE)  <-- hot bit stays 1, activate is 0

Adding smp_mb__after_atomic() right after clear_bit() closes the ordering
window.

> +	node_start =3D SECTION_ALIGN_DOWN(node_start);
> +
> +	for (start_pfn =3D node_start; start_pfn < node_end;
> +	     start_pfn +=3D PAGES_PER_SECTION) {
> +		/*
> +		 * Yield per section, so a pass that migrates nothing does not
> +		 * hog the CPU.
> +		 */
> +		cond_resched();
> +
> +		ms =3D __pfn_to_section(start_pfn);
> +		if (!online_section(ms) || !pfn_valid(start_pfn))
> +			continue;

[Severity: Medium]
Does aligning down with SECTION_ALIGN_DOWN() and checking pfn_valid() and
pfn_to_nid() only at the section's first PFN skip sections where the node
starts mid-section or shares a section with another node?

node_start_pfn is not guaranteed to be section-aligned (as page_ext_init()
handles by starting at node_start_pfn and advancing with
ALIGN(pfn + 1, PAGES_PER_SECTION)).  If a lower-tier node starts
mid-section or its first subsection is invalid or belongs to another node,
both pghot_setup_hot_map() and kmigrated_do_work() skip the section
altogether; when two lower-tier nodes share a section, the first node's
kmigrated clears the hot bits while skipping the second node's folios,
silently dropping accepted promotion requests.

> +		/* Node spans can interleave. */
> +		if (pfn_to_nid(start_pfn) !=3D pgdat->node_id)
> +			continue;

[Severity: Medium]
Can this lockless pfn_to_nid(start_pfn) call dereference a poisoned or
unmapped vmemmap struct page during concurrent memory offlining?

Because kmigrated_do_work() does not hold mem_hotplug_lock, offlining a
non-last memory block on the node does not stop kmigrated:

CPU0 (kmigrated_do_work)          CPU1 (memory offline / remove)
online_section(ms) -> true
pfn_valid(start_pfn) -> true
  <preempted>
                                  offline_pages()
                                    remove_pfn_range_from_zone()
                                      page_init_poison(...)
                                  try_remove_memory()
                                    section_deactivate()
                                      vmemmap_free(...)
pfn_to_nid(start_pfn)
  PF_POISONED_CHECK(page)         <-- VM_BUG_ON_PAGE / page fault

In addition, checking online_section() && pfn_valid() instead of
pfn_to_online_page() does not exclude mixed ZONE_DEVICE sections whose
leading struct pages are still poisoned until memmap_init_zone_device()
runs after mem_hotplug_done().

> +		rcu_read_lock();
> +		hot_map =3D rcu_dereference(ms->hot_map);
> +		hot =3D hot_map &&
> +		      test_and_clear_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags);
> +		rcu_read_unlock();

[Severity: Medium]
Does calling test_and_clear_bit() unconditionally on every cold section
dirty every cold hot_map cacheline in slow-tier memory on each scan pass?

Even when PGHOT_SECTION_HOT_BIT is already clear, test_and_clear_bit()
issues an atomic RMW that transitions each 40-byte struct pghot_hot_map
(allocated on the lower-tier node) to Modified state, generating writebacks
to slow-tier memory and contending with concurrent
pghot_request_promotion() callers on the same cacheline.  Placing an
smp_mb__after_atomic() after clear_bit(PGDAT_KMIGRATED_ACTIVATE, ...)
would allow a read-only test_bit() fast path before test_and_clear_bit().

[ ... ]

> +	while (!kthread_should_stop()) {
> +		long timeout =3D msecs_to_jiffies(READ_ONCE(kmigrated_sleep_ms));
> +
> +		if (wait_event_freezable_timeout(pgdat->kmigrated_wait,
> +						 kmigrated_work_requested(pgdat) ||
> +						 kthread_should_stop(), timeout)) {
> +			if (!kthread_should_stop())
> +				kmigrated_do_work(pgdat);
> +		}
> +	}

[Severity: High]
Does kmigrated() bypass both its inter-scan sleep interval and the freezer
under steady promotion traffic, while polling periodically when idle?

kmigrated_do_work() clears PGDAT_KMIGRATED_ACTIVATE at the start of the
pass, so any promotion request arriving during the pass re-sets the bit
before kmigrated() re-enters wait_event_freezable_timeout().  Because
wait_event_freezable_timeout() returns immediately when the condition is
already true, kmigrated() skips both sleeping and try_to_freeze(),
spinning back-to-back at up to 100% CPU per lower-tier node and defeating
request batching.

Conversely, nothing ever calls wake_up() on pgdat->kmigrated_wait, so an
idle kmigrated wakes every kmigrated_sleep_ms (10 Hz by default) per
lower-tier node indefinitely, disrupting tickless idle and C-state
residency while keeping an unused wait_queue_head_t on every pg_data_t.

Also, testing if (wait_event_freezable_timeout(...)) treats negative error
returns as truthy rather than checking > 0.

[ ... ]

> +	for_each_node_state(nid, N_MEMORY) {
> +		pgdat =3D NODE_DATA(nid);
> +		for (pfn =3D SECTION_ALIGN_DOWN(pgdat->node_start_pfn);
> +		     pfn < pgdat_end_pfn(pgdat); pfn +=3D PAGES_PER_SECTION) {
> +			struct mem_section *ms =3D __pfn_to_section(pfn);
> +
> +			if (ms)
> +				pghot_free_hot_map(ms);
> +		}
> +	}

[Severity: Medium]
Should the per-section loops in pghot_destroy_hot_map() and
pghot_setup_hot_map() call cond_resched()?

Both loops run under get_online_mems() without yielding.  On multi-TB
lower-tier memory nodes (for example, 4 TB is 32,768 sections, allocating
and zeroing 4 GB of hot_map->phi arrays on the fast path), this risks
scheduling stalls and soft-lockup warnings on non-preemptible kernels,
which is why page_ext_init() calls cond_resched() per section.

[ ... ]

> +	for_each_node_state(nid, N_MEMORY) {
> +		if (node_is_toptier(nid))
> +			continue;
> +
> +		pgdat =3D NODE_DATA(nid);
> +		for (pfn =3D SECTION_ALIGN_DOWN(pgdat->node_start_pfn);
> +		     pfn < pgdat_end_pfn(pgdat); pfn +=3D PAGES_PER_SECTION) {
> +			ms =3D __pfn_to_section(pfn);
> +
> +			/* Map only online sections, as the notifier does. */
> +			if (!online_section(ms) || !pfn_valid(pfn))
> +				continue;
> +
> +			/* Node spans can interleave. */
> +			if (pfn_to_nid(pfn) !=3D nid)
> +				continue;
> +
> +			if (pghot_alloc_hot_map(ms, nid))
> +				goto out_free_hot_map;
> +		}
> +	}

[Severity: Medium]
Does pghot_setup_hot_map() leak hot_map for full self-hosted vmemmap
sections when a memory block is later offlined?

When a lower-tier memory block onlined before pghot_init() uses
MHP_MEMMAP_ON_MEMORY with nr_vmemmap_pages >=3D PAGES_PER_SECTION,
mhp_init_memmap_on_memory() marks those leading vmemmap-only sections
online, so pghot_setup_hot_map() allocates hot_map and hot_map->phi for
them.  On offline, memory_block_offline() calls offline_pages() starting
at start_pfn + nr_vmemmap_pages and tears down the leading vmemmap
sections in mhp_deinit_memmap_on_memory() without emitting MEM_OFFLINE,
permanently leaking those allocations and leaving stale ms->hot_map
pointers.

[ ... ]

> +	for_each_node_state(nid, N_MEMORY) {
> +		if (node_is_toptier(nid))
> +			continue;
> +
> +		ret =3D kmigrated_run(nid);
> +		if (ret)
> +			goto out_stop_kthread;
> +	}
> +
> +	ret =3D hotplug_node_notifier(pghot_node_cb, DEFAULT_CALLBACK_PRI);
> +	if (ret)
> +		goto out_stop_kthread;
> +
> +	pghot_debug_init();
> +	kmigrated_started =3D true;
> +	return 0;
> +
> +out_stop_kthread:
> +	for_each_node_state(nid, N_MEMORY) {
> +		pgdat =3D NODE_DATA(nid);
> +		if (pgdat->kmigrated) {
> +			kthread_stop(pgdat->kmigrated);
> +			pgdat->kmigrated =3D NULL;
> +		}
> +	}

[Severity: Medium]
Can concurrent memory hotplug during pghot_init() cause missed node
notifier events or leak a kmigrated kthread on error unwind?

pghot_setup_hot_map() drops get_online_mems() before returning, so the
N_MEMORY loop and hotplug_node_notifier() registration run unlocked:

CPU0 (pghot_init)                 CPU1 (async CXL/dax_kmem hotplug)
for_each_node_state(N_MEMORY)
  /* passes nid before online */
                                  online_pages()
                                    pghot_mem_notifier allocates hot_map
                                    node_notify(NODE_ADDED_FIRST_MEMORY)
hotplug_node_notifier(pghot_node_cb)  <-- missed; node has no kmigrated

In the reverse race, if a node loses its last memory after kmigrated_run()
and before hotplug_node_notifier(), NODE_REMOVED_LAST_MEMORY is missed,
leaving an orphaned kmigrated thread (and if pghot_init() hits
out_stop_kthread, for_each_node_state(N_MEMORY) skips that node and leaks
the running kthread).  Holding get_online_mems() across both the loop and
hotplug_node_notifier() closes the window.

Also, neither pghot_init() nor pghot_node_cb() reconciles existing nodes
if establish_demotion_targets() later changes top_tier_adistance and flips
a node's node_is_toptier() status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207054318.4162=
24-1-bharata@amd.com?part=3D3

