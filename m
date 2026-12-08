Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1F53606A689
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnMpVsu9
Received: by kanga.kvack.org (Postfix)
	id B49B66B062C; Tue,  8 Dec 2026 09:58:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B21DC6B062D; Tue,  8 Dec 2026 09:58:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A10946B062E; Tue,  8 Dec 2026 09:58:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 78DA66B062C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:58:02 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 139B2A0BCA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:58:02 +0000 (UTC)
X-FDA: 85521120804.14.3148617
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 42B181A000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:58:00 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nnMpVsu9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741880;
	b=PfG+oL6OmDx7K99HlMYX5jGpEPrNXMmmkQgzi38XL7tdKuMJgydqwAlHUu4keji5ZUiDOJ
	qfwvkhur/e+RTmVLqVCzwtY5EF70+Ptmh+n+DK85aghoU9oeY9KbWo7iw92OcK7W0jrhXS
	ze1LBq3sU5uSCD+q/0AJ7FVsjMibObg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741880;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jwCTxS6b7J5ZnQpRa8NK03gxSiePGGMK3fEGouNnmmg=;
	b=l1dPEg4KvI5ZPyHoSYya813WyzxGrp8aUXrpzN7SMN4b84XXE4q3gW0+ikY9KwB+Ok3jlM
	e/+lO47Rq4Ke51MZerEmO42DL2CaK7GFO8WQCGfzHNGR84xmGmAeSUcDzDrICCwkVb7wWV
	1n+UYdZPcNl+YdFEINQKq743FC1D/eM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nnMpVsu9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D3CD4582C;
	Tue,  8 Dec 2026 14:57:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1258E1F0092B;
	Tue,  8 Dec 2026 14:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741879;
	bh=jwCTxS6b7J5ZnQpRa8NK03gxSiePGGMK3fEGouNnmmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nnMpVsu9jC56pWAKReoUOHhQoXqmXaGfrCwX9wEdiJNxayVu2lxNx8EPDORWXpKnH
	 vsxdGTM9L49kOWOUEnLeTu5dEK06RiQyJnemIwQmE5si2S80Tm/bEIehXAU2JZCgxK
	 uW3JEHWTZNjk3f7veNmXBop0HJ7maa/J60RgdPAl9AcaikjiMaRD9082dJNWxoEpdY
	 YkQYVcSsXCxrduoi/jQTE4thyoDT27kpcVc8BNH1sPUJj/3+ZMllhKxSVMXB+qhLxF
	 SwrB+MSCHnO1IPpfbBCiqLLQsORMjUP8X41MjbMKuoVKMD3OsrSFdHuh0k1ZQFl8iH
	 k13QbBtoFCicQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:23 +0100
Subject: [PATCH v3 31/33] mm/hugetlb_cgroup: track in-use folios per cgroup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-31-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7085; i=david@kernel.org;
 h=from:subject:message-id; bh=xuiSoWuaP7qqPBDxfzksW2Qv5BB2DjVyBMOZR0v8WLA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKX0LPcJxa2OW9vGHJRzNUFw06sn4vo9jjanjtb/S
 ONTZN7VUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwEQWT2RkaI5ffdkgd2Pa4VnM
 8q8tT3utem7bIxb08vmjjK0v3Wv2n2P4p9a9K1/UyuDVVYcWda1dSUXia2W4ZzZ5K9ToV/+f+vA
 CEwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 42B181A000D
X-Stat-Signature: nyydcj8egm338bbptb6cjfewdyga95h8
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741880-219339
X-HE-Meta: U2FsdGVkX194BdWZcmTtjv6h6pk+0M3av4dmMHUXuW3lsQl/QSt9L6saLUBp0XWBiM5BCcWHusLyUgFlPvX03l6tbD85+2a5Q1GV/njjFS2wNFnXL8ZsZeiOLdXId+49CbaqYLxphL6cvpNOu8jNzxDNFeGxSrFdHpuPBq0yCH6l3r8OVpaeWEkkbWwPgkmnPEBqferNTlTisGqOLt5nyzCHVfBLgZB4Mf1bpEy6fLH9bHE5nRLih7gHEAa8iaFMtB+j96y1AJYqIrZvCbUNTRkgBolpWV2InnW9wRz9HP3CpvRe+tSWql6S7Bp8rVN4LXB+kGgWFHLQcfGHreK+zu+m9F01UI6EEG2z/kCdj0CpSOyQCWGhdgaeaCDxzJxJ4XzTplcc2AX9ZM0QLN7iBqT8OCVHRxu55cM0S5C2oPJkmlANA9bKdo3RRCgcR5bNe/Mb1/BDWP4Fd0zAxqUVZ+m0qQbNKwXdl8l4lfDymV3yUZshM7oG2wZANCcq8gEuj5wEoikby1VuCiyoJnoLGSdYuvpqLlQa/xHjddAvuRifPO3ZIzFUepWQ/lDOsRpRJ62NFT9HAbO5ptVniq1xjR3238yNdnA9nq6jePUMnb5ik/wXTWByiF9ddG+ZJkYiAT2cjWbqmzrk0H6X5o/vB9Di26BC+R7YNyIMemLOsjLrrvJvxdnl5TcTBNVGUye/LRvwKUL5Ejl2uPqtIflToLzIxYJwAoLmbedbGIlENrT7K3Baf7BkoNVi2mq+utzuDdyeLBPMzbgmjD8/ok7VsbeHZ4t6NewcXM/qYcZ++N+86m7ibwbu318UgYO4Zqn3Zudz1jXTIEYk02/Addp8GreDAKQVlKRylt2xPWmBWoFWpacw/EjOtwvY2poslzjFWF+Gnyf9sycT5gbqit0M91v35lM9Dh9IAbtu4K78MRpLxjhxwQkr4QzK2I6l+l1kNuRIMEzJ2MtlViU6KAo
 6YK/5WCS
 67ehnSN7Q1Iz4+qtQFLjeC3hK/bm9uHPoTaqayHYFvnfCuQFksYDOKg1xJ0/3GMKWoSE+VEl6RdBx5HOHJTRyNs/dNTg5x+qATt1vhHzBBmpc0+RWdPR/u/t45kgYyRSoB/ipxoOtGqWz9hkHPdud5aXqbuEqTPt3GJZOypuq1U73lRL2JFfWB3VGN7C9bgk68xO8rEaI4+wyuhzZDoz5yV9n6l0DdmmKn1Ksq332C0dIRsBWz4zGA0m4t2gpomC6Zt1SkH6aLuEulZAnh8twy20DePbuGj39wj1nmoT5jafPczFTQo3ak2QHxNT+zpAqCItrulqYk696J2WQo3YU/t5kaSCdslPGpVafa5SMES+Pl1Wo72clJJqjXvQkgqzXNbq8TkCNRokoE5/AnTZ1VQ0m2i3+p+/PuIZjXs/1ygkzoAHxsuo+E8knpFbkXHQlFh+W3tm+5BgB8ls5wwoRORzL1T5gCREYbS2OWoSSHPXfClnMY5kZovCQONqcAx5ois0YOCH2UuWM9OZ8aZ6793UXzKps4YwccCnLEiiC2L2CweBg7JD6y+yS0l6RTeOYBFcXNgkx98dN2pF98bHYn+Gd+2Hfmh1ThFz21ZLWzjmQj34=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When offlining a hugetlb cgroup, hugetlb_cgroup_css_offline() walks the
list of all in-use hugetlb folios of each hstate with hugetlb_lock held
and interrupts disabled, to reparent the folios charged to the dying
cgroup. With many in-use hugetlb folios, that can keep interrupts
disabled for a long time on every hugetlb cgroup removal, even for
cgroups that never charged any hugetlb folios.

Let's fix it by keeping in-use folios that are charged to a hugetlb
cgroup on per-cgroup lists, so offlining only has to walk the folios of
the dying cgroup.

Process in batches to not keep interrupts disabled for too long when a
single cgroup has many folios. Use batches of 32, like reclaim does with
SWAP_CLUSTER_MAX.

This has low urgency, as it only matters with a lot of hugetlb folios;
let's not CC stable.

[ david: add lock checks, add HUGETLB_CGROUP_OFFLINE_BATCH, simplify
  comments and description ]

Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/hugetlb_cgroup.h | 20 ++++++++++++++++++++
 mm/hugetlb.c                   |  4 ++--
 mm/hugetlb_cgroup.c            | 34 ++++++++++++++++------------------
 3 files changed, 38 insertions(+), 20 deletions(-)

diff --git a/include/linux/hugetlb_cgroup.h b/include/linux/hugetlb_cgroup.h
index b4e0958eabf3b..1c437eb2e1c30 100644
--- a/include/linux/hugetlb_cgroup.h
+++ b/include/linux/hugetlb_cgroup.h
@@ -54,6 +54,9 @@ struct hugetlb_cgroup {
 	/* Handle for "hugetlb.events.local" */
 	struct cgroup_file events_local_file[HUGE_MAX_HSTATE];
 
+	/* In-use folios whose usage is charged here, under hugetlb_lock. */
+	struct list_head activelist[HUGE_MAX_HSTATE];
+
 	struct hugetlb_cgroup_per_node *nodeinfo[];
 };
 
@@ -100,6 +103,17 @@ static inline void set_hugetlb_cgroup_rsvd(struct folio *folio,
 	__set_hugetlb_cgroup(folio, h_cg, true);
 }
 
+static inline struct list_head *hugetlb_folio_activelist(struct folio *folio)
+{
+	struct hugetlb_cgroup *h_cg = hugetlb_cgroup_from_folio(folio);
+	struct hstate *h = folio_hstate(folio);
+
+	lockdep_assert_held(&hugetlb_lock);
+	if (!h_cg)
+		return &h->hugepage_activelist;
+	return &h_cg->activelist[hstate_index(h)];
+}
+
 static inline bool hugetlb_cgroup_disabled(void)
 {
 	return !cgroup_subsys_enabled(hugetlb_cgrp_subsys);
@@ -185,6 +199,12 @@ static inline void set_hugetlb_cgroup_rsvd(struct folio *folio,
 {
 }
 
+static inline struct list_head *hugetlb_folio_activelist(struct folio *folio)
+{
+	lockdep_assert_held(&hugetlb_lock);
+	return &folio_hstate(folio)->hugepage_activelist;
+}
+
 static inline bool hugetlb_cgroup_disabled(void)
 {
 	return true;
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 38e081f60a691..9e0d9262e5e80 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -7644,7 +7644,7 @@ void folio_putback_hugetlb(struct folio *folio)
 {
 	spin_lock_irq(&hugetlb_lock);
 	folio_set_hugetlb_migratable(folio);
-	list_move_tail(&folio->lru, &(folio_hstate(folio))->hugepage_activelist);
+	list_move_tail(&folio->lru, hugetlb_folio_activelist(folio));
 	spin_unlock_irq(&hugetlb_lock);
 	folio_put(folio);
 }
@@ -7720,7 +7720,7 @@ void move_hugetlb_state(struct folio *old_folio, struct folio *new_folio,
 	 */
 	spin_lock_irq(&hugetlb_lock);
 	folio_set_hugetlb_migratable(new_folio);
-	list_move_tail(&new_folio->lru, &(folio_hstate(new_folio))->hugepage_activelist);
+	list_move_tail(&new_folio->lru, hugetlb_folio_activelist(new_folio));
 	spin_unlock_irq(&hugetlb_lock);
 }
 
diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 6921b18572666..6ee771334a3bd 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -28,6 +28,8 @@
 #define DFL_TMPL_SIZE		ARRAY_SIZE(hugetlb_dfl_tmpl)
 #define LEGACY_TMPL_SIZE	ARRAY_SIZE(hugetlb_legacy_tmpl)
 
+#define HUGETLB_CGROUP_OFFLINE_BATCH	32
+
 static struct hugetlb_cgroup *root_h_cgroup __read_mostly;
 static struct cftype *dfl_files;
 static struct cftype *legacy_files;
@@ -123,6 +125,8 @@ static void hugetlb_cgroup_init(struct hugetlb_cgroup *h_cgroup,
 		VM_WARN_ON_ONCE(ret);
 		ret = page_counter_set_max(rsvd, limit);
 		VM_WARN_ON_ONCE(ret);
+
+		INIT_LIST_HEAD(&h_cgroup->activelist[idx]);
 	}
 }
 
@@ -219,18 +223,8 @@ static void hugetlb_cgroup_move_parent(int idx, struct hugetlb_cgroup *h_cg,
 {
 	unsigned int nr_pages;
 	struct page_counter *counter;
-	struct hugetlb_cgroup *hcg;
 	struct hugetlb_cgroup *parent = parent_hugetlb_cgroup(h_cg);
 
-	hcg = hugetlb_cgroup_from_folio(folio);
-	/*
-	 * We can have pages in active list without any cgroup
-	 * ie, hugepage with less than 3 pages. We can safely
-	 * ignore those pages.
-	 */
-	if (!hcg || hcg != h_cg)
-		goto out;
-
 	nr_pages = folio_nr_pages(folio);
 	if (!parent) {
 		parent = root_h_cgroup;
@@ -244,8 +238,7 @@ static void hugetlb_cgroup_move_parent(int idx, struct hugetlb_cgroup *h_cg,
 	hugetlb_cgroup_move_usage(h_cg, parent, folio, folio);
 
 	set_hugetlb_cgroup(folio, parent);
-out:
-	return;
+	list_move(&folio->lru, hugetlb_folio_activelist(folio));
 }
 
 /*
@@ -255,15 +248,20 @@ static void hugetlb_cgroup_move_parent(int idx, struct hugetlb_cgroup *h_cg,
 static void hugetlb_cgroup_css_offline(struct cgroup_subsys_state *css)
 {
 	struct hugetlb_cgroup *h_cg = hugetlb_cgroup_from_css(css);
+	struct folio *folio, *next;
 	struct hstate *h;
-	struct folio *folio;
 
 	do {
 		for_each_hstate(h) {
-			spin_lock_irq(&hugetlb_lock);
-			list_for_each_entry(folio, &h->hugepage_activelist, lru)
-				hugetlb_cgroup_move_parent(hstate_index(h), h_cg, folio);
+			int idx = hstate_index(h);
+			unsigned int nr = 0;
 
+			spin_lock_irq(&hugetlb_lock);
+			list_for_each_entry_safe(folio, next, &h_cg->activelist[idx], lru) {
+				hugetlb_cgroup_move_parent(idx, h_cg, folio);
+				if (++nr == HUGETLB_CGROUP_OFFLINE_BATCH)
+					break;
+			}
 			spin_unlock_irq(&hugetlb_lock);
 		}
 		cond_resched();
@@ -367,6 +365,7 @@ static void __hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
 		 */
 		WRITE_ONCE(h_cg->nodeinfo[folio_nid(folio)]->usage[idx],
 			   usage + nr_pages);
+		list_move(&folio->lru, hugetlb_folio_activelist(folio));
 	}
 out:
 	if (!rsvd && charged_h_cg)
@@ -940,7 +939,6 @@ void hugetlb_cgroup_migrate(struct folio *old_folio, struct folio *new_folio)
 {
 	struct hugetlb_cgroup *h_cg;
 	struct hugetlb_cgroup *h_cg_rsvd;
-	struct hstate *h = folio_hstate(old_folio);
 
 	if (hugetlb_cgroup_disabled())
 		return;
@@ -957,7 +955,7 @@ void hugetlb_cgroup_migrate(struct folio *old_folio, struct folio *new_folio)
 
 	hugetlb_cgroup_move_usage(h_cg, h_cg, old_folio, new_folio);
 
-	list_move(&new_folio->lru, &h->hugepage_activelist);
+	list_move(&new_folio->lru, hugetlb_folio_activelist(new_folio));
 	spin_unlock_irq(&hugetlb_lock);
 }
 

-- 
2.56.1


