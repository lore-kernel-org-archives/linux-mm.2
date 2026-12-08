Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB8E3606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd9ievCY
Received: by kanga.kvack.org (Postfix)
	id E4ADF6B0604; Tue,  8 Dec 2026 09:52:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E23326B0605; Tue,  8 Dec 2026 09:52:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D37C76B0606; Tue,  8 Dec 2026 09:52:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CE556B0604
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:52:41 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EA0F4A8ACF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:52:40 +0000 (UTC)
X-FDA: 85521107280.25.3067342
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 30C1D1A001B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:52:39 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vd9ievCY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741559;
	b=EMB4pLjkbrJ+d3yrBSRiYF6gVKCV57qH/+ymt8xroTzwQ7Rp+bi+0YIwl+vygJpn+SXSST
	oApgqEafPrz86BxG50askEtp4jU4mHpcF9itTd3pG3a1c6sAXqAzktDaqQmy4S+8k+oY3X
	9NYBE2hCDgC0a+J0/KXivKxTKhv9op0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j5FeBXuBKq3VIwazF8wHr50WVvZ6z3NYk2hR259py8U=;
	b=P2swa80BvcrJtyofslRfaqV3W1d8MXEwfx7LBbpqvUiCpeDYmEVndArhnruFdtkbdGNFRF
	et5s3p/kIf95ylGxA9wKTzE2G7uSqOv3AIXASgI/lCfNdqFPNBOpufUyXgQjO8fTaqzcbZ
	pQvvacozoHmUyIWv+GxfQnlrBSGKJs4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vd9ievCY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8C1361D88;
	Tue,  8 Dec 2026 14:52:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4921C1F0092B;
	Tue,  8 Dec 2026 14:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741558;
	bh=j5FeBXuBKq3VIwazF8wHr50WVvZ6z3NYk2hR259py8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vd9ievCY8tQTnamTy3anMVe+Rn6MtckCgwffiZgpBYrpxi82MO/MzYux3Mxz+5fVU
	 oJhZ/P+HU2DSOn8t3ZI0wrJJ9ywEP07VX7kjskkE7ox8AflIAuq4NOBq/6gaR9NZGs
	 FpfIA1Ghfnegk0sQolXYbomCjHL7xuv0yT9x4uYksZDduwIhYGiP2Dc3Vog4VtstS7
	 QbZhcl7qJ4dAEiz1pfjZFjkFdsZWQvquE6a0F0uTMmpdQXpCwjWvS9/38aoneD7Y4F
	 BwB5iDqZIocn39ncefotCZb4xwubKHIw1aK/KHcDfINxY18ezcW1lj/J54Q/XnIfRw
	 7XoeGM8m2RaVg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:01 +0100
Subject: [PATCH v3 09/33] mm/hugetlb: free surplus folios of other nodes on
 free
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-9-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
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
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5407; i=david@kernel.org;
 h=from:subject:message-id; bh=nsDW+gLhzOgzqccyjcgfo8SPMRr6fG2BhgtQAizPKj8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMX9tWyK1i7iWXnI66yTsOXTyklVhUxrPmoH7b6cu
 ZQ7d/HzjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACbyI5/hn9VaAYGAwhm7490u
 XvZ3eLswZheL0q1Jf67P7yu/MWFDw3SG/+4xL+3CDDVfJX6ZU9P0b2W0YWzbNB+tUruLtvbyJq4
 rOQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: s67qx9rr8odp8ychqyg5c3fxgacdtcpd
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 30C1D1A001B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796741559-315323
X-HE-Meta: U2FsdGVkX1/LM/VG3tRTPRwhfskgvo48ii/aw94LmyLuF1q3aMC4Pg4+4C6VbVcUXK15ganrR9A9II4JN/nXpH6TyhKXIW5WKVpkczoNVgRDawxmo/bnT5l70rIccWwWHfOZLl9Knu0GEguTmuk6ZskdaNUBM+iE510ShKWmj7Xs5V4c+3j5jlBm8+Drpc4ef3lEMo2gZGOTs0AG/4AIHAL7XOk6wfzEIEYzofAT7ClEu3ZeAUl6Fy83/2ui9wLV8r79VfU+Rk5RY78RjWnB+XL+XlI7sVwv7prnCbKrtkcusqoToP5QObRgBymiOlTAEogI8WS6oaKq0b+LkFT7EGi4BM8Kexs8U5+qWnRdcBrD3JNpCkbTpIXYpTLHtF/WxFew7sWwD9Xt6ec1C8LQZroFfXeMCGWSWBEGZU6P9oltM17wYablsNdxbhoSFQA2hlB8YOcnNEarjDOwncgR4XAbbiofhZgtsoRIcrSxn7CwzQekadNqOVKervvgmBiyw08V/xl2qDCAB8CTSjtNInEeC5nGR0MEimSnS9/FrVv8i8BUuk9/iK0qB6N0ch//6SuM6p/PcCL/w+LszVZSvXKaECKVhrdATITBYYnrypWStCa3dB64zYpa/MbdtrmKPNLSRc8WOFht2QE9clQHkXLhbt/4PrUOt9agcHJqVmUlDod6aODZ3rtQBpqmKmloXM6ZfekwjjBu98kjXGZX+7jdXV43gmIoEIVlJ12H999NYigDQ+swH6/Hl+E4nmGYIcvC9zOekXQYfvh8boTVsoGuu4Z4gBp5coYoqfC0F1eQUr0uehDiO2t/09e+iMrPJSkK2zZudHZ30kUEmOBpALKiLVjLVeYKambNKch22PVr6/PVPQWftvfQZJtuPTUiT3W9yGOlEtEIPAZ2m5TImwxBInGVx6zoqJCoh1J3cFfoLrs6r+vZz27wlGII9HXhLoTJS7F8T2gBtHrpJHh
 +zpO5i0T
 B5NRgOD+n4pdZdYi3fDr+27/ZnYP4zm5KtVmah/j8LllXk5dbCNa3k4mZfcMUpym7DfCKcZIjmE3ajw7oYwzB8S8hRjg0dTW0oWLc35nOvgfhJnBBwt9dAPYu30lLiKO4xNHkfHCt60Qf495U2ym6MVH97KkWL2OHJluhyheyr8n+BCtR4TWXSkkbfuIPNYN9KXRzxk8kCKms05PKd8Dco5b+FCGItuuse8/ZjZ5B9KmshW3oypj5+rVJ63ieHdcjhWNJSxc36G5ZMO9N+zS2DH6DTHDkE8zY0pClsHweGvOGrvXw7wmPYFhw8qYP7dxoCx5CsLor5jrQdMroosreS2R2C/VtxcSVpk0m7+qehIj5IzwGEooMs+aIpuIYLmHU4p4XmSQw9esTozNb6OwvpqS5NsBWR65kWEgfroPxi3L5PdnDgyTK1djMv407CBM9gAO/9KAm/tBr7E+0sePY/X1b/9GvQEU4avKYsiTqgkzLvyEXQdwzsoA/viyC1dbzqf04KSyCZm/qQZEyevtPCXS5l5dXx/OQuQpaLH4csbndMd7BVybDz3AxW1PJAsThxY6H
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

We don't free a surplus folio of another node if nobody can allocate the
folio we keep, because it is hwpoisoned or in an isolated pageblock: we
would replace a usable free folio by an unusable one. Memory failure
handling and memory offlining could then no longer dissolve it.

This has low urgency.

Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 662cb87fe740a..3a6b1af3f5c75 100644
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
 
@@ -1815,19 +1818,40 @@ void free_huge_folio(struct folio *folio)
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
+	 *
+	 * Don't do that if this folio cannot be allocated, because it is
+	 * hwpoisoned or in an isolated pageblock: we would replace a usable
+	 * free folio by an unusable one.
+	 */
+	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
+	    !is_migrate_isolate_page(&folio->page) &&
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


