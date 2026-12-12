Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C98F0606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJ/Qrc3Y
Received: by kanga.kvack.org (Postfix)
	id B083E6B05BF; Fri, 11 Dec 2026 20:30:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6AB16B05C1; Fri, 11 Dec 2026 20:30:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95AEB6B05C0; Fri, 11 Dec 2026 20:30:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C06C96B05BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:42 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 26106160BD4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:42 +0000 (UTC)
X-FDA: 85533601524.01.5B8DBDB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7D208100009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:40 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FJ/Qrc3Y";
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039040;
	b=Q+3F2TAYjVVqNdotFR6beFS25cUKD30cxRlJuk33kyQeMTfjqBAX6x6S/YuBcgqqJVF7Fk
	oE4p4qz44rTUrd1NUlDzAcObR6mXDgnCoEQm3aKRZ1dVt3PmIVeL7h5jyEzEy3VlekBpv4
	QyCadkswUEOCBrCkF8qDnOuhNwIT8JQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039040;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e2u/othkU1iyC1pN7OtnMjC6loT+334SedVsFWhc/I8=;
	b=VuzpfprjbrhUAZ5l0+DYesN/mmJqdWcdRgHnzF8FAQlimyDXUxOX9uGD5Lr4Q3OlMzg53k
	yavBV5w3Ey8xrLiHN+Oi4JJyAov43WZ1hFp8top3BGyv9JGMh7bPMqHUhYwP8SZucrZlci
	XhMGyzVpwjKu627etZv94dXnMbNqW/E=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FJ/Qrc3Y";
	spf=pass (imf05.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF0BB43C59;
	Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883C61F01805;
	Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039039;
	bh=e2u/othkU1iyC1pN7OtnMjC6loT+334SedVsFWhc/I8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FJ/Qrc3YM2Vpw3txYVoTrjT2cqvtjcBpsXrnfj4OyWcdELMf+qCrhNbG9Ic6QfkEe
	 6rZCN8DppPtQW4hScg0qPHknljGtCk747oBK3YE+P7kjg6eAsAz4xjRoebduP5zBFX
	 ay0an361kht/WIy2a6m4eIE2lON1q+xWSbl60rUIoCNTDRzG3FIq5Mi+T9dX1m+3cw
	 9qtjVZIwSIvfGrlhhOYAm7+DjunUAgks8jkkFjyTJcnFAHQqvaSmFWD7BP0c7ALTaz
	 DE8jx5T6+f3rKhN3zCXrIMRhTQN/8Y9J/tGihGcQHiouYbyQedZd/C5BquennBDit9
	 ukzKtpmoWL33w==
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
Subject: [PATCH 10/13] cgroup: Show the cgroups of the process in /proc/PID/cgroup
Date: Fri, 11 Dec 2026 15:30:25 -1000
Message-ID: <20261212013028.2105011-11-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7D208100009
X-Stat-Signature: f3yi3g789dm5pxyz7kh8u4eunfqt5jeg
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797039040-306270
X-HE-Meta: U2FsdGVkX181iO33fCPoVwFmB+k88314mOspIUVQqUs3FnwiEH5vwujpFt6tyscVXLwSQ9xnryzSb8xamQwBKLRgN+MF84exKlgPMD0Q9tsny8NEm+l3FrXinJAWRpvWzJsGGOT7nVfZ3Dk8rym/VnXlzI0liovYckZMyNjas+ZhD8C9EZ8ubrMMeo18NbLeNtwQGtUxJYZXP/0NgqXmVhlrtALRkJGcCm6PjBF1HMOvhEbD91edLTOFMxTk0iwo4/cMcI2EOVqm+r9v0fCqJjEMDaIo+MOyG3VF+R81kI0iI7GS651Rtqd83uoCKCUY7Rp8xFoc94MV0HpxDI3H09ryt2Ny/tOqvDbnmcaI25lFjcBz1Nb+9G6/UB3dOuuSOvXTAvauhGMAC4Cqt2jiHbgGITCVTIHTrPdLBRAbJHqL+73Q8K3ZvfrQ204w3KOESYEX29q1v3Iy9vaB9qJjc6QDoYlsm8ZKX9/BFxBxO9uOhmXjQy2acK0IIZvWIUt0RDqqnK9UFXsIMUxInRZH0f9uCPFeS/MwkUsvbPDMpcsQ93Gc45VjxhQErqXlnxF9a/gMEdP6LmdT7LEUIm+LTFDPsBILye4yb7hvg3cThkbQ+fZoDIBTgTC6Q6DyNNlU5ghtKvMudWLF1rA09Jc4kgh+SEyqHY2jR6qNsbnblR+OTcLGXSC6Mrm1Vpzv0ZvqtInuaB+AxfFIKqXb8hZs9aTSVWPVuri3ZvT9e+r0sggDDJstSXu3njV46y+3SBEhawXOl+bj1fkWk5I2QfLkxvIrFu0TBWtZ1t5vmAQmlKziKJ4Le8alSu9WeD50oIk6QhgZZfk3yh3DFwszNlDI3UF4TrqhG7mlhwTeTwn59vbwPKMDtgF7b8b4WjX8eG8HQGcZx/2xia6FSmbP1rUD3lbWp3CIP7tkssW398RUGv334ssXKZiup6I9mr1M80Kr9eVz+Di+AnAFasJe5i4
 Cqs86Rn2
 +RrNhMQFNGdQ1u10tGUZZNSzTULvXEJIN0EOge+gRfsIZJ9tQ+h/DWqoBmO4D+7h50vFBvKjV5+ZVcU4XGfbmchAImdWL6NAP+MHBb1VcbuDsObMO5pRq2WEzpC7VTU0hORDHg5Q793+0UU7bD5vUMEsrQHFXmSDRoKf3eFRowZO+FXbChmhnFeB0PwHMk6wguHtqPJb+2jTVrW8t4F/eBOJuFSOy6BSyUqjsFjcOcdIwpHB1chp67vIIBRpNxmZrpAnJ3Txvrqtom2UO3WjQnqRz+SXT7q5SUoRpXPHuAmyXLwd2duvAzzmpiMWOOsRMnW62+RYwHP3G5N6DwJ3k0UU9rDWWXoR9w7dCCD25iGjB6ytptzcaPhXOIz3vNh5tcV/5UslNFTvgHocYW571lj+wewieG0hM6tqw0l2CYbKBrEWxVHmaJvi89uryyIH0wlD1AQAvgU8wnF5YPAysLX6rAw==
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

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 Documentation/admin-guide/cgroup-v2.rst |  4 +++
 fs/proc/base.c                          |  2 +-
 include/linux/cgroup.h                  |  2 ++
 kernel/cgroup/cgroup.c                  | 34 ++++++++++++++++++++-----
 4 files changed, 35 insertions(+), 7 deletions(-)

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
index b17fd0dd13dd..c288d68ae941 100644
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
@@ -7267,6 +7269,26 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 	return retval;
 }
 
+/*
+ * /proc/PID/cgroup shows the cgroups which the process belongs to, see
+ * signal_css_set(). On the default hierarchy, that is the cgroup whose
+ * "cgroup.procs" lists it. It differs from the leader's own cgroup in a
+ * threaded subtree, where the process is in the thread root, and when the
+ * leader, exiting or already a zombie, was left behind by a migration.
+ */
+int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+		     struct task_struct *tsk)
+{
+	return __proc_cgroup_show(m, tsk, true);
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


