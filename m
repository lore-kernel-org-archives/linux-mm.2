Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B80A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MpKJL1OA
Received: by kanga.kvack.org (Postfix)
	id 150316B05B3; Mon, 30 Nov 2026 13:28:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 128276B05B4; Mon, 30 Nov 2026 13:28:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 016896B05B5; Mon, 30 Nov 2026 13:28:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C77506B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:28:19 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 58803A7308
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:28:19 +0000 (UTC)
X-FDA: 85492620318.29.0779BE7
Received: from mta0.migadu.com (out-23.mta0.migadu.com [91.218.175.23])
	by imf12.hostedemail.com (Postfix) with ESMTP id 460EE40007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:28:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MpKJL1OA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.23 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063297;
	b=tkshgYV+5Nwk+VEhskRk0nVW3R7godLpkpJMzZaq7Lj76MEMsix0cGvAypWtUolH6aRV1T
	3hhdlfJ7Zzs7A1clsa/oBZsAUT4ZFEYLTWXZZhMfBkJ1EUGJlQ37/NRLPuTynBj9+rm60d
	QUGJrqSnMNI46T3IanzqIEw8KZyuFCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G1WpjjyvQETcBwKimi3vKBSz9VtsymBee3GKhCKOMBM=;
	b=f5aBc5gOJFpqg83wqhTvrnmYMrlZHaWsjNWTvzsQUbfbB9p1w05CCAjRM02CLIxKH017/S
	Q+Y5K+zio7MoC1qVNj2s5AhcCz8HVZsvP9uhKMa8nUGVwEHevNqmWdAfiVbOYUxXOg62kJ
	JvLmEr0cBvgkJJlXWSINNJtFX/kYZdU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MpKJL1OA;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.23 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zLoDgrNuuF7pU+j5jjk+hCfnKLmKU6FmFEPpTGYfsRU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796063295; v=1; x=1796668095;
 b=MpKJL1OA8MOydnwY6JzEzMusC2Wr3CSmvoxxL+Qhg1u133ZVXdTZZodGw9abf/jSpm3rZCY5
 a6TxQSztg93cvciYgKKwR+D4yqcB0dNNtxyopTPx1x5dWJFsCAwk3L0JE4lyqlxalTHE7caCo2+
 3MLGLerPTzHWrg24RDa7wC84=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e7964cd0c768fee3;
	Mon, 30 Nov 2026 18:28:15 +0000
X-Mizu-Trace-ID: e7964cd0c768fee3
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Meta kernel team <kernel-team@meta.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] mm: free swap cache that migration or a split leaves unmapped
Date: Mon, 30 Nov 2026 10:27:53 -0800
Message-ID: <20261130182755.666042-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130182755.666042-1-shakeel.butt@linux.dev>
References: <20261130182755.666042-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 460EE40007
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: dtmcmhmd3ti73f431g3wakso9iy9y6xm
X-HE-Tag: 1796063297-586999
X-HE-Meta: U2FsdGVkX1/LNowkDw25v9A+pWxssKan617cws+hwsU9HV0LsyjUQ/8Dg3ZddJ/6UwuCq7rGwWHPMYbmdJXYbIpSHFvoaUtHzDCmqCZCf/Mg4JFj0/Xmo7PZ7rjLajU8VRMFOtV/nkdgtumDa9/thvr9sNtx6nhiHiS5l5TqGId3jyYDIIeV57D2XsB82yCCNc+pFZWpVH+pgykBpS7QyV2FeBEfkYlclcS/STU0JGZc9yd0GzCSzQWCmYzxmgJ4CjZxJJSGD2jZqkZJsD945ci0+z8+z6pMdkvGY2xxbiGiH/S7RQuN/O2iONLYqO8Ue2/Adsl3gsHGutje6QG6I5hSFZ11hgyLaukTZ541QxHdWgJYweg9vmeiB5XKQ4XcZOYRfQJv6qo2pJSSbJE6ofxDlW7I+mIeT34PEFIGTqB3SbBSFjAACgq9QHHZpOY2GJdhTHqxwydOLD/YfZ4+cEwtYhNz54zGel4wPvRyQkcmvbLFljReIyat2A3/pRSIzP9kQctPweN0yRmcBaZH4UBoKHR0BkOQSiLob9Wj6Z6WemK0TNb9Ov8WAGGiGDou69fnMGgXAwLhTZMIldjW9IGXMEbyu0aV4XUS2PoP8bajf4ltu3nLRjeihzjOa0Q2uPtBFcptnr/XkJVqkOJJgDjG/kvk9Kj9VfigfC037Up2zMQgdy5yHme41nvLOwm2M7TBHhxB7fCBHCsWIpE6Iezsln9JN3adi0dH++HlDskMp5GqWkjy1RDw4tkVuKt1vQtOVker/iYQUKT1Iky4RVF4tDXHXCJR2wi4zqId47YlrZt7pmy7EzHQfbTLMq8emvov3Gpv71NOCoCFh3cOUWuHlHSozUIPCAS3fNuwK3c/3j4eNURTcI4gF2soiKa8j0F2Y2YCjSXhngfxOlsbWISCy/2Qo+6QoyVD5s+5Piyv49JzyctccwWiaW/1B1xbqE6o7mC58rplRlETKD8
 zrwkWxtk
 bTU7LxEHVV7XpfM6DG+sY2sQ9bPPwKzdn8j2ZEF6qLDlctbQCL+1wdCDD8B3SxDYaeWYh2v3PUYe64C+3wqeVmTrZ0vUzQTzav1OVMMI79ADxn7kovmQk0VNYCZXLAxSkqbggdITOR6ekTjwmJgFmyBPN8MkjJlqyYZDPQkBTFP5TFsKaABoiKolqLEB0LA0wBp4sThfFHcrcOqO9klh2MU/g/lPlV4g/gj8ltqytYjg6uZfZfhzbtn3jHGNNYPa9Di8ULw/HvwmObMyGTkfRSmldMCjMIe848GcMGUwSbOQWzFS9MfzfFzUuT5YFZhQOl7B+6ceS6qa2Jv9w50qRUGeYImctMZddkphTy5jVNGDgf9lo+N3OMO3rdIvKIXfhqZ4JU3yFkKw4ds8Yh2NY+JVK7vjNq8w6CnwTZifrru3MTZp6RfP4nntp/1FZvQItzQM4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migration and large folio splits replace the PTEs of a folio with
migration entries, and remove_migration_ptes() restores them afterwards.
Zapping a migration entry neither drops a swap count nor calls
free_swap_cache(). So if the process exits in between, the folio comes
back unmapped. If it is in the swap cache and its slots have no
references, it is an orphan that only LRU reclaim frees. This goes back
to when migration switched from swap entries to migration entries.

Free the swap of such a folio at the end of remove_migration_ptes(),
with folio_free_orphan_swap(). Every caller holds the folio lock, and
the folio is not under writeback: migration waits for writeback or gives
up, and a folio under writeback is not split. So the swap is normally
freed right away. The rmap walk also sees the PTEs that fork copied, so
nothing can map the folio again after it, except KSM for a KSM folio,
which is safe.

Splits have one more gap. __folio_split() frees the swap of unmapped
after-split folios, but not of the one it hands back to the caller. And
a folio that was already unmapped, such as a THP swapped out whole, is
split without remove_migration_ptes(). So if part of such a THP was
unmapped while its other slots were still in use, the folio the caller
gets back can be an orphan. Run the same helper on it in
__folio_split(). It has no slot references, and no caller needs it to
stay in the swap cache.

In a VM with 1,200 short-lived cgroups under global memory pressure, the
migration check found 0 to 12 orphans per run. A THP that was swapped
out whole, then partly unmapped and split through debugfs, left an
orphan before this patch and none after.

Fixes: 6c5240ae7f48 ("[PATCH] Swapless page migration: modify core logic")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/huge_memory.c | 10 ++++++++--
 mm/migrate.c     |  9 +++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4fc888ddfb69..f024289930ac 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4443,6 +4443,14 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	 */
 	for (new_folio = folio; new_folio != end_folio; new_folio = next) {
 		next = folio_next(new_folio);
+		/*
+		 * Free the swap of an after-split folio that nothing maps and
+		 * whose slots have no references, the one kept for the caller
+		 * included: an unmapped folio is split without
+		 * remove_migration_ptes().
+		 */
+		if (!ret && is_swapcache)
+			folio_free_orphan_swap(new_folio);
 		if (new_folio == page_folio(lock_at))
 			continue;
 
@@ -4452,8 +4460,6 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 		 * lru_lock, so we defer folio_put() on tail pages until
 		 * after the split completes.
 		 */
-		if (is_swapcache && !folio_mapped(new_folio))
-			folio_free_swap(new_folio);
 		folio_unlock(new_folio);
 		folio_put(new_folio);
 	}
diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272379..fbd69f871291 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -494,6 +494,15 @@ void remove_migration_ptes(struct folio *src, struct folio *dst,
 		rmap_walk_locked(dst, &rwc);
 	else
 		rmap_walk(dst, &rwc);
+
+	/*
+	 * If the process exited while the folio was unmapped for migration
+	 * or a split, no PTE points to it now: zapping a migration entry
+	 * neither drops a swap count nor calls free_swap_cache(). Every
+	 * caller holds the folio lock, and the folio is not under writeback,
+	 * so this normally frees the swap right away.
+	 */
+	folio_free_orphan_swap(dst);
 }
 
 /*
-- 
2.53.1-Meta


