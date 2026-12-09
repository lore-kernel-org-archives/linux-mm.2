Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8A93606A69B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:14:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id BB28B6B05B1; Wed,  9 Dec 2026 03:14:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B63886B05B2; Wed,  9 Dec 2026 03:14:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A51C66B05B3; Wed,  9 Dec 2026 03:14:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 756526B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:14:27 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 17AB580347
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:14:27 +0000 (UTC)
X-FDA: 85523732574.29.2E50E1E
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	by imf08.hostedemail.com (Postfix) with ESMTP id 15931160006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:14:24 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796804065;
	b=UtjoZ31Gbi/JWFvzZuxoQJqzZ7LwYzjC9ZpS0SuWjGzm8/EhDYwHGx4gJyCXzGtI5NgLqL
	q6GeJTFz/s/6OKddq6uP7jbxvR7RGGUVgxoqKreMiue9zjVWTfC9di7wy+BjxKV/C7562D
	0o4/P6cmDSYCk4w8SVi2hSOGi3qVSVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796804065;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=nppD0pVGIBC5VyhVAybnECoGy7INTRifxHTFCcfuVjc=;
	b=aZJTjA+zc+WgV9gsCyu5uailna1fWyRYQyoGL8ttkSKGQtn4nfccObzK4dYuboy2mH8vyi
	IGX6gj09kvWAdL8D0DXG0clfQZ4l2m+zTiGgtFngALTFhM5xwcaqsmN7LCTDx4HLZkhSBP
	2Aqylc+IkKQy0N9LnrMyjfwIAOWpgeA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=none;
	spf=pass (imf08.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.201 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 5BAE73E80D;
	Wed,  9 Dec 2026 08:14:18 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>,
	stable@vger.kernel.org
Subject: [PATCH v6] mm: zswap: don't evaluate a refault for the writeback folio
Date: Wed,  9 Dec 2026 09:14:10 +0100
Message-ID: <20261209081416.1152860-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFHlZ36bq1Cz0cuQfWVZkpH+ZGi4As2kArGlbmZTprJgqpvSFPk3J6gTKQHrZQizCb5hKXXudpLlW8LK3FtcBHTri+WY4ohbTdFdmgmu4X6aJ8TD4RajwHPjNOwt9TAcvm+eTGC9KyaGHUwWi1/H0cwCz4VIg/izHnaN0vxEKznwCey4XnNkrfYfpEsJRr6lQjHZ8qZRREYKWcqthpLMaFiI1mtoIS4Tng38ZA7ELSgFK2iJk6Iv7a8Mxf4yOYBDEXi/QFYHvEZOF6Rq4qCDyQsoZKfLa7yRFQDunX6pjNLSbIFnTYex4w9pmHZbd6T6Vn7Y36G4vEOmrVy7AgAPLS+OIB4ZKCzTz7Xm4oyKlLm3dlJBMP5lP2n2jhkKKAjZAHcQkhqWO5Su/qbbzyNpnu6A8u5ctES+lOgRblAXDTB5EHec7mlGp/MgJf0YNni0i2y8GMVPAsoucto3BMaUQ9+u/JMXVUuJZogt+Nh49jrW2cGgOiJof76GG7wEZ9r16iAuM4Efhi3vzgbJFQ9b7b2bsd7PFtMlSUv432O4b2UH03EnCk8kPeZS+qenZ+8aQO0kYE3WmE/OvbVF5RNZNjBkYUvh4LxIljk+UV7G+d2UIoyRS8ZQvCgBX+v6+SQ2nVMY501xxL8c9nsPAsWS6LgxGNiJ2G8G5V/laKF/cVf9Q
X-GND-State: clean
X-Stat-Signature: 9xm9bmet85kw73ddhrxscb3rf5zxig8i
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15931160006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796804064-880847
X-HE-Meta: U2FsdGVkX18tmizPGuEcuVhhoKIKZ6Rm4mB1QK6XthqZGzWJ2ZDWKD7DIr1tHv4eJvt4M+J/5/zCpPYC+68TT9tIZQSEjBelK/5zBiBi/PFYlFTmtiDzpYm3+vOxfDCUM0etuBVV2hHbbi/YSUuw8zbOodUKVlDeDEEgCzSlWV7VdiRD/XADiuNSMN3RYVnKcYl2/fsF+TX9yRHZXTZdkc3971tsKUS12IjjDo+wuppe8jIgCvZrdMXvP4qAakZSd6XblCiTaLj/fbHse8neyq5Y22q65tctsdHNzlhuGkVkT6vYxWv90O0qQ/YlbectdulhbDX36OoUZk75YzumSo8c1QVFV6wGbHzfw116WC2e7HIZJJWlSeHFTqyNb75cnjaYopkTHs4Phak7VWjlM/tdWfjVRNxe0oTh3VWlsZZ653HtS5/3o+49nSICq9Ffxvr2trm5eTq1/tdT/HfnQMiM/2mwQylacjgHmsSSgr9O6h2+KzQnJhVpGc1h13Ahz13j+gkUGOsGy4WStzcEnHcZ97OYt+0PH8Mb6UbQ2JgWCNhobxnD7HpJRHkbeTdrz4KXEahcQMfbOSGcUQEyWIH6INw8RqilpA8eEHlAC68yGl2YVohj5h+n+na67/61qX871iJ2iC95acJ8rgHp1g6PUinAS1qlxPAHY//ZzY7TYUIqyjhfE2PPTaGk8b8x9asSywEIwqsIk5KrgwILswKNPC5QgLmMkQBCruljDiR7ilaISSoql/q/T810SVLG0CszgckFarURTVxV+h9lEQpRhPKfkrmCG6bapyfz4InvYpisOjgNfJSmFEyM+odNmW8aVfplJc4h+05u0cEn8hNxha+62crSjJXRJTTKDrrntf3nR81lh/38b3C84oGwEbkOsKW68LMgf67Q6PJ6EnsvouTDofjf3+XFoJXfuRCzSb7Sxkh9LbfHLatTu+j7M8bFg0kQY0j/GFw6bhy
 yX3pOJyA
 qPYW1g9xK2VyXZUo40zr7KSE8ak/BuAWa05DZbmqRZJii2KhHS2RCTO+gDG1e/HJtgS12CAEBz/Emg0LO5tt7pQ9m4GOwwf6KZeLy3bXqjSJCdkoml8w7Tb4UGBUuA31QDLzqFOvdVz1dEZyOXBwT825+dvnUiJJlHxoDOMM3dLh9cGdfM6Q8FDguSAtl+DpK/2eEi8o07Z8wuNE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The swap cache allocator evaluates the refault of every folio it
allocates. zswap writeback also allocates through it: the shrinker puts
a buffer folio in the swap cache to write the compressed data out, and
that allocation is then counted as an anon refault (and, if the eviction
looks recent, as an activation) even though nothing faulted the page
back in. On a workload that writes back continuously this inflates
workingset_refault_anon and workingset_activate_anon substantially.

Add __swap_cache_alloc_folio_norefault() for zswap writeback, which
allocates the folio without evaluating its refault, and keep the
evaluation in __swap_cache_alloc_folio() for swap-ins.

zswap writeback has cleared PG_active on its folio since commit
4fce3f3c696d ("mm: zswap: drop cold writeback folios via swap dropbehind").
The refault evaluation could set it, and since the folio never reaches
the LRU, which would otherwise consume the flag, it was then freed with
PG_active still set, which bad_page() catches. Without the refault
evaluation nothing sets it anymore, so drop the clear.

MariaDB sysbench oltp_read_write (10 tables of 1M rows, 8 threads, 512M
buffer pool) in a 256M memcg, zswap with writeback to an NVMe swap
partition, classic LRU, 6 runs per kernel:

                            base               patched
workingset_refault_anon     19.51M +- 0.19M    13.12M +- 0.08M   -32.8%
workingset_activate_anon     4.06M +- 0.11M     1.17M +- 0.02M   -71.1%
workingset_restore_anon      0.88M +- 0.06M     0.09M +- 0.01M   -89.8%
zswpwb                       6.41M +- 0.05M     6.42M +- 0.05M    +0.1%
transactions/s              868 +- 33          878 +- 18          +1.2%

Without the refault evaluation, the buffer no longer picks up the
workingset state of the slot's shadow, so the shadow minted when the
buffer is freed does not carry it anymore. Patch 3 of the previous
version [1] keeps the slot's original shadow across writeback, which
restores that state, so it is not fixed here.

Link: https://lore.kernel.org/linux-mm/20261201175729.790028-4-alex@ghiti.fr/ [1]
Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Cc: stable@vger.kernel.org
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
v5 -> v6:
- Send this fix alone. Instead of moving the refault evaluation out of
  the swap cache allocator into every swap-in caller, add a separate
  allocation function for zswap writeback and leave the swap-in paths
  untouched.
- Drop the folio_clear_active() this makes unnecessary (see changelog).
- Rebase on mm-new.

v5 also kept the slot's original shadow across writeback. That part is
postponed: today the shadow is replaced by a new one when the writeback
folio is freed, so the slot looks recently evicted and loses the
workingset bit of the original eviction.

v5: https://lore.kernel.org/linux-mm/20261201175729.790028-1-alex@ghiti.fr/

 mm/swap.h       |  3 +++
 mm/swap_state.c | 43 ++++++++++++++++++++++++++++++++++++-------
 mm/zswap.c      |  6 ++----
 3 files changed, 41 insertions(+), 11 deletions(-)

diff --git a/mm/swap.h b/mm/swap.h
index d488a69c2809..778c0b2c10bf 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -316,6 +316,9 @@ void swap_cache_del_folio(struct folio *folio);
 struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 				       unsigned long orders, struct vm_fault *vmf,
 				       struct mempolicy *mpol, pgoff_t ilx);
+struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
+						 struct mempolicy *mpol,
+						 pgoff_t ilx);
 /* Below helpers require the caller to lock and pass in the swap cluster. */
 void __swap_cache_add_folio(struct swap_cluster_info *ci,
 			    struct folio *folio, swp_entry_t entry);
diff --git a/mm/swap_state.c b/mm/swap_state.c
index da65d75ceead..5ccd93946132 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_info *ci,
 static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 					swp_entry_t targ_entry, gfp_t gfp,
 					unsigned int order, struct vm_fault *vmf,
-					struct mempolicy *mpol, pgoff_t ilx)
+					struct mempolicy *mpol, pgoff_t ilx,
+					void **shadowp)
 {
 	int err;
 	swp_entry_t entry;
@@ -506,12 +507,12 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 
 	/* memsw uncharges swap when folio is added to swap cache */
 	memcg1_swapin(folio);
-	if (shadow)
-		workingset_refault(folio, shadow);
 
 	node_stat_mod_folio(folio, NR_FILE_PAGES, nr_pages);
 	lruvec_stat_mod_folio(folio, NR_SWAPCACHE, nr_pages);
 
+	if (shadowp)
+		*shadowp = shadow;
 	return folio;
 }
 
@@ -524,9 +525,9 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
  * @mpol: NUMA memory allocation policy to be applied
  * @ilx: NUMA interleave index, for use only when MPOL_INTERLEAVE
  *
- * Allocate a folio in the swap cache for one swap slot, typically before
- * doing IO (e.g. swap in or zswap writeback). The swap slot indicated by
- * @targ_entry must have a non-zero swap count (swapped out).
+ * Allocate a folio in the swap cache to swap in one swap slot, and evaluate
+ * its refault. The swap slot indicated by @targ_entry must have a non-zero
+ * swap count (swapped out).
  *
  * The returned folio is locked and is NOT on the LRU. The caller must either
  * add it to the LRU with folio_add_lru() so page reclaim can find it, or free
@@ -543,6 +544,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 	int order, err;
 	struct folio *ret;
 	struct swap_cluster_info *ci;
+	void *shadow;
 
 	ci = __swap_entry_to_cluster(targ_entry);
 	order = highest_order(orders);
@@ -553,7 +555,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 
 	do {
 		ret = __swap_cache_alloc(ci, targ_entry, gfp, order,
-					 vmf, mpol, ilx);
+					 vmf, mpol, ilx, &shadow);
 		if (!IS_ERR(ret))
 			break;
 		err = PTR_ERR(ret);
@@ -563,9 +565,36 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
 		order = next_order(&orders, order);
 	} while (orders);
 
+	if (!IS_ERR(ret) && shadow)
+		workingset_refault(ret, shadow);
+
 	return ret;
 }
 
+/**
+ * __swap_cache_alloc_folio_norefault - Allocate a folio in the swap cache
+ * without evaluating its refault.
+ * @entry: swap entry of the slot
+ * @gfp: memory allocation flags
+ * @mpol: NUMA memory allocation policy to be applied
+ * @ilx: NUMA interleave index, for use only when MPOL_INTERLEAVE
+ *
+ * Like __swap_cache_alloc_folio() for an order-0 folio, but for a folio that
+ * is not a swap-in, such as the buffer zswap writeback writes the slot's data
+ * out from: its refault is not evaluated.
+ *
+ * Context: Caller must protect the swap device with reference count or locks.
+ * Return: Returns the folio if allocation succeeded and folio is in the swap
+ * cache. Returns error code if failed due to race, OOM or invalid arguments.
+ */
+struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
+						 struct mempolicy *mpol,
+						 pgoff_t ilx)
+{
+	return __swap_cache_alloc(__swap_entry_to_cluster(entry), entry, gfp, 0,
+				  NULL, mpol, ilx, NULL);
+}
+
 /**
  * swap_writeback_dropbehind_folio - drop a dropbehind swap cache folio
  * @folio: the off-LRU folio whose writeback has completed
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab47..fc3f189ed8d4 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1094,8 +1094,8 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 		return -ENOENT;
 
 	mpol = get_task_policy(current);
-	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
-					 NO_INTERLEAVE_INDEX);
+	folio = __swap_cache_alloc_folio_norefault(swpentry, GFP_KERNEL, mpol,
+						   NO_INTERLEAVE_INDEX);
 	put_swap_device(si);
 
 	/*
@@ -1108,8 +1108,6 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	if (IS_ERR(folio))
 		return PTR_ERR(folio);
 
-	folio_clear_active(folio);
-
 	/*
 	 * folio is locked, and the swapcache is now secured against
 	 * concurrent swapping to and from the slot, and concurrent
-- 
2.53.1-Meta


