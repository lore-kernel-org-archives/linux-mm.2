Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B009606A684
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyPDfq2P
Received: by kanga.kvack.org (Postfix)
	id 34A896B061C; Tue,  1 Dec 2026 11:25:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F9CC6B061D; Tue,  1 Dec 2026 11:25:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C2966B061E; Tue,  1 Dec 2026 11:25:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3CAC6B061C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:25:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 646FEA8F1E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:25:29 +0000 (UTC)
X-FDA: 85495939578.19.CB978D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 89052180009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:25:27 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PyPDfq2P;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142327;
	b=A5yML3w1fdJlg6DHvHVAAc00QP0mPmE9Hxpps+WsFrdXe+Y1esw99Ut5ZmPhwAXBFvFkA+
	ezmYCPnJdidzfu+MtSJ6LtdfdHkNrHbTVg0XCbskAYA0j7ddZd2t86SVp8xe8ySpbe8goW
	vba5/gdtrApWt8p7Z3fp1bYjbpbQRjo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ID7Fx7f3ofEPv+To39NUh+GslPvY5y2sqKgqVjB47Y0=;
	b=BYYI8s+NW7zpDaXWHx3m05lxB6RJrZka/k/VSGE1v5XAYVOealKKrzRimflhF7JfM4CVnf
	78YsIEllRorU6EZWKvzHquLKqBy3ZeVUxkoZAvqEB6BfxnRNUBBeFVi2aEdIM5BeTfwBj0
	oslVhDHTJzjQZV98teg8kg614RNnokQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PyPDfq2P;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BB54D60618;
	Tue,  1 Dec 2026 16:25:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C7F1F00893;
	Tue,  1 Dec 2026 16:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142326;
	bh=ID7Fx7f3ofEPv+To39NUh+GslPvY5y2sqKgqVjB47Y0=;
	h=From:Subject:Date:To:Cc;
	b=PyPDfq2PkymsYN9qel6xR3o0yOJn21o/ZB3l/VL42IWzge32OmOuWESy9cjzyVTT7
	 0aZI7O3bCVkmfeXGmcSvdgBUhkovznPG14ZI2YUrLSwP0T2ECXYdZ/wna1TmLfiWs4
	 p2f2zdkZk+IR0xGVaEsJ1y/M058LGX+gKB0FifQ044nPZHYQloKgtvBm0RfC31ihly
	 k2vep0g+6zQ43NWCfpUiVab60YxicNNTs+GMFQjvRvkOipKoMBE4/b7rcGuoCWvxWk
	 h63VP30jIsZLgYOPEye/1uv1ZD/GTx6agM17YqOT5i7/WbPx8HBn1Pqa7A6NuBMUXb
	 AROFo9oXiD5qw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH v2 0/2] mm: fixes for stale TLB entries due to
 delayed/batched TLB flushes
Date: Tue, 01 Dec 2026 17:25:04 +0100
Message-Id: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNywqDMBCF4VcJszbFSaVeVn2PIqJmotOGpCQqL
 eK7Fy1ddXng5zsrRApMESqxQqCFI3sHlVCJgH5s3UCSNVQCVKouiJhJw5Ya4y37xtg5jjLXmGe
 laTulC0gEPAMZfh3krf7uOHd36qfd2YuR4+TD+/hccO9+fPHPLyhTSSXl55I0ZpReHxQc2ZMPA
 9Tbtn0Ay89HCsMAAAA=
X-Change-ID: 20261114-file_folio_flush-7d1749fab2d8
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 "Borislav Petkov (AMD)" <bp@alien8.de>, 
 =?utf-8?q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, 
 Zhang Peng <zippermonkey@icloud.com>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>, 
 Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Hugh Dickins <hughd@google.com>, Axel Rasmussen <axelrasmussen@google.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4614; i=david@kernel.org;
 h=from:subject:message-id; bh=fSUF64GXdBc8ghFYfH9CbO+5NdGkv2KFCOOrnpy5F/g=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLL5vjyR5g8+eMVgx3aGtxX/Vi+4J39mXlP98wQrj9mzi
 mudZYI7O0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZhI2yuGf5YHKtWX+jvd7H7+
 Vn5LjcyqZ3J1yvyXLy/iWiH109r5Yzkjw90fbL/v/Xg2a9UK6ZXO/m/KU+YvPlfc2bzjgNZNW1n
 hRWwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 89052180009
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qwsxrdf5c79m5r38nb18mmjjzbmz7e5y
X-HE-Tag: 1796142327-466623
X-HE-Meta: U2FsdGVkX18IqEbSnBV9IBRhLg5Sp88gTkMqqBYHKhQd+nFgDG9q9GN/DfVFhWxkVQG7DrgAfeQTV7rpYyQkJuCfuHrO2H2Scab+Ha2eDGUcsXXfAtGrxwG+1oUdBasH4A3eyqkoDzPHEnIf5qQp7n7FQ/7nw34LiRbOQagjtFSnwRdHM0WWjxALKKhW9phU6zSb2krspqzuLR5gMjukWUyBeI6ZMlrzXFytB4sAiD2SdDeG4B/TNvMRRcSgxCRa4poKc2yjaKE7CeboKBpbknwoXY4OCd95nG7E8el8nAZVxHWeSCgIMcBBujdYjctxDO+jdPv2RTn1a6I/TODBvmNsf11AuMLYpCQ6NfywpJiVW6a6vCz1wrS5ZzHNRMmhDciaZ91OLLSH4wAC4174ujA7pwiqTj62okSu6MKwRa+OLP/2yNY/b/smwS05ngo/ERW0rzQTXGzm8XM7Wt8jzzvikM/vkqFv+b8D6XbQkl3f33it+M2yyDl88OVq984QUrKcHu4XX+ITfbS12BuEICUVQts40cG3W0T0MKL9TD6dOMNjBDdj59XhSq8ZeNC1Zp5J8OPm5KQw9Oxq05ceBV3gqAtPh1N/yQD6V1IZmxW3OKJWXMFMjTmj4aOo9af8pQsdhA7vEju6FEqa+mQSQcAWaIM/iJQ+3GTVqAceXx9N/xx31fFa3/uxKk3i1aUGgvXAxSAh8gVFabxwHz29t8QzU+dc0+p8uhKZg6QfUmazpSRDmohyjMxx0cfgeYgP2sFbBWjG8X5RgikLsDiq5GGSPyDVlRJM0DHEfGn9EXI0+myfkZ7HjYP1qxI75RiFDODPjBJfNKUUukUCMnRJLoay6cBmo9CvdGWjeVq7fMWuEJlnmUqaK1Qs6dxo1Uq4tHMNjffnDt/6w/L9hcIScpIkWoOb9RzQkLSqa+n+RMxwa6WKFObX2GpjBE5JgD/1F1hQetZYd1ckXWsU98e
 1zHTzv17
 XzJkWLfx8cDTl9z8MagwOI7GWnn84DSUY6igd9GUzUT8raJCxnPACDBE0FoC/NndYrYAddzGAt0tF4UOq5wZlE+H88dpkYq+2J/oZqZvomcws6vWw5FGaVQIksvgYLEdyWgB5kfPIvVydBDi30BwC7mclpyjoQs8AgK/rq6gUv/m204hoDaMyIr/EbHwy0jYFFQCuEvsx36tXW7E8dH8ueo1QWBHcIibamAwgtpB5rTYGxIaU0Ltb4/mnqoPHIyxIpHACAp4iDwAz2cB5LncMBaPkzZSLqsfeEwRhqfUXMRyzZvQVnsu1bUHedOM8ydpKw6Zvp9w1HXbIb7YeTXZjQyThPU85faz2yOcnoXgvnbL8eHfUUP2rmXjA2dZxGf/TrCByJulyDxFSXWvHk9Dll+XBQDVvDNT0wsoEzqJy/Ks/EcL1PR+EdlBNAN1kFzRPAdMJcTX4eRaCKPnflaPBmZ3VJuJmwPkq4QV6MUCATstAR0URlFwLoKe20dZtd1FmfVeOjm8Aoog4YHcG9I2O+wygTtcnaQJFqzOvLNKObVJj6VOI6iOHmBg7x4wertlggTtUtv623kHyIKP4Fdt/3l83acTS6sv12bditCo8KY/xwFPXP9kS5AlFpeV0q57IMeu0QOvwKpsX2bE0C+8jdCIRDsxTmfp01EcCnVpRdk7rLHI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are the two remaining fixes from v1, whereby we fix two stale TLB
issues with TTU_BATCH_FLUSH during reclaim.

Patch #1: Don't defer TLB flushes when unmapping lazyfree folios. Handles
          mapping a new anon folio after reclaim discarded a lazyfree folio
          (do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY,
          UFFDIO_MOVE).

Patch #2: Unlock unmapped folios only after the deferred TLB flush. Handles
          refaulting a new page-cache folio, CoW of a folio that is still
          in the page-cache, and swapping in a new folio (do_swap_page(),
          unuse_pte(), UFFDIO_CONTINUE). Also handles invalidation
          replacing a folio that reclaim kept, and write() modifying a new
          page-cache folio.

There is one remaining problem that I describe in the cover letter of
v1 in detail.

Testing
-------

I threw a bunch of selftests at it and had AI generate some stress
tests, in particular for the benchmarks below. I also ran stress-ng to
force reclaim.

I managed to reproduce both issues, as described in the patch descriptions.

Stale reads out of 1024000 checked pages in 2000 iterations:

                               base    series
  lazyfree,  MGLRU            16242         0
  lazyfree,  classic LRU      16274         0
  swapcache, MGLRU            24076         0
  swapcache, classic LRU      23028         0

Performance Impact
------------------

I ran some benchmarks on v1 in an x86-64 VM with limited CPUs, RAM and
zram enabled. Running inside a VM might make TLB flushes more expensive,
so the results below might be a bit exaggerated. AI results below.

Classic LRU, 4 threads randomly touching a working set twice the size of
their memcg for 30 seconds. Pages touched per second:

                 base     series
  anon-rw        681k      1055k
  anon-ro       1013k      1027k
  file-ro        417k       419k
  file-rw        173k       183k
  lazyfree      1512k       333k

Swapping out dirty anon folios ("anon-rw") is about 55% faster, because
patch #2 now also batches TLB flushes of stale writable TLB entries.
That is what Zhang Peng's series [1] tried to achieve, and his work also
inspired how patch #2 locks folios again, but the used mechanism is
different.

Reclaiming clean anon folios ("anon-ro"), clean page-cache folios
("file-ro") and dirty page-cache folios ("file-rw") is not noticeably
affected.

Reclaiming lazyfree folios ("lazyfree") is about 4.5x slower, because
we stop batching TLB flushes when discarding them entirely, which seems
to be the right thing to do for now. We can look into optimizing this
separately later.

Kairui tested v1 as well on x86-64 under memory pressure (40 GiB in one
process with swap, 4 processes concurrently, and 4 memcg-limited cgroups
reclaiming concurrently) [2]: TLB shootdown IPIs dropped by 90% and wall
time by 30%. Reclaiming clean page-cache folios seemed unchanged, and on
arm64 nothing changed either.

[1] https://lore.kernel.org/linux-mm/20261031-batch-tlb-flush-v6-0-190539839eec@tencent.com/
[2] https://lore.kernel.org/linux-mm/CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com/

---
Changes in v2:
- #1 and #2 are upstream now
- Rebase on top of mm-core/for-next
- "mm/rmap: don't defer TLB flushes when unmapping lazyfree folios"
 - Avoid line split
- "mm/vmscan: unlock unmapped folios only after the deferred TLB flush"
 - Label the three phases in the comments
 - Finish reclaiming a batch before collecting more folios, even if
   reclaim added folios to folio_list (e.g., splitting a shmem folio)
 - Activate folios that went under writeback while unlocked
 - Update the description of (c) and drop the outdated migration
   example from the patch description now that that stuff is fixed
   upstream
- Collect tags
- Link to v1: https://patch.msgid.link/20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org

---
David Hildenbrand (Arm) (2):
      mm/rmap: don't defer TLB flushes when unmapping lazyfree folios
      mm/vmscan: unlock unmapped folios only after the deferred TLB flush

 mm/internal.h |   5 ++
 mm/rmap.c     |  19 ++++++-
 mm/shmem.c    |   2 +-
 mm/swap.h     |   5 +-
 mm/swapfile.c |   7 ++-
 mm/vmscan.c   | 175 ++++++++++++++++++++++++++++++++++++++++++++++++++++++----
 6 files changed, 197 insertions(+), 16 deletions(-)
---
base-commit: 40e0fcedf9c39c3a4a0100323c101506b4206394
change-id: 20261114-file_folio_flush-7d1749fab2d8

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


