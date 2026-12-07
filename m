Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3585606AAA3
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnK/iLAb
Received: by kanga.kvack.org (Postfix)
	id 2D7876B05C8; Sun,  6 Dec 2026 23:42:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C4C86B05C9; Sun,  6 Dec 2026 23:42:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03D856B05CA; Sun,  6 Dec 2026 23:42:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CCC9F6B05C8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:10 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5A32AC08A6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:10 +0000 (UTC)
X-FDA: 85515940020.19.F9D3DF6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id ACA851C0006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:08 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gnK/iLAb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618528;
	b=EJpxhVB8wDeqxL/7q176R8EoFsJiwC5fIWYSCOfpnU+2BNJ8k3SuF/Bc2u6+h7gNmmCPTC
	JbXOVWaXX+M7uL9/dr8WyjdrFWQocFnWrRInK/SiKMlRudEa62kLiJMpVXL1HbUex5QwYG
	7nJ5AaJDxIYZwKnpAIz0SzWRFXdar38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618528;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=74B3/f2slO22YL4/Boxb8GkkV3qlDn+iLL99kcvaB+Y=;
	b=JszzWuwdS0rSEtfkJ0kOneofN8oFqvOJfSYLQC7pLLO5nh7qe1UkRon1DJ906dwDYKH6Oi
	cx+3bq9gUes7c9RRHv8l0KMiuFikw8OEzfHOfrgiyN8gO7UiX3c0sL7tllvFamv1nU5ReN
	B3IZTvFo7OFLwWFDwMwb66J5ORLpuxE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gnK/iLAb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id D3C024409C;
	Mon,  7 Dec 2026 04:42:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 06A9E1F00A13;
	Mon,  7 Dec 2026 04:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618527;
	bh=74B3/f2slO22YL4/Boxb8GkkV3qlDn+iLL99kcvaB+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gnK/iLAb5J24+/dc6Qdp//mkuNhWqGBDtxLk0JFGTKdMRuxwYOHIOhtGL/dNq+Qg/
	 ldWEdntbtVxowAQYugTzhWx0tjAbMqGdti9gWmipWNeG1qbNFmSMpRzgw0ycvXefdu
	 A93u9fREOIy8uXOuWPqA6P0MnJZuY19g26xzzNUc2+RMz+jGfqCWq3V6rcnj/VmusY
	 GmUNQdXvf4gUz9CtG6npb4S14o7GRUPE7Q4Rdh4G58CYiRcDPKPWVvJ6g8w7ajAWeY
	 oSvHOqLdc/iFI8q6fW4aR4XGumpXiNLBlO76UTMiJ8bZnBKRYD9pRtjss1fAxjzYvB
	 CNXYXx22NKnoA==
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
Subject: [RFC PATCH v11 18/29] runfd: Add RUNFD_SHARE_NSFD ioctl
Date: Mon,  7 Dec 2026 06:40:31 +0200
Message-ID: <20261207044042.3902629-19-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: ACA851C0006
X-Stat-Signature: d6iic9qmto7eq8j8ffsp7tm354ic9g6o
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618528-375429
X-HE-Meta: U2FsdGVkX192mYRzGLCPBPnuZ6fgizdLE/Xemr43cPBB64Ao1I/rNQ15KbopF9RVdSUnwcTKPfBG2SksXWPN68yat0qj7UvxwwZXwygk33zwZA/ZF+ffdaP4c2HYwBgQ+auNY3Zn7t51pjcM2wPK4pAl1OkhSgpSJjSKIIbX6zM0iGu7Ft8/z2xINPk6Fdmg0gmRgrt5XwfsefR5gPwCHuzOdxvmHx+WTLWKp3QdxWcNRqN7A7gWWvOD1eASrwx6xvSX2f8EEzYi8zdEvIZKuSnMNhfapQIZBkc4vnmbb60Rgr0zD2rPtWtmXbz1Xzx7J8NCdHKN6RYwFcNH9ogKAPtGfsHUasoJWE1xpDJreTWRIojkoLTAgmAOLbyh9gy+dqtwOZ3+4YmVni5YOwTwP6l2Us8MibGWuQlYGzsRnW+a5qmG4Xxim7lZ9zyYW8P7e/LLa928ca3HIHjW4QJSx+yPhEqGNxdVdwAPXYqFjbINr+PxVaSzRc3Q2i7JLaw370WfP+1C7woB7mcJ5wK+KKdeR5JD3LHHKSNdvUeQZxKpKhUtTHxf6496+TDTvFgIaLoOp+onL5UMmdKF5yCQvxmKOtpUMRro45eVlf03Rsnf60Wka46SMwSy+pWYYJ18bNlgZXzc9LReDOYMH3h9S3n0oAaaEj/SIq5aD+h8GEEcWMHdZI7+MRIbOxo1hbTSXgGBipwgmJyulMm4Ssp6DHoE2aiPVQi9s74szbn3VozhjESt4n8w3AdTVb+R5fKsmcqwNQvkX5lCOK2A/tS4WClkqE3iBYgCmGbQr9tD8yEi3bC9ffXzaVsSnbXxhF1Yk99bReaaBG8YH02FcOHNEtNnnIzyDzvfOo4mZ2DOJ5pSepj37n3vindeTsfbKfdaHkNunIKDlqzK0VC+iSQxkpA6j+5z2Ivt+y/Fd2LkB9KPkfYUHP++G6nmswPiwHb0V1uGYbQTapgLIOpykSE
 ZGam6kMJ
 A32R+SLufoi8h04oBLpIb+jG+uzf0cw1HF6hqUWXRu0NPLRAVKOB+PpdxD3Zph+WLPxoOeSsDsEXEzVwMbCyb7cGH29YXpyPObPnBz+jpaKBNKg6qJVQOsOMzQDvpMqVOgklcNMAQX0qaWbfl2ZS8OOvniW1QRnZzh8RBrOH7fx0OcQeb74qrlYMINmznmwrDK6bFfi2M35bJJ9PKXrwR1Is58HUiNriGk5DQ6Z4QxeR3GbVccyT2go7IY2YcFBQOmHok13lUxFBVS+93lJK8eDP4IM5KhLoiDCMYRx2ioAqW7EhrBxZDoQl9H/0SNmSPr0T15bqfKJxIdw0UVPGWnAhCtRh8US/xt8Zwcpj2hJdSoWC7LbEt3eXg7mvDByq0Lbb0RLYwQyw1mi0jM57iwkEmAT8NMe5DLj+mxYs16pOsOGYoHbm/xiJqiKlxVEcYkMmZbfdwAtccTR7+UlUT6x9OWNwNHjF5xiB07tC2n1QyzyYrWlU64uM8vfIU6tcQFLZ7iIrO22ZokaGpa9F/x+v6zLeQbNKskakR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

runfd() isolates every namespace by default rather than relying
on unshare() deny-listing, which prevents workloads such as
host-networked sandboxes or sidecars sharing a network or IPC namespace
from opting into specific existing namespaces.

Add the build-phase RUNFD_SHARE_NSFD ioctl to replace the run's
cgroup, IPC, UTS, network, or time namespace with a supplied nsfs file
descriptor in-place under run->lock while the run is still in
RUNFD_NEW, rejecting calls with -EBUSY once CLONE_INTO_RUNFD
begins. Require CAP_SYS_ADMIN in the run's user namespace, and
require CAP_SYS_ADMIN in the target namespace's owning user namespace
when the caller is not already a member of that namespace, and call
security_namespace_use() on it.

Add runfd_get_nsproxy() to hand the run's namespace set to other
subsystems, and fail RUNFD_SHARE_NSFD with -EBUSY while the set is
held so its members stay fixed for the holder.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/runfd.h      |   6 ++
 include/uapi/linux/runfd.h |  15 +++++
 kernel/runfd.c             | 119 +++++++++++++++++++++++++++++++++++++
 3 files changed, 140 insertions(+)

diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index efa34301d324..b3f425b64baa 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -17,6 +17,7 @@ struct task_struct;
 
 #ifdef CONFIG_RUNFD
 bool runfd_is_file(struct file *file);
+struct nsproxy *runfd_get_nsproxy(struct file *file);
 void runfd_copy(struct pid *pid, struct file *file);
 void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
@@ -25,6 +26,11 @@ static inline bool runfd_is_file(struct file *file)
 	return false;
 }
 
+static inline struct nsproxy *runfd_get_nsproxy(struct file *file)
+{
+	return NULL;
+}
+
 static inline void runfd_copy(struct pid *pid, struct file *file)
 {
 }
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index 7c4ecc5e4f1c..1116306be12b 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -38,4 +38,19 @@ enum runfd_flags {
  */
 #define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
 
+/**
+ * DOC: RUNFD_SHARE_NSFD
+ *
+ * ``ioctl(run_fd, RUNFD_SHARE_NSFD, ns_fd)`` replaces the corresponding
+ * member namespace of ``run_fd`` with ``ns_fd`` (``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWIPC``, ``CLONE_NEWUTS``, ``CLONE_NEWNET``, or ``CLONE_NEWTIME``)
+ * while ``run_fd`` is in ``RUNFD_NEW``.
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace, plus
+ * ``CAP_SYS_ADMIN`` in ``ns_fd``'s owning user namespace when the caller is
+ * not already a member of ``ns_fd``. Fails with ``-EBUSY`` while the run's
+ * namespace set is held by another user.
+ */
+#define RUNFD_SHARE_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x02)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 2691cbc5668e..065112119c10 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -35,11 +35,14 @@
 #include <linux/nsfs.h>
 #include <linux/pid.h>
 #include <linux/pid_namespace.h>
+#include <linux/proc_fs.h>
+#include <linux/proc_ns.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/uts_namespace.h>
 #include <net/net_namespace.h>
 #include <linux/idr.h>
+#include <linux/security.h>
 #include <uapi/linux/runfd.h>
 
 #define RUNFD_ALL_FLAGS	RUNFD_AUTOKILL
@@ -178,6 +181,98 @@ static long runfd_get_nsfd(struct run *run, unsigned long nstype)
 	return open_namespace(ns);
 }
 
+static long runfd_share_nsfd(struct run *c, unsigned long arg)
+{
+	struct ns_common *old_time_children = NULL;
+	struct ns_common *old_ns = NULL;
+	struct ns_common *ns;
+	int ret;
+
+	if (arg > INT_MAX)
+		return -EBADF;
+
+	CLASS(fd, f)((int)arg);
+	if (fd_empty(f))
+		return -EBADF;
+	if (!proc_ns_file(fd_file(f)))
+		return -EINVAL;
+
+	ns = get_proc_ns(file_inode(fd_file(f)));
+	switch (ns->ns_type) {
+	case CLONE_NEWCGROUP:
+	case CLONE_NEWIPC:
+	case CLONE_NEWUTS:
+	case CLONE_NEWNET:
+		break;
+	case CLONE_NEWTIME:
+		if (!IS_ENABLED(CONFIG_TIME_NS))
+			return -EOPNOTSUPP;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!ns_capable(c->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+	if (!is_current_namespace(ns) &&
+	    !ns_capable(ns->ops->owner(ns), CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = security_namespace_use(ns);
+	if (ret)
+		return ret;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != RUNFD_NEW ||
+		    refcount_read(&c->ns->count) != 1)
+			return -EBUSY;
+
+		__ns_ref_inc(ns);
+		__ns_ref_active_get(ns);
+
+		switch (ns->ns_type) {
+		case CLONE_NEWCGROUP:
+			old_ns = to_ns_common(c->ns->cgroup_ns);
+			c->ns->cgroup_ns = to_cg_ns(ns);
+			break;
+		case CLONE_NEWIPC:
+			old_ns = to_ns_common(c->ns->ipc_ns);
+			c->ns->ipc_ns = to_ipc_ns(ns);
+			break;
+		case CLONE_NEWUTS:
+			old_ns = to_ns_common(c->ns->uts_ns);
+			c->ns->uts_ns = to_uts_ns(ns);
+			break;
+		case CLONE_NEWNET:
+			old_ns = to_ns_common(c->ns->net_ns);
+			c->ns->net_ns = to_net_ns(ns);
+			break;
+#ifdef CONFIG_TIME_NS
+		case CLONE_NEWTIME:
+			__ns_ref_inc(ns);
+			__ns_ref_active_get(ns);
+			old_ns = to_ns_common(c->ns->time_ns);
+			old_time_children =
+				to_ns_common(c->ns->time_ns_for_children);
+			c->ns->time_ns = to_time_ns(ns);
+			c->ns->time_ns_for_children = to_time_ns(ns);
+			break;
+#endif
+		default:
+			WARN_ON_ONCE(1);
+			break;
+		}
+	}
+
+	__ns_ref_active_put(old_ns);
+	old_ns->ops->put(old_ns);
+	if (old_time_children) {
+		__ns_ref_active_put(old_time_children);
+		old_time_children->ops->put(old_time_children);
+	}
+	return 0;
+}
+
 static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct run *run = file->private_data;
@@ -185,6 +280,8 @@ static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	switch (cmd) {
 	case RUNFD_GET_NSFD:
 		return runfd_get_nsfd(run, arg);
+	case RUNFD_SHARE_NSFD:
+		return runfd_share_nsfd(run, arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
@@ -217,6 +314,28 @@ static const struct file_operations runfd_fops = {
 	.release	= runfd_release,
 };
 
+/**
+ * runfd_get_nsproxy() - Get the namespace set of a run
+ * @file: a run file
+ *
+ * ``RUNFD_SHARE_NSFD`` fails with ``-EBUSY`` until the returned set is
+ * released with put_nsproxy(), so its members stay fixed while it is held.
+ *
+ * Return: the namespace set, or %NULL if @file is not a run file.
+ */
+struct nsproxy *runfd_get_nsproxy(struct file *file)
+{
+	struct run *c;
+
+	if (!runfd_is_file(file))
+		return NULL;
+
+	c = file->private_data;
+	guard(spinlock)(&c->lock);
+	get_nsproxy(c->ns);
+	return c->ns;
+}
+
 bool runfd_is_file(struct file *file)
 {
 	return file->f_op == &runfd_fops;
-- 
2.47.3


