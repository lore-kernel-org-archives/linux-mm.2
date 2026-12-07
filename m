Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7284606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrQZzSBs
Received: by kanga.kvack.org (Postfix)
	id 45F6D6B05D1; Sun,  6 Dec 2026 23:42:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E8436B05D2; Sun,  6 Dec 2026 23:42:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 288BA6B05D3; Sun,  6 Dec 2026 23:42:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CB56C6B05D1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E93B3A080C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:37 +0000 (UTC)
X-FDA: 85515941154.24.41246AF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5F9EC40002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:36 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZrQZzSBs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618556;
	b=zTypogrReCUSD7mstBZA7KswBBWk1KlRuRYKzeHeFH0Iu2Th4wWQarn36p/5LHUuOzQESn
	e7LUSeqiU1dFA9Ge33YsVwrs9E+Xv1zeXLULgGs86dwLTr6JtOT2IlyZa4cKcH4PXEhrtw
	tQRnP7pILxOT+n4kEo2dEiQv0T1oe6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6OaKwv/4PyPlkg3xf+PzI2qLwKdHPEGVw1YkxTcjHr4=;
	b=OO+6huveci+DKc667Z3QvTuPiUkF/RELa8bhwXipLhVH90IJRehfwUMyKDabZfDSBYiZCR
	LzHL+y51xH/A8rjgds9dRAgH7XFPJk2iwA4f5YlgddoZiihvX/u3QH4w7lD6nvLCt4tkJ5
	mXC2MpRAJB7LfwkME6XFHU2fAYps/AI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZrQZzSBs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id CC62261CED;
	Mon,  7 Dec 2026 04:42:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E909F1F0093B;
	Mon,  7 Dec 2026 04:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618555;
	bh=6OaKwv/4PyPlkg3xf+PzI2qLwKdHPEGVw1YkxTcjHr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZrQZzSBswyC8Q34tdIvUyE5sbuMGhH4z1EKFmSWkRrMOvbOB7lVZ1ZFZ3ZaEiOYlq
	 v2NPWZuTBgYpjAbCqteZ9uKKbl7cm9Zw9Ai8/C141f39MecFATRQWwHhqdl/medA6e
	 nYEtlI9dz13zevo7H76egKI2vlQkjG9IzgHv5NIsEEyWY6F+77vzVKFYso1jocumfp
	 6amsxRBoNNBPJg06BlYLCb0MO9Z7PouyFY/BNLnY0fjOq/2X12RdTEJOcXDjS646br
	 RuiHyMBK0PRWTMozYcN+gIWT9uotySwBAGV0vp1mWfe/Wm8PZQgX/p9CvB0Vbjp03b
	 NGxMfGgMv4Fpw==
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
Subject: [RFC PATCH v11 25/29] security: Mediate run creation and entry
Date: Mon,  7 Dec 2026 06:40:38 +0200
Message-ID: <20261207044042.3902629-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3s6uiraqxsu7rurw5ejgy3dj3gzzxuhz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5F9EC40002
X-HE-Tag: 1796618556-94279
X-HE-Meta: U2FsdGVkX19/idR8vN48PcP8vKyPV8P/LP+6lQnnooQDTJ0bzj5M6povXR9k9jzlUKVs884/huliMzbpcr/Yp6GZdP63TlSYKBf0N9lq46XAefM33v3v4Kf0wbHAJgAKdDs+aii7+hwY4BtBe14ZE2jiaMkCKg9uYH8uc5JEWClH4I9JCOIqZmCRG+3dMJJhjF3lw8uFtBgrG6rNWSQxtP1FjyEitJR34YKKsCO56MzQcjc7VWZIg1apOizl2iv1zzK/7cXljkVICo/cJtrWhgH5uUZjngt6ejj7ElzyJJC2PhlcPB3MifOMULRhAx4x9UwCaqasVDhov0PaZ6OBk2Cfwt8U+inXg4Q06FsbkUPuDeIU3SshDGulICv1Vf3oifNFkU0gU+NzP5hKA3yBWhOG2CeROADFgVKO9OHOoOtfYZ4dFX7YjBbb8N+Qbmh9aeWljPOQ2by/ykT0jmDc94vq07p7sdKB8iPLYiEhkzj0HtsR9LAIl7AX7/vvVuhx4DrVOq8TaiX2MOiD3Tmg7X1qpuSmsYrEylBHNgaV+w80su4k2hskjDwFrnuzbTJyP5xsBqlVCkCZMnTAIRVOpKwYsUyRW5qGVpnRKFU/f0WJ3/+CvaiyDHdaKVGCbNIgDGgLyXidMu7UI8Vv6IFuPLxPLULg5Vcmu4aJOvcJ+VPlYj+bWAErzxaInvms5YRyetXYSsvXk5Wjc44FLn9SSGGhmh/zhqeoQmj/+j0cIqLreRtocVZFUqU2L2NMWOnTR+8UbrjVEAdRCdOMjgN5PNaS9mKE1slEu1lAWFlH1icAONZJzShFa1vn1+FLOGV9Y7Q0PFiLL8RjsQo7FTTLn9krBE8yQ2fsr5OKeGaF4SdFd9ozn7DT4HF8C/WgeUcSeFrGZAN5X/XwpWAxeCln50rhHRhfDDddjHSBGcoYZTzPyArzmBmPKphgjQZwzBdSQrM7gSOigrZeJylnbuj
 q1Tedxzo
 4JCj8bWRawfwwmPxRs+Yw10gJon9E8fc+DaCgkCoDYHHiJIo7mwu5N7q7zPVt5DIOGiygSf2mpZm1yrKfcaWUBynBrN0P37+0VuEFjhASNwvvzyIo6nSoc/gSzRIaiUxlYW3k8B7G9kD4C+iATT0uCGA7d1dd0/iWPuod3u10L13pSatpc7tNzzXcwk03mzixIXzwCc4hNSnrhCJE7YNUp68mbh6E5YL1SOaK6l83AFAsRvBiLRcs+BWlnqMAxODBcWyKw1yxBXWw73MwMSfnfwGVuEJCymGOgvZceRYaJaG9mDo7GyQy2gXTMQvm/L4M5t/A/mK88dAKTFvuqHZ2JQmYuaerlQ7tlYjanhLKjI4ymlt+oA1KhW8iocSsvBVO50yiPyOuhSca72ejoiESwmKzPh+W7ymhvG40WA/AF60TL16S4AQsN+gYoRS6xwpvuXtRfKQXXrvWUTY9G98QNjM+w3ys667CCwuNi4GSLBEr2K3Ud73g9OsNww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Namespace creation hooks see individual namespaces, while task_alloc
cannot identify the destination run. Add runfd_alloc and runfd_clone
so policies can make decisions about the run itself. Signal delivery
uses the task_kill hook for each recipient.

Mark both hooks sleepable for BPF LSM programs, and the newly
allocated run passed to runfd_alloc as untrusted.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/lsm_hook_defs.h |  5 +++++
 include/linux/security.h      | 19 +++++++++++++++++++
 kernel/bpf/bpf_lsm.c          |  7 +++++++
 kernel/runfd.c                | 31 ++++++++++++++++++++++---------
 security/security.c           | 29 +++++++++++++++++++++++++++++
 5 files changed, 82 insertions(+), 9 deletions(-)

diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 8ab37fead906..7382031c5996 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -481,3 +481,8 @@ LSM_HOOK(int, 0, bdev_alloc_security, struct block_device *bdev)
 LSM_HOOK(void, LSM_RET_VOID, bdev_free_security, struct block_device *bdev)
 LSM_HOOK(int, 0, bdev_setintegrity, struct block_device *bdev,
 	 enum lsm_integrity_type type, const void *value, size_t size)
+
+#ifdef CONFIG_RUNFD
+LSM_HOOK(int, 0, runfd_alloc, struct run *run, unsigned int flags)
+LSM_HOOK(int, 0, runfd_clone, struct run *run)
+#endif /* CONFIG_RUNFD */
diff --git a/include/linux/security.h b/include/linux/security.h
index bcfc6806413a..4d295e7f5a9b 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -84,6 +84,7 @@ struct audit_krule;
 struct ns_common;
 struct user_namespace;
 struct timezone;
+struct run;
 
 enum lsm_event {
 	LSM_POLICY_CHANGE,
@@ -2477,4 +2478,22 @@ static inline void security_initramfs_populated(void)
 }
 #endif /* CONFIG_SECURITY */
 
+#ifdef CONFIG_RUNFD
+#ifdef CONFIG_SECURITY
+int security_runfd_alloc(struct run *run, unsigned int flags);
+int security_runfd_clone(struct run *run);
+#else
+static inline int security_runfd_alloc(struct run *run,
+				       unsigned int flags)
+{
+	return 0;
+}
+
+static inline int security_runfd_clone(struct run *run)
+{
+	return 0;
+}
+#endif /* CONFIG_SECURITY */
+#endif /* CONFIG_RUNFD */
+
 #endif /* ! __LINUX_SECURITY_H */
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index d24fa8952c79..f4293547449d 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -405,6 +405,10 @@ BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
 BTF_ID(func, bpf_lsm_namespace_use)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+BTF_ID(func, bpf_lsm_runfd_clone)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
@@ -423,6 +427,9 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 6758bf7ce280..fa36995687be 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -98,11 +98,8 @@ struct run {
 	enum runfd_state	state;
 };
 
-static void runfd_put(struct run *c)
+static void runfd_free(struct run *c)
 {
-	if (!c || !refcount_dec_and_test(&c->usage))
-		return;
-
 	if (c->ns)
 		put_nsproxy(c->ns);
 	if (c->init_pid)
@@ -114,6 +111,14 @@ static void runfd_put(struct run *c)
 	kfree(c);
 }
 
+static void runfd_put(struct run *c)
+{
+	if (!c || !refcount_dec_and_test(&c->usage))
+		return;
+
+	runfd_free(c);
+}
+
 DEFINE_FREE(runfd_put, struct run *, runfd_put(_T))
 
 static __poll_t runfd_poll(struct file *file, poll_table *wait)
@@ -601,20 +606,20 @@ static struct run *runfd_create(unsigned int flags)
 	user_ns = runfd_create_user_ns();
 	if (IS_ERR(user_ns)) {
 		ret = PTR_ERR(user_ns);
-		goto err_put;
+		goto err_free;
 	}
 	c->user_ns = user_ns;
 	ns_ref_active_get(user_ns);
 
 	if (!ns_capable(user_ns, CAP_SYS_ADMIN)) {
 		ret = -EPERM;
-		goto err_put;
+		goto err_free;
 	}
 
 	ns = create_new_namespaces(clone_flags, current, user_ns, NULL);
 	if (IS_ERR(ns)) {
 		ret = PTR_ERR(ns);
-		goto err_put;
+		goto err_free;
 	}
 
 	if (ns->time_ns != ns->time_ns_for_children) {
@@ -625,10 +630,14 @@ static struct run *runfd_create(unsigned int flags)
 	c->ns = ns;
 	nsproxy_ns_active_get(ns);
 
+	ret = security_runfd_alloc(c, flags);
+	if (ret < 0)
+		goto err_free;
+
 	return c;
 
-err_put:
-	runfd_put(c);
+err_free:
+	runfd_free(c);
 	return ERR_PTR(ret);
 }
 
@@ -820,6 +829,10 @@ int runfd_prepare_fork(struct kernel_clone_args *args)
 	if (ret)
 		goto err_forking;
 
+	ret = security_runfd_clone(run);
+	if (ret)
+		goto err_forking;
+
 	args->run_file = no_free_ptr(file);
 	args->nsproxy = run->ns;
 	args->user_ns = run->user_ns;
diff --git a/security/security.c b/security/security.c
index b7d57ca7197e..2d295640f791 100644
--- a/security/security.c
+++ b/security/security.c
@@ -5820,3 +5820,32 @@ void security_initramfs_populated(void)
 {
 	call_void_hook(initramfs_populated);
 }
+
+#ifdef CONFIG_RUNFD
+/**
+ * security_runfd_alloc() - Check permission to create a run
+ * @run: the new run
+ * @flags: creation flags passed to runfd()
+ *
+ * Check permission before a new run is created via runfd(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_runfd_alloc(struct run *run, unsigned int flags)
+{
+	return call_int_hook(runfd_alloc, run, flags);
+}
+
+/**
+ * security_runfd_clone() - Check permission to spawn into a run
+ * @run: the target run
+ *
+ * Check permission before a new process is spawned into @run via clone3(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_runfd_clone(struct run *run)
+{
+	return call_int_hook(runfd_clone, run);
+}
+#endif /* CONFIG_RUNFD */
-- 
2.47.3


