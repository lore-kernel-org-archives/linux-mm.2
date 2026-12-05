Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFA7D606A68B
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WShve7JH
Received: by kanga.kvack.org (Postfix)
	id A96006B05CE; Fri,  4 Dec 2026 22:27:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A489B6B05CF; Fri,  4 Dec 2026 22:27:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C0526B05D0; Fri,  4 Dec 2026 22:27:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 565A16B05CE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C2136A0282
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:46 +0000 (UTC)
X-FDA: 85508494932.02.B3D2059
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 12C6220002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:44 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WShve7JH;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441265;
	b=M+t6e5QITIhjfeL09shGxo0xDt1HW1r962tIae2ZcPmskd91bIHDF4IiTssyUaVc+iFz/+
	fo0j8jnjpyCS28/IIcAMCXD+MKTgRaSVes8gTxdFFOMkQgu4Mar424czaQAii0sZMYj4nb
	GENWPlBxxLkkl9Hc64KoFjh4YDxH+BE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VWt39zEwKeJxYiKGWW/HTDRbJweYW8nnOi04VcBydo4=;
	b=rACuhCeKuK7HbtFs0HuHxmL03N5y+pBUZAG/ejaNaXrh8X4ktB+inH913+fodbBRz4Co8D
	md9cgCHdcVgw5fQpVhftiZyvw7iFIon3VGVbS2LjqOm+H29UOF2lmHtaE/i5tz6x3FSRRP
	e/BDIAZKdXeaDORW6s38UwwKgeeQ19I=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WShve7JH;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5200A437E2;
	Sat,  5 Dec 2026 03:27:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F34A1F00A13;
	Sat,  5 Dec 2026 03:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441264;
	bh=VWt39zEwKeJxYiKGWW/HTDRbJweYW8nnOi04VcBydo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WShve7JH34rOeM7ETl32ykkqt/2BV51ta6zWV9OOQUB44f0s/A8ccmB7qdaomdaQg
	 3vuHJy5C31lDORvWiCdX/tee/CnfQMlvukn0GtcInuNTuWCcy6pwFNP9Zlb/YKWicB
	 xz9PSpLAI9xwRqTM2SMt8pXDL55qm6NzBno7bCN3T0TZr7Tx3PKu8YrpRNvu/i7744
	 L7V0D7UubM/kcO1lCoGBBHmw42n6vSTQ7EPS1xFOzBlCMD21S+by4BNvP+8vJ3Pd7T
	 SyVofXzq2BgkJjB0cpl76iGmPYlooN4W60QwrQqFayFgraoc5ZC7xPQPoBVLb2PNy1
	 /U711/Vcr4RWg==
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
Subject: [RFC PATCH v10 14/28] runfd: Add RUNFD_GET_NSFD ioctl
Date: Sat,  5 Dec 2026 05:26:19 +0200
Message-ID: <20261205032633.1702772-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4ymqr873y8s4jw7ab99gkr79cptfqk67
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 12C6220002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796441264-705072
X-HE-Meta: U2FsdGVkX1/uVK3tFLOiSeTBKwpUxtyp0ua3AHe5/rEf/+L4X8us+MXrfWw3ME65l735Cm3bc/dnwtwNdN+460fQ4zDBJ7cDvbSUZcmpCawltW4byPAWmqx3UIZbjy1hAJoGnBMsP21EFdxz07CUxM/EH5ABddyDhEbNPuHrF+nPJ8o+6oycMBdlpxFW7LGvgLyvJXLvpVN4WUYpyRNncmC9+0VJIofan9OJoFbowwapuYK0VE9gYnnxU/egBjVWmnm86t5Pncf0CTSHhCh6Y27hd2OFDUnlCZZXh6ttNxhIX+tbpSWmFIQ3jcR2Z/CoD+L6jbi2vTS8/UJ8PjI7O3DcboXRFXO1N132D4/bG2he/g2WpwwnsK/sfC9Xcwx0WIpMhpxk32d5KYIDDeqBQSvmaNNMkdXUBthy7jJ/A+HGnwUJLdc5o9Xg2RuP6wMTg+/Ko2DxRf/5/0HOW0nqIHo1akhjMZAmPm8v8bKd5XJWChsFmKToyGUHRC4Z5pff3AwEjzRizjy43Y4Hs2FPRa7IblIA49mtkK981QwYQgyrZfax0gY3BseA0mFmUo+ul87AEmWcnkXFmab9j4qz8pu2M+Mc338iczRDMXxjXjW2Ex6PpG1k9nActStxkErh1lPvJR9G0Y0PzZuGoCePcJV/hlE8GE3WCtll++oHpvbQQ63XAYFFzA224Iawbf7j3ckTWRgu9VMCGGBTofMXmgtHPw6Q3P1cUROJjDDJ94QoF5un2zdhQc7QAhIiy938sULpJUyW6Re75PM+v5b6h1byFa4M6EsYc7QZT5nVPn1f0B0e30NteQG0ifdpLQ624zy+BwPTjG9mmlFP1BCJTD4i78NedBWk2aTNzx6iGajcpJdyzy9VZUmbZvoLnJO8GfHrHqKWbAcZzbCjQxDAdoG8nqSapZeQfUrJQoyk9eKZ2449NrSG4YFYG+7TKBFdtCswqeoYvov3A0Ww7yD
 R/xY/sZu
 FE9wRTovxz7U7ozMRnqssoSboWvvJDCNlJsYuzfjvCg0E0JcJ+bPr71YDuhXx+eU7eI8uA3PBiHW44yFrBGOsK+Qt/i4ric9qLDFlhV/sugPA5+ad/w+ega/HP3Uews1/7rAasM9DhakpIBdMDo6I9L2n7EBbA+flcg97+nRmU8mczrOURPxZro5CvZgDsdJOqJ66uSngaIdLQ3v2d8VZpQXcXpNGSyqeMfZZIoSsdTDSaf68MAlXMQm6Qzu7YYmbb/v5JcOd49fvNUXT+Y5PTfl3hi7bhCihBChV42+rN5+Q1Wm71QsvAxYKZ7b4DtQtdIvTHO99o2L7o8w94fXX2N3rAnCwLYF3KasfafhhyZD1fn72MBeRyRuqchBb1W9KsFqz5CrXskqD5EgpS5bXZ30HNwXpBPvDGsqEon/IqTijBsMzrBH6kQBXYoGQZblXN9v6drhKNbT1GowTov9r1X4QNlANBUjLccejdkeONj/k5/0xTxjkpKvgU8CfzluZFyuWK9thIxTAXACPFLwi8RSdg2jV0yVrDsJJ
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
 include/uapi/linux/runfd.h | 19 ++++++++++
 kernel/runfd.c             | 76 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 96 insertions(+), 1 deletion(-)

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
index f46a757b1159..7c4ecc5e4f1c 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -7,6 +7,8 @@
 #ifndef _UAPI_LINUX_RUNFD_H
 #define _UAPI_LINUX_RUNFD_H
 
+#include <linux/ioctl.h>
+
 /**
  * enum runfd_flags - Flags for runfd()
  * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final fd release.
@@ -19,4 +21,21 @@ enum runfd_flags {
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
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace.
+ * Opening ``CLONE_NEWPID`` additionally requires running in an ancestor
+ * active PID namespace and that run init is running.
+ */
+#define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 6b250796c24e..b0dd7666f5d7 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -25,6 +25,8 @@
 #include <linux/slab.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
 #include <linux/mnt_namespace.h>
 #include <linux/nsproxy.h>
 #include <linux/ns_common.h>
@@ -33,6 +35,8 @@
 #include <linux/pid_namespace.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
+#include <linux/uts_namespace.h>
+#include <net/net_namespace.h>
 #include <linux/idr.h>
 #include <uapi/linux/runfd.h>
 
@@ -65,6 +69,76 @@ static __poll_t runfd_poll(struct file *file, poll_table *wait)
 	return mask;
 }
 
+static long runfd_get_nsfd(struct run *run, unsigned long nstype)
+{
+	struct ns_common *ns = NULL;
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
@@ -87,6 +161,8 @@ static int runfd_release(struct inode *inode, struct file *file)
 
 static const struct file_operations runfd_fops = {
 	.poll		= runfd_poll,
+	.unlocked_ioctl	= runfd_ioctl,
+	.compat_ioctl	= runfd_ioctl,
 	.release	= runfd_release,
 };
 
-- 
2.47.3


