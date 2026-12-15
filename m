Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC0A1606A691
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyegddXq
Received: by kanga.kvack.org (Postfix)
	id C32BC6B05BA; Tue, 15 Dec 2026 15:53:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBA536B05BB; Tue, 15 Dec 2026 15:53:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD3126B05BC; Tue, 15 Dec 2026 15:53:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7267C6B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BFD381A03C6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:52 +0000 (UTC)
X-FDA: 85547419104.05.2FA1E35
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2300912000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AyegddXq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368031;
	b=QhklK2DBPZd17qlKve/eH79hA5H3QaUNf6Py30WfmiIroEujlw2UVYPrBCbDCo3YzIli7k
	SYbtVvkX6i4FMAm8sQVgPVQp8Ymtvd76Tf8vrBA1vqxehVRsugoGxw/LgPiXSHbzO+TQyV
	BYP1wMSIBzY1y36GljJbKEVcshheSps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mnc7+8rHPjqXif7HhOGzkaAxvpnmf1YOFPrpZGPyxw8=;
	b=aj8Woh0proJyNija1tagUpHoiQWXUtLr566T0yHZ4uGzI85vR8O2uYRfMybkYQnJO4UPJ3
	VZrRYFxjLZQ/aUX+c4dzyEAkTcWuC8tYMLM3dJvx6LuJCe2OdT+dQHoHUmDSS1d8/5TrPA
	FGpqPHA10YYnQ7LMTn4gJS6U/+dqiYc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AyegddXq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7353E41990;
	Tue, 15 Dec 2026 20:53:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4B01F01808;
	Tue, 15 Dec 2026 20:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368030;
	bh=Mnc7+8rHPjqXif7HhOGzkaAxvpnmf1YOFPrpZGPyxw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AyegddXqqRgBUVDF3iHzZnPMcgsign3/2iWWkZiARohuOYrk+goLi+35n0i/Q2BB/
	 o2t67NhpQ9ZSuRe6xYBP3d0IZgx6t0z6uHBldbyc/6vyYTbGO74yMRUDDyGCxzDFWL
	 H5S8qsz1r3LvvAUT3XaNSXJ02Vvc4ytTFlUxYwo4HdHvU3JVLckH7lWex9dTESMvAV
	 zw6AF4LI8ffI3I54iiGqadY00XfS2Q6u3OnLwMAXDkr1XL+/YcpcxyY2S+9OjsQNH7
	 5ClDaitBAEt9Xt7L2JOZE3kXauTiUBkxh9KW34dhQD/XgNScOZnO6EcWGY/WEvjdcL
	 A1L3733EAzyQQ==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers to cgroup_threads_*()
Date: Tue, 15 Dec 2026 10:53:36 -1000
Message-ID: <20261215205342.1042564-8-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2300912000A
X-Stat-Signature: acz8ugkngqya671zef5tuwcdksz14k1h
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797368030-248826
X-HE-Meta: U2FsdGVkX19ziw1PuI1unjhywUwfiybbaLF6di3qwxl4NZErCUwP4RUZdYFZrzzw7SUEchq68NcbvNvvNd30jZZB2WBWjNBCcdbaveHlOnkNUexvfHOUMaZRsxKDNPA8XKsQ+5/qAYis5udeZ/exYIArr+wB2Q5Hn0aJ8n8OYOZRqhTVebkwl1jxMZjIErEDZbN18hO8Y52TybbLDOyD+M49IotDUXiyXc+Qf6i7HiapyNUkOpEa82qLocogMFxqVojXiq8p5PeV237D2eqJUTs7nSESD1VULo/xBJn6V+goLdqSMcDmCUWchCeL1hjUhCrg3V5LkGyME/JFwoQ5/zRRz510nJ9rv4D5JcFfJVjVDWcVosywnhJoGMrZ5SUAoK2EjIpA9CFs7HlFxsKrmOOmsU6ZTGxBGntLBGR7ntun0oiQbw7VlBZogDyeGVwFvN9mumn915n4Ta9ZaA9n8YxmO2Cnggjo9nOabHhiSAVSMMaR/ZNGtvPDp01Mf/39+Uq5uUKqvlzlfkzf/waaiCHiAcWeA2g4a1+UX0iuqKiTFoRn9dyhjieSURu5knATfiy7HXwvAzOKok2J7MvuOV06HkhdVrQtsU4zzGdM0LJCgIpsF1D+ol4OdDiyBAe0Hb+6sx/9OQ6GhiBIIfJCHilr7OxlI8fqj4goeXRHI0qBQfjnvGivKb9aQiG2Cd5Gq5jXzSraSICaxFmbXk9PnVg99BFZ+x3fv8O0FXbE2vCkMRop0EoU0WUyprfqdek+YXDjhLVyQ4mD7Ko7DbII6LZLxH3pFwmk74S1IOobIxBh+CGWdwQs7QagEfV53Ekqb4qCcmJ/egMgfvKQ5t01PCcbXpGu4V3Gxh6X2rSJ1Ztn3/prY4qCU3pv1PCK9Eqj20UixMksNA01uya6DB7HhhXUdWR9+fkKhXGc83Ui3X0xbd1JUI3tfHA4ck7n9BujO/7CoU00RjpDoo5z2Gg
 D3UuLNMK
 HvQzvBigA5ucZ/2O9W5+2KaB4dEpnjGr826duWcK3tYUbBCN7mp59DggKgOCbsryazXhpCB4G3ksDm8Nvv4wJGGjsnSwZiah42CrjegT0UgV17fBya/z8SYuZKnsMuwLNipx/2PZA4n08aERNkSF84R4s8zf3WDpBP2WCf5rZtU2Ui3fCnmNavffqMZ5at3dhIDYfw8NJ1fsZ3rGQXdro1BCuJnplPXRIV00mxE4zn9Uc0258p/jevmgdw2vDSXNdLOmaoMjFxTVwK4IZGpbl33MV0RcH1UKgM77TM5Vqr3WMmWa4FURU5IVwFeKixNzA7uR699Elyp2bIMXsWfKH/GzG+JpGspxM3P+Ku5QnpBgIXvN3+5Jhx00JhxG+b7lBufjydblAekrQYe4Ma8WvofQx79k+5LvyvD6oTAcsg1A1GwRYnZAXF94apxnr/PwzSqnxK7oB8j4/gh7oiQSUie42wYhlWSQjA5wqLZaGWk34kaHm1G6otx7xjmFS+V0u7AyrEv/SWeWI6hqCl2ypxOolZg==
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
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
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


