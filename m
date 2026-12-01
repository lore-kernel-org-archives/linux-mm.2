Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D19C6606A6AC
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS7c9ksr
Received: by kanga.kvack.org (Postfix)
	id A234C6B05CF; Mon, 30 Nov 2026 22:11:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ACC96B05D1; Mon, 30 Nov 2026 22:11:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84DB96B05D2; Mon, 30 Nov 2026 22:11:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F1566B05CF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:38 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3F0A8160D3A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:37 +0000 (UTC)
X-FDA: 85493939034.02.A502A2D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8E5FE100008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:35 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gS7c9ksr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094695;
	b=rS2fTZ6tnPmyCSGVC0NSdS//y0UL1ZBHIwPlOdEarH+ILUw2UE4VJEGktWbb/sjWmuCAN2
	28wQ4p5FDhIXWlZGcAKy4W7382O5Dl7JTsSrw8dkfO/qmrXSrSoDbuk01XqtJLow9e/rHi
	I0odrJULU5xdoXiczAuSCO6tR5yyGwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2NGj7+1bXO2eVw1tXQSlHBIKQL5CKO1CyLwW3LPplGs=;
	b=qvKAD+wG78ScSf5Ix2PR9KC5w7HAPdQwzJSTsT0m28MSttsPeGkm0fCEe5l9z8kmc8+49g
	c4x/Qobtm7TABs+zksu0IHZA0JwInC6J8HOIy82NcIL77gzTlo/twBSaon7pBsTe75s1Iq
	ko41YzWrClPhyWGcH7Hu+dMLzhzJOOI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gS7c9ksr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 2F822618DC;
	Tue,  1 Dec 2026 03:11:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDCD21F00899;
	Tue,  1 Dec 2026 03:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094694;
	bh=2NGj7+1bXO2eVw1tXQSlHBIKQL5CKO1CyLwW3LPplGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gS7c9ksrEkPJhvabfDvBDb5gE7808v4Q+l65nvo2K8XlhT9eCvy8UesNryBtEWJMw
	 fVivqNS5daWqAM77NUKOoXF1OeI1Mka59irAIvbHddSOPq8GKWCGVRNVj4iXArEFgh
	 bRCPKrDn4TCKU19DQ9W8PHvYIoelC4lh7NCn8uZ5ncjUQHJiu6xsjQPL9ZgPyRWg2j
	 cXFsKBKi4+7mzS5b7OhqAomhGwX3dfLta3ldWYI0hYalGvpbg9fouvmn6WhJY5dNIN
	 XDN6b5QiBn+v+iG+C7m6AYcbgU6v4SAF+tYp4bpv+KMZDTQCLxdpbR96eKRwDn5tL+
	 BMrff8MNfBUHQ==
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
Subject: [RFC PATCH v9 16/29] nsexec: Add NSEXEC_SHARE_NSFD ioctl
Date: Tue,  1 Dec 2026 05:09:48 +0200
Message-ID: <20261201031002.593830-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 74e9yjhi61iaacq31q464qmhoopffmrq
X-Rspamd-Queue-Id: 8E5FE100008
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094695-788545
X-HE-Meta: U2FsdGVkX1/04/YJo5tNpqsJu3G6F0zXM6VJ/g0eploFaPQ30CgRe/CMa2OPgyh+ks+OQu9q38/QhfteYmQNvTWIIBjFuP+zpIvUYybVNMWq/JhTK1Aa760dJjlNs0ZLsNXMqXYtA7hGaKQk6dWAz2pJ90aSH7hQpkTyhKEVM3THA51q/+RhEcD4w69RXi0kDdRv/zOVwRSE8jo0RCZ6VFOv+Jn9TQKJqTNZzxiJ4Yvouwxz+4NU/6VTqWz2pG6d6/l9jq7ArViWMkdZ7c3qWtla9ZcFKhnnY66MCsYsLFS3Sxn+ZtTNby90POs1htEtrXza2DW6RMVcy5lXLxDmoXsjimT7lfg78dKy1oH3QL2G4oZqL72mSBgUpOIR3vbXqb19kf1E6aMGUJ/4Uf2KWv0WnGursaPvMUikSshEbZkdTNz9lgqmy4Hcq7bWc5VZfFaj7PVn84kzeWyKhGP5i8MCJTYswYGuQ3P3Xyl+14MLPCRTXBRz3AwMv+N219+vPiYyrTw0ETpZitonxKquS0MVcTjgv/ZYNqGhN4s2Pd3hZgxnUil71GHPkBrPsG0nKgp1eZhZEfMn+ypwiBbUne1mvUPPtEAcQJVHFNjSPpnmrVlB2xXCNBVrhMvNGYNEZWSrAnDk+v9BdFq1KWlGdcdss1abJhwaV44ugh9xIFULk1iOIdxbqk5SRVAM9Xz67Tjs5oSoCQccOdsT/X+zRffFwjP223427uinxeDqdrWZsnSuDWDHo6xzlQFHwxi132ghLsbvzKhkadjLEbR7hj3CflnfEJ/qcflfi3bNDd5TXLbqBDxcRAsmiH6e8oU1WPTehwOEEfqeXTQbGNzJMpifDoqbSElQ4ywsYhlhErLHmj2a51UQ0nMP/KOir0ac57wEME6xeD8Rw59hBgr4rCKyw4GSKSdrGyU2cqExLlSdoYEgiSLY3uvKWVy/bNrZGUXEBN0/hICdfkP3j9C
 HolYvhZd
 nG3QCnYWDUZsoeOHPLpG/QLY7jVphmbJgmduXb0ylSJs0dCXS/mbtOifqX4FiPOs6fShL8L6jGMlCce/N2gQgUAywleAf2bjR3qrMYMB57pGTlhHk2mY16S4LX/sjMJIv3f2TveicBJbOI7sdGp9SuILIhlKdtpZ7tRo6M/v5zzGZVuz0Rb5BGRSi3VhCTbrut2vQAzNKlBvvIskdT5wD1lmc15CNUYCNSg5hdpY0EZc9HnrX044WKh8ArGJHRvj3EU6VoujjuTM5/x37Go2HBDRePChaDOEXAAb58YnrA2ktNuCMScxF6k8pRWEi9Z6/MDUb0Vrbu/gbkAFX/hVOIk3v4z37kB7j0/43hEyOCQxhsXEtViQx5b3S2PfESHrgZ3eYYNhLo/XBpSBmN4kxcQWfamREMBEn5kiIo7b5i17lJJpHAczxSG9dHIrctBTkARUoapplYx3q72l/cHiNElcWvrkYeLYoZuRkX56NRVeQUip2nlz2SVdPz4UbvFK1ii3485pzhl6e/1PCuZI/kD34y8W2a6GEMjVloBfDRwBYXV8+wBuNzjB0XvOkOqo88M/o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nsexec_open() isolates every namespace by default rather than relying
on unshare() deny-listing, which prevents workloads such as
host-networked sandboxes or sidecars sharing a network or IPC namespace
from opting into specific existing namespaces.

Add the build-phase NSEXEC_SHARE_NSFD ioctl to replace the nsexec's
cgroup, IPC, UTS, network, or time namespace with a supplied nsfs file
descriptor in-place under nsexec->lock while the nsexec is still in
NSEXEC_INIT, rejecting calls with -EBUSY once CLONE_INTO_NSEXEC
begins. Require CAP_SYS_ADMIN in the nsexec's user namespace, and
require CAP_SYS_ADMIN in the target namespace's owning user namespace
when the caller is not already a member of that namespace.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/uapi/linux/nsexec.h | 14 ++++++
 kernel/nsexec.c             | 90 +++++++++++++++++++++++++++++++++++++
 2 files changed, 104 insertions(+)

diff --git a/include/uapi/linux/nsexec.h b/include/uapi/linux/nsexec.h
index af8e287c229d..7b2d1280d329 100644
--- a/include/uapi/linux/nsexec.h
+++ b/include/uapi/linux/nsexec.h
@@ -38,4 +38,18 @@ enum nsexec_flags {
  */
 #define NSEXEC_GET_NSFD	_IO(NSEXEC_IOCTL_MAGIC, 0x01)
 
+/**
+ * DOC: NSEXEC_SHARE_NSFD
+ *
+ * ``ioctl(nsexec_fd, NSEXEC_SHARE_NSFD, ns_fd)`` replaces the corresponding
+ * member namespace of ``nsexec_fd`` with ``ns_fd`` (``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWIPC``, ``CLONE_NEWUTS``, ``CLONE_NEWNET``, or ``CLONE_NEWTIME``)
+ * while ``nsexec_fd`` is in ``NSEXEC_INIT``.
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the nsexec's user namespace, plus
+ * ``CAP_SYS_ADMIN`` in ``ns_fd``'s owning user namespace when the caller is
+ * not already a member of ``ns_fd``.
+ */
+#define NSEXEC_SHARE_NSFD	_IO(NSEXEC_IOCTL_MAGIC, 0x02)
+
 #endif /* _UAPI_LINUX_NSEXEC_H */
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 383fcc7112d4..8c3726b05d55 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -32,6 +32,8 @@
 #include <linux/nsfs.h>
 #include <linux/pid.h>
 #include <linux/pid_namespace.h>
+#include <linux/proc_fs.h>
+#include <linux/proc_ns.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/uts_namespace.h>
@@ -126,6 +128,92 @@ static long nsexec_get_nsfd(struct nsexec *nsexec, unsigned long nstype)
 	return open_namespace(ns);
 }
 
+static long nsexec_share_nsfd(struct nsexec *c, unsigned long arg)
+{
+	struct ns_common *old_time_children = NULL;
+	struct ns_common *old_ns = NULL;
+	struct ns_common *ns;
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
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != NSEXEC_INIT)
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
 static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct nsexec *nsexec = file->private_data;
@@ -133,6 +221,8 @@ static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	switch (cmd) {
 	case NSEXEC_GET_NSFD:
 		return nsexec_get_nsfd(nsexec, arg);
+	case NSEXEC_SHARE_NSFD:
+		return nsexec_share_nsfd(nsexec, arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
-- 
2.47.3


