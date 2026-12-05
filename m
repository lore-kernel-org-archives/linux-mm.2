Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A029606A6B4
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2hNhS/R
Received: by kanga.kvack.org (Postfix)
	id 5B44F6B05CB; Fri,  4 Dec 2026 22:27:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58B9D6B05CC; Fri,  4 Dec 2026 22:27:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4533F6B05CD; Fri,  4 Dec 2026 22:27:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D2A406B05CB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 360B380589
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:35 +0000 (UTC)
X-FDA: 85508494470.03.07C674F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8436B1C0008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F2hNhS/R";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441253;
	b=dEv4WUxlJEysGklrlqud0W33BCIGUJonInpRZLNSokb+eDWG9RfkdIHXgkQYbF+8JgU0pb
	85A4gXFqIthO2imvGm1ximTEQlhPTLT4uU4hFwifr9kspjtfOWaeYFA6vaQUw0+rcuaxtB
	ir/pOSyQE0GPy8h2H4g9caDdd5eblqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E1QENmcA9GnJGnsxOUI6hkzBKO4OwRHA0vfyKmuBtnQ=;
	b=FquprA0YndfZMiIvIzCqOGFBoHiiQkSd2ZC9W/1ogR3c2cYJsm3YotxAU7OOO9+wZREO5I
	a/pDF4dEauQ/+VanGL6Hk5tjb5gVu71S1eDk2ROC8nx5VXQQ1/pX4DyIiHpvR1Z9lxZAh+
	/kKchIgUSQoMQwYlfJdgd2ndyJOK7jI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F2hNhS/R";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id C985241FE5;
	Sat,  5 Dec 2026 03:27:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 04CE01F00A1C;
	Sat,  5 Dec 2026 03:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441252;
	bh=E1QENmcA9GnJGnsxOUI6hkzBKO4OwRHA0vfyKmuBtnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2hNhS/RjElem+l/wZSgkaPopOsjXrpE9xroDROjaEeMA2SxZosIf6Xdye3k7sXvz
	 XNQ2deiOJiKM0texLEC0v0tRZM5naVpI0YBWL+mdMrgAynTZMTAA45dMDGyBO8GGk7
	 FKwoyFXCeamsiki8463Q55C8fryyNSlwfCyXB7id62kTPqszF8W3nbdQkIJERoy1NT
	 piacZJnL82CFhAceTahCZBggJQ5/kcrXga5DUymoNo0SWusCvjA0YM/vWzCsDeu6lX
	 rh7aMDKvvCpuoavVtSZMycx+PaNSoZOpuhuVYQ8uWMH23ScKr0xhf5766qPoJt51fE
	 hndohJxTTEwZg==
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
Subject: [RFC PATCH v10 11/28] runfd: Add core infrastructure
Date: Sat,  5 Dec 2026 05:26:16 +0200
Message-ID: <20261205032633.1702772-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jbj4tagm7hhc3quyq5dzngfmo9fepfp8
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8436B1C0008
X-HE-Tag: 1796441253-138369
X-HE-Meta: U2FsdGVkX1/EW3hnIfAm7CMyguHx1ahWWpTLrgRFr2dXJIYQR+QMQp0LaiRiFLEx87JU82EBspTI0ouvSUp18R5RBC7expH0CYeq7tdV5vJqlhn0b1ISjo4nqT5IJ1MQhbJdaykOddDKnOZiQ24ohxrNNlf9nVwpB/Q7VqkTLyx2l7sw/xIQAeKn1zbE8am8K/PeE6jUR+zLmzzXHtRe/Dp9nR2EyNFkNWfA+6r4VvI7iv/VVFRsk8QE+QxINfiPKcCAjTnAa8AP91K2ZV9hDXbU909Stk/r7OXVACgeft1pJH8M5p8C/dc6GpEG2KUshWm3uoDnzFz8z9LwgDeS6E5f6pZUKaUFPKRAQOYugHaQ8WnVCP4EAN7R/4MdRFJkHjtYQlNtfT9Waq5szpBqkV8nFMW9wk6Ko0adgEHHlax3ctro1LokzvbJdDZZTa9sIaZtDn01TzKje/CHpKAHc811p8GKhsDE1qjpUyYT4kUzotoV9/sRHyTfb5J4IZLI/NFFQRTkQ6sWIjt9xtASwjNyoynvXx6S9AJxSiTFC5fYN0ZJwd9CHzHvgVMMWDR5s9EEfbnQCjA42Zp//+LfF+Z/i9jdN4PBZ2CUkVM+bICiSz8w4rnuXlhXpZmIvUF4d2FgixFG+HOPbWizgJlCFKXw2Nv0iEAv/2T7eAXE+G+kmfFj17NcRB/BfHE7ooUjYQtpSZDdTVK+OYYG1YzdV2XQyJI37KvfW0lw7MqL5LjSiwoylxxFCB0pulLuWluLSwLLjB0LzkqDC+joFn9/kA7GXftwMO6qHhSCckCN7PflOOiBB852XwsWS6CI6vNiTGehlnS/RUR2IpnOcGh7hQUZJP/jedi5JQEKf7tXRjlg6d6/a6hbo3ED9dWeHHuGTvJV/2SB0Q1wVSoFQ7y918BriL9kvLrjBzR6B5JRoazFBsEXIt8iK6Jj6eogJbJbqTt5eVRKlKi3RK5b0yD
 A8SfEZg5
 J5RWoPDc7aIi496z21G7wv7SehN32z5/fKlO2rhEESxWzyLLhR9l/ucqoCCfTtJDYGjDtg43qajy73EeDOH+O4Px1zfKwn3UVnAXBM/ELbXxwuulNEl7z85NRZHpWrjqam5wX8Um31tsi0+S9jYrpLm6iBRnoTSilFC2aSiGtYrm1RrDYKX4dXTznWh0yb+118a8h3+hMBSE+mjIvrN+n5qzPywxu7SXGiZwyCNYIUYUEuFlKt+M/OKBZvTlYPJruF3DxhgowmilKLHXvFfQViEIUH7pub3zchAlDH6fbXpS6WvkoDe9RGgztuVOIR7NM0dktHKuoL7PX7cC6FKl4H5hCf6uAR7RXHJ5VuF0hy2L0WDliAE7UX/C8Ltp2O9OAYq6xnbsO5B+FWgm1+lM/PW098XjXqZS8UyM8pd8ugYv8Pj0vfq1RXpIYyRpwc8mvZuflBT6Mmj6qEV7aRpL5wS2wZpLr12EBkRugNP6SXnQEzIABfuxxVrByyvcrTKUfDSZKmgxM63vuhENhS8w7LaOlTFOCKUlbccB5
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
representing an nsfs namespace entity, model it as a distinct run
abstraction.

Add struct run, its lifecycle states, reference counting, uAPI
flags, and anonymous inode file operations under CONFIG_RUNFD. Drop
active and passive namespace references on final release, send SIGKILL
to the run init thread group on close when RUNFD_AUTOKILL
is set, and report EPOLLHUP from poll() once the run reaches
RUNFD_DEAD.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/runfd.h      | 83 ++++++++++++++++++++++++++++++++
 include/uapi/linux/runfd.h | 22 +++++++++
 init/Kconfig               | 10 ++++
 kernel/Makefile            |  2 +
 kernel/runfd.c             | 96 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 213 insertions(+)
 create mode 100644 include/linux/runfd.h
 create mode 100644 include/uapi/linux/runfd.h
 create mode 100644 kernel/runfd.c

diff --git a/include/linux/runfd.h b/include/linux/runfd.h
new file mode 100644
index 000000000000..d7faba4da949
--- /dev/null
+++ b/include/linux/runfd.h
@@ -0,0 +1,83 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_RUNFD_H
+#define _LINUX_RUNFD_H
+
+#include <linux/refcount.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
+#include <uapi/linux/runfd.h>
+
+#define RUNFD_ALL_FLAGS	RUNFD_AUTOKILL
+
+struct file;
+struct nsproxy;
+struct pid;
+struct user_namespace;
+
+/**
+ * enum runfd_state - run lifecycle states
+ * @RUNFD_INIT:	Build phase after ``runfd()`` before any
+ *			process has entered. ``RUNFD_SHARE_NSFD`` is
+ *			permitted, ID mappings may be configured on the owning
+ *			user namespace, and ``"/"`` must be mounted in the
+ *			mount namespace before entry.
+ * @RUNFD_FORKING:	Bootstrap phase while the first
+ *			``clone3(CLONE_INTO_RUN)`` call creates PID 1.
+ *			Concurrent callers wait killably; reverts to
+ *			%RUNFD_INIT if ``copy_process()`` fails, or advances
+ *			to %RUNFD_RUNNING once PID 1 is attached.
+ * @RUNFD_RUNNING:	Live phase while PID 1 is attached. Subsequent
+ *			``clone3(CLONE_INTO_RUN)`` calls join the PID
+ *			namespace until teardown begins,
+ *			``RUNFD_GET_NSFD(CLONE_NEWPID)`` and
+ *			``pidfd_send_signal()`` are enabled, and
+ *			``RUNFD_SHARE_NSFD`` returns ``-EBUSY``.
+ * @RUNFD_DEAD:	Terminal phase entered after PID 1 exits and the PID
+ *			namespace has killed and reaped all member processes.
+ *			``poll()`` reports ``EPOLLHUP`` and
+ *			``waitid(P_RUNFD, ...)`` reports PID 1's exit status
+ *			without consuming it.
+ *
+ * State transitions advance from %RUNFD_INIT through %RUNFD_FORKING and
+ * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_FORKING to
+ * %RUNFD_INIT only if the initial bootstrap fork fails.
+ */
+enum runfd_state {
+	RUNFD_INIT	= 0,
+	RUNFD_FORKING	= 1,
+	RUNFD_RUNNING	= 2,
+	RUNFD_DEAD	= 3,
+};
+
+struct run {
+	refcount_t		usage;
+	int			exit_code;
+	struct user_namespace	*user_ns;
+	struct nsproxy		*ns;
+	struct pid		*init_pid;
+	spinlock_t		lock;		/* Guards run lifecycle state */
+	wait_queue_head_t	waitq;
+	unsigned int		flags;
+	enum runfd_state	state;
+};
+
+#ifdef CONFIG_RUNFD
+void runfd_put(struct run *c);
+bool runfd_is_file(struct file *file);
+#else
+static inline void runfd_put(struct run *c)
+{
+}
+
+static inline bool runfd_is_file(struct file *file)
+{
+	return false;
+}
+#endif /* CONFIG_RUNFD */
+
+#endif /* _LINUX_RUNFD_H */
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
new file mode 100644
index 000000000000..f46a757b1159
--- /dev/null
+++ b/include/uapi/linux/runfd.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _UAPI_LINUX_RUNFD_H
+#define _UAPI_LINUX_RUNFD_H
+
+/**
+ * enum runfd_flags - Flags for runfd()
+ * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final fd release.
+ *
+ * Every run created by runfd() allocates a full set of
+ * detached namespaces owned by a fresh user namespace and sets %O_CLOEXEC
+ * on the returned control file descriptor.
+ */
+enum runfd_flags {
+	RUNFD_AUTOKILL	= 0x00000001,
+};
+
+#endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..ffd0f1c19c4c 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1281,6 +1281,16 @@ config NET_NS
 	  Allow user space to create what appear to be multiple instances
 	  of the network stack.
 
+config RUNFD
+	bool "Container run descriptors"
+	depends on USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
+	help
+	  Allow user space to open and manage isolated runs and their init
+	  process lifecycle through an anonymous-inode control file descriptor
+	  via runfd(), waitid(P_RUNFD), pidfd_send_signal(),
+	  RUNFD_GET_NSFD, RUNFD_SHARE_NSFD, FSCONFIG_SET_RUN, and
+	  clone3() with CLONE_INTO_RUN.
+
 endif # NAMESPACES
 
 config CHECKPOINT_RESTORE
diff --git a/kernel/Makefile b/kernel/Makefile
index 4ff92e24680c..eb39bd150903 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -152,6 +152,8 @@ KCOV_INSTRUMENT_kstack_erase.o := n
 
 obj-$(CONFIG_SCF_TORTURE_TEST) += scftorture.o
 
+obj-$(CONFIG_RUNFD) += runfd.o
+
 $(obj)/configs.o: $(obj)/config_data.gz
 
 # .config is small, so it is compressed with gzip rather than the image compressor.
diff --git a/kernel/runfd.c b/kernel/runfd.c
new file mode 100644
index 000000000000..019e90e8bf2f
--- /dev/null
+++ b/kernel/runfd.c
@@ -0,0 +1,96 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+/**
+ * DOC: Overview
+ *
+ * A run is one instance of a container, from setup through init exit.
+ * ``runfd()`` creates a run and returns its control file descriptor before
+ * any process starts. Namespaces can be configured through file descriptors
+ * before ``clone3()`` starts init.
+ */
+
+#include <linux/poll.h>
+#include <linux/wait.h>
+#include <uapi/linux/wait.h>
+#include <linux/file.h>
+#include <linux/fs.h>
+#include <linux/anon_inodes.h>
+#include <linux/runfd.h>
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
+#include <uapi/linux/runfd.h>
+
+void runfd_put(struct run *c)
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
+static __poll_t runfd_poll(struct file *file, poll_table *wait)
+{
+	struct run *run = file->private_data;
+	__poll_t mask = 0;
+
+	poll_wait(file, &run->waitq, wait);
+
+	if (READ_ONCE(run->state) == RUNFD_DEAD)
+		mask |= EPOLLHUP;
+
+	return mask;
+}
+
+static int runfd_release(struct inode *inode, struct file *file)
+{
+	struct run *run = file->private_data;
+
+	if (run->flags & RUNFD_AUTOKILL) {
+		struct pid *pid = NULL;
+
+		scoped_guard(spinlock, &run->lock) {
+			if (run->state == RUNFD_RUNNING)
+				pid = get_pid(run->init_pid);
+		}
+		if (pid) {
+			kill_pid(pid, SIGKILL, true);
+			put_pid(pid);
+		}
+	}
+	runfd_put(run);
+	return 0;
+}
+
+static const struct file_operations runfd_fops = {
+	.poll		= runfd_poll,
+	.release	= runfd_release,
+};
+
+bool runfd_is_file(struct file *file)
+{
+	return file->f_op == &runfd_fops;
+}
-- 
2.47.3


