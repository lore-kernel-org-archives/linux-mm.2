Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B1A2606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AwD2eHFy
Received: by kanga.kvack.org (Postfix)
	id C4A8A6B05C0; Mon, 30 Nov 2026 12:35:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C22556B05C1; Mon, 30 Nov 2026 12:35:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B11B06B05C2; Mon, 30 Nov 2026 12:35:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 234976B05C0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8720EA8959
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:03 +0000 (UTC)
X-FDA: 85492486086.22.2902FD7
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	by imf05.hostedemail.com (Postfix) with ESMTP id 72A6F10000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:01 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AwD2eHFy;
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.2 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060101;
	b=58c1yx4aQsHK15a3UNuFnWG8ac5AWmby28Mlyj0PzRobjfdn1C8R5tXJpu8ssY5J3NlsW/
	WyJkVmGKmnnb8hrfZpSAJY56l2qZJyVJzMEVLLjNqmcilYOJYGvKe5lgUee8MEFw1hgse5
	59E7DR4TEUO0Sx56RGosd+u8zedZ2lY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q6xsCXh3Edo3yHP608x4QQK5aJkHu1gEW/cnYWfUH0Y=;
	b=jyFMt27yKTxNDPj4rN9oskoLcpoWH4Z7YGyCziNUH771oHEnpOyXaJ/OPnN2fI/TVfAZoF
	BAxRfhfCEpzD0LADI+jxafwqpb1EmTjyMDrHBV1B4jv40a3A734Roe09GJe2hRlTkb9DwI
	JsP+nTTIACf6/1AWs/l9f3/2LmY4VaA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AwD2eHFy;
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.2 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Xf6FwqTBTwzDWq80cX8utrMecRH7Qvzoi6uT3XIvuKQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060100; v=1; x=1796664900;
 b=AwD2eHFycuVFTfDMDiyd46jBvIh+YTUOnXroXcvsXPznnQKtfp7tqZmZRAlWmSD+WLqGs+Jq
 R7o6cZm1ZmI6yPRiQqtOv99SkEz2KEjgxoFyOLUXQeT21QtPBtU5QveVsYAMFVsW6ppsSRRMCkJ
 kW6XODZ39GDnE544Iq/hKuHA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5b1c4136f0b55a03;
	Mon, 30 Nov 2026 17:34:59 +0000
X-Mizu-Trace-ID: 5b1c4136f0b55a03
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Qingye Zhao <zhaoqingye@honor.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 01/11] cgroup: don't lose a task in css_task_iter when a migration fails
Date: Mon, 30 Nov 2026 09:34:15 -0800
Message-ID: <20261130173425.4117363-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 72A6F10000D
X-Stat-Signature: npe6x9k91athtxsfhce74qcoqxkq56df
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796060101-598466
X-HE-Meta: U2FsdGVkX1+9OMwvkCjAAaxxEIrRvTiV/ho9uLZ5waEFXOMDgfrbXv2+xAUhE3eJqVGvRq9TjolZZf4AYglF3WU7LOvBXct3cUoXAoT2ErGGzkOLXDBkJrMfsiST9/LniK9fTHJwbbwwRzs0DDdGUWecEHKZ108wg87LjQknGHVYk2bs64nJYboGJPLAhidjQuW+E9UFjSpMb4hCdHRI5hsTTIszyxk9mJBEr5h6y7US60uWO36vYwNA5cjsQnNfyAoQlG8UH1aFT1bmZK2i5CtejbeSQVEvsfji5BUCoxCUV8N53wFOUdfjzzLQJviCuVlK/UwAQE6XKkIrFpXQRjqdey95z/ARIOcTYaEVtE5+ZrzIyCKxEtyDQV6+YpcqUaaLzJZKr1KqF/HoQ3F7kSkzjf0JA4fjktfOZQCzwU9lD1OhNtfXcEV9Rz4OKpqtp8tVpFJYjo/hrNxreJuZLjIDqBWBxo7bFytrRRzIMYiV5Las/kH6VROxcYj9aP8e/VS3V/SQzIzLSc4K0ur/vSk75+y48NNbxvZmdb2kKxGGQbCUsU5TVIcKEs9CoSXtMTvaS2d9FKHv439c+IlxTdCs/HjQhpLIe/SNkz7XYrP+p7iLSFXha0QFOjUrUZZrAxXM2Fxjzs/rFRiFQlAvpemvlFzJ4cnHtWqAVRDBii6ryIOPK/tPXAjaByjdc+TxEeytIRfSDm5Mkw1HBkCYPN3gXpUka4bVpT24sUR+MLlwOhvNXSkWkpLfOcAtaYLYsW8QycLUFJ7CLibsP4s6epFgN3LPKEKfRwoH04kcFe+EFZAsEUSJNDLfPIZAE8v6bzMQhGqpC/MVJBlmAlkq3b72cetX1bO6Uv5IT73/hw2KF0q3ThfR42F5CIJdxsrNPAyzW3Zhfjg41wkZ3dT7VcdSGkK/t3aRqu65bt1CuLenhsnV5GnZhG5reSapIcZhhZIAFLKNx0+Bk1NmrI4
 cfCADXwH
 ZcaypSDkP02s9fweQ3A/ShI4ov70iAT92V6+/ebgGeaj+liSwQPQ0AyS6QKu7TwGYWh7Y6+gtCyQn5e9qdsn07PsqmpzTdGu7cWvvGnECBSmLtPkZgljPndXUcRxC/nz7+teZpwMnqb4s2IajiC2CDwQH7UrqjRTPe9qOBDOC6RFLUNH9M5lebZPmik1U5LgGzdKyK7IGJ2kjfZsd0EKteG6CuWYeIXQOwVPyAnI6EfegVuX0f57I89TpoZSaTrIemq+BZnyA+b4LRAjR13b4vKAJVH0wHgrmeAx/aNad+8/2NDF7JupIQO1Rj/obSwK4OGw0vhngctikyVJ1PyCKyC/ZMpwAyXo5UZapFCFYx444HYQT0hHwYctaKCsPYS36DhmuuHWctxOnxrBNmfB1hw6fF7FwuN8Bv2XhKACar4/4rYx8sKWl7FY/58OM0yLtrubtBQMA2+bb/EupDMB0dDcyFMHWxMmeHo9YdPz7z/yKRZS60JGmH8nbupnE1YJ45f0vOSqmAXotF7Lp8pqxAxDTbE5rCOx6K5RfXVRuoljvGymzYLzFmBwA+WVlJfOqZran
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A cgroup.procs reader can miss a process that never left the cgroup.
With processes 148, 150 and 151 in src:

  read one byte of src/cgroup.procs
  echo 151 > empty/cgroup.procs        fails with ENOSPC
  read the rest                        "148 150", 151 is missing

Since commit 5ee01f1a7343 ("cgroup: fix race between task migration and
iteration"), cgroup_migrate_add_task() skips an iterator past a task
before it moves the task to mg_tasks. If the task was the last one on
->tasks, the iterator stops at the head of ->tasks and goes to mg_tasks
next. If the migration then fails, out_release_tset splices mg_tasks
back onto the tail of ->tasks. The iterator finds mg_tasks empty and
moves on to the next css_set, so it never returns the task.

Any task walk that doesn't hold cgroup_mutex can miss a task this way.
cgroup.procs reads are the easiest case, because they keep the iterator
between reads. A ->can_attach() callback can fail the migration, for
example cpuset's for a cgroup without CPUs.

Point such an iterator at the first task that is moved back. The
iterator can then return a task twice, which a migration to a css_set
it hasn't walked yet can already cause.

The selftest added later in this series fails without this patch.

Fixes: 5ee01f1a7343 ("cgroup: fix race between task migration and iteration")
Reported-by: Tejun Heo <tj@kernel.org>
Closes: https://lore.kernel.org/r/a6553d7921f3f47b7b890bfd232de644@kernel.org
Cc: Qingye Zhao <zhaoqingye@honor.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/cgroup.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df19241772..a5a7395dc5b8 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -865,6 +865,35 @@ static void css_set_skip_task_iters(struct css_set *cset,
 		css_task_iter_skip(it, task);
 }
 
+/**
+ * css_set_splice_mg_tasks - move the tasks on a css_set's mg_tasks to its tasks
+ * @cset: css_set of interest
+ *
+ * The tasks go to the tail of @cset->tasks.  An iterator that is done with
+ * @cset->tasks and is about to move on to @cset->mg_tasks would miss them.
+ * This happens when cgroup_migrate_add_task() skipped the iterator past the
+ * last task on @cset->tasks and the migration then failed.  Point such an
+ * iterator at the first task that is moved.  It may return tasks that it
+ * returned before, as it may when a task migrates to a css_set it hasn't
+ * walked yet.
+ */
+static void css_set_splice_mg_tasks(struct css_set *cset)
+{
+	struct css_task_iter *it;
+
+	lockdep_assert_held(&css_set_lock);
+
+	if (list_empty(&cset->mg_tasks))
+		return;
+
+	/* only a skipped iterator stops at the head, see css_task_iter_skip() */
+	list_for_each_entry(it, &cset->task_iters, iters_node)
+		if (it->task_pos == &cset->tasks)
+			it->task_pos = cset->mg_tasks.next;
+
+	list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
+}
+
 /**
  * css_set_move_task - move a task from one css_set to another
  * @task: task being moved
@@ -2851,7 +2880,7 @@ static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)
 	spin_lock_irq(&css_set_lock);
 	list_splice_init(&tset->dst_csets, &tset->src_csets);
 	list_for_each_entry_safe(cset, tmp_cset, &tset->src_csets, mg_node) {
-		list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
+		css_set_splice_mg_tasks(cset);
 		list_del_init(&cset->mg_node);
 	}
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta


