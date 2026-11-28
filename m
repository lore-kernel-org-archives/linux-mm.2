Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38C71606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 13:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=StRtmFZG
Received: by kanga.kvack.org (Postfix)
	id CC70E6B05B2; Sat, 28 Nov 2026 08:49:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C77676B05B3; Sat, 28 Nov 2026 08:49:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8D616B05B4; Sat, 28 Nov 2026 08:49:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 99F776B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 08:49:21 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2F40C160658
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:49:21 +0000 (UTC)
X-FDA: 85484659722.06.9B0FC17
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0033EC0003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:49:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=StRtmFZG;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf28.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=albin_yang@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795873759;
	b=3Ka/JkmMyCOdR//Bg9QujpHgsO3mkQg0IGG6hc/WAE5xTU9AYy8udLJ1n8flg3RLZ0RF+n
	Zc3ovuwpOR0ToN2gfhkJajzVVmFGWhsnAqO9Bjm5AXxiRjejqCBBrlRoGQMjxfSWBUS64x
	JyYGq1P+fP9aKhFcpJXL6wFtzh4SfUQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795873759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=0XRj/5ylRTKZDnOisrYrKBufdMEybEnbGLZKnqy/h20=;
	b=53UxGI8GG2aZBvhLKIQbohoxdPAC4q6f8Ar9rcv97XCpp+wqObPHER/diMHFLM9Ub3KHbo
	iBvVz9uc2J09DhjQFrO6jBMx4ELrweKzi4A5JNHzUoVlqoqN2GksIilbxJSwoioEtmGlwZ
	TYAgjLKa654/pvaBf1Q8Xf1BDWBSQvw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=StRtmFZG;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf28.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=albin_yang@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0X
	Rj/5ylRTKZDnOisrYrKBufdMEybEnbGLZKnqy/h20=; b=StRtmFZGkYAsJiPPYD
	sviE2oqhrCJv2fSs1fBFeTe8OpFwlsneYgDllCHxAEFIAyddf41538bg/SLmm512
	Uo0saejkh1vV2JYU1ON09/xDMBy9mGFJ/ryVpoW0tjNd3PVuGtat0ug5/+CwE7+P
	oVS8h+vFu7D6gI2mB2YUnVhgA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3D9fH2wprmd2MKg--.54225S2;
	Sat, 28 Nov 2026 21:48:55 +0800 (CST)
From: albin_yang@163.com
To: akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com
Cc: nphamcs@gmail.com,
	shikemeng@huaweicloud.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	albin_yang@163.com,
	albinwyang@tencent.com
Subject: [PATCH] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Sat, 28 Nov 2026 21:48:10 +0800
Message-ID: <20261128134810.3203203-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3D9fH2wprmd2MKg--.54225S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4fAryDCFy5Zw47XryxKrg_yoW5Cr4Dpr
	sIgasYka1UWrySkw4UZr4xWryrW3ykCF45Jr15Cr4a9w1fGry3GrWvk3W7try5Krs3GFZ8
	WFWvqasrAF4jkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRdgA5UUUUU=
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbC8AeFKGsK28fIbwAA3A
X-Stat-Signature: gqj4d6zfb975tpgy4zrafpaxzmzbjpr9
X-Rspamd-Queue-Id: 0033EC0003
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795873756-522895
X-HE-Meta: U2FsdGVkX1/CU15CE0FKXtrgLQh5z4KwaREqKvmw1S18GMspkFoPt1/ygxlVZStsvPcbsU+z9oWgTFiRUHChwu0M196H7ti/KVYpwuxtIxNewRwr14pY3vvqySvknRlObAzBr3/D/0L7zV4LMgjpW743uGwqMoWmHvAGb/E0oKxEWJ/GjKLfsRIGdDbsOfpWDBgyv6LsZfEdVp3uEvwisRYjdRr7nF4ZYsLOnhRrbyNLRIVfctBjgwSCH2Yhcp0bpCilPd62GcY9K0yFEO5Wyth12zcQVeW/TZ9D2B14q4XhQAKo18M7bxeb2SmK9kQj5BfP7qIo+W07VdeEPVx09rGrjuqdzP5X6rGleXCBJ4gRLY5ktQcsji8gn8XUNdgJLJaQGTh4lLZGxOf3YimrnJwyHbuesj2ckMFhCbO80Ysz06dcBRH8pJj/F11GmPJvZjnyD82V+35B0Gxv3Kz3Yp4nS5h+/iCPzM49h5bjsOl222oHMWH7qRxuvRdNdGpzHnxw2oVt8Fna3O6BfvzQPHiD5XXMKjevCOBhMeqKbKJn+RMy0qH5p3X7Ark0C3K9wfdsbHw9F5TBAnOKHS62JrVr4y7nNTGkuLa5QcBsBM4SpSh/DBe3FQLuUbHQIIo4rqRzPJCAjF6Jv9eyclr+Aa4KOzAluMgcfMpc43ES2dM3m4H96OCo1AiGXnA+9GYqkyJP4jgtuVi11A0CM9DJQOilMu/tOKnhGOyk3b1rHtyUGiBrQfd0aLiCyugt2KcpUGEKUZ/6EQ7m2mwJCY05DFAz9bmCVB5v+o1jAxjwavwY8Q9gVqExll5rJf5JqQ2+pINkAgHXoIa41O7qf4BXHh9e39C7R2ej7vb30ZJiEXRHhmy2BBexpiHxAL6Dk0HgBwJoWV6nZweBGhM5+6uGzgFY3QvQ5bIoeJ5LorNBFmzNRD30pl+a3rIgAYATv86w2pLE9cagDjkaAjvDYrJ
 x5n1wupT
 8C4v/W9QjbW5oESnRoEFSS2Q4tqhT/1C2+b/CtVb2aBgos8RRaxNTBg0W6i4QhV6YVfarVLd7BEURkonVD6av3JiOfy2LhFkvkFWE1BPf33y11/zrAfJNX5tgzjGvmRhHBuL3UbMLddcvieQtN9QpF0DODS/K0901OZFk2YFLDKjXOkAVYFBihtbwenAY5K8TGVOhPoqatM9EVHrQjOx8efaNNawuwrB1UnAVX7gRWv717TAhmfGd0TUyk4tX4iSRq48TfIjomy/hHBJDNOQKM1yl0PkG+6mvYKOP7aGDU+ANgm4UJHm1jfpJxW3QcqTNm2zsEgJxszXLFoWCCvte0WR/mDp4DbSp9PHqKhXLSqeyZ+tJYPrdZRMzp4MbJY/VjGBQZaG+XMN1v1JxpXL384+BzJnYwxnTlyc6C7OvUdwPACJLv2Vq1z8+g6sNZrxqYtymPKzzNJfqA5pPoKoPCemPnK4SEbtRysVTl/iKupE+vdhwCSJYLGEAa64QAjTDl/mDyq9Y/zJ5505HhkHsAkZJFD+4R6h7lgtJwZ93w8CUfGKfUXeL9rFkzttbG5tZ2vqe4GdtF4iElr77g1dzEqQS9FNJWQCwOCfDypuj4e9rBzsU3+8IfvJItg==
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
SWP_PAGE_DISCARD is only set or cleared at swapon/swapoff time.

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

Fixes: 9fb749cd1507 ("mm, swap: do not perform synchronous discard during allocation")
Signed-off-by: Wei Yang <albinwyang@tencent.com>
---
 mm/swapfile.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 226230dda0aa..e553bd2c20a7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1509,6 +1509,8 @@ static bool swap_sync_discard(void)
 	spin_lock(&swap_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
+		if (!(si->flags & SWP_PAGE_DISCARD))
+			continue;
 		spin_unlock(&swap_lock);
 		if (get_swap_device_info(si)) {
 			if (si->flags & SWP_PAGE_DISCARD)
-- 
2.43.7


