Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5DB7606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgtgZBrl
Received: by kanga.kvack.org (Postfix)
	id C6FF96B05B0; Wed,  9 Dec 2026 14:47:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C222A6B05B1; Wed,  9 Dec 2026 14:47:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B37F66B05C6; Wed,  9 Dec 2026 14:47:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 879A26B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:47:36 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 18D3580536
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:47:36 +0000 (UTC)
X-FDA: 85525479312.07.36FCF36
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7E91D40005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:47:34 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hgtgZBrl;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845654;
	b=KiDdJeM0ocyxnvexXxhZsM5q0IGZ9ZsSkn7LPMo5D8tU/5e4rrYvQ7pqDlD8974W0PMWO+
	Tk4ucddEs6t6/RuIC1bgnX9WIYJ9um5FaZRqda4fg2WDvmy5F/g454sobJrbOBLfjFLYqY
	V4MhT56SaVNdeF0UvTauh6kdgesJ2oc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8AcUq9kjmbezyOTYL5QovTiixUqS7gMK4Ihr2iEmle0=;
	b=i+ysd1GQDjCLFKohlib3y1IW9cR+cQZAfkj6UIEvb2PHVaPqfWCH7dgFsOhzhhAiWDfELz
	anrlyKDuKX9LPGWft5o6sJ+tQ8zRB/wX+M+TNxW8/QsMrzhTRMGz2IA1xk2SRzKreT+RMe
	LVtTN59Wd1H1CEN5xKfGtQSCh341LO0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hgtgZBrl;
	spf=pass (imf01.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC6814415B;
	Wed,  9 Dec 2026 19:47:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345C11F0092B;
	Wed,  9 Dec 2026 19:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845653;
	bh=8AcUq9kjmbezyOTYL5QovTiixUqS7gMK4Ihr2iEmle0=;
	h=From:To:Cc:Subject:Date;
	b=hgtgZBrlAOlbE60JgoyLC2Gg7OF3+hHdGjTEqrUw43ZOFR9oMVY5PuTFqKHpN8OAi
	 e3kvUO/XjnPYrW2pyXGDvy0V0hK/+N46+7BjYzKRuwW0F+9hPXpeSVBdKeYIrHH8lo
	 /IKQO70kop886B/yyXlixpc6c5Pg4RhZ3xqPOePLXAeKi4Ui430nWB06L4ATWmoPjM
	 DE9ploamJAWs5ns2FOxfGQ+BqIBws4s7Z1PwsFMVVBvryeVBIjU9BIokV1yMgUksam
	 hsf1KhF+au/y+1kM2PrpCy6I5LaLZGnq2vaHX6b3BMITVt4574kEFFVivE3jGrfnSu
	 NN7zApSoVs++Q==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
Date: Wed,  9 Dec 2026 19:47:16 +0000
Message-ID: <20261209194716.661271-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7E91D40005
X-Stat-Signature: kxpi4ujkemerg4zrd85cfmsy8mojeoyf
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796845654-712172
X-HE-Meta: U2FsdGVkX1/bNfblkPsKk+RdW1AaAiHBmKrHZV1jYdb/Muf0ENseQI2NkvboweMhxsugzOpUiLdvX5Vc8XGZCd7v09VN+7/KpMdGSE4Uof1mRQ+gZwOG5N3OLcQ2hj0Fu+iTqtHazBp12wkKW7slXYKp83OIIcWQzn6W8q3o+fAUgl1rccTqGhKC2z8d5NkTX6Jb89oLsVr7F8IOr0TuNoZ7EtiHAb4lXpUDIxwsAk019tlfeC15DmFyxj5TOGrR9dTgDqDR2q0S3cRN/MmHvLF/5Dbbo9HrbsGKhRgknCN3e2+NWXQrdeI8maHCwQrt8hxjElXCDM85Pivvhx4uo1UPuQBdBfx2hkxTD1Zr0Na/Xh4kBubatQ8Y0VjxXdXRv7Xz9rYsfg4cIcLvDPk8TY9YTcEmFumt8ecgN8x5GaFuFciiA5rxFFjINDCA/bg/mOIjV2KRqpOgza9fqcl/ztHxNxwA9tZ4hzJiB88/qx0IRl1ksbUensxVxk1jW2fRUg2O1DLEGUYVpe9LdADesjIT0+MDCqVSXRzAZo9j5VArUQIVPKEC/TXUNzeiV9+z4F+oyLtU2poOiussHuU/+gXUdmW7QVY3Bk/QLHU0vKKYAQEFCSxHA/MIvB6ktchmeb6ErGzM4IlN4f1GbW5do6ZYnnvRt+ANWV5twplm36O+GroUN7rZB46B3Vs1LO7iMkv27Fs+RebYoTNiJRLa816EtDypgqlRgC9cy9xoimcMkYYRJochnUEXTS4yDvb/WlssctlvJrLQO5v8kLUTy554pHmPbKEyPzXqDGiyX0uswimNw94+VgI3SZrrqmUVv01kgIKuFPTu71uznJhmPdwaPrEJhk0wuXrjY+51TT2mBTvXJf6z2dkN2wsDnE9QhdTfPB4Zpk5XFWJwXTeSj02a+EASdjl7ZiIqOFYX1ny82SKOoAZMhUAlrof/rEkfDZO0UeC3g9kzQ5Jkj0k
 ApdPHYEY
 utD/Gk0qAEYW6enBsDoYya41sKyiSkYMw3AATE2Qs7vU8mztBGz4hku7s/qjxsBvd0wd6xT8hXVOgbH3mx0PEZEj/t6Mh7O+v+9caSRBoLOX7KR/yFMu0FA7v5Z5Tz5Zn/g4kYCBWiq+bm4nOIeAe0H+4YZlo7kZl0gCFTvYQZ8KpNuL3TUtuC84hYr/QfSwzEns0sPTz7pCRzAj0ok3HygX6Dw0y9mQZBIkJhbTzjazzVrvwtDdQtbQk6cb2gT6+J1k1wVcLv2cruB+s8xxBQDIBnuBqcqukT17ioUvjlo5w5vAiU8FxHAnubIgb8pkDPidG8O72HApFG/gez1HuY//zN4VzUriJ1FQGcpGrKooK8EfSxSqXCS7ZdUxP5RK8ngXtUoic808ACu3sEp0pa/b8vITr7SG/fzbGCr9LPYY0bhfib4SxfJtef3944CEqP5SXlQUNbosW8LeSjBq+8xhNbbaNh4+QBX7/mPoNiuwoRLU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zswap writeback allocates a folio in the swap cache, decompresses the
previously stored page into it, and then writes it out to the backing
swap device. The allocated folio is charged to the memory cgroup that
the page was originally swapped out from.

As the folio allocation uses GFP_KERNEL, the allocation can trigger the
OOM killer if reclaim fails. This could lead to an idle cgroup getting
an OOM kill somewhat randomly due to a task in a different cgroup
invoking zswap writeback. This is possible in the limit-based writeback
worker as well as non-reclaim shrinker paths like drop_caches, which
unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
force the cgroup charge.

Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
writeback path, similar to readahead_gfp_mask(), to avoid invoking the
OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
-ENOMEM.

zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
entry was already invalidated, which would unnecessarily halt the LRU
walk. Return -ENOENT instead.

Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiation")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Suggested-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8e..75635319314a9 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 		return -ENOENT;
 
 	mpol = get_task_policy(current);
-	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
-					 NO_INTERLEAVE_INDEX);
+
+	/*
+	 * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
+	 * swap if possible. Otherwise, an idle cgroup at its limit can be
+	 * randomly OOM killed from writeback.
+	 */
+	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
+					 BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
 	put_swap_device(si);
 
 	/*
@@ -1121,7 +1127,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	 */
 	tree = swap_zswap_tree(swpentry);
 	if (entry != xa_load(tree, offset)) {
-		ret = -ENOMEM;
+		ret = -ENOENT;
 		goto err;
 	}
 
@@ -1233,9 +1239,9 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 	 *
 	 *    Temporary failures, where the same entry should be tried
 	 *    again immediately, almost never happen for this shrinker.
-	 *    We don't do any trylocking; -ENOMEM comes closest,
-	 *    but that's extremely rare and doesn't happen spuriously
-	 *    either. Don't bother distinguishing this case.
+	 *    We don't do any trylocking; -ENOMEM comes closest (e.g. when a
+	 *    memcg is at its limit), in which case retrying immediately is
+	 *    unlikely to help and the walk is stopped.
 	 */
 	list_move_tail(item, &l->list);
 
@@ -1262,10 +1268,15 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 		 * Encountering a page already in swap cache is a sign that we are shrinking
 		 * into the warmer region. We should terminate shrinking (if we're in the dynamic
 		 * shrinker context).
+		 *
+		 * Also stop hammering if the allocation is failing (e.g. hit
+		 * memcg limit).
 		 */
 		if (writeback_result == -EEXIST && ctl->encountered_page_in_swapcache) {
 			ret = LRU_STOP;
 			*ctl->encountered_page_in_swapcache = true;
+		} else if (writeback_result == -ENOMEM) {
+			ret = LRU_STOP;
 		}
 	} else {
 		zswap_written_back_pages++;
-- 
2.56.1.987.g2ec0ab4260-goog


