Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63F3F60A2634
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzyt6kEM
Received: by kanga.kvack.org (Postfix)
	id 365596B05D0; Tue,  8 Dec 2026 09:45:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 315BB6B05D1; Tue,  8 Dec 2026 09:45:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DFAC6B05D2; Tue,  8 Dec 2026 09:45:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DE9A06B05D0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8DD14C0C5E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:56 +0000 (UTC)
X-FDA: 85521090312.27.967506F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id EB8692001A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:54 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lzyt6kEM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741155;
	b=CVbdI7GEfl5TvZ+2r8lihtU/vRYb9A411JJrbyo5bi7V3Zs5Jf3NPqB4MC73RliAj8vtG+
	mGc9zlBOvzvEhm+GMwSVfPmZGEXgGOW+NavPRN9Xb0r+KhxML8vUxS39s+UhTz9PfhogwQ
	WySn0lRhbvbDDStyx7AA9DgVmhCmH08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EQI5DJDVoM8q7VIzjz0Lf2Km73pYlePVofotCKu786Y=;
	b=RKjWF9trOtf8xuRCRI1ewDpghtb1Vn5eNXuqOm8A03rnR4n0jfGhO7dlJndHmL/wITShEE
	CdpMdwiA8AbYlbnLPC4yZ1PCGMyoYmj4BLGUR5xonvv7cmaUJ8aMME9mYGfd8QpmAEcYxy
	6niexExUpvHhW0zgPfyD74A5C874XnM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lzyt6kEM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 2F7976260E;
	Tue,  8 Dec 2026 14:45:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2FC3A1F00A11;
	Tue,  8 Dec 2026 14:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741153;
	bh=EQI5DJDVoM8q7VIzjz0Lf2Km73pYlePVofotCKu786Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lzyt6kEMzlMlubQQpRE0dNSGG0U2XbVv1pR0e6ZyokKa6LHt1+ofC6CpsoJD/kZGV
	 uYODnBPGeJfLcP9JBRLGxXMpGrAAdrbVo0V6TOyPWzLkvIi6iAaow6iDhCzzkWbPVn
	 p+/CiZ9q4xEVQ/qAn1Ihb0HDn9DkYPvNI3YW3L66AsWpDDd9JW1ee+QvNy6QNcw9KZ
	 w6jZzbKVapKf0KUHVGNyZ1n+XT+TX1039A/8OeEGYDrkbWiR/hy8zJmxLJ5vOUdJld
	 pdgrve4ZocmO/JtrtHNk5kfSdri84NxKDBG2V3lX134dfu+iCCuAWkVBjBSjqyuY54
	 1gS7EzOpiywcg==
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
Subject: [RFC PATCH v12 11/30] security: Add namespace_use hook
Date: Tue,  8 Dec 2026 16:44:41 +0200
Message-ID: <20261208144501.1176622-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: EB8692001A
X-Stat-Signature: 7fay7pp5yeujcq71y7crhryajugzieen
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796741154-429080
X-HE-Meta: U2FsdGVkX19u0NSLyHju/heK8aK+UjC3mtXSAB8dIQ04+28mpGz6tCAOVytrKdlLS16P3ZxBezjjiil5BXE0BXPHoQIIm0Tuk0MWqknN8m6wE9EouoYbGlzFdIRLGvGGWf8WZXmdvMAwj83hLD9FcOtXj0XwETy3NE0cIaO4RIP8i5X05NQltWbnka3aEXpYdRXvcFrP3eXN+AbZIMRAiF/f1jkwVRBCP+VBXw6WMysZ5rRSjAufm/sS68KKsmHUEa/ZRhM/0XFWKt63hIgDGCVNGjpWiffgr/EHhfzoqS1tSdqJ7fYjfxCZ7wo2ZhZSJAIcBFxsVZG9H9RmBJYEvfiXAKZOdgCbXGSPphdDEQ/MEFYpFAWUn5HeVodAqyU7/9XuFx5flh5JAHucv2noU3zX6ut1Ig7MGP05J6wUuAua3Qah/0pG9LuS5OEYURO5q17qTE6T2RLzd0FwaTIoEc3V4itnIMoK3j2pMhn6Us00gYDZLPBYp73Fz6AMILzF7WymsFwQFjgiVOAHdkesxaxQOxO0ZiQyiC6NkBCpJSEo7AaX7fgGnPxwQHBks9Mrukh/P+9A4UEm8BRmUvzGf3Ylbvsp4+z+v7UWMDQqJS5eT1ujTMxZo/lH9jFWeqhFuCLncECXCFe4Vue+5/yOflIq7noDsQQwNHJFj1pLd9mCpRQOaBXxLkcPtTjNv4WUXxTvbCpRGySeS/GrvX/GSGXAozAeh7JBaiPeyxWeC+9Hne4nfpiwwm8Ax+HerqKFKudNBmIlpI+aHDg+iH3xiTaSV3CbyYMyRn2v3ciXiLFF8GxVaf7yh1jmRHFr+jLQXrQcxYicFe9KIZmMUQw1v7Xp2dRWPieFWBczINKM6ZMibG7/9OnCFK6pjSLk1TWql2SnILCReqsgnfuOAzsmStfaLa7UE3Eyar28caKyWXwAwzQp0Jkg5d3D1nH9WNFQE7M9tUppHFfORrc7nXM
 I2IIBokn
 euBlNFzCh6/QrHq6yHOevryt/a35UZGG4cskfUnq7tnMX6jBOQqNB9yPpkJgTK0f6sbjr+X0gKyXkhmGJw6eAHjf+uyQgLJ5LvHyeFnBV8ycQeLzhiKyJlU8YSqSn+J3FroskPlYqztGvxf055OijZy4XuukZOPiixafbjfuc5tUSDq86V02VIcipm5h6yAmZVPFV4pg4PXpVH9GzWV1cWsn7uBUC3oRoV0tGTZX2hH55FfDoDne65yvggjv0LjFGvCAX+0WHYD6cjToYMhK6VsRNBfUVkPniszNk7posqLcV0N9mkyrbO76VVuVzB9o6GMwKsqOlAIbS0K+4G43jE0zy2Qunh0rqTvYQ/CjS80SewosvgvcSy9WpbcvAYfH4CcIYL7gxO5EpqqycuRqdQ6v/284l3m/0MmvyGvYRAXIHgWfd/4DKaussPGH/Viu/dgWi96hJcqjHeytk/QsqSJHnv+/N3bqTfmdKZiqKdSVwxwGb6eV5uwnEj0D7fjyZnZ3hOk9XEE4S72d3foRGkxv42wZK/ANXV7dg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

namespace_install is called only from setns() and receives the nsset
being configured, so policies cannot use it to mediate other ways of
using an existing namespace that do not go through setns().

Add a namespace_use hook that takes only the namespace, call it from
security_namespace_install() before namespace_install, and mark it
sleepable for BPF LSM programs.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                |  5 +++++
 include/linux/lsm_hook_defs.h |  1 +
 include/linux/security.h      |  6 ++++++
 kernel/bpf/bpf_lsm.c          |  1 +
 security/security.c           | 20 ++++++++++++++++++++
 5 files changed, 33 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 8ec9d82547f5..58fdbd88f6e3 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4987,6 +4987,11 @@ static int move_mount_mntns(int from_dfd, const char __user *from_pathname,
 		return -EPERM;
 	if (current_chrooted() && !ns_capable(current_user_ns(), CAP_SYS_CHROOT))
 		return -EPERM;
+	if (target_mnt_ns != current->nsproxy->mnt_ns) {
+		ret = security_namespace_use(ns);
+		if (ret)
+			return ret;
+	}
 
 	is_root = to_name->name[0] == '/' && to_name->name[1] == '\0';
 	if (is_root) {
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 005a350681c3..8ab37fead906 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -269,6 +269,7 @@ LSM_HOOK(int, 0, userns_create, const struct cred *cred)
 LSM_HOOK(int, 0, namespace_init, struct ns_common *ns)
 LSM_HOOK(void, LSM_RET_VOID, namespace_free, struct ns_common *ns)
 LSM_HOOK(int, 0, namespace_install, const struct nsset *nsset, struct ns_common *ns)
+LSM_HOOK(int, 0, namespace_use, struct ns_common *ns)
 LSM_HOOK(int, 0, ipc_permission, struct kern_ipc_perm *ipcp, short flag)
 LSM_HOOK(void, LSM_RET_VOID, ipc_getlsmprop, struct kern_ipc_perm *ipcp,
 	 struct lsm_prop *prop)
diff --git a/include/linux/security.h b/include/linux/security.h
index 9c8f8da83251..bcfc6806413a 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -550,6 +550,7 @@ int security_create_user_ns(const struct cred *cred);
 int security_namespace_init(struct ns_common *ns);
 void security_namespace_free(struct ns_common *ns);
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns);
+int security_namespace_use(struct ns_common *ns);
 int security_ipc_permission(struct kern_ipc_perm *ipcp, short flag);
 void security_ipc_getlsmprop(struct kern_ipc_perm *ipcp, struct lsm_prop *prop);
 int security_msg_msg_alloc(struct msg_msg *msg);
@@ -1457,6 +1458,11 @@ static inline void security_namespace_free(struct ns_common *ns)
 {
 }
 
+static inline int security_namespace_use(struct ns_common *ns)
+{
+	return 0;
+}
+
 static inline int security_namespace_install(const struct nsset *nsset,
 					     struct ns_common *ns)
 {
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..d24fa8952c79 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -404,6 +404,7 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+BTF_ID(func, bpf_lsm_namespace_use)
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
diff --git a/security/security.c b/security/security.c
index c93c94103d2e..edef3bb3b939 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3431,6 +3431,20 @@ void security_namespace_free(struct ns_common *ns)
 	ns->ns_security = NULL;
 }
 
+/**
+ * security_namespace_use() - Check permission to use an existing namespace
+ * @ns: the namespace being used
+ *
+ * Check permission before allowing an existing namespace to be used, such as
+ * by installing it via setns(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_namespace_use(struct ns_common *ns)
+{
+	return call_int_hook(namespace_use, ns);
+}
+
 /**
  * security_namespace_install() - Check permission to install a namespace
  * @nsset: the target nsset being configured
@@ -3443,6 +3457,12 @@ void security_namespace_free(struct ns_common *ns)
  */
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns)
 {
+	int ret;
+
+	ret = security_namespace_use(ns);
+	if (ret)
+		return ret;
+
 	return call_int_hook(namespace_install, nsset, ns);
 }
 
-- 
2.47.3


