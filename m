Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29076606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/yYDf66
Received: by kanga.kvack.org (Postfix)
	id 42D9D6B05CF; Fri,  4 Dec 2026 22:27:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 405A26B05D0; Fri,  4 Dec 2026 22:27:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CE0A6B05D1; Fri,  4 Dec 2026 22:27:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F2D326B05CF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:50 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6D732405B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:50 +0000 (UTC)
X-FDA: 85508495100.02.200B1AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id C66F2120005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:48 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="l/yYDf66";
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441269;
	b=Q5umeZjB1CUCk7b5ErYpe8USfNueCS05HFazXRebjFtnS/22ddplB49+lrYk1Yn9PRzA4E
	5PGYkt2hUBciOBFdjj9w0kV/i4M7pUnN5UyO+Lo5VGv40+wfYkcbEo+v0uxwRZx4XVXs6y
	INf8EsBWoZS4iGk8Vol5lxXMgK2SagE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LtnWgl7FULDX9UCyBEVJwxEj2GEV+10YBU9O8xnkliQ=;
	b=FFXwTk/5HZ45QOou1NxHyS+QKoQcEmkTNHfbzbj4lk7SG5+r3rmHnRmO2YJK7XTyjtR5Q9
	n0jQ3HA+f7e+K6/ZT1sDb+G1dXFHJMGgTtiqhmU2JSLWSFKQHiG8CEuHBiYc98MiDaITc+
	dxxvXyI6wgo1hhh9bLYmwShmPulUB+o=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="l/yYDf66";
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 239214529A;
	Sat,  5 Dec 2026 03:27:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 549371F0092B;
	Sat,  5 Dec 2026 03:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441268;
	bh=LtnWgl7FULDX9UCyBEVJwxEj2GEV+10YBU9O8xnkliQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l/yYDf66bFm4UWFEIQFjXJfywQynAJSffNcnKdiTqzKYxsww7ZkMD+Ef1cR9Y9A68
	 sEKlAIWwjRgZVg2anPtkzWOW7IPrQmtIkdhMZFehQMzGeEHpFLe0onYsS+Zp1f3ImA
	 70sQzgwYAu27lk2pkicdO48fb+H2YcEvEqIsZBlAPeU7iUfCCLgsAoMB2wKBj602nq
	 Mpw3UR8UfUYr7j22qQ9Ll7m5/CXFdPqoytjqOQ7Wv6AHfjiOtz/Hpws8T7Rwuh8Lca
	 TKG2/hTarKfGBH+rq9chvdgE3GpIbW/D06ofE9EbeEIjfskJwWtcusNNRbYwgTBv6V
	 3xxIpZRooDHIg==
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
Subject: [RFC PATCH v10 15/28] runfd: Add RUNFD_SHARE_NSFD ioctl
Date: Sat,  5 Dec 2026 05:26:20 +0200
Message-ID: <20261205032633.1702772-16-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C66F2120005
X-Stat-Signature: 95f1h5e3sipihh38axhixeho7jez6o1m
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441268-542178
X-HE-Meta: U2FsdGVkX1+CjVefmIFFqw0fw/4250VM1KEI49x0M566UxrqhSTaUeu9Dj4bFGlTKokEZJFjL2dyVhgFF9nPfP2jnkaQovYuBzwu3JSb60o7b2fbLrkgdfVJ3Bj6U28v7fKsk0H1mMFVZEssPoDRPRKgVNPvXqvJsRibAKpEktU+141S1YTDtC9x6QNgJXW7iHKJ9bAoTYvaINpu3p5hjMex+c7Qt0VnDDAZXSN5lizbnzI5TNQgb07HiHEzdsPD+cu0sr/p/SqBUrHw81OJQbJ4l7knHuAiLmFnbGnox3o4windSVm0uPTEpALuhVDygHLlCnEO2oxnc9wIZl6PDsEz7MS1EHwOvgMWL8Ls+oXSXpLxXH2ZEy3meC2KFCexSBoK5OL+5WfaJadNUYzrwCWDA1qH9+96eWW+Rl0V+TGY0LQT4q+Jx+hu8qDvAdRIX16EBaAEKvFm9rjqsjh5IhdisREMArCDwXbcTQm5+bq7b75AihghuV8SeiISfovyMbbDxRI1xAjSbJHgRqwTMPOkWYzFt8U/36b0UDCMD83McJ8D+MJXSLohtRSoX0uMNiPCl87alNS3pH9UQcbqSQblkK/Iy/8uxeuJ9GissdI2qlh1+IeMFRdInjSrLBGSn0hzzga/HlQNGWV/sTHfiqz3lvS0M2vEooAT5GrfUCdpuFh3pJrezR/JF9BKoLZ8WUhKcKvB/SDjaLKmyysjjj0N/R+q7f7oVQu+SLrzKAQKw4O6+ZDu9ifrWoMCKcNT/DWWsCKJDCV5008HrWYxMjvpq2zhDaJDUCd4BoK+Gv0CB/Ic6xrvWWMDTekL0lB6txDZCViH8SIH7RLspNk+akzieMF7Kp/22Jhi5klwl30WPPHwOcOO8Yi308d/0g7vKZGG4Gy9tlWbBjnGH5c8YelhvFjblwm8YenjUTLOtes1v8a/smB62DDcHf/e3jwbeMTSU4yCh2CPCirmmJX
 pDNQvXFA
 UusnBA1zdF55j2KzEOPUBchZDe5x75OfBzDJQsZuN9ULaSimadR9Q1a8wKvWJpnhbGsFhLfIkLGdFVdV/M2q5ja9XOi7ZWmOUXVbROzH1lDfAueO2W0npNM5umHi24paoO12AxAFBvv2SExf7SSjtxYsyQdoc7eXc64AITNjBX/M5eI2PfBqc+pAuNNkIJXX7vukt2Ah9/1XD0fi5EVxMDPRh/KMit8BRWRJHu7yYAvDLIVVyngV7a9GGZAgYrzebpVzIFe34+ou0XkmVQMhQsc6RN+StDScss8MAxIOmsfp3T6VlL3laC+dVZSx+Sisp/u996wKSFCgCYpveppwoL7wE38LfmMsreGfTH2LF+9jWDhll1o0jYtZLJCEfCnP+cLDFLV2tbORmocEIPk3Fe4pLnsQqhwIdVFspRAeRu01I9UngOUoJNa34zl6kJVVC4mYC1x77Htn+hzUeR19fnzJwV1naiS2ZtAlkoDKggKD5tMlDmPHAuJUt/gg5nQcy8SB7eIoYD/p00fCiZnXUFDSC4REqHmLR68HVx7wfGITYTI/35VJurIOChZthFIEHF+w+JM+EGYpu46k=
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
RUNFD_INIT, rejecting calls with -EBUSY once CLONE_INTO_RUN
begins. Require CAP_SYS_ADMIN in the run's user namespace, and
require CAP_SYS_ADMIN in the target namespace's owning user namespace
when the caller is not already a member of that namespace.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/uapi/linux/runfd.h | 14 ++++++
 kernel/runfd.c             | 90 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 104 insertions(+)

diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index 7c4ecc5e4f1c..a97715a63617 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -38,4 +38,18 @@ enum runfd_flags {
  */
 #define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
 
+/**
+ * DOC: RUNFD_SHARE_NSFD
+ *
+ * ``ioctl(run_fd, RUNFD_SHARE_NSFD, ns_fd)`` replaces the corresponding
+ * member namespace of ``run_fd`` with ``ns_fd`` (``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWIPC``, ``CLONE_NEWUTS``, ``CLONE_NEWNET``, or ``CLONE_NEWTIME``)
+ * while ``run_fd`` is in ``RUNFD_INIT``.
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace, plus
+ * ``CAP_SYS_ADMIN`` in ``ns_fd``'s owning user namespace when the caller is
+ * not already a member of ``ns_fd``.
+ */
+#define RUNFD_SHARE_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x02)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index b0dd7666f5d7..45e5709dbc0e 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -33,6 +33,8 @@
 #include <linux/nsfs.h>
 #include <linux/pid.h>
 #include <linux/pid_namespace.h>
+#include <linux/proc_fs.h>
+#include <linux/proc_ns.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/uts_namespace.h>
@@ -127,6 +129,92 @@ static long runfd_get_nsfd(struct run *run, unsigned long nstype)
 	return open_namespace(ns);
 }
 
+static long runfd_share_nsfd(struct run *c, unsigned long arg)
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
+		if (c->state != RUNFD_INIT)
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
@@ -134,6 +222,8 @@ static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	switch (cmd) {
 	case RUNFD_GET_NSFD:
 		return runfd_get_nsfd(run, arg);
+	case RUNFD_SHARE_NSFD:
+		return runfd_share_nsfd(run, arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
-- 
2.47.3


