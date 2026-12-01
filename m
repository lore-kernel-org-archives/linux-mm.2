Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAD96606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:59:52 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0C2DD6B05E0; Tue,  1 Dec 2026 12:59:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 074726B067D; Tue,  1 Dec 2026 12:59:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECBA06B067E; Tue,  1 Dec 2026 12:59:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8A1FE6B05E0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:59:51 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 18FD7C0FCB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:59:51 +0000 (UTC)
X-FDA: 85496177382.30.9C5BCFD
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	by imf15.hostedemail.com (Postfix) with ESMTP id 19B9FA0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:59:48 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=ghiti.fr;
	spf=pass (imf15.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.195 as permitted sender) smtp.mailfrom=alex@ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796147989;
	b=eq/qmxN/OuTvKiE/zicQjGmppHjJSz+jkAeV9rz/gK6IkaVkDjsETpOVhxXkfhx11UqP+T
	+HDnjiukGvI3c0TjoPv68uLkDl+zR+BdvTpzyKm0/axXuE8QrxJ0ePlspn3FmWTOrlQJCs
	hSgrtURFOT87y28EYUzQJLlTT0Jp1LI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796147989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=miuvilEWhQFqGG0K6ab05qAtKmlxS5SgxPERcr2K7mE=;
	b=lKtuNMREzMOv/87bqoEb4y+9wbX4ksCY/XDy01umiVUCM7ge3lSCw/P3AFDbyW20zy12om
	DxodTlN9EbWhyi9vg98c1YX+Cs1RSgfrURzms5ei/UsnYyoQwWTeY8derA4+vhN9a5bImo
	lVJUawGcPvsWjcNLSsgzs0tkt7aMg8w=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=ghiti.fr;
	spf=pass (imf15.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.195 as permitted sender) smtp.mailfrom=alex@ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 1DC7521FE3;
	Tue,  1 Dec 2026 17:59:39 +0000 (UTC)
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
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [PATCH v5 2/3] mm: workingset: add workingset_refault_lru_managed()
Date: Tue,  1 Dec 2026 18:57:22 +0100
Message-ID: <20261201175729.790028-3-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
References: <20261201175729.790028-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFq0QCTm0XbCP7Wm0RhE0WG5lRQl+XR2Yvs0G4m7bz7RXufRfpx5pNvculpEWfNi+mo/mZP3I+e096lH2hoHFugjGL7H1zK4cXDct6+r1cf4uMIdSXy57elL+T5XVLvdmyARGKaUjW3KY3XApfbNUgR3M4hZXSLxXWYC8iRMqX4/vlBbqART8pj0Cm5ymJ8ta0lsmObr5gWc800j9MNYMwNWxs8UFrGiQ9UzP6H/UoUC69lWM0rCJvo75OB7sWaVfnkDzmskWTPhxAMzZGNq6nyfaavfC487OR1pRF0XH0+/2CVqIyjeOzYxIA+S/5I59gL35/TSB15ZlNDfYomkaZopFUEgBRmy5KdtH6yfYMdx1/eoCPPxOwFoR/cCQ934ZXWofBd4iJI/jupSyVZgXcgAD0howJqv7lljVjAFq3auVVrd598YmdVFH3kRAO8zj9y9kY4B0wHuFR0cNGuuPo3r4NDNw6o17ejE25bn+Cn2r6nki/G/i0Iv82Cl9pcxTYPOdYTr9e+M3iFNNOygcOkrvOlAwZGVyoMr+Rv6oR2t3jnbVrfVZg7vy7xrEmiyaXbRXLDpkmzT5xOXZegPXgEi3ZYDVVJj3/4ZvhCxhQID+T88Hs7h5kKfqwECbb5mScilPZ4LF7v0lg37Z6c7M6EHpESJYQXA5YwBDMlYq2I3A
X-GND-State: clean
X-Stat-Signature: fotohun7oyopoizq776xjk8byknj6cwz
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 19B9FA0012
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796147988-550619
X-HE-Meta: U2FsdGVkX198o5geENK85xeQv9WmXeaq+N4NQ8g0n7Dde0RdomnOY6fQv2hN5GenxEVbdQTVbkGPpmgeBPLdObTr0rfFdL9qOHX88q8qeqihp8gMie9VK/0LI2RWZTx3Q5ngp1KmmFDAxYC+Klh1U+pQ4RNZ1ASdO29mvtb3+zjAeeZvKAAxWGk1T353t4hPko5hHMrSN5KBAh2yJA+K6P9C8lJpBd6ZM3Kd/+S9iPxCTuNWSpD1ufiiOhkn1Q39Z6XdPugQ0qMj1fW3NcMOuOqOY4DdwtG+Yz/zQP1u1WyALQ+nCaNluumHcrIqGsoCSoPJ7bJ/odRxIsGVDlpqKkrTGIKvWBZZ7XPLpSae/Ro9jYVWcmPTHcqZU63ymtYZ/pwH3tDPEdIY3n2YU8WBpvFBd9xEetc/r/bSO5jO9P8WcYIOoXNKHJuhgljKnlulBDzyOkDCh0e+XNuMJ90GUpq7PEgS7X1Y7Bulc2EGQL74ScJu5Zr9HrCGYuTXwSVWD22NJUDrKnI5BCbDNAxBdN0zxuorNg/5tOBj816XcKSxp4Oz4GYTWU2x8KmorTP3D1fC/w6Wr49m0r8PyJxqrEJsQ/llXH6W2DzrDRtOUimY9Tmvx4Er4XC1d+UGmDLK8k4hwNJOGanreMxHMfXoVKCi2FyLLjICsCYxe19pHCTpn49jYwAvuLZ7F4Qw1KYfIEHluX2iFHFY04iVI9/mZc2Skod4bcuccClURZii89IrMW49/2xTSXH3KeX+MH8mWLB/01PVUNup8ge0cKKiVTw6QeoZuk4vhcPGahgygfdd/qnKZ1dtj/eb0w2BfZTIrZiYAv0JU+1vZQQfzkZXeLlprVc2Pj+HipZ4AToTvyxYnUVtx20QtGv8sG0Bbx1hzahVlgN1wLqMOtPO2pxXhADuflvXv1EA3EYC1wxK1YlZUecex5K1aVSibZek6Vr/O0iBBUPuWKhJ0Dn/WcB
 B6NBB9QN
 VJQHx2wMRmV1hmUw4Kgmp9ucAr16GDMLqZGRdl/ACbzL8zvis+lTYBiiWNifz6Dpphzk6mqyhtyuMSF2oKfjKORQoMVVQZI4x68LO4JbEnA08jVkSy6YO8Chv43AowjF2H70+aFiRf/ieDKajkO7ieZ+M7V85D2eKmoa7xSHQkn6ssyzj1gWUlzZQ4oAt06nuVMRKVkeUn3M0QyZJMljWcBpxRJRSqGE5I11Sps7Y/NvX5VY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

workingset_refault() evaluates the refault of a folio that is not on the
LRU yet. On the classic LRU, it activates it by setting PG_active, which
the folio_add_lru() that follows honours. With MGLRU, lru_gen_refault()
only marks a workingset folio, and relies on folio_add_lru() being called
in the fault to activate it.

Neither works for a folio that is already on the LRU, such as a zswap
writeback buffer that its writeback completion put back on the LRU before
a swap-in found it: setting PG_active would leave the flag disagreeing
with the list the folio is on, and no folio_add_lru() follows.

Add workingset_refault_lru_managed() for such a folio. It activates the
folio with folio_activate() instead, which moves it to the active list,
or to the youngest generation with MGLRU, under the same conditions as
workingset_refault() and folio_add_lru(). folio_activate() cannot move a
folio still in a per-CPU LRU batch, where a buffer put back by its
writeback completion nearly always is when the swap-in finds it, so the
completion now drains its batch after putting a buffer back.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/internal.h   |  1 +
 mm/swap_state.c |  7 ++++++
 mm/workingset.c | 64 ++++++++++++++++++++++++++++++++++++++++---------
 3 files changed, 61 insertions(+), 11 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 334f6ae0bdb5..9858f0118a16 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -35,6 +35,7 @@ void workingset_age_nonresident(struct lruvec *lruvec, unsigned long nr_pages);
 void *workingset_eviction(struct folio *folio,
 			  struct mem_cgroup *target_memcg);
 void workingset_refault(struct folio *folio, void *shadow);
+void workingset_refault_lru_managed(struct folio *folio, void *shadow);
 void workingset_activation(struct folio *folio);
 
 /* mm/folio.c */
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 32d24df42700..897e3b503487 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -604,6 +604,13 @@ void swap_writeback_dropbehind_folio(struct folio *folio)
 		/* Raced: the folio is now owned by the swapin; put it back. */
 		folio_clear_dropbehind(folio);
 		folio_add_lru(folio);
+		/*
+		 * The extra reference is usually a swapin waiting for the folio
+		 * lock, which then activates the folio if its refault is
+		 * recent. It can only move a folio on the LRU, not one still
+		 * in this CPU's batch: drain it.
+		 */
+		lru_add_drain();
 	}
 
 	mem_cgroup_put(memcg);
diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91cdca5..2d3dcefe9805 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -536,16 +536,8 @@ bool workingset_test_recent(void *shadow, bool file, bool *workingset,
 	return refault_distance <= workingset_size;
 }
 
-/**
- * workingset_refault - Evaluate the refault of a previously evicted folio.
- * @folio: The freshly allocated replacement folio.
- * @shadow: Shadow entry of the evicted folio.
- *
- * Calculates and evaluates the refault distance of the previously
- * evicted folio in the context of the node and the memcg whose memory
- * pressure caused the eviction.
- */
-void workingset_refault(struct folio *folio, void *shadow)
+static void __workingset_refault(struct folio *folio, void *shadow,
+				 bool lru_managed)
 {
 	bool file = folio_is_file_lru(folio);
 	struct mem_cgroup *memcg;
@@ -557,6 +549,14 @@ void workingset_refault(struct folio *folio, void *shadow)
 
 	if (lru_gen_enabled()) {
 		lru_gen_refault(folio, shadow);
+		/*
+		 * folio_add_lru() activates a workingset folio added in the
+		 * fault: one already added has to be moved instead.
+		 */
+		if (lru_managed && lru_gen_in_fault() &&
+		    !(current->flags & PF_MEMALLOC) &&
+		    folio_test_workingset(folio))
+			folio_activate(folio);
 		return;
 	}
 
@@ -577,7 +577,14 @@ void workingset_refault(struct folio *folio, void *shadow)
 	if (!workingset_test_recent(shadow, file, &workingset, true))
 		goto out;
 
-	folio_set_active(folio);
+	/*
+	 * Setting PG_active on a folio already on the LRU would leave the flag
+	 * disagreeing with the list it is on: move it instead.
+	 */
+	if (lru_managed)
+		folio_activate(folio);
+	else
+		folio_set_active(folio);
 	workingset_age_nonresident(lruvec, nr);
 	mod_lruvec_state(lruvec, WORKINGSET_ACTIVATE_BASE + file, nr);
 
@@ -590,6 +597,41 @@ void workingset_refault(struct folio *folio, void *shadow)
 	mem_cgroup_put(memcg);
 }
 
+/**
+ * workingset_refault - Evaluate the refault of a previously evicted folio.
+ * @folio: The freshly allocated replacement folio.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Calculates and evaluates the refault distance of the previously
+ * evicted folio in the context of the node and the memcg whose memory
+ * pressure caused the eviction.
+ *
+ * Context: @folio must be locked and not on the LRU yet, the caller adds
+ * it with folio_add_lru() afterwards.
+ */
+void workingset_refault(struct folio *folio, void *shadow)
+{
+	__workingset_refault(folio, shadow, false);
+}
+
+/**
+ * workingset_refault_lru_managed - Evaluate the refault of a previously
+ * evicted folio that is already on the LRU.
+ * @folio: The folio the eviction is refaulted into.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Like workingset_refault(), but for a folio the caller has already added
+ * to the LRU, which has to be activated by moving it, to the active list or
+ * to the youngest MGLRU generation, rather than by setting PG_active.
+ *
+ * Context: @folio must be locked and on the LRU: folio_activate() cannot
+ * move a folio still in a per-CPU LRU batch.
+ */
+void workingset_refault_lru_managed(struct folio *folio, void *shadow)
+{
+	__workingset_refault(folio, shadow, true);
+}
+
 /**
  * workingset_activation - note a page activation
  * @folio: Folio that is being activated.
-- 
2.53.1-Meta


