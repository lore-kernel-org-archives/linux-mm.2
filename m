Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1F83606A6A9
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvdNOtNe
Received: by kanga.kvack.org (Postfix)
	id C359A6B062E; Tue,  8 Dec 2026 09:58:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0BFF6B062F; Tue,  8 Dec 2026 09:58:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B22276B0630; Tue,  8 Dec 2026 09:58:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F5B36B062E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:58:16 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 26F5A80C87
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:58:16 +0000 (UTC)
X-FDA: 85521121392.10.92F029F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4E0BD40010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:58:14 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CvdNOtNe;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741894;
	b=zoCtxw17d8XWj33FhNvrlqr/Kotgefrr2+MVpPGvOl6w4QdDSo/fUYyI+Pvw2mxNPYxinA
	MB9Iiy+7RQSz9+0a0LpRAGF62bri3ZBxwNzUxMjAdZckXgir4urzhpj0sHlHOAMWqwPX4E
	lDCNO8YlqAQwrJOrFMFLYkZpICocjso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qNfEF57dz+LdmNjwsip66cMlfgSXrxnBDUjFtCf9hP4=;
	b=i2aSr53FxUXY5IUCa4aEM7/sTsNplN5xqIebS5PMDzZqk1AO7FpIlZAuKgdYhf5Af3hjqC
	lOznJIGtmSGVFXkDYTMmkmfJUjDQ2bZCZN2UceCX1HLzAXFlHN4nSxX+GQ6QvvLeB2YiW2
	2+IcZFh2+NOcxag+ztGIZYQeM9prv/A=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CvdNOtNe;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FA7241383;
	Tue,  8 Dec 2026 14:58:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7D621F0092B;
	Tue,  8 Dec 2026 14:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741893;
	bh=qNfEF57dz+LdmNjwsip66cMlfgSXrxnBDUjFtCf9hP4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CvdNOtNe2SRpuDxwp+oAnXqTEHWBzSr2tFAVLob9BuFoM3tLwOh52qtOrpUOnJfdq
	 R8tngXNZxqvU0A+WSRANBbG4QMlaDmyuMlJauhd711jGxTks62MsUhQDS5NXwRPbf4
	 PdPoMpGoe6SLXJZ+71xPtyUmHejNhMeHfb05k/W1C5iRY1B/X9Gh+4QjNw7J5CRiVJ
	 ZgBH8dMy+FvTQTLa4J2C13Xm/oYbdVChcZ96bIr4nLl0TpUatNp4vy6zkqXOMCqGYB
	 WexO1y7uJFo/CwbpsbhyasGduwVC1fSsC7o7JhEBwKrUjK45QiXk9VuXc3RICvEs9/
	 Ahk/zavqzgLNg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:24 +0100
Subject: [PATCH v3 32/33] mm/hugetlb_cgroup: charge faults to mm->owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-32-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8120; i=david@kernel.org;
 h=from:subject:message-id; bh=WrJDZZVi2YDgPrRUSx/YrKmTpur5O04+NdLnnQJSFEI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKU2ZE/8fWTVnUAzmy+hXWcndp4Xv7nrmwzvlWbT6
 /d+7Jt/o6OUhUGMg0FWTJElKPi+wcuX62qr3fiYYeawMoEMYeDiFICJXJ7D8IczPFVY6IDtztRd
 819LON3Va6mIMWfadC20pzyr1vfywW0Mf/gzq66+Mblx4PHqvBTrsxLF5Tc/TSo4veaSTO2ssHk
 Re5gB
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E0BD40010
X-Rspam-User:
X-Stat-Signature: ka36zkj6q7qttcph7njdg68g1bazk98n
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741894-946523
X-HE-Meta: U2FsdGVkX1+eXELnKj/p+vzL7OYbWmujgJR5tmvpgTw0eCxjh0ALl2UPI4BnYZu6DQs/bGNvCWAu2GqnNN98QQg7NqxiZWXOS7lXJkXR25eMfShALDH4wyJR0/HdzBfzHDSqFOED02GLtJjI+SRuZp5knR0fjOTMK6RHxIqVAe6Kot1F59bJgdgvFgBJ0QsXU5b/ebHwQpRJHIWFDZ47E/bFYyv2wWeJ8svOlBZZbxdWSdgGK0amfdwuTLGS1fwMlAMditAFw3z69/X3SVppRWqHk4AtOBvSyXLlJwAjSkGCiYG+n7KSbzFSoN+HzILd2crPCPxCNohW3bTzuC/pthc1nXdeUhi6ZfCGD6/OTnb+lfEDR9qNhItF4aeMOujOPKhivizIjL4Ep/mcN5tg7gHpTx2qJd4zMTXroMbpOjxCT+lmBxDoTwKAbIBGK2aGNjs34ME+4BIXnKINR0aFJqTFBhQPujn7tePvlwXW89swdhB2OCx2Xktd8xF4m2Tw+ASex5GsqNJSNtgJzrZV44xI6P+QztvUY/bjk0OM3ZgV2ZtrvHNcyPgtbUw5WJAeW07mtogEOk9yHKgAekTXgHtp8Ixrh8949R/W4yjFixXfKnV6ACpzqTf9HTuMS2XkIKQwMJSjkzImiqY7SDtEx+4lcLXaTzsUPD119BsGWuR+/ekH0ZTrossJH86cnqVn/SVGX6MTsyFRs/hyPZx8P+fHrRY9n2Og4Pcj6Zr8dUWOrgzQcvVkzNcv4JhzlppkockcSl/5YcXTKWnnygVCHglLjG3BqZGO/enj6/jNy4VgKz7uxgnU8FyuVwmI0WCDNXwgfRpzPDPVNFcXuwaPqvb/NFc6hV1C7NMPrpVbB3DbjD8CWjqXHQIGYFToYUfBkAdw9/zo6n1X69DSVTQkMzG2d1axcs8XqyZ6I3S9L3RHqL4rOgzUsQHjF0T7vH2vqVHEtLme0zZhqrIqNR7
 mGA/cxJ+
 BEndJqpsVhdMJtLi9DlLftwo/zSF1mjbViyr6y/85lMqOTrRYwVS/Fo9sDtKLKBLo94m7R6G0zghMnoMqienivfwtmdGzHtpNPQ4pZ/uiWPnGwxtFw+dWGKunOVXT9vs1yL7og+UtwokxPCGWkKW2Ho+QFe96L4cgE/BNB8PC07apSv9N8msuBTSQx9sLQzY2pAF3EBG4vLZpUQq8lQfWtVmv4VEg4Banu9k+CPrt1O/ZzbnIFYfHuMsn0lOf6D7Go+kRNpscQzqG233HDJSLMIq+BQbOyWw7eEhsVqfcYk1GjLwIhdO5i0apPHdmqX8glkA6cuHVeCvXTVZ3tSQQaerW8bLpbKwjjR+kfNFabfyuc7T1oNN7TctYnp2JsfiXsQdm5uB+zxHJpWAejTMmk1xOymzIAL8kH+noT12DtUW8gWKEfOGgKRH0ytr6n7l7zmyHGVTf2orKAmECi1R1kgkEzRPodq132MrWNlowax8rWQecLbvn4Y5n8zVOAz1Tdu9ba7N+aw5iryf98JnUg4fPS/kO9Q4G/NCLsUKC/0wBVorSrd1Ym8XBM5FkSHoXggBUrk73ekHjxnQg6sPb/zPZEWy00octH8auNZkR/sWA5TI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We can bypass hugetlb cgroup limits when a kernel thread faults in
hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
charges the hugetlb cgroup of current, and kernel threads usually live
in the root cgroup, which has no limit.

For example, a KVM's async page fault repeats a fault of a vCPU that
just failed at the limit in a kworker, which then charges the root
cgroup:

    vCPU thread                     kworker
    ===========                     =======
    __kvm_mmu_faultin_pfn()
      hva_to_pfn(), FOLL_NOWAIT
        hugetlb_alloc_folio()
          charge fails
        KVM_PFN_ERR_NEEDS_IO
      kvm_setup_async_pf()
                                    async_pf_execute()
                                      get_user_pages_remote()
                                        hugetlb_alloc_folio()
                                          charges the root

Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
allocate or reserve for an mm, like memcg does. If we don't allocate for
a specific mm, we use current->mm, again like memcg. Unlike memcg, which
falls back to the root cgroup, we fail the charge if the mm has no owner
(anymore), as we would otherwise bypass the limits again. As mm->owner
depends on CONFIG_MEMCG, nothing changes without it.

This changes the charged hugetlb cgroup in these scenarios:

 (1) Kernel threads that fault on a user mm, such as KVM async page
     faults, kvm_xen_set_evtchn() in the irqfd work item and
     iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
     of the root cgroup.
 (2) vhost kthread workers, which join the cgroups of the task that
     created them, now charge the cgroup of mm->owner.
 (3) With cgroup v1, threads of a process that are in different hugetlb
     cgroups now all charge the cgroup of mm->owner.
 (4) Processes that fault on the mm of another process, such as a
     userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
     /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
     target's mm->owner instead of their own cgroup.

... which should just be the right thing to do.

This has low urgency, as it only affects hugetlb cgroup limits. Let's
not CC stable, as this might not be particularly easy to backport.

Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for hugetlb cgroup")
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/hugetlb_cgroup.h | 10 +++++-----
 mm/hugetlb.c                   | 12 +++++++-----
 mm/hugetlb_cgroup.c            | 32 +++++++++++++++++++++++++-------
 3 files changed, 37 insertions(+), 17 deletions(-)

diff --git a/include/linux/hugetlb_cgroup.h b/include/linux/hugetlb_cgroup.h
index 1c437eb2e1c30..97208bb9d9639 100644
--- a/include/linux/hugetlb_cgroup.h
+++ b/include/linux/hugetlb_cgroup.h
@@ -139,9 +139,9 @@ static inline void resv_map_put_hugetlb_cgroup_uncharge_info(
 }
 
 extern int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
-					struct hugetlb_cgroup **ptr);
+		struct mm_struct *mm, struct hugetlb_cgroup **ptr);
 extern int hugetlb_cgroup_charge_cgroup_rsvd(int idx, unsigned long nr_pages,
-					     struct hugetlb_cgroup **ptr);
+		struct mm_struct *mm, struct hugetlb_cgroup **ptr);
 extern void hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
 					 struct hugetlb_cgroup *h_cg,
 					 struct folio *folio);
@@ -225,14 +225,14 @@ static inline void resv_map_put_hugetlb_cgroup_uncharge_info(
 }
 
 static inline int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
-					       struct hugetlb_cgroup **ptr)
+		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
 {
 	return 0;
 }
 
 static inline int hugetlb_cgroup_charge_cgroup_rsvd(int idx,
-						    unsigned long nr_pages,
-						    struct hugetlb_cgroup **ptr)
+		unsigned long nr_pages, struct mm_struct *mm,
+		struct hugetlb_cgroup **ptr)
 {
 	return 0;
 }
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 9e0d9262e5e80..55f72f852fbf1 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2317,7 +2317,7 @@ struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
 	int idx = hstate_index(h);
 	int ret;
 
-	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg))
+	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, NULL, &h_cg))
 		return NULL;
 
 	spin_lock_irq(&hugetlb_lock);
@@ -3015,7 +3015,8 @@ void wait_for_freed_hugetlb_folios(void)
  * hugetlb_alloc_folio - Allocate a hugetlb folio.
  * @h: Hugetlb state control block.
  * @mpoli: Interpreted memory policy to use for allocation.
- * @mm: Memory descriptor of the allocation target.
+ * @mm: Memory descriptor of the allocation target. With CONFIG_MEMCG, the
+ *      hugetlb cgroup of the owner of @mm is charged.
  * @alloc_flags: Flags controlling the allocation behavior.
  *
  * Allocates a hugetlb folio and handles cgroup charging and global hstate
@@ -3041,10 +3042,10 @@ struct folio *hugetlb_alloc_folio(struct hstate *h,
 	int ret;
 
 	if (charge_hugetlb_cgroup_rsvd &&
-	    hugetlb_cgroup_charge_cgroup_rsvd(idx, nr_pages, &h_cg_rsvd))
+	    hugetlb_cgroup_charge_cgroup_rsvd(idx, nr_pages, mm, &h_cg_rsvd))
 		return ERR_PTR(-ENOSPC);
 
-	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg)) {
+	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, &h_cg)) {
 		ret = -ENOSPC;
 		goto err_uncharge_hugetlb_cgroup_rsvd;
 	}
@@ -7041,7 +7042,8 @@ long hugetlb_reserve_pages(struct inode *inode,
 	}
 
 	err = hugetlb_cgroup_charge_cgroup_rsvd(hstate_index(h),
-				chg * pages_per_huge_page(h), &h_cg);
+						chg * pages_per_huge_page(h),
+						vma ? vma->vm_mm : NULL, &h_cg);
 	if (err < 0)
 		goto out_err;
 
diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 6ee771334a3bd..67446ad417571 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -281,9 +281,22 @@ static inline void hugetlb_event(struct hugetlb_cgroup *hugetlb, int idx,
 		 !hugetlb_cgroup_is_root(hugetlb));
 }
 
+static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
+{
+	struct task_struct *task = current;
+
+#ifdef CONFIG_MEMCG
+	/* Like memcg, charge the owner of the mm we allocate for. */
+	if (!mm)
+		mm = current->mm;
+	if (mm)
+		task = rcu_dereference(mm->owner);
+#endif
+	return task ? hugetlb_cgroup_from_task(task) : NULL;
+}
+
 static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
-					  struct hugetlb_cgroup **ptr,
-					  bool rsvd)
+		struct mm_struct *mm, struct hugetlb_cgroup **ptr, bool rsvd)
 {
 	int ret = 0;
 	struct page_counter *counter;
@@ -293,7 +306,12 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 		goto done;
 again:
 	rcu_read_lock();
-	h_cg = hugetlb_cgroup_from_task(current);
+	h_cg = hugetlb_cgroup_from_mm(mm);
+	if (!h_cg) {
+		rcu_read_unlock();
+		ret = -ENOMEM;
+		goto done;
+	}
 	if (!css_tryget(&h_cg->css)) {
 		rcu_read_unlock();
 		goto again;
@@ -318,15 +336,15 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 }
 
 int hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
-				 struct hugetlb_cgroup **ptr)
+		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
 {
-	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, ptr, false);
+	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, ptr, false);
 }
 
 int hugetlb_cgroup_charge_cgroup_rsvd(int idx, unsigned long nr_pages,
-				      struct hugetlb_cgroup **ptr)
+		struct mm_struct *mm, struct hugetlb_cgroup **ptr)
 {
-	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, ptr, true);
+	return __hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, ptr, true);
 }
 
 /* Should be called with hugetlb_lock held */

-- 
2.56.1


