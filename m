Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C010A606A327
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3a6aFKX
Received: by kanga.kvack.org (Postfix)
	id 5311C6B05C7; Sat, 28 Nov 2026 18:59:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 508F26B05C8; Sat, 28 Nov 2026 18:59:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41F2B6B05C9; Sat, 28 Nov 2026 18:59:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1B17C6B05C7
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:59:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 84E22C0761
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:17 +0000 (UTC)
X-FDA: 85486196754.30.E59427E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id D44BC40007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:59:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G3a6aFKX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910356;
	b=kv/1c0jmRk7xsoaJdjtyvOSUPpVU5aWuf8gacD0MGDOb7PPGhoXobWbnIY29H03N1lP43R
	BZTMUD6qmMS66OTYhKYH9j31nNVuhBPguhAz+VqUHECtGNYvK9fwiJAiC7EJg3x7FJrwYZ
	zwuSL+avnARnD7qIeWi6eRdSn8M2eVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910356;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/ipDVjPVI+9hYYecYKxafjd74wGNDtiCWUhVhpb40TA=;
	b=NXv2caCFQD2+8nVTwblIQejj3XUy3HFUPCQV5RL75ZNK+xOdeW4L8JVAumDSf0jAUKhIMM
	DSJERPf/nyiGYO3UCQ42LLk5Rf/0L78+TxqqzV1GTR1BGLU7k9mxLGJboXtz2UbSTkIRDL
	w6c02FaKl4hM71PN7QcS8c0yP6RfNuA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G3a6aFKX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 2C22B43BCA;
	Sat, 28 Nov 2026 23:59:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 10FDB1F0089B;
	Sat, 28 Nov 2026 23:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910354;
	bh=/ipDVjPVI+9hYYecYKxafjd74wGNDtiCWUhVhpb40TA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3a6aFKXC/URMfVD7aAa0YNNHWhvrHzQLfLSnyKAGHKFUjb4NktqzTfujccxY+vFL
	 tX9250ZkfDqm+4XXUeSJQa2pVlZHhPHvFuVLNgxNtwXjATowrmr2lNIRSyHeNUytnu
	 CxNpGyY6/VafzjDdYO6160pCoFLJ5I/bpR/Sy/InjwKmwOxIU97oc/tL2RjGjiBp2a
	 KRHZFKT2Rq9cGk7fh+edVSKTAjK/GIgQFa787RBujEDPnpdtVerb0v82+S92Qb5fa9
	 kJ6gThkpXDFFMQQWS5+OIRB1t9g4LW+VSDCLtXZEDisc8CyQThPy90ph6LZjkQ9S5r
	 EItbJ6jEHx9Yg==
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
Subject: [RFC PATCH v8 14/29] userland: Add userland_open() system call
Date: Sun, 29 Nov 2026 01:57:53 +0200
Message-ID: <20261128235808.2369970-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: D44BC40007
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wqkn3tqij3msurimaeggebp9owbkxoe5
X-HE-Tag: 1795910355-732386
X-HE-Meta: U2FsdGVkX1+s3MJD02BoGM8ZgtBmi8ymGl7NQjHUJ2iKl/o27A5Ey7DL7HgwaNZ67ntlv3/ZnyxL2EBTkd1hrKB3U0eRPocReFCxbmJlUGIacAd+K7PqCGyhCB1/oZBKjzvX3GYe8CRTMkAByFiCg317JyBXiW4MnUbqHWQVlaAL7/W2B60WPDRmSvC2LnrGvcRfW0OXsWoHSZ06jd+QlMNXz8tRxXLj4+57iSEy8vbm9cxZu2XSx2VBtUdlRWSGxLvrEpzYyr0VO9nQw+6bCVN2wQ9Dtz1h+Vou5gNr/otMKnd5IsNUmuk4we+GImQrq9ubLJYQ0p2JvgTl/VpXaRq1OMWUVtIDmP7AUuTuGznh24I3UnvWLvk/zMFFcdiaIOTplegJl4lhpi1nQZiKLIQX5i6+tyEHap7zCyG9pMv3QXK/AJGEni+xl6GBLRtzK2NcR1PfCyrcXl0H0MzP50V806kQ7Db3063/vNk6TsQQwDytvyGNRh8VrUb6TBbmAsvAdCl0rW9hgW2pxsR9ancraVZ9sC6vIdxINt6rlXsI8ZCh1cfBNs4BuiApPeb25jrl7y5BrCl6ihZlTGc5FKKFXbci0uPEkUSY+9BeKKFQkYwrFenxZxfmjxVQwHTtxp6xmLlL0lU6JYYpkAHdB83W2HL07p176j/EAuVNJSHPoG+iaasA2i1i+sWZ71m/zQ0PtCjjqCerg51a1oFpqnSBh53TsxPnOrIEs/2iTztbNYdde0eWu9BVBWo8DfwyRKZUCYjs5vuDM1qBNzttLPW0NQj1ysyFw2/N/A1fe79HXkcOg6b+lOAq+tKx7yT0Yn3McH5qbvDwh8fAlrU8uaw1+YO/9yuFB0j2YntkeswEUO/jy/V6cneBHknWEl5AlLr5nbsqZuqvaBfJzKEPlqFojZMhusrhH2v8BIm45YX5j8MBOgO3Cwsowhbp7xGmxuHMhrAcEL3ICK9k3xj
 yLpleCz6
 /yaVhzRermeX+SwlG/NbwVf9gqhK7HmpkLliBpdWyEZ08gGZq6/dv7qJod0g5VPPqKXaTMigDUoEIYzKzVvOt8K6HzN2Lq+Y8K71J/nccOdcQpxpT5MSQT8Vh8A6NXn1WiuJK9lQ4JUqvNv1InCxYsBjXX6PpoirErP1QSQXN7dwW+08lozAbt1cLzTMXuhE3EK6xdyUu/SFjCsUmUyIGGF9gx+HpGt3jWxvslftQkoKB1cjur4vsZ0x+dR/TNS2vceJz6CFGq+58E+zw+Q4QFl+dgdpwI7myp9EgW2rRTI4K06tTgnc76rg0zBXqM3+5c5dYQ/zd5OmNcYZyhHbaBeqjpZQU0FpFJLmGEqXZUYN0cW4vCF5awSMF7OEcM4csFouwBBL/xMyPblnqO5qEkjuwRYluKNsNtHHd4ZYBIqC2i7ker190h6ir691JFga0MW2ht5Jwc+qmX65pjsa0J9C3RqTlHuQZT4Q8aFvCDhrNlzMarYIj22pDI6O5acVR9zJVuO8jQSBe7tO4ziQ5ASTZOhk/66fAcoEfbXtIa76XIIuXX+g3CodzOgtbup7ikIXi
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

Add the userland_open() system call to allocate a userland owning a
fresh user namespace alongside dedicated empty mount
(CLONE_EMPTY_MNTNS), PID, UTS, IPC, network, cgroup, and time
namespaces, and return its anonymous-inode file descriptor. Because a
userland encapsulates process lifecycle and mount delegation rather than
an nsfs namespace entity, keep it separate from namespace creation APIs.
Finalize the nsproxy time namespace and pin active references for the
lifetime of the userland.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/syscalls.h |   1 +
 kernel/sys_ni.c          |   3 ++
 kernel/userland.c        | 108 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 112 insertions(+)

diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 72308cc11908..2ea8ebd71743 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -1010,6 +1010,7 @@ asmlinkage long sys_lsm_get_self_attr(unsigned int attr, struct lsm_ctx __user *
 asmlinkage long sys_lsm_set_self_attr(unsigned int attr, struct lsm_ctx __user *ctx,
 				      u32 size, u32 flags);
 asmlinkage long sys_lsm_list_modules(u64 __user *ids, u32 __user *size, u32 flags);
+asmlinkage long sys_userland_open(unsigned int flags);
 
 /*
  * Architecture-specific system calls
diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
index e3202e7cc2a1..fca9663d09b7 100644
--- a/kernel/sys_ni.c
+++ b/kernel/sys_ni.c
@@ -399,3 +399,6 @@ COND_SYSCALL(rseq_slice_yield);
 
 COND_SYSCALL(uretprobe);
 COND_SYSCALL(uprobe);
+
+/* kernel/userland.c */
+COND_SYSCALL(userland_open);
diff --git a/kernel/userland.c b/kernel/userland.c
index b7aa6caecafd..22575f60e682 100644
--- a/kernel/userland.c
+++ b/kernel/userland.c
@@ -133,3 +133,111 @@ void userland_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
 	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
 	userland_put(c);
 }
+
+static struct user_namespace *userland_create_user_ns(void)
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
+static struct userland *userland_create(unsigned int flags)
+{
+	u64 clone_flags = CLONE_NEWNS | CLONE_EMPTY_MNTNS | CLONE_NEWPID |
+			  CLONE_NEWCGROUP | CLONE_NEWUTS | CLONE_NEWIPC |
+			  CLONE_NEWNET |
+			  (IS_ENABLED(CONFIG_TIME_NS) ? CLONE_NEWTIME : 0);
+	struct user_namespace *user_ns;
+	struct nsproxy *ns;
+	struct userland *c;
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
+	user_ns = userland_create_user_ns();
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
+	userland_put(c);
+	return ERR_PTR(ret);
+}
+
+/**
+ * sys_userland_open - Open a new userland
+ * @flags: Combination of &enum userland_flags values
+ *
+ * Allocate a userland owning a fresh child user namespace (with the caller's
+ * effective UID and GID as owner and initially empty ID mappings) and dedicated
+ * empty mount, PID, UTS, IPC, network, cgroup, and time namespaces. Control
+ * operations authorize against capabilities in the userland's owning user
+ * namespace.
+ *
+ * Return: Userland file descriptor on success, negative error code on failure.
+ */
+SYSCALL_DEFINE1(userland_open, unsigned int, flags)
+{
+	struct userland *c;
+	int fd;
+
+	if (flags & ~USERLAND_ALL_FLAGS)
+		return -EINVAL;
+
+	c = userland_create(flags);
+	if (IS_ERR(c))
+		return PTR_ERR(c);
+
+	fd = anon_inode_getfd("userland", &userland_fops, c,
+			      O_RDWR |
+			      (flags & USERLAND_CLOEXEC ? O_CLOEXEC : 0));
+	if (fd < 0)
+		userland_put(c);
+
+	return fd;
+}
-- 
2.47.3


