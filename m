Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E929606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZzKFnKU
Received: by kanga.kvack.org (Postfix)
	id ABE846B05D3; Sun, 29 Nov 2026 05:14:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6FC16B05D4; Sun, 29 Nov 2026 05:14:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95E196B05D5; Sun, 29 Nov 2026 05:14:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6D85B6B05D3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:14:16 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 531CD1205D1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:14:15 +0000 (UTC)
X-FDA: 85487746470.25.D1F2350
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 761342000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:14:13 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kZzKFnKU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947253;
	b=fYiMuNm1MXHwMbcNiNlAt/vQc/MBhjJr9OFXeo0yid+YPOxVlxFRG/ncHrQkYgf2DNkJIb
	+L7gxjMt2yXBb4YVwc3SGfkksCN7kJagcGjiwcqtT8dUAw0wtRKXMedy9fD08QwJc3cq9h
	aiQxxHH0Y9MBiI4kMBrYRnBnA2lh/Bo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0YelYYqPKeHvW8t5bj2/T+0yXrn8o8+jlGRNtVzj5Rw=;
	b=CQTv1a831j/lXsrRXMPJDek4BSZh48l+PXfKJLhhGiKGRyPaNpa/U+ly3QVi9ibrH2B5Bv
	q0pYZDE1JbVt00lDTGL+aHixuIYc0at1gRUcV/TZ7uQEiLCJ4x/3DWv5Y1tApn8A1W62t2
	3cJ98c3D+aSfFb+vApz9D/GyZnPEF1o=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kZzKFnKU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA3E241891;
	Sun, 29 Nov 2026 10:14:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B31A1F00896;
	Sun, 29 Nov 2026 10:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947252;
	bh=0YelYYqPKeHvW8t5bj2/T+0yXrn8o8+jlGRNtVzj5Rw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kZzKFnKUQUbqbM39/re+13IB4kOZ6mjApQ8Sp0HVCSmPs/Og6iZlu7M309cp63sXg
	 k2EZs0w8USr0Gf7x0qgyW5OiqNfXAZ6s5AYzEDy1TxGerzXv/Hzzs5/Y4Om14Ya330
	 cc8vLoDEr4F6PX1co8pCMfAdQCWQs27VneqhLDntFFVpHsjwWNyUOoq0WcC3YypsRP
	 utbhzQ5tcCn2hdq5Lx/iaS+ncrffTdIMdK27Iu0dNeC/muROvUMhoHEy0yeVTTRptQ
	 4qnliDflX4ECXaIem55a73SahLfBZLYfxhVK78QG5a+W2CArq0uio2fE6rS4SMV5e5
	 uImCrlUf3u7rQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:54 +0100
Subject: [PATCH 23/32] mm/mempolicy: check access under exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>, Oleg Nesterov <oleg@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3507; i=david@kernel.org;
 h=from:subject:message-id; bh=6L9fFdPqcD1tbHGDW/ml6/iC+3h4bew3Di8xHeH12Z0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+oe3vAi55hOSN2WqbYxc9UF7lvp7wp52//4+HHFo
 4p3uSIXdJSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRn0sZ/ilGsotynGMsz/qi
 1XQp6rA9v6T1ZccTx8WO3YpSFnpXU8DIcGjXe6Pk/m83Obeu7D4YbKB7hG9fQFRv2P6tJ/o4WMO
 T2AE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: d6uwkc3f8n111564qun8hskw38jq3twx
X-Rspamd-Queue-Id: 761342000B
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947253-263667
X-HE-Meta: U2FsdGVkX1/HSVbTwDQLLCR+9rOJKlR195O3O0GVc/DEQghDW2RZ6g9KVXhWZg8p+uzm4xycgCo6rrzQaJtN4jjTs9+F+Wy1wRioGVU5zvfpgjXj7m0+D9jJkJEp65pTnRYQoas9eWmq2TTF2hMi8nzU2GGnS85kYVjA/h13vzBU//z+5ut1Zs+DogsKGwIdcH+KWMc3elD5MdKq3BlErDUch7x+rni5t/6T7n9Q9hIICy6tkuU+3xyY97ynpiI2RIsaIcb6Rkvm4oC0M5v3j3+ohODHztc+6WDTMUnMua6lTrvxQodUzJy9ith1Y848YC4Q+nWTUv3GqL5fsQutQbfxsvd6MePrC5NfxbgiFHezlPBjxrKzRRmdFDcrT9uuIML51IdMi6V7urAp81iCSbPXZ/bLA/euUnEk6pciN74rsCLxxtq0wXfrm/AD4V5svpMnbO8weCKcyAh+BKtTICrJGPe8Vtl71BaS6nLNuudtcRGqmLHvMKKFQPPsVCMPYMn0PfQE9s29zr26g6CfoJ8bpENtBVGdUQUKy4VLCGuQK2bQniXGXrbC7ryliUoVNDAFbayUGkeFndua2oBPU47RRGr/iyeyHy35yVI4PZe428fLyxOiJJ+FVml7g+pnGAtPvAyFzuXFyfBc5LtyUN+mYRlu82yROZ2FvX1USXNihzOmg7NAtgHofd7PYB2Rqpb/po+K2dFFBjIzwRy/gx3NMEtm937xLnaCiclVYO6vZEhgAD+IWtNDQvUxOFQ3ZMRf9LMVRTi3K4UhR0GRq5xADn9/zSIVO99m1mxGLe3uPp9Ju5u5tcI7Cx8pEOWJ/9MzkYK5uh570M9jZ2Nf5sb8z5e1yEb1DYA+YKWMjSDsbMVIZCh8YBuRJcCy2OC/y4u6QQkoVMV4VP2GgJpfaU1VF9q+rCfWtuMh0jOQ3rjzgOROByWRgC6ei1r0HO0XuY691fUB/xY6CsJuScs
 7tHhMzX3
 0OYpjKUR7DDulGnfbDVAnfKJPpoNS748/XV0FJgv+fvgA1wpKE2b1DTqhU8rTIlC/9r1DJzJ/O5yL5h9w11j3QZJbZpdRRocoKW3oIgZ7ev4kRz/cZ/9XOCP/nsX/NZGeS3WAjLZHjgy5FUrwe4sMZ4iSQTuGhnxXl8/MafL56iko0MRXr0Ju5cCZyl2XYrqKiq6BcQYKYyTbr3BPtXCfin1dnjgLC1nywyF3AdGs2Nrb1+T9V+MAWcw56AoN+ayX4TWRjo94LYJolnwLAlLXbK+X1xbHJYw3462bo60Oiyer+RjBzY3qcJVkV2bwyBpQGRFkiolj4/oAp2JYTcuyeM5LvTs2CBuWw/joknGHQjrvBP43064pQfg9d5vCq4drEf5zM3dQlBKc+pbFX8ueU+ka/xre7jZfUYj/rf8gJuV2I/n36AcTyFDD0Gkwb6GMkO5KBEKaqhv1EBWiuHTIMCNHqQ/QiwDbq06DUroW2P2AuOE5ivOkeocm+FkysawHm2P2vgYKJt0lYHMETI4XnLSZHRiEIbm6QBrOtN+1vXXQydIb6C3EoR3R6UBlJgj1kKOKbMgre5IuNdtCDckYqxPe3Smrkz1eE6PMXXQAS42rJSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

The access check in migrate_pages() can race with concurrent execve(): if
the target task execs a setuid binary, migrate_pages() can migrate the
pages of the new mm, which the checks would otherwise deny. The impact
is limited, but we should just handle it consistently.

kernel_migrate_pages() calls ptrace_may_access() on the target and takes
its mm with get_task_mm() later, so the credentials that the check sees
have to belong to that mm. execve() replaces the mm in exec_mmap() and
the credentials in commit_creds(), and holds signal->exec_update_lock
for writing across both.

Let's fix it by holding the target's exec_update_lock for reading until
we have grabbed the mm, as move_pages() does ever since
commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race between
security checks and suid exec").

Regarding dropping the RCU read lock earlier, as explained by Oleg:

  "kernel_migrate_pages() calls ptrace_may_access() under rcu_read_lock()
  for no reason. This is a leftover from before the commit 313674661925
  ("Unify migrate_pages and move_pages access checks"), where
  rcu_read_lock() was needed to protect __task_cred(task).

  So we can drop the RCU lock right after get_task_struct()."

Waiting for concurrent execve() is not really relevant, and move_pages()
already does the same.

This has low urgency, as the impact is limited. No need to CC stable.

Fixes: 313674661925 ("Unify migrate_pages and move_pages access checks")
Reported-by: Oleg Nesterov <oleg@redhat.com>
Closes: https://lore.kernel.org/r/ahMt6xyUNnacZU8-@redhat.com
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description and comment ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mempolicy.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 1d999a037d1b8..1f68a463b3bc7 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1981,6 +1981,12 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 		goto out;
 	}
 	get_task_struct(task);
+	rcu_read_unlock();
+
+	/* Exclude execve() until we have grabbed the MM from this task. */
+	err = down_read_killable(&task->signal->exec_update_lock);
+	if (err)
+		goto out_put;
 
 	err = -EINVAL;
 
@@ -1989,28 +1995,28 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 	 * Use the regular "ptrace_may_access()" checks.
 	 */
 	if (!ptrace_may_access(task, PTRACE_MODE_READ_REALCREDS)) {
-		rcu_read_unlock();
 		err = -EPERM;
-		goto out_put;
+		goto out_unlock;
 	}
-	rcu_read_unlock();
 
 	task_nodes = cpuset_mems_allowed(task);
 	/* Is the user allowed to access the target nodes? */
 	if (!nodes_subset(*new, task_nodes) && !capable(CAP_SYS_NICE)) {
 		err = -EPERM;
-		goto out_put;
+		goto out_unlock;
 	}
 
 	task_nodes = cpuset_mems_allowed(current);
 	if (!nodes_and(*new, *new, task_nodes))
-		goto out_put;
+		goto out_unlock;
 
 	err = security_task_movememory(task);
 	if (err)
-		goto out_put;
+		goto out_unlock;
 
 	mm = get_task_mm(task);
+	up_read(&task->signal->exec_update_lock);
+
 	put_task_struct(task);
 
 	if (!mm) {
@@ -2027,6 +2033,8 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 
 	return err;
 
+out_unlock:
+	up_read(&task->signal->exec_update_lock);
 out_put:
 	put_task_struct(task);
 	goto out;

-- 
2.56.1


