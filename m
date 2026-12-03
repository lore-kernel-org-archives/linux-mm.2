Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1990606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=envci4No
Received: by kanga.kvack.org (Postfix)
	id F1D786B05C6; Thu,  3 Dec 2026 06:40:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECC9A6B05C7; Thu,  3 Dec 2026 06:40:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBB616B05C8; Thu,  3 Dec 2026 06:40:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AC0266B05C6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:40:06 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BD3D31C3DB2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:05 +0000 (UTC)
X-FDA: 85502477970.04.DADBE8F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id ED95A4000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=envci4No;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298004;
	b=QiSGhdVtk+T6WexdP4Ygw21s+ptloiubPGtv1PTn/d1AgsMUr/U2urNhv8pEbFFPq5hRxi
	zqDFbTnWfxZww8ce9oaKyo5JE0NZqdIzIyWw7FLvatzZNLqwEjjU9D1IebRyWnDp+b547Y
	NnYLXUDjll/VRysxnLbZxRDfKPXgQ4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bw+y7ZSvyox2jzHgS/6Lzrc5eZPyOaphgJ6T6xGeKxI=;
	b=qKYFWGiViGiadkki4WIYMeIX+9wRU4pWhNSDs8a4ylvHagkeNyqsfJcEisCMVYqdaewHaL
	OMegoqEh4I6aSYKK361fD34w8HMqf43+hMsL6W/9536tHXxJgNK6GrWsWZNLBl61tzEnR9
	Pl3w9JeXEpf5uJ94wXOeoDCKzyTeRUs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=envci4No;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EDB96125C;
	Thu,  3 Dec 2026 11:40:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124B31F00893;
	Thu,  3 Dec 2026 11:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298003;
	bh=bw+y7ZSvyox2jzHgS/6Lzrc5eZPyOaphgJ6T6xGeKxI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=envci4NohS4bEq0wM0Pitt1ONhivTuS+Vnbo9KLBHBSkEW5X2dl6ipXh6h11Zpim/
	 QSylo6D18uvimFYduuQqFpwaFKUbLLGwoe8MGQRY3184RdQZFELHOfw0lkQyA1ku43
	 fN+K72gZrxWJ7R3jxG6LiUDRXQVAsnCWChTddEBoCgGC/TPrdTDL7JYD9b1Z3fxPG0
	 qe8wD/GRYQEo4h1l665ij6TaEUb6znTALh06NQjUXH3JDbBfWur1n4zj9aIdY6N+9A
	 R5SYrExiKCfqDbbxGDlUvyvP8U5Sx/fs4Wu4LjvOULlu2m/iUrUUWAXsI6tmpZxXPo
	 sNdhwwjdAh6AQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:32 +0100
Subject: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes on
 free
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4794; i=david@kernel.org;
 h=from:subject:message-id; bh=3By+Dsdm8BrJOwdUuKf+LaNuecrVwUNv0VObea66Ot4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6oYlHfZXE3Z916BW+lv3v0rhwze7jixPjnk43GTs
 5Eie/kzO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE9gQLk4BmIjjMkaGK5XS3fsS5/BYpZ3c
 KPT7p/Bq4UWlM9zt33UeELOs+OPoyPDPWEvWrePBbMFr2/pYFOf6HNCQf/5tXvu2xvkvlR7kafk
 yAgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: ED95A4000B
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: ie9bg18jpahn3jxgwso1k5msqym581sc
X-HE-Tag: 1796298003-480371
X-HE-Meta: U2FsdGVkX18E2AZNXaeP5HywUKzVdd5QM0XOOAX1N44RQRAAAOaWGiJFA144eKXGMF6ipIczftGQ/O3Xob9+fjKsJONeyoduD3rlxxFJyo37oPuyNWWPeKpoN+zdwIeHWO5sXJmYirDvwVhYi/RlYplbAOvI77FNdmsD+Pji0fQw1Z6p/YrS80S+lex2W1j03kqiRsvTQLr1Ao/FAPeOhjttIOl9Zf/RiOj+sC5dryzRKjmIPTQMsDK6ArQrETPZjbZ+M1eNkOkgpW4XhdRR4y50+jKCkpI2o/jPwx1/e4PhtaXHRJ4Bf+FCpeDnFHE3bVLCTiPn+Oq3IIyz9uFD+ajtykiOYqS/pg+oqGkdLlXVTOaQh2tWi/DxoBSPTW5Mcke5SnV/4nN2N2IzK/cqchCGLbv3I7mKaODr7wMuANOgTtPVNJB7r3UEcRYJ55n0K4+OohJ98tSEJsszhz+cNf4Ugk9NCchu002h+GcVoIzDdvXVMEtMpU3/wtQG7Mc0o6nPYAuERVs0A5H+1hJfSdKEg6tq/r1Zucg8jW+7dopJwMMIvcQqTl58S966860J+Io1QGo3oqelAjxCAPcdzy/4PtZdsXPBWZ1d+Q/bjaEy178hjuE71N1MxJSD/Mr8YZApGIsqSC19uF38D+1AJmIQNyKb246HsDELBdD7HUHRjzy5OX5o9JByD2+s9sXLjOp/VJxSxYZrioMVnuwFEDMAWMHrjfJg5WxK4IzIr5Bhkb7EUp/L6qvz1CPE6mP1LTlWQyIdp/ZdlbNzUTuxqHMIDfE8BwKzMuhN3Or3NtMCOrN0yf9K3/DZM3awmKMEbeIJNGjjA27008YaV86X7+NAUraHDWI9WVzX9HhVnUWug5BBRSmwiu9reoPD7J+Z8G2iygc4hvcGHG5UAwDTlPHr9lmjU01wLO1mObJ6E43oUbKNxU+nQcPmnmosFIf2NTvCABVOY0IQyQphYHF
 L7lspDrZ
 c/kOQkSOtG0gd1a90BjtASYq1JGEdVD0tddwKwn41RNXqEKtBM96aq2mwv9EBhIwhO0Z4mpmwwEBsHH6sQ5GAcXUmbITUfsNmlIEqTD7EpP3OmdtHJJQUHKuGveGMTAKNhbtcqcvCJ3HYV8J65zM9GJ7XxTFganx/P2Wa7OKKcP7wJYDSlMdJxIT3jvJeKdY1BtWj4xNo3D9r0iZmWOQcHCmBa/FU2Gn99bt9fHhPM4WoHMvGGCZmBnq0/rlWgedezjVWFZBrbAr3uMWgPRoPBwjx4+ujj3Oj/ZbOibQuSWqQ50Z0WYE2nWh3KJnuzrEpKUxvuoAQULnETCpmFVUPaYWXpCQdSHZ9yNncypoURa9BTdGYCM/xu279/Hq6HO3CdKNnI0sZEEGyFHVvx2ZgbXSXos1hW6/N3PWPULH3GUSPWcgp7WtaIOlgJ+5XC48fpDgIS1y0oouJYiLKcbDKNPHDGd/dXWttIXMdhK80IOVeEL2n6804oA8qoheFXXgYItp+pOCFl0rARvqZ2Pj12ZYwavbHtRZ/3OSm3YpBT2/TXqj6W45CWuq2VZJcJrf1mMiWqDlR00Mc2fE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Surplus hugetlb folios are accounted per node, but reservations are
global. When free_huge_folio() frees a hugetlb folio whose node doesn't
have any surplus folios, we currently keep it as a free hugetlb folio.

However, we might then have surplus folios on other nodes that are no
longer required for the global reservations.

This can be reproduced with two NUMA nodes, nr_hugepages=1 on node 0 and
nr_overcommit_hugepages=1:

 (1) Allocate the single hugetlb folio on node 0 from the pool.
 (2) With MPOL_BIND to node 1, mmap(MAP_SHARED) a hugetlb memfd that
     needs a single folio. This will reserve + allocate a surplus folio
     on node 1.
 (3) Free the folio from (1).
 (4) With MPOL_BIND to node 0, fault in the folio of the memfd, which
     consumes the reservation and allocates node 0's free folio, and
     immediately punch a hole, freeing the folio without restoring the
     reservation. Node 0 has no surplus folios, so the folio is kept.

The pool ends up with a free surplus folio on node 1 that nobody
reserved:

  HugePages_Total:       2
  HugePages_Free:        2
  HugePages_Rsvd:        0
  HugePages_Surp:        1

Let's fix it by freeing a surplus folio of another node when
free_huge_folio() keeps a folio whose node has no surplus folios, using
the same rule as for the folio's own node: the free folios cover all
reservations without it.

With this fix, the surplus folio is already freed in (3), as the two
free folios then exceed the single reservation, and we correctly end up
with a single free folio on node 0 and no surplus folios.

Note that the freed surplus folio might have been required by a task
that was bound to that node. But we don't care about that: reservations
are inherently not NUMA aware, and anybody who needs guarantees on
specific nodes has to preallocate, like QEMU does, for example.

This has low urgency.

Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 662cb87fe740a..5984377160d37 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -142,6 +142,8 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
 				unsigned long end, struct folio *folio,
 				zap_flags_t zap_flags);
 static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
+static struct folio *remove_pool_hugetlb_folio(struct hstate *h,
+		nodemask_t *nodes_allowed, bool acct_surplus);
 
 static inline bool subpool_is_free(struct hugepage_subpool *spool)
 {
@@ -1767,6 +1769,7 @@ void free_huge_folio(struct folio *folio)
 	struct hstate *h = folio_hstate(folio);
 	int nid = folio_nid(folio);
 	struct hugepage_subpool *spool = hugetlb_folio_subpool(folio);
+	struct folio *surplus_folio = NULL;
 	bool restore_reserve;
 	unsigned long flags;
 
@@ -1815,19 +1818,35 @@ void free_huge_folio(struct folio *folio)
 		folio_clear_hugetlb_temporary(folio);
 		spin_unlock_irqrestore(&hugetlb_lock, flags);
 		update_and_free_hugetlb_folio(h, folio, true);
+		return;
 	} else if (h->surplus_huge_pages_node[nid] &&
 		   h->free_huge_pages >= h->resv_huge_pages) {
 		/* Free this surplus folio that is not required globally. */
 		remove_hugetlb_folio(h, folio, true);
 		spin_unlock_irqrestore(&hugetlb_lock, flags);
 		update_and_free_hugetlb_folio(h, folio, true);
-	} else {
-		mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
-				    -(long)pages_per_huge_page(h));
-		arch_clear_hugetlb_flags(folio);
-		enqueue_hugetlb_folio(h, folio);
-		spin_unlock_irqrestore(&hugetlb_lock, flags);
+		return;
 	}
+
+	mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
+			    -(long)pages_per_huge_page(h));
+	arch_clear_hugetlb_flags(folio);
+	enqueue_hugetlb_folio(h, folio);
+
+	/*
+	 * This is not a surplus folio on this node, but we might have surplus
+	 * folios on other nodes that are no longer required, as reservations
+	 * are global and surplus folios are per node. So free another folio
+	 * instead.
+	 */
+	if (h->surplus_huge_pages &&
+	    h->free_huge_pages > h->resv_huge_pages)
+		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
+							  /* acct_surplus= */ true);
+	spin_unlock_irqrestore(&hugetlb_lock, flags);
+	/* We might be in atomic context, but freeing might need vmemmap pages. */
+	if (surplus_folio)
+		update_and_free_hugetlb_folio(h, surplus_folio, true);
 }
 
 /*

-- 
2.56.1


