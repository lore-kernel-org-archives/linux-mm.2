Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04F60606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhfnDTyG
Received: by kanga.kvack.org (Postfix)
	id 1C1CF6B05DE; Sun, 29 Nov 2026 05:16:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172B16B05DF; Sun, 29 Nov 2026 05:16:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 013726B05E0; Sun, 29 Nov 2026 05:16:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CAB906B05DE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:16:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6C0541C4095
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:05 +0000 (UTC)
X-FDA: 85487751090.06.3DF5185
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9B89740006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BhfnDTyG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947363;
	b=gRbFjZFZkMfUVS9BBvyyDk1Q5392wun3W+1/Ki2gMYmF6IrlYcS4ng70sfC2vwTwu8IzyS
	yRjc8Gl4VR1qUdyZWUv3gW3Q0hp1fNkD2j7wcB5MmpWLymMjqH1tcUO1dPZnJi0l9FXNFa
	4mZsD37X7nA1ONth9oKruoe/9JwqjF0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947363;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/eg8mNw56N1hj+G1sIrGq8Cfns6XWk5OsAThZMtj++0=;
	b=5/8o7lmq6sd7KDuggMKT5cKVZHoI2mW4G3ibMEZlCkqqFP28BJGdxqx4BjUnmZ0qHuT1IX
	fdJQHKzu5BWUjWdXgSM6oys1FZa9feS9h4feFNZijnk+OJoJGoBq4X+trk7UbQX0EHa/gs
	imyAhVGfd2yV9cTO9i6f1DzizeuCp7k=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BhfnDTyG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE6C1440C4;
	Sun, 29 Nov 2026 10:16:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AAA1F00897;
	Sun, 29 Nov 2026 10:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947362;
	bh=/eg8mNw56N1hj+G1sIrGq8Cfns6XWk5OsAThZMtj++0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BhfnDTyGkAoW8vwEj4DhZDt80QKS+mzKgj6fXLHw+0SI6iUdYPbGcawhkPVAdnDaq
	 gZUi/jjMw4GaosjmwNSKxEShkdez3of3OVRLdnIRRbxzM0//rFFNmKSDImXIwjCZjg
	 s0g9HkURgBvr8yboZrR8J8NA7+49E1/pV3qUntPn/XA9TbpkgIunLNOmPS3oouu4UI
	 4kC4ceD+gn0XLdc8YjNExd9jpd41lpzL7fMTuaLlGrQ2Dn1x6dJmRm9AKkh7SwxZZQ
	 V6h1F9EoaNBpcECUv5kwK0jpoI+sQhKtxGLCLz74ad4gXtdE2MzHYd6u3O3X0knbHP
	 YELeWOhEdMmFg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:07:00 +0100
Subject: [PATCH 29/32] mm/ksm: use a migration counter to detect KSM folio
 migration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10339; i=david@kernel.org;
 h=from:subject:message-id; bh=HLsXX6Bh6MBDX9xEn63MUd5Gn0Meo68w9b3xc71QM+s=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+qtV/sp8MTAxP/b1tgWc24f3i111h0aLyKWvLzMv
 /W93xSvjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACaySpaR4eWNlRbn56hODVM5
 L+Gf7OTy3a37ot6GF7y3mApcHy5XimVkWMx4q53r9Iy1yT9PHFutuTh/7//wD1Oe2V9+eueq2eZ
 Of34A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 9B89740006
X-Stat-Signature: 4pftik7q15u1xp7ky3igjmwt1a7gnp8r
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795947363-154937
X-HE-Meta: U2FsdGVkX18vjg3mnyz/3aqehvuCwxyobmifFMzHao8xW8u9WCsXgzTtAb+9/5GCjqxre8Ghb+/Trml8WPVpUtjy4RYUU9uYc97t9HsdFi8+qmbXStwz3vbHC7B8Bc0UqZK1+qSgf6Xqa0coMJR+/Y8Re54Y5uepjcMQjhru1tO7q2PToOBd9+np6x70bnFKBUTQxr3qr78oMljiYTNwQee07R6B4ypJg87TP+bOHwpNeEafoWow1sZ1Vfk91v+7s4CWUWSCHAwTpGbphh/rX8BVV2mmXXs+JYaDpWsfwZWKoUiklfdUkmFZxeVJdX2m8Jg7vaLRHDHeWFXpDJCjd8DSauO9i/c4Slo6TQaFIclj7I9RMLAvZ69Ms5hvOa1s34x0cS5Dl1zzgwy9bMcuU4kkFMu5Z6CXdDbqgDhY+Lg5DFnSmA/vR6coSOPEWjoW62yp2KDqgBbjqAhbGUUGWkICCLlUdqYGvzYqwE+Y2okEuZvehFCjhI8QEmvNIxT44+lS9ugsTBfuVYIJYsvPCNX1Zk6g6G4vMhubPyG4Vt0kSkcPDyejl0ONGtnytm5c1xwT3INa+GDla1mHKd/Msel7kjDxxk2jX13NOm0Aqv5H8R+tEzpdnhZoLEoOOCdIqCXNDGpnzttctycfbyKeJHSdZO0zcpKZWtArkET4eVNaMrlel+RK7gBjbF31hA8pniWb+zlH3D0OgxtOgcs38/NFCnctt24WrmiEcMrPAjRC5tm0Iy452PJLDkPctwv0kQDmB1O2sOwYOIRMcvLH6vlarMs4o5lxHNZAT0y/xvHIkgM2hhpjo3PU2eE6RkvKN+B1UZM/9QVaYWbFWtHXNcAxeYmvtdAgSuZJH3LxHQLL68wGbR4vaZYB3zoxA6B+O4HGuqe0ppMY8OGW4drh2rWNLZusk+V6AvFhEuHk+W56SGIuvoqFbSQC81bItbpioLPRR//Y/zu170sPLYL
 bZ9gcsk5
 JLj5O6E/eqOnJPXj2+YmmeyIrE0vIhWvguMwgq4fGSYk8tpf9JdKlhre6jg9ewTMvLudCYzAv3N7m/E7iffOhbhPLFxKfBcl7AXO0fqDrQ2qe3if12pID0O+MP3kNdFv+1FOipsOveiB+MUaGJx1IeB6fciU//FNhsGIP5SavtofbjBVBcAMCzxh7edHpcWYOxxZrHI7ba4UD3Zfuzzr2zuQ0HvRyG9oUiObw8D0dypdsTWjm5MlvCQHe1u5mgklP9+VH1bB5BCT1p2daZ8EOcWQvaOGDC0sLWViFgrrKV0SBZDqroZyaMCZQIIQfb2uZTlLPqHDLqHrAEi0l7aSBbGTJeugIcYe1TC4lNEXIvIQu7QIfjWl+gmwCXrPl9ZDG3ENW4aUA/yZSHkbb4qz/fyd1C4hVFKt5eUmPWNWGrMxkHpjesLH/6063WxlGsAi81bOtsAjh9QzUj5hF2ihvqYXIHuJtJx5AOc42t8L/kLR+EMzLFhak7f1+Uf+cUZVGlOxPtbiF1amNmZlTSM1dK1QjOeKS5yur0ezLSMzr6ODAd9A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ksm_get_folio() holds no reference on the folio referenced by
stable_node->kpfn. If the folio at stable_node->kpfn is no longer our KSM
folio, it was either freed or migrated. When freed, we can drop the
stable node; when migrated, we have to look again for the migrated
folio.

However, a second migration might have migrated the KSM folio back to
the very same page in the meantime: stable_node->kpfn would be
effectively unchanged and the KSM folio is still alive.

Consequently, we might remove the stable node of a KSM folio that is
still mapped, resulting in a use-after-free of the stable node, for
example, in rmap_walk_ksm().

Let's fix it by storing a migration counter in the upper bits of
stable_node->kpfn, incremented on each migration of the KSM folio. The
existing check whether the value changed will then also detect a KSM
folio that migrated back, and a freed KSM folio will still be detected
as such.

As a pfn never needs more than 64 - PAGE_SHIFT bits, convert
stable_node->kpfn to a u64, and use the remaining PAGE_SHIFT bits (at
least 12) for the counter. A wrap-around would require 4096 migrations
of the KSM folio while ksmd is between two reads in ksm_get_folio():
not relevant in practice, because even two migrations back and forth
would be hard to hit.

This change doesn't grow the size of a stable node on 64-bit, which is
what we care about. We don't care about 32-bit and likely we should make
KSM 64-bit-only soon.

Note that on 32-bit, the pfn will always reside in the lower 32 bits,
and every update changes the upper 32 bits, which hold the counter. So
even if we read a value torn by a concurrent update (2x32-bit accesses),
the pfn will be valid, and due to the existing barriers, the value
cannot look unchanged after a migration.

Rename stable_node->kpfn to stable_node->kpfn_seq to catch all users,
and add helpers to access the pfn.

This has low urgency, as it should be extremely hard to hit in practice.
As this was not reproducible and wasn't reported so far, and the change
is not trivial to backport, let's not CC stable.

Fixes: c8d6553b9580 ("ksm: make KSM page migration possible")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 89 +++++++++++++++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 66 insertions(+), 23 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index fe7b3b60540db..33c270aae3285 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -152,10 +152,11 @@ struct ksm_scan {
  * @hlist_dup: linked into the stable_node->hlist with a stable_node chain
  * @list: linked into migrate_nodes, pending placement in the proper node tree
  * @hlist: hlist head of rmap_items using this ksm page
- * @kpfn: page frame number of this ksm page (perhaps temporarily on wrong nid)
+ * @kpfn_seq: page frame number of this ksm page (perhaps temporarily on wrong
+ *	      nid), with a migration counter in the upper bits
  * @chain_prune_time: time of the last full garbage collection
  * @rmap_hlist_len: number of rmap_item entries in hlist or STABLE_NODE_CHAIN
- * @nid: NUMA node id of stable tree in which linked (may not match kpfn)
+ * @nid: NUMA node id of stable tree in which linked (may not match the pfn)
  */
 struct ksm_stable_node {
 	union {
@@ -170,7 +171,7 @@ struct ksm_stable_node {
 	};
 	struct hlist_head hlist;
 	union {
-		unsigned long kpfn;
+		u64 kpfn_seq;
 		unsigned long chain_prune_time;
 	};
 	/*
@@ -844,6 +845,39 @@ static struct page *get_mergeable_page(struct ksm_rmap_item *rmap_item)
 	return page;
 }
 
+/*
+ * The upper bits of stable_node->kpfn_seq count migrations of the ksm page, so
+ * ksm_get_folio() can detect a ksm page that migrated back to the same pfn.
+ */
+#define KSM_KPFN_SEQ_SHIFT	(64 - PAGE_SHIFT)
+#define KSM_KPFN_PFN_MASK	((1ULL << KSM_KPFN_SEQ_SHIFT) - 1)
+
+static inline unsigned long ksm_kpfn_pfn(u64 kpfn_seq)
+{
+	return kpfn_seq & KSM_KPFN_PFN_MASK;
+}
+
+static inline unsigned long stable_node_pfn(const struct ksm_stable_node *node)
+{
+	return ksm_kpfn_pfn(READ_ONCE(node->kpfn_seq));
+}
+
+static inline void stable_node_init_pfn(struct ksm_stable_node *node,
+		unsigned long pfn)
+{
+	node->kpfn_seq = pfn;
+}
+
+static inline void stable_node_migrate_pfn(struct ksm_stable_node *node,
+		unsigned long pfn)
+{
+	u64 kpfn_seq = node->kpfn_seq;
+
+	kpfn_seq &= ~KSM_KPFN_PFN_MASK;
+	kpfn_seq += 1ULL << KSM_KPFN_SEQ_SHIFT;
+	WRITE_ONCE(node->kpfn_seq, kpfn_seq | pfn);
+}
+
 /*
  * This helper is used for getting right index into array of tree roots.
  * When merge_across_nodes knob is set to 1, there are only two rb-trees for
@@ -855,6 +889,11 @@ static inline int get_kpfn_nid(unsigned long kpfn)
 	return ksm_merge_across_nodes ? 0 : NUMA(pfn_to_nid(kpfn));
 }
 
+static inline bool stable_node_nid_consistent(const struct ksm_stable_node *node)
+{
+	return get_kpfn_nid(stable_node_pfn(node)) == NUMA(node->nid);
+}
+
 static struct ksm_stable_node *alloc_stable_node_chain(struct ksm_stable_node *dup,
 						   struct rb_root *root)
 {
@@ -906,7 +945,8 @@ static void remove_node_from_stable_tree(struct ksm_stable_node *stable_node)
 	hlist_for_each_entry(rmap_item, &stable_node->hlist, hlist) {
 		if (rmap_item->hlist.next) {
 			ksm_pages_sharing--;
-			trace_ksm_remove_rmap_item(stable_node->kpfn, rmap_item, rmap_item->mm);
+			trace_ksm_remove_rmap_item(stable_node_pfn(stable_node),
+						   rmap_item, rmap_item->mm);
 		} else {
 			ksm_pages_shared--;
 		}
@@ -932,7 +972,7 @@ static void remove_node_from_stable_tree(struct ksm_stable_node *stable_node)
 	BUILD_BUG_ON(STABLE_NODE_DUP_HEAD <= &migrate_nodes);
 	BUILD_BUG_ON(STABLE_NODE_DUP_HEAD >= &migrate_nodes + 1);
 
-	trace_ksm_remove_ksm_page(stable_node->kpfn);
+	trace_ksm_remove_ksm_page(stable_node_pfn(stable_node));
 	if (stable_node->head == &migrate_nodes)
 		list_del(&stable_node->list);
 	else
@@ -969,13 +1009,13 @@ static struct folio *ksm_get_folio(struct ksm_stable_node *stable_node,
 {
 	struct folio *folio;
 	void *expected_mapping;
-	unsigned long kpfn;
+	u64 kpfn_seq;
 
 	expected_mapping = (void *)((unsigned long)stable_node |
 					FOLIO_MAPPING_KSM);
 again:
-	kpfn = READ_ONCE(stable_node->kpfn); /* Address dependency. */
-	folio = pfn_folio(kpfn);
+	kpfn_seq = READ_ONCE(stable_node->kpfn_seq); /* Address dependency. */
+	folio = pfn_folio(ksm_kpfn_pfn(kpfn_seq));
 	if (READ_ONCE(folio->mapping) != expected_mapping)
 		goto stale;
 
@@ -1031,10 +1071,12 @@ static struct folio *ksm_get_folio(struct ksm_stable_node *stable_node,
 	 * We come here from above when folio->mapping or the swapcache flag
 	 * suggests that the node is stale; but it might be under migration.
 	 * We need smp_rmb(), matching the smp_wmb() in folio_migrate_ksm(),
-	 * before checking whether node->kpfn has been changed.
+	 * before checking whether node->kpfn_seq has been changed. Due to the
+	 * migration counter, a ksm page that migrated back to the same pfn
+	 * changes node->kpfn_seq as well.
 	 */
 	smp_rmb();
-	if (READ_ONCE(stable_node->kpfn) != kpfn)
+	if (READ_ONCE(stable_node->kpfn_seq) != kpfn_seq)
 		goto again;
 	remove_node_from_stable_tree(stable_node);
 	return NULL;
@@ -1984,8 +2026,7 @@ static struct folio *stable_tree_search(struct page *page)
 				goto again;
 			folio_unlock(tree_folio);
 
-			if (get_kpfn_nid(stable_node_dup->kpfn) !=
-			    NUMA(stable_node_dup->nid)) {
+			if (!stable_node_nid_consistent(stable_node_dup)) {
 				folio_put(tree_folio);
 				goto replace;
 			}
@@ -2149,7 +2190,7 @@ static struct ksm_stable_node *stable_tree_insert(struct folio *kfolio)
 		return NULL;
 
 	INIT_HLIST_HEAD(&stable_node_dup->hlist);
-	stable_node_dup->kpfn = kpfn;
+	stable_node_init_pfn(stable_node_dup, kpfn);
 	stable_node_dup->rmap_hlist_len = 0;
 	DO_NUMA(stable_node_dup->nid = nid);
 	if (!need_chain) {
@@ -2316,8 +2357,7 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 	stable_node = folio_stable_node(folio);
 	if (stable_node) {
 		if (stable_node->head != &migrate_nodes &&
-		    get_kpfn_nid(READ_ONCE(stable_node->kpfn)) !=
-		    NUMA(stable_node->nid)) {
+		    !stable_node_nid_consistent(stable_node)) {
 			stable_node_dup_del(stable_node);
 			stable_node->head = &migrate_nodes;
 			list_add(&stable_node->list, stable_node->head);
@@ -3416,11 +3456,12 @@ void folio_migrate_ksm(struct folio *newfolio, struct folio *folio)
 
 	stable_node = folio_stable_node(folio);
 	if (stable_node) {
-		VM_BUG_ON_FOLIO(stable_node->kpfn != folio_pfn(folio), folio);
-		WRITE_ONCE(stable_node->kpfn, folio_pfn(newfolio));
+		VM_BUG_ON_FOLIO(stable_node_pfn(stable_node) !=
+				folio_pfn(folio), folio);
+		stable_node_migrate_pfn(stable_node, folio_pfn(newfolio));
 		/*
 		 * newfolio->mapping was set in advance; now we need smp_wmb()
-		 * to make sure that the new stable_node->kpfn is visible
+		 * to make sure that the new stable_node->kpfn_seq is visible
 		 * to ksm_get_folio() before it can see that folio->mapping
 		 * has gone stale (or that the swapcache flag has been cleared).
 		 */
@@ -3445,11 +3486,12 @@ static bool stable_node_dup_remove_range(struct ksm_stable_node *stable_node,
 					 unsigned long start_pfn,
 					 unsigned long end_pfn)
 {
-	if (stable_node->kpfn >= start_pfn &&
-	    stable_node->kpfn < end_pfn) {
+	const unsigned long pfn = stable_node_pfn(stable_node);
+
+	if (pfn >= start_pfn && pfn < end_pfn) {
 		/*
 		 * Don't ksm_get_folio, page has already gone:
-		 * which is why we keep kpfn instead of page*
+		 * which is why we keep the pfn instead of page*
 		 */
 		remove_node_from_stable_tree(stable_node);
 		return true;
@@ -3505,8 +3547,9 @@ static void ksm_check_stable_tree(unsigned long start_pfn,
 		}
 	}
 	list_for_each_entry_safe(stable_node, next, &migrate_nodes, list) {
-		if (stable_node->kpfn >= start_pfn &&
-		    stable_node->kpfn < end_pfn)
+		const unsigned long pfn = stable_node_pfn(stable_node);
+
+		if (pfn >= start_pfn && pfn < end_pfn)
 			remove_node_from_stable_tree(stable_node);
 		cond_resched();
 	}

-- 
2.56.1


