Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C6DE606A684
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIA5KuIU
Received: by kanga.kvack.org (Postfix)
	id D51066B05DD; Tue,  8 Dec 2026 09:46:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D28CF6B05DE; Tue,  8 Dec 2026 09:46:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA2BE6B05DF; Tue,  8 Dec 2026 09:46:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8DAFF6B05DD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:31 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D1BFF140B64
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:30 +0000 (UTC)
X-FDA: 85521091740.25.F88E525
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 460DFC000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:29 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dIA5KuIU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741189;
	b=XXzyeR2n/WVsIas1V6ZZ/8Ndxtrp7Ni7ILflU6zg1K5G8f5N0ytPIehRZ6CvFgWxqTjgJ4
	WUYiza0LXgB3cccrfaqI5SnxMJsKbjIY5Gmn7pLpwKWIz+buVA/yQBRgDPDf0KJ5v1P5ur
	Icm0N6jbpBRjqUzh8gTAy3hqn/8g1yY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f7v7e+9gpx+Nn5bnAVlaMRG7zoniXCKI87m+u1bPd1I=;
	b=7s34EYqdhxuVRcS3rnq7E7VTMFsu0x02RTYRJsojFXVM2GergvhImj6wOmy0w7fpSJ3UO9
	zUu4oP+oE3KL+EA3XPUPQN/eM7epgJiW9PFQt4hWfaoVGwVCYEnUQaIftB1+jXix9gYZmV
	MMlkzvV3PUKtJPHLaZViDkE57a8eCMk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dIA5KuIU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C76B162113;
	Tue,  8 Dec 2026 14:46:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CCE581F00936;
	Tue,  8 Dec 2026 14:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741188;
	bh=f7v7e+9gpx+Nn5bnAVlaMRG7zoniXCKI87m+u1bPd1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dIA5KuIUqCTx+9u99HODEkP0kQrQFPoTme8OQKPga/0dTsi521UMV2iYT5Kf2wBga
	 KbQhejk2RXB53wmBuYLiZslzf4zLnHFsqWjl+l/0cPf1pQIepm2Ft6FxU5I4afusEX
	 N44UMcyDXWfhxLv8bJFaqEzJ8NeXXvclMspgKCvYixgDv5o/r9rif9y8uBAMZNtQ32
	 4yjaWlip+SctoyWoVlkq5AIaC9igF9BNOQVf4HiaaTrvq9Y8L558cgj33XqQqGIa3Y
	 VNz8UzhWc/OAHVKTWLTcB2TKsOexG8cuqjgz7OM0sqbRNvIl+9dHokoFu4YHH/3P6u
	 JgWZKs3e/3WCg==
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
Subject: [RFC PATCH v12 20/30] signal: Support run fds in pidfd_send_signal()
Date: Tue,  8 Dec 2026 16:44:50 +0200
Message-ID: <20261208144501.1176622-21-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hrgpoctunqhi7tox754dwhfc1obm6qof
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 460DFC000B
X-HE-Tag: 1796741189-993303
X-HE-Meta: U2FsdGVkX1+7OwPB8TuhrYRxf4T8iB1/GRUjAhY2cTgqy4dcaOUZCxcQR+p54We47YvJPNJJ3OyxFX7N0IkJe8KNnk5hjYzHpCnIfim9u0YU53Gv8kPHZFl17lAz5m7VHr+MqcEjuYpC7yIA4Dw5WINp2vYTm3uSwR7ca4md8zECUCVRrtgpirZlwo81l6ataC16AaRhJthO7JzLo9ciK0yDwTKeuOeNmye48UTn2/Zo+eYmIe+fqueAGQtCqqTJtMym4TjGC2nnqCprnf8xXLDxbfOZ6CDp+KM9DentGortqNRW6ksKA9ZGp1aOHXJ3OivVyF3R1xKwMKn77S3C8YsDs55SqLDQKnN/fG2VQiYsGkxAGEmQKFhSxb9I80kyHvxzTnrkDQ58CZW7VYqfTam4YwN3Q9nruKALE+h0fZqQiVK/L/LUkORk2JQhqPaFcbFtaXY1S6rdXQSjNFg9j6My+01JO2+qdDEODP3LRBIW4/yZDYVTE+tDwTlKDbZ+xc7GCLmbT1iiaWcDpMKJZ2rRiD+eU/ouDM2b8oD22QCnNGIh79k2VR/5JCegjYj9TysliKgdF8S0VM5dnr/U2mtbnKw2ZAukNxBJPie/3BQ2mJtpeYhssGPMyju1bS5f5/qjSb2/G5VGE84uNxBItnd5M2ShKdiH6KszQ/Z4YDqefr9B6wnvjqj0BH1h+EVTBN8+J0bR1Bsajmx6xBzBydUlrI9gwIawMlJa5rONygMK+fpcw84dEVEeSVn6IoAtoW4qv/W0VJJp1TBj9ejXYqU+pEe6jzb3ebc14fIgJ6Va2fB4fx5wg1c1sLjhc/HaEfW61M6ERYjpLZHMu8ArwG3beqzd77a0MDAUzykNSGoak864DKmDRY1BMX/+LpFkOvDE/R8djNYBgqDis/fWmj4Wmjv5Oq4oHOnobNvSZtR/czRuVDsXjkEA5Ji4kekhCJfjsOIQZVQRyZFjkkf
 9SLZZI6e
 tqw99PIEYx92PZKndW9bf8tONrC8Ja+xU7jJ2vNOJ6Su/4o3n7mbsz4s6+5KP8fCEqmRH6kaWpgVC0VeCd5ASynyjjkoK55ErVfdJ1QV8lSLMmjujMHBvZntPZLiVK3zDrosvAdi98VyLScOeAtAqu6KZ7xjm24Nfj9L/Lt/G/LvL233BEGa9OlD8zQwIaqo/30O4aCSFu6OiBP0IHrfYTjyk4hYgZYoSyiTkeoHaMf+nFEJnevl6rlxfxKqTblle9Tk2sP06D9JIMzRXz+fL8Xb8br7vgJdcAk/m6FtnfRsOpJGs46p0WN/J3J91Nm9L2MjiDs42rH2nuie229eAXz4ORGd5p0BIbX6Tzb4hM4oeLbSXZxw5pUjWkyRZB1ZIvEB+VnrDc+UxShWvHKjYo/g0Ef3OEGTUHzkBso/lz00uRUR7mSEu+4OfvICjkyQx2i4W55XTlinEV+WrROlPdVhUKjNRq18CVR/kBCzUKqmpacHIgY19SAmrCdIw4i2d/MDpJEOZ5fckqUI7dRujDS3Z1Jrrlc52fjcp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A manager walking /proc to signal all tasks in a run races with PID
reuse and task publication.

Dispatch run file descriptors to runfd_send_signal(). Require an ancestor
active PID namespace and walk the run's PID namespace under tasklist_lock,
signaling each published thread group once. Aggregate delivery results
and stop at the first successful permission check for signal 0. Do not
queue signals for children that have not yet been published.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/runfd.h | 11 +++++++
 kernel/runfd.c        | 67 +++++++++++++++++++++++++++++++++++++++++++
 kernel/signal.c       |  4 +++
 3 files changed, 82 insertions(+)

diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index b3f425b64baa..2e1233608e3b 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -7,12 +7,14 @@
 #ifndef _LINUX_RUNFD_H
 #define _LINUX_RUNFD_H
 
+#include <linux/errno.h>
 #include <linux/types.h>
 
 struct file;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
+struct siginfo;
 struct task_struct;
 
 #ifdef CONFIG_RUNFD
@@ -20,6 +22,8 @@ bool runfd_is_file(struct file *file);
 struct nsproxy *runfd_get_nsproxy(struct file *file);
 void runfd_copy(struct pid *pid, struct file *file);
 void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
+int runfd_send_signal(struct file *file, int sig,
+		      struct siginfo __user *info, unsigned int flags);
 #else
 static inline bool runfd_is_file(struct file *file)
 {
@@ -39,6 +43,13 @@ static inline void runfd_exit(struct pid_namespace *pid_ns,
 			      struct task_struct *tsk)
 {
 }
+
+static inline int runfd_send_signal(struct file *file, int sig,
+				    struct siginfo __user *info,
+				    unsigned int flags)
+{
+	return -EBADF;
+}
 #endif /* CONFIG_RUNFD */
 
 #endif /* _LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 73de586fefe0..7f5330121dc1 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -295,6 +295,73 @@ static long runfd_get_exit_status(struct run *run, u32 __user *statusp)
 	return put_user(status, statusp);
 }
 
+/**
+ * DOC: pidfd_send_signal
+ *
+ * ``pidfd_send_signal(run_fd, sig, NULL, 0)`` attempts delivery once per
+ * member thread group in a running run. Use ``sig == 0`` to probe existence
+ * and permission without sending a signal. ``info`` must be ``NULL``,
+ * ``flags`` must be ``0``, and the caller must run in an ancestor active
+ * PID namespace.
+ * Only groups published at the time of the operation are signaled. Children
+ * whose fork has not yet been published are not targets.
+ *
+ * Permission is checked separately for each group. The call succeeds if
+ * at least one group accepts the operation; others may have been denied.
+ * If all attempts fail, the first error other than -ESRCH or -EPERM takes
+ * precedence, then -EPERM if any group denied permission, otherwise -ESRCH.
+ */
+int runfd_send_signal(struct file *file, int sig,
+		      struct siginfo __user *info, unsigned int flags)
+{
+	struct run *run = file->private_data;
+	struct pid_namespace *pid_ns = run->ns->pid_ns_for_children;
+	bool any_success = false;
+	bool any_perm = false;
+	int other_err = 0;
+	struct pid *pid;
+	int nr;
+
+	if (info || flags || !valid_signal(sig))
+		return -EINVAL;
+	if (!pidns_is_ancestor(pid_ns, task_active_pid_ns(current)))
+		return -EINVAL;
+	if (READ_ONCE(run->state) != RUNFD_RUNNING)
+		return -ESRCH;
+
+	scoped_guard(rcu) {
+		read_lock(&tasklist_lock);
+		idr_for_each_entry(&pid_ns->idr, pid, nr) {
+			struct task_struct *task = pid_task(pid, PIDTYPE_TGID);
+			int err;
+
+			if (!task)
+				continue;
+
+			err = group_send_sig_info(sig, SEND_SIG_NOINFO, task,
+						  PIDTYPE_TGID);
+			if (!err) {
+				any_success = true;
+				if (!sig)
+					break;
+			} else if (err == -EPERM) {
+				any_perm = true;
+			} else if (err != -ESRCH && !other_err) {
+				other_err = err;
+			}
+		}
+		read_unlock(&tasklist_lock);
+	}
+
+	if (any_success)
+		return 0;
+	if (other_err)
+		return other_err;
+	if (any_perm)
+		return -EPERM;
+	return -ESRCH;
+}
+
 static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct run *run = file->private_data;
diff --git a/kernel/signal.c b/kernel/signal.c
index ac05dd4a50ca..a3be1e67de06 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -37,6 +37,7 @@
 #include <linux/capability.h>
 #include <linux/freezer.h>
 #include <linux/pid_namespace.h>
+#include <linux/runfd.h>
 #include <linux/nsproxy.h>
 #include <linux/user_namespace.h>
 #include <linux/uprobes.h>
@@ -4182,6 +4183,9 @@ SYSCALL_DEFINE4(pidfd_send_signal, int, pidfd, int, sig,
 		if (fd_empty(f))
 			return -EBADF;
 
+		if (runfd_is_file(fd_file(f)))
+			return runfd_send_signal(fd_file(f), sig, info, flags);
+
 		/* Is this a pidfd? */
 		pid = pidfd_to_pid(fd_file(f));
 		if (IS_ERR(pid))
-- 
2.47.3


