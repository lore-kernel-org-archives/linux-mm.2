Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 111CF60A5BE6
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPHaLzJk
Received: by kanga.kvack.org (Postfix)
	id 14B3C6B05D1; Mon, 30 Nov 2026 22:11:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0858F6B05D3; Mon, 30 Nov 2026 22:11:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCD386B05D4; Mon, 30 Nov 2026 22:11:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D3126B05D1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D360740D40
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:41 +0000 (UTC)
X-FDA: 85493939202.17.FA4B7A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2EC95A0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:40 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SPHaLzJk;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094700;
	b=lRWEvL8S7/Ihoh7I4tgzIIyBTHPoF+08urIcTt6MEdnVxY7CYFdZK25uzMGMJW5+vwaeg8
	Hxt43g377zVouzE6aO8P713TT6MRubrtx4uyZW6wrtZBtkoKGPA+9Fat02cgrj+MRjF6md
	Xy4TuOsia63IVIjsbBe1TaFHrl3KhU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wJnqg5ovulVP8pJ/uYKd8suixzl4eViczA/r+W0sC6U=;
	b=05cm+OXcQG/8ilhb00NneS2mUp/3J0jLqpEF5NC6Kt1fMrkGzlOunZJxMCiHr0Dlk0H4mt
	8CoVb9p93gCRio/uu2fPv4kk0GR6Z7PgosyX9FVpqgN3G1XPcW4SaVgk3aCqRHRiAqyHKf
	ILk4AQuP2dnE/X3tLTKxe6k5MGtYYSs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SPHaLzJk;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5198F41283;
	Tue,  1 Dec 2026 03:11:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 71F751F00930;
	Tue,  1 Dec 2026 03:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094699;
	bh=wJnqg5ovulVP8pJ/uYKd8suixzl4eViczA/r+W0sC6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SPHaLzJkT10z74iwheVxxsfpqq4kjEDcCZqUoUjNbeV1TFLlOe6k960JUsp0ixav4
	 098myv1KEb4t4py8Fz3If1JKX0XfwIi+WWtqwgR4KlFooiBJNCPxO9b8NJbAJbBbqd
	 bu2K/e8ZNBbbFYO8tkoE15RfeGGJvSjhZn7d2a9hKB6Ludz4RLgqDUblgny4fGio5N
	 Y7Z52vDY3vsCDTrBd0y5C6e7nyHhI0AfrMPV2OXOK7nBGVB2lZEVi8ONYF675pZtG6
	 W3IXl1X5ks/kP0Kk+mWKiHFQz5f7vW3UV0hfg7ZCm5ghyU43mGg6xU0bi9/C0KdmC4
	 uW4OWFOUR+b3A==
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
Subject: [RFC PATCH v9 17/29] exit: Support P_NSEXEC in waitid()
Date: Tue,  1 Dec 2026 05:09:49 +0200
Message-ID: <20261201031002.593830-18-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 2EC95A0013
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nssnbtzizsr47jwugenw9zzbo5pxe8sg
X-HE-Tag: 1796094700-978198
X-HE-Meta: U2FsdGVkX1++4oFH4WYvnJeWueZweeYCI7cVFiYQXhgLl5bmoKQILatUgl6jOsO/kXzFUyCCSkpCazdtkjLUxkIfdLFtFh7Bid2lFlV2ezpjIZ8061IBHrzYeiOoFdUz5CTMKW2dzxmnbQ3lnHHupPAr8YFcZgGzZ7N6HuUwlde6ZlTN6Dt7v4Aog8y7s61xSUd/1CxqnFjT4pMQ1CDpnrxdkqFVIXcKPDbeExnk8CKi+8r2dfjdI1a7Gtr3s0ZZyG/Jpw4yTPF8NXy6ulH4Y440HQ6z7eyffrfz9Q4AjvoszyMXweGcalGFSTPBFwBEmJ7z0q5MXDjRiEY07wt/X3+x224ZArGKZ68+AmsNyt3ZAH1zWtIVb41k0AtFrYbaJ8Tw04RUdY1d4rGxTA1gOWWdoOWjl7RpJOcGAGGPPY1MbbBVTplGm/9nmkbsIF1gZX7a03nrIEbksRnsZrsYBlwxnBcUgdsFWV5BbLcp/70OOeOOkmjGRDyN4f3NCeywBMfxcU4EK28alaZGnznLgm0uTCHD67WUQPxM9kuWjZEZLgyubp/7aMeGQDnGIDw1f3VmINboxHmOg42MYj5EN721TrtMFevfzfWrz9BTdAll6Gx8w88MvVjOB8eWKA/SGpQuFuR07OSSx/uIL/8jEE/Zx/OnzO2ajMqIPT6MCwQBcVGktTdCpmOqCZ63UQwrsxLB7D+oTwM4d1VCC8rU3C9xIz+K+ZrOFT8WcMNTmyW2oJgoVjEBfKE4jkMTMvZ6P6EAXuCCx/hWzldkMOLGih7wE1056epQez+mU8YvWu9lzkkz6Zm67Huj//QvVT73yWa84x7w5vmlbtJjyI/knnWG0mzxbSTX2NzhhGO+XkBXWLRo1ChDI3+N7UexD7m9hOOZ+xBYMpjtJS4lq3FjqJaeQdxiHdkc0JqCNXx/R9ovdLHAK3f6f4yrWzm977J7yOA63A+R5L0ygbV66L7
 eVWCLSLP
 GiueD9HZ0CCv1n+C7IwtSQRxZ9//i+Oyn5qiMOoSzctXZfg4hGmFSZezJe0eMePzS9EEpQnVvN/y0CE/Wsvfj/N5CnFfkXw2RR+hZ8tUJRf0WAAooX8AU32LAizWbd+72C5xOA7wCHIvXfED99BJ7CDIZlt216nrU4SA8etZGFuuq9sjW8jKYmNRVKvzgYShUhd8qjbuka1vTMLULTyq1cQ5GO0WUP+jppUQ+psQSRCYYAfUvzoaqcBGF88su8N2s4SqRujG3NPD9ETw1csmMyHd0IFV9EA/GrKFxW+OkkSpbY70FuzIwkHkZKnb4mMg6CRYlr1tXc7M79Xna9DfIs3xVPdFleIaR4hUO29bw6NSE6h00JSSb+Pz0ilgquUDWzsvyp3NqDrIsDdQbrby7SqJH3E8YAj0Dc1y53myI5NCPkQkWZfc71BG3929XFxoPpshmdMNtucd6lY8vAgWrvH9I4Kmp9JeMxDla+KMoRj4ONbhXovbo+Etkgew6Qo8oZ2aXcUqp82S/gjdw4aRK/rMqBo2m6CJbMQCxomhSWpbMX3AsRtWVNjjNIw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wait4() and waitid() only allow a parent or subreaper to collect exit
status, so an external manager holding an nsexec file descriptor cannot
wait on an nsexec init process forked by another process or observe
exit status multiple times across observers.

Add P_NSEXEC to waitid() and wire kernel_waitid() to nsexec_waitid()
to wait freezably and interruptibly on an nsexec file descriptor until
the nsexec reaches NSEXEC_DEAD and populate siginfo_t with init's
caller-visible TGID, munged UID, and exit status without consuming it.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h    | 10 +++++
 include/uapi/linux/wait.h |  1 +
 kernel/exit.c             |  4 ++
 kernel/nsexec.c           | 83 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
index 443561072578..e6d772482d1f 100644
--- a/include/linux/nsexec.h
+++ b/include/linux/nsexec.h
@@ -19,8 +19,10 @@ struct file;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
+struct rusage;
 struct task_struct;
 struct user_namespace;
+struct waitid_info;
 
 /**
  * enum nsexec_state - nsexec lifecycle states
@@ -75,6 +77,8 @@ void nsexec_put(struct nsexec *c);
 bool nsexec_is_file(struct file *file);
 void nsexec_copy(struct pid *pid, struct nsexec *nsexec);
 void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
+long nsexec_waitid(int upid, struct waitid_info *infop, int options,
+		    struct rusage *ru);
 #else
 static inline void nsexec_put(struct nsexec *c)
 {
@@ -93,6 +97,12 @@ static inline void nsexec_exit(struct pid_namespace *pid_ns,
 				struct task_struct *tsk)
 {
 }
+
+static inline long nsexec_waitid(int upid, struct waitid_info *infop,
+				  int options, struct rusage *ru)
+{
+	return -EINVAL;
+}
 #endif /* CONFIG_NSEXEC */
 
 #endif /* _LINUX_NSEXEC_H */
diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
index 85b809fc9f11..0841fb44ed10 100644
--- a/include/uapi/linux/wait.h
+++ b/include/uapi/linux/wait.h
@@ -18,6 +18,7 @@
 #define P_PID		1
 #define P_PGID		2
 #define P_PIDFD		3
+#define P_NSEXEC	4
 
 
 #endif /* _UAPI_LINUX_WAIT_H */
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..798aad3d59c2 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -71,6 +71,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/uaccess.h>
 #include <linux/pidfs.h>
+#include <linux/nsexec.h>
 
 #include <uapi/linux/wait.h>
 
@@ -1803,6 +1804,9 @@ static long kernel_waitid(int which, pid_t upid, struct waitid_info *infop,
 	struct wait_opts wo;
 	long ret;
 
+	if (which == P_NSEXEC)
+		return nsexec_waitid(upid, infop, options, ru);
+
 	ret = kernel_waitid_prepare(&wo, which, upid, infop, options, ru);
 	if (ret)
 		return ret;
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 8c3726b05d55..1df16f70b456 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -16,6 +16,7 @@
 #include <linux/wait.h>
 #include <uapi/linux/wait.h>
 #include <linux/file.h>
+#include <linux/freezer.h>
 #include <linux/fs.h>
 #include <linux/anon_inodes.h>
 #include <linux/nsexec.h>
@@ -41,6 +42,8 @@
 #include <linux/idr.h>
 #include <uapi/linux/nsexec.h>
 
+#include "exit.h"
+
 void nsexec_put(struct nsexec *c)
 {
 	if (!c || !refcount_dec_and_test(&c->usage))
@@ -214,6 +217,86 @@ static long nsexec_share_nsfd(struct nsexec *c, unsigned long arg)
 	return 0;
 }
 
+/**
+ * DOC: P_NSEXEC
+ *
+ * ``waitid(P_NSEXEC, nsexec_fd, infop, options, NULL)`` waits freezably until
+ * ``nsexec_fd`` reaches ``NSEXEC_DEAD`` (unless ``WNOHANG`` or ``O_NONBLOCK`` is
+ * set) and writes init's exit information into ``infop`` without consuming it.
+ * ``options`` must include ``WEXITED`` and may include ``WNOHANG`` and
+ * ``WNOWAIT``; ``rusage`` must be ``NULL``, and the caller must run in an
+ * ancestor active PID namespace.
+ */
+long nsexec_waitid(int upid, struct waitid_info *infop, int options,
+		    struct rusage *ru)
+{
+	struct pid_namespace *pid_ns;
+	unsigned int f_flags;
+	struct nsexec *nsexec;
+	bool nonblock;
+	int status;
+	kuid_t uid;
+	long ret;
+
+	if (upid < 0 || ru)
+		return -EINVAL;
+	if (options & ~(WEXITED | WNOHANG | WNOWAIT))
+		return -EINVAL;
+	if (!(options & WEXITED))
+		return -EINVAL;
+
+	CLASS(fd, f)(upid);
+	if (fd_empty(f) || !nsexec_is_file(fd_file(f)))
+		return -EBADF;
+
+	f_flags = READ_ONCE(fd_file(f)->f_flags);
+	nonblock = (options & WNOHANG) || (f_flags & O_NONBLOCK);
+	nsexec = fd_file(f)->private_data;
+	pid_ns = task_active_pid_ns(current);
+
+	if (!pidns_is_ancestor(nsexec->ns->pid_ns_for_children, pid_ns))
+		return -ECHILD;
+	for (;;) {
+		enum nsexec_state state;
+
+		scoped_guard(spinlock, &nsexec->lock) {
+			state = nsexec->state;
+			if (state == NSEXEC_INIT)
+				return -ECHILD;
+			if (state == NSEXEC_DEAD) {
+				ret = pid_nr_ns(nsexec->init_pid, pid_ns);
+				if (ret <= 0)
+					return -ECHILD;
+				status = nsexec->exit_code;
+				uid = nsexec->init_uid;
+			}
+		}
+		if (state == NSEXEC_DEAD)
+			break;
+		if (nonblock)
+			return (options & WNOHANG) ? 0 : -EAGAIN;
+
+		ret = wait_event_freezable(nsexec->waitq,
+					   READ_ONCE(nsexec->state) ==
+					   NSEXEC_DEAD ||
+					   READ_ONCE(nsexec->state) ==
+					   NSEXEC_INIT);
+		if (ret)
+			return ret;
+	}
+
+	if ((status & 0x7f) == 0) {
+		infop->cause = CLD_EXITED;
+		infop->status = status >> 8;
+	} else {
+		infop->cause = (status & 0x80) ? CLD_DUMPED : CLD_KILLED;
+		infop->status = status & 0x7f;
+	}
+	infop->pid = ret;
+	infop->uid = from_kuid_munged(current_user_ns(), uid);
+	return ret;
+}
+
 static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct nsexec *nsexec = file->private_data;
-- 
2.47.3


