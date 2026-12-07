Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36336606AA9F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl8b4lFm
Received: by kanga.kvack.org (Postfix)
	id 177946B05C2; Sun,  6 Dec 2026 23:41:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 127A56B05C3; Sun,  6 Dec 2026 23:41:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE5576B05C4; Sun,  6 Dec 2026 23:41:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BD9A36B05C2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 39F661A080C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:54 +0000 (UTC)
X-FDA: 85515939348.09.86BF0BE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9723B20011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:52 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gl8b4lFm;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618512;
	b=78MXhNsDFgbRUgi7QiGN0x2H4ue8t0NyQ55hncJpTEBZFpxp96Avkz7OBk+X0IpoIUzixt
	F4PkVYq762PB1mZrPoqyRuXdQLHBAxjFuJXBoFusuyF+lqGVZGBslmEp5t4xjuUkGlHspZ
	nsV6Q1sIPal7XMSUULUeLpM9lI6fhYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H3ESFkg2qW8OffeSGDYBmNs6uVGMLKS0kvsXbmhDwng=;
	b=LQODU55+QtMHMB13zZbOdcs7FXShNkAyyfveI/0yIQqvC1U16sZk+rPDyovYDdaghuVJXE
	GecpBCfoowR7yARWvfR0beHtqxkXeXEzMEyB5ydxvqoCNYsv+j/exrS68FYZXqUbF9DVdZ
	fQPTP1ohhk1Qsb8za9/BuPffd7rZIes=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gl8b4lFm;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 30BE361CCD;
	Mon,  7 Dec 2026 04:41:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 334A71F00A12;
	Mon,  7 Dec 2026 04:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618511;
	bh=H3ESFkg2qW8OffeSGDYBmNs6uVGMLKS0kvsXbmhDwng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gl8b4lFmwSFYqFmtofQjbsfE4gyDLeXtSeBA9lQa3MrzkwORLY1FjxdpD5tpLXR9M
	 c/Cr4QPGEiVHMl7e8XAzxNgkuKC135PEAOYQpGR9OZ1kNreRGLr2tJKRYt4uXqeE3x
	 XPHcBh+GQo2O24eL7qN/in8H8E5uYWsz/+IHSBfr2bnOc7tdstUNhcT1UJ8T2u4Q6c
	 qyFw1eXdB9B0ADbEx5Qyy8ucfbWpRTY1pVK18EojEjXwmXL/8hOWzrdrlHBrK/JkTl
	 autXYmgMQstJusZiATRv8OpRxArB9oQYPT5utqQHXKoDjJV/c4kADyfwdcqw0BTGQN
	 gA7iiPAbA7lhg==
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
Subject: [RFC PATCH v11 14/29] runfd: Add core infrastructure
Date: Mon,  7 Dec 2026 06:40:27 +0200
Message-ID: <20261207044042.3902629-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9723B20011
X-Rspam-User:
X-Stat-Signature: b93odbtc4fn1i3zuwrsz5tzzez1jy4s5
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618512-961496
X-HE-Meta: U2FsdGVkX18L8n/BsLQvgR9aqkAzVYqlypDgiiHPM+fyCwo7jjetoKJ/XiiG/ycZtyLC3xhoJy3x3OtwmOVnipkCe2CJowCU2RXTGVZXnq6qz4r9u3JdH0RNZZzYryD9bYH+2Z0wGZuWFCSpe2EJ3ypsqoUeIFvUmkWBJYveRp0K9uq/2s0YvuVDURPg1IrcDtSB2kyqGdVw0JafwQEDFyuywCSHD6FVqLYNUrzsdM2u0X4bDEcUBlX45JS1SEevM5R+XEDoHaGOLyvU4xOuedBA88gFra2h3dD4R/TcI//5nH4qzf1SkVe/0KCUvL7vidatSlhIPQE7X9gBu5LPmgWO6iypO/v+lHdv6poLiOegRlG4Vk6AmTONz7mYrSizHCC0wtXA7eXMnOOS0EQtD4XSiB8bxINeDxLHucyMyVw8QkqKO+VYFw3xYnVXdWJ75Jt4FhRSsB5OOhycx3GpF2kcgpmpkOT0n9/EDgjjA9g9nEsRQh2wJGWdscvjDQx+dhXzCiv2oNYiuyW3GEdqS71vKHFBw90GuhSWnBbayLOUIoYL7XTwwmkothXSrd3MvJHq+6KaVCSRXVnUISk5gbYV2B/n5swNfpe0Z2M4KSPtKl8NnXQnzTsb6WW/id69jZpkLMxvP+VoGwytbr/rChSepCLyTHtgKXaSdG6FURIFJUJk6ZyWAzsn2oLBtTMxLge8ke/Jkp4WT7YEiI/wugGhmj2ssXNl/dRzHSA7KPJvmb4MmvvEOVYAPvZn/6oOH5DsccUxiwRbUi4qzz6H+KvHipSR9JrE5UfJrefo9LMcK1R6qjaaS7Igv5CZIBAxBQeDlF95I50NExQouiPlrDFfoq+lTnAck7ukZ1miovz9FWATv9ZusdJTLrGVgEf/y4cdqsTzWKy9Kf5FtgpL5g2+yHELdkWVGMUwtSm6nb1FmIvbxm1znrhwIfVxw09FIV2IbV/mQKm9t9SN5tP
 xa22xmsp
 6usWaUpk/GckxQl1Fz+ScWDScxKnPQPYmY9p4hWC3rxv4TAFNX89jobXd4GAK/FnuzpFgMvNkh5AZmLWIRlDmK0P74aR5DHJVDV7BUFMHMamR8DAAx/JvKOa5fXLjp4rS8dR0tpbiA7P0QCPErWnAUtZ9301QZ9sL8nGp7tb9kzcDTgHjPZYEKfhyVRrhR32MbrtlYcbMrIzYSEUzVArAwBWMHNXgqlJYjDhFgHgF6kY0ZqmhBThuXqNPrjrwxvYA8iePuNilbEAE75V1KHKVU843DP0XlMkd57J0NbVxocsJj21XGlwfQyHxBSj9DVQ7H3FVEbB7nqy3ev4FY8YbdZYIiFccegJ9TOHzCvUcxUx584cpnbD+V3cOuH4xqYqmmb0pRq5O13p3Fd0Ny+xL04+PKhx/zNKFUcwTXsOah2UP/f+VP2cm+x9klc2fQJ7taFm1gjwX7mQJYcQO+GRD2auqRFD/IVqPSzFvXOp6QJhY/qanaJAsI5C2+BmaJ7YnIWI2CdZxcDlqjtIcvHjIrAYqiapFtROlSBnN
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
 include/linux/runfd.h      |  25 +++++++
 include/uapi/linux/runfd.h |  22 ++++++
 init/Kconfig               |  10 +++
 kernel/Makefile            |   2 +
 kernel/runfd.c             | 146 +++++++++++++++++++++++++++++++++++++
 5 files changed, 205 insertions(+)
 create mode 100644 include/linux/runfd.h
 create mode 100644 include/uapi/linux/runfd.h
 create mode 100644 kernel/runfd.c

diff --git a/include/linux/runfd.h b/include/linux/runfd.h
new file mode 100644
index 000000000000..57fe336b2cb8
--- /dev/null
+++ b/include/linux/runfd.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_RUNFD_H
+#define _LINUX_RUNFD_H
+
+#include <linux/types.h>
+
+struct file;
+struct nsproxy;
+struct pid;
+
+#ifdef CONFIG_RUNFD
+bool runfd_is_file(struct file *file);
+#else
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
index c8a7cfa60a6e..19aa5561c4be 100644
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
+	  RUNFD_GET_NSFD, RUNFD_SHARE_NSFD, FSCONFIG_SET_RUNFD, and
+	  clone3() with CLONE_INTO_RUNFD.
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
index 000000000000..8687dc1c3652
--- /dev/null
+++ b/kernel/runfd.c
@@ -0,0 +1,146 @@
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
+#include <linux/refcount.h>
+#include <linux/spinlock.h>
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
+#define RUNFD_ALL_FLAGS	RUNFD_AUTOKILL
+
+/**
+ * enum runfd_state - run lifecycle states
+ * @RUNFD_NEW:	Build phase after ``runfd()`` before any
+ *			process has entered. ``RUNFD_SHARE_NSFD`` is
+ *			permitted, and ``"/"`` must be mounted in the mount
+ *			namespace before entry.
+ * @RUNFD_STARTING:	Bootstrap phase while the first
+ *			``clone3(CLONE_INTO_RUNFD)`` call creates PID 1.
+ *			Concurrent callers wait killably; reverts to
+ *			%RUNFD_NEW if ``copy_process()`` fails, or advances
+ *			to %RUNFD_RUNNING once PID 1 is attached.
+ * @RUNFD_RUNNING:	Live phase while PID 1 is attached. Subsequent
+ *			``clone3(CLONE_INTO_RUNFD)`` calls join the PID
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
+ * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING and
+ * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_STARTING to
+ * %RUNFD_NEW only if the initial bootstrap fork fails.
+ */
+enum runfd_state {
+	RUNFD_NEW	= 0,
+	RUNFD_STARTING	= 1,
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
+static void runfd_put(struct run *c)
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


