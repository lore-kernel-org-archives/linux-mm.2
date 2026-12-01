Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E875B606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2OQ6Jwq
Received: by kanga.kvack.org (Postfix)
	id EDE0D6B05C2; Mon, 30 Nov 2026 22:11:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E40516B05C3; Mon, 30 Nov 2026 22:11:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE0DB6B05C4; Mon, 30 Nov 2026 22:11:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 84FF56B05C2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DE908C0D6C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:19 +0000 (UTC)
X-FDA: 85493938278.11.B96B749
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 440371C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:18 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S2OQ6Jwq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094678;
	b=Hk5JbTqUMaY9fMrJCjEMGOT8B2NyaJUDDO6+xj2cVGte65/wSBLPlnIRxB9GBcmnou4NEK
	V48KjAUOjsmUoCri1/0YiT0J8b5WwCo3/JrgXWlsp9Bxg+omWcdXeyW6p3v86qCySrllj8
	7ImmiRvnW96tQnfDM5UG5f+5pDAXDgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+RvpYWt4h8P9+ic5d+2GCo+wq5oOZUsCCSIqf91A03s=;
	b=myTharIY5EOLQ/VQzQvGOJpKBvErjIEkEZ2AMFftWfA9COzGd3msYMzE3bZ4XvcvQbSiTs
	c1yVMOEocKi5ubiU+DJ7PRszouzCIvcABYQw84GYAdZn1k/llXymd0jJnjeB+FKnVBgxnq
	byfVvS9q4GByJ+kysCeqbefVN7D3iBg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S2OQ6Jwq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6CAF142E91;
	Tue,  1 Dec 2026 03:11:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 782361F000C1;
	Tue,  1 Dec 2026 03:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094677;
	bh=+RvpYWt4h8P9+ic5d+2GCo+wq5oOZUsCCSIqf91A03s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S2OQ6JwqkLW6g0DdhmiPED8u4NFqACHdWBLxw/r5zEK8uueQkfOEFJA8P+5QqligY
	 AlME+MPqvySUbQPH39Zv9jD+V2BPYABuJQ6eSdmL7JdUio2MpgEW3oXKsw2YUtyfR9
	 wbB6P1anPwsqLOKaP1B9SY0pbyVZo+5klwaRo0b1uRTmcjfu5n7CEhHj7cVMmqFnTs
	 5ieToGUi5qnuPhly9Iq1GprRaFDlFwC3zhr3mghNX3vs2SnvmMJgAHd5TfUh+WbJmD
	 SxbCxCUWH7E5SpZv0zD3QzlNPOOpUEaO5eJ1VbepZXPpuk4GHlWF2j7NvpUW56Kbwy
	 7V7HDHb4tpbYA==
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
Subject: [RFC PATCH v9 12/29] nsexec: Add core infrastructure
Date: Tue,  1 Dec 2026 05:09:44 +0200
Message-ID: <20261201031002.593830-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8yw1skg73w87ygekc8cnm1uxkinb14g8
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 440371C0008
X-HE-Tag: 1796094678-374411
X-HE-Meta: U2FsdGVkX1+JZIIh9MnaFMissnmPeirkF+J7k0UGFth2buy/B/OAWVUF24/q/wH90TIOEhE5SFWEI6+5Hd/LZNR8QJO5J7sBcGdJ2BOTujy+ZBIi9+z0Am8qFSlWPPyr6xWOGlMR7v/QIQxpxO+lEaUf2kDlcJ4MpKsjwWMLLg5HNSuObACsENMv7GEp6g2keDXKv1qLMTRO3T+Wi3/Hj0TAXNqBguc/UWiKhaGqzaqaolDJDb/q7iZ7WqVQGysNsyGTnyBJdD1B7bUNLTrJoVU3QM6GkahitBb/FJsKNw/odaL8uA/O+wLmvgO5jbkNJTqv/Rh4qxHtqt2K6yNWKAY0zhgC7IZiqG3rnRDUdd+TN+bgv9VUhseGP6128FBrKXT1aXsBR4YxKYS1W5tqWIy2Y+je44IOy5T5CQDTKikFNKXkdIjMMg4lv34WjB9Q3E+VW94jeHiWCWJ4O1PF6xvfPzyWS+FyHbNWDJt9XZs+IKjoP/v1Z1UCO1ehbJyqP3/MLFBcWs/cDvgtVRpMzs5wO0nG+OGFrJouKDbvk4DlQ24whawsEflpkFGCOE4FkgKPtTtnC+AyVhvA9cm7wLl/kwF1s9HmodvCuGCEFCGYeFtxw3dDgo/gDKhUSxHpoVLfrcgKUQJlU2dJTCey18t97uftWPzAZZatASoFLi9EblA6N+ceJK8zDjxGbGQFEZzWVj+D0RO19K99VbpnRXK6fcTHm4rwPXCXy4DzZOzbmRkac+QpIp4pBSVaL+h+wgx4pJ1QgBo9va8NARLRrBUEtET0TqfRi9RJ/KUEkqDawzRQPDCEgmM+X4DHMP5+0lRUbelVgnVSqGmmBhbZK2+FlfEx+VlO0cjHVSL16Aa7wjEEYY2HbqfiI/+LQSNLO8JGBplwfXBrgabUqK50lcnhmnyJJkxjQtDOfCTkDf709iqZUfz8FSCbnzlyWa0OIoeMD1OfeRK3++sjG6R
 m2HIA+JU
 RGCj3F7/zbzFxY3AF0MQOE7l92b35B/PHoOoho3/4bsyeBE07Ssscc9fouJqcLDiyAcOKg30O4+/0VSiZRhxw8Jhr/oZ1eO7+uot/1nu682iY4PbRxNjrX6JCqpvSHaX6qsiTBiPB+8LDTSWqaiIKEmtMuLK+05tJyxJotB5+M/NHmgIEOcLiob+NB9kVPAJx4Cv403MXbsfovseLGZ0gkkgfKdmrejOSj7UkQNFVirhnmW4jmpLUdv54N33ULY8jTrvKDIbTH8C/p5UxxICBaQ5bLWUiZoniibdL1i/62ngM9sbX2A2U5YsJGt8SFN6gHsrs0NyukMWf7Hp/ymGxEnEHLIoTo5bCuC3HelO5G6UoMGunh176yyfikN6G8wGk/OBxtadNnMq1sYxRnTeVCmu0vG0wBCVB0PQly3ei16r3kl5YssrLxXUc1IqADw7bCx1rk2lC/8P4JbpEvxBgwxIcN/7B9o1LizdsHGj3xa5iSh24agRUCx8gvaM/HmXZKUNLrVzjG2RG0KSdejynDo24EusbR07tlHFH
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
representing an nsfs namespace entity, model it as a distinct nsexec
abstraction.

Add struct nsexec, its lifecycle states, reference counting, uAPI
flags, and anonymous inode file operations under CONFIG_NSEXEC. Drop
active and passive namespace references on final release, send SIGKILL
to the nsexec init thread group on close when NSEXEC_AUTOKILL
is set, and report EPOLLHUP from poll() once the nsexec reaches
NSEXEC_DEAD.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h      | 83 ++++++++++++++++++++++++++++++++
 include/uapi/linux/nsexec.h | 22 +++++++++
 init/Kconfig                | 10 ++++
 kernel/Makefile             |  2 +
 kernel/nsexec.c             | 95 +++++++++++++++++++++++++++++++++++++
 5 files changed, 212 insertions(+)
 create mode 100644 include/linux/nsexec.h
 create mode 100644 include/uapi/linux/nsexec.h
 create mode 100644 kernel/nsexec.c

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
new file mode 100644
index 000000000000..9ebab74cbed4
--- /dev/null
+++ b/include/linux/nsexec.h
@@ -0,0 +1,83 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_NSEXEC_H
+#define _LINUX_NSEXEC_H
+
+#include <linux/refcount.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
+#include <uapi/linux/nsexec.h>
+
+#define NSEXEC_ALL_FLAGS	NSEXEC_AUTOKILL
+
+struct file;
+struct nsproxy;
+struct pid;
+struct user_namespace;
+
+/**
+ * enum nsexec_state - nsexec lifecycle states
+ * @NSEXEC_INIT:	Build phase after ``nsexec_open()`` before any
+ *			process has entered. ``NSEXEC_SHARE_NSFD`` is
+ *			permitted, ID mappings may be configured on the owning
+ *			user namespace, and ``"/"`` must be mounted in the
+ *			mount namespace before entry.
+ * @NSEXEC_FORKING:	Bootstrap phase while the first
+ *			``clone3(CLONE_INTO_NSEXEC)`` call creates PID 1.
+ *			Concurrent callers wait killably; reverts to
+ *			%NSEXEC_INIT if ``copy_process()`` fails, or advances
+ *			to %NSEXEC_RUNNING once PID 1 is attached.
+ * @NSEXEC_RUNNING:	Live phase while PID 1 is attached. Subsequent
+ *			``clone3(CLONE_INTO_NSEXEC)`` calls join the PID
+ *			namespace until teardown begins,
+ *			``NSEXEC_GET_NSFD(CLONE_NEWPID)`` and
+ *			``pidfd_send_signal()`` are enabled, and
+ *			``NSEXEC_SHARE_NSFD`` returns ``-EBUSY``.
+ * @NSEXEC_DEAD:	Terminal phase entered after PID 1 exits and the PID
+ *			namespace has killed and reaped all member processes.
+ *			``poll()`` reports ``EPOLLHUP`` and
+ *			``waitid(P_NSEXEC, ...)`` reports PID 1's exit status
+ *			without consuming it.
+ *
+ * State transitions advance from %NSEXEC_INIT through %NSEXEC_FORKING and
+ * %NSEXEC_RUNNING to %NSEXEC_DEAD, reverting from %NSEXEC_FORKING to
+ * %NSEXEC_INIT only if the initial bootstrap fork fails.
+ */
+enum nsexec_state {
+	NSEXEC_INIT	= 0,
+	NSEXEC_FORKING	= 1,
+	NSEXEC_RUNNING	= 2,
+	NSEXEC_DEAD	= 3,
+};
+
+struct nsexec {
+	refcount_t		usage;
+	int			exit_code;
+	struct user_namespace	*user_ns;
+	struct nsproxy		*ns;
+	struct pid		*init_pid;
+	spinlock_t		lock;		/* Guards nsexec lifecycle state */
+	wait_queue_head_t	waitq;
+	unsigned int		flags;
+	enum nsexec_state	state;
+};
+
+#ifdef CONFIG_NSEXEC
+void nsexec_put(struct nsexec *c);
+bool nsexec_is_file(struct file *file);
+#else
+static inline void nsexec_put(struct nsexec *c)
+{
+}
+
+static inline bool nsexec_is_file(struct file *file)
+{
+	return false;
+}
+#endif /* CONFIG_NSEXEC */
+
+#endif /* _LINUX_NSEXEC_H */
diff --git a/include/uapi/linux/nsexec.h b/include/uapi/linux/nsexec.h
new file mode 100644
index 000000000000..704eb206de7e
--- /dev/null
+++ b/include/uapi/linux/nsexec.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _UAPI_LINUX_NSEXEC_H
+#define _UAPI_LINUX_NSEXEC_H
+
+/**
+ * enum nsexec_flags - Flags for nsexec_open()
+ * @NSEXEC_AUTOKILL:	Send %SIGKILL to nsexec init on final fd release.
+ *
+ * Every nsexec created by nsexec_open() allocates a full set of
+ * detached namespaces owned by a fresh user namespace and sets %O_CLOEXEC
+ * on the returned control file descriptor.
+ */
+enum nsexec_flags {
+	NSEXEC_AUTOKILL	= 0x00000001,
+};
+
+#endif /* _UAPI_LINUX_NSEXEC_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..9011e6ee72a2 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1281,6 +1281,16 @@ config NET_NS
 	  Allow user space to create what appear to be multiple instances
 	  of the network stack.
 
+config NSEXEC
+	bool "Namespace group support"
+	depends on USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
+	help
+	  Allow user space to open and manage isolated nsexecs and their init
+	  process lifecycle through an anonymous-inode control file descriptor
+	  via nsexec_open(), waitid(P_NSEXEC), pidfd_send_signal(),
+	  NSEXEC_GET_NSFD, NSEXEC_SHARE_NSFD, FSCONFIG_SET_NSEXEC, and
+	  clone3() with CLONE_INTO_NSEXEC.
+
 endif # NAMESPACES
 
 config CHECKPOINT_RESTORE
diff --git a/kernel/Makefile b/kernel/Makefile
index 4ff92e24680c..28a8961815b7 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -152,6 +152,8 @@ KCOV_INSTRUMENT_kstack_erase.o := n
 
 obj-$(CONFIG_SCF_TORTURE_TEST) += scftorture.o
 
+obj-$(CONFIG_NSEXEC) += nsexec.o
+
 $(obj)/configs.o: $(obj)/config_data.gz
 
 # .config is small, so it is compressed with gzip rather than the image compressor.
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
new file mode 100644
index 000000000000..299f42cd7292
--- /dev/null
+++ b/kernel/nsexec.c
@@ -0,0 +1,95 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+/**
+ * DOC: Overview
+ *
+ * An nsexec is an anonymous-inode control object opened by ``nsexec_open()``
+ * that binds a detached namespace set, an initially empty mount namespace, an
+ * owning user namespace, and an init process lifecycle.
+ */
+
+#include <linux/poll.h>
+#include <linux/wait.h>
+#include <uapi/linux/wait.h>
+#include <linux/file.h>
+#include <linux/fs.h>
+#include <linux/anon_inodes.h>
+#include <linux/nsexec.h>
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
+#include <uapi/linux/nsexec.h>
+
+void nsexec_put(struct nsexec *c)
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
+static __poll_t nsexec_poll(struct file *file, poll_table *wait)
+{
+	struct nsexec *nsexec = file->private_data;
+	__poll_t mask = 0;
+
+	poll_wait(file, &nsexec->waitq, wait);
+
+	if (READ_ONCE(nsexec->state) == NSEXEC_DEAD)
+		mask |= EPOLLHUP;
+
+	return mask;
+}
+
+static int nsexec_release(struct inode *inode, struct file *file)
+{
+	struct nsexec *nsexec = file->private_data;
+
+	if (nsexec->flags & NSEXEC_AUTOKILL) {
+		struct pid *pid = NULL;
+
+		scoped_guard(spinlock, &nsexec->lock) {
+			if (nsexec->state == NSEXEC_RUNNING)
+				pid = get_pid(nsexec->init_pid);
+		}
+		if (pid) {
+			kill_pid(pid, SIGKILL, true);
+			put_pid(pid);
+		}
+	}
+	nsexec_put(nsexec);
+	return 0;
+}
+
+static const struct file_operations nsexec_fops = {
+	.poll		= nsexec_poll,
+	.release	= nsexec_release,
+};
+
+bool nsexec_is_file(struct file *file)
+{
+	return file->f_op == &nsexec_fops;
+}
-- 
2.47.3


