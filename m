Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51AD160A261B
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAbSxrPO
Received: by kanga.kvack.org (Postfix)
	id 1D65D6B05C8; Sat, 28 Nov 2026 18:59:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15FF36B05C9; Sat, 28 Nov 2026 18:59:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04E9B6B05CA; Sat, 28 Nov 2026 18:59:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D0B896B05C8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:21 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 524B012060A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:21 +0000 (UTC)
X-FDA: 85486196922.29.26BC0A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8A76C40002
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:19 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kAbSxrPO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910359;
	b=0CSDesAlCB8zoDlSjmavp/JBEuzBV2v6XmWCIz627VXcDWVnKyba3SY0LJvDvlUfxL672F
	wFl8O9ivWloJcBnihO1RKic6RKPDS6DZSNUdCYjhxvKF1CcF1VSxRJVIXLWwbAoBJ6oi2u
	bDtAATgjOPmQnriwKO5yZdttfomhMvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E45sgLkJnX7CjJ8+6VXA6+9n7kEiy6+dPnXjwnle4Yo=;
	b=nPYf7dQfJxX+qKNNg11BIL8qaa9dMjD4kpnc3dE3FWvQrb/GlAXptv3W9I4bOhsB7C4qwh
	Zml/mKf4+JMUQPUumFGhSIywYQyv9d1QuC6aThCuGvppaNs+MOyUm2zAusOC39Yq3xw1Mi
	zLXB2ibn02Cpjv6yy2481woHUO9LfEI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kAbSxrPO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id F1DC5419B0;
	Sat, 28 Nov 2026 23:59:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1A56D1F00A2D;
	Sat, 28 Nov 2026 23:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910358;
	bh=E45sgLkJnX7CjJ8+6VXA6+9n7kEiy6+dPnXjwnle4Yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAbSxrPO35BchiQ8mgri6etd7GU8hblA6Hbli5TPWmk0NklFouuXPsGAyZ+8r4TRR
	 fl7rEYALaSUomnStxhHAiIJbVDeULfyeERyF8gFfGS0RRJ0h13CsIjuTqLNpBcj4Cj
	 kfMfLLc4bSb5cZFyR+Rm0tFGx2p0a5tiqs/PtTI7m6ekzo1JBPSBkLfZzmdRhMEp48
	 zSPGi7TksQeI7W3CMsSLpZtaIhGorFP75vFzs1vnXVyg8RL0y2drIJEDn8MH6v3DAE
	 +10NSvT8DxOlDOqgFkMCNxc/zCmNa0syrQeqpeOB0J2tli+jOl7JUq2rnWbBf0dTRI
	 GwnYX48hRi/ug==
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
Subject: [RFC PATCH v8 15/29] userland: Add USERLAND_GET_NSFD ioctl
Date: Sun, 29 Nov 2026 01:57:54 +0200
Message-ID: <20261128235808.2369970-16-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fqpmco65auk91b7k3efsxaoku7bs81zr
X-Rspamd-Queue-Id: 8A76C40002
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910359-849076
X-HE-Meta: U2FsdGVkX19occyEqbvM1i8FpZKTe3069Rnj7lG8CU2rZT0kj43HbHHUjc0djQd6W0ybWZJp4t4bmBxZBLJq0RMsabljHnh9/6KDI3U1VlMLf97AcivJFo3zS/O/OjCk2PC5aEUSTv/oSQkr78PJT3PQoQcpwam+PooFBYDb/YJF3M2hPvAzVc3tnJSiIu9ObNviEa92WHsKVYRCzLzP2GU58LI0pbeF9IRjSGOWQjtPQ0ptPEXQt4mx+n1sObGNruPvV9Gas9/h2YUQ6TVsSIQv5H5WWZkJMRXaw4u0auRsQ0SuNP8yrCRTJ5Q8MV/AuIhMRukjXUW7xEblTmS3PtMjj9BMCflD3Zl5VOuUSjIIhWSiwoP7pyQMNb/VY0Ip5GMjvQ7etF5rqVNFnAOE7skqZ4xWe83tFabz6mXOPe7TXikmGyMjpckR56WUnvplcjAMiVxgg7hxMP+uxgfioIHzwd8vrPZBNKW6MidHVtsacfqJ0bPm0OrbXexwJLzTHkOh8CyXen9XsUnqOacElfviWMIXLqBdiSbKTFnJ2szokdtJ+etvMUn/CmP6u0JiSlB1lfdy4oAfYNklzxJ2ctYqXccsciq/yeGuLbpnt0wAecoYUiFmmYD/gbAb1mEvZxYX4bfnr9VzT//UXaDDtJC8IZ3CkZVa5OztoewOJV1GBWygDx9p6He3STg6C9pGbdh+9tAZLG3wYbJZZ4mlfNjP2uAUkdrIJQJJdOubyIATdUS/e7a5Q/YI1nTRw7bM/YfPb5outZ9EEqxL/tqXB2TQNTVc94ijHP/avTDJHhq1tqZ/E0X5t6W6sW22/JY39gKex2R/g07tqpkyn8dyQKZ1YqMwYiu5YWeMwOIPPIOwT2dfziK120uOGp32qJHN+97q71hV6Xk7wMy0jxmmoNKoR0jd2A8G9ZxWW0qKsxwBEa5xb+ERcJrC/IQHy1z1Czs31dImzQCjRWVQhzX
 l/0ozs6K
 8/j1SFIU9L0avbfma9D8M9Fo6ay9rK4FogcQPkN5iGKPsSyu6D7Z5EoRQH73lPVhoIEKWE6sMtP0E6qkmzSNZVHzXP0CauK6Rk2lmWzbKykVpSJHIbaWwWkSIwThkp3pNiFucQ6Hps8uTrNf8uJt1dW5dMhS6OSEZ4Cu4iAeQENH1M1YM84LJaqzkiGHulPEEVaF97EWKvqYeXoYLYm0A6IITnrlfEsu0SAvs40QTsp4F+/I+zflO4sB01cX8zaR0x7HM+hQ4rF3wYtbBqq5QCJ3ioxY2rQOg/n2X2lrLZm8+LtwR+X5eaRBFzh/BNyYSAM0q2TF2ibos5AOcaKZkUkV2f9s/ilzEQ+aAMNuS/qSIZWykCxnr8xHUOpkokCz+0uAetlvrnfkXc5svNteRrVpcjLjplSCXNek4yY1+PBN8/t8IVFTmHRRfbtVFosMgrxgZNZ5n5iZ9Li8jeDd6zY+PsOb6+BXNvkFAMt3eKQ+t7thWeUfIW3IBqClE1f+hUgCWSlPt6tE4ACmm92/GvO8Jw0X+FRzESiyY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Standalone namespace operations such as userns_set_idmap() and
move_mount(..., MOVE_MOUNT_T_MNTNS) operate on nsfs file descriptors,
requiring a way to obtain member namespace fds from a userland file
descriptor before any process has entered it.

Add the USERLAND_GET_NSFD ioctl to open an O_CLOEXEC nsfs file
descriptor for a requested member namespace when the caller holds
CAP_SYS_ADMIN in the userland's user namespace, additionally requiring
an ancestor active PID namespace and a running init process for
CLONE_NEWPID.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/internal.h                 |  1 -
 include/linux/nsfs.h          |  1 +
 include/uapi/linux/userland.h | 19 +++++++++
 kernel/userland.c             | 76 +++++++++++++++++++++++++++++++++++
 4 files changed, 96 insertions(+), 1 deletion(-)

diff --git a/fs/internal.h b/fs/internal.h
index 3f2fbac40f8e..ee3f796241ac 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -250,7 +250,6 @@ extern void mnt_pin_kill(struct mount *m);
  * fs/nsfs.c
  */
 extern const struct dentry_operations ns_dentry_operations;
-int open_namespace(struct ns_common *ns);
 struct file *open_namespace_file(struct ns_common *ns);
 
 /*
diff --git a/include/linux/nsfs.h b/include/linux/nsfs.h
index 731b67fc2fec..40912c1eb5ff 100644
--- a/include/linux/nsfs.h
+++ b/include/linux/nsfs.h
@@ -23,6 +23,7 @@ bool ns_match(const struct ns_common *ns, dev_t dev, ino_t ino);
 int ns_get_name(char *buf, size_t size, struct task_struct *task,
 			const struct proc_ns_operations *ns_ops);
 void nsfs_init(void);
+int open_namespace(struct ns_common *ns);
 
 #define __current_namespace_from_type(__ns)				\
 	_Generic((__ns),						\
diff --git a/include/uapi/linux/userland.h b/include/uapi/linux/userland.h
index ecc9cc3fb539..16b540fe80c9 100644
--- a/include/uapi/linux/userland.h
+++ b/include/uapi/linux/userland.h
@@ -7,6 +7,8 @@
 #ifndef _UAPI_LINUX_USERLAND_H
 #define _UAPI_LINUX_USERLAND_H
 
+#include <linux/ioctl.h>
+
 /**
  * enum userland_flags - Flags for userland_open()
  * @USERLAND_KILL_ON_CLOSE:	Send %SIGKILL to userland init on final fd
@@ -21,4 +23,21 @@ enum userland_flags {
 	USERLAND_CLOEXEC	= 0x00000002,
 };
 
+#define USERLAND_IOCTL_MAGIC	0xB9
+
+/**
+ * DOC: USERLAND_GET_NSFD
+ *
+ * ``ioctl(userland_fd, USERLAND_GET_NSFD, nstype)`` opens an ``nsfs`` file
+ * descriptor (with ``O_CLOEXEC``) for the member namespace identified by
+ * ``nstype`` (one of ``CLONE_NEWNS``, ``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWUTS``, ``CLONE_NEWIPC``, ``CLONE_NEWUSER``, ``CLONE_NEWPID``,
+ * ``CLONE_NEWNET``, or ``CLONE_NEWTIME``).
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the userland's user namespace.
+ * Opening ``CLONE_NEWPID`` additionally requires running in an ancestor
+ * active PID namespace and that userland init is running.
+ */
+#define USERLAND_GET_NSFD	_IO(USERLAND_IOCTL_MAGIC, 0x01)
+
 #endif /* _UAPI_LINUX_USERLAND_H */
diff --git a/kernel/userland.c b/kernel/userland.c
index 22575f60e682..8e4b527fa0ea 100644
--- a/kernel/userland.c
+++ b/kernel/userland.c
@@ -23,6 +23,8 @@
 #include <linux/slab.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
 #include <linux/mnt_namespace.h>
 #include <linux/nsproxy.h>
 #include <linux/ns_common.h>
@@ -31,6 +33,8 @@
 #include <linux/pid_namespace.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
+#include <linux/uts_namespace.h>
+#include <net/net_namespace.h>
 #include <linux/idr.h>
 #include <uapi/linux/userland.h>
 
@@ -63,6 +67,76 @@ static __poll_t userland_poll(struct file *file, poll_table *wait)
 	return mask;
 }
 
+static long userland_get_nsfd(struct userland *userland, unsigned long nstype)
+{
+	struct ns_common *ns = NULL;
+
+	if (nstype > UINT_MAX)
+		return -EINVAL;
+	if (!ns_capable(userland->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (nstype == CLONE_NEWPID) {
+		if (!pidns_is_ancestor(userland->ns->pid_ns_for_children,
+				       task_active_pid_ns(current)))
+			return -EXDEV;
+		if (READ_ONCE(userland->state) != USERLAND_RUNNING)
+			return -ESRCH;
+	}
+
+	scoped_guard(spinlock, &userland->lock) {
+		switch (nstype) {
+		case CLONE_NEWNS:
+			ns = from_mnt_ns(userland->ns->mnt_ns);
+			break;
+		case CLONE_NEWCGROUP:
+			ns = to_ns_common(userland->ns->cgroup_ns);
+			break;
+		case CLONE_NEWUTS:
+			ns = to_ns_common(userland->ns->uts_ns);
+			break;
+		case CLONE_NEWIPC:
+			ns = to_ns_common(userland->ns->ipc_ns);
+			break;
+		case CLONE_NEWUSER:
+			ns = to_ns_common(userland->user_ns);
+			break;
+		case CLONE_NEWPID:
+			ns = to_ns_common(userland->ns->pid_ns_for_children);
+			break;
+		case CLONE_NEWNET:
+			ns = to_ns_common(userland->ns->net_ns);
+			break;
+		case CLONE_NEWTIME:
+#ifdef CONFIG_TIME_NS
+			ns = to_ns_common(userland->ns->time_ns);
+			break;
+#else
+			return -EOPNOTSUPP;
+#endif
+		default:
+			return -EINVAL;
+		}
+
+		if (!__ns_ref_get(ns))
+			return -ESRCH;
+	}
+
+	return open_namespace(ns);
+}
+
+static long userland_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct userland *userland = file->private_data;
+
+	switch (cmd) {
+	case USERLAND_GET_NSFD:
+		return userland_get_nsfd(userland, arg);
+	default:
+		return -ENOIOCTLCMD;
+	}
+}
+
 static int userland_release(struct inode *inode, struct file *file)
 {
 	struct userland *userland = file->private_data;
@@ -85,6 +159,8 @@ static int userland_release(struct inode *inode, struct file *file)
 
 static const struct file_operations userland_fops = {
 	.poll		= userland_poll,
+	.unlocked_ioctl	= userland_ioctl,
+	.compat_ioctl	= userland_ioctl,
 	.release	= userland_release,
 };
 
-- 
2.47.3


