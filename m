Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E6E1606A33B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fw/xxtz2
Received: by kanga.kvack.org (Postfix)
	id 10C0D6B05C1; Wed,  9 Dec 2026 14:35:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BE136B05C3; Wed,  9 Dec 2026 14:35:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC7856B05C4; Wed,  9 Dec 2026 14:35:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 86DB86B05C1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:35:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0B5DA8052B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:36 +0000 (UTC)
X-FDA: 85525449072.02.C4FD117
Received: from mta1.migadu.com (out-219.mta1.migadu.com [95.215.58.219])
	by imf26.hostedemail.com (Postfix) with ESMTP id 11B79140011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:33 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="fw/xxtz2";
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.219 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796844934;
	b=a6dDYLHuFhYLA39t4ZCFtEXfniyi9DyJBpoOCwhWf+ZXu9r9ZZwFchJ03REXpFWSVY5g5X
	U7qqv/Aw6j+eI+uJgkbof83IhumJ30cctUIW86DQajzGNWa/G6ssO3naO35DIY9nmp8oIJ
	gavPjKCfEJctqAmyhH2K+YROXmBbwIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796844934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cP7hzRvhN8P4XTqyA0HzxSCj8JZFY4iBUinhV1VzVhA=;
	b=gkl+BKxIxLJeLD4ERFw1PmSP/5EkkjROhWsZMdOIR9xCP8VS9cl1SNLsztWnNq2w+xNDhv
	UOdexFzSYkFfwLqUFbjHLJOAqyHjj7blDZzlS5t757tXi0KJi2VuzBz+jmvKVlWYsshY2H
	CHcU4eJpRydkHTMMCC6knHJzv+Vp/KQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="fw/xxtz2";
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.219 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Tep7WQOWyu6sndrOWzghsjrG/uDn72Y17cLxBxWe1qk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844932; v=1; x=1797449732;
 b=fw/xxtz2ewWf0uvlJF2rWj3QK/A18kRLZuyF6RKI4vXc+KuO7cBt63NsNBgVVSmHRMpDN0bR
 Wg556MN8i1grM0QxVXZrnnBjK/A78ZVvoftclUjGclwAq7n9PuVPaAlntZXw/lDY1fLdAdsUxGb
 OnBRi13f5SKRT4oppe5DTkP0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d6a6e82c1c391a6e;
	Wed, 09 Dec 2026 19:35:27 +0000
X-Mizu-Trace-ID: d6a6e82c1c391a6e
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
Subject: [PATCH v2 4/4] mm/vmscan: don't give swap to an anon folio that nothing maps
Date: Wed,  9 Dec 2026 11:35:04 -0800
Message-ID: <20261209193504.737094-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209193504.737094-1-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4wddjtadgwmn7yates7gbmhai4f1t3qb
X-Rspam-User:
X-Rspamd-Queue-Id: 11B79140011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796844933-719598
X-HE-Meta: U2FsdGVkX1+r44NXh44eFj3ZyRQCQy1QN+iIORaa9VwSpFwgB9OXQ4tzPOuzd9E2DGoWfP/HlXBZ62P+87wZGn9pEv2Kk8Xxpt9LamQNJ4zNpGPc63+nEH/WfIcyi14s20KE9q2EZZWi2bRLOb9/P0Ti/qaB+5FkGcXUaWYn+b3jPL8EOR3KaLFXmsPoGThZKXdtazOVnEkN0XjfgPJjwfucvkvZqAJtEslUyIcdzwBGdo/sfHUvFV4iwo7WHQBlVMFKLyAxWeTa85b9iMgIS0hEJIuMNOHPZNt9jJuw8aoiX2dw5H7zwi6ZQEGOJPCzhSfnUFMym3tL3RKsiZEDELAUGdp/7diIMFnw1HpaAR6z6QbkDtc7ZkIF+qE1JEzNqS8Y2UlT2oFzKZJIuTtmr39D/bgWJTxr9JwBZLC8MRZ5PMdwmvFdb3FieT+r7gpOD8KERTE7LVFWRDHZaiXRo0uljnZ0GTuwAjTE87k83VmYzFxrVTgXzZ2hGI5zNoCm2jm9RwvaJpCgsVIcLIv4KoBijySWsxnv7vnWtAkEOc45JoSth+Q6pCNN6ey/OKpMOor661ozEB563MizZJqK9tdufSxj5NwfUqPrTpqxRrXAMFo39JOCoS8WCWUvPARS2qKTITtDs+fI0gq5amHH7YGCBqxslroiW2pwTBucdyA8JhWore5DUk1bnmbXNuwrM8h3c+XPfuZxJ0A+jAlIVFyVBk5MAG7zb+iWYZzYjfBiYhjjHn55jWJY3bDejfNwsAl1h1Th0zzrNueOr6AYbXJK15vl2B/4flMCppNZy+x+0+DY7c56s829okSUgTrIbuiO5QWvYk3sDI+Q30o7tEnVidoUU9zyCmlOtqXg6595+fOqbvDsZ4zNi1XzkjJOq3K7spbUnk6oYxnCpf2uCh+xGOP/+Caa89AW+7c6wA5rCwbEA+uOegNSm0/zjB7ttqX4ljcae7eHDgu2dRm
 y1sbyh6B
 g6XbSn7E0zv0uOcOamPrnEoVf0/QFP+vCzHR9CBxVV1MnKQHjg1a5gSGWgqVpMqGQ9gTz+BpIS5seG9wbKshB4O5TNih2QgHcP46KRfMtIeQQrpVFWA6T5kHhLtlyTVMqgW7tvxbWh+1hsCMPgmxcxA4aoRc5KYdHJ5OmzWuy2kQijfCLIHg4YCNZx71MxR0BBjL+MsttA9udyxhq8L2yzfkvhSfoiKS/+AmjpJp2btk8h9oFmtEh7/O9vaDqS3l/CAa95npoQshXRvazwdfvO1Zksyu1mdemROnKssYqX7qiEvq836/LbOHcjmM5P5VMXRlYlybBNyxmucT2Z18AYjY2yStMfM3nB7F8Rhg7Aes3Ms/EBndCjNnsuwlnoU4sOcE5kC6QQl1I0RbMucuSZBb2OdZb3Qf4pearJjyU4GatjkohZwUYfOFV/z8aoswYMX+w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a process exits while reclaim has some of its folios isolated, the
folios lose their mappings, but reclaim's reference keeps them alive.
shrink_folio_list() still gives such a folio swap. If something else
also holds a reference, such as the exiting task's TLB gather, pageout()
returns PAGE_KEEP. The folio then goes back to the LRU in the swap
cache, unmapped and with no slot references. No swap count ever dropped,
so nothing queues it. It is an orphan from the start, and keeps its
slots and memcg ID until reclaim comes back, which may not happen below
a cgroup protected by memory.low.

In a VM that runs short-lived cgroups under global memory pressure, 53
of the 64 orphans left after three runs got their swap this way, 51 of
them from kswapd.

An unmapped anon folio that is not in the swap cache has no page table
or shmem entry pointing to it, so don't give it swap. If reclaim holds
the last reference, free the folio right away, like a lazyfree folio:
it counts as reclaimed and does not go back to the LRU. A KSM stable
node holds no reference, so this covers KSM folios too. If something
else still holds the folio, it is kept or activated as before, and is
freed when that reference goes away; under MGLRU, the retry of clean
folios in evict_folios() can then free it. The check runs right before
the swap allocation, after the split of a partially mapped folio, so it
also catches an unmapped first page of such a folio. Its tail pages are
counted when they come around, as on the other paths after a split.

The last mapping can also go away after that check, while reclaim holds
the folio lock, so the exiting task's free_swap_cache() can't free the
folio. So check again after the unmap step: if the folio got swap in
this pass and is now an orphan, free its slots with
folio_free_orphan_swap() and keep it.

shrink_list() in Linux 2.6.12-rc2 already allocated swap before checking
page_mapped(), so there is no Fixes tag.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/vmscan.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..7982d5e67aa0 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1386,6 +1386,7 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 		struct folio *folio;
 		enum folio_references references = FOLIOREF_RECLAIM;
 		bool dirty, writeback;
+		bool new_swap = false;
 		unsigned int nr_pages;
 
 		cond_resched();
@@ -1589,6 +1590,28 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 				    split_folio_to_list(folio, folio_list))
 					goto activate_locked;
 			}
+			/*
+			 * If nothing maps the folio, its last mapping went
+			 * away, usually because its process exited, and no page
+			 * table or shmem entry refers to it, so it needs no
+			 * swap. If reclaim holds the last reference, free it
+			 * now, like a lazyfree folio. Otherwise keep it: it is
+			 * freed when the other reference goes away, or KSM maps
+			 * it again and a later pass swaps it out. This runs
+			 * after the split above, so it also catches an unmapped
+			 * first page of a partially mapped folio; its tail
+			 * pages are counted when they come around.
+			 */
+			if (!folio_mapped(folio)) {
+				if (nr_pages > 1 && !folio_test_large(folio)) {
+					sc->nr_scanned -= (nr_pages - 1);
+					nr_pages = 1;
+				}
+				if (!folio_ref_freeze(folio, 1))
+					goto keep_locked;
+				folio_unlock(folio);
+				goto free_it;
+			}
 			ret = folio_alloc_swap(folio);
 			if (ret) {
 				int __maybe_unused order = folio_order(folio);
@@ -1624,6 +1647,7 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			 * flag for the folio solves the problem.
 			 */
 			folio_mark_dirty(folio);
+			new_swap = true;
 		}
 
 		/*
@@ -1677,6 +1701,17 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			}
 		}
 
+		/*
+		 * If the folio got swap above but is an orphan now, its last
+		 * mapping went away in the meantime, before try_to_unmap() or
+		 * while it ran. No swap count will drop for it, and the
+		 * unmapping task's free_swap_cache() found it either not yet
+		 * in the swap cache or locked by us; it may have queued it.
+		 * Free the slots and keep the folio, as above.
+		 */
+		if (new_swap && folio_free_orphan_swap(folio))
+			goto keep_locked;
+
 		/*
 		 * Folio is unmapped now so it cannot be newly pinned anymore.
 		 * No point in trying to reclaim folio if it is pinned.
-- 
2.53.1-Meta


