Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E823606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzbuP/SA
Received: by kanga.kvack.org (Postfix)
	id 7846A6B05D7; Tue,  8 Dec 2026 09:46:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 735706B05D8; Tue,  8 Dec 2026 09:46:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6248B6B05D9; Tue,  8 Dec 2026 09:46:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 29F496B05D7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:16 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ACC071C46F9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:15 +0000 (UTC)
X-FDA: 85521091110.16.144844D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 08D9480005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TzbuP/SA";
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741174;
	b=2yV3de86WHJzIzzqWv+qgaA6ayoxuuCTqmUQVrTl6vKfWWwVvreseLExAVqrqBbnoybuO2
	OJOGEvky/KPvscob8PROeJwuJFT5gUw52gHxRMoBG+6VuJc2L+jUf7YRbdCdvL6tCby8xV
	cx4CD/fwetF/nwzQP22o8ViK0ffvnU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z1z+ip7PR1e0YijLzi8eOkmcOlaR0wHvyqoEJmh3jDE=;
	b=S9EqCMhe2+0oswvLbYPq502pmp+AJ6DW3M9oQas/2dUON61t5m/RAUmuMgESb+S+5jIXRZ
	MYopMTnX8Knqlkh8w3EyDaSFm903d6XAmMRUaNtXF6scUsM71DeropswWOCNdiX3VsBfR0
	8mhUoyjC9D1YULaczO4BjE89Nd1fPpk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TzbuP/SA";
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5007A4361E;
	Tue,  8 Dec 2026 14:46:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7FE061F0092B;
	Tue,  8 Dec 2026 14:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741173;
	bh=z1z+ip7PR1e0YijLzi8eOkmcOlaR0wHvyqoEJmh3jDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TzbuP/SAd5mdn0AWwI1rA7Kzo0jK72mnku3O8/2DNOLlkv03mBXWiB4WENPV02Le9
	 kw9WL2VTyIKp0fK0ldX1ZTTVBVAVqRPTpZtYY+D4sFqnZHvLkHY5/T57y2Ccx3cY/D
	 C7848SVw9DGjt3eAcksrryCFOlw4CDi1/9xNJfQMmQp78iiMl5kpget0I6iPSIzWtw
	 qVzbXp/oRjt4sS+1QASnJ3ReqrLT+RC6rPcFmErYRHzot/xzeJvnBIQxF07WkBaMAV
	 BdD9pKL/8i1NspKXCT/Ya5K6tRVInLfPWp6a1oy9nc1bUPFFF6KO3mWZTRjs25zytX
	 Wv2kEMjSbLhQA==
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
Subject: [RFC PATCH v12 16/30] runfd: Add runfd() system call
Date: Tue,  8 Dec 2026 16:44:46 +0200
Message-ID: <20261208144501.1176622-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 08D9480005
X-Rspamd-Server: rspam03
X-Stat-Signature: t9hgu1mops6sswwbdbchth7hgjc6r3wt
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741173-705694
X-HE-Meta: U2FsdGVkX18BPzPtdznG9hwcnPaLz89VzDACAOkSIWknMPFaeVcrMGbIZGAPcUKqPZs/7ypufAFbP0uvqq7ve+hIymUoUaOPC8eGIc+1uvnQgqliKfZhgfhTg/pwGduKiVQx1NPcnH6WR3U7srpNLdTUCcZWBky4WIJnCvy3px5HPT+r0nWG+TiBlwOYO2fFohw5UJCWBimWbrBt/XBjWH7aTBedoBu/O2NZ9sgjo5roVVU/ICYaJVPdVcgeeER7U3tHgkMKN+3oNtOAPqeXFUy4AeKV+SSpzeA5RbL1cmJUHnAXTS4gQ2YDiTzRncjUvBvVsmmKkdday5vs9n8CrFK7z1KeLQesELU7R4Sxf8XRXNxxyWV0MKVXk0GotnWioVInRcaBvKWCL25YOevj5CGM5f+B0dWPosezDOFidpvFVI/vf5k+IpUkVrkDsCR6IRAqNQfs1E2NNT6M3wx+9upfjkT7en6yQUEAliZJ/0FycVYMIwvABZgxIKh45PwzZvahfc2k//Sj3OW7hJTVnzS56OmFXYINGT5WBxLKC2LXh/inBEhyjSj3Dktwq/AgrGxBeOe+3lrAmglb1vS9htZBtHVp7V7sCmMASPKPTZ5q70NcU9tw/y88f5Y3z1ICVZ+zo7IyQgy6tBgdMjdZnIUDxeTgOIUWl0kXjBZ0kw1R/AcAyj7a3T28LcfWwReZo2hfha8IVQbrq6T+wuLe6FsgFXPePX5fgYHETlG93KaPpi0RA3JTSTCbvKBdQ8PAKMw7i8yhLws3HNiBxR25U5XUHuRrQ/7OxWV0sM4BoDmQATVq+igCyzssnbt+wZBTpifG/6XUeMA0yQA0S5GGb4w/tQpPb8xZqcQV8mevBg4zDtOoExq8KWHrOHJjHGzQhgekmkiBNek7dCQ0zNDLcnbjuPxNlSo1zDmdcDPHI8W3goYI8ABCPx8+RoABkrGjwUwOoZM6j8mo6DitTp0
 jUVK8KWh
 kpP1BUiZb8thFPIj8ogtX0rX8eGKp5LK58lhhidRksxrJHVBDTD/2krvTlAr3YBQRPp8td0Ha+S70Od/Qyhc+4B7AWSAaJArJEYDrelOw4JolbYAg0lZyBp4jB9GX1fWLKX/UvPHBRqNx5u4sC1vUk1Gri91+JqwYzKVPrbiadGtHxEN8xR5uAao+95jfqqNr+09iNIuwLeAkAkt9UBgg0Hze/MnuMguNcMUKmLAPUJOvG3e4cq//CDlFRHp9xEY/bjqlDGkDUWhnjbdJLmprzyeDHD1m0muXePsOg34o/3du5XzdllGwb3a/14rcYaF+/C1k2jZqUdm+Ev+wzp5kpjtYOkqLNIaTBPKLQv/LAF1braX4td8yEpwYrIf5NHDq6zPgZ0f2MNmZzeA5cHaPpGjgBf3o2D+nLI4gZ6wMf2wjMfmogso3oeApCBPMsRWq7k2crTa+fv+L9gbFDxWhFGvhoviHkWY0NOIFMSUAOgcBnTdmmhr6NqAQ7yYSsDxGQayTyd4gGKcEkjg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Setting up isolated namespaces from a multithreaded manager requires
helper processes to call unshare() and pass file descriptors back.

Add runfd() to create a fresh user namespace, an empty mount namespace,
and fresh PID, UTS, IPC, network, cgroup, and, when enabled, time
namespaces. Accept only RUNFD_AUTOKILL and return a close-on-exec control
file descriptor. Finalize the active time namespace and pin active
references for the lifetime of the run.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/syscalls.h   |   1 +
 include/uapi/linux/runfd.h |   5 +-
 kernel/runfd.c             | 110 ++++++++++++++++++++++++++++++++++++-
 kernel/sys_ni.c            |   3 +
 4 files changed, 114 insertions(+), 5 deletions(-)

diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 552d9710a0d5..2c2db703a005 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -1006,6 +1006,7 @@ asmlinkage long sys_lsm_get_self_attr(unsigned int attr, struct lsm_ctx __user *
 asmlinkage long sys_lsm_set_self_attr(unsigned int attr, struct lsm_ctx __user *ctx,
 				      u32 size, u32 flags);
 asmlinkage long sys_lsm_list_modules(u64 __user *ids, u32 __user *size, u32 flags);
+asmlinkage long sys_runfd(unsigned int flags);
 
 /*
  * Architecture-specific system calls
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index b453569f4cba..ada0cb6ad72a 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -11,9 +11,8 @@
  * enum runfd_flags - Flags for runfd()
  * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final run file release.
  *
- * Always create user, mount and PID namespaces. Pass %CLONE_NEWCGROUP,
- * %CLONE_NEWIPC, %CLONE_NEWNET, %CLONE_NEWTIME or %CLONE_NEWUTS to create
- * the corresponding optional namespace instead of inheriting the caller's.
+ * Create a fresh user namespace, an empty mount namespace, and fresh PID,
+ * UTS, IPC, network, cgroup, and (with %CONFIG_TIME_NS) time namespaces.
  * The returned control file descriptor has %O_CLOEXEC set.
  */
 enum runfd_flags {
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 320e7b7c4a97..fae612eab7c0 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -37,8 +37,6 @@
 #include <linux/idr.h>
 #include <uapi/linux/runfd.h>
 
-#define RUNFD_ALL_FLAGS	RUNFD_AUTOKILL
-
 /**
  * enum runfd_state - run lifecycle states
  * @RUNFD_NEW:	Build phase after ``runfd()`` before any
@@ -183,3 +181,111 @@ void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
 	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
 	runfd_put(c);
 }
+
+static struct user_namespace *runfd_create_user_ns(void)
+{
+	struct user_namespace *user_ns;
+	struct cred *new;
+	int ret;
+
+	new = prepare_creds();
+	if (!new)
+		return ERR_PTR(-ENOMEM);
+
+	ret = create_user_ns(new);
+	if (ret < 0) {
+		abort_creds(new);
+		return ERR_PTR(ret);
+	}
+
+	user_ns = get_user_ns(new->user_ns);
+	abort_creds(new);
+	return user_ns;
+}
+
+static struct run *runfd_create(unsigned int flags)
+{
+	u64 clone_flags = CLONE_NEWNS | CLONE_EMPTY_MNTNS | CLONE_NEWPID |
+			  CLONE_NEWCGROUP | CLONE_NEWUTS | CLONE_NEWIPC |
+			  CLONE_NEWNET |
+			  (IS_ENABLED(CONFIG_TIME_NS) ? CLONE_NEWTIME : 0);
+	struct user_namespace *user_ns;
+	struct nsproxy *ns;
+	struct run *c;
+	int ret;
+
+	c = kzalloc_obj(*c, GFP_KERNEL_ACCOUNT);
+	if (!c)
+		return ERR_PTR(-ENOMEM);
+
+	init_waitqueue_head(&c->waitq);
+	spin_lock_init(&c->lock);
+	refcount_set(&c->usage, 1);
+	c->flags = flags;
+
+	user_ns = runfd_create_user_ns();
+	if (IS_ERR(user_ns)) {
+		ret = PTR_ERR(user_ns);
+		goto err_put;
+	}
+	c->user_ns = user_ns;
+	ns_ref_active_get(user_ns);
+
+	if (!ns_capable(user_ns, CAP_SYS_ADMIN)) {
+		ret = -EPERM;
+		goto err_put;
+	}
+
+	ns = create_new_namespaces(clone_flags, current, user_ns, NULL);
+	if (IS_ERR(ns)) {
+		ret = PTR_ERR(ns);
+		goto err_put;
+	}
+
+	if (ns->time_ns != ns->time_ns_for_children) {
+		get_time_ns(ns->time_ns_for_children);
+		put_time_ns(ns->time_ns);
+		ns->time_ns = ns->time_ns_for_children;
+	}
+	c->ns = ns;
+	nsproxy_ns_active_get(ns);
+
+	return c;
+
+err_put:
+	runfd_put(c);
+	return ERR_PTR(ret);
+}
+
+/**
+ * sys_runfd - Create a run and return its file descriptor
+ * @flags: Combination of &enum runfd_flags values
+ *
+ * Allocate a run owning a fresh child user namespace (with the caller's
+ * effective UID and GID as owner and initially empty ID mappings), an empty
+ * mount namespace, and new PID, UTS, IPC, network, cgroup, and time
+ * namespaces. The time namespace requires ``CONFIG_TIME_NS``. Control
+ * operations authorize against capabilities in the run's owning user
+ * namespace.
+ *
+ * Return: Close-on-exec run file descriptor on success, negative error code
+ *         on failure.
+ */
+SYSCALL_DEFINE1(runfd, unsigned int, flags)
+{
+	struct run *c;
+	int fd;
+
+	if (flags & ~RUNFD_AUTOKILL)
+		return -EINVAL;
+
+	c = runfd_create(flags);
+	if (IS_ERR(c))
+		return PTR_ERR(c);
+
+	fd = anon_inode_getfd("runfd", &runfd_fops, c, O_RDWR | O_CLOEXEC);
+	if (fd < 0)
+		runfd_put(c);
+
+	return fd;
+}
diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
index c8be0abaa407..9c9ee50443fb 100644
--- a/kernel/sys_ni.c
+++ b/kernel/sys_ni.c
@@ -398,3 +398,6 @@ COND_SYSCALL(rseq_slice_yield);
 
 COND_SYSCALL(uretprobe);
 COND_SYSCALL(uprobe);
+
+/* kernel/runfd.c */
+COND_SYSCALL(runfd);
-- 
2.47.3


