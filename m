Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E7F9606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwAF+r+i
Received: by kanga.kvack.org (Postfix)
	id 7C78B6B05B7; Tue,  8 Dec 2026 21:52:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79EAE6B05B8; Tue,  8 Dec 2026 21:52:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DC7C6B05B9; Tue,  8 Dec 2026 21:52:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E43756B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:52:23 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5A3DA802CA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:23 +0000 (UTC)
X-FDA: 85522920966.06.87C0AC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id AC4A180007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:21 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dwAF+r+i;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784741;
	b=0/VHGy8Hx7rG4cFQIPwgyl08t8pC/am3mCRnkZa51ihQUfoggUNtbq0Bw5oiwy3MdX+qSa
	Bn+n7+9ba/Vg31u3fLoBxXmT01gtTdiUiSFxBhIlUo5znyJwgynXCrvxK/o6Spj5f6OQAv
	A1ujpA7gF7jxrap4gJOAY3eqM6CJQUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784741;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OQu4jHT1mdkfKt0zYY8TRhxRodqFZK9jQ56gQShOOh0=;
	b=fvJ6TgLco+VWa9QN9QAJzza9EYUMdiFZ5i+2/2hf8Z9vwZYasp0WLO87tzWuyyfQ5AQjah
	/Alz7a7X2sAw2qLuEKDx/Ld5nNP1gqtcoQLpkdAPJI2XA8d3mBEP4sl8CCUOBAWj15Gw3W
	5ZAljsnd56u2q78zuHqXPXAm0M6NjAc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dwAF+r+i;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37CC7605D6;
	Wed,  9 Dec 2026 02:52:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0C11F0092B;
	Wed,  9 Dec 2026 02:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784740;
	bh=OQu4jHT1mdkfKt0zYY8TRhxRodqFZK9jQ56gQShOOh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dwAF+r+iYjAzO3VudNm5RJ93KS+Xxwi2AG4GGFXfMYua389y45D9Ga0Esmgs4Ex7a
	 Lfm/Tyf7ZHxHNyfd2I5dCOHy1fRF5qpDC3Mtt5G5/D5zTPWL8s8z71mVK3Gc1reTPr
	 lgXSAEjrzGC6ZTgG5w5Y34PPhp1klgxhbbgLEmALwm9r4qLqDvJbzVJ3cnuZ/5neby
	 CGNhnIZIbgWO7Jop3cYZDsrwifQ0F70Ls++qEzDWGY5hjPio3JTxoLwbme65hmbjA8
	 F93FXYrnkcYrpnjoey66J8cKRzVbgUc184ed/U+VH6qYcORscC1DNOqRQ2zxeITB61
	 tXroPMBSb58jA==
Message-ID: <sashiko-outbox-257920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:16 +0000
X-Stat-Signature: ymtm9wyufwkag5io8cess88chfbo8meu
X-Rspam-User:
X-Rspamd-Queue-Id: AC4A180007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796784741-132879
X-HE-Meta: U2FsdGVkX1/GvvEIpj7EOi/WxCTNU7ML9x8y5BE/Xr+DYFsnh6t8hGkPzA+vnSrqEXpWvDfJQC728NMczd/pbCzZpASNLqltIkbMZ+do3Dcy7VPibVUsw8NMC47gGx0875Mbx9fFL5X2vmNnuH8ZgEdK2wWrtMiDpIUqSdbHqkShlgYhiO1x1ArYFRma06t8xIB2hP0VDj4TpEsXpiEnOBu7jASLHLX16mAC+gBU4ZlHHIhw/F7l72nDTK5Y0ekKS/eOVuScjsJMC5dz2+bRptArKg5Y/gdP20Mk2sXX1XGVuO05FVNJwB41SB3FVZ0H0jH0ud6IqvtrrHBC9z6R/cGBCRNY3KOxIBdWB9YletmrQEPaURYdWAQ72KFybhs1E+Ep0kATrF/X5hvN/oXU++04ShBtyU3G75qoeT2PFpJ8ccCdWVSFOVH+pyLV9aeIM78WO6n1b9I/YilXPIA6/nNJXDEOd5o7LKbtJ6PW/mQH2d/OcYmx56BsaRUIHk0kDmjHYWFLDqKpNSKnsxSteSY/XD4YwLcrJyjV5YLu5w7VG7gFZkz0CN6SN/Mk0q13NJ0UqX8w9s/SRR65dYKgso+Zdgr23SgpgurnZPPYgaamkzbiU8aEewxgQAJlIhNp91y2AGIJlx+dPo1bwF4nBiprdMdKhm5ISGfK1m5FuuF3gZxC0jW4mDYuiFbdcmXJ9w/JgG745qYBZy3wSGk6QkkcDfnDkANTwDrOwCjObV3zbrarCKVugoNOZ+57eoaTonCH2tqtqtAk9UgxMxNns5o0JuEi4gBqP/op8tvZkTNLl+uTGYgOfI6YaJ9+rXgEjqZLeNshN04FksSbVwQOe7zv5nMbZ0YgyBAS276gpnl32mARInP1FpMcdpbvwi1RJ+M7A/XIcZGFp+Lz+zojt276cr9tY6jCUDjNLi8FpEPoypZcA4lhRXCKIULbxFDQATGyeJB5LvvDdF0iudJ
 JZXMsJiK
 JBs5Yb/OHN/92uDw9qYAZEjzNpDGF4VbWpgBEXo7RXD/Llycl9uAnl+7zSefoJ492jsg7ivosRESC5zN+7GT0781wSPsJVD6hytHsGsY/RrQYdCaYzeVaUwYX1IlSQ2kDNCHxrR4LMCpTSlp6ONzER+tehaZUKxrq/taD65OMoyNlAVmjHZn9diu2/5pOnweUcIbeU6VIKGEvnjBq7ODNJ3IZVSLuJb7T0p6mz7GBBl/f44LOidKEOMcRCkH2/Vpr/cmuvSwhxZvP2cbEZadtOtnpzwavpId0Xn155pSLi2W0rCMwHk6z9be4BIF/1yXt9Ij2J2jtUOnf3pSL13C9eVs/w0kAQ76Zn3nteNSSy7aEztq7I6CGxgxbVj7AG30CSAfuGXkKM/h783QOt4Yxzae86kZ6EPZAyeFiseko6h7t5KzL4f4jTPpVeTvzFXJN4wz0iByhhAbszpnu51tZkPsZno2+IxBw5X8sCqStxipRl3ns0miJNd68Re9TDlnPOS7tWR+vG2OeV0xtPnB6ar7JgqiVeaIR0NxWVn74GK6xvL0FFSBq9W9qADTTY3L99h3gv5DtTn333oJUkLAmTk6v/CYrX190Qg79zJtlz43ZUhV38M0W0cCYJubjq/sOqmSE5AuINABH+igKBviEASRNlw3NKJ7kahkQmQws8jj0dZwD1RcJvQpKH81GqzU4SNnXB8015jmXAt1aWdnfFtg0/B9ly0V6K6BrpbmqneaBVeK8PqK/ByysEIq6dN3GkMC7gU7Hpg1dbUsnANpvfJhN1NRLMRbLZ6+CJ0nYQXF1evWH6dh2I+zN7XxqtGyXOyH8RLQCpzmHZtq262no+j2Oy9ewra5mJM3wysfuZlhcod4R/CkPEnKZQ4polv7p2/PNfBXhZ9xuoJ7xJgn2h6ompBxSCUjmwlyU0ScCDayvi558FOtU1u0WYkP7ixuFG43paHOSktnr/yYgRET9qa//ent4
 sbHLgOcQ
 NJ6yoUxeBA72DlXnANCofDeUKz6GJwIP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] of: reserved_mem: undeclared reserved_mem_reserve_failed breaks
  build
- [High] of: reserved_mem: boot panic in memblock_double_array() on
  LoongArch
- [Medium] of: reserved_mem: unaligned memblock_mark_nodump() splits
  pages mid-page
- [Medium] of: reserved_mem: early_initcall resize hits deferred_pages
  WARN and leak
- [Medium] of: memblock_mark_nodump() can panic on LoongArch without
  memblock resize
- [Medium] of: reserved_mem: lockless memblock_mark_nodump() races in
  early_initcall
- [Medium] of: reserved_mem: early_initcall() precedes PowerPC iomem
  resource setup
- [Low] of: reserved_mem: phys_addr_t overflow in
  fdt_mark_reserve_mem_nodump()
--

commit e4480defaf8eca2c7e2df3ea733e5ff7e79196e4
Author: Wandun Chen <chenwandun@lixiang.com>

of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP

This commit adds an early_initcall() that marks non-dumpable
/reserved-memory regions with MEMBLOCK_NODUMP when CONFIG_CRASH_DUMP and
either CONFIG_KEXEC_FILE or CONFIG_CRASH_HOTPLUG are enabled.

Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]

> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index 8c9d6395d6a39..ce07e894073d4 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -677,6 +677,35 @@ static void __init fdt_init_reserved_mem_node(unsign=
ed long node, const char *un
>  	reserved_mem_count++;
>  }
> =20
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;

[Severity: High]
Where is reserved_mem_reserve_failed declared?  It is not defined anywhere
in the tree, so builds with CONFIG_OF_RESERVED_MEM enabled fail to compile
even when CONFIG_CRASH_DUMP is disabled.

Simply dropping this check would also leave a functional gap: when
early_init_dt_reserve_memory() fails in __reserved_mem_reserve_reg(), it
still returns 0 and fdt_scan_reserved_mem_late() still adds the entry to
reserved_mem[], which would then mark unreserved RAM as MEMBLOCK_NODUMP.

> +
> +	for (i =3D 0; i < reserved_mem_count; i++) {
> +		rmem =3D &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >=3D PFN_DOWN(rmem->base + rmem->size))
> +			continue;

[Severity: Low]
Can rmem->base + rmem->size wrap around to 0 on 32-bit phys_addr_t?

On 32-bit architectures that support CONFIG_CRASH_DUMP and
CONFIG_CRASH_HOTPLUG (such as 32-bit RISC-V), a valid /reserved-memory
region reaching 4 GiB wraps rmem->base + rmem->size to 0, making PFN_DOWN()
evaluate to 0 and silently skipping the region.  Similarly, PFN_UP() wraps
to 0 if rmem->base is within a page of PHYS_ADDR_MAX.

> +
> +		memblock_mark_nodump(rmem->base, rmem->size);

[Severity: Medium]
Should memblock_mark_nodump() receive the page-aligned bounds instead of
the raw rmem->base and rmem->size?

Reserved regions are not guaranteed to be PAGE_SIZE-aligned; for example,
early_init_dt_alloc_reserved_memory_arch() defaults to SMP_CACHE_BYTES
alignment, and DT regions may be 4 KiB-aligned on 64 KiB page kernels.
Splitting memblock.memory mid-page causes later consumers that round
regions inward (such as rmi_init_metadata() and for_each_mem_pfn_range())
to drop boundary pages, breaks single-page memblock_is_region_memory()
checks, and emits misaligned crash PT_LOAD headers.  Passing the inward
page-aligned range [PFN_PHYS(start_pfn), PFN_PHYS(end_pfn)) avoids
sub-page splits.

[Severity: High]
Can memblock_mark_nodump() trigger a boot panic in memblock_double_array()
on LoongArch?

Isolating each non-dumpable region can split memblock.memory into up to
three entries and calls memblock_double_array() once type->cnt + 2 exceeds
type->max.  In memblock_double_array(), the !memblock_can_resize check
panics before checking slab_is_available(), and arch/loongarch never calls
memblock_allow_resize() even though loongson64_defconfig enables
CONFIG_CRASH_DUMP and CONFIG_KEXEC_FILE and platform_init() populates
reserved_mem[].

[Severity: Medium]
On DT-based 64-bit LoongArch systems, can splitting memblock.memory for
mapped /reserved-memory regions overflow the fixed 128-entry initial array?

Previously, mapped (non-no-map) /reserved-memory entries only called
memblock_reserve() and did not split memblock.memory.  Because
arch/loongarch leaves INIT_MEMBLOCK_MEMORY_REGIONS at 128 and never calls
memblock_allow_resize(), adding up to two splits per non-dumpable region
causes memblock_double_array() to panic once memblock.memory.cnt + 2
exceeds 128.

> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);

[Severity: Medium]
What happens if memblock_mark_nodump() triggers memblock_double_array()
while CONFIG_DEFERRED_STRUCT_PAGE_INIT is enabled?

early_initcall() runs after slab is available but before
page_alloc_init_late() disables deferred_pages.  If memblock.memory was
doubled once before slab came up, doubling it again here frees the old
pre-slab array via memblock_free() -> __free_reserved_area(), which hits
WARN(1) because deferred_pages_enabled() is still true, leaks those pages,
and leaves memblock.reserved out of sync with the buddy allocator.

[Severity: Medium]
Is it safe to mutate memblock.memory locklessly from an early_initcall()?

do_pre_smp_initcalls() runs with IRQs, preemption, workqueues, and
deferred page init already active.  memblock_isolate_range() shrinks rgn
in place before memblock_insert_region() inserts the lower half, leaving a
transient missing-RAM hole in memblock.memory:

fdt_mark_reserve_mem_nodump()
  memblock_mark_nodump()
    memblock_isolate_range()
      rgn->base =3D base;              /* transient hole for [rbase, base) =
*/
      <hardirq / preempt>
        deferred_grow_zone()
          ...
            for_each_free_mem_range()  <-- misses [rbase, base) in hole
      memblock_insert_region(...)

An interrupting allocation entering deferred_grow_zone() can permanently
skip initializing struct pages while advancing pgdat->first_deferred_pfn,
or hit a use-after-free on PREEMPT_RT if memblock_double_array() calls
kfree(old_array).  On arm64 and arm, virt_addr_valid() callers such as
free_pages() under CONFIG_DEBUG_VM can also hit VM_BUG_ON during the hole
or memmove() window.

[Severity: Medium]
Does early_initcall() really run after iomem resource registration on
PowerPC?

On PowerPC, add_system_ram_resources() runs at subsys_initcall(), after
fdt_mark_reserve_mem_nodump(), and registers System RAM resources from
for_each_mem_range() with raw byte boundaries.  Splitting memblock.memory
here therefore splits /proc/iomem System RAM entries, and for sub-page
reserved boundaries (such as 4 KiB-aligned regions on 64 KiB-page PPC64
kernels) walk_system_ram_range() rounds each split resource inward,
dropping boundary RAM PFNs so PowerPC's weak page_is_ram() misclassifies
them as non-RAM in devmem_is_allowed(), __phys_mem_access_prot(), and
pseries DDW setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D7

