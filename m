Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10184606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYTZe/8G
Received: by kanga.kvack.org (Postfix)
	id 36B0E6B05D7; Fri,  4 Dec 2026 07:57:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31B6E6B05D8; Fri,  4 Dec 2026 07:57:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20A126B05D9; Fri,  4 Dec 2026 07:57:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EABFF6B05D7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:57:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 77FAE1C3748
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:57:30 +0000 (UTC)
X-FDA: 85506301860.10.30E67A2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9C98240009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:57:28 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GYTZe/8G";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389048;
	b=eKUSLulM8Lq+iTuX3EPIVEh0aCbMxuj0lALA9UkOoYku021f5c5asbQ2za23PRqtEBKbJy
	zXfbwPvxuUNRZSnib8qVr/gJZFnBobLSHkpofuP0nCmoh2Cv3WqAYk3/PpZ13tpVmsVPYe
	KUci9v6I4Dn/Rkrk6CM4PfyUxn4b1qg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QoVe5LFqrpuD96wmGH26IAmWdfDG45aEGxJDZkDZ7pM=;
	b=ig+bViM+z/khzUVxTT0/3VO5MewNFpBIQlxo7x4gfuf+aOUDiSL2C+4WnfdMoTavoGk5+4
	8q+VqpFJlXACIwsahxHnMOtOv9PrLOMNfCUrQl6mGg7mYGwawZrzcrAzHy79T5rv2lgwTD
	nhd3/VaVje3VC9CpQBGLAvxJIAquDfY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GYTZe/8G";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFF0143B58;
	Fri,  4 Dec 2026 12:57:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42BBD1F000CE;
	Fri,  4 Dec 2026 12:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389047;
	bh=QoVe5LFqrpuD96wmGH26IAmWdfDG45aEGxJDZkDZ7pM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GYTZe/8GoZBid8HUPQG6PP15iKJRG6coCCoah1W4rAvwhZULTFeFV+NvJUpSON3sj
	 rS1jJ/d9wp157aDh44WryrNjW9t9R51PH/Zsxsyf3YwuaCqFElpsuXfGp6Y9PTjhE9
	 JZzwQ/FrcI7Wd9Q+lJ2Bo6de6wkWfqTPy+3VsybI+XUOUaY3Bx83EHc34nMvfKIY6p
	 Y0rq45D6Z3wHa5GDp5rbncu6kzCjIFwEMzWMvyiK6OD+iLK1oYHWMak9Q1T7HAIaK0
	 vLGPNqHX6CGVmiS7ohRsDJzZceobZhj45g4hpFHCHHQjSTRPLo3kfNjcOpGzwi/rAD
	 wt7npihAsXRzQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:14 +0100
Subject: [PATCH v2 23/31] mm/mempolicy: check access under exec_update_lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3559; i=david@kernel.org;
 h=from:subject:message-id; bh=69qCQNLUXRa7v+I04CKYe5s6BCx/sRRpG+MLr4iiZ34=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjOoVTyIdbHf2vuyjPOk55t7zqfcgj+8OnKi2efC0
 yd8j3T0OkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZiI2RyG/9HbYvZvm6VhdPKf
 GZvQ1mOqoXWh+vN3+89a+VCLe9/q578Y/nttDw/XtTy74jbHO85XPEu5j2yuD5pnOc9ks0igX5S
 AHxMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 9C98240009
X-Stat-Signature: 9hy6zu15ri19jbk563horim4jssbmpms
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796389048-152167
X-HE-Meta: U2FsdGVkX1/IEJVYY0JEkVdX5IjQ/6CZs61q8IEERmy9iq4T+Ngr5O57cZbK+6AmlbR8FMGKv66Cj6fCmgi7yfCpDDLLsCYK+x7cXJK2YajURVnfocrrlASIm56kKlYyTBOUA3ZBsXWa/RK+0fMYNzShHhJjjb1ezMFR3Ppq1EnxMjYc5o/u30DLlLiwwEy/oLdN1CNPhDWHgUoq1sA7ms9LG0bdxSy4jcm1zdkJyGxm1Gq2GEvCMS26+M1yN4HNoFnrGGnSaKoNVRJf8j58oMTmaccZZk4j2eF42aeg/Wh69/9BqpUANK4nKI9o57QpqYMpxydlXlNEY/rA9RmKAuzHt6wBavwlkkGFNFzxkZZaZbJuA8v4mKn5DtNrXbTSNprmsThuMD8J3SS3HUG/ShddRiNrwaGNZGh+i18FFK1j5M9Jvq3qYK8yi3gooeeGd9hOUfJjJeROy6IL6IhvkFJ2FiPijLksiQuz0+1j2nU2Qy5iJr+xrQNXk2tlzFW39R46p0zuTZzMpSEbUTcIQPGgLsgWc22cDyOUY59c912/JQIA2ZVzyOEkp6mxM7vbtvBKci3nUsX+rEuB+c3OFMezL1rcoENJtzLHMmJ9wwHprH/fqLVszZbySDAySWpx28xu4ULFGUgoqQQF0KgxZd1FNe4HuUOM+4w6CP9MuMTqBsasFgeXizIbaJzozJnDEn/q3j+LgKxYj1nQl9QkbxAJ+t0Dl+ML8ueHneFEl8XUyoIKzYZcWUPr8Ad7Awmz3JL1SzhU8PNMYz9lIeIatgpt+HkszPwnkHyJJP543lhV0CmAk6wklEN1QLEnVUa6QP4XD40vzWEFJz5v/MDbMtI5QarETXR7ODqslXt73e1wDwsutVAtsVbNXchzIsksT32uPDv2foGZ+BGpxcjGTrl9S3UoF7S5yhlsifsUjycJeE1RwUKfW/XevQqBPiiUcwFW6o3/HaAEWHWiBnU
 JR19qTei
 KPagEfuI1Ua3j1Wt1Wjuzq2TO2rijJBBuzZ1r9XcvU61ZKwCDi5AsN80SHjfPeUbM2UDDFfw4Nib1RXwyudb63YEZj+XF/Ogtb0M60VTY6LgEpJUhhIW2JZEO3HXuFksNYhkV/4eBg+SInX26wnkp2dPzLPqc/hnk3+XFHQ2D7QKWwWiyvcqmHKbUDzCYVeHvIsIRq9SrEqrzv3L6ef5pdf25rFC0Jbd66jIikcsDesv9T7M1oy4r9Xl/xb9AsUskMfiOhUgW6z9tmgTEseJDt5kGcNabusie9FYYUZdh4vXIa8aVKLNuntUONdfqva38BYtXqxOrA3RCdD/rW6Rr7yDZC+ncd6zuHfoMpywCrW822JgLKbkgJ0jWVQE+lzb/T6WIk6Oyuf3EjK0IF/vzQLEDVKSW9h6UdeBLxHPt0p+tILsNjUlqJ3RzNf3ez4Bhf4u8Jn4n1y3I9YfDYIZ34xiuCHMFICPqvTqMJbE0pU05UDmZnOzsKm9/WkDNUfHIZOVGEntlnCum8nU70aw4SrRyWJ25iHEYI916bQ0HCGLR4yThDqe7b0b7UBcABQR7rcseCXb+Hal8ak6DaiU90vTMHfe+6ikol5M7EE4NaN6pzqOcMeaKdKY834Z2fVxYbB19XdQWMUNAN65OssgWXCwf/xdHixqPwaPbcotBLcy9ZAA=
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
Acked-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mempolicy.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 9e4e8ecd7e69a..8c1fe94a08971 100644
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


