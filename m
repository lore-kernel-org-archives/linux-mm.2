Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 422E0606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CeISsUqS
Received: by kanga.kvack.org (Postfix)
	id 3AC4C6B05B2; Thu,  3 Dec 2026 21:45:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 388F96B05B3; Thu,  3 Dec 2026 21:45:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29A2F6B05B4; Thu,  3 Dec 2026 21:45:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0EE7B6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:45:10 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 96C7614020C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:45:09 +0000 (UTC)
X-FDA: 85504758738.29.B0AF33B
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	by imf12.hostedemail.com (Postfix) with ESMTP id 30D3C4000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:45:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=CeISsUqS;
	spf=pass (imf12.hostedemail.com: domain of albin_yang@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=albin_yang@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796352308;
	b=w3ERymM2L6FXxejbUdE7VRisBjq3VFDhUBow4SRMavj/EnQaSiQ8oFzF1nv9QaDK+RC5L9
	SUNX8ayoru++va8Q6oq5ERcHIet38HbKWE7QdjWC6aPods8KbWMY86fLTjkIYC6D89erwj
	fh0NRYMKtW46NF6SjEBWG37bD2r0v/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796352308;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=r+NJaMoApsomknJMZRMJgGupbWOfZvFOPCg3MXkqeRQ=;
	b=LWcVglkXKp9Augl9rJ7wNvNitqWIxYGAfzeb5ilx3m/VfO7t/l3YKxs2TfcTxbes/2QkDO
	Tj0sgZFJrAnHPMrC5v1bm6UnajQOxTB8wmyWUpHUMyJoZiQ8KhTVrASfwg7/CTvjsnytp8
	uCGlXmqdsWCqTbVCapr9xS+eq99dHss=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=CeISsUqS;
	spf=pass (imf12.hostedemail.com: domain of albin_yang@163.com designates 220.197.31.4 as permitted sender) smtp.mailfrom=albin_yang@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=r+
	NJaMoApsomknJMZRMJgGupbWOfZvFOPCg3MXkqeRQ=; b=CeISsUqScUO+4s26E/
	76MVQJ/SsPeQxsAktyyvggtQneH0O5RrRAOXbC421iFdzWtpzcASjz6jhgRuZYUs
	zfT2r4InUUbQLYKHFcHT0RMYQ6bTEUHy/M6TiSTPqQSH98dhIGxjGUQzo6ua/jcp
	Z2cy3kN83cq5rgiBM7vqKSOUE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3n6YhKRJrk9k_Jw--.2717S2;
	Fri, 04 Dec 2026 10:44:50 +0800 (CST)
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
Subject: [PATCH v2] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Fri,  4 Dec 2026 10:44:46 +0800
Message-ID: <20261204024446.3612318-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3n6YhKRJrk9k_Jw--.2717S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4fAryDCFy5Zw47XryxKrg_yoW5Zw4fpr
	n0gasYka15WrySkw4Uur4xWryru3ykCF45JF4UGw4avw1xGr13KrWvk3W2qryUKrs3GFW5
	Wa1vv3sFyF4jkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRdwI3UUUUU=
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbC7wOxVGsSKSNpVwAA3E
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 30D3C4000B
X-Rspam-User:
X-Stat-Signature: kw1bswzdwj1nj6qgiufwx3xpsaocys36
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796352305-512714
X-HE-Meta: U2FsdGVkX19vuZBLh+hF/aX+E299W7GxFDwGWdMOmedzU6mlvxTKQQ7k1EhAdIdKOhePCPeikBvDBRfcvGPI6poiXE4S8k4WBq9Z/JTTw9vj7V1UboAC5FNFtbWLS9MD2q4Qppj2pLaINFjsweMRvzUcyiUbIu4TmysdKdk1CEDeSMyKKiDcTZaAZTNlMdfnA2/42AKlyDxqnlM3w/oLltvXwKV11R8qPQ4WQRU5x71q8n0reUOrU60ooRJQxOsW03gmbo4ghr6axCVWK3j9T2ZS/jtvkOwvvvVG59EZ87i3F+Vmej/kamWdeHVpxjsdErMCWM2iTrSp79B9mD4s5qezdcFBJLrvUDT/rtnGFjsLvoa9QJIsNIGY3+3IVFCkIlwLnYSboi8dSC3S2l+OXBUMTWkoAJ9Ty8AFXWLgK42uGMYfThcqMpk8vf2br5splt0G6Se3u99Xx10wrn/FXs2zTcn1Sv8xf86HJYmUvJsPUuOTcAGOoZ16qqejXTOBk2phdFNZLJHIa5YZ9POiDhWhw3o4eVY8lr2+1ks1Dcn2RFHyTWr20wwluwMK79EYoWG97fbVReRsXF2N033Ti4M27jn8ULH1OcxaeyFCKlsx1zqUGalJNq7C+HRllJanSN8CXY1TkBDTu92oencKkbC/fVVZ3LJ/KWn6vf8dYCy0otgcScUPR+9oM2MOve7aacTMbyCJcdyaD6nPm5rKwffCzg223yHzpboBKfMmHVw6pUxQVttM6AqKCokpO5Mof3EIakHGibgpU8Cr6h9zULyEcqcMZUVr8wTn5rNlTdLB0ffXzkgd4AwRZy5a9qEjlXBfU56JXIdaUvqwSw3OHhauY09GcB4dDdlgWA0MxtHX05nec7oAafzXTVBB0Wl7sjdnc+sGSMPaFuOo5Wx1BWypu2EnVyEaS1qDjMintf8NAaGaKOVvDU94K12huNDrIb44XS4qnzgjpgx+QQA
 cT7sTynb
 CcL89t4+1jN2nSToOJwYObyDdcp16cVsRVIY7Zc9LJ7BSrdyyYbKPqNeXFtJ+AKmlyEb/vC8Xb4J6+wK57CsWcnjmmdnWmOyGuxTa7uINBzpzOr+MHYa2iKDM81KvCe6ZcdPHuKWVTK6NxVJHQmNp1I6OxhWepYgZuLi488Z9T+4RGz9MotyWqGhNVYx9lv3zEmcKPhBG7YCr63o7LevbZkc9LWo2StK0J23OXu8tZw1RZVUfYhFLQG1y3Ng7DHPYxL6vZv/qqZyM60kjdxLQ86QU1PblaKcONXXEU/koUvh9Hbkj/4QFwP+OXaNk0JaAVXor7Z1prz7NMBEAupV2B7dF4aWPgnkZLNhOWYtdHEYms22I07SHtnucveVYZt7p2wDh4EOcCNgP4QWRsF5c9V9B5V8lA5MuGqmGyfRviq1k8swOtsOyeYf/MNFjfmBXSVAKUacXcFE88ereu1Wre9XBG5aDDpNPoGv0ChxNAXiYRnvjj7lOtsYEUtHxBDrjgER+VAgTvKtyeMr9pcwTKixF6ZNuqKqeV3hD92YUGVsPJzj+RSIQRBm0SjZ9WOxth8ExAJFKc+E3pMI=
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

Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Yang <albinwyang@tencent.com>
---
Changes in v2:
  - Point Fixes at f9e82f99b377 (Kairui Song)
  - Add Cc: stable (Kairui Song)

v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com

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


