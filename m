Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4722A606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gv58OMk8
Received: by kanga.kvack.org (Postfix)
	id 6707A6B05B8; Tue,  1 Dec 2026 09:19:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 648746B05B9; Tue,  1 Dec 2026 09:19:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55F156B05BA; Tue,  1 Dec 2026 09:19:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D6AD6B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BC96CA810A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:20 +0000 (UTC)
X-FDA: 85495621680.26.F168A32
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1F8A410000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:19:17 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gv58OMk8;
	spf=pass (imf05.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796134758;
	b=klwcq99C6s/oOg1ZYUkpI0g+tfil9+5iuymtp1encEKncXLK1G/wDb9RiY3tdPBxgoKWML
	8ybR8Bu4tnedTlgxh6GS3Oo7hv68ICzF8HlRyywsS4g51St22Gctu1hsKY8frMeJsiesCM
	qL62ingUdLU3HEex1gEWYkak2uvLUss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796134758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=+IiDmR940EbtFHlppZSW0PAAkWyPDTRKnNfDcCJE5E0=;
	b=1o4rmmDapKnRrwtWiEG4k0nwPIXFxSNvF5szg1IKp3764gsEkmAV10jHMrGaTVhhKDtKJA
	jAHG+inIPk6QUshTok7ffO8OZElxwhvRvBxGHkxAIQgrVw5jrVPBXPpMTdXYXOBILmCCgD
	w1QwzSIDOGXJs6wgl5fZfuaFFMXP4Y0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gv58OMk8;
	spf=pass (imf05.hostedemail.com: domain of daniel1.byrne@intel.com designates 198.175.65.18 as permitted sender) smtp.mailfrom=daniel1.byrne@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134759; x=1827670759;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+IiDmR940EbtFHlppZSW0PAAkWyPDTRKnNfDcCJE5E0=;
  b=gv58OMk8SYrY9i2hBRdfXPuFyekKlQISelcS6kIQrM53GpwK3V3sC5tC
   Xsiwj2toxmeCVY2skKLphebUTyYDNFgy99A00zAd5ymQXXuVQ2JcicLhQ
   i1jGVUFvIGAN63tCYn/Rd8sThEmhnz+pZQuzUwuesUZ/yl3bRFkAK+zKD
   AWen9x54ZDwTGqHDSKCo1/kutwDjyRXEr88qsMX7J03hVxvraMOxiuld2
   pRD56YW4BeDqmkxUtzvYdLSMi08qRY2hP3COM8QyOUh92Or13p3GNZu+e
   7JJPh7DcGjjcStZO1NeOMA64mnWwhzkvsYK1bl0Xuz1Sk/MUJ+a9TSBZd
   g==;
X-CSE-ConnectionGUID: ncF3+c00SVGFe5Ox5aEUoA==
X-CSE-MsgGUID: RZQLc1MpR2aakS/VG8j5yQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019186"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019186"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:19:16 -0800
X-CSE-ConnectionGUID: ttOFCl99TsSfTqAfu3uJZQ==
X-CSE-MsgGUID: TkYNyW10TTu6GapNdIqo2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13380679"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa005.fm.intel.com with ESMTP; 01 Dec 2026 06:19:13 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>,
	Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>,
	SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>,
	Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [RFC PATCH 00/10] mm/migrate: dcbm for Intel DSA, on top of the batch copy offload RFC v6
Date: Tue,  1 Dec 2026 06:12:49 -0800
Message-ID: <20261201141259.2124188-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1F8A410000D
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: td87nn97ric7fnkdr93wmdu3aei3fuko
X-HE-Tag: 1796134757-536251
X-HE-Meta: U2FsdGVkX19let7d1sWJt5u109x75Cn4SHk0WHAAF9XAJ+8rs2Px3/fBQriwRCaieyrYkhmsDfhpf4s/MVoBZUGX8G/cY3uXruho2B/7tD0vLBiVaXcXrVVJxZeiUR6t3G5rOIi65VQlbpOG0sJyGuOPZAMjWKgXMkdW1Va6aFqznPOKU906wRjoExmLzuWD+Bv4VkzAjhoq5n5Mr0WJ7w8jYnL9QCa9AmJrHKw6Ed/qjPIpV5bWz0lGy3qo3zW77KWNM/NMEfDy1ISjaDOhtg77s4xsibfWTUJL7MkkvfF06aAQuAqjeWZDioJPg0Wogmml/3GCtQzl4SXl1myfkeCZfVpe5jKmauJ2jg3EG2rs61Jp965uXvdOvPv8yvW+pswjZf1b6uffz1evnF3hpWmn0rbUat0Jj/CniK2d974+Tn1bShT0AXy4eGQaxFGj1yNhWOkkVFhlTggm/wDR3AQYVesH0n/KDSGfgmTxyyJnTfeBSTYsP4JZ0KFqnD0uKy/SSSC42UbdBX/ZQPorAsCArg10yJYBkce90kMXr31pAyC/NqMDkZBMOimbQxmvomE+53ST1RUek+p1CYFk3XcNVgOJEOlMDgj+1PhNbfEVgEDB5X7g+Ud1I8OFF2yML8PRs8Vx7ig3wXbNbWKu9prhZRMaYSCfuhfiinJdKzjUzJm0eHwieciWp+O8bjieSjJi0ZqfQXns2C4bPLLrVo8Xb+GqpAWgf6QGwh77LfoAoGEaQCSk9tGwFcTwn2I+qP2MsfbXIbP5rwVqqWzf5sPtAlxYEU0mJULvHE2tDlERLmaqgIXKUJPo6M3RE+JWYymGpVuYM5VF8V5E+p18+iujADyr0nXRi0UIXlCD+IZODddrAxn0PMH1AFh0vPwwbUaD0vfCXY+3yJi753QanHyn0BrBsoSRBTZGsI2xIPJIuPBRNZcOsAZ6EinhxBVLQegk+TmTmci+gLJqIvE
 USFT+QYG
 auh/P8TIiOTGkieD5gqZA7ruwzJQzkMw5poqyeZ/eUF3710nf1+HN6iTVz3mTuuDxBTFK7nBiOfowTcZEQTCSqqzje/FBxUx8O+3Nklzn421VNcevsFValfDVMyNMBd4Jq/8Fo9dNcJU0E+CJk1Gc4CzJY7re9q92M3IjG1yKSoqumgsrLBk9CSFEM3MkhwHCMAv8+QZgexVS87Tuixt14sKMo2txB8RZSyhdrWIk1BcqYmqoMnT4m658V1q4XePeKR1M9mURIKJNfai2GpbM2/JQok2yDGgAo7/5vjoMWuPaUQKf0BfGlT3RG1hAJqJi7okeVZ4kQU/RIUHmqPUqTFkSasH2vfo3VSF06k+T5z9Uy93LN9vl4qnyC0HCMI8u1aGbrQhXRL40Xw6pF3gyO30WPsodXP0k620r8Ft9g2+LCksYyUqPkHlwuUhngtjXWk2F7KMACW2rwOeSQLQEYy9PsVEWXMCu10a/Gx4AFcQbFL8aqQBG488PsV/QewpLG+3E/oKPLLiluPiirKOB4laMQAi3+h3tfImn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is my implementation of dcbm for Intel DSA, on top of RFC v6 of
"Accelerate page migration with batch copying and hardware offload" [1].
It is for reference and for testing next to Ravi's report on v6 [2]. It
is not meant to be merged as it is. The first four patches are
Shivank's, and the rest is meant to be taken into v7 where it can fit.

What this RFC contains:
 - Patches 1 to 4 are patches 1 to 4 of RFC v6, rebased to v7.4-rc2
   with no other change, so that the series applies. Patch 1 applies as
   posted. Patches 2 to 4 are rebased, and every line they change is as
   in the posting.
 - Patches 5 to 7 are fixes to those four, meant to be folded in:
    5. FOLIO_CONTENT_COPIED is bit 2 of the word in which hugetlb keeps
       HPG_temporary, so a surplus hugetlb destination reads as already
       copied and its copy is skipped. This loses the data, with or
       without an offload driver, see "Testing". The marker gets a bit
       of its own on hugetlb, behind two helpers;
    6. a folio with private data, or with a migrate_folio() callback of
       its own, stays off the batch copy, since a copy made ahead of the
       move phase bypasses what those rely on;
    7. the provider is called with the folios of the batch locked, so it
       runs in a NOFS scope.
 - Patches 8 and 9 add to dmaengine what patch 10 uses: DMA_MEMCPY_SG
   again, and a prep flag for the provider's cache-control hint.
 - Patch 10 makes dcbm work on a provider that is shared and completes
   out of order, as DSA does:
    - every descriptor has its own completion, counted down on a
      pending counter, and an error result sends the folio to the CPU
      copy;
    - the channels are requested once, when offloading is enabled, and
      held. Concurrent batches share them through per-channel trylocks,
      and a batch that finds every channel busy is copied on the CPU;
    - source and destination are mapped per folio and paired by folio,
      without scatterlists that have to merge alike on both sides;
    - a batch keeps a bounded number of descriptors in flight on a
      channel, since a work queue has a fixed pool of them;
    - no timeout and no terminate. terminate_all acts on the whole
      channel and would end the other batches on it;
    - on a provider with DMA_MEMCPY_SG a slice goes out as
      scatter-gather transactions, and the copies ask for the
      cache-control hint unless a module parameter turns it off.

Against the three topics of Ravi's report [2]:

1. Channel lifetime. Patch 10 holds the channels. A provider that goes
   away under them is not handled in this series. That needs the
   dmaengine side first. I have a series for it that is not posted yet:
   the core marks a channel that its provider removes under clients as
   detached, the channel takes no new work, and the client releases it
   when it sees dma_chan_detached(). It builds on the two helpers of
   [3]. The dcbm side that releases such a channel follows with it.

2. Completion order. Patch 10 counts every descriptor on every
   provider and does not test DMA_COMPLETION_NO_ORDER. That capability
   goes away in my polled-status series [4], whose v2 is in
   preparation. With it a client can also wait for a descriptor by its
   cookie, and a descriptor without DMA_PREP_INTERRUPT no longer stays
   allocated on DSA.

3. Timeouts and failed channels. Patch 10 only waits. What I am working
   on beyond it is not in this series: a device whose completions are
   overdue takes no new work until everything out on it has landed, and
   the CPU copies meanwhile. NUMA hinting faults stay out of the offload
   by default there.

Also not in this RFC - the idxd side of patches 8 and 9, which turns a
scatter-gather transaction into one DSA batch descriptor and supports the
cache-control flag. It needs my idxd fixes, of which the third part is
not posted yet. Without it patch 10 uses one descriptor per folio on
DSA.

Testing:

The series ran on an Intel CPU with DSA and two NUMA nodes, on v7.4-rc2
with the idxd driver as it is there. Four DSA devices of one node had
four shared work queues each, which gives 16 dmaengine channels. The
load was move_pages() between the two nodes, and every run compared the
data with its pattern afterwards. The comparisons below are between
the rates of the move_pages() calls:
 - 2 MiB folios, one thread: dcbm is 5-6 times as fast as the CPU
   copy, on 1, 4 and 16 channels alike
 - 4 KiB folios, one thread: dcbm is about 1/3 slower than the CPU
   copy. Small folios are better left to the CPU, as in Ravi's report
 - batches of 2 MiB and 4 KiB folios together, on 4 channels and on 1
 - 2 MiB folios with 8 and 32 threads on 16 channels: about 4 and 5
   times the rate of one thread. With 32 threads about a fifth of the
   folios found every channel busy and were copied on the CPU. With 8
   threads on one channel about half of them were
 - offloading switched off and on ten times under four threads of load,
   with another channel count each time, and the module unloaded and
   loaded again
 - anonymous and shared hugetlb folios, to surplus destinations and to
   pool pages (patch 5)
 - the page cache of an ext4 file, clean and dirtied through the
   mapping. None of its folios went through dcbm (patch 6)

No page was left behind, no data differed, and the kernel log stayed
clean. The same patches were tested on a kernel with KASAN, lockdep,
DMA-API debugging and DEBUG_ATOMIC_SLEEP, with the same result and no
report.

For patch 5 a kernel with patches 1 to 4 only ran the hugetlb part, with
the dcbm module not loaded. It moved 1 GiB of anonymous hugetlb pages to
surplus destinations about 40 times faster than a move that copies them,
and every word of it differed afterwards. With patch 5 the data remains
the same.

I did not run a provider that goes away under the held channels, and a
channel that fails or times out. The series handles neither.

[1] https://lore.kernel.org/all/20260630-shivank-batch-migrate-offload-v6-0-da95d7e8b8a2@amd.com/
[2] https://lore.kernel.org/all/20261128224616.66122-1-ravis.opensrc@gmail.com/
[3] https://lore.kernel.org/r/20261130195203.1901143-1-daniel1.byrne@intel.com
[4] https://lore.kernel.org/dmaengine/20261019150632.4026424-1-daniel1.byrne@intel.com/

Tools:

I used Claude Opus/Fable model to review (sashiko and local reviews)
the code, suggest fixes, and edit the changelogs. I also used it to
run the builds and the test rounds described above. I reviewed the
results and fixes it suggested and I am responsible for them.

Daniel Byrne (6):
  mm/migrate: give hugetlb its own bit for the content-copied marker
  mm/migrate: keep folios with private data off the batch copy
  mm/migrate: no filesystem reclaim under the batch's folio locks
  dmaengine: reintroduce DMA_MEMCPY_SG
  dmaengine: add DMA_PREP_CACHE_CONTROL
  drivers/migrate_offload: make dcbm correct on shared, out-of-order
    engines

Shivank Garg (4):
  mm/migrate: skip data copy for already-copied folios
  mm/migrate: add batch-copy path in migrate_pages_batch
  mm/migrate: add copy offload registration infrastructure
  drivers/migrate_offload: add DMA batch copy driver (dcbm)

 .../driver-api/dmaengine/provider.rst         |  10 +
 MAINTAINERS                                   |   2 +
 drivers/Kconfig                               |   2 +
 drivers/Makefile                              |   2 +
 drivers/dma/dmaengine.c                       |   1 +
 drivers/migrate_offload/Kconfig               |   9 +
 drivers/migrate_offload/Makefile              |   1 +
 drivers/migrate_offload/dcbm/Makefile         |   1 +
 drivers/migrate_offload/dcbm/dcbm.c           | 785 ++++++++++++++++++
 include/linux/dmaengine.h                     |  24 +
 include/linux/migrate.h                       |  84 ++
 include/linux/migrate_copy_offload.h          |  69 ++
 mm/Kconfig                                    |   6 +
 mm/Makefile                                   |   1 +
 mm/migrate.c                                  | 160 +++-
 mm/migrate_copy_offload.c                     | 258 ++++++
 16 files changed, 1383 insertions(+), 32 deletions(-)
 create mode 100644 drivers/migrate_offload/Kconfig
 create mode 100644 drivers/migrate_offload/Makefile
 create mode 100644 drivers/migrate_offload/dcbm/Makefile
 create mode 100644 drivers/migrate_offload/dcbm/dcbm.c
 create mode 100644 include/linux/migrate_copy_offload.h
 create mode 100644 mm/migrate_copy_offload.c


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0


