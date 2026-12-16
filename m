Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70847606A32C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=AN8sIqRy
Received: by kanga.kvack.org (Postfix)
	id 43DED6B05BA; Wed, 16 Dec 2026 16:21:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 416936B05BB; Wed, 16 Dec 2026 16:21:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 354996B05BC; Wed, 16 Dec 2026 16:21:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0B1976B05BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:21:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7EC92A022E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:38 +0000 (UTC)
X-FDA: 85551117876.18.15B8464
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf17.hostedemail.com (Postfix) with ESMTP id 60AD140013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=AN8sIqRy;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf17.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456097;
	b=pS815eykXSMWGLT6LfMqksDkkJNU/rCjYn0cPMOdEHRAtUsxoWm2eRXGRN5L0HLvKSupyD
	oz+9ofsAUxbXjOoXOV2yPPjL3qq1ksFjfWp+2QZfA5AvxjmVGIMrmhZ9j11Jf3iNzQiAoo
	+4AnmuGaXWu0rD6xYrC+R22zyJ6koyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456097;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+BhfQzip+PSY8OoZsTFA3V+bqATrNERsFfmGFTQ5xec=;
	b=MYz9ULVWun5tHTZXoc1VbcPYYVkVySpd77wKI5mcDfN82dFQKQQwDoIYKOcMUv8Dybxjcl
	Um3JDXN0iSJ9WyLYpKrT2afpzvaB+uNI9BCd82Fnu0GlSR66kWLeb08o1AtjouyUgNqILu
	n92EbEGSkppXlIC2fpjmiL2YsaWoIuM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=AN8sIqRy;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf17.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=+BhfQzip+PSY8OoZsTFA3V+bqATrNERsFfmGFTQ5xec=; t=1797456096; x=2112816096; 
	b=AN8sIqRyLcr0iVFvS5rgeiVCrC9pRlXGgmQPcyjqRbwfxsStdmBrUgKKgaLby8KyohUSpw2juqu
	ChFIPyZtnlbuIBbUNXZc5+YYh2DJgpDkfim8AyOrs1e0Rsh2Bdg5LjcReKJPVSoA724/3Ju+RgqjH
	tmIsl+D7fIc1qUDUCUs/6nQcaD3pDyxOlCpjGC8c7MR3pyNOcKf1KnqwXQ4Ufo3EL63eAoWCiFqbU
	co/t3AV20DpJW2dAqzK8tXDY9cE546OsJm3gPEQOqXFF28qgCxBMj/7dFOKP6IW3Pv5kW5+89HRot
	yalDkdkMKQ9TZYncUMAbFoXh5BGiQEhi4aEg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRJ-000000071VG-1oZe;
	Wed, 16 Dec 2026 22:21:33 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:12 -0300
Subject: [PATCH v10 3/9] treewide: Prepare for expanding comm length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-3-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
In-Reply-To: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gcsdaqpunbgsryjubwkrhd7dgheyzbrw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 60AD140013
X-HE-Tag: 1797456096-819639
X-HE-Meta: U2FsdGVkX18BObpn31pfEs/8JEM6aoiXE5WNsh4fsSPz7zma6YWUSPzy5tHxm4PZGB//qapEV5iSNz9qFSlJS2FwXOZUCLj2XVAndlHD/V+SCbE/F6Q8ylAQui5ZNEFs45xEShk00WIM4V9XP9NcoClWJFhgLpEYUMFHk8zAY2OFOSVnAsrzRaViGFy4YxGkGA9uLJP/C1tpxvJFlheRPB8USTQmmm++w3aC9LSxKmn1AHbMkylq78+UJFT0Xhl1mf91cPedIEnNAmdRd/+3C+utCUnd1KdovvKqETW6GJPL/9JGKCafcP+MfPhO2rmq28OMz3v4Adz8Xrx0PvslmhcdgBkUCix1ecvLKJqS+jzJydxFfgmKdbnrvstKuJ/HHWaIHA0TkwLB60Fe+efOs3GDPeb5uD9r32tdxWqhmM/nDtJeGhGOboK96jFOI7VpW2rHP2N8dmcAEl2RHlsO+oLd4UG2uo0QI5Ztk3n0RQU/yRt+VArAO3OIILspNKkfLuR8VXo7GeBTmTx/2fCwIZG8B8Cq7LgmjQ2hyUbijBSO76UaDGmShED710ksBw3mhbzPkn5poKE1b9AnBuye20bw2klkvFRkVJHgCY7iV9T/V7jFlii/xLhDZ/eSt1BKhVvPcqLdQYVc92lox+o02kx3uAAtu+IpJkvDGp4rCIDMbYU3wLjstD+8MzWAMrZp5yGl+Mu7g+4BzR5nFbbBf+PIo0eh0lok5eYgYKPXIBieUKpsj4KOETwH65ImJRQDcfpDlsK0bQTLC8V1FUMjMxk7Tg/+MQP6EbkFI0GicZfE2bfTvJOwxOoqnCluLZwXG59DRqkwTaac3irJ9oab8KAEq+ib4B6E0b9TFnj4oH7XwiiqGOBWgnoXfPuG2yhqIOFn2Ft5hbWVQNs3rCbimVFqYMhrAAh/kYONwmdXIKMO6zYXC9E0hK57wF0IcaSXPJWTzHbi7iRjXJx8QQS
 2cSMzsSR
 11cPGHheEK37TCRCL7i+nuwFTspkukvRbZ2IWBga/Ge9wRKOkDALeCwc6n+qaAs59ViPbI8jLzvIbXvGoYvUrPsPG0VMkxnDOR4bQFvFUvSg8jolCnjMha4VY9DBS4tJOsn23A9n0ErKyRq7tAkA1S4Lu2tIQaPsm/qan+IhP+jB8v4re3n4tI+ahO6tE4s9E92/n7q0V2V9UGTCdILwclpT6/Om5aKEuHuQC1O7yONaWcmzEtNRaOeELb3i+R+2TUY7VeXgUWEBpwdWfV5Ttpv3uF9VNbjmrmXWg63N6gjQ9cl1K5KOcY3gqLbF4x9P2PRdTu3GsHT0NK96S38d42ZATU7t103HUPaxwVPjEiuMSsrlGnCKv8UuTMtDwjZDs4KB5M83haxor5kVdXM4xwbKpFtGpVLWXHZ5LlDAA1/3F7+gDZMH9fKCX4u7p42OnB3xMQVUpe8b+DB3ISizuNVrj8n4jjP9uHbB5erGn5btoS1gcXMjpXv5uonlxd7kWzJhWRnxyJYu1HyKX+Idv0Km7X+SxZHjBg5SdHHR/v42ReWsVFXjpwH7rtw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A lot of code make assumes correctly that current->comm has a length of
TASK_COMM_LEN. Before expanding struct task_struct::comm, prepare the code
to work with only the TASK_COMM_LEN subset of it. Take a conservative
approach to avoid userspace regressions that consume kernel data and might
hardcode comm len size. Subsystems can move the bigger length on their pace
after assuring no regression will be introduced.

Use `%.*s` with TASK_COMM_LEN to specify how many characters should be
printed, to match the current buffer length. For strncmps, set the compare
to one less byte, so the compare can work if one string is capped by
TASK_COMM_LEN and have a \0 as the final byte, while the other string has a
character on this position.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c             | 4 ++--
 drivers/gpu/drm/i915/display/intel_display_driver.c | 8 ++++----
 drivers/gpu/drm/i915/gem/i915_gem_context.c         | 4 ++--
 drivers/gpu/drm/nouveau/nouveau_chan.c              | 2 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c               | 2 +-
 drivers/gpu/drm/tests/drm_framebuffer_test.c        | 2 +-
 drivers/hwtracing/stm/core.c                        | 2 +-
 fs/coredump.c                                       | 3 ++-
 kernel/acct.c                                       | 2 +-
 kernel/audit.c                                      | 4 ++--
 kernel/auditsc.c                                    | 4 ++--
 kernel/bpf/helpers.c                                | 3 ++-
 kernel/trace/blktrace.c                             | 6 ++++--
 kernel/trace/trace_events_filter.c                  | 2 +-
 kernel/tsacct.c                                     | 3 ++-
 net/ipv6/ndisc.c                                    | 2 +-
 security/ipe/audit.c                                | 2 +-
 security/lsm_audit.c                                | 4 ++--
 sound/core/oss/pcm_oss.c                            | 2 +-
 19 files changed, 33 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index af5d2e939956..ce6748fe6587 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -271,12 +271,12 @@ static int amdgpu_check_address_validity(struct amdgpu_device *adev,
 			 */
 			if ((flags == BYPASS_ALLOCATED_ADDRESS) &&
 			    ((blk_info.task.pid != task_pid_nr(current)) ||
-				strncmp(blk_info.task.comm, current->comm, TASK_COMM_LEN))) {
+				strncmp(blk_info.task.comm, current->comm, TASK_COMM_LEN - 1))) {
 				ret = -EACCES;
 				goto out;
 			} else if ((flags == BYPASS_INITIALIZATION_ADDRESS) &&
 				(blk_info.task.pid == con->init_task_pid) &&
-				!strncmp(blk_info.task.comm, con->init_task_comm, TASK_COMM_LEN)) {
+				!strncmp(blk_info.task.comm, con->init_task_comm, TASK_COMM_LEN - 1)) {
 				ret = -EACCES;
 				goto out;
 			}
diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index 204810a11e46..552238153f01 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -443,12 +443,12 @@ bool intel_display_driver_check_access(struct intel_display *display)
 	    display->access.allowed_task == current)
 		return true;
 
-	snprintf(current_task, sizeof(current_task), "%s[%d]",
-		 current->comm, task_pid_vnr(current));
+	snprintf(current_task, sizeof(current_task), "%.*s[%d]",
+		 TASK_COMM_LEN - 1, current->comm, task_pid_vnr(current));
 
 	if (display->access.allowed_task)
-		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
-			 display->access.allowed_task->comm,
+		snprintf(allowed_task, sizeof(allowed_task), "%.*s[%d]",
+			 TASK_COMM_LEN - 1, display->access.allowed_task->comm,
 			 task_pid_vnr(display->access.allowed_task));
 
 	drm_dbg_kms(display->drm,
diff --git a/drivers/gpu/drm/i915/gem/i915_gem_context.c b/drivers/gpu/drm/i915/gem/i915_gem_context.c
index c58ffa5a8fa6..b62b82c6de04 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_context.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_context.c
@@ -1730,8 +1730,8 @@ static void gem_context_register(struct i915_gem_context *ctx,
 	ctx->pid = get_task_pid(current, PIDTYPE_PID);
 	ctx->client = i915_drm_client_get(fpriv->client);
 
-	snprintf(ctx->name, sizeof(ctx->name), "%s[%d]",
-		 current->comm, pid_nr(ctx->pid));
+	snprintf(ctx->name, sizeof(ctx->name), "%.*s[%d]",
+		 TASK_COMM_LEN - 1, current->comm, pid_nr(ctx->pid));
 
 	spin_lock(&ctx->client->ctx_lock);
 	list_add_tail_rcu(&ctx->client_link, &ctx->client->ctx_list);
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..1dee99f91867 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -340,7 +340,7 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 		chan->userd = &chan->user;
 	}
 
-	snprintf(args->name, __member_size(args->name), "%s[%d]",
+	snprintf(args->name, __member_size(args->name), "%.*s[%d]", TASK_COMM_LEN - 1,
 		 current->comm, task_pid_nr(current));
 
 	ret = nvif_object_ctor(&device->object, "abi16ChanUser", 0, hosts[cid].oclass,
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 30311688618c..85edf6a28356 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -1258,7 +1258,7 @@ nouveau_drm_open(struct drm_device *dev, struct drm_file *fpriv)
 	}
 
 	rcu_read_lock();
-	snprintf(name, sizeof(name), "%s[%d]",
+	snprintf(name, sizeof(name), "%.*s[%d]", TASK_COMM_LEN - 1,
 		 current->comm, pid_nr(rcu_dereference(fpriv->pid)));
 	rcu_read_unlock();
 
diff --git a/drivers/gpu/drm/tests/drm_framebuffer_test.c b/drivers/gpu/drm/tests/drm_framebuffer_test.c
index 9b8e01e8cd91..efabe9667e91 100644
--- a/drivers/gpu/drm/tests/drm_framebuffer_test.c
+++ b/drivers/gpu/drm/tests/drm_framebuffer_test.c
@@ -592,7 +592,7 @@ static void drm_test_framebuffer_init(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, fb1.funcs, &funcs);
 
 	/* The fb->comm must be set to the current running process */
-	KUNIT_EXPECT_STREQ(test, fb1.comm, current->comm);
+	KUNIT_EXPECT_FALSE(test, strncmp(fb1.comm, current->comm, TASK_COMM_LEN - 1));
 
 	/* The fb->base must be successfully initialized */
 	KUNIT_EXPECT_NE(test, fb1.base.id, 0);
diff --git a/drivers/hwtracing/stm/core.c b/drivers/hwtracing/stm/core.c
index c7715439964e..c7bd5a5f607f 100644
--- a/drivers/hwtracing/stm/core.c
+++ b/drivers/hwtracing/stm/core.c
@@ -631,7 +631,7 @@ static ssize_t stm_char_write(struct file *file, const char __user *buf,
 	 * point, try to use the task name and "default" policy entries.
 	 */
 	if (!stmf->output.nr_chans) {
-		char comm[sizeof(current->comm)];
+		char comm[TASK_COMM_LEN];
 		char *ids[] = { comm, "default", NULL };
 
 		strscpy_pad(comm, current->comm);
diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d115999..8783487c502e 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -425,7 +425,8 @@ static bool coredump_parse(struct core_name *cn, struct coredump_params *cprm,
 				break;
 			/* executable, could be changed by prctl PR_SET_NAME etc */
 			case 'e':
-				err = cn_esc_printf(cn, "%s", current->comm);
+				err = cn_esc_printf(cn, "%.*s", TASK_COMM_LEN - 1,
+						    current->comm);
 				break;
 			/* file name of executable */
 			case 'f':
diff --git a/kernel/acct.c b/kernel/acct.c
index c440d43479ca..ab56bff92f12 100644
--- a/kernel/acct.c
+++ b/kernel/acct.c
@@ -455,7 +455,7 @@ static void fill_ac(struct bsd_acct_struct *acct)
 	memset(ac, 0, sizeof(acct_t));
 
 	ac->ac_version = ACCT_VERSION | ACCT_BYTEORDER;
-	strscpy(ac->ac_comm, current->comm, sizeof(ac->ac_comm));
+	strscpy(ac->ac_comm, current->comm, TASK_COMM_LEN);
 
 	/* calculate run_time in nsec*/
 	run_time = ktime_get_ns();
diff --git a/kernel/audit.c b/kernel/audit.c
index 08e9d97f2a82..7deb3aa01f9b 100644
--- a/kernel/audit.c
+++ b/kernel/audit.c
@@ -1646,7 +1646,7 @@ static void audit_log_multicast(int group, const char *op, int err)
 {
 	const struct cred *cred;
 	struct tty_struct *tty;
-	char comm[sizeof(current->comm)];
+	char comm[TASK_COMM_LEN];
 	struct audit_buffer *ab;
 
 	if (!audit_enabled)
@@ -2457,7 +2457,7 @@ void audit_put_tty(struct tty_struct *tty)
 void audit_log_task_info(struct audit_buffer *ab)
 {
 	const struct cred *cred;
-	char comm[sizeof(current->comm)];
+	char comm[TASK_COMM_LEN];
 	struct tty_struct *tty;
 
 	if (!ab)
diff --git a/kernel/auditsc.c b/kernel/auditsc.c
index 545388e5ac29..8a61ad2f977b 100644
--- a/kernel/auditsc.c
+++ b/kernel/auditsc.c
@@ -2870,7 +2870,7 @@ void __audit_log_nfcfg(const char *name, u8 af, unsigned int nentries,
 		       enum audit_nfcfgop op, gfp_t gfp)
 {
 	struct audit_buffer *ab;
-	char comm[sizeof(current->comm)];
+	char comm[TASK_COMM_LEN];
 
 	ab = audit_log_start(audit_context(), gfp, AUDIT_NETFILTER_CFG);
 	if (!ab)
@@ -2905,7 +2905,7 @@ static void audit_log_task(struct audit_buffer *ab)
 	kuid_t auid, uid;
 	kgid_t gid;
 	unsigned int sessionid;
-	char comm[sizeof(current->comm)];
+	char comm[TASK_COMM_LEN];
 
 	auid = audit_get_loginuid(current);
 	sessionid = audit_get_sessionid(current);
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8dfe36..cc2f828218a1 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -267,7 +267,8 @@ BPF_CALL_2(bpf_get_current_comm, char *, buf, u32, size)
 		goto err_clear;
 
 	/* Verifier guarantees that size > 0 */
-	strscpy_pad(buf, task->comm, size);
+	memset(buf, 0, size);
+	strscpy(buf, task->comm, min_t(u32, size, TASK_COMM_LEN));
 	return 0;
 err_clear:
 	memset(buf, 0, size);
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 8cd2520b4c99..1bf122e7bf89 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
 {
 	unsigned long flags;
 	struct blk_trace *bt;
+	char comm[TASK_COMM_LEN];
 
 	tsk->btrace_seq = blktrace_seq;
+	strscpy_pad(comm, tsk->comm);
 	raw_spin_lock_irqsave(&running_trace_lock, flags);
 	list_for_each_entry(bt, &running_trace_list, running_list) {
-		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
-			   sizeof(tsk->comm), 0);
+		trace_note(bt, tsk->pid, BLK_TN_PROCESS, comm,
+			   sizeof(comm), 0);
 	}
 	raw_spin_unlock_irqrestore(&running_trace_lock, flags);
 }
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b3ac2519a62d..432269931147 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1010,7 +1010,7 @@ static int filter_pred_comm(struct filter_pred *pred, void *event)
 	int cmp;
 
 	cmp = pred->regex->match(current->comm, pred->regex,
-				TASK_COMM_LEN);
+				TASK_COMM_LEN - 1);
 	return cmp ^ pred->not;
 }
 
diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c0..5d8cd3b4a240 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -77,7 +77,8 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 	stats->ac_minflt = tsk->min_flt;
 	stats->ac_majflt = tsk->maj_flt;
 
-	strscpy_pad(stats->ac_comm, tsk->comm);
+	memset(stats->ac_comm, 0, sizeof(stats->ac_comm));
+	strscpy(stats->ac_comm, tsk->comm, TASK_COMM_LEN);
 }
 
 
diff --git a/net/ipv6/ndisc.c b/net/ipv6/ndisc.c
index 0ed1a619372b..39c1b749ab85 100644
--- a/net/ipv6/ndisc.c
+++ b/net/ipv6/ndisc.c
@@ -1943,7 +1943,7 @@ static void ndisc_warn_deprecated_sysctl(const struct ctl_table *ctl,
 {
 	static char warncomm[TASK_COMM_LEN];
 	static int warned;
-	if (strcmp(warncomm, current->comm) && warned < 5) {
+	if (strncmp(warncomm, current->comm, TASK_COMM_LEN - 1) && warned < 5) {
 		strscpy(warncomm, current->comm);
 		pr_warn("process `%s' is using deprecated sysctl (%s) net.ipv6.neigh.%s.%s - use net.ipv6.neigh.%s.%s_ms instead\n",
 			warncomm, func,
diff --git a/security/ipe/audit.c b/security/ipe/audit.c
index 0d5c683b3d61..2abc2f3fc0fc 100644
--- a/security/ipe/audit.c
+++ b/security/ipe/audit.c
@@ -130,7 +130,7 @@ void ipe_audit_match(const struct ipe_eval_ctx *const ctx,
 		     enum ipe_action_type act, const struct ipe_rule *const r)
 {
 	const char *op = audit_op_names[ctx->op];
-	char comm[sizeof(current->comm)];
+	char comm[TASK_COMM_LEN];
 	struct audit_buffer *ab;
 	struct inode *inode;
 
diff --git a/security/lsm_audit.c b/security/lsm_audit.c
index 8f8c29e8c03d..e1e876866c45 100644
--- a/security/lsm_audit.c
+++ b/security/lsm_audit.c
@@ -274,7 +274,7 @@ void audit_log_lsm_data(struct audit_buffer *ab,
 		if (tsk) {
 			pid_t pid = task_tgid_nr(tsk);
 			if (pid) {
-				char tskcomm[sizeof(tsk->comm)];
+				char tskcomm[TASK_COMM_LEN];
 				audit_log_format(ab, " opid=%d ocomm=", pid);
 				strscpy_pad(tskcomm, tsk->comm);
 				audit_log_untrustedstring(ab, tskcomm);
@@ -418,7 +418,7 @@ void audit_log_lsm_data(struct audit_buffer *ab,
 static void dump_common_audit_data(struct audit_buffer *ab,
 				   const struct common_audit_data *a)
 {
-	char comm[sizeof(current->comm)];
+	char comm[TASK_COMM_LEN];
 
 	audit_log_format(ab, " pid=%d comm=", task_tgid_nr(current));
 	strscpy_pad(comm, current->comm);
diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 35a5fa67d6f9..a85729ee6254 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2486,7 +2486,7 @@ static int snd_task_name(struct task_struct *task, char *name, size_t size)
 
 	if (snd_BUG_ON(!task || !name || size < 2))
 		return -EINVAL;
-	for (idx = 0; idx < sizeof(task->comm) && idx + 1 < size; idx++)
+	for (idx = 0; idx < TASK_COMM_LEN && idx + 1 < size; idx++)
 		name[idx] = task->comm[idx];
 	name[idx] = '\0';
 	return 0;

-- 
2.56.1


