Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2DA0606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyaR0NuT
Received: by kanga.kvack.org (Postfix)
	id C95EF6B05B9; Fri, 11 Dec 2026 20:30:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3E906B05BA; Fri, 11 Dec 2026 20:30:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADFE06B05BB; Fri, 11 Dec 2026 20:30:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8B17E6B05B9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:39 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 24D2740C2A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
X-FDA: 85533601398.20.B28DE74
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7F1FE40007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:37 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hyaR0NuT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039037;
	b=ycSVYi7YYs6NrJlqrRWsBLHn08V5fLKJfkWzcy6PzY4eqouOeQyVXklaOIw0Cc6WBAq3P1
	BaSgZ3YXC5nHdVjvhN0++2zs50/MgpHQRRQTgbw/M1r9YecXxmqtqZzj2ST3n8uDyqkRiE
	jB8+bEIKiMQnv4ES1+NNZGJT4opEoE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lZEVeRMY53egdTIc4vd/FmKqjhqr2uE/w2Q1RiLwiSo=;
	b=Xfrj0GMBI1T6tTJgjr6V+xtT8OcT5PAWmRR3SkEpL2qBWHKrWbjQQGAgImndqWvpF/r7xZ
	mAX/+7KxUf5crYVuEF67xLw7XghjJdIar5jbOwZuuxX3hF2VJHewcGwHmDDuj3JXNoi3vl
	ijBsRPQ0Fxv/GF6sy/oWgwrVbh9iCpg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hyaR0NuT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 022AE61E01;
	Sat, 12 Dec 2026 01:30:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF671F01566;
	Sat, 12 Dec 2026 01:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039036;
	bh=lZEVeRMY53egdTIc4vd/FmKqjhqr2uE/w2Q1RiLwiSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyaR0NuTzH0n5siouUZeO1QzalwYCOJX5aQBbmchWcvz6GQ90RWy5tf8Z+J8GFAhD
	 NsTBt6Eamcg7CmvinxNo3oMzcTfmtBgWfJ4HYzAK6AG39fys7nBu7v5fueA21ArR5H
	 hWrfda5fScaNGLDT0Ouijn1gfMAJspbm6Lf0yHjsu+DWLKQxGqM9mQdqND8FxjQ+qp
	 JjZel9DoWyIVyP20Agf8yelrfnJoDinmCbPO9bQFVbW96WaKCvgVOaIACk2w3bCn5B
	 JPRxqpeNPRFQIxLJF5nWEUwo4SxQy/uaBcgTs0ntiOY3BHmoG/UxvPqWqO7QCAzAz/
	 DAvMus1rvYxFg==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers to cgroup_threads_*()
Date: Fri, 11 Dec 2026 15:30:22 -1000
Message-ID: <20261212013028.2105011-8-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7F1FE40007
X-Stat-Signature: 8pssus6n1ewkqu34nkad6bu8a1t1h7bo
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797039037-583834
X-HE-Meta: U2FsdGVkX19/NbaOdKGYhcUg26Gcqh6iRuK1R/6yn0E4+kTiDatoHqL1i7oc1Jemd/wePEtO4Tnj0BvZO8HjMaVHS4eWtwlx2MAvtxiaBvFEQyj3tztn2X7OsSpC9MGrTcKP+ZoBe/ClPX7GnvfBcjoTkH88WIY1l5wtoDfi0I/rWJMs4349+iZycpGYoxmbjZZk7VTzxAc6jGimd+huaZNLqDT9DgB20go0tybXVLTAOJZ5OTAcnQjqjzmEwHUHFRqDm224yr5drIrSTPy/445hmggYRhLv0ExKk2X2rBMqWl7GGb+Tcceo4zlGb3a8YHMKESCxXq4+p/hs3QOhLBKjUpxMIYOnt6T3tY21QBAJIigqWgJHOQ4vh65yOy8q6LxeeSpErAVxbN7yDLRbAxHf6tUlOhjNmwnb6R5KcSxCzo4/kix7Nlfl+Unk6HLCfZPNiEHdcLb6g3q+OfzZTq2wJQjjByk8UTs2B285X2GD2tFpU9k996YcdND3oHdmTqdsaT5+7CJKpHhqDHY2hwBMr+B2Z3EmJASTCfGVLJ1gzSJS5Gw4XtFfsBk6pwVfLh96RXSCB86IVmR1SCeZrBlTtQvP+Yeuwiwyingz3wC7m2gJJg3BtFiYcbGgh+BwUcBxw+LL2y0UWJdvim2av9kHGqHHPMs+77eg4+Bbqv1tPup38TncmIFk4ksCAbFyuqb8cNn8qVTBh+eX/irhsaIfhmAnPEW6tnQ8aQThgVLmg3tGzgxjwwk62G/AZQhZOGV7qcWzfhzucrcaoRxtG1w2jv7s9giPLsfmxX09V9rafnUBpc9Qf+p+r2KJTqg7PLZ6B9e7Hu8D2QH2GXfXGEYV6Wit0pl/uBtNCfBUCJZH+1KEZlji3XdWDnYBZbxZQnoLX5fDk89aGS6z5+qKqIafsb5g4dQBLbQhHhGSNBzyQaZPqCjdMKn0f19nQPwZNEdr4W3YCbt91RIj4Mo
 CKJk0l49
 olECnn5XCISgJcYNKbJGAXCIqqzVPgnIinXpPsWnuwgX8n1k7uww9+ZI4bDJJtkJSUN97WSkYVIk4LDYaM7q8Eb9hjnU0ASTWGIlBFDMb1mP1fauFUGD1VpCvHqGJ95tZvxh6FniiPScgO0teOlFvEQtgAGlSszq4BJ7OcbLtwMRIBVGylBLgxkd7mYpZUUE48Vc6AVVrMfqZDqsg3JefEXAi47Ws56BKXyckGEtTHix/7GewFWkfRfP/HASE0W7u6sQ8IoF/N0p1bvc8c5Vb0u4oQ4KnNESeOifLDcC2NhsKGCnBOGqEUtgdjMUUfI3ZaH3y7L/Ajf5nIxnlVJABZxFZ0sdmSgD10D+hbZZya178GlC4PnwKkWwykXc2N6VK7SXooN5XycXWfcVxGXAJViYCKYgOozKxg6FJT8ZlDB60HmuHQIBcGmfNwHvuSWqZJ3z5YZnQYhKnzV+MF0ECdTHZeutvW0MjqFh72KmQbT+4fDtVSvEEmIR7/fRBPveR/Akq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.procs and cgroup.threads share the seq_file handlers which walk
tasks, and they are named after cgroup.procs. Rename them to
cgroup_threads_*() to prepare for cgroup.procs getting handlers of its own.
No functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 kernel/cgroup/cgroup.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index d5618f6c5552..a6816c01550c 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5635,7 +5635,7 @@ void css_task_iter_end(struct css_task_iter *it)
 		put_task_struct(it->cur_task);
 }
 
-static void cgroup_procs_release(struct kernfs_open_file *of)
+static void cgroup_threads_release(struct kernfs_open_file *of)
 {
 	struct cgroup_file_ctx *ctx = of->priv;
 
@@ -5643,7 +5643,7 @@ static void cgroup_procs_release(struct kernfs_open_file *of)
 		css_task_iter_end(&ctx->procs.iter);
 }
 
-static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
+static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
 {
 	struct kernfs_open_file *of = s->private;
 	struct cgroup_file_ctx *ctx = of->priv;
@@ -5654,8 +5654,7 @@ static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
 	return css_task_iter_next(&ctx->procs.iter);
 }
 
-static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
-				  unsigned int iter_flags)
+static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
 {
 	struct kernfs_open_file *of = s->private;
 	struct cgroup *cgrp = seq_css(s)->cgroup;
@@ -5677,7 +5676,7 @@ static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
 	} else
 		return it->cur_task;
 
-	return cgroup_procs_next(s, NULL, NULL);
+	return cgroup_threads_next(s, NULL, NULL);
 }
 
 static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
@@ -5693,11 +5692,10 @@ static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
 	if (cgroup_is_threaded(cgrp))
 		return ERR_PTR(-EOPNOTSUPP);
 
-	return __cgroup_procs_start(s, pos, CSS_TASK_ITER_PROCS |
-					    CSS_TASK_ITER_THREADED);
+	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
 }
 
-static int cgroup_procs_show(struct seq_file *s, void *v)
+static int cgroup_threads_show(struct seq_file *s, void *v)
 {
 	seq_printf(s, "%d\n", task_pid_vnr(v));
 	return 0;
@@ -5824,7 +5822,7 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
 
 static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
 {
-	return __cgroup_procs_start(s, pos, 0);
+	return __cgroup_threads_start(s, pos, 0);
 }
 
 static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
@@ -5845,19 +5843,19 @@ static struct cftype cgroup_base_files[] = {
 		.name = "cgroup.procs",
 		.flags = CFTYPE_NS_DELEGATABLE,
 		.file_offset = offsetof(struct cgroup, procs_file),
-		.release = cgroup_procs_release,
+		.release = cgroup_threads_release,
 		.seq_start = cgroup_procs_start,
-		.seq_next = cgroup_procs_next,
-		.seq_show = cgroup_procs_show,
+		.seq_next = cgroup_threads_next,
+		.seq_show = cgroup_threads_show,
 		.write = cgroup_procs_write,
 	},
 	{
 		.name = "cgroup.threads",
 		.flags = CFTYPE_NS_DELEGATABLE,
-		.release = cgroup_procs_release,
+		.release = cgroup_threads_release,
 		.seq_start = cgroup_threads_start,
-		.seq_next = cgroup_procs_next,
-		.seq_show = cgroup_procs_show,
+		.seq_next = cgroup_threads_next,
+		.seq_show = cgroup_threads_show,
 		.write = cgroup_threads_write,
 	},
 	{
-- 
2.56.1


