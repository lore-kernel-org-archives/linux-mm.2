Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6B16606A686
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwCH3iyk
Received: by kanga.kvack.org (Postfix)
	id A8B986B05B0; Wed, 30 Dec 2026 21:00:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A63446B05B1; Wed, 30 Dec 2026 21:00:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 951BF6B05B2; Wed, 30 Dec 2026 21:00:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5F74C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:00:00 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B2D631C3DE0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:59:59 +0000 (UTC)
X-FDA: 85602622518.20.CF401BB
Received: from out-187.mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8E383180005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:59:57 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wwCH3iyk;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.187 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798682398;
	b=CY+ot+ojtCaKrs/mQTe0DPu+6nP7BLgjtStqholuexTiBhgjlp/rJjGqeBWX0IQAbYCat/
	b8x5AYfBKIJc7KK8ouT6q1AdPgmBd4vizJgw7oG73s4LdNh8NRlfqdXtmMgUqk4ojC1W64
	B81ywRnS1m8ZThqvupuKcAklgLSnOIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798682398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JnTU6LTAoV4iiXIfaJN+DemfRIznvVGu6zFDB7lTbT0=;
	b=taEZyMIo31Su5IPpjtpe4kApzZlueN9njFMZLBS5i3CFKE4M8Q/DA8dPO6Yjls7Ynrew+Z
	MvUKkEGyj4g7JPlHIT3KPZauOSiHTBm4bIQfKhVJsgW3tBHATY/+LHJYGlDyH7a/8komUD
	Fah6dE9r6Y1aZX8AQqDEduxXkiX0YAo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=wwCH3iyk;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.187 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FefDsvpkx9g+ZY7sXTyr1Tdm8MXw9KDtcwARtx2/y4Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798682395; v=1; x=1799287195;
 b=wwCH3iyky5FYwQ9GgxMwQs9LNFQcHZc/eQY7NxvRDFx+r2BjTPAVjDJ4z/9e+QGUR9dXcxIM
 DzqEM3ilLjWXVjmWBEyimtF3q1306ZmOtv979uSNqjl2iOR6MhAfl+DPUgu0GWJRMNyiwls8qFC
 ZZDC2P65TH9yU/iI20zrgeNg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e08fd723a51f7fa4;
	Thu, 31 Dec 2026 01:59:54 +0000
X-Mizu-Trace-ID: e08fd723a51f7fa4
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH 00/39] mm: end-of-year tidy: drop unused exports
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
Date: Thu, 31 Dec 2026 09:59:35 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Alexander Potapenko <glider@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Gregory Price <gourry@gourry.net>,
 Harry Yoo <harry@kernel.org>,
 Hugh Dickins <hughd@google.com>,
 Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Michal Hocko <mhocko@kernel.org>,
 Oscar Salvador <osalvador@suse.de>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>,
 Alistair Popple <apopple@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Dmitry Vyukov <dvyukov@google.com>,
 Hao Li <hao.li@linux.dev>,
 John Hubbard <jhubbard@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Marco Elver <elver@google.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Zi Yan <ziy@nvidia.com>,
 Christoph Hellwig <hch@lst.de>,
 cgroups@vger.kernel.org,
 kasan-dev@googlegroups.com,
 linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <CF1E2D98-48F8-4913-8C00-BD45DFB7790E@linux.dev>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8E383180005
X-Rspam-User:
X-Stat-Signature: rfm8tazk4abufebfitoa349eyyhjzt4n
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798682397-468986
X-HE-Meta: U2FsdGVkX1+OBo93fv2Q6WNFJhRflALjg9BAVvStb/SSs8lZyKv3BVCRvlK0QO3W4WTh+oBm91MJCKvh94c4agsUWeMRS/Z1wkin8+khRFu6z8fPOaxAtWA5xNSVAzJrc5aHY7vImoaboCm1BjOcaC0Uz+LZvEuS0K6SUC2iQLBSGOu42oocHVaMBmbyErr7PYtpz6zEU2QpyoYWoSP3ZPR1ykjpcbgKS0+l8MH6MUU2zy5MwEUBklcYCnS0rrmVpDfl+iqu7kra7nSJZ9j2vOPIc24+MGMvPOvs3eCinuXNAIl5lsfTwVVytz236wtJqqCCVVWZxu//vg7qnwWzScLW7We52y2tHQmEZUkbxRcVZHovSlZKjC9OkAhK+N8f+tVqlsjJ4o7rbsYBQ1dyahkEFyZ4S9wmXxZxStNOz/RgzSNeqtCYWMX+4g6qBjpetehCL/9NqzbRBYRbhLGuvOcZZ4XzvS+rtE8bgA5KYX+hiQP6Jx0Q2a0UywxUIqNA/y6NEX/qIgUTEd2Y1mE8Wiu9VhLjmicXKggCcNCqHDbeaqVMOwOsS1/N8xGKpcsKmMvS8tMeyOM1iQuQUIWi/tqbB0rs1OvEu1rsNH5ysc6G/LNg0eRDauffzjWr1Otk6NIwegxSJCaocfl2zA0vK2bVtBzeOSmmRKXTHd5kWG/InjzFbWoWLW9+WTQKwHgZdRxEykZ0Np1pfdx+l6h0DZU1ntbGmyeffR+ZoE8vy2oBRA3OMmp0nykLjkBxZqDtDWxzwy2HagYla35DbvOmq8DS89f3aOP88ZCdOHAe1QfTBiPGhEhp9LFS5MUBb71rf0O1V5LmyJ146LhbI1k+L6I453RVkUY8LshkROu3BsV1QdVZ/V6bTb3Jaby1kOrfuG0XooYrgJOKlSRrik08v6DSLA1Er2jgqvc1YHGBMNI1lWLNgNntcNAn6mAzNb8YLbC2pmLDVVY1gXSitWJ
 Y2hs0pFD
 Vdc+BnyXnNCUKdoAX7ZmcK7+8YRQTVVV48TVlnKsZKetbiZeIvmI/9hhsBrgwHDVpHIp+4Fgf+Ts/PP3HEskXdvXnqQ5/UW7kAi7m9dQKBx0rWHj9K4/uETaevERkelRTZPPlnpAx7Mz1N2DJ7s3O3L3QAtSDGugrgj3iiY/saDK0qGn+xx3/8cDCS92EaRszEm0SZTvgc7B4yBQja7MMzbWowwoBWsKruOYaV8F4Ny2zjN0sEQRy2vdt8dM96wqhkWvRNZ8BwwK0QvCTVGPeuhnNU01ERDRr+WvGww08O1cNJLguR9te13nbqEm+9uWFGOytTH55ZE5xZewvdwT0+xIuU6mGuTmheNig59LR/O67yv7SPRnTrZ6/5kY/Va9T86zhcz4W6F6V04WQjjvaiGLOAiq6jwBFuy+oxxaikADHwJr2cmpBXxTvoS05qrsFBJLiS8CEmm2rliSG8LCyzsAkkkOVfW8NU7XyS/97zEAW/qYCmEIfCZYgqVBIZ/dSl1HLqND+m1oGZjHoheT3LXuAu4p/I0p3Ovjxg5ssp4mF8lc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 31, 2026, at 03:43, Mike Rapoport (Microsoft) <rppt@kernel.org> =
wrote:
>=20
> After looking at Paul's patch [1] that restored CONFIG_BPF_SYSCALL =
guards
> for copy_remote_vm_str() I asked an LLM to check for exported symbols =
that
> are not used by in-tree module.
>=20
> It found some :)
>=20
> And while on it, I made several functions private to mm and several =
other
> functions static.
>=20
> [1] =
https://lore.kernel.org/all/20261230113900.536865-1-pmenzel@molgen.mpg.de
>=20
> ---
> Mike Rapoport (Microsoft) (39):
>      mm/page_alloc: don't export __alloc_frozen_pages_noprof() to =
modules
>      mm/page_alloc: make alloc_contig_frozen_pages() private to mm
>      mm/page_alloc: don't export alloc_contig_frozen_pages_noprof() to =
modules
>      mm/page_alloc: make alloc_contig_frozen_range() private to mm
>      mm/page_alloc: don't export alloc_contig_frozen_range_noprof() to =
modules
>      mm/page_alloc: make free_contig_frozen_range() private to mm
>      mm/page_alloc: don't export free_contig_frozen_range() to modules
>      slab: don't export kmem_buckets_create() to modules
>      slab: don't export kmem_cache_charge() to modules
>      slab: don't export kmem_dump_obj() to modules
>      slab: don't export kvfree_atomic() to modules
>      mm/filemap: don't export add_to_page_cache_lru() to modules
>      mm/filemap: don't export kiocb_invalidate_pages() to modules
>      mm/filemap: don't export page_cache_prev_miss() to modules
>      mm/filemap: remove unused replace_page_cache_folio()
>      mm/gup: make fault_in_writeable() static
>      mm/debug: don't export dump_mm() to modules
>      mm/debug: move dump_vmg() to the VMA headers
>      mm/debug: don't export dump_vmg() to modules
>      kmsan: remove unused kmsan_poison_memory()
>      mm/lru: don't export folio_add_lru() to modules
>      mm/memcontrol: don't export get_mem_cgroup_from_mm() to modules
>      mm/memory: don't export vm_insert_pages() to modules
>      mm/memory-tiers: make alloc_memory_type() static
>      mm/memory-tiers: make put_memory_type() static
>      mm/memory_hotplug: don't export try_offline_node() to modules
>      mm/mempolicy: don't export get_task_policy() to modules
>      mm/mempolicy: don't export nearest_node_nodemask() to modules
>      mempool: don't export mempool_free_bulk() to modules
>      mm/memremap: don't export get_dev_pagemap() to modules
>      mm/migrate: don't export folio_mc_copy() to modules
>      mm/migrate: don't export folio_migrate_flags() to modules
>      mm/migrate: don't export folio_migrate_mapping() to modules
>      mm/shmem: don't export shmem_mapping() to modules
>      mm/util: don't export copy_remote_vm_str() to modules
>      mm/vma: move mmap_action_complete() to the VMA header
>      mm/vma: don't export mmap_action_complete() to modules
>      mm/vma: move mmap_action_prepare() to the VMA header
>      mm/vma: don't export mmap_action_prepare() to modules

Nice cleanup. I've reviewed the entire series, and all of the changes =
are
very straightforward. Therefore, for the whole series, LGTM.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

>=20
> include/linux/gfp.h          | 11 ----------
> include/linux/kmsan-checks.h | 16 --------------
> include/linux/memory-tiers.h | 14 ------------
> include/linux/mm.h           |  4 ----
> include/linux/mmdebug.h      | 12 ----------
> include/linux/pagemap.h      |  2 --
> mm/cma.c                     |  1 +
> mm/debug.c                   |  2 --
> mm/filemap.c                 | 52 =
--------------------------------------------
> mm/folio-compat.c            |  1 -
> mm/folio.c                   |  1 -
> mm/gup.c                     |  3 +--
> mm/kmsan/hooks.c             | 21 ++----------------
> mm/memcontrol.c              |  1 -
> mm/memory-tiers.c            |  6 ++---
> mm/memory.c                  |  1 -
> mm/memory_hotplug.c          |  1 -
> mm/mempolicy.c               |  2 --
> mm/mempool.c                 |  1 -
> mm/memremap.c                |  1 -
> mm/migrate.c                 |  2 --
> mm/nommu.c                   |  1 -
> mm/page_alloc.c              |  4 ----
> mm/page_alloc.h              | 15 +++++++++++++
> mm/shmem.c                   |  1 -
> mm/slab_common.c             |  2 --
> mm/slub.c                    |  2 --
> mm/util.c                    |  6 -----
> mm/vma.h                     |  6 +++++
> mm/vma_internal.h            | 14 ++++++++++++
> 30 files changed, 41 insertions(+), 165 deletions(-)
> ---
> base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
> change-id: 20261230-mm-drop-unused-exports-7151bfd369ba
>=20
> --
> Sincerely yours,
> Mike.
>=20


