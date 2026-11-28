Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7EBE60A2624
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXfsoAei
Received: by kanga.kvack.org (Postfix)
	id 7C9A56B05C3; Sat, 28 Nov 2026 18:59:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A11A6B05C4; Sat, 28 Nov 2026 18:59:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B6F96B05C5; Sat, 28 Nov 2026 18:59:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3A32E6B05C3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:09 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AB73BC0761
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:08 +0000 (UTC)
X-FDA: 85486196376.25.346EBB0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0202F120003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:06 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QXfsoAei;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910347;
	b=MZoYNLE+z7RisnkqrkpIVMg9c9pbQ0EaIKoYS1EtPX40/URdaICwjOLYzzi2C9d2t5yIR7
	hRRwwBENT/TpXh49BWx7rYy5sNTgvAcVrWwALYz7pB2bZM2MwckX1dcKKlMGRlWcK0HNRe
	erz2peTsxenlwbvIqOfI8xpV/hPkiv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910347;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QwWBedYXvg2Pdj9tBVIVBLdQYIJwWxF1Qc9DLbcZvqY=;
	b=eN+NWjXL9RCeAQd+NL5SJoWcSA7a93XiwuN4J6qYHVrz4CpWKmcgCGfC5OnktrdwTZCNIu
	KPejj7Fqvz1V9/psnTqALNXUektxIgG13CX3iTQh4e2d+3HhMvgvw1QAfo04x/DUThkbSc
	2Msm/ZwWYyGdCVd13i+/ZWWBtWfZLGs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QXfsoAei;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4575141935;
	Sat, 28 Nov 2026 23:59:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 321071F00A3F;
	Sat, 28 Nov 2026 23:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910346;
	bh=QwWBedYXvg2Pdj9tBVIVBLdQYIJwWxF1Qc9DLbcZvqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QXfsoAeiNDJHdcmom2e5SQ1/l75/uqfr0ibnIrj87592gU5mR9bOlhHn2sQYVztOx
	 xKVTOGvg85o5Du2R3Gr0SDafPMEHo6n2Hmw+gF6rybvrLRumB0HSsGp1NYkqs5+WDP
	 pWjz+thvEYDkuWzRjUeQQZxMWQOm4JE2Tuqof81TN+PxWx0WkCJWsQks3lSXwUsPue
	 iGlc349T2qjSOOJcKYtJjUdBKvtcjlSxF649HrN+p3luiVnBoti8p/J9PtE0po7z61
	 iZwFSJFv3uy+4UyFezxptof24VPZSV/VbBMwGyY5EU2qP8JpCmAZy8jSZMJjqGWf7C
	 +MA40L43nwPew==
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
Subject: [RFC PATCH v8 12/29] userland: Add core infrastructure
Date: Sun, 29 Nov 2026 01:57:51 +0200
Message-ID: <20261128235808.2369970-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0202F120003
X-Stat-Signature: fjftp41swjqs4nwp6yn3rg7muukbz6df
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910346-630428
X-HE-Meta: U2FsdGVkX1+rnoVQfAEOX3dLyS9bx6aEVCIV3SSx7CODInG1yB4hXXY6/TjPgH37fuQTEuNG1dIqb7VIzetkIgApUuKNACTyxykVMNlMeQRkXF/8akEbbDEJOeij1biTUHobzdz+99DTvZM9PiroeyTm3cjykNx+oDu7aJWuCERdFVx4k96tPUhCYXSRrs6D/25o2Rqxvo08xMLjODUUps8vVG6o6bdUlkJgwyMGFOeK+DPcs4pa89G41Ar/zsxyohINeaRYYgFnFAsIpuYjDw85M0RMtO7dLUj26ikhNlXNN/BDPtROhwZ5Ft4y5O7o2jGIKzTIXc5oL4kDveZgGldUYW7azvYnqZF+EvFLdfq5X6NKn0X864PAOEUvArKmk8pbkOLYWgtkSW0c21w5iignt4LLgEPOO0bE00C79OawNMWA7udl4F0Ndm46/t6/n4ivMDmck6CaiPMpEIgiW8dVXlwCPyRZA39ZtaVRaxAqaQk0LzviUE2xpqZ/JyLMcLV4zbtXRnLnBZXnyQM+jbSgS3pu0Hgorx10YBEjwq3BnKmbUtUcAZmdZnex53VYH8FmjJql9UjojpTpG1O4p1n1ns8XJbV1C5BzDwwYbCgXSTqG2ofxU8zGpbs7nItRDcxz/Ct1b3H3G+FtIbB7V/BZFZGiNqXz90wl2CLnD8r09/syeikXC3WDZD3fMenLeCxd1NLjmkCm7jFwTtqfF1MhCLXq86T+Kc7T9JuPDb2M5veyKS+npVXSNV/ksz1MxQMVXpUC8cZT2aoqE0xXdgJ704y7hxG0hCqBz441Xf9s3jV1PVumUdUoAQns47V8PM9VVJW42djE8pFprlnKiNISbBrB2RDQNiKSUEhDj8BM9B2P0d113mnHHyT1LgQPsviT6p4pNnNKO7eZdRM+0J1449IJHbqCRNdVvZ/r/FpLzOck9CfiuibqPPbpxcTrZe2cq93RBAAVu4CvCEE
 Onr6W6Nm
 2gVf94f3w0v6C321kdJ19gs5+INTB6yvot8htFjz+BMJ1LAvvQ0twQgWsds0Zi1q9oBRHShxlvKH7+ehjKp04ZV+Cv0MY5YJjPzGewYdzETYRaSljF7SknaLiHPB8hdgYPMzd0hyKPXn9ov8T+COUocpKfsR7UzUIqyxU8KnjM6g5avMPcb6pksJ6lmMe3Vz+lw5J/y/yi187AfMryQErQnQj/4fH5oOr4NNMNpcg3CfWhQ2uOrp+IU6J2R1l7N8FWTGvEDTzBu3BkVpbhm+TE1CqkpAh/AJtmbNchC/0Gin6/FsZgmvNJmSB0ZFKZLIxWtnMGxKcU1ZQhJRHgOg4/rAaLOOFLbwgFVA0ooYKaIRUdd2mXjwVeJ/FZ16LKsCpAX3AkBvf85Et1eJJK1gKMKmnsmOlBvW/QxJjW1XoJyzg6pvSp+blzP83x+53AHPwWiu3rrbK8sOgRm9lsiRQsX8rZfjTzrQbVwDXDod5UjxnpTr81rscTOn+eZSnb2WbVYysBp4S6JYd1tdK0GOxj+p2mTKDVtViN3UZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux namespaces can be created and entered individually, but userspace
orchestrators lack a single control object that binds a full detached
namespace set and an init process lifecycle behind a pollable file
descriptor. Because this object manages process lifecycle, wait and
signal delivery, VFS mount delegation, and LSM state rather than
representing an nsfs namespace entity, model it as a distinct userland
abstraction.

Add struct userland, its lifecycle states, reference counting, uAPI
flags, and anonymous inode file operations under CONFIG_USERLAND. Drop
active and passive namespace references on final release, send SIGKILL
to the userland init thread group on close when USERLAND_KILL_ON_CLOSE
is set, and report EPOLLHUP from poll() once the userland reaches
USERLAND_DEAD.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/userland.h      | 83 +++++++++++++++++++++++++++++++
 include/uapi/linux/userland.h | 24 +++++++++
 init/Kconfig                  | 10 ++++
 kernel/Makefile               |  2 +
 kernel/userland.c             | 94 +++++++++++++++++++++++++++++++++++
 5 files changed, 213 insertions(+)
 create mode 100644 include/linux/userland.h
 create mode 100644 include/uapi/linux/userland.h
 create mode 100644 kernel/userland.c

diff --git a/include/linux/userland.h b/include/linux/userland.h
new file mode 100644
index 000000000000..364dd27f0eb0
--- /dev/null
+++ b/include/linux/userland.h
@@ -0,0 +1,83 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_USERLAND_H
+#define _LINUX_USERLAND_H
+
+#include <linux/refcount.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
+#include <uapi/linux/userland.h>
+
+#define USERLAND_ALL_FLAGS	(USERLAND_KILL_ON_CLOSE | USERLAND_CLOEXEC)
+
+struct file;
+struct nsproxy;
+struct pid;
+struct user_namespace;
+
+/**
+ * enum userland_state - Userland lifecycle states
+ * @USERLAND_INIT:	Build phase after ``userland_open()`` before any
+ *			process has entered. ``USERLAND_SHARE_NSFD`` is
+ *			permitted, ID mappings may be configured on the owning
+ *			user namespace, and ``"/"`` must be mounted in the
+ *			mount namespace before entry.
+ * @USERLAND_FORKING:	Bootstrap phase while the first
+ *			``clone3(CLONE_INTO_USERLAND)`` call creates PID 1.
+ *			Concurrent callers wait killably; reverts to
+ *			%USERLAND_INIT if ``copy_process()`` fails, or advances
+ *			to %USERLAND_RUNNING once PID 1 is attached.
+ * @USERLAND_RUNNING:	Live phase while PID 1 is attached. Subsequent
+ *			``clone3(CLONE_INTO_USERLAND)`` calls join the PID
+ *			namespace until teardown begins,
+ *			``USERLAND_GET_NSFD(CLONE_NEWPID)`` and
+ *			``pidfd_send_signal()`` are enabled, and
+ *			``USERLAND_SHARE_NSFD`` returns ``-EBUSY``.
+ * @USERLAND_DEAD:	Terminal phase entered after PID 1 exits and the PID
+ *			namespace has killed and reaped all member processes.
+ *			``poll()`` reports ``EPOLLHUP`` and
+ *			``waitid(P_USERLAND, ...)`` reports PID 1's exit status
+ *			without consuming it.
+ *
+ * State transitions advance from %USERLAND_INIT through %USERLAND_FORKING and
+ * %USERLAND_RUNNING to %USERLAND_DEAD, reverting from %USERLAND_FORKING to
+ * %USERLAND_INIT only if the initial bootstrap fork fails.
+ */
+enum userland_state {
+	USERLAND_INIT		= 0,
+	USERLAND_FORKING	= 1,
+	USERLAND_RUNNING	= 2,
+	USERLAND_DEAD		= 3,
+};
+
+struct userland {
+	refcount_t		usage;
+	int			exit_code;
+	struct user_namespace	*user_ns;
+	struct nsproxy		*ns;
+	struct pid		*init_pid;
+	spinlock_t		lock;		/* Guards userland lifecycle state */
+	wait_queue_head_t	waitq;
+	unsigned int		flags;
+	enum userland_state	state;
+};
+
+#ifdef CONFIG_USERLAND
+void userland_put(struct userland *c);
+bool userland_is_file(struct file *file);
+#else
+static inline void userland_put(struct userland *c)
+{
+}
+
+static inline bool userland_is_file(struct file *file)
+{
+	return false;
+}
+#endif /* CONFIG_USERLAND */
+
+#endif /* _LINUX_USERLAND_H */
diff --git a/include/uapi/linux/userland.h b/include/uapi/linux/userland.h
new file mode 100644
index 000000000000..ecc9cc3fb539
--- /dev/null
+++ b/include/uapi/linux/userland.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _UAPI_LINUX_USERLAND_H
+#define _UAPI_LINUX_USERLAND_H
+
+/**
+ * enum userland_flags - Flags for userland_open()
+ * @USERLAND_KILL_ON_CLOSE:	Send %SIGKILL to userland init on final fd
+ *				release.
+ * @USERLAND_CLOEXEC:		Set %O_CLOEXEC on the returned control fd.
+ *
+ * Every userland created by userland_open() allocates a full set of
+ * detached namespaces owned by a fresh user namespace.
+ */
+enum userland_flags {
+	USERLAND_KILL_ON_CLOSE	= 0x00000001,
+	USERLAND_CLOEXEC	= 0x00000002,
+};
+
+#endif /* _UAPI_LINUX_USERLAND_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..0c5fada1ba88 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1283,6 +1283,16 @@ config NET_NS
 
 endif # NAMESPACES
 
+config USERLAND
+	bool "Userland support"
+	depends on NAMESPACES && USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
+	help
+	  Allow user space to open and manage isolated userlands and their init
+	  process lifecycle through an anonymous-inode control file descriptor
+	  via userland_open(), waitid(P_USERLAND), pidfd_send_signal(),
+	  USERLAND_GET_NSFD, USERLAND_SHARE_NSFD, FSCONFIG_SET_USERLAND, and
+	  clone3() with CLONE_INTO_USERLAND.
+
 config CHECKPOINT_RESTORE
 	bool "Checkpoint/restore support"
 	depends on PROC_FS
diff --git a/kernel/Makefile b/kernel/Makefile
index 4ff92e24680c..80eb26639776 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -152,6 +152,8 @@ KCOV_INSTRUMENT_kstack_erase.o := n
 
 obj-$(CONFIG_SCF_TORTURE_TEST) += scftorture.o
 
+obj-$(CONFIG_USERLAND) += userland.o
+
 $(obj)/configs.o: $(obj)/config_data.gz
 
 # .config is small, so it is compressed with gzip rather than the image compressor.
diff --git a/kernel/userland.c b/kernel/userland.c
new file mode 100644
index 000000000000..7be0c4b5385b
--- /dev/null
+++ b/kernel/userland.c
@@ -0,0 +1,94 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+/**
+ * DOC: Overview
+ *
+ * A userland is an anonymous-inode control object opened by ``userland_open()``
+ * that binds a detached namespace set, an initially empty mount namespace, an
+ * owning user namespace, and an init process lifecycle.
+ */
+#include <linux/poll.h>
+#include <linux/wait.h>
+#include <uapi/linux/wait.h>
+#include <linux/file.h>
+#include <linux/fs.h>
+#include <linux/anon_inodes.h>
+#include <linux/userland.h>
+#include <linux/sched/signal.h>
+#include <linux/sched/task.h>
+#include <linux/slab.h>
+#include <linux/syscalls.h>
+#include <linux/uaccess.h>
+#include <linux/mnt_namespace.h>
+#include <linux/nsproxy.h>
+#include <linux/ns_common.h>
+#include <linux/nsfs.h>
+#include <linux/pid.h>
+#include <linux/pid_namespace.h>
+#include <linux/time_namespace.h>
+#include <linux/user_namespace.h>
+#include <linux/idr.h>
+#include <uapi/linux/userland.h>
+
+void userland_put(struct userland *c)
+{
+	if (!c || !refcount_dec_and_test(&c->usage))
+		return;
+
+	if (c->ns)
+		put_nsproxy(c->ns);
+	if (c->init_pid)
+		put_pid(c->init_pid);
+	if (c->user_ns) {
+		ns_ref_active_put(c->user_ns);
+		put_user_ns(c->user_ns);
+	}
+	kfree(c);
+}
+
+static __poll_t userland_poll(struct file *file, poll_table *wait)
+{
+	struct userland *userland = file->private_data;
+	__poll_t mask = 0;
+
+	poll_wait(file, &userland->waitq, wait);
+
+	if (READ_ONCE(userland->state) == USERLAND_DEAD)
+		mask |= EPOLLHUP;
+
+	return mask;
+}
+
+static int userland_release(struct inode *inode, struct file *file)
+{
+	struct userland *userland = file->private_data;
+
+	if (userland->flags & USERLAND_KILL_ON_CLOSE) {
+		struct pid *pid = NULL;
+
+		scoped_guard(spinlock, &userland->lock) {
+			if (userland->state == USERLAND_RUNNING)
+				pid = get_pid(userland->init_pid);
+		}
+		if (pid) {
+			kill_pid(pid, SIGKILL, true);
+			put_pid(pid);
+		}
+	}
+	userland_put(userland);
+	return 0;
+}
+
+static const struct file_operations userland_fops = {
+	.poll		= userland_poll,
+	.release	= userland_release,
+};
+
+bool userland_is_file(struct file *file)
+{
+	return file->f_op == &userland_fops;
+}
-- 
2.47.3


