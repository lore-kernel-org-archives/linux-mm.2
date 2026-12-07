Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EFAD60A6F5E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9J7nuF2
Received: by kanga.kvack.org (Postfix)
	id 4843B6B05C3; Sun,  6 Dec 2026 23:41:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40E146B05C4; Sun,  6 Dec 2026 23:41:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AF3D6B05C5; Sun,  6 Dec 2026 23:41:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E82496B05C3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:58 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6E36AA84FE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:58 +0000 (UTC)
X-FDA: 85515939516.22.E2DD647
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id B223D1C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:56 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9J7nuF2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618516;
	b=ZB2reVW9eW3qzSvGsRlwaLtFGHmMABC+6It15WpelSX3wFhkY/dxrKvgM88nUUblsxhziP
	SwAhK/kfOaLJGJpJJ0DBqWB5ec66yC1o8RMKNvcFijc7yEwDUDA0Jn4zK/yTSSY96bxDrW
	h+pFfFPS9p4JGGaQ0CqhEJmVQZbi2dg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G0c7af8PMvbXSogADYN8Eu5kTlJZZBbCRCQyC8qAp2M=;
	b=ad5DWFvBVyxAMhoOG9OzNkvHjg5syqrNBKfMTIWoDfCA0QtvEBWfmpZtH09FWEnVPCERFu
	WjUcCSsq7hw0iSw1jPhLB1PNPI7UwM5LY8QJ5aqxI2eTHVHBtzWSvu1JedIvbvbGha5WB+
	12LbIbHUymhXwM84tuJHOujd75dxD8o=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9J7nuF2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0ADE24346C;
	Mon,  7 Dec 2026 04:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 14AF01F00ACB;
	Mon,  7 Dec 2026 04:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618515;
	bh=G0c7af8PMvbXSogADYN8Eu5kTlJZZBbCRCQyC8qAp2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9J7nuF2o9ceZoujTZVZ43XZQpLHl31IXz54f6LwzI1INhUCkejUlhZdsy1/VFlb2
	 WbKzUnewNFODrZZOyBrXtDf5INt6ed0OoIqzcraWDEuD0Ob7rm5CEgKM+02/Aabfou
	 wlqun8gRFqQRGFet/+tZv76q9vY5NUDl92E0OLZpV74sPAsVtMeTUdznEa8NcPORQN
	 Rt6gavrHJ30bSiPp0iBjwu9rVOmjspYI4FuCPJcRWo+xTfAGJFNojWx2ZKGseoObi1
	 eU8jGUQn2iiwrIMWLFExD8/w4J1h+jWhjC86V9D8Y2U+gBT62Nv/s59nU4THjR/6WQ
	 YZjtZ5XH/JUtA==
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
Subject: [RFC PATCH v11 15/29] runfd: Track init lifecycle via copy_process() and pid_namespace
Date: Mon,  7 Dec 2026 06:40:28 +0200
Message-ID: <20261207044042.3902629-16-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gu1cd7huzyuyz3bk97b53315twtpdr34
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B223D1C0004
X-HE-Tag: 1796618516-840635
X-HE-Meta: U2FsdGVkX19E5tY67kxpOCAvnwYVH7nWWG5bkWzv5oWdQbPMWtQw7lHLj0q55ocIAvWYfC8s4HjcLue/BUGt2cJOaXFf5WmFeUpjv/zdW6X0VFhbWg38fe2eDdnUkxVnbXh/tAEaZFiPX5MMuuyVknQjJaWr4o2eUehWzcBKetIXwzeQqslTxseJk3qRPTsTHRWhlJK2elQOaGQ8um53Cuh3VGaidkvibtdvnOAdeWO7jqZkLI/P/wyp1T8toFCn9BxWXckYanRQmxyL5nyH0+VYKUvjkLEayuqP6+hLXaSOGG1BzuZ9A23j5MMRmlqasVW6W1eMAm6zR4c3macTIuqCnhGbdVzQtUwO/xPSKChqNuCNI67uNdSCB/sR04U1pZAM+aDRLYP0hEt07ZcnCWTdMOJ9joqG+0/7Nkb9q22zJpbgmU9Oss5e83z0si/GXVkjf362fdNXcRgf3jB6yyN7VCb8OfhP13KWuo13OLeOHCDoPb7q/eF8nW4i9xyqlvrYTfepPPHJPPovBotLs91sPAKPBfn7PPt6wkajnSgp/5kbxM0o5s005Dqj2APlv23KCepCfv+5XKvx9wxBhgaxt1mXTdHFlNlhVJmj862VA7NfO/G0nwozB5qongOhW8thRj1YkQq72IzRV4mTKlWsegTJwEybZBVBu9Ns5TFnubEk1XZ7sSsMocZcTcrUQe8hcnv+0Vowk9/UQld22xhoyM0W3QO+tIfoST6JgszeaZlfcuWZ80IFj5d9Qa+huyVMQOxZ7Id5oICq5gSSqdu/E8omIz0zAI3v86XMQi3Bt/MLLIb1imJ7RX1L2ZCNmGby8xrF8QPs8CI2Aojhksq8diX1wYk7ZDiK6IDnS1uujHfSy9irQ9K0MbA5/7cJMZkeC4dhg0mDQBbgb1JzuLw4P/Mecql3RyEfEHPXB4fD25kCjKfA4qpSBxORwmHbhp/HJZT4vhG7bfzoD6G
 SW14wtwP
 mHa1Pde06riVTvK7KR5uW0icx8azja3YgAmKIRFUECboBskyR4mwpc8QfZZ77PcFC0tGxfsu43+CwgpZz6wqSbmHRQiPvfd6wl/7qd/5Yht85aAZa196h8CBfaz/T3uAx51jPkRnR7DQZ4lG2smw359MX4447Zece3Gp2mV3wPv6M8+r4QKzIwZcNhYjHJoWhA692WL7bA4p3msjN2ZTQhfOBITKQJiLJmVFNS8Ubf19YOTAnMM3qyvduX/r6B+uVJ/x6WpOGQPOuLVfy1wSgp8WPSQ7fop/9X4LXl/quiVh94H3K7KWVXmKV/gTlNdgTAZv543WePvsfN2pvndTXPpkotcY+Op/4qkUhXR3kmtKtOwWqOa9iCpCNqI+qsFyAxnt4Gg+/jmcVDoEKzmxiwHKvRyuEqvvQQNif685qdY7yibZC5QB2FIOWKXDgEP8SImj2QCCNG6mGiYAsORLKBgIUfQyy715x3dWzjb8ifPKPc54escLG/xJsf38mwg7PJL5DD7qzq0SVvvZ6JsPMWOmkbHsElv3NCX4brB+t6xO03wE7/qdHcY6RrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A run needs to record its init thread group's PID when bootstrapped
and capture its exit status and UID once all processes in the run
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
 include/linux/pid_namespace.h |  4 +++
 include/linux/runfd.h         | 13 ++++++++++
 kernel/fork.c                 |  4 +++
 kernel/pid_namespace.c        |  2 ++
 kernel/runfd.c                | 46 +++++++++++++++++++++++++++++++++++
 5 files changed, 69 insertions(+)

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
index 31c954cd00d7..46032e74e629 100644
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
@@ -2571,6 +2572,9 @@ __latent_entropy struct task_struct *copy_process(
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
index 8687dc1c3652..395af2a117e1 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -80,6 +80,7 @@ struct run {
 	struct user_namespace	*user_ns;
 	struct nsproxy		*ns;
 	struct pid		*init_pid;
+	kuid_t			init_uid;
 	spinlock_t		lock;		/* Guards run lifecycle state */
 	wait_queue_head_t	waitq;
 	unsigned int		flags;
@@ -144,3 +145,48 @@ bool runfd_is_file(struct file *file)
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
+	kuid_t uid;
+	int status;
+
+	if (!c)
+		return;
+
+	leader = tsk->group_leader;
+	uid = task_uid(leader);
+	status = (tsk->signal->flags & SIGNAL_GROUP_EXIT) ?
+		 tsk->signal->group_exit_code : leader->exit_code;
+
+	scoped_guard(spinlock, &c->lock) {
+		c->exit_code = status;
+		c->init_uid = uid;
+		WRITE_ONCE(c->state, RUNFD_DEAD);
+	}
+
+	pid_ns->run = NULL;
+	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
+	runfd_put(c);
+}
-- 
2.47.3


