Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7734A606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UgUXt8yI
Received: by kanga.kvack.org (Postfix)
	id 45B206B065B; Fri, 11 Dec 2026 02:14:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4313E6B065D; Fri, 11 Dec 2026 02:14:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 348C96B065E; Fri, 11 Dec 2026 02:14:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E07966B065B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:14:19 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 400B61608F4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:14:19 +0000 (UTC)
X-FDA: 85530838638.15.CAF6C2C
Received: from mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4E01F40009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:14:17 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UgUXt8yI;
	spf=pass (imf11.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.21 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973257;
	b=guaQpWCzE4nMjw0mrJXEQ4gXn5nqbAfB5SXvJOssLxW3iMrun6HvMZ/kxIBBMDqM38u5R4
	b3ZuQAVox4cY63hvhVcjZNOMFfVrJduOE9bT3CH9hw9Bw/S0qc9KTgilVkBFbIIbMj+Il2
	punwNyluBAzFZ2trKf2KaZhd+5vjqLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=B8KL6QqQVsOCEM083LkOj2+0zftFrkk+w9TFivV6AAc=;
	b=Hsvcx0liiwbgvZJBMXQJKp3tuLmDgiClDMNYt5gGf5eEk5x4xO/Mn+QWV1fZurqzPQnwh/
	+UCIdS7LY6E0LVW2g5BtvaKcaj5zB3de1tAzcIeoGYFU7b0S/UN93lWfbvl1cJm6W+mdMh
	5HPO+/kBkdiQ/MgibDnoZ+oEqkXhGMY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UgUXt8yI;
	spf=pass (imf11.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.21 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9e1nE8O5cReqjHC/E4OHEHRBI/vlpJaP/E1jot/ydHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796973255; v=1; x=1797578055;
 b=UgUXt8yIyTkHAcHXTPQPQHZHZX5bI06O7yznuQmQRq2TEc4kzwj2GTc4owKf+/jfgENycgh6
 06a2r489Ok2Zs9lY/zxnf7H9OOYtrxqfh2v4G8s/9YMn3wrp4w2RvbpTjdH5y2ztoz8iXtp3dLu
 br+0INy3PNr3QG8FzFdaNuOI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 86e8e30ebdfc9a1e;
	Fri, 11 Dec 2026 07:14:15 +0000
X-Mizu-Trace-ID: 86e8e30ebdfc9a1e
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH] mm/memcontrol: migrate lru_gen mm for every task in the taskset
Date: Fri, 11 Dec 2026 15:13:57 +0800
Message-Id: <20261211071357.3145640-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mnrujpe4jahwg4d1thz16n5gsswt9xo5
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4E01F40009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796973257-887279
X-HE-Meta: U2FsdGVkX1+p4N2wdeoBVy6YyBYhjE/K3vFxd4lyii9JYi+w9vkRz65gOzRlo+8sasFlW+aNNcr3y0xIh6qmQd98fsxqX8OkPY6Y/v/TuGiAC759dzVp0wC6X/0jxfqZkYm493sDKczjVygYqZAu/3e0AECgiE5maVvwbuRHGMiEZ6MQ/FxjllNX07CXTQN2VOCzBUIGfrkiONuQai0xAj5xVOV4HfSBBulwQzGshTwb2Avjl66EiT91g9IG0zxYTC5DOVJlnvbJRAddIihdjsLYrNyzDNeqJFYjWUO3FDRdVkjJuU7N0j7yI6o5jdbavBaGwJNgqpdZUzHU4DsiPHyDQPFso+pWhgQrBBJzE8hJje9rRkAFZ9Bb3kS+6u4TRZg50qkYvR2KzIgNixxJfuUAvP/Bb8ab8WUf1qEVcnLwYT8k1r3R4P9EUcHlYnUssiyj+7szLnJbDAdUylGx5EBr2swbtK3LjIddb0UThSyKmC10g9YnuDXOIIxfGObhrr2jzGFLRPEQuOrJ9a4lNxFYqGoEIA2c+2SVmul7bbJDlbf47gQ5f+Q1qaLMTn6G1eXFVMgeetnOxMdxwyS4bwj9W4MFemJLGJ+oiGOWgg2bKrbfL6y+79sZswa7jeDbc2DhKCfj8QDS/m0RWlkmC2NRGV2rYUl/KdmvIFnTg1fv3+lBZi2UfkElDDsnVGWqVV6Bsz79zbKZkZdRlNdhg6uT9Pr/L56Tu34ruQ7/zHC493/vGJ8YPNjsguKJspKu1mxwjZl0O0V/LXsx1Su6cIx/H0Z6GuLWwl1f94EjvB6yqxg90h2U6JY+/zsiwQIdBk4vbfQc/SYQoX4AleTTwpevv0fLIYz3IY5ddV36HSXuCMQXTRcpHskvhGonCg/00G500TE3tyBXAySCPOYVvrG8N6zeq7qaOi5lS6Xxr3/8ck5Nh63MYDAeLw6sTUMUsML4gkNEd3seObKJBJL
 tbD4o+A0
 XXUtzxQvsco+CjkpmivP3P+LUuytlsaCY1dU6FI5bGWmp/GXZTUR8jGwEVMsyat9ADyn58u8I0GaK9d7yJoh4oliy/Uy3FCssT1TS8EOir7u9k9dXzTghYD00657oKiX3ooprz/WMPK+7tyVqI+wqtj2CyfX/LVF4UbEc2Xzxtiki9RBLS/C3ZgCmQ+KSUuyOgxI/7ssIA2DB6t0wkmz9PPpwycTmi4mNNcyzY7QXLiv3v+n8Gonq14nxB+t2Hk1zABvbhz9eyHcWKKKSc+Wmeoup4k/eOpBiiBMXuiCVp59R9NNkUzyFHkzBt82f/GhuVxbooB95/62Ay93lxDyHyXQQexexEyFfTu+/l18Y32ZhjwR6o5Vbr+BbfWI/7ldeKV0Gqn0kEY9l/yYA/nH6LBFpOTrotFldmAZBcpFmDTyLkfD5qDmbQgHiwyac9j7olm8N7KFOgwkB65s/xyf7SSsn4asMo4yFc3USw0fL0PcpJQemet1YsaZTax6t7hybDA29
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ridong Chen <chenridong@xiaomi.com>

mem_cgroup_lru_gen_attach() only looks at the first thread group leader
in the taskset and moves its mm to the destination memcg's lru_gen
mm_list.  This assumes a taskset contains a single process, which holds
for writes to cgroup.procs but not for writes to cgroup.subtree_control
on cgroup v2: cgroup_update_dfl_csses() migrates every process in the
subtree with a single taskset.

The other mms stay on the old memcg's mm_list, and mm->lru_gen.memcg
keeps holding a css reference to it:

 - "echo -memory > cgroup.subtree_control" offlines the child memcgs,
   but all of them except the one of the first leader remain dying
   until their processes exit.

 - "echo +memory > cgroup.subtree_control" leaves the new child memcgs
   with empty mm_lists, so their aging never walks the page tables of
   the processes they own.

Reproduce with 8 children of a cgroup, each running one sleeping
process:

  # echo -memory > p/cgroup.subtree_control
  # grep dying_subsys_memory p/cgroup.stat
  nr_dying_subsys_memory 7

and after "echo +memory", aging through debugfs lru_gen walks page
tables for only one of the 8 new children.

The mm owner is not necessarily the thread group leader either, e.g.
after the leader exits mm_update_next_owner() hands the mm to another
thread.  Visit all tasks in the taskset and let the mm owner migrate the
mm, so the check against mm->owner keeps each mm migrated once.

This was the only user of cgroup_taskset_for_each_leader(), remove it.

Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 .clang-format          |  1 -
 include/linux/cgroup.h | 17 -----------------
 mm/memcontrol.c        | 23 ++++++++++++-----------
 3 files changed, 12 insertions(+), 29 deletions(-)

diff --git a/.clang-format b/.clang-format
index 395292ab2ac6..f468d47affe5 100644
--- a/.clang-format
+++ b/.clang-format
@@ -123,7 +123,6 @@ ForEachMacros:
   - 'btree_for_each_safel'
   - 'card_for_each_dev'
   - 'cgroup_taskset_for_each'
-  - 'cgroup_taskset_for_each_leader'
   - 'cpu_aggr_map__for_each_idx'
   - 'cpufreq_for_each_efficient_entry_idx'
   - 'cpufreq_for_each_entry'
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..aa64f3af499a 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -364,23 +364,6 @@ void css_task_iter_end(struct css_task_iter *it);
 	     (task);							\
 	     (task) = cgroup_taskset_next((tset), &(dst_css)))
 
-/**
- * cgroup_taskset_for_each_leader - iterate group leaders in a cgroup_taskset
- * @leader: the loop cursor
- * @dst_css: the destination css
- * @tset: taskset to iterate
- *
- * Iterate threadgroup leaders of @tset.  For single-task migrations, @tset
- * may not contain any.
- */
-#define cgroup_taskset_for_each_leader(leader, dst_css, tset)		\
-	for ((leader) = cgroup_taskset_first((tset), &(dst_css));	\
-	     (leader);							\
-	     (leader) = cgroup_taskset_next((tset), &(dst_css)))	\
-		if ((leader) != (leader)->group_leader)			\
-			;						\
-		else
-
 /*
  * Inline functions.
  */
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a05d9a8baa1b..4269908be6a3 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4763,17 +4763,18 @@ static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
 	struct task_struct *task;
 	struct cgroup_subsys_state *css;
 
-	/* find the first leader if there is any */
-	cgroup_taskset_for_each_leader(task, css, tset)
-		break;
-
-	if (!task)
-		return;
-
-	task_lock(task);
-	if (task->mm && READ_ONCE(task->mm->owner) == task)
-		lru_gen_migrate_mm(task->mm);
-	task_unlock(task);
+	/*
+	 * The taskset can contain many processes, e.g. when the controller
+	 * is enabled or disabled in cgroup.subtree_control. Migrate the mm
+	 * of each of them. Check all tasks rather than only the leaders,
+	 * as the mm owner can be another thread after the leader exits.
+	 */
+	cgroup_taskset_for_each(task, css, tset) {
+		task_lock(task);
+		if (task->mm && READ_ONCE(task->mm->owner) == task)
+			lru_gen_migrate_mm(task->mm);
+		task_unlock(task);
+	}
 }
 #else
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
-- 
2.34.1


