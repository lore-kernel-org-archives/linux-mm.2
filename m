Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC43A606D018
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEvda4Gt
Received: by kanga.kvack.org (Postfix)
	id E8E1C6B05CA; Fri,  4 Dec 2026 22:27:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E64D66B05CB; Fri,  4 Dec 2026 22:27:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2D4D6B05CC; Fri,  4 Dec 2026 22:27:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 96B2D6B05CA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0773CA0135
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:39 +0000 (UTC)
X-FDA: 85508494638.11.E6E7BEB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6DAC04000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:37 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZEvda4Gt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441257;
	b=zUjcrvrxfco9pTn37I/Af0INcspK7CZh60inSXw9K4BvsbU0xsMmNq6jKVSdsuKnOQwZAy
	+Ol8PJ2ssXltYR0r+EJnoZOyU6QDNUkn/B5t7NzAFtS10uDPNps2k+rgGeMxIZX7sz9YCU
	AQuGRZ6P4MQaBT8qI/cQuWaGa0EsAT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KnK7HG9le8hkJkIdGJPfkJ2hFiKAPjecAf5smCNrM/A=;
	b=XY/9BbU4YalEY1JcnfV+nQin3b/Id9V5BNvv5tkW4Ea3Wd0QCsloZyMovFiu5nidZlCe1l
	9NxsgHuzNv/EtiKo4akIsJeMvR+A9OJpUChbvakEXk+C845X6GmB/1hha1h8dix+J0lK0E
	Ks/W6t3TTjqjhUEQ0hIyvP2JeglJVEM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZEvda4Gt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0681361857;
	Sat,  5 Dec 2026 03:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E480F1F00A11;
	Sat,  5 Dec 2026 03:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441256;
	bh=KnK7HG9le8hkJkIdGJPfkJ2hFiKAPjecAf5smCNrM/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZEvda4Gt8Pa5+Dn4cxOxly5GuIuFlvvaIXSw4PgjaQ+cJ7i3sowCwV9h4TTd7kZGh
	 GFBixNntLy5n9bQLcg1CWX0E0WEscADR7iKfR3kuqfjx6xvPfxYf16cBM6uUp4hSp/
	 uicCMPYyiAZaZvBLwY2BYLzt137Z/kDCRKcNlNcdRJt33cFWJ0PPDZRxjFX6v1ER78
	 tCMrw8H1MbIC6qxGEWSpjnEPVqPGGDRYEkbMrQrj4ryXZ+h1K1FiL/s2Px9F3/+xs0
	 I49IUsD/HFcBCIunJcOd/P3JGkcwle0xbvuZAop8ZYKuPK4xt/deD9GRUTtdWgnFrR
	 OiocvmsrFhk6g==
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
Subject: [RFC PATCH v10 12/28] runfd: Track init lifecycle via copy_process() and pid_namespace
Date: Sat,  5 Dec 2026 05:26:17 +0200
Message-ID: <20261205032633.1702772-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6DAC04000E
X-Stat-Signature: 7e5uweuubzwxcroi37wjpushop5bwqg7
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441257-447418
X-HE-Meta: U2FsdGVkX1/JNR6ttTIBO8ygBSj/4anw1L1wq1sCf4B+lSouz6Tz0Pa2aBXqBDykIDFOlOqQRuJklvnn8Rdf8wvep0d4bJsWv+5Wkx5stuwLVV6nS3IuCq9euqSV718aEhrAJ04K17zN/W3N7iLvLY5MtV0+D9kANOW5YBc3sIoP5JvGOZstduQSIDnL73MA9Fh/MRvoOqS+szoYYo+f1jo9kNnAna788OvfSiNqM8522QqSBOxPmrzDc17878jXs/a8DAKZFvEZEt91Kk8wEvrLAlWnwtUOs5uc2E8uupNxsBc6lzqljcdj7c6UswtGFCFRwR8HsCo9Sz1GfZlIDYH2f7mqakMs7b/0Vgho/o6qzFH99Q+Vahgb8bvBGWkVWx0BKsmovKxXumEsMaoMBDxQFl7rRbekyTUuH2A9Ztjv2ugKd6clwBk9gkXLsaoB3tvWNTVFuoWWgPD7wr1kCWTq+y/iPMSR6wPUkrrX9EjzYsGbkT5DQXbHEkRkQt8k1VnvIv05C5Cso480Omfx3fJYkiSbsr/AmkPnkd/qtMw/unlkhL9dCZWtzLsVSUWUIgQQZF86ZRMMZkMoyntptSY2F5/ocBeRfLyo0hA54eycX1RPrL/GYmOnHbBjdV8IFi6T8S8XiQyNetAT6cxYChlqs4NW7p8R4Vpnw56avO2SMYOIlxP3EvKaNw4v8NGsoUlA8pPuyGYbBQSkPXv6PGg+EJRlcCEt4jaHlM4dLzJWsCWGt55xVVUPcXtJZU2Sp/KMYliOQZqwdOrgOQGW9L4GD3zwp+18MDOMSPge4A89Q3ZA0uV8F5sOxuZYrrg7ewFAgJVSvnhZpZWKP+sePlXVQq9JCgmVjJRL1Sg463/TDbI/YuDnhK/GChEdg2BFkvhLSufhHMXAPZgV0tw0FcYhXYaZpfnVS5L+wqxNtfwFG45bsHZFmyxvmdb0T/vtvXilZf8xrBqf5oTa4h9
 IxFM8Rwv
 2IZKCDDmfP/P383a6tYw4KNdbCu7j0tTBRcX+zPmYYM7yhDvxnsIjg5q1JqrqUQP4rIa2pGMCGKjcGgA7mF7zHREBqJqt9cEY1Gy/MeXefSbm+zwf7SHgXxbggMeXIZCWX9asx36lDUOO+CY3Vh4BcArs2fxOx1+CFwxVTGXIaO9TBL/UdQxKvQ36o3elak8dSixgbMofJOP6ite3A8c9pHV+uBcg7wbnwZCZ6Q/XawefhiSi4HwBEQUVkt5FRaPZUeo4DDgknKuUUYTCDDnNXINgQAh/T2IpZvBVD3EEkbmypuF+/GVcMucPqU3Osu4NdxrIqPKtSKi8G5E2V+sJc38PlesNj5uFdi6UphUlEggHdjYGxd7RgUmb8M3lgnpnPyTSUaDSJF35N66SBsTvr9Zq3dVPlrKJ5lADURl/F+KSixMtET1waFu/cV6UPdylI5EoKvnRN0k0qFxOkm7zhxpvbDUltIzOTTLEwAEZSSpwjygkaF23zy117lK/OGrOU2eumG5A7z3n1xGBABd42/u3Ix0tYtta5SMspQopHJAVJPEnNTFzh/Zn3g==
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
 include/linux/pid_namespace.h |  4 ++++
 include/linux/runfd.h         | 15 +++++++++++++
 kernel/fork.c                 |  4 ++++
 kernel/pid_namespace.c        |  2 ++
 kernel/runfd.c                | 41 +++++++++++++++++++++++++++++++++++
 5 files changed, 66 insertions(+)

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
index d7faba4da949..8f18afee7d5b 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -9,6 +9,7 @@
 
 #include <linux/refcount.h>
 #include <linux/spinlock.h>
+#include <linux/uidgid.h>
 #include <linux/wait.h>
 #include <uapi/linux/runfd.h>
 
@@ -17,6 +18,8 @@
 struct file;
 struct nsproxy;
 struct pid;
+struct pid_namespace;
+struct task_struct;
 struct user_namespace;
 
 /**
@@ -60,6 +63,7 @@ struct run {
 	struct user_namespace	*user_ns;
 	struct nsproxy		*ns;
 	struct pid		*init_pid;
+	kuid_t			init_uid;
 	spinlock_t		lock;		/* Guards run lifecycle state */
 	wait_queue_head_t	waitq;
 	unsigned int		flags;
@@ -69,6 +73,8 @@ struct run {
 #ifdef CONFIG_RUNFD
 void runfd_put(struct run *c);
 bool runfd_is_file(struct file *file);
+void runfd_copy(struct pid *pid, struct run *run);
+void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
 static inline void runfd_put(struct run *c)
 {
@@ -78,6 +84,15 @@ static inline bool runfd_is_file(struct file *file)
 {
 	return false;
 }
+
+static inline void runfd_copy(struct pid *pid, struct run *run)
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
index 019e90e8bf2f..2dfd5c55ca41 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -94,3 +94,44 @@ bool runfd_is_file(struct file *file)
 {
 	return file->f_op == &runfd_fops;
 }
+
+void runfd_copy(struct pid *pid, struct run *c)
+{
+	if (likely(!c || !is_child_reaper(pid)))
+		return;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != RUNFD_FORKING)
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


