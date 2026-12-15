Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20A2B606A338
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3UfoGfr
Received: by kanga.kvack.org (Postfix)
	id 8D6516B05C0; Tue, 15 Dec 2026 15:54:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83F2D6B05C1; Tue, 15 Dec 2026 15:54:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 727286B05C2; Tue, 15 Dec 2026 15:54:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 216396B05C0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:54:02 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C1CB9A8338
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:56 +0000 (UTC)
X-FDA: 85547419272.12.3BEE695
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1FAA2C0019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:54 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N3UfoGfr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368035;
	b=Sk0hxKDnbBgvLhhsoHSYb2uN8q0v5s6Ws1lshVn5whx1fQ3oaR1EAeqiI+EfU4PlBofgKM
	FapAeT86JiUC6KPy+wwQ23l2o9rmhxc/USoUfhffsSJGHK3yHA3xKbq7Mcgl+pbD/rulJd
	kV9XYlfD45Gww6iqs/9SDTj10Du4LuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j5KixKB4LDKW82DN77zav0d0EuFzEjUydlv3IDMmyWI=;
	b=FHB1XrJ02b8xwN72o8wWnlEQ2bKnfumWxHclsUpItFKAXgIALLSTwntdqyCdCN4FkHdjLA
	8kbI34+aGHdoo/3RUkoHtzZPFtyvsG1QAXjcrf33lRDSZqUpaaheC5ORoQaZDwPWaKn08D
	WdmO4wH+TvRa821B63+eIV0LjtMjMzs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N3UfoGfr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D6FF458C2;
	Tue, 15 Dec 2026 20:53:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268421F0156A;
	Tue, 15 Dec 2026 20:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368034;
	bh=j5KixKB4LDKW82DN77zav0d0EuFzEjUydlv3IDMmyWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N3UfoGfrrrDBeyjOiFQcFl05noTFji5DK3gMro98eajYQN696xVx83z7NhVgIKlPq
	 mvCPBSsvSwjdNVQpYo1r18k29DFsYSS9/DgkfOA6l1UycBKX+UchG2bHbTPaPM6z4y
	 NaITPjftm3x0n3YHAST9lf7+WxsCK86cPscR6SKgK1/YgMRkJEOxEbHX4N1esMYJnw
	 GWtpznDlQHMw9iFOHOckRTII9QKAKvxTJkmyqE5CD20L/FjHAeDTBlkxJ30FZjS5G1
	 gsSaqMmE3qFA0ra8DMaLTP9ypEV7KXq8aP6D/x3Vl9S+uFg7Mpf8Sp+2Lli3RlhoMX
	 B3kekRQ7+nkPA==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter in OOM scans
Date: Tue, 15 Dec 2026 10:53:40 -1000
Message-ID: <20261215205342.1042564-12-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qa9y8waotz83yo9i7grqjwce9gigsese
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1FAA2C0019
X-HE-Tag: 1797368034-291469
X-HE-Meta: U2FsdGVkX1+seBXesYFe5aoTZ5qHJ2JAuuq0IGHoumyoHkP9Cqnc6P7O5WvUKvYEPHDQmx/Yh3Jt5fXyLSjRvqlmmcDhHnOa8LS+STPAIhpJXCGs6fJYgUKHSpviF3Aw5OT8pXW3pCzJgj3vSZvpv0kMHnLD7hpsMt8sqyTvZ9vDRU2GqenAqThvI36OkTEKSrswYNZk77vN7dcwIOdDZhhhs7kCYA5CFs+e5UmvH81YU4mzaLRSCT9tsC00KKgd1GjIXas6VildnGy/z+XHP2pHLrbYoNnWrelD0KApZLhMqMp4HhuAP768bsn2YprkwFkU5LDOlOnvy2llm3rJXefhAp7AlzWRiPve/nvveX7P3VqBK6gDqJq0eYaz1i+xJjmaNl3z7uHUFswE2xon2jSuYniHuC5ujvoQe8yMby3aoLURecBZhJ5wBw6sH2+kIUdK18Gt62pBufOdU7M9J8eyPbSEz1WXclYl67eTOS5urkt4rtNfMZiaVX+TdUF/oypcJ9yFcBKNCEkyRYjgqMccsLB0rvpIzqoxSVF7HzxMHM9orK7pYA/wDwn9s4zGw5pYRwA4pRblO+FKfUSvpR4omNU/gzxn722zRzNUzIz6/2tt3i+HeQoaalU/MrdZZbokXrk1Wqp9nLmmsJyfi/ZhLG+w7ORSt6sotKwdadIVWNxSSwY1R3JV/ckOQ+x3Mwz/ABTDxW1r5c7YWpqvOpXAbZw6rBbJ/A4u1Q3i95pgpAcIcWdiSq/pEK64akHcbeX2AvC75bc7bTQ5eaBtIA+KA5NZopP29isRgMfvJ0qTXiqlB8WV8uX9j4hiNVhpTGeKptPWK2dXlmrfNExdwax/Nts/tVKyAPofbKZXY0/uMSboyPEupxv8y/xRuxUtXg86WzwLWlsITqGK0pzPFXHBxJpMPau/Gz0RBq1ehsUmTKdYCNNOPdHDYrqhqyUhwByiZtSmC31DA0zbFA0
 kr1enxXZ
 9n/2JXx1OjByqcrw6ADQNvmVkFVvUGh1KtJJr640cFfkYIteMtGkghFihFMYH9REWM7ZAtVNLRlq0Z51k8qCuR9N5smuCM+Lvo5S7fCTCXuVyUct5AWmTnzoP9xn6JKjCZpLZNGPY4hgnG+wCc4MrBUawOpcntIvkC3cnzT94odVe9+iTb8cLOM5go+080GuyxxM+Sclc5UYzOI2UfG40NkS4y+96L1UXE1eCE0H9bftrj4z8ojDGz/oXt+cb7t3N3e5nKeOr0CqO0GDczTXuAGsOzzHI0F4bLRVI6BzssFMdO3c9F4jApG6/gpaEBSmcX6NVbmFy/Ui5z5dDHCKPjN1CuoGn0QeKhCcItVuIViMhxJXvNmareqUyTQWsG1jdqOD9iizH2y94qL49VmlAYAWkEobUftTGvY4gcINq56XhfJKAE8MNj4UzY1ail0ljBAQWgfS1prXWVFLQbn9YsTMSpjgqaXyldsFOSFyRAC/G3QqJCy+2q3hDwgGrcK8MmvxbPYXsKKUXe0ElJQB3ZvnF/KaQ8TElwViEp2hiX1WHENOqyTrJbLTIQpyILk6UimniFMTH2EQo4p8eBnN0PE3A8UWkKtyx7dlh9V6mSCRGo6LV/Ego3HDx55bD+YthkhcioMSJL+WZ9+HMBf5+xatQm9OnJ5ZMmUwivv7Kqck5kjij9V1DEfIR5zE919QBcB87BlxPeY+XsWNcqPro2hdhhQVowwWBIzw9VlqN4NJujY0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mem_cgroup_scan_tasks() walks the leaders in a memcg. A process whose leader
was left behind exiting by a migration is found in the memcg it left and not
in the one its threads are in. An OOM in the new memcg doesn't see it, and
one in the old memcg can pick it.

Walk the processes that belong to the memcg with css_proc_iter, and hand
each one's leader to the callback as before. The memcg an OOM victim's
process belongs to can differ from the victim's own if the victim is an
exited leader, so look up memory.oom.group and report task_memcg through the
process's css.

On cgroup1, the threads of a process can be moved to different memcgs one by
one. The scans found such a process in its leader's memcg and now find it in
the memcg of the thread which was moved last. Neither is right for a process
which is spread over memcgs, and the memory is charged to the memcg of
mm->owner either way.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>
---
 mm/memcontrol.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a05d9a8baa1b..f510c8b0b97a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1429,13 +1429,13 @@ static void invalidate_reclaim_iterators(struct mem_cgroup *dead_memcg)
 /**
  * mem_cgroup_scan_tasks - iterate over tasks of a memory cgroup hierarchy
  * @memcg: hierarchy root
- * @fn: function to call for each task
+ * @fn: function to call for the leader of each process
  * @arg: argument passed to @fn
  *
- * This function iterates over tasks attached to @memcg or to any of its
- * descendants and calls @fn for each task. If @fn returns a non-zero
- * value, the function breaks the iteration loop. Otherwise, it will iterate
- * over all tasks and return 0.
+ * This function iterates over the processes which belong to @memcg or to any of
+ * its descendants and calls @fn for the leader of each. If @fn returns a
+ * non-zero value, the function breaks the iteration loop. Otherwise, it will
+ * iterate over all processes and return 0.
  *
  * This function must not be called for the root memory cgroup.
  */
@@ -1448,16 +1448,21 @@ void mem_cgroup_scan_tasks(struct mem_cgroup *memcg,
 	BUG_ON(mem_cgroup_is_root(memcg));
 
 	for_each_mem_cgroup_tree(iter, memcg) {
-		struct css_task_iter it;
+		struct css_proc_iter it;
+		struct signal_struct *sig;
 		struct task_struct *task;
 
-		css_task_iter_start(&iter->css, CSS_TASK_ITER_PROCS, &it);
-		while (!ret && (task = css_task_iter_next(&it))) {
-			ret = fn(task, arg);
+		css_proc_iter_start(&iter->css, 0, &it);
+		while (!ret && (sig = css_proc_iter_next(&it))) {
+			task = signal_get_leader(sig);
+			if (task) {
+				ret = fn(task, arg);
+				put_task_struct(task);
+			}
 			/* Avoid potential softlockup warning */
 			cond_resched();
 		}
-		css_task_iter_end(&it);
+		css_proc_iter_end(&it);
 		if (ret) {
 			mem_cgroup_iter_break(memcg, iter);
 			break;
@@ -1842,8 +1847,10 @@ void mem_cgroup_print_oom_context(const struct mem_cgroup *memcg,
 	} else
 		pr_cont(",global_oom");
 	if (p) {
+		struct css_set *cset = signal_css_set(p->signal);
+
 		pr_cont(",task_memcg=");
-		pr_cont_cgroup_path(task_cgroup(p, memory_cgrp_id));
+		pr_cont_cgroup_path(cset->subsys[memory_cgrp_id]->cgroup);
 	}
 	rcu_read_unlock();
 }
@@ -2023,7 +2030,8 @@ struct mem_cgroup *mem_cgroup_get_oom_group(struct task_struct *victim,
 
 	rcu_read_lock();
 
-	memcg = mem_cgroup_from_task(victim);
+	/* @victim's own cgroup is not its process's if it's an exited leader */
+	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
 	if (mem_cgroup_is_root(memcg))
 		goto out;
 
-- 
2.56.1


