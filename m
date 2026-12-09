Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5699660A2605
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai2sQdl+
Received: by kanga.kvack.org (Postfix)
	id 736AD6B05B1; Wed,  9 Dec 2026 15:34:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E6EC6B05B2; Wed,  9 Dec 2026 15:34:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D54E6B05B3; Wed,  9 Dec 2026 15:34:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 241A36B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:34:38 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A65C5A0566
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:37 +0000 (UTC)
X-FDA: 85525597794.09.2365D50
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id E4284180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:35 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ai2sQdl+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796848476;
	b=yPaZIz33NUxy2ggBksiiL0Dd9k1Of6JRnG4HRI76NApl8kcbYAACEyP2N3Zq0p1CigJSFg
	rjWTjv4eKsZV2wrE3h+lxnO/JKlTSHFOw74lNQscgEbt0+Rp7PowNTj4f0g2HZ/2DAsk1b
	cc/BX5lxFYvmoqAV+DXiOmQV08PURro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796848476;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t7glJd0rvClYXHh7oVNDKaJ81r0SkoaagJ6HpZPJBJs=;
	b=A2TqyBkMadIparw4FkBgkbT8K/K1IR9iLobGempOAmwTbwJXyQUPir6kr/jYbGuJqlzdhr
	9yIJ5gb3MAJj8chTzdlfunFvGtiEc3NhcN+pK/LEScW8uRppYvM5eAdggEjNMZ3OdWZVuS
	dNd/kr+JkDbcx6CNoJmGIMAOTqBWeak=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ai2sQdl+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C75960E78;
	Wed,  9 Dec 2026 20:34:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573B31F00A1C;
	Wed,  9 Dec 2026 20:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848475;
	bh=t7glJd0rvClYXHh7oVNDKaJ81r0SkoaagJ6HpZPJBJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ai2sQdl+dyJxv2QtAphBfG0VCEyG2e1Z4qv1UrhqHqbm+K0/u+PSXVVWaoV+WXfAe
	 vPvWIIkaoXOxWoSYW0V4vr5ca4I0iaDxl8CmtfmhMO00fILCiPI91ojAzwyaO5jneF
	 gdHytdvASAS9pBD2C332Y5jeI4uuZX0v/g2c3X4k0+L1+tZPPTbjEQ3rEtYC+Tzelj
	 q3/cIxfyk4fmkOo5yqCqpToEXq+uZCpe2SQsv28owg8vq007TOGcXed/lZv1Kda4jL
	 SWBMw+32rBZNXlgAIvjFFvvMTL7ZPQgI1FDsuWFCFMOOfgvPgoJi75yU+S00J+TtKn
	 95iRYXrG3mauQ==
Message-ID: <sashiko-outbox-259613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] mm/swap: free orphaned swap cache instead of
 leaving it to reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Michal Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Nhat Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261209193504.737094-2-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
 <20261209193504.737094-2-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:34:33 +0000
X-Rspamd-Queue-Id: E4284180005
X-Stat-Signature: 4wwng6u3iinnfmqxorewxd1o7p39dwqa
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796848475-619409
X-HE-Meta: U2FsdGVkX1+IO843/uAF9HU4GUm0r2QKpl0uQUcJzuePA8fPYPB0J9sRk/ilaXMjt0vY/LtcMXn3rhcg/yM+tHkPaje15YS4gVTVtPxBtOSbYG1EH18tb0dSZM+L9XQHie9kUj4IckXvVlPht2E1AJFBA3Iwhu7SVrWYfj215U+I/obDzs00oTp/xtCIZmbUbxNc6OM49jRhM0xq9ZDmvAW4ExSVAlaHE5CJ6CIySBpHrpaXQxRwXy7qbWD+ALHrsV/ZrYsGtcNOe8Qc8CCbi0iHtvV0b69GBlm8VhG4o9It9eRTY5jDuQTm4vrCYeP4ZPefTta70WTfjTZS7XkU+spgGCvhVH1yjIfGTigXNJ+6E8lsD5xlYmuHMfMhOB2Qiijtp+dZyBEoQr9kH//2BIM4dQxeU5iHpiKHiyd/YbSpRpWGYpPM8uCgeG6UjyIWrhkSVgwu8eWR+kZIB58TUPQFuvO01vgA8pYjVbRmZYOXszHGBiNCSw5te9Pm8rVkhygY8c3S4wQwiScU1+/3ULlq7HuuaJNdoEgsVEEbFHj4cH54czEEz/BFmcnfQZz73IlZBlKF/Grq6Wgw777rgseKCJhRyBA4zl9N+N8GMxHG1Xv1yjMn9b7hFTGDWQXyxNvl3tVoP+HNc6L10ExkgeNAhLUE2xOSJegnVJRXy6veqQ0HRfoO+YfJfH92k90jIQrSttOWaWg9XO7KSsv1x1c5i/GNUDOJUsEfrfX6xQg+OtfWx/ZpHjtTT0xmtzP1ciAdX/+pPb1Kygt8o8HDh6TP4eB97lmDHxFlz7lhSddUptfPpvV7xjmSrLoR7ZS9hREyjcCYjd16WD9l7fMYPz8lxzBUOrDacVabZzWCZNVOBp7R/2nPuje8MlbIbORRw594rh4pB7Q59YC/gqB22p5CcGjoCaj5E+FRnAgDDnFjB8MboO8E8iYyd06edDx3zvnq97+1KSXOzx22wgE
 mCQzNdwS
 bcGq7wFCYaaw4MIk5K8Aaet/XVJkg3qgcspRGxKEooHs72X/zdsP+nNzFIsCt13+80HeAgB2Mjocsjf9BAQXzarm6eu/IfRfDZ87iXR/GTfzT5TDhd0ESaX0tLasK1Ns1G/OCw3g7RzSFguX07Z/kDyojqcw6yKBoNZ5roPe5Pm8Trb7Qynwgme0s/lU8P7P5dx0Ekz0GuItTm/8GFn8TZ4cr4riSscZzAxPwcI0K2F8nPMVLwrYi3ThILHMaFAlZMQm5oFoVrLIdbZH+TUXOnb7U2gYy9MANCP5/TJBWDL7/C7F65hiaLzRDEmJ6vn/xXwj0gIGJJymLqs4TklTdf3NCHTGOu9IPNwrHZXVYisdBpNW9Ff8GFruPUh7MdwFYRidtWVCKjR5DHfsdbQq3sGbReg2LNqNjRboSd9a2YAH720aiAvtHNVHUM8XDfE67txnzf7moZZY3ye75GVvzQsa/28y9lIFmfZxAC45Kue3DJrfaKQMkCjRx6tnQ79MFHB/HuMW0dc4MHolhj1v77XWh8aGAaSOyvjJomg6fBjTCfY0qmayeiQ1MaA928Yr6OQDf1g+MQm0wugQyiMKIeWbcLmI7wNNXqp7uwv7iObkQEg2TZF5tsckF1o8LWbdLRqBP5zYCMrGca5Otcw2H2A2uxAw8TE3q4cTR8rHWQkT25BuZWhD3Qe8sk8gwlFApi3YSoxpfrtA3v/rnFsOspPPqtcPW6X7GMkZ/A5XzGGGdAl5Hznpqhnd3qQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] mm/swap: folio->swap data race and ordering bug with
  swap_cache_defer_free()
- [Medium] mm/swap: global irqsave lock and workqueue contention in
  swap_orphan_defer()
- [Medium] mm/swap: swap_orphan_sweep_cluster() locks mapped count-0
  swapcache folios
- [Medium] mm: missing swp_tb_is_folio() check in swap_orphan_defer()
- [Low] mm/swap: nr_swapfiles data race between swap_orphan_sweep() and
  swapon
- [Low] mm/swap: cluster misalignment in swap_orphan_sweep() across
  swapoff/swapon
- [Low] mm/swap: redundant swap table scans in folio_free_orphan_swap()
- [Low] mm/swap: missing smp_mb() in swap_cache_defer_free() can lose
  orphans
- [Low] mm: cluster misalignment in swap_orphan_sweep() across
  swapoff/swapon
--

commit d41e0f415ddbe00c52b5daac52530e50d3c1e692
Author: Shakeel Butt <shakeel.butt@linux.dev>

mm/swap: free orphaned swap cache instead of leaving it to reclaim

This commit queues orphaned swap cache folios that could not be freed
immediately due to lock contention or writeback for deferred retry in a
freezable workqueue, with a periodic cluster sweep fallback when the FIFO
overflows.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..55deffdcbfbbc 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -167,12 +168,90 @@ static long swap_usage_in_pages(struct swap_info_st=
ruct *si)

[ ... ]

> +static void swap_orphan_defer(struct swap_info_struct *si,
> +			      unsigned long offset, unsigned int nr)
> +{
> +	struct swap_cluster_info *ci =3D __swap_offset_to_cluster(si, offset);
> +	struct swap_orphan orphan =3D {
> +		.entry =3D swp_entry(si->type, offset),
> +		.nr =3D nr,
> +	};
> +	unsigned int ci_off =3D offset % SWAPFILE_CLUSTER;
> +	unsigned int ci_end =3D ci_off + nr;
> +
> +	/* A folio's slots are in one cluster. This is a hint, no lock needed. =
*/
> +	do {
> +		if (swp_tb_get_count(swap_table_get(ci, ci_off)) > 0)
> +			return;
> +	} while (++ci_off < ci_end);

[Severity: Medium]
Does this loop enqueue already-freed, shadow, bad, and hibernation swap
slots into swap_orphan_fifo?

swp_tb_get_count() returns 0 for SWP_TB_NULL (including freed clusters
where ci->table is NULL) and count-0 shadow entries, and -EINVAL for
SWP_TB_BAD and SWP_TB_HIB, none of which satisfy the > 0 early return.
When free_swap_cache() or __try_to_reclaim_swap() fails folio_trylock()
against a concurrent __swap_cache_do_del_folio(), the slot has already
transitioned to a count-0 shadow or SWP_TB_NULL.

Those non-folio slots then take swap_orphan_lock, pollute the 1,024-entry
FIFO, and under bursty unmap or reclaim contention overflow it into
full-device swap_orphan_sweep() scans while delaying genuine orphans by
SWAP_ORPHAN_SWEEP_DELAY.  Checking !swp_tb_is_folio(swp_tb) ||
__swp_tb_get_count(swp_tb) > 0, as swap_orphan_sweep_cluster() already
does, skips non-folio entries without touching the FIFO.

> +
> +	if (kfifo_in_spinlocked(&swap_orphan_fifo, &orphan, 1,
> +				&swap_orphan_lock))
> +		queue_delayed_work(swap_orphan_wq, &swap_orphan_work,
> +				   SWAP_ORPHAN_RETRY_DELAY);
> +	else
> +		queue_delayed_work(swap_orphan_wq, &swap_orphan_sweep_work,
> +				   SWAP_ORPHAN_SWEEP_DELAY);
> +}

[Severity: Medium]
Can this cause heavy lock and cacheline contention once swap_orphan_fifo
fills up?

When process exit or munmap hits more than 1,024 locked or writeback
swapcache folios (4 MB of order-0 pages), every overflowing folio still
acquires the global IRQ-disabling swap_orphan_lock via
kfifo_in_spinlocked() only for kfifo_in() to return 0, and then calls
queue_delayed_work().  queue_delayed_work_on() unconditionally executes
local_irq_save() and an atomic test_and_set_bit() on
swap_orphan_sweep_work even when the sweep is already pending.

All callers of swap_orphan_defer() run in task context, so disabling IRQs
with spin_lock_irqsave() and spin_lock_irq() is unnecessary.
swap_orphan_workfn() also pops one entry per kfifo_out_spinlocked() call
up to 1,024 times per run instead of batching under one lock acquisition.

[ ... ]

> @@ -1427,6 +1527,117 @@ static bool get_swap_device_info(struct swap_info=
_struct *si)
>  	return true;
>  }
> =20
> +static void swap_orphan_sweep_cluster(struct swap_info_struct *si,
> +				      struct swap_cluster_info *ci,
> +				      unsigned long offset, unsigned long end)
> +{
> +	unsigned long swp_tb;
> +	int nr;
> +
> +	while (offset < end) {
> +		swp_tb =3D swap_table_get(ci, offset % SWAPFILE_CLUSTER);
> +		nr =3D 0;
> +		if (swp_tb_is_folio(swp_tb) && !__swp_tb_get_count(swp_tb))
> +			nr =3D __try_to_reclaim_swap(si, offset, TTRS_UNMAPPED);
> +		offset++;
> +		if (nr)
> +			offset =3D round_up(offset, abs(nr));
> +	}
> +}

[Severity: Medium]
Does this loop acquire folio_lock on every mapped count-0 swapcache folio
during a sweep?

On non-SWP_SYNCHRONOUS_IO swap devices, do_swap_page() drops the swap
count to 0 while leaving read-faulted and shared folios mapped in the swap
cache.  swap_orphan_sweep_cluster() matches every such folio and calls
__try_to_reclaim_swap(si, offset, TTRS_UNMAPPED), which calls
folio_trylock() before checking folio_mapped(folio), contending with
concurrent page faults, reclaim, and migration and scaling linearly with
total mapped swap cache.

Checking flags =3D=3D TTRS_UNMAPPED && folio_mapped(folio) before
folio_trylock() in __try_to_reclaim_swap() avoids locking actively mapped
folios.  In addition, swap_table_get() enters and exits rcu_read_lock()
and re-reads ci->table on every slot instead of once per cluster.

[ ... ]

> +static void swap_orphan_sweep(struct work_struct *work)
> +{
> +	struct swap_info_struct *si;
> +	struct swap_cluster_info *ci;
> +	unsigned long offset, end;
> +	int type;
> +
> +	for (type =3D 0; type < READ_ONCE(nr_swapfiles); type++) {

[Severity: Low]
Is reading nr_swapfiles without swap_lock a data race with
alloc_swap_info()?

Every other reader of nr_swapfiles holds swap_lock, and alloc_swap_info()
still updates it with a plain nr_swapfiles++.  Concurrent swapon() and
swap_orphan_sweep() will trigger KCSAN warnings unless alloc_swap_info()
uses WRITE_ONCE(nr_swapfiles, nr_swapfiles + 1).

> +		si =3D swap_type_to_info(type);
> +		if (!si)
> +			continue;
> +		for (offset =3D 0; get_swap_device_info(si); offset =3D end) {
> +			end =3D min_t(unsigned long, offset + SWAPFILE_CLUSTER,
> +				    si->max);
> +			if (offset >=3D end) {
> +				put_swap_device(si);
> +				break;
> +			}
> +			ci =3D __swap_offset_to_cluster(si, offset);
> +			/* A cluster without a table holds no folio */
> +			if (rcu_access_pointer(ci->table))
> +				swap_orphan_sweep_cluster(si, ci, offset, end);
> +			put_swap_device(si);
> +			cond_resched();
> +		}
> +	}
> +}

[Severity: Low]
Can advancing with offset =3D end leave offset misaligned across clusters if
swapoff() and a larger swapon() reuse si?

When si->max is not a multiple of SWAPFILE_CLUSTER, the final partial
cluster sets offset =3D end to an unaligned offset before dropping si->user=
s.
Because alloc_swap_info() reuses swap_info[type] in place after swapoff(),
a concurrent swapon() of a larger device lets the next
get_swap_device_info(si) succeed with that unaligned offset, so
[offset, end) straddles two clusters while ci points only to the first.

Once offset crosses the cluster boundary, swap_orphan_sweep_cluster() wraps
offset % SWAPFILE_CLUSTER back into the wrong cluster's swap table (or
skips the next cluster if ci->table is NULL), and every remaining iteration
for that device stays misaligned.  Advancing with
offset +=3D SWAPFILE_CLUSTER keeps offset cluster-aligned on every iteratio=
n.

[ ... ]

> +void swap_cache_defer_free(struct folio *folio)
> +{
> +	swp_entry_t entry =3D { .val =3D READ_ONCE(folio->swap.val) };
> +	unsigned int nr =3D folio_nr_pages(folio);
> +	struct swap_info_struct *si;
> +
> +	/* An unlocked folio can leave the swap cache under us */
> +	if (!entry.val)
> +		return;

[Severity: Medium]
Does this lockless READ_ONCE(folio->swap.val) race with plain writes to
folio->swap and an inverted write order in __swap_cache_do_add_folio()?

free_swap_cache() calls swap_cache_defer_free() without folio_lock(folio),
while concurrent writers holding only folio_lock(folio) still perform plain
stores: __swap_cache_do_add_folio() writes folio->swap =3D entry,
__swap_cache_do_del_folio() writes folio->swap.val =3D 0, and
shmem_replace_folio() writes old->private =3D NULL.  This triggers KCSAN da=
ta
race reports and leaves the stores unprotected against tearing, which for a
large folio could yield an unaligned swp_offset(entry) and violate
ci_off + nr <=3D SWAPFILE_CLUSTER in swap_orphan_defer().

In addition, __swap_cache_do_add_folio() calls folio_set_swapcache(folio)
before writing folio->swap =3D entry, so a concurrent free_swap_cache() that
observes PG_swapcache set and fails folio_trylock() can read
folio->swap.val =3D=3D 0 here and miss queueing the orphan.  Writers should=
 use
WRITE_ONCE() on folio->swap.val, and __swap_cache_do_add_folio() should
assign folio->swap before folio_set_swapcache().

> +	si =3D swap_entry_to_info(entry);
> +	if (!si || !get_swap_device_info(si))
> +		return;
> +	if (swp_offset(entry) + nr <=3D si->max)
> +		swap_orphan_defer(si, swp_offset(entry), nr);
> +	put_swap_device(si);
> +}

[Severity: Low]
Is a full smp_mb() missing before swap_orphan_defer() reads the swap table,
allowing an orphan to be missed on weakly-ordered architectures?

CPU0                                CPU1
exit_mmap() -> unmap_vmas()
  folio_sub_return_large_mapcount()
    atomic_set(_large_mapcount, -1)
    folio_unlock_large_mapcount()
  tlb_flush_mmu() (no TLBI on arm64
                   if !freed_tables)
  free_swap_cache()
    folio_trylock() fails
    swap_cache_defer_free()
      get_swap_device_info()
      swap_table_get() -> count > 0
        <-- stale load, skips defer
                                    swap_put_entries_cluster()
                                      swap table count =3D 0
                                      __try_to_reclaim_swap()
                                        folio_try_get() (smp_mb)
                                        folio_trylock() fails
                                        folio_mapped() -> true
                                          <-- stale load, skips defer

Under CONFIG_NO_PAGE_MAPCOUNT on arm64 during exit_mmap() before
free_pgtables() sets tlb->freed_tables, neither
folio_sub_return_large_mapcount() (release unlock only), tlb_flush(), the
contended folio_trylock() fast path, nor get_swap_device_info() (smp_rmb()
only) executes a Store-Load barrier between clearing _large_mapcount and
reading the swap table.  When a third CPU holds folio_lock(), both CPUs can
observe stale values and skip deferral, leaving the orphan and any dead
memcg ID pinned until reclaim.  Adding an explicit smp_mb() in
swap_cache_defer_free() or swap_orphan_defer() closes this window.

[ ... ]

> @@ -2168,6 +2379,46 @@ static bool folio_swapcache_freeable(struct folio =
*folio)
>  	return true;
>  }

[ ... ]

> +bool folio_free_orphan_swap(struct folio *folio)
> +{
> +	if (!folio_swap_orphaned(folio))
> +		return false;
> +	if (!folio_free_swap(folio))
> +		swap_cache_defer_free(folio);
> +	return true;
> +}

[Severity: Low]
Does this scan the folio's swap table entries twice on the hot path, and a
third time when the folio is under writeback?

folio_swap_orphaned() runs folio_maybe_swapped() across all
folio_nr_pages(folio) slots (up to 512 for a PMD THP), and
folio_free_swap() immediately runs folio_maybe_swapped() again under the
same folio lock even though the swap count cannot rise from 0 while locked.
When folio_free_swap() fails under writeback, swap_cache_defer_free() also
takes an unnecessary get_swap_device_info() reference (the locked swapcache
folio already pins si) and rescans every slot per-entry via
swap_orphan_defer().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209193504.7370=
94-1-shakeel.butt@linux.dev?part=3D1

