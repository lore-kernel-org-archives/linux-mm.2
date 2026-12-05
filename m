Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DA62606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PpZ/JZP/
Received: by kanga.kvack.org (Postfix)
	id E72646B05B2; Fri,  4 Dec 2026 22:15:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E22DC6B05B3; Fri,  4 Dec 2026 22:15:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CEA836B05B4; Fri,  4 Dec 2026 22:15:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AA6B76B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:15:17 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3EABAA02BB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:15:17 +0000 (UTC)
X-FDA: 85508463474.28.B564804
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf04.hostedemail.com (Postfix) with ESMTP id EE84140009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:15:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="PpZ/JZP/";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf04.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=albin_yang@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796440515;
	b=HalYO+3ix5vR/SxbU4Ulg/krhj6e6h70dT/tj74V+7TJ3ckU1lhKIxvAbZoFQz+NjUcYBC
	4RlkP+tkrq09c8HgIE2G34y2VBnsZzyW1kd51dsjueEgtPz3ouae1giF2gCHGU4992sHnc
	xgXk69nxrU9uDBRH5zQ14f4Ov05ZwX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796440515;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=f6JAQc7eR1oekkBORFQ4H2Ek26Img2lYHvmKeLYmV1Y=;
	b=7MyBv2CN2NVU9n6bgafyrFd95Sry7W8aQzZT2QWg+NyY+NT0TwSHkUCbYXxR3zq54bCfno
	PkyHM8qhz3PA7XeKln2AahuPYCBxXdpMsV6v0tMiCTFWbHi7lclyMvmRn1dhk9TNQywuCB
	flRvOVS6xSLPt9/48tet1Q4NHJeIiyU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="PpZ/JZP/";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf04.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=albin_yang@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=f6
	JAQc7eR1oekkBORFQ4H2Ek26Img2lYHvmKeLYmV1Y=; b=PpZ/JZP/i37pYdjBGF
	u50yHxStMitYxIUC8m33vfRjUD0Iaedmh/3Pprix8iXl6eU4vSTIM/LLQGCgdXR5
	R1yFiIRJnCoJmcCnd3McdfP+CgTVDjVMrT8YeQ0JiuvUJ6q5iuBAnbOlzBdmYxEw
	MSTXkYmxmhAl7qtcZO11tNj6s=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnL6asgRNr5uvRMA--.3510S2;
	Sat, 05 Dec 2026 11:14:52 +0800 (CST)
From: albin_yang@163.com
To: akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com
Cc: nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	albin_yang@163.com,
	albinwyang@tencent.com,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Sat,  5 Dec 2026 11:14:49 +0800
Message-ID: <20261205031449.319131-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnL6asgRNr5uvRMA--.3510S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4fAryDCFy5Zw47JF13urg_yoW5tw1kpr
	s0gas0kw4UWrySkw4Uur4xWryrW3ykAa15Jr4UGw4avw17Gr13JrZIk342qryUKrZ3GFZ8
	WF4qq3srAFWjkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRdwI3UUUUU=
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbC7w4rzWsTga4EFAAA3A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6nqp8ehijkzuhcf19w5wfqaqsb4ng8m4
X-Rspamd-Queue-Id: EE84140009
X-HE-Tag: 1796440513-202910
X-HE-Meta: U2FsdGVkX1+UVi7ZBu5Rz5mBH95/RZSe3dzKrg19zYjs9FusYBbV713IeCAYL3X8yISjwlxu7I33qm2dvFCIBmZ2JUfwU994TZBvPnAT9wd8ihca9KesPAwlyOqRtf2dqVzhDUQ2UdjgdMIudbuzb3C9/hk4ZNf2dPQR/deGk7hWNnwWz3wp4Jq4+pST1oxEM/CNqeT6/GO4npIK3+Qx0M+KR465FPH26ACensLc7Q0nCyddO/BNWXunXCXT6vJqjehtvQhmbFyuKV/28ardrw4S+eKSTfgunAVCTOzDKe/OapZztiu6vVQ6pF4ddf5lHvdfdDfXX2dKCV3po2iwTt3UxVPpWKPkV9dFlg9WSyczSH7Zb67GHq0eFea+WcVkE+fcJLAEpsy1Yy9ChuhNo9Ygw25tO4lXQF9qFK/3HYtF/XGU5iR8nbEi72DJr90YPsyxKu52ZjDHJap1AwoquCl9AzF3rGwSdtz6aYXsWB0ga/8//K2yFwY3njbtnkgFucrW2T1C8v7yQ09hhJcwYHXcf1eG3cWyyCsCyxuGKUYHC3RchwxNElrlI7tOBkCdhk8WDXu4hNzQHr75mBM/o/2IbF2ydLptN9FY8odBGreSIFbpk2HL3Qi+HswfDukw1YFM8RTsXaT2i50CgCZZAhbHx3ODLzgAePCqsFoRWGDdtyjtxrT7WJeLa92fongsYRVwLiMbrRd7rhthdbzdbnuArwmbtCSswJGKVm5tD/DZWVjtRzx///3ttlmk01CFnUBOHqopNCzdwYpT5Qop7WFhaPjA3mg8+51gaXGec8kYMtXYXBbl3eqr/DWPUZmTnYE+1dpMCTii13qnt7bZNY4WrqTz62VA/aS4/pLVEXVxzFkqRtUXLT5uSBBrfnVPjJSuzlnq/cF6ParHgVuKN8hqJRsfOzO2e3QsBiehByy09pfVMnKL0PfHCO1+y24l1Wn3K4afewThKv0xyZk
 N12WsmEz
 v0B7fi1dAsxGD7WlxEbgjDob9JEoBnE9rXLjKDriE8F+BYp2kAhHXJBfWd86MCSLxRkF9w7ZjwkXseUEHr4LgANcIzLsOxTM6Sz+fvrt8mJboFBMYmnyglHniX+Y+fQAkUiw/u1RFi/8MEdaT+/mjNfOQ+Vp+FuydXjBbgxzT4Ci/lv6Km6JQuv2Zzygem76HHABdv0a4SERqIARmR+5UBHhmA0c5IVkEvBwI+Fu6zLogukgVspifWqIdnW79yxvVjJzom5peBgDMLplQgeILD999VJXgzTBOqyzSd0X9ewKOApKKHqzTNMOEjKJ9CW3MB43w8iQAo8XLj9N8PTp03KcuP/aY9JKDsYj0IV9kvecDUeSe4C9W5xNVNTOD9pSwyd2lJ6Egj3TJSARiiaXR4nMlKXrTd1akKQhfhY7WSFIXHOZoQdtICf1tq4EZt70/lS8WOdGETera5TJB2StRdxian/WuqNBl0kOzEJlxER+n6p2LViHB/p5VMs4NVaynjavseyh+Urg1h+4AMfiPmavB40zYomYYgQrfzxC1U8OYVBO5HX7uveNhtCJoPUy323aajmL5f8IK2jQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Yang <albinwyang@tencent.com>

swap_sync_discard() walks swap_active_head and, for every device, drops
and re-takes the global swap_lock and does a get/put_swap_device()
round trip.  A device without SWP_PAGE_DISCARD can never make this
function return true, because swap_do_scheduled_discard() is only
reached under that flag.  For such devices all of that work is pure
overhead.

Skip them without dropping swap_lock.  A skipped device cannot affect
ret or any global state, so folio_alloc_swap() behaves identically.
Holding the lock keeps 'next' on the list (plist_del() takes the same
lock), so the plist_node_empty() re-check below is unnecessary here;
visited devices still unlock/relock and re-validate as before.
The inner check after spin_unlock() is redundant, so drop it as well.

We backported the upstream swap sync-discard changes into our 6.6-based
kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
spinning on swap_lock here, with 25 active devices and none carrying
SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
tags.

With swap full, each failed folio_alloc_swap() on an order-0,
non-swapcache folio walks all N devices, costing 1+N+N+1 global
swap_lock operations plus N get/put round trips.  The walk is over
swap_active_head, so an empty avail list no longer lets it exit early.
The same code is present in current mainline.

Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
100% full), unpatched vs patched:

  folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
  allocations in 30s         916,734   ->  6,216,609  (6.8x)
  per-page                   30.2 us   ->  4.0 us     (7.6x)
  spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)

The per-allocation cost used to grow linearly with the device count
and is now independent of it.

Semantics are unchanged: swap stayed 100% full in both runs, so
allocation outcomes were identical, and swap_do_scheduled_discard()
had 0 hits.  A separate test with 25 no-flag devices plus one enabled
with --discard=pages confirmed that flag-bearing devices still take
the original path: swap_do_scheduled_discard() was called once per
folio_alloc_swap() call, with no hung tasks or regression.

Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Yang <albinwyang@tencent.com>
---
Changes in v3:
  - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)

v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com

 mm/swapfile.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 226230dda0aa..89abc9e09b27 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
 	spin_lock(&swap_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
+		if (!(si->flags & SWP_PAGE_DISCARD))
+			continue;
 		spin_unlock(&swap_lock);
 		if (get_swap_device_info(si)) {
-			if (si->flags & SWP_PAGE_DISCARD)
-				ret = swap_do_scheduled_discard(si);
+			ret = swap_do_scheduled_discard(si);
 			put_swap_device(si);
 		}
 		if (ret)
-- 
2.43.7


