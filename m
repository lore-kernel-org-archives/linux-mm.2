Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1BB3606A692
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csQbRPpT
Received: by kanga.kvack.org (Postfix)
	id B46B56B05BD; Tue, 15 Dec 2026 15:53:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1E296B05BE; Tue, 15 Dec 2026 15:53:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5BB66B05BF; Tue, 15 Dec 2026 15:53:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 449A06B05BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:56 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BEF7080783
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:55 +0000 (UTC)
X-FDA: 85547419230.08.79A8987
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 15ED2180012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:53 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=csQbRPpT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368034;
	b=SbgeeVe1uhowDAxgAY9KBqIqUJPI5LF/+uMSR4kM+PzUqLWHmtIyCBy/xV6YGCc1VW8y4c
	cRfFdPll9dnCBdHaOlcI6qSNEmROy/eHSnsWOeMxjHYReXqqSN8Nqyl9O8cxNlSQ3h2twQ
	AdUf0stu2pLbsH6ZafyRy643Juvc2Zw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5sAM3V39pVYVj8GAy1bEkCRJel2RMfRQrjVhhi6uTM8=;
	b=IIswPFmZU+oC8m4OnJa3ErmyZdlDnegiSIC5n6dx2ZZ+Km1VshF/XJpF7KAnAEXHzaMsHI
	o37aRcsb/caEHpH5DnUUva5JPVjY9l+rOwQwl7zo1pzqdVq1UhZ1NxJ2jSECryt8nfJ2W/
	8yBQWffdMvbBijuwXxr1lPImIhV31YY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=csQbRPpT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CAA762354;
	Tue, 15 Dec 2026 20:53:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C541F01570;
	Tue, 15 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368033;
	bh=5sAM3V39pVYVj8GAy1bEkCRJel2RMfRQrjVhhi6uTM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=csQbRPpTpqS4LHXwIgsJgcrec5Ahf/mnd5Wb8ZAXUKnLwaV7C4n/JSNWxM4Fvh5wd
	 21oCKPrGo/I1zZcarCNqGO4EaB7swPc4itV4llUPUqebVhYN+orwOLdMd3jI8N1GAD
	 OpEosvE6cRuq9i+diveCWCnABreLF1gKyCnUFs5MjnCClFUYpBPX3Sl455b3PdMCsO
	 t2qrwsTiw3QPOb8U+M9iuvv/FpuCM+g389w/1fUmSTCf/6nxBMZBe3Wr4T6V4ET7TN
	 +nTHS5xIpcEv6hc2ltmvbsenceuWgjyo5lUBCMbdH/BWmW5Lq8RwZAWHIQlVtRAVdc
	 lhtFMpn0flkxg==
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
Subject: [PATCH 10/13] cgroup: Show the cgroups of the process in /proc/PID/cgroup
Date: Tue, 15 Dec 2026 10:53:39 -1000
Message-ID: <20261215205342.1042564-11-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o1k1chpihej5ipouwfmmbdkcs6m66e41
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 15ED2180012
X-HE-Tag: 1797368033-321754
X-HE-Meta: U2FsdGVkX18RuVYwv2ySxcpCi1gWprSrDgsDqW1PZSsCSOJFg6K87DBMnPgzfopsztKQKOyPjwsstEhV0k37v5JVp7lAeeONmtVjRxIjC8XSYCTdqhTo5WCOanFTpMTzAsmqseVQpEb+PP6jcTf2DYAu5vilsnvtVwOV7ym62HhaZ1QOuvBZUuWBb167188CeXHynb93bGzQRHA3Rc9/Hp5CGeswUbRyJxpU3uCqjMjNxN2Et+SX+GrqE/m0zH7qdGTKUGvzKydIfRECNn/cwUaDc22qoZTNvvjOwMi9UrWkbmcuDGmazX+0+dHWgiXbAgBF0G+z8HoCnZAswvAabuxIsX31Elkue4B+K3xsWl7vZeItaHbx+Tssw33cP7c4wfU9BqihvEUlvLqvX7nfums80wL+XjTpXlMcO1x0ZwUh7hJn3ih9bgSSgItVr3IpPLVJ8D97u7drkR1gKxMeTgKcMsLPec+arzNET+sQcH+1fMQwJ0V2aB6jrNMfaQon4w2G1SPb3uAbw82GB9q34Vu5kw2crMImz6/tG/yQ0LYz/1gCJ/jp8T01PmI6w+Hpn3lS8fBqh4uYMyRznOdRw55i7Z1B2FVKWj/dexDXm84jINotx7nlK942D5SlT+9TRI7jIWumTjJdpdZAf9YOn7sMD2FM2UXd/gLB4k4R243nza2PTRYe164TqMVS1Q6Zbl1qvIu9sNxa/7X3CLIVFhqiRHO7ZfomAQ75hoMFgEmm5IM8mGlkIMn+jI9GlDnIvu0x/d9URxHC9WQuxs1g/BwlNI+Le66jd26zplBNSB44Mihw1/YGusAQSCSEZ/R9kA3iuBQ7qZD9Uo3BjHLpil2HbQjD52Sy9IF1Khbw1XODQ48EQkVADFu5XZ9QhJVfwacQy+Fw7CCDQC4QJ2NtCGcGYRgtVBSEviNzIm/x0se38wgxc2nxDlOflkDVzmWurBCVHerjIKFV408L5CY
 O13qHZYN
 urIEfZT/VyfRlU2VOqtuTdqYgqWluL/Sk1KpanEv7BAo8mpXE2WtENkO8HT5Z4ENdzlFExDNabD63YJZV7m0j+BKWPAsKUGFobcXEtWTN9S64XDzuGQAC/P36o1Nb9CgHcMDcf4zzeVb7eb5h7eCTkNuZT60ngklvrG02Gp/IfS51y2ArUsCx7KjJHsGJyjZR/UwPJ9nrp5QNXz9EVdlFP530/2ar4/CfnyaIp6TLjZp654w1/PpeovC4NGZdlK7IXCb/jGz2+XMhDjTFLmoq2hTOROEVGx0K+gonXMipz8ZgeMZtZO8zdbS+E/1OmCcWYTFOD1ShocWBWdAmLjdk+UJzPW+C6vKL2+h/FvOrHUiOswf48TeUjX6Bk9NTMisDRZu+een7vn/sKsj8ZIto7dTKrSljPdnZt/7ebNC/rd7nODDNveA9ohti3ON3UutuGdPWB9R7rBzVJBRsFUXc/mZTZ6QfGh5YYw37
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
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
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
index 4592d78c21de..83780a3fe78a 100644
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


