Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13BAB606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFVauC0H
Received: by kanga.kvack.org (Postfix)
	id EB4866B05B3; Thu,  3 Dec 2026 06:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8BD16B05EE; Thu,  3 Dec 2026 06:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA1BE6B05EF; Thu,  3 Dec 2026 06:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B2E5E6B05EE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:46:17 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4C6F8C069A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:46:17 +0000 (UTC)
X-FDA: 85502493594.21.60FBC06
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7796A140002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:46:15 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZFVauC0H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298375;
	b=8HcRDq5FHfqZfg5OjLGhlq1ZR4YoS0NfB+cvP16Cb35qvmZrvDBtKC7vgIenSfYbuF88Ip
	IicSmsenlwxr3kvdUaAE+XBfCiDXeBlhAXRqSCrIkFmrC4hFRs3lv33KZ41fcaDyF9V+mp
	aJTf3xzi+LL2ZQyu0T5qaFTJT8WAhYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4w0xO4Z/InCWWvWYCWWl9EHQBBfUGuUsxxCYFKtAE0M=;
	b=JyULlcRpXDup2wJH7oOaIxisaSyKW1+gxGGU4PjpSzQNrcrSl6y/TA6ysbnBUukMJw1E3s
	yLfkKR9ptZ3I/JrhWWxdmiepQ9atWljNFVm1xuwAl+CQn6h3g7BfSgFHC4wI965in8T+eh
	bz+QE8Q6lVAAvGaBVarPgLQsZXIU6os=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZFVauC0H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB37A43645;
	Thu,  3 Dec 2026 11:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940871F000C1;
	Thu,  3 Dec 2026 11:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298374;
	bh=4w0xO4Z/InCWWvWYCWWl9EHQBBfUGuUsxxCYFKtAE0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZFVauC0HU23mz87lzF5ViH3ynG4gkjSY/+sgc7uaRcS5XQ3pxTTWZeMPXsdOGM5Hq
	 5EvqQMA/6RmxOfkRd2nkF+jVWvJj17D1/VjcAaJGQIYySBJgqH30/ZECHacZQHP2ep
	 +pgZpaDRNyrA9QYu2PALev7sj9hEKusTvF7y1nadfYqnZ9FzKngQwlxd0VIz6NA0Lr
	 VRy/xsMQp4AV5hbMc5+NON9+DMroHjRqTgpJMUjFMiLPEoiD+sI1ukXRnbhZWmGwbE
	 TvnbwI0g3G/LQ9GQAiYecoSO+PsqMflknu06L+Kokpl6BnNLjJUDBjGL3Hg3V1dVZb
	 gXuLyHfwrhiOw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:57 +0100
Subject: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7955; i=david@kernel.org;
 h=from:subject:message-id; bh=xJtS4rvqOqIhGUz8vwE7wfkeI0GkqHmqjtagXmR04FQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2p93k1jDzrRLMj7douM+twXN+9LiLDy3w5v/82cs
 CfKaMaLjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACZytYWRYfk/+ayd7R4WO00N
 eT08RJaeVy5z9rp1cuaj+oDI7ZFiSYwMH5y3hcqX/XGziA7Muy8szjXfNGalA5fCsvJ3eWFN+jE
 MAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 7796A140002
X-Rspam-User:
X-Stat-Signature: 5wir3hm6qw8m7dcs5wpooxc78fbf9jcj
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298375-800295
X-HE-Meta: U2FsdGVkX1/XWRUyZr18oT2n+gXy3W+gdv0/GC08qgNP5Nei/MuYN5Vrmx6mUyvuCip4N5m7d0i1eULPst+/D05E0fAOSoaMt4NJtQ1dEmwwdCCvsHgIjYeo2U8aSes592c4QdLMyLKu7o9KX50vLs+nPrVhX7DDtEBzC4ycG/OAabBGNC8mTBgFRAb7hWDxDDJ/r6eB4xanm8I+vW2O8cDlBMO8JzMd+Z5d9nwm7VRgnBwrqpwUNw6xOK4xtqn3QgIn+1YSfzJVsp6D96cDS4Ck0c1iZYslJDYORHsoCor3nyyaq4mJvVtyzIf/8mbXi5yv9xfSRSThZBaaE1xwc6g6fD0xTHwlqScTC/wKYXwyHbO4zUFKRQhZoiQatDoT5Agc8Vj/NyEKLSFDnOUd8/6lvaVz1iy1VZRXdtIXTx3ibHwpkELan6ifMZj8+H39CRhIGeCOAMY8lTlb9pVVKksE4KyzD5hWc0wjgKxw0XBHq66w8hH/vKJrxMLVkRb654MvirPD9qz2ro+KaWIxrOBcwrFc8z54YLWlv5VaMcT/0TA1oRO7KHRWKoc2pqloOz/6l3E343bGaBjKT7C29hL27HnFi2rgEvaBl2Wh0Q/rinRJKgqhmuJLy+gYYnJaihIQWtQOw7ftok+W4dPiyjihmG/8mNBz8RgGYp3Cm0Zagp9QH0VHROR7k/gupUgJpwcgf2rLi0u2OtyBrsvDvmm0jIUz7iWkTSpKn1+BU0tKQAAv2SLm1/4snIgMbIXMWXUNz0/r0N5tHIbrv20FmwzpVfzJn2h9YnvF+ak0J8z4kV6+zU+FAVgmcgsV6DYBizjBbVPJpxn3El2e03BdmCxjOYh4GDOwjSY91gRqmUfC3pdDdjyGfB2XGlYmeTPl9wrJbI5ao/co35Bo1rpW/LRMkTqqWB7lvnugHrA3nMIugzIxjhWL++OS6u8/Dh6FNUw02TMVMKsb9dhhSpr
 UoO5P6cA
 CMlJVFktQyMUD1Y8eRxPP0rKSeaciHMK8nY5C35Z4lH3ANSjzxO9wh2FXhjQFFlJwB/wM0pBkllSehjUJDZg/kwsppHFrrB65zS+B4A6k6LqLjYfPlSirgqFN1TGy6q3bVBgGJ7j8HayoIEipy+zHSCgM4ZBa7DyI8PqpdGz51F5zIKbRaT2g6/u+rQClAMYGupiREH3DSrz7RH83RaDOeTTlZPHcfLM/2623ygh9NG1N7JLGpiwVmTx1WOuAOrqSkh1OEUVg+K/6jo+hX/fAGvLiBPYCVCLLylXCllLYpDh49ls5x2T9LmLwQbCbIIvQJBLuWOYvA/PhcmZpFxCwdyn7f5jbgbP3CjT2ybMNAgb/TD1JBnH8hSE0eTALl72oYcb3kNqD3OsnAbS8QYqwdXJhSH0Z2JZTeDoAF1z3uKrp6ZTjztr1C8aK7leA507s9L4eBpb36bjyAzEwRY57FRB9dylnz2Tz6ugqJZagODDZjzmG0xVspAAtKgIiWJlaW4UoL40FxFCA4S23aByMlftgmEv/agfZNVp152PSm81NOlHTW09WZwgUU4r1vmxPgqmPlXl02nMkdzJ2luynT2Blgg==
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
index 1b12277cd3f0a..92f27dd6c4604 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2312,7 +2312,7 @@ struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
 	int idx = hstate_index(h);
 	int ret;
 
-	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, &h_cg))
+	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, NULL, &h_cg))
 		return NULL;
 
 	spin_lock_irq(&hugetlb_lock);
@@ -3010,7 +3010,8 @@ void wait_for_freed_hugetlb_folios(void)
  * hugetlb_alloc_folio - Allocate a hugetlb folio.
  * @h: Hugetlb state control block.
  * @mpoli: Interpreted memory policy to use for allocation.
- * @mm: Memory descriptor of the allocation target.
+ * @mm: Memory descriptor of the allocation target. With CONFIG_MEMCG, the
+ *      hugetlb cgroup of the owner of @mm is charged.
  * @alloc_flags: Flags controlling the allocation behavior.
  *
  * Allocates a hugetlb folio and handles cgroup charging and global hstate
@@ -3036,10 +3037,10 @@ struct folio *hugetlb_alloc_folio(struct hstate *h,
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
@@ -7044,7 +7045,8 @@ long hugetlb_reserve_pages(struct inode *inode,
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


