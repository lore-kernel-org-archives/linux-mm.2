Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E473606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7LJaclp
Received: by kanga.kvack.org (Postfix)
	id 403266B05BE; Fri, 11 Dec 2026 20:30:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38DAF6B05C0; Fri, 11 Dec 2026 20:30:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22DED6B05C1; Fri, 11 Dec 2026 20:30:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9E35D6B05BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 29385A0C53
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:43 +0000 (UTC)
X-FDA: 85533601566.27.F932301
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8F21D40011
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:41 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z7LJaclp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039041;
	b=SKqmLBvbUKIavnavD9Ue37cIe8A8pE85fWDtLLNyoJxS/hTde4lB6EGnOdhv632KGTflqy
	a2164jcO3Ks2SJPKF5ZvClGucSrN4u5CHjaFxOzrFFOuwKCtXYUY+hWKD1BFNUD3obAaPz
	g5rV0sBKnMZdStVOb5zgZny+pt3XcrU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039041;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ImDOmUXHi29scdmtVb9AqPoQXsanU3Cl6hDW2Yt4mXU=;
	b=AfTW+Uuk5NQj2yoablSoBo5U77EYEkuz/aR8rjVmw8eJGcMpCAdPtZFN40dMjsK6JS5lDd
	ViySQjhK6mQ5C/dIpYrjAyooT3WIdbbYhBNp2WaHQGXUx2BS4hIf0g4WyuSgAEA++5ilZC
	YcjcJrs5PwQFr3TC5gavHRPx0g13B6I=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z7LJaclp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D89D2434FD;
	Sat, 12 Dec 2026 01:30:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9054F1F01801;
	Sat, 12 Dec 2026 01:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039040;
	bh=ImDOmUXHi29scdmtVb9AqPoQXsanU3Cl6hDW2Yt4mXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z7LJaclp7v6eFI2VV90XGLXEAfufPJzge2qCgBajcKAN+zkGxwRhIfbcOU3mH5mix
	 IfC8v94wxwJ2t3ivUVwlnf355gIu4RlL7KgfbMpRhYaODE+ih6SIvtSqDCC1WVT+Fn
	 sJow+Idm+LSSdSYWVixon/xT3guJjHVs3/e1+AbOKcbi7PC48A1d5BlvmcjK8Mq2IU
	 35Xhf5aWSB2cTxyfCDoE1xGLREpz2DnDP9G3mEozdAWREYwwvqlbckoEB1PG4gmYUZ
	 YoYC+Gm0N1noK2/miKCcsoyb98Ki/rfYxsQBEGguZxR+hGES0nykp7+v1hsrczimBC
	 xkls+tjbrYFvQ==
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
	Tejun Heo <tj@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter in OOM scans
Date: Fri, 11 Dec 2026 15:30:26 -1000
Message-ID: <20261212013028.2105011-12-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pwmgq8x579pdw7p8xy3u43gte37uzmoy
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8F21D40011
X-HE-Tag: 1797039041-181014
X-HE-Meta: U2FsdGVkX1/N2aLWD9DHSgXkfaXujeh0RSoAPde34GL97wTzL5y5sHG/LpObi0NhWkZBoW13W9AT1PUmz64c5khzXHp/zSTek8VMzgG5mj56yyt4eiXei3qn3j4Ex0DUnah5At9ljunpHNl7kXry4zFPil2+KgzLPElV3T5jm8HeIclnEBcvd+w4nQXF1cvXPIBwtlOutK6T9Bf1XzBDMst2B28GEuiJ94x6F3/pPCqrJdgAUau+T1lSdsjVxOJUBRqlP7IY83aF/xicWnpdbDRAD18Y7ryNoRT491ezXPh2kVG3ACzhNQ6JxG9dE8IHiTMkGbN2uda2WLkU2PuXpzp4AJ+X8caNQ8wpymqkK5+M7CsRzS9nUuljksggNUphRKDiJd/yC6mgoEvNrUGxwEraZN4U19duI3Y01AMFVaJ+WVWdisFOpwmEk3RoT3MgJ138PXAidSogt7qwZY6pZE+v2bndc/hlgAyOHwqh118L9ut4jRpDxf5dne5MTTBYTi1JvhTZIzm9Klhi92aIwe87FCi+Y2gioXDayx6AuN7FRbIB2Js8rSGyUy7d9IjbnwnQcwy48tmpuDj84PRFaq/wVLQZ7lbep6h8glVg22f/XCE/E/gEYOGrAiTVSLnGwsYKJkyyhh8h85Z1AWyiHoNHFmEQhM4JXo/1luiHvg/KVNz/CLljPJxAWnz/8GLTlRd5n3Q7NhrqVVeYbuj6igyZY9PxXjF4ry55HROdEZADyj+2uDsl0PVA6IDbz1I4xmJUAYyL26oVKQz0ssu9YVoE4TBcUN9R129KocZlNBHpFNiGh+/cL4YOvTKxgu/tlSE6GB1KIpqjZur0y9i1MmxEorRFzOoGSZ83r8vHA8TgvoCVbrx3fScGJOeDwxQwK18JqIy++3tSvebE89ai4iJMC59FGirwigsOlZVpLVU80Vq89GQMF9FJkRPttPR462J7ZD1UHZQVaMxPNgk
 aQElBFJd
 TzGJKflJ5pOF9x1jgIRx3W2c16oI+qEcTtNXSJCZNsfShqHgLm4tZuk0mvoX57KpXe2432ebfOM3d4vXvGb7tM6qpxlA3t+KOawuduePW+j6lOGy/hmkKHm6pgPIJRODcLLizQncinoCErlQwNPZh0Iks6z9XlI8Cf1YDhOVo/zSo1+HgvI1CnuVcja9XEdDrvJM+pSa4ozbXW9iRQHwLlJsboPDI0VVJlkeCD8uRkpdUpwyxbPoiFpt7DDYJJh0fUl5LFxFfQNGnDNAmFYSNmFdfI7Q2IQnwTqT3KRg3Q243+dxyhn1mnEGb5lc7UOzNIoMgVUU2I+8qI1/+jKliFggKUbvThv1t6e9WTAfDtoGJO2OGQsepyCRbXt3s7d5fkfkz+LeiAe4qONq2aD6fTAFtqJZSk8zT9sAdCl1f/a8gCv0tlVCefWOjUp8FMDOGmzU1HmLRQLMWJNE7vDTnhzza7GqlfVSYltKViMGYWv5QjyV8lPAMOuk6xI8X7ophf3vOnhnVvmJQU/tllF8jdeih+WgaZj/1iKoclu/Vd8kD0rZ+6TZR/WbGdLWFjlVdO1U7E8OC2t0XUICvhQxz0+ReOwyMMtOnOSx/NR88pmCFrAePZYVVrxnwwRIxDB9GmldLN4LiSsiNKZjCU+I6RGnMQi/9bqMkv/rFSCJTBnXJg0bhVeK0UN/fGsYw14EvIU16FWSd1j3U2TtEKURl1BOoSxXhvhYUXjIm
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
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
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


