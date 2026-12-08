Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C65B9606C0E6
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRkNOx4+
Received: by kanga.kvack.org (Postfix)
	id CB4EC6B05D8; Tue,  8 Dec 2026 09:46:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3F076B05D9; Tue,  8 Dec 2026 09:46:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2D246B05DA; Tue,  8 Dec 2026 09:46:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F29C66B05D8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:19 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 72477120C5B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:19 +0000 (UTC)
X-FDA: 85521091278.13.B7A07EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id CDB6D100010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:17 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RRkNOx4+;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741177;
	b=C4I32tWFLC25gRgHuuoU4ji0Kegjsw0S7epGdFgm5KM5eTbLWnwDbnfRiKXmBC4sHEctmn
	hpr8piYPouaU3ev5IBxSmMKQGo/8wgdNo7KV0Hp3joQpJDgih00I3WTXAqyTvJWy9xwZIc
	578pawPRbBwphJSAfO+Jsoo7pS24ew0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NuG+aiD5XMmdPuxqeJ5tvdaS/LXwUQ+M3uf4Uj6IyQ0=;
	b=ipIgeoXaVL9nB4rtf/5TaCJ/wUIkdHcxcRrg2Go4e5DbAgl03ynlkGM2rwXVDxHeE/jaKu
	z5CvydbodLoXmzRD8kqd5nH0EQHa5AVrEsltIQl7ADgSYk11KyCb2eQ33Q+r5liVyE2Ub6
	lMASYzv9egbSB72KtOTPiJpYZ2u45R0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RRkNOx4+;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 545FF624A5;
	Tue,  8 Dec 2026 14:46:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5549F1F0092B;
	Tue,  8 Dec 2026 14:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741177;
	bh=NuG+aiD5XMmdPuxqeJ5tvdaS/LXwUQ+M3uf4Uj6IyQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RRkNOx4+ybJd8LwGMpQ9VVR6fTpsmWAAIrgDsGqhh0GwmNPSPaBsrYsxPrRbgaFEY
	 fA4k2MgLYAuwvKtZ+M+iZfO6rTUpA/i+JnwZeZSJsem0qD9skW63V1Kb2vGFfx5lbO
	 gol/funLqw8PNmU7kXdBZRaypWs1EpmkHIg3rnlBAoBxvykECJczPO9po3XfLKjMFb
	 6MvBGD3EjmlXl5XtCpqgfFbNkZD2M/sjAj9KTYXeoYvlAQC8VEMU6EyMnU0rrEDwhw
	 G7lYuAjT+qhYuuolcp6eDoJV1/mJCDVt+7y/mAWvpszDlJbZ7q3Zxhj5i1gsBRKHLu
	 1IOtNs6o5c7iw==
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
Subject: [RFC PATCH v12 17/30] runfd: Add RUNFD_GET_NSFD ioctl
Date: Tue,  8 Dec 2026 16:44:47 +0200
Message-ID: <20261208144501.1176622-18-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xnez6anbx7phnqrz8yoxnd1qam1db9du
X-Rspam-User:
X-Rspamd-Queue-Id: CDB6D100010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741177-896382
X-HE-Meta: U2FsdGVkX18M1C5m49jViYqL1aWTlH8m3dkIOXQSG5ACiFjeaD1rZyThHFmcuq7WLHfcpHNVZ46m6fyXBNZv0iksSrNJGUeszhFLERrd3Hj1dtfeF0SAnKGgfq72uGnCgNEaernVXxz8KtkkOjKiC3rYzEsBx1HmFpJfnP5n3HyGz0+bKM+xyBv+4zXK+0PlFdh0Eb4rf1qAOFxqcYF55K+swwGbSilsVRWGNNoY0yYaJU78kCJQYnDq6oOWRbD5DDDWUtRk63/F51XKUMjjlrSMerVpyRjDkkE+nPakdbngDgAQzkgnfksRsuneN3JA1J/1yGq9jZXdv7KyL78THcfzoCXkovACAujLkmaYreTlm+yreqmFuz+kYiRUOV9eIlcapgo1/MZkRd428htry2XI550KknF3KTI96Z/M0RLnaxrAEaONnlOtLzwb0vf9rq1EW9fwexg/k9HfkG9f15ROhgB/FwGv1EABq186m88a01AtJVEVXqqfoT260i59Cruv8RqGMA7/9y7wL1LvPZ4uUuCp9x8IDIvRjYqvuQdAFAuCNFRutf0QEQ7RcrRaCbJ4QXfCapvxg9qjr7EW3p2t6aK3J3TZntNBcGoeRAvGIG9Byymsjm8Qg/Ll6Dsd7bjpqXnasEX+4qc9OQuum+sUzzn8HnSOlUvtmS68Uj4KEMiP7YNftwQuMJEbp8QV6c1RQZP+bF9kDtSrkSlPCboGzE7IXxrLik53q44j0qYkM6aMQDtXx7P26ws5UX3frF9EcZQQfPDtQ85ACjjo7ZXfoj2vcIRXoFamskY8bcxMqsqoeUs3wpCSQGmDRF8L3zWTTCuctjHRfUV8bMuwM6VYs0F6UEz00nQcRtTMCwThYQ2Q2mQquWjdFsL2dBj7xQ9BTMgm/bwWH88+Ot0yxO4MGn3Dwz+s9Y5jeWPmYHu1cm2Cjf5qu14dUoxgDLip0Pc0vMza9KnpHm9sgB9
 4IcGCWh8
 oU1Q1oe40e0JJV8Why+vnWQbsFjVnLHfqhF2QYnSRaxks2w8hxMhZxlyOq42IwLMsFsI4tuyzrVzFQ9UhLUDuZ7JzquigPUgYoqe75Sc86x63LQbcyHYOloRRon9rcLeVCh+WX+dN17eCt7x53D3kJWXL/0ZWLJGQenlDXYqqb2TFpx6zmLuI1AA/GTav17aAq2Bfr7xr7Bydv0cyL0E1zoJxO/XkiWGGI1VJ6CxW6m/p79l3Aq71/CsZAg2gIuNPPQj8k8KxphG1weGq6yoYghQFWoGDEBVqQxO4bMXmdQCipxGGqdo/pWvNQ/TvXTivLDhiakZksuJtiu2W+/WEQ0t1npCAZE6FWcjIqgTyhRMKNtLwfizdbsv5dhVNlK8T+AoLBFWBd308qxUWA70Cv3FoChMXuS+CE/6YtlvANIw6pN2RAhQcaMRsauBK4EcJ3/JKiAsOLMNCPMMLC2UnVzIoCZsamQPIhg7N1kCHP3sKAU1KRR5CpgQXTyfGwG0Z8XGSsXCW+xAfIOpe8KkNodDDj1Pgu8VuTd6l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Standalone namespace operations such as NS_SET_IDMAP and
move_mount(..., MOVE_MOUNT_T_MNTNS) operate on nsfs file descriptors,
requiring a way to obtain member namespace fds from a run file
descriptor before any process has entered it.

Add the RUNFD_GET_NSFD ioctl to open an O_CLOEXEC nsfs file
descriptor for a requested member namespace when the caller holds
CAP_SYS_ADMIN in the run's user namespace, additionally requiring
an ancestor active PID namespace and a running init process for
CLONE_NEWPID.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/internal.h              |  1 -
 include/linux/nsfs.h       |  1 +
 include/uapi/linux/runfd.h | 20 +++++++++
 kernel/runfd.c             | 85 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 106 insertions(+), 1 deletion(-)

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
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index ada0cb6ad72a..4e14dac67e79 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -7,6 +7,8 @@
 #ifndef _UAPI_LINUX_RUNFD_H
 #define _UAPI_LINUX_RUNFD_H
 
+#include <linux/ioctl.h>
+
 /**
  * enum runfd_flags - Flags for runfd()
  * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final run file release.
@@ -19,4 +21,22 @@ enum runfd_flags {
 	RUNFD_AUTOKILL	= 0x00000001,
 };
 
+#define RUNFD_IOCTL_MAGIC	0xB9
+
+/**
+ * DOC: RUNFD_GET_NSFD
+ *
+ * ``ioctl(run_fd, RUNFD_GET_NSFD, nstype)`` opens an ``nsfs`` file
+ * descriptor (with ``O_CLOEXEC``) for the member namespace identified by
+ * ``nstype`` (one of ``CLONE_NEWNS``, ``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWUTS``, ``CLONE_NEWIPC``, ``CLONE_NEWUSER``, ``CLONE_NEWPID``,
+ * ``CLONE_NEWNET``, or ``CLONE_NEWTIME``).
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace. Opening a foreign
+ * namespace is subject to the namespace use policy.
+ * Opening ``CLONE_NEWPID`` additionally requires running in an ancestor
+ * active PID namespace and that run init is running.
+ */
+#define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index fae612eab7c0..36e127fe1a65 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -26,6 +26,8 @@
 #include <linux/slab.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
 #include <linux/mnt_namespace.h>
 #include <linux/nsproxy.h>
 #include <linux/ns_common.h>
@@ -34,6 +36,8 @@
 #include <linux/pid_namespace.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
+#include <linux/uts_namespace.h>
+#include <net/net_namespace.h>
 #include <linux/idr.h>
 #include <uapi/linux/runfd.h>
 
@@ -110,6 +114,85 @@ static __poll_t runfd_poll(struct file *file, poll_table *wait)
 	return mask;
 }
 
+static long runfd_get_nsfd(struct run *run, unsigned long nstype)
+{
+	struct ns_common *ns = NULL;
+	int ret;
+
+	if (nstype > UINT_MAX)
+		return -EINVAL;
+	if (!ns_capable(run->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (nstype == CLONE_NEWPID) {
+		if (!pidns_is_ancestor(run->ns->pid_ns_for_children,
+				       task_active_pid_ns(current)))
+			return -EXDEV;
+		if (READ_ONCE(run->state) != RUNFD_RUNNING)
+			return -ESRCH;
+	}
+
+	scoped_guard(spinlock, &run->lock) {
+		switch (nstype) {
+		case CLONE_NEWNS:
+			ns = from_mnt_ns(run->ns->mnt_ns);
+			break;
+		case CLONE_NEWCGROUP:
+			ns = to_ns_common(run->ns->cgroup_ns);
+			break;
+		case CLONE_NEWUTS:
+			ns = to_ns_common(run->ns->uts_ns);
+			break;
+		case CLONE_NEWIPC:
+			ns = to_ns_common(run->ns->ipc_ns);
+			break;
+		case CLONE_NEWUSER:
+			ns = to_ns_common(run->user_ns);
+			break;
+		case CLONE_NEWPID:
+			ns = to_ns_common(run->ns->pid_ns_for_children);
+			break;
+		case CLONE_NEWNET:
+			ns = to_ns_common(run->ns->net_ns);
+			break;
+		case CLONE_NEWTIME:
+#ifdef CONFIG_TIME_NS
+			ns = to_ns_common(run->ns->time_ns);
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
+	if (!is_current_namespace(ns)) {
+		ret = security_namespace_use(ns);
+		if (ret) {
+			ns->ops->put(ns);
+			return ret;
+		}
+	}
+
+	return open_namespace(ns);
+}
+
+static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct run *run = file->private_data;
+
+	switch (cmd) {
+	case RUNFD_GET_NSFD:
+		return runfd_get_nsfd(run, arg);
+	default:
+		return -ENOIOCTLCMD;
+	}
+}
+
 static int runfd_release(struct inode *inode, struct file *file)
 {
 	struct run *run = file->private_data;
@@ -132,6 +215,8 @@ static int runfd_release(struct inode *inode, struct file *file)
 
 static const struct file_operations runfd_fops = {
 	.poll		= runfd_poll,
+	.unlocked_ioctl	= runfd_ioctl,
+	.compat_ioctl	= runfd_ioctl,
 	.release	= runfd_release,
 };
 
-- 
2.47.3


