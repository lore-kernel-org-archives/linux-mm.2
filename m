Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42237606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 01:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcS17tAS
Received: by kanga.kvack.org (Postfix)
	id 699656B00EF; Sat, 12 Dec 2026 20:29:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64A426B05B1; Sat, 12 Dec 2026 20:29:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 538F06B05B2; Sat, 12 Dec 2026 20:29:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 294516B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:29:53 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 06F70140D59
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:29:46 +0000 (UTC)
X-FDA: 85537227972.12.35A8C2A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 600D920004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:29:44 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hcS17tAS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797125384;
	b=ToF8YLlELjdf6uH7HCyvySpbDWClqJ/TncMdG30GeEOhTIHBy+X6ZxXkrS071Tdr0OtSFN
	miKhU1i6qO08LHA0U94B1h1RyMaAR56Re+xcC8m3wlAm4/Md9iaF4kESvWpruYFIyQlvXk
	BElsbZNMGtpYfbLrwhOzCJiAXXF60EU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797125384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=aaNV41XyELhyoQyAya2yik+Y7hsEuc0HTKoIwIM570o=;
	b=OG/AVpbGAcSSTY1goAn3WzWjnWpkL30GRWomWHmoA2+EQKykZ9RF/hfCQEsCNrxRkwF4lq
	ioZQncXXrEsWa9TJA3sHxGc8/komuGjWlABkKcbml+MqW+IVbiq5QFpVfC2QcDQF4Xjz5O
	HcbHW5haGoeU+ALKxZ4wCu8m4yIKF3E=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hcS17tAS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84D3242D99;
	Sun, 13 Dec 2026 01:29:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C0E1F00936;
	Sun, 13 Dec 2026 01:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797125383;
	bh=aaNV41XyELhyoQyAya2yik+Y7hsEuc0HTKoIwIM570o=;
	h=From:To:Cc:Subject:Date;
	b=hcS17tASyCAOtKDICfLduEbUlTxN/TILV4O9hK0PrO1oMS4oGSpYC58rLU1K2V0OE
	 EE9beM7P/M9yWrEZuEWFsoclJxKv7CZDXuyfLzMIQFPKyKVKoeDig6KnM9VlYlpduT
	 Vi1CFBKG0fpCJwq/AoS+LGO49CasWXVkDsrLS5wHQWEAyaN3IYQ1siwY8XH6zD8WV6
	 k2RYeCTEYHhYzOGvq0kSIoA83wEwm6GOMQXdOWmGuhCGC+GM/mnpw+6f4EiUp2dmqh
	 PxHuvQBf+AKx2nfd98lv3kdTDO1IPZUMvjIjYdAmdfe1uHRJCbA7sKkP7YJ8YyUOuT
	 HzJH4OzoCE7kA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: kernel-team@meta.com,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Breno Leitao <leitao@debian.org>,
	Chris Mason <mason@kernel.org>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Puranjay Mohan <puranjay@kernel.org>,
	Sang-Heon Jeon <ekffu200098@gmail.com>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] slab updates for 7.5
Date: Sun, 13 Dec 2026 01:29:36 +0000
Message-ID: <20261213012939.124500-1-harry@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 600D920004
X-Stat-Signature: 7pfq4smhxzpdmnuq5p74thzimfdq1iqy
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797125384-865349
X-HE-Meta: U2FsdGVkX18RH4Ft24/P5kdiowFG2FFvjxFb+OyjqzpPl8D7B6Kwf010UUHXI6Cdnw+iFsoso680Yy/erxwlVdEkR7RKvsrITAdkUsbLYGNBKueoIu8uGkSQZ80BjBtQnOE5u2aAJ+DAdEPi90T8wP6yFH9EcOyH/Ar7bBFJKpuEfP8zo0O+DryhnfCP5C3Q035i2yCmcQW18Qca9ZGlYub6POARkZZ3AC85QEBAOM6dt9CtOoAzqSW3qHmH4yFD+cJ/VVGVxKc3J9NcBau8WusEYoko0indW08xOCY3ktDcCQM8p9bKaz3VKzzBj9EkwQl3GpdMAmgZhDgYyl4+5gUS9FTm/yJ9ZKhGhG/XX9/FJijP9/1uUufXQAtUXV6dnfy8pVQ8+a4QhX9gQsFOHzHW4GGn8VB1WI88RYuzPjUe98EN/Y245XeZ5qGp+v2SEWDx+HXUs0bevAboph8umCP4ONH0z4F+PaN1C9v7C0+J7yxvZu2iVC799nHqdeyzsWh6oO7M61OwWD+Q+QPAJD/dmWWShkqSg0wZAncPVltDOfo9XBgfZb1yFBO7Cqow3mrk5jy2I/9kE0oPZGaWlEkmOsfl1EkD+vTbyMFAIl+B0PomQOC4dCNwHW/TiMBw3AFeS6RX+YZUlPRXDtBfI1VI9k1A0D4CQqD+kkMseYeFAes+Ng2TTDwiROBLRzFfUG14IkxRWbymWXeHoriB0sroCOwAnCdchupyvfH/gYusR76zmhJWHKyvYRQ5z2V+gRzGpIRwzOSR20AkAeOCn7UxvmmOlRzQ4AzkQufCcDeDdH6GpgzqkrDmVNYV/EjOYOfGpkM/Iaao5fBxKsHIPkvyReIBrkxTl8TZpCR+g9Mj1owRpvZ+cwjUyAK/B3fzt3+GAfdF/Q178HIcZCxVKqIXOqF6WfWJSIYgMV9cyYBIMiv/vVcdOuu7Ublfd9WAR29+r7rBuDl/6kFUYRP
 7y8ZDDHS
 sXXIg3dajzHHCYdXIWLtqOzzV8Ujhcwu8dd7IW30neuG1qFGC8j747A4yTwhJ0DruQNGl1y5AlQAdqmKhhD1hZZ5vnveoO5gOGWX8zb6BQbDXFHp9TgKlDTgS8J/NJu/944IrPZEBjiAWUUlYA5h6CC2+nPhWVSm9xu6P0o7LGrv25oVjAGOEYqcrnw4QuZjd9p11LsF5UImPxsnQtDCqzpSka+l3GkQBCh4TsGzBvV82cmcTFMcgro9QJDNVzF1Obf6c/s0fExhAJpQi0TBkOyusY3+kO1RYY39dFNyep9CsZ1pAto2XdL2/nbsIrm6bNKOYinZW8oEsbuHOH9EtfHil+AAzmjkGsPITF9szxtzgqa3uqJMyaJiWBjKCz8lBXCas96aua6Tw3RUh3yA1Zw9yDgg8v1d5jejfotibNrx8jMGHR7Yrgq/zG9sLiBYq2rjBzBKriZ58E2BguXL1D5EswZjvkIX/qT4Ba5Xj3dvvjDWZ9w4oMMHvAiqGxkaPF9V6hjRYIAr8NAGbPBT2Oa1KrnDlTdy2q6uX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Harry Yoo <harry@kernel.org>

Hi David,

please pull the latest slab updates from:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.5


Note that the kmalloc_nolock topic branch is based on d866d5bafc5e to
avoid a conflict with e212c463eee9 ("mm/kasan: detect double-free
involving kfree_rcu_sheaf()").

Thanks,
Harry

======================================

- Rework CONFIG_SLUB_TINY into a boot parameter (slab_tiny=) and
  deprecate the Kconfig option. This allows trading SMP scalability for
  a smaller memory footprint without building a separate kernel, e.g.
  when kdump uses the same kernel as production. The new slab_debug=N
  (No-Op) only disables percpu object caching, without any actual
  debugging. (Vlastimil Babka)

- Make kmemleak cheaper by allowing sheaves for its SLAB_NOLEAKTRACE
  metadata cache, and stop kmemleak from reporting rcu sheaves as leaks.
  (Breno Leitao, Nguyen Ngoc Thang)

- Fixes for kmalloc_nolock() and kfree_nolock(): (Harry Yoo)
  - Fix a deadlock on memcg charge failure.
  - Fix a deadlock in obj_cgroup release.
  - Fix a deadlock in the cpuset check.
  - Fix a possible hang in deferred_work_barrier().

- Stable fixes:
  - Fix __GFP_NOFAIL handling when refilling sheaves. (Vlastimil Babka)
  - Fix kmem_cache_prefill_sheaf() returning NULL for an OOM victim
    despite __GFP_NOFAIL. (Chris Mason)
  - Fix slab_debug=O creating duplicate ids in /sys/kernel/slab and
    placing slabobj_ext out of bounds. (Chris Mason)
  - Fix kvrealloc() with __GFP_ZERO leaving non-zero bytes beyond the
    previously requested size with slab_debug=U. (Sang-Heon Jeon)
  - Make kmem_buckets provide the kmalloc alignment. (Vlastimil Babka)
  - Fix a duplicate trace_kmalloc() for large kmalloc. (Hao Li)

- mempool fixes:
  - Fix min_nr exceeding the elements array after concurrent resizes.
    (Nickolai Zeldovich)
  - Fix missing allocation tags in mempool_resize(). (Chris Mason)
  - Account the element array to the caller instead of mm/mempool.c.
    (David Hildenbrand)

- Various misc fixes and cleanups. (Hao Li, Puranjay Mohan,
  Sang-Heon Jeon, Tiezhu Yang, Xuewen Wang)

----------------------------------------------------------------
The following changes since commit d866d5bafc5e1417032255002e95f8ec3121754b:

  Merge tag 'mm-hotfixes-stable-2026-11-17-19-55' of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm (2026-11-18 09:01:16 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.5

for you to fetch changes up to 203c05046b917ccff1f9a702ec9ec7260be91c3f:

  Merge branch 'slab/for-7.5/slab_tiny' into slab/for-next (2026-12-12 15:01:36 +0000)

----------------------------------------------------------------
slab changes for 7.5

----------------------------------------------------------------
Breno Leitao (1):
      slab: allow sheaves for SLAB_NOLEAKTRACE caches

Chris Mason (4):
      mempool: fix missing alloc tagging in mempool_resize()
      mm/slab: keep caches that drop debug flags unmergeable
      mm/slab: clear stale layout values in calculate_sizes()
      mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()

David Hildenbrand (Arm) (1):
      mempool: account the element array to the caller

Hao Li (2):
      mm/slab: don't set SLAB_MAY_ACCOUNT for KMALLOC_PARTITION_CACHES
      slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()

Harry Yoo (Meta) (11):
      mm/memcontrol: defer obj_cgroup_release() to irq_work
      mm/slab: pass free_flags to slab_free_hook()
      mm/slab: handle SLAB_FREE_NOLOCK in slab_free_hook() instead of open coding
      mm/slab: fix a deadlock in memcg_alloc_abort_single()
      mm/slab: serialize deferred_work_barrier()
      mm/slab: refactor free_to_pcs()
      mm/slab: call debug_locks and KCSAN checks in kfree_nolock()
      mm/slab: do not check the cpuset if !allow_spin in get_from_any_partial()
      Merge branch 'slab/for-7.5/slabinfo' into slab/for-next
      Merge branch 'slab/for-7.5/kmalloc_nolock' into slab/for-next
      Merge branch 'slab/for-7.5/slab_tiny' into slab/for-next

Nguyen Ngoc Thang (1):
      mm/slub: don't let kmemleak report rcu sheaves

Nickolai Zeldovich (1):
      mempool: fix min_nr exceeding the elements array after concurrent resizes

Puranjay Mohan (1):
      mm/slab: Call call_rcu() directly from __kfree_rcu_sheaf() in any context

Sang-Heon Jeon (2):
      mm/slab: remove outdated comment in create_kmalloc_caches()
      mm/slub: copy only the requested size in kvrealloc()

Tiezhu Yang (1):
      mm/slub: Genericize x86-specific cmpxchg16b comment

Vlastimil Babka (SUSE) (13):
      slab, kunit: pin test slabs by an extra allocation
      kasan, kunit: pin test slabs by an extra allocation
      mm, slab: refactor slab_min/max_order handling
      mm, slab: introduce slab_debug=N
      mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY
      mm, slab: make SLUB_TINY handling dynamic for sizing decisions
      mm, slab: convert CONFIG_SLUB_TINY checks to kmem_cache_debug()
      mm, slab: remove remaining compile-time checks for CONFIG_SLUB_TINY
      mm, slab: add slab_tiny boot param
      mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects
      mm/slab: drop __GFP_NOFAIL when refilling sheaves
      mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
      mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()

Xuewen Wang (2):
      tools/mm: slabinfo: fix inverted numeric sorting
      tools/mm: slabinfo: preserve the average partial object count

 Documentation/admin-guide/kernel-parameters.txt |   4 +
 Documentation/admin-guide/mm/slab.rst           |  18 +-
 include/linux/memcontrol.h                      |   2 +
 include/linux/mempool.h                         |   7 +-
 include/linux/slab.h                            |  17 +-
 lib/Kconfig.kasan                               |   2 +-
 lib/tests/slub_kunit.c                          |  36 +-
 mm/Kconfig                                      |  16 +-
 mm/Kconfig.debug                                |   2 +-
 mm/kasan/kasan_test_c.c                         |  25 +-
 mm/memcontrol.c                                 |  27 +-
 mm/mempool.c                                    |  27 +-
 mm/slab.h                                       |  47 +-
 mm/slab_common.c                                |  80 +--
 mm/slub.c                                       | 622 +++++++++++++-----------
 tools/mm/slabinfo.c                             |   9 +-
 16 files changed, 561 insertions(+), 380 deletions(-)

