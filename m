Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BE5D606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWs9pmfl
Received: by kanga.kvack.org (Postfix)
	id 3BB046B05CA; Mon, 30 Nov 2026 22:11:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3445B6B05CD; Mon, 30 Nov 2026 22:11:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EDB26B05CA; Mon, 30 Nov 2026 22:11:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CECF46B05CA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:29 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C2A59A891E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:28 +0000 (UTC)
X-FDA: 85493938656.05.7611FC0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2B7A040007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eWs9pmfl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094687;
	b=zQW8xDYcyoa2mOewT/y+WPNfYvrEhCYfpS0Fhl24RctQgJYWtJ4XDTSrqXEFq2iC1ualE5
	u3UDvT+WObtWzU6cCei29v1JChsLVRRFEOuhFNF/8CuqFb7D6uD8hx/sE1a0tDUukE9m3M
	EkUhAwW5HrY7Njgu6jaxHZW3REdK6XM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GhgKwUbmV+bph0sStabPmcEf9Rd/3DhDvPH7vtbZ5g0=;
	b=oeNIIcvFvMVmLyuSVATeUtsjXMAGUGzW8HkMtMqPfKuHvGHvqt+otn2YdoWTC4PVV56DMq
	wzD1FTT51RYH/JRUZk5Au+clm6fbNn8160QkBcsuJWyM4ArlpTW7SFOJ1l08OVOYHbKjgX
	iaqu5vJQZarEhW5NdkIQdu18RR8FIS0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eWs9pmfl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B891B400E1;
	Tue,  1 Dec 2026 03:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E603C1F00919;
	Tue,  1 Dec 2026 03:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094685;
	bh=GhgKwUbmV+bph0sStabPmcEf9Rd/3DhDvPH7vtbZ5g0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eWs9pmflfPAdMBz4FtTKOd7Zj+UVXHRlcqdxtLHLzrrhH65/Uz4rh+7PpbrMbXDlU
	 nBeIzdmlxdyIBNw3Wm/fHi7xja81AaOvCizCrHDAjXpkJ09qymZugeV8PFC0mdJgNU
	 doGLEMjyP2NqHOFy6fdYrQ9yCjG23SKpggLd3kc0u1pdkxy5T+XFVSHc4B8gcXFYtq
	 8T6d/ZMeThHt76sWMVkce/yastfBkp6EVFRCcCKolIShQ9q5oBEE2eD2bAKKpcZMDD
	 hz/YevuMwtOWtyBWhsXlve/ywaW9skJlpZCJH0OJ/CunhQliLrHF09cd+QRMI7Bqky
	 kdEKto2ST9Lig==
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
Subject: [RFC PATCH v9 14/29] nsexec: Add nsexec_open() system call
Date: Tue,  1 Dec 2026 05:09:46 +0200
Message-ID: <20261201031002.593830-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: orqr8hfb7yh5q8w35ztebn4mk1a7w3zi
X-Rspamd-Queue-Id: 2B7A040007
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094687-581393
X-HE-Meta: U2FsdGVkX18nOjj6p9GFpB/sngy7QkoRFLYphQ3iedf0kf92SqFJFPvw0HyXGWF6pxm7li9kjTtXGTgyaPmgfQTuB8gk4E4JNQhGZa5xs0AfFw1FhiT7HYKt2Ckef8J9rXre5bolxfd0jPVPLtGuyRabr4u+CJ6QvU7O6rPOyH3Uv2BnIgMBnwc4WuJKp/Nbi4gHvkEid/jkxFZgvCz56oRCkhx6v4rkD3bjwMbMUfbTNuKlIeRj7KuyRDP0EZafPg4HiSr8f0RtymX3nNcCBsiK/ONyyTUtUUD78yxLTqG5WUuNuG9Zi1DDatzU7R8Zm4erRrxgBhon7xlHHFZmjIm/ZUv7Bv3dwiTbOmuLA/3lDsyHmr58+/yyca6zE24Dia/bBArIGrTs2DjOELKf055X++vIUm5MlfygMuGxulfkBsW8GfrNhJohlXa/vAAHb5H3UpJIF6kCnFf7HxZXOxA8bloCEd1VH0iR9/wmtmWoruJcFG4HpthSeJRTLgjZQz8Bpdg9TlErkSmHWIZCMGsQ3SNRxH1LMgqnatfefMVcRG08S2e88t96+QEMq+9AY+IZjnaDrjuyv6hJSJrlMRvuB2uC4EtlZyD1gu5+Ug9mCxLLawUQyVpNaPonLFYdtGVpm3Z8heAkOSvq5m6PF8c4fL+ayiz6EqYaWRlDWUatqt8Xznk7f/VdgvzkitZlTLh//mT9SuF2qMXVPOS45fG53f1J70u+zfn/dfLkZJTCgTaho0l8msqLYdbZADMa2WWj31ztOLiw2qf3vXIAJWwC82yfie50CsO2nC2DoocWWU4hLzsH9tBhR2BAySWAxVWzYvKzrvkvJumW5Nrtbnmf3cSrOvMnyCB800AHBl/qWFRl7Lsm+KXvwgoip9wE/OrlM/Bnk53HOGqPF8oM7ekSTG8Eg+i5ZaHY/s1W89Qbvt0vNaTRzz7Wn2Ik9koVYjeE+cmka9lQ4fYBljx
 DVL5Bjz3
 xlJOWEAuc1bAtQCcIHi6LS7eyNgXEFQouuFe1I3T0dy16Jl9atmQpA0rG9xFuAhn3TVzg2C4i5Vc7hqTRn6hCOGQKltlQVh8W5qw0qZoWKeksMQEh3ODumlyi0XXsIX2lqrcuLnTtWRgVnYwWh/m2/lBLkXGekA5LdgmF/WPgaT2Yif5pafjq9BywaHE3uhQbf4NSuXYZ082UMsj8s/MKNMdIQVKFUSVXZXEWgf6FXsyjPS/pIh/gTK6OZX9pzMwBGlS87a8zfV811cIztY77TWZ7+jYcUXidh57C0+eb2bn77IBncvokDsJczSqGut58agV8TdCmNA7KLB2t1GaoR82wf0OGbx32ppaZMgf05yrYK6ctJcvKtu1HJ3h9I90IWrZzOoOVn9dxUleEIAk9SVfaOWM4bX4aLS5hFTSESfRh9XCQRbvOV7Zd8cPm+vKZfLP8ckjvOumx2tJbdfFPpr3nEi4n6dJea6uscv7oX9ePkPp1Zs6EcNSsTJouMNX+6aRfP2tieYcOr7Ygm18SpXs/p3NTn7tvO3kzMP0+qiMWQwEbO+MEuOAr6FGVdZePS/cc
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

Add the nsexec_open() system call to allocate an nsexec owning a
fresh user namespace alongside dedicated empty mount
(CLONE_EMPTY_MNTNS), PID, UTS, IPC, network, cgroup, and time
namespaces, and return its anonymous-inode file descriptor. Because a
nsexec encapsulates process lifecycle and mount delegation rather than
an nsfs namespace entity, keep it separate from namespace creation APIs.
Finalize the nsproxy time namespace and pin active references for the
lifetime of the nsexec.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/syscalls.h |   1 +
 kernel/nsexec.c          | 107 +++++++++++++++++++++++++++++++++++++++
 kernel/sys_ni.c          |   3 ++
 3 files changed, 111 insertions(+)

diff --git a/include/linux/syscalls.h b/include/linux/syscalls.h
index 72308cc11908..7dc55fb0857e 100644
--- a/include/linux/syscalls.h
+++ b/include/linux/syscalls.h
@@ -1010,6 +1010,7 @@ asmlinkage long sys_lsm_get_self_attr(unsigned int attr, struct lsm_ctx __user *
 asmlinkage long sys_lsm_set_self_attr(unsigned int attr, struct lsm_ctx __user *ctx,
 				      u32 size, u32 flags);
 asmlinkage long sys_lsm_list_modules(u64 __user *ids, u32 __user *size, u32 flags);
+asmlinkage long sys_nsexec_open(unsigned int flags);
 
 /*
  * Architecture-specific system calls
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index b9fc8fdf9b5c..3277822386f6 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -134,3 +134,110 @@ void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
 	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
 	nsexec_put(c);
 }
+
+static struct user_namespace *nsexec_create_user_ns(void)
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
+static struct nsexec *nsexec_create(unsigned int flags)
+{
+	u64 clone_flags = CLONE_NEWNS | CLONE_EMPTY_MNTNS | CLONE_NEWPID |
+			  CLONE_NEWCGROUP | CLONE_NEWUTS | CLONE_NEWIPC |
+			  CLONE_NEWNET |
+			  (IS_ENABLED(CONFIG_TIME_NS) ? CLONE_NEWTIME : 0);
+	struct user_namespace *user_ns;
+	struct nsproxy *ns;
+	struct nsexec *c;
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
+	user_ns = nsexec_create_user_ns();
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
+	nsexec_put(c);
+	return ERR_PTR(ret);
+}
+
+/**
+ * sys_nsexec_open - Open a new nsexec
+ * @flags: Combination of &enum nsexec_flags values
+ *
+ * Allocate an nsexec owning a fresh child user namespace (with the caller's
+ * effective UID and GID as owner and initially empty ID mappings) and dedicated
+ * empty mount, PID, UTS, IPC, network, cgroup, and time namespaces. Control
+ * operations authorize against capabilities in the nsexec's owning user
+ * namespace.
+ *
+ * Return: Close-on-exec nsexec file descriptor on success, negative error code
+ *         on failure.
+ */
+SYSCALL_DEFINE1(nsexec_open, unsigned int, flags)
+{
+	struct nsexec *c;
+	int fd;
+
+	if (flags & ~NSEXEC_ALL_FLAGS)
+		return -EINVAL;
+
+	c = nsexec_create(flags);
+	if (IS_ERR(c))
+		return PTR_ERR(c);
+
+	fd = anon_inode_getfd("nsexec", &nsexec_fops, c, O_RDWR | O_CLOEXEC);
+	if (fd < 0)
+		nsexec_put(c);
+
+	return fd;
+}
diff --git a/kernel/sys_ni.c b/kernel/sys_ni.c
index e3202e7cc2a1..760724d57a0d 100644
--- a/kernel/sys_ni.c
+++ b/kernel/sys_ni.c
@@ -399,3 +399,6 @@ COND_SYSCALL(rseq_slice_yield);
 
 COND_SYSCALL(uretprobe);
 COND_SYSCALL(uprobe);
+
+/* kernel/nsexec.c */
+COND_SYSCALL(nsexec_open);
-- 
2.47.3


