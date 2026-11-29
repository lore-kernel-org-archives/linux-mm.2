Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0463D606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/BcjXPE
Received: by kanga.kvack.org (Postfix)
	id 086F46B05D6; Sun, 29 Nov 2026 05:14:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 038936B05D7; Sun, 29 Nov 2026 05:14:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E41956B05D8; Sun, 29 Nov 2026 05:14:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B9AFC6B05D6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:14:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 52065C05DA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:14:51 +0000 (UTC)
X-FDA: 85487747982.22.35D2605
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5A67018000D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:14:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/BcjXPE";
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947289;
	b=KOwJkUOS9cnLXprz2N15Y4GhP98pTHJrAfJw+LEJI0Nnkif/oQF4k18SPUNKAc2cfzMCPt
	lwVbK5A0zBoxIcen41YK0qTrAvYo9xAKHL0uyvKW2rGF6ZFFOpYiFHw2kkrrEpkIRQJ3uM
	Fepxu+nCHcwV/ClOpICZSa5Bd1fO9jo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a99fVqKO+OX4Eo2W/S2nkiEGrvBTRKLHrOMpfIa/gIs=;
	b=0vaUsK8/3FtsYQ2i2OSSCVuX1aQPJ1ON+Ufh7FhrBb3waM0jFPU8EfuJPFpg3swnCAa7s+
	lsX8Z+raTovSHSdsqojg5l45MBjm8CiWbjSVqjlWokC4wb99NAmEJ0hujo+kM/f8o/mPby
	M2NN2Fqut7F8m80IWmXfkHVxM8HHJnU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/BcjXPE";
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99862436BD;
	Sun, 29 Nov 2026 10:14:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE4E1F00897;
	Sun, 29 Nov 2026 10:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947288;
	bh=a99fVqKO+OX4Eo2W/S2nkiEGrvBTRKLHrOMpfIa/gIs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Z/BcjXPEDZ2LAWn9KeaCyZTY9sF55MN6808nf85JTKUEGWA/HJ7yatX+mBKky7AuY
	 9oeY6h0X0ahbGpnnFo6Lileg4bO0OMoYvDXF/+m2so7/Dtv07SY5hRFIUAWsKfkN9T
	 3jDywh0/wCASE+1QHOFBc0st3Ims7tmF1sUIOoqY+oIGXGYKrm2W7PIpEooJw45WJX
	 xTr7Ode60zM2C2E/wnM5UcTXhi6qXFydzysgfvdRpE+LEKYdOJanyRVnyIdSc9FlAP
	 JNwyprn5QrMgyA7p+5abLAUu1aUIjKttL/8W4sFd6Mwdt3vVVVUFgsPX4mFLRMalIk
	 WXVEixlSFIAMw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:56 +0100
Subject: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5531; i=david@kernel.org;
 h=from:subject:message-id; bh=Z0eyk9bwcasMIYqlAKQ1e5XnO8KiFo8YPKh2GLKWpPI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+qJcjSxHmK3kOp6vVKs5i7b9enxerWB+q5HFmzxV
 Jf+l3i+o5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIn05zAyNMw7Mfv1m+kti7am
 vLgwmbl8+9fM0uhbwturNqxy9/JWsGf473B6+/FLq48c91hzc2rqf7XjBnv1ct1Nb63mjJ/X1tD
 xlh0A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5A67018000D
X-Stat-Signature: 5znrcy359ni3kyytom71xm4o5yoi19bb
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947289-468086
X-HE-Meta: U2FsdGVkX1/2EOvHU7Oq6kkTjUfyQXmbokqNU4btlhEgqVBO19sq88eYjUZU4jeXfiQNahKfoVyee1wDOVAMC02Y9ZyMxlhPpJJMlWTeB5ZvxW9bbpwJKrKfnCY7VYlhTWSJ9vAMccCOFWp3D8A9qfLajgw+ImSrQQ9jpT3o0JcVS2Wdl0byTXJBuvCX4A1YTbPQuxH26B6M9aOxwwi0MdlqKS9tCsZDplnulI4Yh3c1lmwY0mMu1Taw87ZzmDffnE1YmGpj+adzbgyRz18Wa6NVbcQf5+WPnzcvOS5r5zS8DRUBS3SoQp/NUgS7keRreT3wfWDAM3EcFiHHBZY2nbxQtnLxHm1T2NWEJ9fL8tnMIoVXC03D2APTp589zn4dVjFPH9kzMT/wD8cHWKSVlboQOnw1Uhpi0VaF9w65mG9E2XLSBeCgX9rt1N3F8Xtw3XMIL5a5B5co4HhMFJZuJDch7X5S9oYf4YbjSJKho+Ajwfxj/ind0lksp1WPaRc8j1FbLKynYeUIbyK2NwiQUdmPNa8jSZrF3HtgJwbgFZsSMEOPnlOK8dYK96N6pnPxB9Y85TZc2fU7syeKLVuQlel0aRpIqqZLnbMrPwCfpHodM0UZk62NaA06Ven1NAJHXc7AXJ9n00FptdJSJjHFjcBTFB26vEMIAhpqQLMzM8x6W6Xvll9nn3oUX3COe27fvxWa5t371Y6p8WRrkKzzsHI6Ps1kHxLsqDIkw1AMh1ZiSv0RgjlzaN7VRcKBE6lxcxk2zaenQRk0QgFDbz0v3sd3iDv3J53R6t7Jc/Ct2PVVbk8xhFMIxFHr/QpXknqPUhWrrbF7VEZoTnXmmYBw9B/Udf8cyEmeltxkuDwJ7C2LEhj3WwddaaHQrR00prW0/x5hUtDqleARoYMbettl2n8KW6NCTHmqF5PLEhp+IRNVA4NoOpauQF4Tpumf0mUKwDPLecIdKNXcL1Xzn5L
 /eaey5/T
 ZFSWzXm3ZQLT5G3DG4U8qgrbf/ZDt9HqX9/JqGGEm9cVm3Objbrr8WpLvsprytSvCgmd4x562QHg955ColQmcKzbqxPQBkIgO1Afb4tlgA082R1nif97KkLYO8sIA8XpS51mfdyvKoCApWRSQakHnhGcKXWBJvCCin5vAmXVi4rv03BD4zkps6+FRen+Sb5qkfaKnRWVBF/sTXwnZBBSVV78AQXHHpQXy5ec0K0P2C+gnUHGO+eEPzmH7ECbgQDiYSNSuw8Ug3fpg5dKhVxgesGrNHT79l4871W4JodPuuUGKqUAs7zskCnDpKoI4kS5KDQCBO6ZTiaxH7LmDxZKSHz+lUUMw9Y946ikWcktMF24XGEeV1xyY37SxDQgRsil4ZBqJFjshcjpkZCRmYb4zeXfKGpyJCMPWW4ao5t91oW80r+/7Qwr6GczGFj2UwxtiYhKLehvc/49jWO0K/z7l1rfMJhPfMMdybBtw2pw1mlmdBhrT6tSQc+axYxRtB7LrUHEbiTnl86Z7fZvlrCTgQF3x9WzAR4YNoILfJ+nhVxPbBYKO/NdnQ5plJu0siLuRBZLGxDWNOYvQq1Cav3Awuu5nTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmalloc_nolock() must not wait for locks, including seqlocks.
get_from_any_partial() therefore skips read_mems_allowed_begin() if
spinning is not allowed.

However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
mempolicy_slab_node() calls interleave_nodes() or
weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
since commit 274519ed414b ("mm/mempolicy: protect task interleave
functions with tsk->mems_allowed_seq"). The same applies to
apply_strict_numa_policy() with slab_strict_numa.

Consequently, a BPF program that allocates using kmalloc_nolock() within
the write section of that seqcount, for example in
cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
the seqcount can then even sleep in atomic context.

Let's fix it by passing whether spinning is allowed to
mempolicy_slab_node(), simply using the local node for interleave
policies if disallowed.

While not perfect, it shouldn't matter in practice, is in line with
!in_task() handling, and slab interleaving is best-effort either way,
unless slab_strict_numa is set.

This has low urgency, as it requires a BPF program to allocate with
kmalloc_nolock() while the task's mems_allowed are being updated.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/mempolicy.h |  2 +-
 mm/mempolicy.c            |  8 +++++++-
 mm/slub.c                 | 15 +++++++++------
 3 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/include/linux/mempolicy.h b/include/linux/mempolicy.h
index 828e7de6dee73..93ad83fe25a81 100644
--- a/include/linux/mempolicy.h
+++ b/include/linux/mempolicy.h
@@ -147,7 +147,7 @@ extern int huge_node(struct vm_area_struct *vma,
 extern bool init_nodemask_of_mempolicy(nodemask_t *mask);
 extern bool mempolicy_in_oom_domain(struct task_struct *tsk,
 				const nodemask_t *mask);
-extern unsigned int mempolicy_slab_node(void);
+extern unsigned int mempolicy_slab_node(bool allow_spin);
 
 extern enum zone_type policy_zone;
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 746fd0a137515..c93a278d840b3 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -2236,7 +2236,7 @@ static unsigned int interleave_nodes(struct mempolicy *policy)
  * Depending on the memory policy provide a node from which to allocate the
  * next slab entry.
  */
-unsigned int mempolicy_slab_node(void)
+unsigned int mempolicy_slab_node(bool allow_spin)
 {
 	struct mempolicy *policy;
 	int node = numa_mem_id();
@@ -2253,9 +2253,15 @@ unsigned int mempolicy_slab_node(void)
 		return first_node(policy->nodes);
 
 	case MPOL_INTERLEAVE:
+		/* We'd have to spin on tsk->mems_allowed_seq. */
+		if (!allow_spin)
+			return node;
 		return interleave_nodes(policy);
 
 	case MPOL_WEIGHTED_INTERLEAVE:
+		/* We'd have to spin on tsk->mems_allowed_seq. */
+		if (!allow_spin)
+			return node;
 		return weighted_interleave_nodes(policy);
 
 	case MPOL_BIND:
diff --git a/mm/slub.c b/mm/slub.c
index 5c33d12470601..f970f1e5a9e6a 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -4027,7 +4027,8 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
 		if (allow_spin)
 			cpuset_mems_cookie = read_mems_allowed_begin();
 
-		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
+		zonelist = node_zonelist(mempolicy_slab_node(allow_spin),
+					 gfp_flags);
 		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
 			struct kmem_cache_node *n;
 
@@ -4640,12 +4641,14 @@ static void *___slab_alloc(struct kmem_cache *s, gfp_t gfpflags, int node,
 	return object;
 }
 
-static __always_inline int apply_strict_numa_policy(int node)
+static __always_inline int apply_strict_numa_policy(int node,
+		unsigned int alloc_flags)
 {
 #ifdef CONFIG_NUMA
 	if (static_branch_unlikely(&strict_numa) &&
 			node == NUMA_NO_NODE) {
 
+		const bool allow_spin = alloc_flags_allow_spinning(alloc_flags);
 		struct mempolicy *mpol = current->mempolicy;
 
 		if (mpol) {
@@ -4658,7 +4661,7 @@ static __always_inline int apply_strict_numa_policy(int node)
 			 */
 			if (mpol->mode != MPOL_BIND ||
 					!node_isset(numa_mem_id(), mpol->nodes))
-				node = mempolicy_slab_node();
+				node = mempolicy_slab_node(allow_spin);
 		}
 	}
 #endif
@@ -5016,7 +5019,7 @@ static __fastpath_inline void *slab_alloc_node(struct kmem_cache *s,
 	if (unlikely(object))
 		goto out;
 
-	node = apply_strict_numa_policy(node);
+	node = apply_strict_numa_policy(node, ac->alloc_flags);
 
 	object = alloc_from_pcs(s, gfpflags, ac->alloc_flags, node);
 
@@ -5577,7 +5580,7 @@ static void *__kmalloc_nolock_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t gfp_f
 	if (!can_spin_trylock())
 		return NULL;
 
-	node = apply_strict_numa_policy(node);
+	node = apply_strict_numa_policy(node, ac->alloc_flags);
 
 retry:
 	if (unlikely(size > KMALLOC_MAX_CACHE_SIZE))
@@ -7481,7 +7484,7 @@ __refill_objects_any(struct kmem_cache *s, void **p, gfp_t gfp, unsigned int min
 
 	do {
 		cpuset_mems_cookie = read_mems_allowed_begin();
-		zonelist = node_zonelist(mempolicy_slab_node(), gfp);
+		zonelist = node_zonelist(mempolicy_slab_node(/* allow_spin */ true), gfp);
 		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
 			struct kmem_cache_node *n;
 			unsigned int r;

-- 
2.56.1


