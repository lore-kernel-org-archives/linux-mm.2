Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2849606BF83
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBzzPm5D
Received: by kanga.kvack.org (Postfix)
	id 60A7F6B05C5; Sun,  6 Dec 2026 23:42:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BBCA6B05C6; Sun,  6 Dec 2026 23:42:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 435A36B05C7; Sun,  6 Dec 2026 23:42:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DCAE56B05C5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 54F24C08A6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:02 +0000 (UTC)
X-FDA: 85515939684.10.2CCB4C8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id BB47A4000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kBzzPm5D;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618520;
	b=tiBbPX4xr1d7w/Pzwt45RQs3tLhRhSlpqTukCcpVGfzKw7RRhXEOm4SkwocVBIN8ur4ngc
	2xcZtZS2Cjybwu9OXm6OiZvYRRfMgOAVjAzrCFsvuY026liP6A5hHtvKdY5Fi81rXlybXX
	bumqYe/6UzyS7vs7SwZAZD9Ga7RDbu0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618520;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nNrpRLfVHo6exKy1VZ/T9m+/7O+ntHyueJHb4mYbhL4=;
	b=GPrhpL4uD7pSGuI/Hgv+XdWNJZ6iCP0EMrpemgZlNPO+lITl5cxnEA/x4CH1SDHIj9tXBU
	szVnU8kDLJAgE9Xu6CyorMUdbxsV697XjH3w4GFCCaQQbFoKjpEkfoyK2kSYD0WtXI/8aX
	CBhKn+af8nrNva3nv06A33tidjpv5+Q=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kBzzPm5D;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 42C5960DB6;
	Mon,  7 Dec 2026 04:42:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2E2201F00A12;
	Mon,  7 Dec 2026 04:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618519;
	bh=nNrpRLfVHo6exKy1VZ/T9m+/7O+ntHyueJHb4mYbhL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kBzzPm5DTH/zZzn928SDR4l0H6UcaTkFkTTfj2r7v8OaFNcuVwCh55IpK5SvgPtns
	 H3FB/CxqMTSrmWaSBFeGrGApHC6KlzAaQ4IqpOp/Ix9g+GnnezayCx9HYwlJdG3sS8
	 y19NXt3CbMAbzMGkXwLLPjamNecC0QL/Rku8Rn0qzsIqt22NFIRfHh+ciXU+N0ha/9
	 jv97zrdciCCAm58AAhHFDWzaRhnZazmpdgX7xuht4G3+AYyLSpfGzQLTS03Rlmk6xW
	 pBVqWfIlBy4kj2VxDzH/1eWI/F+3VDvWCBk695rz9jFKQBo+XC931UxTgbVnU8kib2
	 ue0bNJJScByYw==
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
Subject: [RFC PATCH v11 16/29] runfd: Add runfd() system call
Date: Mon,  7 Dec 2026 06:40:29 +0200
Message-ID: <20261207044042.3902629-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i5taw3gxunb3wyn6j3mgxm8ha5xoxzrn
X-Rspam-User:
X-Rspamd-Queue-Id: BB47A4000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618520-103608
X-HE-Meta: U2FsdGVkX18jEB6MPR9VsTRp6MMnCb0/kD8EQ9jOI3oUPg72BVHyYzofxrZV/YufTQDTfOhM4jeqNz/gvUJ4rqGBy7cCL9Y3VdedskyLRQCd8IAbLbtcNQaseoRwdzJ8rRs9aDYC+aMzGTPamYC8fgjrpT7fIZg++AqFOfxP4ft3NexmW30RHr/n2KNk9pzU5RPes00+xnspXGfiuy2CCq6eVRX3K033zV7ppKvn+bNnsMxmhk8jGwuzCab5fW9EXpLnqEvhfquvFwaTVMvVjxo1Yt/q/2L2taZovQwdEijmNaLNuJ/lTz21UnySXcVvm1bWVoqV/rxgGb6TFtW/VmZ9EFl3BYr9mIYA8+/KPpataoDsen1tiupB59q0gtL1kVfpTjzwG3Llox/nGfYRU+3QzqXLnVYp9nI+FPr2Z83Rx8tQHSFbEM7qEf8qZ00hZZ/4wYWzinGwpUICbXJQd1zR5UJiVAcrgrXwLP9LNK/J9up3RStev7asxqhNYt6elkQ5+x521xfRAFkwhoOYTDl8ZJxtJG2ua5fsPcIKlw3XIucpFopSByCf0Y0kCqis+fDbRb0dr0yaTF9NFU/XPyzUa0u+dPsT6BZ9VT90a4XCe3QoYYJaNGUF/YZJdK15qY/P1tkbJ6aw3REv9yn/5Ou7BrpEiT/WugVnjbzzzFE2K6i5sqgq6Ob1nc9muBeDUxIrAXUONViieeVvhOzBCvpbF5X/1TL52RmyGcP67vveBrZUUnA3KeraJ6MUGOpfqx2/KgyWS2waQ2buDlIDs+nJI7Acccz+d8P3czPZb5QwYux/yYE8yU6bAZUGWvTOo2w6A9pW7BWAoJWczCb6jubBTLKnTRU5ekGc2Q246WpJm3qALgLt8y+DCpXQWc8L+DCiz3ihOOBuNt1lDUkd8jNYk6fe5tV3Lbr45tTVRLHkmwBSjvWUPXyu61PUAGgOJIf/5OlWvL37rPWBOXe
 tJyST1e8
 AwHonW4bQVVLw1sVswUBenldMDAe3SN/XvPAh38ArDu3r+W5Dg3ObMIxvEpCKgnCIPDSttc+8liPAWvWO1Dj4SOSi4arSjCJoqLdDotREK6SL4Ot03OW0TNVRkipo7wMRUHV/PnwBgwySU7i436vZ2eRrJXqK0ARUAifsHFxfppeWvScZ4m9MmgZAFlZ/QBHQm5C26stZ2UrNe1Rs4LeZFETF/jWEtWgiWfHVrpsX+CBzkgB48OKGy8Nc2QHdK2OeTBG5x+S2LyjNn6lr8x/JdSXoCVZd4mZFyDq7uWBfdBfscSKKGzJSKPiqnS36ZX3tTgvNEqeJ71ctZ3fYS5CxiANRaLJhMPIZiN+DoqN+TubMvU0GMGVWhm9f0Mi0Mmyv1oPnK6PD5mrTX5u4FsteKKodPTqjGSDftHGZShOtQj33CNp3cxSPV67zicLowYFJBIigCeqOzPk9vpYUy6qTexulGJR3RJZ3203RNu9GGV+q+/rYgiF7aOPGSOhPJwvqNQzl0mzNKNWPcnw=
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
 kernel/runfd.c           | 108 +++++++++++++++++++++++++++++++++++++++
 kernel/sys_ni.c          |   3 ++
 3 files changed, 112 insertions(+)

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
index 395af2a117e1..c74b7e8e270c 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -190,3 +190,111 @@ void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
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


