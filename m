Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEDA2606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4jrpAeK
Received: by kanga.kvack.org (Postfix)
	id E42896B05B3; Sat, 12 Dec 2026 06:37:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF3516B05B4; Sat, 12 Dec 2026 06:37:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D08D66B05B5; Sat, 12 Dec 2026 06:37:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABDA96B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:37:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3777E1C46BA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:37:30 +0000 (UTC)
X-FDA: 85535130660.06.3CDBC79
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 80366C0005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:37:28 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F4jrpAeK;
	spf=pass (imf28.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797075448;
	b=AS6a8kRM8V/PfXRxo/vPH9b/X9wiV5dGyUCTuK0R9pTOXESX4ZiCnulwKDYcPK+ipCAfmG
	FYAxsmiPSFg2I08cRFZBlnIkBlqQcC8SXmpeVJAlfikiaNqieHTORPTMWvwQ+ZmKaaH6I5
	/M9eZNsBu3oHJn5lFHxYAoEBq9G5ZjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797075448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bOwHQUX2Em+ruafxEoywNvWC0ITwz8Rdvfe4mxxcoVg=;
	b=wQVqxa98pL4Kiol3rEI5dApJ2j2hIlu0eyOU7/uukmAWTJlwoapuI+VZ9ZJQ3qk6P525Qw
	crYYTl1abPH2jiCv9HJKaAyMC3BV5WbFKS3pBBBFTdXHDtVcfCWYV8zKXkvZ4gtpty6kOF
	nn6aojWcKkAT8e5iVzGsD4o1S5CcvT8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F4jrpAeK;
	spf=pass (imf28.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 77C7A40846;
	Sat, 12 Dec 2026 11:37:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306961F00936;
	Sat, 12 Dec 2026 11:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075447;
	bh=bOwHQUX2Em+ruafxEoywNvWC0ITwz8Rdvfe4mxxcoVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4jrpAeK0gsTTmiozSXZZLGPv2/kegpqZkjjPUf9O9zF/0RezTBSBP+4OF9VVlniL
	 DVCsa2wXqF6T3U3TOORV4aOV8rDVNCZy+CZU2nqParvUoDdmAXx7socnliIvdklokw
	 nj7hxk+qOTarybwuW4VagcBAm5bspa27NBry+9YXEgdj9KrT8Y9Gqhk1aD+iOS9ot8
	 0nAI+C3LcvO8n7UmcSjlIIEs9Sz4qHomAWiMzk1nlAZW3jMiYaqlzuRH6JANJGUbP0
	 Y0qGCdFtkhkMgpRNNMyRbw29eu+8kEa4EbNg3TG/B9hPtswiQm97sb8fNgZjIZ37f/
	 XHdsqthYxGEaw==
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
Subject: [PATCH v2 10/13] cgroup: Show the cgroups of the process in /proc/PID/cgroup
Date: Sat, 12 Dec 2026 01:37:26 -1000
Message-ID: <20261212113726.2771882-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-11-tj@kernel.org>
References: <20261212013028.2105011-11-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 80366C0005
X-Stat-Signature: secm4sr7o7ms7mrcesohwbydxipj4ehy
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797075448-32858
X-HE-Meta: U2FsdGVkX195/LNHUwqbteKRQw0sxN76AfCBgBHMxPnzNHibgW+cHdPheNXvq2hE30o7b9kblSSYm/T/Z5/k4/y/rm5BW5OBDXPuZasmWFx6VBliGB31jse/rQbQ2F9OyjjqtcB9j3cMcx3j37fq/g0hzimj1fOXYG6Z/ptv0lhet304JR8Xo/eVpngTpoYIPfnIegfNv9Pu3POClzpjbJ7Fh6sWsueYCz4kTBCCkdiq/4Ro8Tjmy0CmagmSZUGXm/Tolen4A7Z/PmRU8JWxxoRrsjArJ6AzUgqadFg2WQ9jUhXPAigTrArf0AhW++LZ9+cz+e5yaIuVanyjzEH9aafmkRFmXKZer1BdW4AiLy6/MLL7KvKLc58lCH5gROzg/VnbQEbU7QIvFsAR4h9d1bXM6uYMfYspzSQAaryOy5VxLFhHwL7JuGl71dtds/ICr2YbGhbyCbWp9Okk01Fx9RCKUJb8528wb49uYzfXUO8jyc5DjhiPAZ08jYWzxbKvfTeMA4ZRfsCo1O0ZzXTnu9tTh/68fdLwQczcZ7r/X9et3di/crjWI8l9gGDcIAGMPZYZ8SFROUC29HahoUSV2DrQOmmPHut4/FnC8e8tVQBV9G+dd3aDa8Uf9dQfM73tboaEsW2w4p6oASj5A7hRp1QBFwp9xl08Sdff5ISFK0rJ4WA0gzEtPAR5Y9GCHvuJBdLw24p0Wy9EMxZD2EfFn0EszOmelm1OrjkMzMolOuUt/66tWT/QzEZwG38k6eQG1duSWQyEs6ej2ilMfBfNBkuxxnDVnQG/kGWSHhlOGIoj2OIKWLxTYZysG6cl4adU+X21tRcjfegnOcq4ayDfziwUgNP2vaK3qtyuB9yNg0PNJvBCopy7oKPVaWFbOtl1LDJpUKubvNNtK8ruS4bhzIZfC+Ionto0V04cAPLSjvgKrBH+L7QtOEYN1jopqJuo7oBeJiY/NYa0ErcDcg1
 asW7EKEF
 YM4RcunSnHnw1VX8kshoIjUU9CH9hY2/HrMrpEB1mY4VrGHN2//BO7vIp/kn7g/6tvckWMr1wmUSHTtUBLLNStey78kenjSkwTpYw8WHqkxwH4BWUswwmaa4bu5F7V7ZkYRXVLMTnDTZIiEROPOzWeTAwGOEk3znrhH4czRUC+Nwwz18Q54sEBdYFgla/PR5ts+kSSUgZB6oe6/KMjdH4aiyk2bZVuo43NXrSnbn/sV6696CVjh4GDFsLfQo66RG3LaqSLWt3Yx4Jecr1tduY6fJieAvuVl7+GvrXZ6qHqvlPHmzkfZVzHQjGFpzHsDlQ19rQDUvdNVwCLgNGXAwWs7RgkEh1wvVHZ/svpiKaZRhRf1yalJgVtGuHZwfA7CsVMtY1pKfYqzafdCIA65H00iNWhC3z1wMH4bTfh4fDcijP1H38AhIiqiRVhe12XfKl/+8Ds+4WzOQEEIf7cPpnbIkNew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

/proc/PID/cgroup shows the cgroups of the thread group leader. On the
default hierarchy, that is not always the cgroup which the process is in and
cgroup.procs lists it in.

- When a process is migrated after its leader started exiting, the leader,
  exiting or already a zombie, stays in the old cgroup. cgroup.procs now
  lists the process in the cgroup it was migrated to while /proc/PID/cgroup
  keeps showing the one it left.

- In a threaded subtree, the process is in the thread root while the leader
  can be in any cgroup of the subtree.

Show the cgroups which the process belongs to. /proc/PID/task/TID/cgroup
keeps showing the cgroups of the task, the leader's included. Nothing
changes for a process with a live leader outside of threaded subtrees.
Document it.

The same applies on cgroup1 hierarchies, where it only matters for a process
whose threads were moved to different cgroups one by one.

/proc/TID/cgroup of a thread which isn't the leader keeps showing the
cgroups of that thread.

v2: Show the cgroups of the thread for /proc/TID/cgroup of a non-leader.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 Documentation/admin-guide/cgroup-v2.rst |  4 +++
 fs/proc/base.c                          |  2 +-
 include/linux/cgroup.h                  |  2 ++
 kernel/cgroup/cgroup.c                  | 37 +++++++++++++++++++++----
 4 files changed, 38 insertions(+), 7 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 0c4f50e19aed..58d5593329c7 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -401,6 +401,10 @@ and the writer needs write access to "cgroup.procs" of the threaded
 domain cgroup. Threads can be moved inside a delegated part of a
 threaded subtree through "cgroup.threads".
 
+Likewise, "/proc/$PID/cgroup" shows the threaded domain cgroup for a
+process in a threaded subtree. "/proc/$PID/task/$TID/cgroup" shows the
+cgroup which each of its threads is in.
+
 Only threaded controllers can be enabled in a threaded subtree.  When
 a threaded controller is enabled inside a threaded subtree, it only
 accounts for and controls resource consumptions associated with the
diff --git a/fs/proc/base.c b/fs/proc/base.c
index c9aebee0a338..4eb5c703a667 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3705,7 +3705,7 @@ static const struct pid_entry tid_base_stuff[] = {
 	ONE("cpuset",    S_IRUGO, proc_cpuset_show),
 #endif
 #ifdef CONFIG_CGROUPS
-	ONE("cgroup",  S_IRUGO, proc_cgroup_show),
+	ONE("cgroup",  S_IRUGO, proc_task_cgroup_show),
 #endif
 #ifdef CONFIG_PROC_CPU_RESCTRL
 	ONE("cpu_resctrl_groups", S_IRUGO, proc_resctrl_show),
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 9ee92daf6c9f..e6c15e904bd9 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -200,6 +200,8 @@ void cgroup_file_show(struct cgroup_file *cfile, bool show);
 int cgroupstats_build(struct cgroupstats *stats, struct dentry *dentry);
 int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 		     struct pid *pid, struct task_struct *tsk);
+int proc_task_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+			  struct task_struct *tsk);
 
 void cgroup_fork(struct task_struct *p);
 extern int cgroup_can_fork(struct task_struct *p,
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b17fd0dd13dd..2ff432cf4e4a 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -7188,16 +7188,16 @@ struct cgroup *cgroup_get_from_id(u64 id)
 EXPORT_SYMBOL_GPL(cgroup_get_from_id);
 
 /*
- * proc_cgroup_show()
- *  - Print task's cgroup paths into seq_file, one line for each hierarchy
- *  - Used for /proc/<pid>/cgroup.
+ * Print the cgroup paths of @tsk into @m, one line for each hierarchy. If
+ * @proc, show the cgroups which the process of @tsk belongs to instead of
+ * @tsk's own.
  */
-int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
-		     struct pid *pid, struct task_struct *tsk)
+static int __proc_cgroup_show(struct seq_file *m, struct task_struct *tsk, bool proc)
 {
 	char *buf;
 	int retval;
 	struct cgroup_root *root;
+	struct css_set *cset;
 
 	retval = -ENOMEM;
 	buf = kmalloc(PATH_MAX, GFP_KERNEL);
@@ -7207,6 +7207,8 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 	rcu_read_lock();
 	spin_lock_irq(&css_set_lock);
 
+	cset = proc ? signal_css_set(tsk->signal) : task_css_set(tsk);
+
 	for_each_root(root) {
 		struct cgroup_subsys *ss;
 		struct cgroup *cgrp;
@@ -7215,7 +7217,7 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 		if (root == &cgrp_dfl_root && !READ_ONCE(cgrp_dfl_visible))
 			continue;
 
-		cgrp = task_cgroup_from_root(tsk, root);
+		cgrp = cset_cgroup_from_root(cset, root);
 		/* The root has already been unmounted. */
 		if (!cgrp)
 			continue;
@@ -7267,6 +7269,29 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 	return retval;
 }
 
+/*
+ * /proc/PID/cgroup shows the cgroups which the process belongs to, see
+ * signal_css_set(). On the default hierarchy, that is the cgroup whose
+ * "cgroup.procs" lists it. It differs from the leader's own cgroup in a
+ * threaded subtree, where the process is in the thread root, and when the
+ * leader, exiting or already a zombie, was left behind by a migration.
+ *
+ * The file can also be opened with the ID of a thread which isn't the leader,
+ * and then shows the cgroups of that thread.
+ */
+int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+		     struct task_struct *tsk)
+{
+	return __proc_cgroup_show(m, tsk, thread_group_leader(tsk));
+}
+
+/* /proc/PID/task/TID/cgroup shows the cgroups of the task */
+int proc_task_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+			  struct task_struct *tsk)
+{
+	return __proc_cgroup_show(m, tsk, false);
+}
+
 /**
  * cgroup_fork - initialize cgroup related fields during copy_process()
  * @child: pointer to task_struct of forking parent process.
-- 
2.56.1


