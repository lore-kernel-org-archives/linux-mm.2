Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC76B606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 10:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DswdWNaU
Received: by kanga.kvack.org (Postfix)
	id C4C716B05B4; Sun, 27 Dec 2026 05:14:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C24396B05B5; Sun, 27 Dec 2026 05:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3C556B05B6; Sun, 27 Dec 2026 05:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8418E6B05B4
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 05:14:36 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F1F801203F0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 10:14:35 +0000 (UTC)
X-FDA: 85589353710.20.6C7D230
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7EACA40008
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=DswdWNaU;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf07.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798366474;
	b=H3oWxZW3SDAeaNfxSsYmSJMHv3/TThrkdm8nu0FhAlkSRoJcxcODcYdgot+uFO+70dkVqR
	yKTGi/vcKnFUOoM05TjlRpwdLgzukctdy/5QksIbI8s6B6q2GMmAyx8S2OxwehVlYtSysP
	lJK/mJo7eJMbCQNgXy6f1gzdafI41L0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798366474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Z5AK10ukoG3Eo51/DV1M19NBmGFrmdF06Pw4z/RvsFk=;
	b=du/cHl+dcyK3k3b3rqSJN8auXZirjZ5OBb1VLHmSpWmzTx6ulCG9FN0a25QoF7bX9AXptU
	y6p/yFUm137NYqH4NQmM7vfBK4f+KbymKv3aosJOoeZCoi2/KDwkqnEkMpWJtH6UcXP7SP
	4exGGlO8CrD8E1xF5gOmXrTiB+sl/vw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=DswdWNaU;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf07.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798366466; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Z5AK10ukoG3Eo51/DV1M19NBmGFrmdF06Pw4z/RvsFk=;
 b=DswdWNaU3Txcx4Zma3GBWafvqFAUC3WUCD81E5tY5MIFx5xGc/84+VZFDYusdNNvRVewbz
 kEe8tkJDvnTEhieO/hylKdRLEqWUeIlveP7PGSw/qb55BF3I2Dvm+AONX2CeDE3ApMCuzx
 wXySu455ANt4EbzRRzv/sIBpu3hHSbSos/sny+YXpleOWyPP22FZKxKmJdWnqYvpeuyAH0
 EA+j1tDqqFMDVoGkKnB4ez6UDRuUJTsJdw6jWLioNFffOe7Xd9pZIUP6gk+p42X1c7A7oU
 wluWwETb5NHtJxsq99V3Us/5MqIFQBuW0pVU2CIdcr7rf0wnBVzrmkZO1HL7EA==
To: "Andrew Morton" <akpm@linux-foundation.org>
Message-Id: <20261227101357.990838-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Date: Sun, 27 Dec 2026 18:13:57 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Content-Type: text/plain; charset=UTF-8
Cc: "Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, "Xiang Liu" <liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b30e500+a7352d+kvack.org+liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
X-Stat-Signature: 1rnm6a3gxe75cato8i8m8wu4y19319tt
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7EACA40008
X-Rspamd-Server: rspam07
X-HE-Tag: 1798366473-257813
X-HE-Meta: U2FsdGVkX1+iUisK85A8d1LbzyUE4H/6D7TtBy56L7vJgXpz7qrOZokY2vypUOV38fbbZQqsTAaxxWozW4/Nc8VHsYeOhOQ7BnyCuTYDWOPprvZaqZ3Sbh4iECA8rWekim1FWMj7N1qQba8HSKW3SmYVT808kD+jWniSK8IKQwAK4CZLxnwqWwV7jTVsiuPa3bh/1ZWOpD3nh3V48mGsoWvcKy7cRPwuyPbHofJNAHdWsIBiep1hOjFVavmt0B4UJtXJwZNahoKIKyaJIzpCWQYrjyZbpJAsj+scRu2ZG1UyzmiMCC9nh/RvXDExHFT2Ix5C8xVJM4lyq3sPryoYIufAYYZFSWuf44eikJ/6IsQ+v9Zwsou6aBS7MWOQg+yGOnvvCWlY5oqcleDKhUe27qx6px8UAnJfQhPhVkoSVRIVItqTJywQ/o5RnnHVUYbr/C/LgFhuJbNgxc6qqzOLu48wq016MGJgXrznAB461vADccQ0oWgtBCwPHbm4mth7Zrfp4tdUyyEyINI9VXZ053DiAPuXQkIA11JIeFX6gMvxILi0qY6MVmEOSuwXTIWflgZ1mKYOKABXY/OJZ5rh1Lryn5GKYiYTy4Ek9CJuaWBVVmy6179zf/ndaICqy3DPB9PoUQXM8Ow7+Wbcjy6vog11ALjO4M3rbo6z+iJ+Tj5x2xdFuKTlq532kWGDhQxqolxkeOVzwTl77Xug/79vwH563/Q0QZNKJ4/k5sKKujMyGnZhgf4VHospUJx8mm212SUL2fIo0IgWMsGAo/ZWNXWhGdf6IkgwLuMHDbIq59FsFrlqDrwqcUTxIRcc2dl8CU++xYzxFzTaHJDWzWGnyqNUhZr9g784A7T3EIm/BWoZ52ON2v8sBf3eUQj7grwHHvH5gp6eQeT9rLovyqpjRmlJ21ZajKmVz/zSnVfavz8fA2KsfD17c7NXKA8F3t+R/yun+08kW0sOf6yC2Wx
 JW3OJr0s
 zOgNT/UobFINwctMXsxf7r1aoupBH+/aRJyWXjV350KwDSpYLxlk83lJn/gKcC7qNFz9EOHq6BhxGXqNLc19nzBCd8NQdXRZZOoWnRrE4o4KiXwdO67o8MU15KAALe9XkTCWPrqK44fNTee/MBvdWVQp3SkWWY2r1vIU5JTxXFNqTA1VNMPVZIl3yQ/KMFcQKE0e0PO3kMwN2ZGXTtbf4TZ0xXmK0T1ubP5MGiYRp3Z6xmd75ZwOZjyEh0q4Z//MPTdHHWroxbzMfNOkKH53x3SsYPqVIC0JDhru0Df7iQrn4277Mto63CgU6Q1hmvYhFXRYyKWdGqWCCuEMbIYR68cOjSgQ6csQYpd/aLhrrHXOou+Vl0d8cuKnLjuxwg2y5t6GufJr1xKmIHeOPhS0eL3edvlh5Fwh60I5C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
tail") restores tail placement for folios that may have missed
folio_rotate_reclaimable() while isolated: when do_rotate is set,
move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
unmapped, clean, not under writeback, unreferenced, and has no
unexpected extra references.

However, move_folios_to_lru() does not check folio_test_locked(folio),
unlike folio_rotate_reclaimable() which explicitly skips locked folios.
This was noticed while testing that commit under asynchronous I/O
workloads (concurrent async swap and file reads), where
move_folios_to_lru() placed orders of magnitude more folios at the LRU
tail than had actually missed folio_rotate_reclaimable().

Specifically, both file readahead (readahead_folio()) and swap-in
readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
their temporary folio reference after queuing asynchronous read I/O
while keeping the folio locked until I/O completes.  Such an in-flight
folio is inactive, unmapped, clean, not under writeback, unreferenced,
and satisfies folio_ref_count(folio) == folio_expected_ref_count(folio).

When shrink_folio_list() encounters such a folio, folio_trylock() fails
and leaves it on the put-back list.  move_folios_to_lru() then puts the
still-locked folio back at the tail of the inactive LRU list instead of
the head, so subsequent reclaim scans immediately re-isolate the same
locked folio and repeatedly fail folio_trylock() until the read I/O
completes.  Just like a folio with an unexpected reference, a locked
folio cannot be reclaimed yet anyway.

Skip tail rotation when folio_test_locked(folio) is true in
move_folios_to_lru(), matching folio_rotate_reclaimable().

Verified in an 8-vCPU / 12 GiB KVM guest (traditional LRU, MGLRU
disabled) under cgroup v2 memory pressure:

1. Root-cause instrumentation (sampling PG_locked and PG_uptodate right
   before lruvec_add_folio_tail() in move_folios_to_lru()):

   - Mixed anonymous swap + concurrent ext4 file reads (128 MiB memcg,
     NVMe via virtio-blk): locked tail placements dropped from
     7,162,589 to 0 (100% were !uptodate file cache folios).
   - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
     null_blk 20us): locked tail placements dropped from 548,649 to 0
     (100% were !uptodate file cache folios).
   - Pure swap-in readahead (256 MiB memcg, null_blk 200us, no file
     reads): locked tail placements dropped from 108 to 0 (100% were
     !uptodate swapcache folios).

2. Uninstrumented 5-round alternating runs (before vs after):

   - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
     NVMe): median pgrotate_file dropped by 21.7% (5,407,206 ->
     4,233,755).
   - Pure anonymous streaming swap-out (512 MiB memcg, NVMe, regression
     check for the original fix): median pgscan_anon (-0.002%),
     pswpout (+0.002%), and steady-state SwapUsed (-0.004%) were
     unchanged, with SwapCached staying low (~500 KiB), confirming
     that the original writeback tail rotation is preserved.

Compiled with W=1 for both CONFIG_LRU_GEN=y and CONFIG_LRU_GEN=n, and
tested under CONFIG_DEBUG_VM with zero warnings.

Fixes: 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU tail")
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..63f5506d575b 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -2223,13 +2223,13 @@ static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq
 		}
 
 		/*
-		 * Put clean, unreferenced and unpinned folios that may have
-		 * missed folio_rotate_reclaimable() at the tail to avoid
-		 * cold/hot inversion.
+		 * Put clean, unlocked, unreferenced and unpinned folios that
+		 * may have missed folio_rotate_reclaimable() at the tail to
+		 * avoid cold/hot inversion.
 		 */
 		if (do_rotate && !folio_test_active(folio) && !folio_mapped(folio) &&
 		    !folio_test_dirty(folio) && !folio_test_writeback(folio) &&
-		    !folio_test_referenced(folio) &&
+		    !folio_test_locked(folio) && !folio_test_referenced(folio) &&
 		    folio_ref_count(folio) == folio_expected_ref_count(folio))
 			lruvec_add_folio_tail(lruvec, folio);
 		else if (seq == -1UL ||

base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1

