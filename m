Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83BCE606A68B
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vs703cOo
Received: by kanga.kvack.org (Postfix)
	id 7A3A16B05CD; Sat, 28 Nov 2026 18:59:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DE986B05CE; Sat, 28 Nov 2026 18:59:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 531D56B05CF; Sat, 28 Nov 2026 18:59:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D3986B05CD
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 19D2814078F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:30 +0000 (UTC)
X-FDA: 85486197300.30.7AD37D0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7EC6E1A0009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:28 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vs703cOo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910368;
	b=j9RjVuehrdyo/MSCULIIyQ/w7GGL4eUWcI58H33/f4iHShxSFSUTgvIxdqCL2+8+QObiSB
	0r9oTai/BiKzoPrIzbYFNCRpizSgxTB/6azD225vqAyrgBWbsxJRLtHt9ofmww1ddig4c2
	0g3+KekJqPOoxJU9gxqEwRbIl1HHcvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910368;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y0MgelrYi77sA66Yjpa4TU/dHncwnydQojCxYm0URrg=;
	b=dKsRtfeoUti6KAAB5BqxFY//zTfq/Ye/VP0jLUC/92WTBJEVfbLfW3zVXff+2BmNbN1Swr
	jmshzb4+Yz7PJz5PD6f7W3+jh8jcgENmn9No/xh4Le3k3cIZ9ubWpkzB0+kCPjf5QNehIo
	tTQXFRFFoc+HpP2q9vR4vlsYWnRMGVE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vs703cOo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id D03C0414FB;
	Sat, 28 Nov 2026 23:59:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EE9AC1F0092B;
	Sat, 28 Nov 2026 23:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910367;
	bh=y0MgelrYi77sA66Yjpa4TU/dHncwnydQojCxYm0URrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vs703cOoMBTo1Fm++cvbRrrDGaTg38xTt4IxHmMW5QhpjF+B2LYTdUINV1/8e2Jw2
	 +YNjOzJUy9dJl78LZCzdYDE2TBKZ8MPILMEHa8FymtaSFi7Ws/yeaqUs54lB8f9Vdc
	 m+CnjxpbmRULYMR3r6f0NP1ZlzBdwTmT9o7baxYNK4W9d6l4HlP5Ggk5z6099V+efF
	 4Dptt7tEhmR160Xbs+ZWd72AVh1ZT2dGKkFJlGce5gTqyL/bM0NQgkz7I1IBKqBATf
	 DDLT2l8AYBZ8pczuvzUii0qQ2bXgLxZ+xDR5eG0W3D46UJTdm9vmTd25WsvTDuyjmR
	 FHDescOQ+YRug==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 17/29] exit: Support P_USERLAND in waitid()
Date: Sun, 29 Nov 2026 01:57:56 +0200
Message-ID: <20261128235808.2369970-18-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7xha1hqqwgq9hpn6pks59uukmdwdjbgs
X-Rspamd-Queue-Id: 7EC6E1A0009
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910368-106636
X-HE-Meta: U2FsdGVkX1/wP2nAoxEjwxPZz64E43ubY3tYtZOnXgJ22PbgtsvOkHlAIkZdz5N3N2+VB061Bz4wotUqi6leedkBYk45rRSqf+NYwvlKWL+mPAN6B+mN9C/vXYduQI7a+0CT5Px8oAFiU4QVPXgxUIE0CMC0zRpoK37NyOnUWR+Z2zgwBVGPe+06v/o10Yg+0MLo9X8jUtoPNCXcyz5UG1dktlXgwjEmygJtvYnlyQdIGHK8k9wBgA0a1SjxVx36ZQ5waRFoIZWC1n5XFAP+qCqATuTjvJVnWOy8YiDfLUpSKFN6wby4FI++sMlHtLkLWnlX6e3c9DptdiMBHmhSjqsgYY1LkxXfpXZvmvM9I48zUiol6kiufOkNV5fKPIG1hcbFkXogMKfE98xKQzxfLLE5l89cW2/XGdYjbEG4TfnyNXJLiJDOJJKSQhMidWLldesWiDP/0Kux0E92FSMJm++OTo4c0gVZH8sIW7uYeOVQ0OJkwXTmMFhDvf/ndzpi/OYEZe29ePiYajSjDNKlvODB5BnAuT7q3ybcI4phDMc8C/cYFCAP4CDDU4TMD1O6dKrEjJWsx/gABEHwZ/0ppW3/HpXpf0VQ5F3ERXzszl9+jeHTWeOVP8PP+sBkYj1Gs1cX1xEYvNaB/+q7SUbvAwTZpaZ1FfI2VKdRRRHnenKoFGwWkpnfv+5/SXcWX+uq2Ekeeo8fOeoDuNWowaiFlghA5WJWDKSkgUBWFG4kuXmPFqkLNskPCL3qMbWIr0ZEc5mC3cBcYXDUy5lhVZJ7TKUQrbComU+5JINwyeSX9EUeGWdSyqNGm/Df9qz5gf29HhoPrY1Cqqq7KJkDeC2P6Pdo3l1HyToYkqLHLfIvOZ3w1zVaquN938KToJhVO/CgrOpMnVT+bQA3YZS+N64DxjkYUU0Ozkv9enEd9/i5GMPTdbj62ZFJVXvMG/BOJKT6tzBL3HZxZHt4JYGD82S
 ArQrZkZP
 ciTIiEKLrkg78bnwxPbczvutNrklInRNeRVuRzsEa14EL5WGXni50fu4ibqKYJfMy4bCjgGohXimRVMoGPFUsayLs9ynZ4oF2yaetENv2QUcBgrEX69ajBf6TtoXjA7iYdwDYprzMB4043z8em56i54BC8GZR0Rmw5MogdOPGKCTAJFpB8UrOx6iWNj1ZnZLNX5LHNtqrWH87/4n3Cf5NQ811vxMQBUa4MYwe5DydqH9Qwh9fs6Bylz4s0M0aDQ4m8i3/ltLOcOLv2UieA7lpvq1DGswJ5GxnJZx00woDys8K6As6R2tr2UX7t5fpzJ1XnH9O/8BAowo8MJDchlEV+Ybhy97IVIzcqnH8JvxGD2jniNrfQ2jbwMgMVhjKBfPHQaxZWWvfEaoah1pbZk/uHKmWbLBjyxdTM1IVFTzvZp8O9WkEuucOJsMP3SMDhWQ79bu1dZ9e47R2RbpW1TPs9F59C86NT+2KzawW9nGFwu7j4UYD8Mm2U2Nxk2cbQPBgCjwbgG/uD/8zGo65syMDZDEOdJawNKH8C5wK0tlB63CWSaoU17/BNRXutkRJXYyyrdYA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wait4() and waitid() only allow a parent or subreaper to collect exit
status, so an external manager holding a userland file descriptor cannot
wait on a userland init process forked by another process or observe
exit status multiple times across observers.

Add P_USERLAND to waitid() and wire kernel_waitid() to userland_waitid()
to wait freezably and interruptibly on a userland file descriptor until
the userland reaches USERLAND_DEAD and populate siginfo_t with init's
caller-visible TGID, munged UID, and exit status without consuming it.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/userland.h  | 10 +++++
 include/uapi/linux/wait.h |  1 +
 kernel/exit.c             |  4 ++
 kernel/userland.c         | 83 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/include/linux/userland.h b/include/linux/userland.h
index 277a0568d8e9..8605b6cbb68a 100644
--- a/include/linux/userland.h
+++ b/include/linux/userland.h
@@ -19,8 +19,10 @@ struct file;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
+struct rusage;
 struct task_struct;
 struct user_namespace;
+struct waitid_info;
 
 /**
  * enum userland_state - Userland lifecycle states
@@ -75,6 +77,8 @@ void userland_put(struct userland *c);
 bool userland_is_file(struct file *file);
 void userland_copy(struct pid *pid, struct userland *userland);
 void userland_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
+long userland_waitid(int upid, struct waitid_info *infop, int options,
+		     struct rusage *ru);
 #else
 static inline void userland_put(struct userland *c)
 {
@@ -93,6 +97,12 @@ static inline void userland_exit(struct pid_namespace *pid_ns,
 				 struct task_struct *tsk)
 {
 }
+
+static inline long userland_waitid(int upid, struct waitid_info *infop,
+				   int options, struct rusage *ru)
+{
+	return -EINVAL;
+}
 #endif /* CONFIG_USERLAND */
 
 #endif /* _LINUX_USERLAND_H */
diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
index 85b809fc9f11..edd39c2cab96 100644
--- a/include/uapi/linux/wait.h
+++ b/include/uapi/linux/wait.h
@@ -18,6 +18,7 @@
 #define P_PID		1
 #define P_PGID		2
 #define P_PIDFD		3
+#define P_USERLAND	4
 
 
 #endif /* _UAPI_LINUX_WAIT_H */
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..5b0bd3a9187c 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -71,6 +71,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/uaccess.h>
 #include <linux/pidfs.h>
+#include <linux/userland.h>
 
 #include <uapi/linux/wait.h>
 
@@ -1803,6 +1804,9 @@ static long kernel_waitid(int which, pid_t upid, struct waitid_info *infop,
 	struct wait_opts wo;
 	long ret;
 
+	if (which == P_USERLAND)
+		return userland_waitid(upid, infop, options, ru);
+
 	ret = kernel_waitid_prepare(&wo, which, upid, infop, options, ru);
 	if (ret)
 		return ret;
diff --git a/kernel/userland.c b/kernel/userland.c
index 90931e3a0bf6..3eaf45dca9e5 100644
--- a/kernel/userland.c
+++ b/kernel/userland.c
@@ -15,6 +15,7 @@
 #include <linux/wait.h>
 #include <uapi/linux/wait.h>
 #include <linux/file.h>
+#include <linux/freezer.h>
 #include <linux/fs.h>
 #include <linux/anon_inodes.h>
 #include <linux/userland.h>
@@ -40,6 +41,8 @@
 #include <linux/idr.h>
 #include <uapi/linux/userland.h>
 
+#include "exit.h"
+
 void userland_put(struct userland *c)
 {
 	if (!c || !refcount_dec_and_test(&c->usage))
@@ -213,6 +216,86 @@ static long userland_share_nsfd(struct userland *c, unsigned long arg)
 	return 0;
 }
 
+/**
+ * DOC: P_USERLAND
+ *
+ * ``waitid(P_USERLAND, userland_fd, infop, options, NULL)`` waits freezably until
+ * ``userland_fd`` reaches ``USERLAND_DEAD`` (unless ``WNOHANG`` or ``O_NONBLOCK`` is
+ * set) and writes init's exit information into ``infop`` without consuming it.
+ * ``options`` must include ``WEXITED`` and may include ``WNOHANG`` and
+ * ``WNOWAIT``; ``rusage`` must be ``NULL``, and the caller must run in an
+ * ancestor active PID namespace.
+ */
+long userland_waitid(int upid, struct waitid_info *infop, int options,
+		     struct rusage *ru)
+{
+	struct pid_namespace *pid_ns;
+	unsigned int f_flags;
+	struct userland *userland;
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
+	if (fd_empty(f) || !userland_is_file(fd_file(f)))
+		return -EBADF;
+
+	f_flags = READ_ONCE(fd_file(f)->f_flags);
+	nonblock = (options & WNOHANG) || (f_flags & O_NONBLOCK);
+	userland = fd_file(f)->private_data;
+	pid_ns = task_active_pid_ns(current);
+
+	if (!pidns_is_ancestor(userland->ns->pid_ns_for_children, pid_ns))
+		return -ECHILD;
+	for (;;) {
+		enum userland_state state;
+
+		scoped_guard(spinlock, &userland->lock) {
+			state = userland->state;
+			if (state == USERLAND_INIT)
+				return -ECHILD;
+			if (state == USERLAND_DEAD) {
+				ret = pid_nr_ns(userland->init_pid, pid_ns);
+				if (ret <= 0)
+					return -ECHILD;
+				status = userland->exit_code;
+				uid = userland->init_uid;
+			}
+		}
+		if (state == USERLAND_DEAD)
+			break;
+		if (nonblock)
+			return (options & WNOHANG) ? 0 : -EAGAIN;
+
+		ret = wait_event_freezable(userland->waitq,
+					   READ_ONCE(userland->state) ==
+					   USERLAND_DEAD ||
+					   READ_ONCE(userland->state) ==
+					   USERLAND_INIT);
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
 static long userland_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct userland *userland = file->private_data;
-- 
2.47.3


