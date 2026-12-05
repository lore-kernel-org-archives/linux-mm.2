Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 156ED606A698
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzzlaVwk
Received: by kanga.kvack.org (Postfix)
	id 31CB06B05CC; Fri,  4 Dec 2026 22:27:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CE3E6B05CD; Fri,  4 Dec 2026 22:27:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F8A56B05CE; Fri,  4 Dec 2026 22:27:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6DE2C6B05CC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:43 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E53201A0586
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:42 +0000 (UTC)
X-FDA: 85508494764.01.9E259E1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 401D140002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:41 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mzzlaVwk;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441261;
	b=IlQ3J/R9sHudPEeX+A0Al8IKwMUc33wQEOymbMxeinIRBjH9Fsl+PcraNbZDL43lcXB48C
	lwSNytRR69dim+qcA/fo5RP9lGqIJhusqqOScjTAeNR+RHIoLWn8U2xsPMPyLTEvASXLT5
	qWEnjT/OypOG/TNDZn9P7X0FyC0ahXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FDd94ACrrzvwyahLuJZ7m4C4kkTM5G7Vn2nv4A0voJw=;
	b=dxPByRjQY8ltmzcK0Sb6QWrBlHsNnYu9gIrM93YwcUQraTW97jKxDDUxbsE8xwjeN7vfkr
	xRcI/yFLsLTlOKl/IVV9OWSI/bYoYaFAO+txdegJhv2Lr2o8U8o81cljpNM4EKzQhTfG62
	bO0mJ1Vudg2BYQUZ+Iv2d1wQQoQWUXw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mzzlaVwk;
	spf=pass (imf04.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 92694437EC;
	Sat,  5 Dec 2026 03:27:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C29781F00A2D;
	Sat,  5 Dec 2026 03:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441260;
	bh=FDd94ACrrzvwyahLuJZ7m4C4kkTM5G7Vn2nv4A0voJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mzzlaVwkRjnpRSem7pWCQo0U+LRPDvUuezDKhBM9deeThONNqT1dUOB9/O3hZGvi4
	 Y0xPAAsyJi1sUQyXz8aFeqRX6UMbgDeJOfzB6qSOQqG8DW07b4bY2zJpnZXKMsEHA2
	 /21EehLuSANj9vXpRk1ys2omm65LgBiipi1gvBWmPn7LeapU12uLEcRnHDHJ84t/Hr
	 k1haJ9W7b2YytruYjyknun/TGxtuFFqrNZyWD3omp4cP0zkNQ92zYOJMdR0OnzrQDt
	 xXpwz9Ay2gRtfAG6Ojc4fuOCIT2pdY5skinPk0yGqqb5uXSuPMVtIWHebvXUTfGXIl
	 UCP3zcCD8x40g==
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
Subject: [RFC PATCH v10 13/28] runfd: Add runfd() system call
Date: Sat,  5 Dec 2026 05:26:18 +0200
Message-ID: <20261205032633.1702772-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: x8rxsknd9hknt41ka1mrj78tqqpdzidj
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 401D140002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796441261-757830
X-HE-Meta: U2FsdGVkX1+8g5Xta9VCPgVsmRMv0ekuSPo4fZ1NJyTwqBFjLCix5zqhPlKIm2ecKC1+ocp2vP0jvpiH7iFNa4ogskNvibViWCZjhiGTNpWSecv9i//toZC2icsxVXiWbKirNj1xDsegiMSX5jmiTbJjM+dgtP3hGbT7Wor+gNIKjOavLBurqscrT9ATA/eLsfXopLQy62QPrV7Nzmegyw+NZ+IhprI0kzvavXqKG9hm1woD0plytjwZ8+jiD7F6EKhco9lqJDmIrzAG7o32PLubNQM9hs9nqJ8WEeZ5ULbfuicc0MhGT1FzpoPTQDtPI9q3IhFgwPDIZ18f+fdF7Tw/wf7HYd/TN3bUk4mxJGOk/mLmnlJi8AN9ewqfCu+94EqDiG8W6hHYAPzalQ3OA4W8FTnooYmRhxL1uGd4UXDdNKAel74M2/1ADjGYLvj5JWe0ZvBEAYEIgvwNicAgA/6cik+IXBLGlaOy1iOt08f+jIrPiuSYiLVNuLGNCvorQhULVQBbvQwf0UdLZzTbLByR2T50CxGMaaxtnN8nk9WS4GS5+ykSpec4NAZCenKAALjHEzcjJQD1H8bcPfhYdOPP1avNHL6HeKNcClgM6jwaNdxsRAhofRdH5YcMmWz4qSloQ9W+npMD8YCapRCVKEDB74UDmwy4oWsk6agqTcuwkK3a0Qzo9+JUlRWAQLZeEcFaVvE5r8K+pmous05D/1I0lsle4HY+o14To+rESChthQ5EQugDRQIgwKhApKDilAcPTXSn5s4hZHkE1EBHzvjoifQG+3lBtVJt5Nvqk2QjN2pUkBEGLViwZHSwfQ1IScC9LCADteqKMvMclXTH9wMhj6o3njmUc8Gp/d6VI2Do3vNFimcIR8e9Qx5N39I2EXQ3xAMMxYDiz3TCtY1Fxr+U8Xl/JmxiFQILWK6ak+eXRhrBBcK3H7jcFmPbbFJ7LVIVZJrLXnfXvuhsKna
 WAXiyNAi
 yGPDvqqXq/I7b0vXvErQwLYiFaaYttg9rhVLg+BFiVLgZZ/gHwP/N7fxnBG1/N+LOzdTxPaEBRFgaTZjDRis6C0Re+VuFgQVnnDwzFIPdMakMLNkfWhktZXGTd0oJ0SEIx8Wvppj583ey9wsekF4Kn/qTraXiNsbRHvFICJOPBENbneFh3LfbCsFdQpFPWj+8ttDY5V9jCXP9rr3L0fYfhhymutS9pYJWno1SINGs86wYQO35jejwKrUxvUjsYjrjOAau6jzkNPs42mY7i72UdjQKi03ptXvsUbdy/Z6i9pYgFfcb5WZF1G6a977l3RFmcZBw2wV953MuHNRkkWxWF0W15CrlZnnqdKJSD7whzvnbpKRER6bu3OyyuC+o1JS6SvQKyRylftSOVz0x9jWySUq+FpqEvy40h6wQ9GxuDxV+WAdQLvVG8Dh2voBMlsuneDSy5pdZZ5M0mlLTrZnlvB0uS9miwYq7qjvsv6/qtqJbznAjZy7ds8F6QozNKbrLT342kJTPixoCx7M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Setting up an isolated namespace environment from a multithreaded
manager process currently requires helper processes to call unshare()
and pass file descriptors back over sockets.

Add the runfd() system call to allocate a run owning a
fresh user namespace alongside dedicated empty mount
(CLONE_EMPTY_MNTNS), PID, UTS, IPC, network, cgroup, and time
namespaces, and return its anonymous-inode file descriptor. Because a
run encapsulates process lifecycle and mount delegation rather than
an nsfs namespace entity, keep it separate from namespace creation APIs.
Finalize the nsproxy time namespace and pin active references for the
lifetime of the run.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/syscalls.h |   1 +
 kernel/runfd.c           | 107 +++++++++++++++++++++++++++++++++++++++
 kernel/sys_ni.c          |   3 ++
 3 files changed, 111 insertions(+)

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
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 2dfd5c55ca41..6b250796c24e 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -135,3 +135,110 @@ void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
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
+	c = kzalloc_obj(*c, GFP_KERNEL);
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
+ * effective UID and GID as owner and initially empty ID mappings) and dedicated
+ * empty mount, PID, UTS, IPC, network, cgroup, and time namespaces. Control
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
+	if (flags & ~RUNFD_ALL_FLAGS)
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


