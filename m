Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3FEF60A6F43
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRQ5NyZU
Received: by kanga.kvack.org (Postfix)
	id D2A276B05D6; Tue,  8 Dec 2026 09:46:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D014C6B05D7; Tue,  8 Dec 2026 09:46:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC8BE6B05D8; Tue,  8 Dec 2026 09:46:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7E6466B05D6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:12 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EB0331C3D3A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:11 +0000 (UTC)
X-FDA: 85521090942.02.4A507E4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4784AC000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:10 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZRQ5NyZU;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741170;
	b=rLQ8kGt4zYZH6+jA6r9KcTPcFfrhwtCYJbsK6I4i3TOpDleW6bRcn2FWAGgiew2Khv0aN0
	FVQt2Rk60rXGVTCkHESGdXuDnrwZ3SOls1gWsbl8WMmmzlSe2rehB+srEJvTEnBaev7ITY
	1swwXalSVMi4kz4OjTSd6AFn+Kt+kuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B0L9I54WGHUO9hYpCVSp5SXac2L1cyHjm9iRg1h1yhQ=;
	b=Fsn6Y8VZ/9wSwB7E2uh2kOK41mHO9RrfbW7EyHNMA38Nk3TXgesu5QAau0d+ElYfaSk1ty
	+tt1JGnG8xFENK8cCRo2oNC6pi43LxoXie+fKN2s0KMeQ2q5gNauIj+6xNSIxkODLvpUB8
	ONLvLIYIj/DvQy4YWi1tZSr+pw+wFfQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZRQ5NyZU;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 77E9044534;
	Tue,  8 Dec 2026 14:46:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A78B51F00A15;
	Tue,  8 Dec 2026 14:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741169;
	bh=B0L9I54WGHUO9hYpCVSp5SXac2L1cyHjm9iRg1h1yhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZRQ5NyZUX31SKetllTweFQADax2fW2z0WNPEGzLkDqCGASAVwNphMGAvu17jSSHPv
	 9xL7JcPZdHjivbi3Arv1kXmA+RXkdGmEX4EofrNFnluic9Mr30LZ2bZMbQdbBUUbR4
	 AQ2d0lcl7+gC9w3B3aRs6LkHggHkKOEzSgOE/pQTOaKpzKhT6+B74cWeys7nOfh6zx
	 rsT25aIj9WR3Gmj1H4OLqlkYTYNNsk25Wvces6Kapid1wgcQuXM/yREJSsSPNN6dVL
	 h+QxxNvj6/JO8HlIOd/9UZ9VYiGlpmSaJjZiibD5AL+D+uf/KDeYlF8QjLBgAYJBxu
	 B9a10h7Qcg14Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v12 15/30] runfd: Track init lifecycle via copy_process() and pid_namespace
Date: Tue,  8 Dec 2026 16:44:45 +0200
Message-ID: <20261208144501.1176622-16-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xsdahs3jjs387muos1drosirekt4ehe5
X-Rspam-User:
X-Rspamd-Queue-Id: 4784AC000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741170-556956
X-HE-Meta: U2FsdGVkX1/EgSScKeVoFnLPQIDhbGAM6ZW4EXUS6O9vxDcmhK+Us7o5KHxtfDR1T6gmz83fGAcQQCneEbxv4VvvVUWvszfIwPkSQ+jceXRo/beyMDk5x4YpAf3l3XwrxJ6MydXlVLE4GvZHztZYEKpbNRMF48/Al8uBR2vaKojTTIzh0mXTgnTfEcMsEyTLl1/CjqHakh9kUAl8doI3oRo2mq1lyaw24F7f6dgyGoLjgqhYAGYKUnc90BGM9XCqq79V6qrFzU9K3pm5zJaRrb1sfCGO0ujS2UAEsTe5LWmLGP1FFp3skVD2zloJ3DdmQqwCzIyLjW4wxIxdMSgif582p/0qnF1XvGLCbOfzZZJzj1DqFAOpcmP7fAW1SFgMTEVHjfuPcQhJCr4LiAC7TJTQqKQrSOv6Pq/D28X8jP+awosCEV3yQAi+XwWnndBhZ+AMpJEJvK1BBG1IIYbMk7eKOTsPjPUPZLjokIydTi8kojW6qs78Kao/LxemBe6jdqk/ENgFQftusyqokVZnGLr7wynSXHmzw/0/9XmMgtW4vYFvMyEtmuUXuv639soOoE4sOpjgu0/kplgrZB8ViwDbBsdgRuJmBKZmo7GJGmg5Q/RcRurEKbQYRgWWEkiNc1MouKy4qxVydUniEkLlQv6JVhnhi4kCivTDvlJHEscwghFoRvOt48Zm4yX7mny8HjoC0aGHMhybWPRjOEIsU2d8kQ7La5OJMZ7t+PpcApS3dyTLf78PLmN++hgAo0mC3c3xSAYtcywmX5h64Rl5CmfD7jvZx+SmhKx8y1EsVHYMITtM/PzDgYhCaGU756bLseIs90t7t/ZYA8C4RB01qV7+4Tg/G36BwDhXuvaIu4EzvBj+NGX77U4kJAqYhrsZ7hYzwDMWrVqRMzQtVUGm9Q5QbeeIkS5Mvh8zPGCtfwq9e9/CcBvpyjt5AlxORQUUOSXm+r21/xxk6Xp9aF4
 3HQZXFYd
 qYeFWDAHSMNbuD8TCmmu3IuMt0FQfDxbLHsIJ02hraBV7gtApur4zh9Y37RC+0s0JxtTyjLoifuPg377UYP8J/D7yamm0t8mdo8xcV+wGKcDZoAL2P1EcExKTp8lt84apFB4YIAhxkYPcYyvHc3rH430zjVUqZr+y+FU4yn5KJBeQOChDOQPACwhaG9RCfV7QVReOJiFQLSKJGCB8P7hz06bQHbhT4sIDql+9fvs5GeD0BRAI9QeD71iZ2lbAuQyyTw9WWUXcwe7S5+x3zSyeJkzQbN+sgKnAEbiMgHLoHHR09wiHEDQRkvdFtZmgDXQ9uuuP/brrpKLWaWt7wKsaitTvd2C06b6PBV1zsl7S58hycLoafin3lho1+pbz610GYw+FZFzydz8o5TlcV7n2EuO7TtxspyvzXl+JJ5Wg0AcSEyaPu4OYak5iV1YN64/ywmKScJn7TqoOI33SCENfCnri/U7YPt2M28tMBk0Ox5h1aEQRsQhzjMMzMz8w1IQzilu84be0JdzII/fL+p6O7eXdxvkbi97UblgXr0Fvig1df0QUaLxNOqE6VQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A run needs to record its init thread group's PID when bootstrapped
and capture its exit status once all processes in the run
have terminated, without serializing normal fork() and exit() paths
inside the run.

Commit the bootstrap child reaper and bind pid_ns->run in
runfd_copy() after copy_process() attaches PIDs and drops
tasklist_lock, and invoke runfd_exit() from zap_pid_ns_processes()
after the run's PID namespace has killed and reaped all member
tasks.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/pid_namespace.h |  4 ++++
 include/linux/runfd.h         | 13 +++++++++++
 kernel/fork.c                 |  4 ++++
 kernel/pid_namespace.c        |  2 ++
 kernel/runfd.c                | 42 +++++++++++++++++++++++++++++++++++
 5 files changed, 65 insertions(+)

diff --git a/include/linux/pid_namespace.h b/include/linux/pid_namespace.h
index b20baaa7e62b..996293e832db 100644
--- a/include/linux/pid_namespace.h
+++ b/include/linux/pid_namespace.h
@@ -15,6 +15,7 @@
 #define MAX_PID_NS_LEVEL 32
 
 struct fs_pin;
+struct run;
 
 #if defined(CONFIG_SYSCTL) && defined(CONFIG_MEMFD_CREATE)
 /* modes for vm.memfd_noexec sysctl */
@@ -45,6 +46,9 @@ struct pid_namespace {
 	struct user_namespace *user_ns;
 	struct ucounts *ucounts;
 	int reboot;	/* group exit code if this pidns was rebooted */
+#ifdef CONFIG_RUNFD
+	struct run *run;
+#endif
 	struct ns_common ns;
 	struct work_struct	work;
 } __randomize_layout;
diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index 57fe336b2cb8..efa34301d324 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -12,14 +12,27 @@
 struct file;
 struct nsproxy;
 struct pid;
+struct pid_namespace;
+struct task_struct;
 
 #ifdef CONFIG_RUNFD
 bool runfd_is_file(struct file *file);
+void runfd_copy(struct pid *pid, struct file *file);
+void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
 static inline bool runfd_is_file(struct file *file)
 {
 	return false;
 }
+
+static inline void runfd_copy(struct pid *pid, struct file *file)
+{
+}
+
+static inline void runfd_exit(struct pid_namespace *pid_ns,
+			      struct task_struct *tsk)
+{
+}
 #endif /* CONFIG_RUNFD */
 
 #endif /* _LINUX_RUNFD_H */
diff --git a/kernel/fork.c b/kernel/fork.c
index 487408d6db36..c2baa597415e 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -83,6 +83,7 @@
 #include <linux/fs_struct.h>
 #include <linux/magic.h>
 #include <linux/perf_event.h>
+#include <linux/runfd.h>
 #include <linux/posix-timers.h>
 #include <linux/user-return-notifier.h>
 #include <linux/oom.h>
@@ -2575,6 +2576,9 @@ __latent_entropy struct task_struct *copy_process(
 	syscall_tracepoint_update(p);
 	write_unlock_irq(&tasklist_lock);
 
+	if (likely(p->pid) && thread_group_leader(p))
+		runfd_copy(pid, NULL);
+
 	if (pidfile)
 		fd_install(pidfd, pidfile);
 
diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
index 127a5fd23e70..4ffef95f5e28 100644
--- a/kernel/pid_namespace.c
+++ b/kernel/pid_namespace.c
@@ -24,6 +24,7 @@
 #include <linux/sched/signal.h>
 #include <linux/idr.h>
 #include <linux/nstree.h>
+#include <linux/runfd.h>
 #include <uapi/linux/wait.h>
 #include "pid_sysctl.h"
 
@@ -280,6 +281,7 @@ void zap_pid_ns_processes(struct pid_namespace *pid_ns)
 		current->signal->group_exit_code = pid_ns->reboot;
 
 	acct_exit_ns(pid_ns);
+	runfd_exit(pid_ns, me);
 	return;
 }
 
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 30e8f0592929..320e7b7c4a97 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -141,3 +141,45 @@ bool runfd_is_file(struct file *file)
 {
 	return file->f_op == &runfd_fops;
 }
+
+void runfd_copy(struct pid *pid, struct file *file)
+{
+	struct run *c;
+
+	if (likely(!file || !is_child_reaper(pid)))
+		return;
+
+	c = file->private_data;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != RUNFD_STARTING)
+			return;
+		refcount_inc(&c->usage);
+		ns_of_pid(pid)->run = c;
+		WRITE_ONCE(c->init_pid, get_pid(pid));
+		WRITE_ONCE(c->state, RUNFD_RUNNING);
+	}
+}
+
+void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
+{
+	struct run *c = pid_ns->run;
+	struct task_struct *leader;
+	int status;
+
+	if (!c)
+		return;
+
+	leader = tsk->group_leader;
+	status = (tsk->signal->flags & SIGNAL_GROUP_EXIT) ?
+		 tsk->signal->group_exit_code : leader->exit_code;
+
+	scoped_guard(spinlock, &c->lock) {
+		c->exit_code = status;
+		WRITE_ONCE(c->state, RUNFD_DEAD);
+	}
+
+	pid_ns->run = NULL;
+	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
+	runfd_put(c);
+}
-- 
2.47.3


