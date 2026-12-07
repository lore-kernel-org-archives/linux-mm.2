Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 385E4606B5A8
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iom5PoqM
Received: by kanga.kvack.org (Postfix)
	id 807336B05CB; Sun,  6 Dec 2026 23:42:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 790AF6B05CC; Sun,  6 Dec 2026 23:42:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 631946B05CD; Sun,  6 Dec 2026 23:42:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 28B2F6B05CB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:19 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9CE9640918
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:18 +0000 (UTC)
X-FDA: 85515940356.20.929521B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id E96BF4000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:16 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iom5PoqM;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618537;
	b=n1nZzFBIY5EvEPZPW6rz91cv3GJtX9utJJtwhY0xS0SgsnqR0avkkUjBiCO4FyxLbB8u7H
	utduPXGnhKkt6TiPl1lutycmwKD6VXdEvBto26koAPEND0WtjQmRB+3R/6PLohakP8Rico
	r0FbENEyXNhfL69BRdQ5PVBXMMGxdyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JMYI4Qd9SCCse39FMo1f0e8/Vo+onoMqj4QQE3to35s=;
	b=8akn4oEKgX2LWGJBgz9Hq1R6SHZX0UciSd86XkwIyfZFa8FbgU9lxaJdJeM/bm5jSs5oM9
	jAvhrwLuXKFQg7t6HQfTvKjWaz0KvGfkig2qwme0C+T7qsSdXR2iVTFwhI7IsKb6yDVv7h
	RuF7DEyU6FWt6sH6SOmT68vJ4BNzDv8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iom5PoqM;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 9AA6D41B41;
	Mon,  7 Dec 2026 04:42:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C181B1F0093B;
	Mon,  7 Dec 2026 04:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618535;
	bh=JMYI4Qd9SCCse39FMo1f0e8/Vo+onoMqj4QQE3to35s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iom5PoqMOG/CtaA+qV6cyw17NpZuqjh23Cau3/2zcV6MdDjNylhwom4CkiyfayFi2
	 wYlmFl308H1xxij/g7iY2X84oirzy0ghPzl7l03inyT6YYs7/6WqAqruYEVcvfWWxS
	 QKkE9hXkbQSmUwfCFd9NjpE1T+5l+tX5D3lnwCYwsWKBIBUyZFgFT8XsqEe7rf0+6a
	 wzb2ku314jVmf6qiMWvpfNb9ahvhQroHJteCmcnPB70YK0eIyU5pLQzqkMEmn16oO3
	 ESgWDaM9nHhAh5T+F6JP/wtYO80Gxmx/L8rbxd/a5PAFWdDkMRb1yXDfbgLIjFQTXw
	 Nd1Pnn8Y/x+2w==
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
Subject: [RFC PATCH v11 20/29] signal: Support run fds in pidfd_send_signal()
Date: Mon,  7 Dec 2026 06:40:33 +0200
Message-ID: <20261207044042.3902629-21-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E96BF4000A
X-Rspam-User:
X-Stat-Signature: 7jw9gyr4yzd8zxetp361u5dqh7g9tkqn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618536-857594
X-HE-Meta: U2FsdGVkX191CrXUYIkZHmPxptSteKTN3tjoAR3LfaYrMtkbZ4ZLeR+FEbu65n+pczs761S282skVKcb1y7Sn8qH9Y1CsS2+E7Ev+sLAl+mItCwp4XjmVRlPsQfy7NVaTbI5GcE8qyGZmsWhEXl9R+DS3Q0Tm5UrjVoDcQOrf+7qxcEUEBjbqgXCJ87usc+t8WIBIYB8HM9PYYWFBV2o9C5lweneSaiFBpPLnKq1Tc8Q7C7WtWqN0MgSq08YtCm2aIORhVzA8hSyo2QGZb0XHfuFZQdkHxajkT6LSEuNfg32NOZEQ8zdy9m+orICpB2ARCZ3UBsifbdZ8g2Fe/PwTErwP+zjdgttcc2gNqI7Gy8oQ03+DSu039RgW/E43Y8LJ+YfzCDn8C5G/km3YM9j5aDDZDTLqvym+qBsCoXGauMHp96ER4d1a983OsDvS/u075wEiVK/uAUdiaT34XWiGECrJwHm1o0jtXT8YSKNSk0PLi2s+p6F47+Fq4aLjcZbnRRWDRibNMJEEQv3cH30dm1Yy99smicuG3xvWYN1BZ9sGEVnYpiFjbQLaLwEBqJ/Pb4pJBWJQPMtOpKXzA3SxJXf0rm6GGM2yX23L94z8FJ7wozpIdq3Ig4cNWoHE0wOVlvKdkwSXfn2dT2G8ZM0x31ifJVZ5ojKZcpdu6Wc1J2tbxixKmIXtURyyqnkju360qlDL88JdXGORGt8uK30+SEd7D+HJgPKcWSLoUzS8s6hNC0vAJklw2wVleiGwzALMwlnYPpCEpoPFf/Ei1KePgUniSEI3j7h5+S8G6qQowWaforqrs5sOL/M3nKhrIycyZyW+F/kZoLHGsBscgw/OZu9OazgNia99vaQuEmjp+cgenFcmPv85sm+NoX4vgea3j0ayREp1E0MwyOEvy8IpzKW1Hcw+u23DkFdK3SvsgVeI7hIhnDCSiBYZvb9qtaVq3TOM4zFrfPorIR4XR1
 YhmkZILw
 66haAyRlTqDsgNkfrOEhLE8LZ1dkLfw32awmfwz2coAxkQUtNiqAOkgqlL18McPIYn3B89L9wGyG51B+xDqepfZ4PrGxAEbo8G1xKS8NpnF4uoPXsRMv62jP5hxrvQEkfGLS4pw+cgIT2CYUr4EfeASesETebz4gnDUFsv67HnHvKPY8RIoiVQZkZKStLhAS+L0DEJ4mIoODdZGUpncTEVG3ULo+K9KVN1D1v3BQukPY4VQggzcMWvLBYXBIww21bzlCUlbYsCTvHO+ei64u77pb9sxuTBjGVeP1pd3zY1ZuqcgUZMh3CFYt+wC+oCO9JTzq7YgmvvdRjtaJN4YmWO42pvBMv08Gxpc5bBGhitiqp5jCUWFyRXvuWxPa18ECSuFDOzqfVjTQRJYm6oVC6vqteprsfbYMF3VZMFura6xOrC74v5NFyLs0imAIcwXNP477ggobbkcuF2zOin94N7DFc56PbMSwMFC58hO4F+sxNJkgeemodX3s4OLAH9GiUWUGPA8H5nf7FEtRAdL530UESOtj6RP1zKQ6E92vJBnXm/Fc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signaling every process inside a run from userspace via /proc is
racy against concurrent fork() calls.

Teach pidfd_send_signal() to dispatch run file descriptors to
runfd_send_signal() when info is NULL and flags is 0. Require an
ancestor active PID namespace, walk the run's PID namespace IDR
under tasklist_lock, and deliver a validated signal once to each thread
group including in-flight forks by member processes, aggregating
per-process delivery results.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/runfd.h | 10 +++++++
 kernel/runfd.c        | 62 +++++++++++++++++++++++++++++++++++++++++++
 kernel/signal.c       |  4 +++
 3 files changed, 76 insertions(+)

diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index 910cbcd07fed..f5213dee4db7 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -14,6 +14,7 @@ struct nsproxy;
 struct pid;
 struct pid_namespace;
 struct rusage;
+struct siginfo;
 struct task_struct;
 struct waitid_info;
 
@@ -24,6 +25,8 @@ void runfd_copy(struct pid *pid, struct file *file);
 void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 long runfd_waitid(int upid, struct waitid_info *infop, int options,
 		  struct rusage *ru);
+int runfd_send_signal(struct file *file, int sig,
+		      struct siginfo __user *info, unsigned int flags);
 #else
 static inline bool runfd_is_file(struct file *file)
 {
@@ -49,6 +52,13 @@ static inline long runfd_waitid(int upid, struct waitid_info *infop,
 {
 	return -EINVAL;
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
index 7650e2f04b57..a8df3d78534a 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -376,6 +376,68 @@ long runfd_waitid(int upid, struct waitid_info *infop, int options,
 	return ret;
 }
 
+/**
+ * DOC: pidfd_send_signal
+ *
+ * ``pidfd_send_signal(run_fd, sig, NULL, 0)`` attempts delivery once per
+ * member thread group in a running run. Use ``sig == 0`` to probe existence
+ * and permission without sending a signal. ``info`` must be ``NULL``,
+ * ``flags`` must be ``0``, and the caller must run in an ancestor active
+ * PID namespace.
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
+		return -EXDEV;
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
+						  PIDTYPE_MAX);
+			if (!err)
+				any_success = true;
+			else if (err == -EPERM)
+				any_perm = true;
+			else if (err != -ESRCH && !other_err)
+				other_err = err;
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
index dd770e68faee..edc72d870a3b 100644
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
@@ -4181,6 +4182,9 @@ SYSCALL_DEFINE4(pidfd_send_signal, int, pidfd, int, sig,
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


