Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 174A7606A685
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmaLYsOg
Received: by kanga.kvack.org (Postfix)
	id B29B16B05B2; Wed, 30 Dec 2026 14:43:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADA496B05B3; Wed, 30 Dec 2026 14:43:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C8AC6B05B4; Wed, 30 Dec 2026 14:43:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2C9886B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:43:33 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 96802160BF4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:32 +0000 (UTC)
X-FDA: 85601673864.21.794CBAF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id D46C8C0004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mmaLYsOg;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659811;
	b=QX4lBrjC6tjr4+s0KSVaZEDYOUEi6J2ohfpwly0lD0Y/3yhIaHTJ3WroFrWuhVAFxwoLg2
	YmYrxdPLXV9GA2QA6mXXJBIkEEhz2jVWCH3qZGT3KD6wijBgeoN9moRtVvfhWZM6O4Ydi3
	mEakfBfoT4SWoqaS0peask/jsbUwJpQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=n8XnO30gubKoeGQByw1qne3ktZc+m4DMY0dpVGnfbqQ=;
	b=bh74pcGV/d8DyrAWptMPVR0ilRCn+vglgSyDHYvHfym3tGqYhVy9iWinc+0yOJBX8n2ib8
	xRtgbyi5XJweReHRUluOXk38NWzsDnfN8FiVu1jNB2VphjZR0Mudub7dg0WHPyPq5Qur3L
	PkqPxsm2qL+purCRmZnp4Ma7MHzhACQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mmaLYsOg;
	spf=pass (imf28.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E2FB4091D;
	Wed, 30 Dec 2026 19:43:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B56F1F000DA;
	Wed, 30 Dec 2026 19:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659809;
	bh=n8XnO30gubKoeGQByw1qne3ktZc+m4DMY0dpVGnfbqQ=;
	h=From:Subject:Date:To:Cc;
	b=mmaLYsOgSxWL+DjM1c+puGNEt0NaOSs3XTJhcUykmywDiuGHkWVajclFFHrEn6pid
	 jZn2mlHEBaIr7mV40PqzqFVR0YyGnz2mxKP4reRq6aYsqPwjVIl59KK2qE8tiDusxP
	 EKqhG7QCFGWwFYL4lG6IFl1+CcPPo7IHTRhIXgoe+9ccwTpeyfJx5FRDeL5kl3/+Zz
	 1ifJsEoF+IWqEGYkdYTUo/MNOhTIlrf1xVkvPqpdJ1EGOmdSqZwF9J6RqyjN5fkQwp
	 CWgjDN5Za59nbc1DB9yRY/yzUjMIwLJOrlA5cxwPpLGDYt5AkFhK1wmKvb+mccrUlP
	 2NvUTWZYs8rzA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH 00/39] mm: end-of-year tidy: drop unused exports
Date: Wed, 30 Dec 2026 21:43:14 +0200
Message-Id: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSwqDQBAFryK9ThNHiSG5SnAxn1Y7MDPSrUEQ7
 54xWdbjVe2gJEwKz2oHoQ8r51TAXCrwk00jIYfC0NRNZ5q2xhgxSJ5xTatSQNrmLIvi3dyMG0L
 bPZyFIs9CA2+/8Kv/s67uTX45a+fDWSV0YpOfzikLj5yu0epCAsfxBQEXhMqaAAAA
X-Change-ID: 20261230-mm-drop-unused-exports-7151bfd369ba
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D46C8C0004
X-Rspam-User:
X-Stat-Signature: wg7yiptwhd8tofnqaa71s3b9ybfyr31b
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659810-774029
X-HE-Meta: U2FsdGVkX1/i9DCWEQgvHAFtpJw9l3v/ddg75Xgd62TvKCU4IunTcuz1wS/uCw5I2xiyiGohIYgsuK8/AhDtpRUEmwdTApnLsqExsh864RtcqsM4FCS1iuZCCUmsnk4Lq9MzaQM2boekIs3IAP/EnWjohOXLljNjhT8y3OUA+i6129KAwO9HZiSIg8qRwlpjvoeQTSWB2lVN158T9WzHSwDUgDqpjkGkabznNjWGmoJSgeV3pwyLEV3XWT9SwYcswiwTLXQSGa0Oq0XfsHBdIfevBbIiZCrTZZZ0S5JggVKxScZMXpA8G823wJ8mFkLkeG83ERSSrbEH9OUgtD6ihsJ0OBOc/6a8IFJBG6iAJD1q+3NDn2gH0JrEoTBg1jY5SLlsfaoxddXoxGow2yc/sLYzxFYrRjJft44PSICjcFNd2T+y5m7Tnc3F87wMwALf6qzPf0o3wM3vs1U5nWQiJyRpoxgh6FmkMFjEXdFogz+uZd8x5+tmm6b/LTxhwGpbTyVOad5hyCWjCoEqnjaGtci6hDohV8DSoXfI4ho3Oh61cp9veJGo0sfVTROE8pQn9gpOq/B1pDfG+LiFW8lUVQqfZsZjQqpBbJ5nho0ILnGTUAC+a6Rmsafm7skdKa50wU4neSXCwWBMnM3Ux8mJPZB8V9rt23+K7XN81NVApbE+4IwHfZwPfXh918zOZK+ITrEsLw+cZiTnHMY8Leojf60+GVeiA86fiwwxJUJ11EVcxdCYFDNNnd176q5q8qhwRE5nl0KOZLK7JNoKIycWAZVrV+6mQwz8OHv8ZTBNXLkLHraTdW4Q4iUHowlAmBGQUa/vNL9RGJTppYE1v7pPEXnACncCifbZV5b/pmvOVNjdO2d8imXGXsB6IfMft+AM//nOJ2tH5ccCxrF+2dF8uR/ScD9fbPUR3tW+ICNsQ0SuT5ZdrhyaoYhQVl2ZV6AmmYm9phJaY6oj2I98n9U
 W/r8OY9Y
 por78uPvd+PdF2Q7qPgyHoeZyHc64qLg1jgpvQtZKEHPe8YiT4lMtYgDNZ8vrE8HKQcXWiILEq+DsyUFnE/UXZbRu8Hz5Pj1vtR4Ob7ATjJULEyy5Kdw5SCcXQNSoIX2Hv/1Ho7yIjo6G1Tcw5nXiejJaQdgdWp/f2LKLDsb1kZfZ2F1jaVT83kwzmlOHCNA83wAUMAYN6o1FRP8AA79pHnWwxz0D3hX/fK8aO3OChPKxeGHlR2YEnaX5VuUCIoQ2G/8or0t2sMwH/hZVxMdk6c4Pd7u08b+OWp/VZwxkDuWHQJeb5BJ9I8QUJ1yRISNzAc7OPQ/QE3B8rFcagFiOHYVPigFKRbyJqWZUfcIV2Za/gFNwzVmBm5kJozXxAlE7Wtdbd7btsrj+T0q0HjzF9zIXS655SQyQ6yID/e16wIts9X1V3aQufnjVBmfd60oiOTyCBjACofpAvq8zcDHdUoNLhshdFeel+rFGXc7B9yLmWGGUHfVwLtD0kH08It+krBM8SB0FsPfiD9NmcBK1v5aCm1lli0+ZRvwpFDA9trRpGAU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After looking at Paul's patch [1] that restored CONFIG_BPF_SYSCALL guards
for copy_remote_vm_str() I asked an LLM to check for exported symbols that
are not used by in-tree module.

It found some :)

And while on it, I made several functions private to mm and several other
functions static.

[1] https://lore.kernel.org/all/20261230113900.536865-1-pmenzel@molgen.mpg.de

---
Mike Rapoport (Microsoft) (39):
      mm/page_alloc: don't export __alloc_frozen_pages_noprof() to modules
      mm/page_alloc: make alloc_contig_frozen_pages() private to mm
      mm/page_alloc: don't export alloc_contig_frozen_pages_noprof() to modules
      mm/page_alloc: make alloc_contig_frozen_range() private to mm
      mm/page_alloc: don't export alloc_contig_frozen_range_noprof() to modules
      mm/page_alloc: make free_contig_frozen_range() private to mm
      mm/page_alloc: don't export free_contig_frozen_range() to modules
      slab: don't export kmem_buckets_create() to modules
      slab: don't export kmem_cache_charge() to modules
      slab: don't export kmem_dump_obj() to modules
      slab: don't export kvfree_atomic() to modules
      mm/filemap: don't export add_to_page_cache_lru() to modules
      mm/filemap: don't export kiocb_invalidate_pages() to modules
      mm/filemap: don't export page_cache_prev_miss() to modules
      mm/filemap: remove unused replace_page_cache_folio()
      mm/gup: make fault_in_writeable() static
      mm/debug: don't export dump_mm() to modules
      mm/debug: move dump_vmg() to the VMA headers
      mm/debug: don't export dump_vmg() to modules
      kmsan: remove unused kmsan_poison_memory()
      mm/lru: don't export folio_add_lru() to modules
      mm/memcontrol: don't export get_mem_cgroup_from_mm() to modules
      mm/memory: don't export vm_insert_pages() to modules
      mm/memory-tiers: make alloc_memory_type() static
      mm/memory-tiers: make put_memory_type() static
      mm/memory_hotplug: don't export try_offline_node() to modules
      mm/mempolicy: don't export get_task_policy() to modules
      mm/mempolicy: don't export nearest_node_nodemask() to modules
      mempool: don't export mempool_free_bulk() to modules
      mm/memremap: don't export get_dev_pagemap() to modules
      mm/migrate: don't export folio_mc_copy() to modules
      mm/migrate: don't export folio_migrate_flags() to modules
      mm/migrate: don't export folio_migrate_mapping() to modules
      mm/shmem: don't export shmem_mapping() to modules
      mm/util: don't export copy_remote_vm_str() to modules
      mm/vma: move mmap_action_complete() to the VMA header
      mm/vma: don't export mmap_action_complete() to modules
      mm/vma: move mmap_action_prepare() to the VMA header
      mm/vma: don't export mmap_action_prepare() to modules

 include/linux/gfp.h          | 11 ----------
 include/linux/kmsan-checks.h | 16 --------------
 include/linux/memory-tiers.h | 14 ------------
 include/linux/mm.h           |  4 ----
 include/linux/mmdebug.h      | 12 ----------
 include/linux/pagemap.h      |  2 --
 mm/cma.c                     |  1 +
 mm/debug.c                   |  2 --
 mm/filemap.c                 | 52 --------------------------------------------
 mm/folio-compat.c            |  1 -
 mm/folio.c                   |  1 -
 mm/gup.c                     |  3 +--
 mm/kmsan/hooks.c             | 21 ++----------------
 mm/memcontrol.c              |  1 -
 mm/memory-tiers.c            |  6 ++---
 mm/memory.c                  |  1 -
 mm/memory_hotplug.c          |  1 -
 mm/mempolicy.c               |  2 --
 mm/mempool.c                 |  1 -
 mm/memremap.c                |  1 -
 mm/migrate.c                 |  2 --
 mm/nommu.c                   |  1 -
 mm/page_alloc.c              |  4 ----
 mm/page_alloc.h              | 15 +++++++++++++
 mm/shmem.c                   |  1 -
 mm/slab_common.c             |  2 --
 mm/slub.c                    |  2 --
 mm/util.c                    |  6 -----
 mm/vma.h                     |  6 +++++
 mm/vma_internal.h            | 14 ++++++++++++
 30 files changed, 41 insertions(+), 165 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-mm-drop-unused-exports-7151bfd369ba

--
Sincerely yours,
Mike.


