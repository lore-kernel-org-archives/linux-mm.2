Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09C3A606A330
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Cwg5s2Az
Received: by kanga.kvack.org (Postfix)
	id 46FDF6B05B7; Sat,  5 Dec 2026 20:39:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 420716B05BA; Sat,  5 Dec 2026 20:39:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35AAF6B05B7; Sat,  5 Dec 2026 20:39:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 026B16B05B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:39:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 84ADB1603AB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:49 +0000 (UTC)
X-FDA: 85511851698.11.FE9191E
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf10.hostedemail.com (Postfix) with ESMTP id BC860C000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:47 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Cwg5s2Az;
	spf=pass (imf10.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796521188;
	b=MsffmTHAyy+J6lqEGsePliD5TdTSjdcVX4vRb6WV3nWZGZFnbs0Gc0j1yGvJHqivLMgvd3
	4qbFSoUE3E8nn08lVlLA9FhalZihyKvRgVMms0u9NsC0DIp5P3o8Gf8zawOrajRG0krLlC
	dnaxG88YbkkV88Owegs8RHRK+BPt1JE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796521188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OAgkjMJqbL4OmHodxsTquQs4F/1rjxf4wWFgbdNoHuI=;
	b=tRGMTtmhOhw4NPvB3lpUBq3O9PmBO4MilusrgF4rZAfnUNA1vDQJzcaYiUIi15hlRuuTDt
	bPBJQowbAf/3/U7zmne28Wp+oiWdDThuhf8lQ0AImvY8NAwI8ju4EKxjTtATmC6sL+tPLv
	RK0Aeg5E62aL7B3NH5fPzrMIujsZoF4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Cwg5s2Az;
	spf=pass (imf10.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=OAgkjMJqbL4OmHodxsTquQs4F/1rjxf4wWFgbdNoHuI=; t=1796521187; x=2111881187; 
	b=Cwg5s2AzvWEuQ9TJV0gZdY+Qe1R4R2+cEA+DxH1HCNaS7MKHfopTg29TKzwxwo3FSo2kxNgimGJ
	HUUB/ztsHic6+zWg9EGCbGVlEVisFIIraoiyQskxphJqNZ0W5J9yO+b++cIxJPJ03UgJJO78S0NFM
	BJ0WsW2aUAb7K7xVXDOfaBnfhWENEtzQb4m6EM/GWgs3IYpG2Lnnb0YPLSaOxRJD51UsllOY9zMbO
	ZHyobnZAgll8+9l8nTqxLgV/6ho61GYZVsm2c8vnm7kyhMBeDCA8rAiMLBDmAYbm9rj1G6hqVzbJx
	J2sM+v6Nfaqx9yzSfEVMLB7lWJ+Qs1xQIL2g==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1E6-00000002awx-1agO;
	Sun, 06 Dec 2026 02:39:42 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Sat, 05 Dec 2026 22:39:17 -0300
Subject: [PATCH v9 3/7] treewide: Prepare for expanding comm length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
In-Reply-To: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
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
X-Stat-Signature: mx3nomtb15bogiqs5rdtb8e3yd8cxfqa
X-Rspam-User:
X-Rspamd-Queue-Id: BC860C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796521187-214050
X-HE-Meta: U2FsdGVkX1+FBOSHGKI3o5lzm6JIb45oqMMDbpcu4992wnfGhKK0dxodwLc3VfnSXeGMrU49zKazir+eAckjt8/KzQ8+nGyJH+OWe/7YegNbVr8Q1kbivX3uSp7FhvGigWFDuK987aE63UWxt4DrB5pVwVeq+xzv/Q/D92Ol1+Yhd63yMwOn1yuGilqsMB4XoyBCo9frrAVxabc7c52Zy6AHMAxgkdytzCFaEanMb9MSpbaSRV6cdU88DDfnCs9uXz6rR6BWGL6l1Uh45dcBwLcTUphUnbmql3HkEFYJO/RfkMs5Fjq0RiD9FQVrYt+qSvmVO2DuqXObF1j6uGvTHK4YdDxDZM4lW2+qEWrrJCfZ41+jAXTz3zuoQbf2GVKhxhFQdFX3Xq31xb5Ch514gq0eKD3xqdjg2xu9EN2xgos8Luw34sbmRAoluiMXArLm9OI+K4QSUSEpXBJgxl+hgN5IE6yLb2cKl86zTfbzsBvEgd4iLZqvtBVVtDd2mb7JQLicDf/R6cx2ibtt8+xNUapReSbVXagTXNRJ8yD/wQ03qfrV6l6m2tDmLjhgKNUlGIJ5Hq6SXO0DlarSiVBdj7sAF3lqA/lFSYGyix6h26DTKazanPooyJrbt/Gik7Ey4jyGHILR9a+kVHK/59rpzdN/3LWjAiiB2owZkXz1/HDogg31Z7SuUOSJ8evOK15TOWtznc9mNZmnOYNzRAc4D9rehisFMRWHAz6ZvUqr8cu+lR5u7nxTMwIqTd+X6vAQzdWcRx1n7vAjYVIu1hlO+CDmTcB1nSnkOy0IpUn7F5ni/f7SQGXwYG2ezjih/6NLBTKj7aJGVNPZQP5z32SRIME6hDAOI2M+0XSpLKMy4/FI3Y3ePxdQSuN5cs566E3G41pwX0/sxhKeYCBhfuuIbWoxkU/ToJbS6F3YDKKiApcPkB2LX6oEDKVp/serQJBWwnBYVhO6pHd0C3nT1kp
 pJgOWt89
 2bDwF+7n/t4ytcvEa5yjsulwy+V1hR57EQh6B7Yebaa71C8RiGQuORUcAFgrqttPaFWtW1+YjAfL0sjZTEK0btrnc6pUuayP/9/YNPLEYSg/Y0jG41nrrJLLWU/fxrtQekvjofPc+O+9CN1pgeH2Vz8dnYtcPxDL84bYHIkqJ8siqHRrEN/H63lpXylxTS02h7TXJFGwJUYhvBS9iBRKNzwjk11P8TzLNCmkRWtgAc1u2wb9djPkvaAYTocAMxP39iWvtDDb3eEfkzTCyULqGBywKJR0M0YpvjE6In36H7sFGSK+cp0woRx7+QVwZ7xJF6wgOc+BZUWKppOKonlZiajoaB+xBkJ7MpfaWxovgMWy99NqpdO1/94Yfb04f0tFxBVTP/U68mqmNYTeG63o8Prh2MVfFrGWOkhatems+jE780Pbi1+JxLYgUe6K/UwAyZQMikS1E5E072x6RxU8BPM5Za3MLn7nOfNvuC0jyRcRpMR1WbDpjAzuczmX40sif2Hrk1u6W12GLyZRHqupOoL/1UAVbv3PHa3TH+94TjXfBCt4U6gWsyB/51g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A lot of code make assumes correctly that current->comm has a length of
TASK_COMM_LEN. Before expanding struct task_struct::comm, prepare the code
to work with only the TASK_COMM_LEN subset of it.

Use the optional size argument for snprintf to make sure the copy will
match the destination size. For strncmps, set the compare to one less byte,
so the compare can work if one string is capped by TASK_COMM_LEN and have
a \n as the final byte, while the other string has a character on this
position.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 drivers/block/drbd/drbd_main.c                      | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c             | 4 ++--
 drivers/gpu/drm/i915/display/intel_display_driver.c | 4 ++--
 drivers/gpu/drm/i915/gem/i915_gem_context.c         | 4 ++--
 drivers/gpu/drm/nouveau/nouveau_chan.c              | 2 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c               | 2 +-
 drivers/gpu/drm/tests/drm_framebuffer_test.c        | 2 +-
 drivers/hwtracing/stm/core.c                        | 2 +-
 kernel/trace/blktrace.c                             | 6 ++++--
 kernel/trace/trace_events_filter.c                  | 2 +-
 net/ipv6/ndisc.c                                    | 2 +-
 11 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 890d1c898f23..c2f4929a1028 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -304,7 +304,7 @@ static int drbd_thread_setup(void *arg)
 	unsigned long flags;
 	int retval;
 
-	snprintf(current->comm, sizeof(current->comm), "drbd_%c_%s",
+	snprintf(current->comm, TASK_COMM_LEN, "drbd_%c_%s",
 		 thi->name[0],
 		 resource->name);
 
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
index 204810a11e46..782d1590e7c6 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -443,8 +443,8 @@ bool intel_display_driver_check_access(struct intel_display *display)
 	    display->access.allowed_task == current)
 		return true;
 
-	snprintf(current_task, sizeof(current_task), "%s[%d]",
-		 current->comm, task_pid_vnr(current));
+	snprintf(current_task, sizeof(current_task), "%.*s[%d]",
+		 TASK_COMM_LEN - 1, current->comm, task_pid_vnr(current));
 
 	if (display->access.allowed_task)
 		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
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
index c7715439964e..387f7596c0a9 100644
--- a/drivers/hwtracing/stm/core.c
+++ b/drivers/hwtracing/stm/core.c
@@ -634,7 +634,7 @@ static ssize_t stm_char_write(struct file *file, const char __user *buf,
 		char comm[sizeof(current->comm)];
 		char *ids[] = { comm, "default", NULL };
 
-		strscpy_pad(comm, current->comm);
+		strscpy_pad(comm, TASK_COMM_LEN);
 
 		err = stm_assign_first_policy(stmf->stm, &stmf->output, ids, 1);
 		/*
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 8cd2520b4c99..edc1377c3e3c 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -214,12 +214,14 @@ static void trace_note_tsk(struct task_struct *tsk)
 {
 	unsigned long flags;
 	struct blk_trace *bt;
+	char comm[TASK_COMM_LEN];
 
 	tsk->btrace_seq = blktrace_seq;
 	raw_spin_lock_irqsave(&running_trace_lock, flags);
 	list_for_each_entry(bt, &running_trace_list, running_list) {
-		trace_note(bt, tsk->pid, BLK_TN_PROCESS, tsk->comm,
-			   sizeof(tsk->comm), 0);
+		strscpy_pad(comm, tsk->comm);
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

-- 
2.56.1


