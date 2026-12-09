Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BF65606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AHH409tN
Received: by kanga.kvack.org (Postfix)
	id 74C816B05B6; Wed,  9 Dec 2026 14:35:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 724176B05BE; Wed,  9 Dec 2026 14:35:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 661876B05BF; Wed,  9 Dec 2026 14:35:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 404A46B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:35:23 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CB3231404E9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:22 +0000 (UTC)
X-FDA: 85525448484.01.B26CE21
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9E1324000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:20 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AHH409tN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844921;
	b=W6JfDyPbyuyVGJYO47KRVexNYY/457BxqxuHeLk0TvC59WsQNg98yCRB5a8Wdcht5sPkvs
	yv+tjxaM5m43PloFJ+FJ2M5JZPEBmGUkB6AiqYfI+3xvF7Ca4eLot5V8mVERgUZTRDKqJo
	VSfnjGLgTO/Ut69V4viEcLbPh7Zwtwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844921;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w+yhBrWxeMHi7aW8Im71Amb1/KnNqOYS77VvpvmfaZ0=;
	b=REo54KKkk/79TCZ49bJPFIcJqV+TjYs9liwvUjUSS2c2/rx8X5x+5hTdEqkLsOEsLIofjV
	UV34Bcf0DeVlT25/gYfvsl9Rd3tNwtNj5WQkb348d2B2E5XKbWrGr+HZiRkQumNhIfgjoQ
	nDXJZCAr+7F6BvWuR7/Erwo83G65eBc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AHH409tN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=l9qy2tBy8rDIePnvBhMmRYvWQzzPw8Bg0nA4KABobbM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844919; v=1; x=1797449719;
 b=AHH409tN/hKXFtMBwoKP43DK4ubL+tm+XzwxMie/ApybRC7SsiGLLvr+lBsxmy6A1imgH0QW
 dzHrSt/jyBqlPFZ9KR1hsWFswkBhrUL7RdphAEihNY7UO2hEDCG0mSFZy9FbXYMlm5e5lyw9E3j
 iCE6G+4xyo7Ls1QINlfpRZjc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 14a60d965402256e;
	Wed, 09 Dec 2026 19:35:16 +0000
X-Mizu-Trace-ID: 14a60d965402256e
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
Subject: [PATCH v2 2/4] mm: free swap cache that migration or a split leaves unmapped
Date: Wed,  9 Dec 2026 11:35:02 -0800
Message-ID: <20261209193504.737094-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209193504.737094-1-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ceu5fandjabntwzdcdp6a48kdkizijmr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9E1324000B
X-HE-Tag: 1796844920-417436
X-HE-Meta: U2FsdGVkX1/e5E9ausgYqnDYlOSKuSZC05l7hev8eSxx+q6exMagK2J0vXP47NQ/tUtKNtayfHX8p50pIDbK/oqMHXEbb4b/Pju+lEBjIL4wxQd4SnVG+YETiWKeKyaWZo2SemoJ0dyUpx891vIDaZkxQooNlNVcdsoWotsLqdUd6ZfwQkDuoccGD7ajvREzkXcr2k8jghC0rVeC9gey/8k1gaEJbF++x367DwMc4cPtlo9cD20WFz72+dGECfo/5uAe7NE0mIdjXhJZdgiN0fRxbvAmu9O+6Au4YOplECCnOCP4Yawe06ieOef7qS9IuUhzK2zhEglp+p8D4SAXyRUy+Cb+Jt1jWDMrZp/OVMYvdb0l6UpGi8a1dL9g8rsEik+f6ovpOYNc4tB2oaCFUlFA94KTHLMOzxYbfuDXU86a10CjxsoQ22NNcLsus20kxKOn60fhCGPOnR1GJJSFa0OggGenjfm6JtmuGUfhJX9BeLdEWQ+x5IX/Fwxrb9aJ6j0VVupaU+aAQ+WY5rlnw7frt9txxlouAM9NYtNoJ6FAJBBE+NghYQ6qpfGMA+SU/LNJ/kr2uE8L9GyubpjaFTB+mBVHYAstmiEoVe7JJedj/eZNRxGMztaAS5zdbrgJoyXz56kN0KPo3qDoggJHGLqP2rH68fMvlPqYnJ4vuHnJ5fFViZJYMT3TNUKZt6ZrDWTvTxuqpgpOSm7slS5/K4qzQUoVj8r9MxEHaVt2dt/AoWI8d1qd/hkpcdNpO2dlTXdNCOFNSSUsAoFH9C5S8yJreeN7j3U+UCJhRgFiASqgMowJW8LVkDDX5PTyZeb9v9XnMwAx8gsD/Lh09zjlkrotWZBrz9Syh2lHcZsoDhZtwMkZkQXdtwvNGwYgkWndfYfAkdoAkoJzjUCSexMnhL/L3gk41lZB8eNhRyjD9ofDPtUUeFixPEOy1M5cXiHhZ+kKMyOsQAgG30CP0Sp
 qTLTOhne
 1yM4BOjTm8NI94tFoSj3kEJlhSus6KjnsW5O0oRH23JvXbG2p3Jzvc4DMD/oMYQMc17RQ9lNof52tz98C8wtyXGzB0GuIPrkub23RS1+jbZRBXpXELy7bxaazASBKGYBOx2tx8YJ2IWQLq1inXzTp0YfctU84y1bG57ov7g3Ppxi3PAHhWFWjIrXTGdnH92iGf09rZFP4Xj2naSK/YZBvFpfqjxQIOICKB1pNB7+1CDR9Dz/hty8rtCzFpOewekiUH3LoVBzYS6Hzcy0+3Q1CkD5wIDPmhc+EWo3anEuamLmz0PX2KKJ+2K57ITu9lktWqriGNCMDnG9RoAFE2Hmr0LG44AqtKVcX6IMDRzIqamRsM8xhcNF/Vr6NnrzCYSKJH2vmKfD78Lc4ddDQwyCeD036q4E1rVn6N6KH1mzb0g80gNmQWcMJdrvbCSBZ1MAv6BPP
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
index 15acb509d3e4..4f1912ce8b5e 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4450,6 +4450,14 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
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
 
@@ -4459,8 +4467,6 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 		 * lru_lock, so we defer folio_put() on tail pages until
 		 * after the split completes.
 		 */
-		if (is_swapcache && !folio_mapped(new_folio))
-			folio_free_swap(new_folio);
 		folio_unlock(new_folio);
 		folio_put(new_folio);
 	}
diff --git a/mm/migrate.c b/mm/migrate.c
index d033f149d696..997e86748ce4 100644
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


