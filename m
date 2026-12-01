Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51CAF60A6F5F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brDc6tkz
Received: by kanga.kvack.org (Postfix)
	id A71EA6B05D3; Mon, 30 Nov 2026 22:11:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FB8E6B05D5; Mon, 30 Nov 2026 22:11:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89BCF6B05D6; Mon, 30 Nov 2026 22:11:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C6FD6B05D3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:47 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6FAE61401E1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:46 +0000 (UTC)
X-FDA: 85493939412.20.2109900
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id D08F5140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=brDc6tkz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094704;
	b=tDS8Qe/2htu2/XtmBr/0VTrmcsyODw9xC10apYkHH3N8AyR9lYzHug666SbuZkPppSWDJm
	D/x284tAXEvzHU1lfohV8M9YU+rm7IeQs9D4XoueI9HFYRFfWrPMDpVUSNiwwIrmgUZFiG
	tzxN5brZtpcx3HHTD/NJbvs8clPAgKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UGc3BH9f0cYtD19NY3UL10ARHL4wMnFIlPYkhavKkRo=;
	b=0ucNEJmyFBjh4gfbOPMha6Ww2VXO9W8x4TmGDFXiJHbC68O9abIfneC51Sx8iBLVK6ulA1
	28Q8Kx6Cc33WUhcoh/S8LmcnDLU8J0pmQzRYvWAIaIWJ6gQ+jHZ7hL+0jVUUU0mwHRxh5W
	H8LuHCcj6KHu3nADsAhZz/IJWJ5B3HQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=brDc6tkz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 3179060A51;
	Tue,  1 Dec 2026 03:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 341571F00A18;
	Tue,  1 Dec 2026 03:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094703;
	bh=UGc3BH9f0cYtD19NY3UL10ARHL4wMnFIlPYkhavKkRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=brDc6tkzmFsmRbKB2baKnDJClYNgguZ/qemdORCiVObcQU55x7CDo102C89VgEc5i
	 cqzaHvlxnFri+2YBZ1ZrXEOt4j7Q9+8EQW/kcL5TbZ9MA+AHWWz/w7yvCxtbg/UTDA
	 bJTZOEVgeoc5TkwNO6oLlSDsw9cRCQPqaKK1BIge2APdxzgMDMt7sYwZHbGt8B4hG4
	 NXDkJ8/7LiStEEMsqOf7AO1Jk6DH2hnH0Co9mTgJOgLh14/T3UmpFIa0KlGlU8eD5N
	 87qLOO3ybf+Osg++5mgBogqtiWRuNInstjXNNmizUGyxB9OSNlM0J8xnGn5RIAW5Dx
	 hSDImfunS/zeg==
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
Subject: [RFC PATCH v9 18/29] signal: Support nsexec fds in pidfd_send_signal()
Date: Tue,  1 Dec 2026 05:09:50 +0200
Message-ID: <20261201031002.593830-19-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D08F5140003
X-Stat-Signature: xgh6rexd91gzk987row5hc8jq8rxhifx
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796094704-305138
X-HE-Meta: U2FsdGVkX19oYTfeE1NgfwA3fbXv0AsSholes3CcKdDJIxLvam9xzgsliSK6WHJXNavIZw6ZCTrLG46xLdeaKzLYUdsLB/oljw3wUH3i7rAdXooNyXrOcc/LMRVX8cBYADxXFjvl84JZM92TgvrV4yOd2cxMxIW0RhsWnFCk4CAo4czFRwbh/Ei9b27bn4KCIkncgFhtaMmYWUoBd9nVVKDE+9//a6XU9Ls2/M3oRt1yH50feOWF1i+vityqpiy24wY2cBVvFInbMQvMbmchQHMfdnmSMJ2G7GNBR2vTSoHprmrTdP857UQUcQx5yNKnGTZZLxeIj95bLrPItdc3nhguv3Gruid/rGDnl+TTN9P+78F9K8nJUXFMqirbhIZ9+K0yvTDkLrbKV2gq3XvDRGHg4HZPSVeMXP/HOnFi0xYiYsu5OOAXxYPSPsv2X+PYw98fHGzrOKUGMB9HZi1FNc4GBeLI+n/U717/eCvUQ7uAYcz+3NBUj3Buzfe+Ko2e3myGZb27eyIrLVe8vtjMw/7zhyKwYqcIQwEOnnI6GURbYo2vJvo2BefcKM3TvcLti+nLHR3uxzF9bNXhzTgdamCWIPJ8ZF5vYs2Y6JxPSoWj2KVv+BLg1VnwsvXv8QjjlbgZt4nTpuodJp/I1afsqBRlZkjnXlpf1Y/rRnGvkLMJovJtUqoIr4cLADNeZpEbMOgrvMS6Ac2Ny1w/Ef2Gjpd3wC/flORIEabO+GRDy5nos++pWaK+81BTQYlo2HvA3QTygrSI9iv5scQftO7kVZaZRESym1JQ9DsGDyl3anPeEZY2pyOdWnYjDAsCt2XErBuFFPUan0n1h0AVKzju9u1ElQd0yyiSm+W5A8p2RVV8Gs9kXdyTfnePp6b+ExWoATNUVUbLk/fgPtib60b40B/xBA6LA/hZWxKT2MQpzzJ4qQ+N18yItTlk0qUzksAAvP04865aF+5Vpc1qQUY
 gIPuDkPL
 gp6f+UMJDQTk8X2W0CBfBFsnQ+RlQ4zs+PPVvzGS9G1Q90SRS6fh25Fupt3MCekFp7EDHUBqKmQNqNsgSGbVgCGmKmi0faX8krSickyBKv41f14Slcup3GYFrHfMyqM7MqyXwUWIRia9ThOyyY1TOo6h8TIwRzx3QhR3Q6LwCMSFcOfoYQfSWlmEKliOpS7KnSp4AbZSU4pS2O6oWXPYgv3NrohU+BCDly/RFzdTKhgq+9DwsdNHw1q7q5vvjA+59NkytzQknDsKOdS2KK6/d5oPr8l/EXrn589JVkbM0rLTqU68O+cIHN0thVwdoM4uSHWdBBTyKzaCMA5aSCtorXbTqd+XXsMObqIO+9Mix18GX0tNxFfUdVm1WLD+yFTOVvZiHa87HwZ38nuaXtQAU5h/wy5Z6541fdm52iIoXrHLh53P/ifuks3OD6RNGseDA5ZAC6jlGJkgWZfF7ooqCGZgdn5YJGJv4x0zVBGBoCTLOjC17XmIt3EYY7lbHRlQ9+MuRK8ddTTJd2848y5rtlTu03Y/qsf8KvNIf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signaling every process inside an nsexec from userspace via /proc is
racy against concurrent fork() calls.

Teach pidfd_send_signal() to dispatch nsexec file descriptors to
nsexec_send_signal() when info is NULL and flags is 0. Require an
ancestor active PID namespace, walk the nsexec's PID namespace IDR
under tasklist_lock, and deliver a validated signal once to each thread
group including in-flight forks by member processes, aggregating
per-process delivery results.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h | 10 +++++++
 kernel/nsexec.c        | 59 ++++++++++++++++++++++++++++++++++++++++++
 kernel/signal.c        |  4 +++
 3 files changed, 73 insertions(+)

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
index e6d772482d1f..6eee61c30f3c 100644
--- a/include/linux/nsexec.h
+++ b/include/linux/nsexec.h
@@ -20,6 +20,7 @@ struct nsproxy;
 struct pid;
 struct pid_namespace;
 struct rusage;
+struct siginfo;
 struct task_struct;
 struct user_namespace;
 struct waitid_info;
@@ -79,6 +80,8 @@ void nsexec_copy(struct pid *pid, struct nsexec *nsexec);
 void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 long nsexec_waitid(int upid, struct waitid_info *infop, int options,
 		    struct rusage *ru);
+int nsexec_send_signal(struct file *file, int sig,
+			struct siginfo __user *info, unsigned int flags);
 #else
 static inline void nsexec_put(struct nsexec *c)
 {
@@ -103,6 +106,13 @@ static inline long nsexec_waitid(int upid, struct waitid_info *infop,
 {
 	return -EINVAL;
 }
+
+static inline int nsexec_send_signal(struct file *file, int sig,
+				      struct siginfo __user *info,
+				      unsigned int flags)
+{
+	return -EBADF;
+}
 #endif /* CONFIG_NSEXEC */
 
 #endif /* _LINUX_NSEXEC_H */
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 1df16f70b456..895cc8c3429d 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -297,6 +297,65 @@ long nsexec_waitid(int upid, struct waitid_info *infop, int options,
 	return ret;
 }
 
+/**
+ * DOC: pidfd_send_signal
+ *
+ * ``pidfd_send_signal(nsexec_fd, sig, NULL, 0)`` delivers ``sig`` (or ``0`` for
+ * a permission and existence probe) once to each member thread group in a
+ * running nsexec. ``info`` must be ``NULL``, ``flags`` must be ``0``, and the
+ * caller must run in an ancestor active PID namespace.
+ */
+int nsexec_send_signal(struct file *file, int sig,
+			struct siginfo __user *info, unsigned int flags)
+{
+	struct nsexec *nsexec = file->private_data;
+	struct pid_namespace *pid_ns = nsexec->ns->pid_ns_for_children;
+	bool any_success = false;
+	bool any_other = false;
+	bool any_perm = false;
+	int other_err = 0;
+	struct pid *pid;
+	int nr;
+
+	if (info || flags || sig < 0 || !valid_signal(sig))
+		return -EINVAL;
+	if (!pidns_is_ancestor(pid_ns, task_active_pid_ns(current)))
+		return -EXDEV;
+	if (READ_ONCE(nsexec->state) != NSEXEC_RUNNING)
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
+						  PIDTYPE_MAX);
+			if (!err) {
+				any_success = true;
+			} else if (err == -EPERM) {
+				any_perm = true;
+			} else if (err != -ESRCH && !any_other) {
+				any_other = true;
+				other_err = err;
+			}
+		}
+		read_unlock(&tasklist_lock);
+	}
+
+	if (any_success)
+		return 0;
+	if (any_other)
+		return other_err;
+	if (any_perm)
+		return -EPERM;
+	return -ESRCH;
+}
+
 static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct nsexec *nsexec = file->private_data;
diff --git a/kernel/signal.c b/kernel/signal.c
index dd770e68faee..217e99c6ac63 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -37,6 +37,7 @@
 #include <linux/capability.h>
 #include <linux/freezer.h>
 #include <linux/pid_namespace.h>
+#include <linux/nsexec.h>
 #include <linux/nsproxy.h>
 #include <linux/user_namespace.h>
 #include <linux/uprobes.h>
@@ -4181,6 +4182,9 @@ SYSCALL_DEFINE4(pidfd_send_signal, int, pidfd, int, sig,
 		if (fd_empty(f))
 			return -EBADF;
 
+		if (nsexec_is_file(fd_file(f)))
+			return nsexec_send_signal(fd_file(f), sig, info, flags);
+
 		/* Is this a pidfd? */
 		pid = pidfd_to_pid(fd_file(f));
 		if (IS_ERR(pid))
-- 
2.47.3


