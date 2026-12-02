Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9278C606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPW3QjIx
Received: by kanga.kvack.org (Postfix)
	id AA0786B05F5; Wed,  2 Dec 2026 09:45:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A77CA6B05F6; Wed,  2 Dec 2026 09:45:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B50C6B05F8; Wed,  2 Dec 2026 09:45:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 702236B05F5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:45:42 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 06A94A7D73
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:45:42 +0000 (UTC)
X-FDA: 85499316924.15.DA7D314
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5FAC21C000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:45:40 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OPW3QjIx;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222740;
	b=qXig/6EL4BMI6v7lr7MStCSnV+auoAytEwCl+VVcn3c3DavbfjJldGpJnVo27C1jo4Bjr3
	OabzSQKZu/SQh2W1ECTuPdYeWeZ7L2qIurvORiAsKTI+G3W4sW361O3C/rd/Kpn8jPMBn+
	9uwg2KbafDsoMciwWFfV6cXhXYceW6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f5oinfxm7IHXMkGzuPmHAcoQ3eKhTvIvUxXwHx9KPyE=;
	b=SN1IqFSmGqOaBux6/oFEkKI+l4R0H15Za8IrHDIij9BdVhWzmZvqOxyfV+x9MZwj4zU1OH
	euKNfL9PLJlJl7S8/y9bEHw/UbKNFerC2x5Rw7XwQBuN2GOq7hqV4D6eRQNMINFvmes8kI
	BhGuBZHouUaZ06NcxjAxDoJRtOSyQsg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OPW3QjIx;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2EC462348;
	Wed,  2 Dec 2026 14:45:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F081F008A0;
	Wed,  2 Dec 2026 14:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222739;
	bh=f5oinfxm7IHXMkGzuPmHAcoQ3eKhTvIvUxXwHx9KPyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OPW3QjIxu5eZF0rnDT/Z3y34Gc10SbE3amPZipUBOGOTywolzl+O/wYUp8suvAbUf
	 6mCs7iXf8BhgljIThphX3u7wr5SfKlFvo3K4HrQuNlItNBG3BnX4x/dQGXbAfXpdDe
	 uwL2mVV45tsnDGJOJHKioDocXl4i1mvZKxvb2MAY5XuRWk9vUGqbXKyryH57j48M3X
	 a8Vs54r25M6iuJ+zyzwNdlyRFgNrtAe6dHyEaab7jd4+0tsVaH6qE945VVjs6U9c4Z
	 Q7YbHubSRUNAyg/qezC26jRUUdWU5mwBEMqB45bu31lhhSgaJqCVfC2G8O4GSvod4r
	 LFcv17MpKCPKw==
Date: Wed, 2 Dec 2026 16:45:24 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Dan Williams <djbw@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Changyuan Lyu <changyuanl@google.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	David Rientjes <rientjes@google.com>,
	Frank van der Linden <fvdl@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, Michal Hocko <mhocko@suse.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
Message-ID: <axAvBGwomUIAwRLo@kernel.org>
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5FAC21C000A
X-Stat-Signature: qmab7186faj8q93kaykmxpsgw8iiima1
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796222740-443817
X-HE-Meta: U2FsdGVkX1/1K9g94Mncx9sYf7BfHGgXUobT1hkReuLGvUnkMBC123cuL3VkiZge5Ee8xPo2ezemiV1pZlcFQ4EMnDyukhA3TXI+Y6QaiiCIebAdDcAYyZpALlNcM71kQX/QpYbyR1TkXSQqsQ8imR3yagV/fVpOZW4LlYZWj0ufruTpn1zNwLpp6JmTllDLYQD2atc9JmPq/VirCgYdqyEEad0X4Q1iCzrnOQ9YkfjonpS5tN+Wq/QFB3UJLRulHoQ8qvQ65JyOhq4E4aDDCQk91Ve2rfS1RhOxUmhUQeVCaFGGyziNJmBPchUdUYt2H0FwH8DGFv4NptxERzxhpQ/5eRAy4rqFIE51JqAzE+c6rhM6vQ+5geV7qnJspD+XfkbezpW+TJKYgk6D5Earlx6U3VnfKHIIOy1hDchGv9hoMBtvcwhkfP2S69TlG9soiJi/wrmeSB0Tl/r3caD2biDZoFttWbn7Tfm6n0VVpzC0caLp05DDJrriUe1/bURLsBY49J2iGjVeyDfsPbciBZDg41Xl/pVO5jTeBW8kg2yVCdccZaGlwkdCwUWMHpJETNSaAPbrljNmsU87+DMwqGM0vDr6R2TupDJvZfhxRcQf2PD0v6RBuE6Mc3pbCMpvh5nE8Zm3H7xo953NL+ukwqiD0UK77nwE1ybybxjSyjJEPGTXfDzrOtqyQhivH1BjW44EVs/L82jTWiRE0Ru4hksEyGPnMBp0oaSa2EXfBaEK9vwytyYdor0kkS58Jf/gw+Fr694Fu7e+MlKwIRO+Ynos6CatINuKjgTGshlPSWSOcEMNAZYyOj8fQpIcSC9geRKObXidC5yisCkKOw0ywVaQWX3LtBrYn0jl5k3DqnEbqJ+YHpeiWxnZ5qcRQHvSsnCiR4Q7DDnm2MVNq3XFyl6isgHSMHDy59kJHTi+bO/ZFy805Gm4rRC4eBQIYXSQpN417immu36gCFA6851
 h+1I7qg9
 q5Ogw+apouRTQYvxxKV/9E2RHZJ8Vcwz3r2slcgHefghOsdaG/xZA5sWvdMkQuuLQSmcdem+i9naDc8uUDdF6IdEbtdVVJ4aQnj2rgzqlkCGxjiKz1C2JCyRhiukVpaLQkAHLRjaZw19OakD3RtckeQSbuTzefYqlUaI6hzUX3gurziV6XXfoM2gcsjuPZsbWk3/oxrgTgRQ2myxa/x2GUfBpUof2Ixa/p4W6rckZLxwJBgeC1FMb6pvuzO+erYXWFYUc7mw8y37qJybDDreRpJnXAs31uY+/OmSEmDlEbiyhTqk1npfUl1sFNO6jJ1Cw1EVACgucHWtRDKFBMwlCe+bXslMDproRKCVrwA+JzAmcOhVssYPCCP3nGoa21m0hA1QYrBQwtNj1uu98UUu+myF19gCu2razOuCTqI+LruwxWW5y+ifYVclw3kwKlv0cqy9Sj7PpGWfSter9nvUrgT6iuFghEiuzel+b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suseendran,

On Wed, Dec 02, 2026 at 12:19:35AM +0000, Suseendran Bhaskaran wrote:
> Many server workloads need a portable, NUMA-aware way to carve out large
> aligned regions of DRAM at boot -- keeping only a modest pool of System
> RAM per NUMA node for the host kernel while handing the rest off to
> external memory consumers outside the buddy allocator and boot vmemmap.
> Common use cases include character DAX (/dev/daxX.Y) backing guest VMs
> across KHO live updates, /dev/pmemX block devices backing fsdax
> filesystems, and other driver-managed memory pools.
> 
> Today there is no portable way to establish that split at boot across
> x86_64 and arm64:
> 
>  - EFI_MEMORY_SP ("Soft Reserved") requires per-host firmware setup, is
>    absent on arm64 DeviceTree, and defaults in dax_hmem to routing via
>    dax_kmem (where onlining overwrites backed VM memory across KHO kexec).
>  - memmap=nn!ss is x86-only and ignores NUMA topology and firmware holes.
>    For example, booting a 2-node x86_64 host (512 GiB total, 256 GiB per
>    node) with memmap=448G!64G leaves NUMA node 1 with 0 kB of System RAM.
>  - cma=, hugetlb_cma=, and reserve_mem= keep pages in System RAM, paying
>    ~16 MiB/GiB of boot struct page arrays upfront and preventing
>    ZONE_DEVICE or driver-managed attachment.
>  - Runtime memory offlining cannot guarantee 1 GiB physical contiguity
>    after early allocations (and boot RAM cannot be offlined on arm64).
> 
> Design
> ------
> This series adds CONFIG_EXTMEM and a single boot parameter:
>   extmem=[<nid>|all:]<size|max>[:<align>][:keep=<size>][,...]
> 
>   <nid>|all    target node, every node with RAM, or any node if omitted
>   <size|max>   bytes to carve (multiple of <align>), or "max" for all
>                available aligned RAM above 4 GiB and keep=<size>
>   <align>      power-of-two alignment >= section size (default: 128M on
>                4K/16K pages, 512M on 64K pages)
>   keep=<size>  minimum System RAM to leave uncarved on the target node(s)

I agree that we need a generic way to define memory carve-outs, but I doubt
that a command line parameter is the way to go.
 
> The idea of extmem= is a software-defined, NUMA-aware counterpart to EFI
> Soft Reserved memory that feeds existing DAX and libnvdimm drivers rather
> than introducing a workload-specific allocator:
> 
>  1. Early boot switches pre-NUMA allocations bottom-up (and prefers
>     cold-boot x86_64 physical KASLR slots below 4 GiB), then carves
>     aligned ranges per NUMA node right after SRAT/DT parsing -- before
>     NODE_DATA, vmemmap, or KASAN shadow allocation -- leaving at least
>     keep=<size> of System RAM on each node.
>  2. Before SMP bringup, carved ranges are unmapped from the direct/linear
>     map so runtime ZONE_DEVICE mapping and hotplug work unchanged.

That sounds backwards to me. These ranges should not be mapped from the
start.

>  3. Each carved range is split out of System RAM in /proc/iomem and
>     published as a neutral "extmem" platform device:
>     - dax_hmem binds it by default as device_dax (honoring 1 GiB PUD or
>       2 MiB PMD alignment without zeroing memory; dax_hmem.region_idle=1
>       leaves the DAX region unallocated for daxctl reconfiguration).
>     - Alternatively, unbinding hmem and binding ramdax via driver_override
>       exposes /dev/pmemX block devices for fsdax filesystems.
>  4. Across KHO kexec, extmem preserves its region table in a small KHO
>     subtree and revives the exact same physical ranges before
>     kho_memory_init_early() marks unpreserved RAM allocatable.
> 
> Series layout (11 patches)
> --------------------------
>  - Patches 1-2: Fix 4 GiB clamping and memblock flag handling in
>    multi-range CMA search, then factor that range picker into memblock
>    so CMA and extmem share one implementation (plus memblock tests).
>  - Patches 3-4: Pre-SMP direct/linear-map unmap helpers on x86_64 and
>    arm64.
>  - Patch 5: Core extmem= parser, per-node carving, /proc/iomem split,
>    and "extmem" platform device registration.
>  - Patch 6: dax_hmem binding for "extmem" devices with per-region
>    alignment.
>  - Patches 7-9: Fix ramdax devres teardown and probe validation, then
>    support binding "extmem" devices via driver_override.
>  - Patch 10: Keep cold-boot x86_64 physical KASLR below 4 GiB when
>    extmem= is set.
>  - Patch 11: KHO kexec preservation and revival for carved regions.
> 
> Note on staging: patches 1, 7, and 8 are self-contained prerequisite
> bugfixes included here so the RFC applies and runs cleanly as one series;
> happy to send them separately for review if that is preferred.
> 
> Validation
> ----------
> Tested on akpm/mm-new (872ceec1e3ca) + this series with zero kernel
> warnings on bare-metal x86_64 (2-socket, 240-CPU Xeon Platinum 8581C,
> 768 GiB total, 2 NUMA nodes) and arm64 (64-CPU Ampere Altra, 256 GiB):
> 
>  - Carving and vmemmap savings (extmem=all:max:1G:keep=32G):
>    * x86_64: carved 701 GiB (350 + 351 GiB), retaining 33.1 / 32.3 GiB
>      System RAM per node; boot reserved memory dropped 12.20 -> 1.25 GiB.
>    * arm64: carved 223 GiB; boot reserved memory dropped 4.84 -> 1.03 GiB.
>  - Direct/linear-map unmap and alignment:
>    * On x86_64, unbinding hmem (or booting with dax_hmem.region_idle=1)
>      dropped DirectMap1G by exactly 701 GiB; a 32 GiB, 128 MiB-aligned
>      carveout straddling 1 GiB boundaries dropped 31 GiB DirectMap1G +
>      1 GiB DirectMap2M with zero 4 KiB fragmentation.
>    * dax_hmem enforced 1 GiB PUD alignment on x86_64 and capped to 2 MiB
>      PMD on arm64; hugetlb_cma=2G coexisted cleanly on both.
>  - Driver handoff and KHO kexec:
>    * Verified hmem <-> ramdax switching (ext4 -o dax=always on /dev/pmemX)
>      and bare-metal KHO kexec byte-for-byte preservation on both
>      architectures.
> 
> Example output on the 2-node x86_64 host with extmem=all:max:1G:keep=32G:
> 
>   dmesg:
>     extmem: carved [0x00000008c0000000-0x000000603fffffff] (358400 MiB) on node 0
>     extmem: carved [0x0000006880000000-0x000000c03fffffff] (359424 MiB) on node 1
> 
>   /proc/iomem (above 4 GiB):
>     100000000-8bfffffff : System RAM
>     8c0000000-603fffffff : External Memory
>       8c0000000-603fffffff : dax0.0
>     6040000000-6075ffffff : System RAM
>     6080000000-687fffffff : System RAM
>     6880000000-c03fffffff : External Memory
>       6880000000-c03fffffff : dax1.0
>     c040000000-c077ffffff : System RAM
> 
> Things I would like feedback on:
> --------------------------------
> 
>  1. Driver binding: extmem registers neutral "extmem" platform devices
>     matched by dax_hmem by default and claimable by ramdax via
>     driver_override (like e820_pmem and pmem-region). Does this match
>     DAX/nvdimm expectations?
>  2. Direct map lifecycle: patches 3-4 unmap carved ranges pre-SMP so
>     runtime arch_add_memory() / arch_remove_memory() stay untouched. Do
>     x86 and arm64 maintainers prefer this over teaching runtime hotplug
>     to split/overwrite boot mappings?
>  3. Syntax and alignment: any concerns with the extmem= syntax or with
>     requiring at least sparsemem section alignment (128 MiB on 4K/16K
>     pages, 512 MiB on 64K pages)?
>  4. x86_64 physical KASLR: patch 10 prefers cold-boot physical KASLR
>     slots below 4 GiB (keeping virtual KASLR unchanged) to avoid
>     splitting a node's carved region around a random high kernel
>     placement. Would x86 maintainers prefer this, or accepting split
>     extmem regions around high KASLR slots?
> 
> Based on akpm/mm-new (872ceec1e3ca).
> 
> Suseendran Bhaskaran (11):
>   mm/cma: clamp multi-range search to 4G and honor memblock flags
>   mm/memblock: factor out multi-range contiguous reservation helper from
>     CMA
>   x86/mm: add early direct-map unmap helpers for boot carveouts
>   arm64/mm: support unmapping boot carveouts from the linear map
>   mm/extmem: add architecture-neutral external memory subsystem
>   dax/hmem: bind extmem platform devices with per-region alignment
>   nvdimm/ramdax: manage bus and DIMM allocations with devres
>   nvdimm/ramdax: harden probe checks and select NUMA_KEEP_MEMINFO
>   nvdimm/ramdax: support binding extmem platform devices
>   x86/kaslr: avoid placing kernel in carvable high memory when extmem=
>     is set
>   mm/extmem: preserve carved regions across KHO kexec
> 
>  .../admin-guide/kernel-parameters.txt         |  23 +
>  Documentation/core-api/kho/abi.rst            |   5 +
>  MAINTAINERS                                   |   8 +
>  arch/arm64/mm/init.c                          |   3 +
>  arch/arm64/mm/mmu.c                           |  56 ++-
>  arch/x86/boot/compressed/kaslr.c              |  30 +-
>  arch/x86/mm/init_64.c                         |  87 ++++
>  arch/x86/mm/numa.c                            |   3 +
>  drivers/dax/Kconfig                           |   2 +-
>  drivers/dax/hmem/hmem.c                       |  27 +-
>  drivers/nvdimm/Kconfig                        |  15 +-
>  drivers/nvdimm/ramdax.c                       | 135 +++---
>  include/linux/extmem.h                        |  21 +
>  include/linux/kexec_handover.h                |   6 +
>  include/linux/kho/abi/extmem.h                |  55 +++
>  include/linux/memory_hotplug.h                |   4 +
>  include/linux/memregion.h                     |   1 +
>  kernel/liveupdate/kexec_handover.c            |  31 ++
>  mm/Kconfig                                    |  12 +
>  mm/Makefile                                   |   4 +
>  mm/arch_numa.c                                |   3 +
>  mm/cma.c                                      | 102 ++---
>  mm/extmem.c                                   | 424 ++++++++++++++++++
>  mm/extmem.h                                   |  29 ++
>  mm/extmem_kho.c                               | 188 ++++++++
>  mm/memblock.c                                 | 120 +++++
>  mm/mm_init.c                                  |   2 +
>  mm/mm_init.h                                  |  17 +
>  tools/testing/memblock/Makefile               |   2 +-
>  tools/testing/memblock/main.c                 |   2 +
>  tools/testing/memblock/mm_init.h              |  23 +-
>  .../testing/memblock/tests/alloc_multi_api.c  | 103 +++++
>  .../testing/memblock/tests/alloc_multi_api.h  |   9 +
>  33 files changed, 1373 insertions(+), 179 deletions(-)
>  create mode 100644 include/linux/extmem.h
>  create mode 100644 include/linux/kho/abi/extmem.h
>  create mode 100644 mm/extmem.c
>  create mode 100644 mm/extmem.h
>  create mode 100644 mm/extmem_kho.c
>  create mode 100644 tools/testing/memblock/tests/alloc_multi_api.c
>  create mode 100644 tools/testing/memblock/tests/alloc_multi_api.h
> 
> 
> base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f

-- 
Sincerely yours,
Mike.

