Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08ECE606A338
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2/FRSEG
Received: by kanga.kvack.org (Postfix)
	id 26FFC6B05B1; Mon,  7 Dec 2026 09:04:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2208B6B05B4; Mon,  7 Dec 2026 09:04:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1375B6B05B5; Mon,  7 Dec 2026 09:04:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 86C346B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:04:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F0EBD1C4480
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:04:42 +0000 (UTC)
X-FDA: 85517357604.29.A31C1A1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2BAE440013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:04:41 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="U2/FRSEG";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796652281;
	b=7YrAWqueTcpN5oVAkv41apEvH2075f1+1xSOOaDQN6ZZFFS6EjQWVYljwHiouQQvMlQl9y
	qyKQcS0OdttAGzztp84jaDt7CTibj/VdMWHkQUW/MyzuDl+VspTbnW9+cRv4s1FoozAygz
	rGhVSHF1bwZTEYgyDnfAgKR0RBXjEOU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796652281;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YfFnX5jmblLQPjemBEnFCMerC8cOaOOblRunBB2rTsA=;
	b=DKof/rhXc1UP7dC3tCabzteUjpm8UrBfOVEb5ThZFa9PlUT5LKYkB2Ka4iDDScYLkadB+1
	vsM2dE5A2NkaqJGLv2nNYOUdp4vUNcgtqCBs17z+m4wkhvKGlOJvwkQ83eT/XsOzJCKbZb
	tKpUHb7hRLS5IUZVvCV0rTFcHmXoLbo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="U2/FRSEG";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F207D44873;
	Mon,  7 Dec 2026 14:04:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0121F00A07;
	Mon,  7 Dec 2026 14:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652279;
	bh=YfFnX5jmblLQPjemBEnFCMerC8cOaOOblRunBB2rTsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U2/FRSEGocjavph1WwE1sdCyq2uzO6VLzEQ0UhbrotLjtEOJi9tg6a76P4jw+05G1
	 ccKFplAThB2syWWMGiuwv78oq6Vgf6ZX7K6fQyfkT74Z5hYME/LAOr8yin4czn5KfY
	 PjaNkR1Nhq3VU/cVK/x1iGEfJ1BnIT5wVRDQ2XkeXHeLmnrMEEdoqCn5dOJ08t0FOp
	 e21zjwq8TQYyHtHX8aFA8BmG6HT7GajcQRfw0sW8lLD4wi7/p38sBGFY4k/HEKMSnQ
	 LQHXaf6nZtStsV7KFjDI4aLYIegy2ZYLZfA46qPPejhz6GREQgPvd6rWbCRqqDJe9P
	 TX3Jm2RZmbRIg==
Message-ID: <sashiko-outbox-254195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] mm/page_alloc: add release_cma_pageblocks()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Avi Kivity" <avi@scylladb.com>
In-Reply-To: <20261206140340.169986-2-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
 <20261206140340.169986-2-avi@lists.scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:04:39 +0000
X-Rspamd-Queue-Id: 2BAE440013
X-Stat-Signature: pnuotyse1x7aoo5daoq98b7i6yt5w4ry
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796652281-343574
X-HE-Meta: U2FsdGVkX1/QAbiU7Hxkj9Kv41soAyVzJq5N672gMOzURK4a5O0f2ee4+RdlB/W5PMAPLczM5noHTu9WfMle3U2krnxfa2fl83w8cMriGnkXAihO1hjAtpJGHMDYsi5zUiT2toXeEv5mfPXluJDpqlQWp7cGCX7tU3W1u3J+zM27jSe2YIM38GEqXWhfC8dagmmkPrqdNXBgDa+oXUREj1ah6GOVUBwLkYqGkqIor8b41KzUA/5XKzLDtZyS1dGERGeNloKVQ2yl7JFWHRPNA+bP/bIvwIjfGQqOfP03iVg/4Ia6+GyHtsuxFis7eZJ7nIscajWdf6zV94ehzVPpBvo4AKIDTfTs6LG0HJ90qrxJpCnKB/HzgeULHujQcr/KuWsUhB3qqZW+GlVF+CFduTRBdWLJT7tvXCASTjWluxsyohjfGayhSUawihMEa1wog00zzuj9Pq1TrM4lfzxpWeNWgBPrSpMgmgXIVBhEFj2aopMWN8sFqUYj4OwThBSPJHoMw8HD4Nh/DZ/uj6YoyySEUpBpia5mshKeiDGWDMK9CwHtkNudBXUQZ4+1qaQ3WDarQeAkLXYRit6HWHuuu6a3JTeSTquQO5Sjbq6jmMCh0dKaRgrhSbFnw2TaX745ggUa22443BG5WrhPvCGqRYrh51so9pgAMWF4adG+7joS3jEmE2DWIn/AWFTS2PwzEx746o97iBSbwj+jqBWUn8QvOKR7JCc7E6dMZJ0n/WYwU45c5SO528LtrvqgmSQxVNGVAkbdyGaOVQmQN8wLFdejxf/mErEvv02EnLOzlWfYLPaBmNDg7MnjZRPEgJ7z9hqQf0k74ufRuhBPpkcSItAVwEwAZsCE5ww7MYZBNmOtDzuNO71UiAKE0QnItJ48DhhyNvSLhBxIaXE6aRilQk/3jeBeZvxEn1a5ShVw0sDkaDUpflrmdOYnvOcvlxbUcIFBA6MGFZrxwPnouea
 /soO5V7y
 5TC88OqXt/1ASsekxyg497TviJU+Phpy7Bg7Ox/bqSKNmLimCEnqQH4aAxMgS94cL5E3UYFo+qLSM+Vqci9RrCbW4gWmjYBPcpgO5WRX9Asx9uIVzkA/rmMMikYUDkU6kWYIb8+JBIexBl8QzqpHBLUERdcgwVh9Gv4XioHK5P9ClvdRZAqBtS3zgF6z82pf+8Ow6gtgB+Gm8avY3abuKucwoL3VDrh1NWDz1tSH1s24yrSjwRlktvFZtL+YanGMPKsKwdGCUgWQUbgnWB9ETvxeqg2gD4LgFV9Z/3BhF/PtUMtfXOektZHfxighHlSXBlrNUmv9iA0K05/xf/BZAFDI8x0lpwttfMXrpoWL14/VjDpH8vqOBOnDXlxTV7GNMLbMB6c/1wf8pKYijvZPx7FpV5oi3MHzN1z0rEs5divUEgT92hIn2CtbNq+fSNYmwedKFv/pF38RocAjVogFIRSG+D8H/pzRfYQ4U5yZUd870TCPrlDlcVhBBO7Vy7doqAQ7xl7QOMrN9TNsuaEgRj4jiePldGXdS2AXrH2CQ/dAjHPBChEhCJXurqiCrZSR0yhUMOrRRpYFBXNSd0wAJvUgyQsmvRetGOyKHzmt9I2iNtO/EXADvZFZPcqk/UmQ+hyFPS933Ov32QGyiS/9qOhmHgTA2eAnooQB8oka6BJBgnsohVrHYCbUcujc6tUxbayWOpsGE2VrtgdtPb+07MgbuFhBYX7W4E9KrzyWtDD4cyHK1nWWvN7E+PcXJCZvQ+nPw6o8CZnIi2blWM6Wx5oF2AP8Lh/xboeEbvm9swKmlXgDy7n2G1Z0ro+wOM0dN3hF12BxCwEo5upqJVjI9LD22mF/3EivCHIwDq/zFK2bzdJotI9/4GTdI68dH+spFpyloTIXi27wjpXk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] mm/page_alloc: missing Signed-off-by trailer in commit message
- [Medium] mm/page_alloc: unchecked sub-chunk PFNs and skipped zones in
  release_cma_pageblocks()
- [Medium] mm/page_alloc: unchecked move_freepages_block() error in
  release_cma_pageblocks()
- [Medium] mm/page_alloc: TOCTOU race on page_group_by_mobility_disabled
  in release_cma_pageblocks()
- [Medium] mm/page_alloc: missing cond_resched() in
  release_cma_pageblocks() loop
- [Medium] mm: data race on zone->cma_pages in release_cma_pageblocks()
--

commit 13ff591b3d20a43ca6f19682f4c819163916f16a
Author: Avi Kivity <avi@scylladb.com>

> mm/page_alloc: add release_cma_pageblocks()
>
> Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
> stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that th=
ey
> only ever hold movable allocations, but it has no way to give that memory
> back for general use when kexec handover is not needed.
>
> Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
> of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
> the movable free lists and zone->cma_pages is adjusted; allocated pages
> stay in place and are freed as movable later.
>
> Since free buddies can span several pageblocks, each MAX_PAGE_ORDER chunk
> is converted under a single zone->lock hold. Isolated pageblocks only get
> their migratetype updated: their free pages sit on the isolate free list
> and are moved to the new migratetype on unisolation. Offline memory is
> skipped, and memory hotplug is held off while converting.
>
> The range must not belong to a CMA area managed by mm/cma.c.
>
> Assisted-by: Claude:claude-opus-5-5

[Severity: High]
The commit message is missing a Signed-off-by trailer.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..b3180af51d66f 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> +void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_p=
fn)
> +{
> +	int new_mt =3D page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
> +						       MIGRATE_MOVABLE;
> +	unsigned long chunk, pfn;
> +
> +	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
> +		return;
> +
> +	get_online_mems();

[Severity: Medium]
Can page_group_by_mobility_disabled change between reading it and taking
get_online_mems()?

At runtime, memory hotplug updates page_group_by_mobility_disabled in
build_all_zonelists() under mem_hotplug_begin().  If a concurrent hot-unplug
sets it to 1 before get_online_mems(), release_cma_pageblocks() continues
with a stale new_mt of MIGRATE_MOVABLE:

CPU0                                CPU1
release_cma_pageblocks()
  new_mt =3D MIGRATE_MOVABLE
                                    offline_pages()
                                      mem_hotplug_begin()
                                      build_all_zonelists()
                                        page_group_by_mobility_disabled =3D=
 1
                                      mem_hotplug_done()
  get_online_mems()
  move_freepages_block(..., new_mt)
    __move_freepages_block()        /* moves to free_list[MIGRATE_MOVABLE] =
*/
    set_pageblock_migratetype()     /* sets MIGRATE_UNMOVABLE <-- mismatch =
*/

Free buddies end up on free_list[MIGRATE_MOVABLE] while the pageblock is
marked MIGRATE_UNMOVABLE, violating freelist invariants and triggering
VM_WARN_ONCE() in __del_page_from_free_list().  In the isolated branch,
__set_pfnblock_flags_mask() also writes stale MIGRATE_MOVABLE.  Computing
new_mt after get_online_mems() closes the race.

[ ... ]

> +	for (chunk =3D start_pfn; chunk < end_pfn; chunk +=3D MAX_ORDER_NR_PAGE=
S) {
> +		struct page *page =3D pfn_to_online_page(chunk);
> +		struct zone *zone;
> +		unsigned long flags;
> +
> +		if (!page)
> +			continue;
> +
> +		zone =3D page_zone(page);
> +		spin_lock_irqsave(&zone->lock, flags);
> +		for (pfn =3D chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
> +		     pfn +=3D pageblock_nr_pages) {
> +			page =3D pfn_to_page(pfn);
> +
> +			if (!zone_spans_pfn(zone, pfn) || page_zone(page) !=3D zone)
> +				continue;

[Severity: Medium]
Can calling pfn_to_page(pfn) without checking pfn_to_online_page(pfn) on
sub-chunk pageblocks fault or convert offline memory?

PAGES_PER_SUBSECTION and pageblock_nr_pages (2 MiB on 4 KiB kernels) are
smaller than MAX_ORDER_NR_PAGES (4 MiB+), so a chunk can span deactivated
subsections (section_deactivate()) or freed memmap holes
(free_unused_memmap()).  Since zone_spans_pfn() remains true across holes,
page_zone(pfn_to_page(pfn)) can fault on unmapped memmap or operate on
offline/ZONE_DEVICE pageblocks instead of skipping them.

Conversely, if pfn_to_online_page(chunk) returns NULL, the entire chunk is
skipped and any online MIGRATE_CMA pageblocks later in that chunk are left
unconverted.

Also, if a zone boundary falls within a chunk, page_zone(page) !=3D zone
silently skips the second zone's pageblocks instead of switching zone->lock
(which is safe because page_is_buddy() ensures free buddies never straddle
zones).

[ ... ]

> +			} else {
> +				move_freepages_block(zone, page, MIGRATE_CMA,
> +						     new_mt);
> +			}

[Severity: Medium]
Can move_freepages_block() fail here while zone->cma_pages is still
decremented below?

prep_move_freepages_block() checks both zone_spans_pfn(zone, start) and
zone_spans_pfn(zone, end - 1), returning -1 from move_freepages_block()
without moving free pages or updating the migratetype if a zone ends
partway through the pageblock.  Ignoring the return value leaves the
pageblock as MIGRATE_CMA while still subtracting pageblock_nr_pages from
zone->cma_pages, desynchronizing zone CMA accounting.

> +			zone->cma_pages -=3D pageblock_nr_pages;

[Severity: Medium]
Does this introduce a data race on zone->cma_pages with
auto_movable_stats_account_zone()?

Before this patch, zone->cma_pages was only written in __init functions.
auto_movable_stats_account_zone() is reached from valid_zones_show()
without locks and from memory_block_online() before mem_hotplug_begin(),
and reads zone->cma_pages twice without READ_ONCE() or zone->lock:

CPU0                              CPU1
release_cma_pageblocks()          valid_zones_show()
  get_online_mems()                 ...
  spin_lock_irqsave(&zone->lock)    auto_movable_stats_account_zone()
                                      stats->movable_pages +=3D zone->cma_p=
ages
  zone->cma_pages -=3D ...  <-- data race
                                      stats->kernel_early_pages -=3D
                                          zone->cma_pages

Reading two different decreasing values can double-count released pages in
both movable_pages and kernel_early_pages, skewing auto-movable zone
selection.  Updating zone->cma_pages with WRITE_ONCE() here and reading it
once with READ_ONCE() into a local variable in
auto_movable_stats_account_zone() avoids both the KCSAN race and the
inconsistent double read.

> +		}
> +		spin_unlock_irqrestore(&zone->lock, flags);
> +	}
> +	put_online_mems();

[Severity: Medium]
Should this loop call cond_resched() after releasing zone->lock?

release_cma_pageblocks() runs in sleepable context and can iterate over
multi-gigabyte KHO bootmem ranges, scanning struct pages in
move_freepages_block() under zone->lock on each chunk.  On
CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels, looping without a
reschedule point can monopolize the CPU and trigger soft lockups or RCU
stalls while holding mem_hotplug_lock for reading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206140340.1699=
86-1-avi@lists.scylladb.com?part=3D1

