Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DC6B60A6F4B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/lGEhXC
Received: by kanga.kvack.org (Postfix)
	id AA0B36B05BB; Wed,  9 Dec 2026 09:53:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2ACB6B05BC; Wed,  9 Dec 2026 09:53:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F2916B05BD; Wed,  9 Dec 2026 09:53:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1E2406B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:07 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A19C7120401
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:06 +0000 (UTC)
X-FDA: 85524737172.27.1E8491D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id DF11E14000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:04 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="G/lGEhXC";
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827985;
	b=NSGE8fXQIK85JNVJe6/KhkwBS3GD+eDphWFcrnczZG2744HkVv+gSYFlVFO6ysXqEMtSwf
	X9lngj0Yk2JbSLN2QYMRCgv/EEpfWPZDDdf9c3Lwk+ck9LRtBulxdVpHqU1Q3BRtSdZfbk
	zRuk8Z3K+BDjs7vu0nt3Lhe6klWLN5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827985;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	b=Q+FTHEy/0t2oDLeGtPNgugnzXixqmJLfFvdMe0GmjspdHZNrLPtt/OTmwFYZMcHjJIUbJs
	mY/mRBdHl4mtHIIjW3LxRSFWCemoc/QUE2vxb5KONygM4c9vLBuDYqYlEgeDsGF8JBqGxM
	CtLS0ldnZzYik3oY5ll1PlApMRAfSOs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="G/lGEhXC";
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 571F9624C8;
	Wed,  9 Dec 2026 14:53:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F961F00A10;
	Wed,  9 Dec 2026 14:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827984;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G/lGEhXCrhfAXhlLYjFNw4mDsAd0ElTblNmrhtKBzm/yhi4iIL1LMVcNvZFoLqBmY
	 xf9QOZjAGLAgyvAY9v2cmTjWfLp/ppXZk4Fhf0IXAjB6R0/ZyG5aFB5u+5jg0N1icu
	 l3hacdxwvO/mOIrDVK7KFEPecmBxYMVWjtHZ8BZn+IOv6k5gMeVDO8yElHEI75Mfjm
	 iANuuoZ8bWBUH/Hj9wsvAL9+zBQ+DbBrwxPbXFgeP0nUotrTlwcfHcQ6uGyQex/F+F
	 i9vznnZXZdDoZHsdQ7agkHkaLjDFCDl2AMG8ajrm4c/Ue6sb1NJ8fNjuS+nOlKoiVL
	 ALWrqPVSrTHHw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:46 +0100
Subject: [PATCH RFC v3 03/26] perf: copy counter values after dropping
 ctx->mutex
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-3-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6310; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jCC9Ssmug/rdXrHvQ2/SkKHZciwuTr5yLbo6MUQaKDI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsX2b9vwAutbuiyyxnc4ZQPtWZYoaqZS5tlz
 OkP25NK/haJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrFwAKCRCOsFbVPuyx
 LcA1EADAdwb0fZ9bBisdH4riY26ym3+NFFc/oHnRjENBwpk6xIT2qs7yO2MWTa+PyIbru6R/gH8
 EXF7j5+egXuKQ38OT+Zjemy2kVvY4xb/DhyC5mk3cmjNfbbT6JcPujfTXsrJmrEBfXiCrNx79v7
 3VHJAvZvOIkgZG6xTctRmUBhkHmMzQTu7ppq2oO23JvmPcv00SU0ZnBv7RshRqDxyprIYR6o8J3
 mtF6JhReHUZS+V5JFJsifQTNtC4XnZVqYTKQny5iQuwJpqTmdYgFgqBbWLxlaNHrDeLP7DGSg2s
 kz7upMupNUWPp6f7M5rcif4n+N6q5j3l8LP7adzGjYituU4V6kACgmZei6RmVfgMP9LHyB5oUj2
 z723xEznrbzZLq/rykkooTxX28HFoRiZeiuP5q23t6iUdGkv9cFPsmLF4sfVQEkf6QOactpq2hD
 epvw6eUhromOa32qwhWIJj+TUpnLfP/usk+2pzpOrOsynCmjpJ65305JzBGAR6qkNrI3c09cWbw
 Icdqp+E7e1cc6VrAZYkEl0ILAFTTxpSMZF3pfkNJwuW/EmhGnTf7FZvGxPE1PRJ/tGz2AT1YOmo
 U5y6mEWsuIORs125rA+LntPRSR3Wt0/1GZTHsTLF343YMgwsyGdP2WN1ah7+S30ZFpz1yxJHm3+
 KsC+4nLqC2Hs+cA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: jehmrf8sq1tprm9b1h3qqjgwmyzgmc3n
X-Rspam-User:
X-Rspamd-Queue-Id: DF11E14000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796827984-985460
X-HE-Meta: U2FsdGVkX18UPzU9IFuzXS1LCiwxgpJC5rwpPWck43mDTxbfzJ2UyVGdHvxflUuwGy2tM49PMz/y0tCczxaOukzovpa/vmc9OXYwgeDbYV9Hjk49TtGaT2Qqyl91DI7x8fs2udsk7BhALnFSbR8UEVZUbkaRrKn7t26rm+HjHaauSQ6OLwgs3XOKXwzYSMQNSuuxrhsbRuP8NzjerNDskmJ1b0nbpVH9HOuevVF6l3ZccmcCjFN315ZJpBDL0e27sUyMFo/jG9QOPbQRFMPtVsi/nhT51gOZAqSOfHbQW3ZqvHSE5Ozis+UszgXgYCgr7QTcwm0qyECp3tK131qJcdx404jIduWiFCR4dHw0V19GBG7EFVeZQIKlgtQR+Q4XvcPr5esZuUTlRCLMyDGv+wEf0hnaGEO0D7eT19UbvZCP/25Akhc+wJZp9aq14KYKF28E6zeY2SrNobwMThM5mx181o3Pe+f6JYHAMlr/a7BtibytuOwWNc6mUZ3p4pQZxVqYw9emNte+z0h8026q/udBOXiqUiZgCOcHB2D14qpuapEdspt02fWsbKUPcGnm4icldst9G+6XuEFpBLng/zjqJ97yavA5ZV1VTZwKIY09BHH0PljkEyOQKpRYdNUWLWLwUdU/VtwwT1BbL7OOTMZ2fbpsJMvzPrmZfNfzqpTk9UwkSfAX94mYfejii5e0QXOiYsPv/CRyd6KoCPh6+z2fBGW9CIdd2/uaj4VUMqB0bf2qO1E2NDdmKKaEzA/TAaba4pEMIxp5xkweofNLnrpymoW7P0vnF2NjPjV6SGDk0M95XTmL9JwUZfcy+XCBXfHzEDpM+bXeZNUw98u6NccxbL4I70ygfrpsNB1exHLxZKOq9JGlQdBLtPhjc0V+okx1xPDn/cMuq45ahVJGMrsFxYQBuSn4RRHWWSeVSBUaElABwVXPZaymTY3iXbzJbECK0zpfiCaMk0DUpsw
 xYiuCzjA
 /O/pClRy/EiZJnUOtowoSb8LgUYLfDDMp0366aNMC1P10nFfcmF4aM+fkQ2rK+GEzPBs5nflmmFcadZRKqZfTmvhtwolTJRdZpuO4iuspJWwWmeNq11qFAR8OoQ2s0M/alZAqIz3A7LIhnP5NYfRhyEn+gnciaxf9cC6OV+Oe1dS+nYJa5FKncQ8n6IzN4njWAERbuBqazO5xaftqYkHJx8Aa/C0xQtwQ0Ffx++fiTpG6zrvCDy+4j9rLInAT/qytaZpbr6Ch6k9bF3dZVYwLxAINGm2Got7/EBX0vv9mW06u5WmYu6Eeas6n39vlw8WDqOyuXsAp2VstY5VZkquQOyb37dNjG+wKg4jItTXip/M3UVunP/wNSsHaGk6qzsp7wS55354T34pcrDdc9G0zeBgSf8k2AL+PTxXfvTXzz/YgyoLd/WocYH6Q2UCAzME9iPfKDb6oYBPILnCt5n2bqlpTHbh+2JolBsmHc1MfHNAjoKH/0sr3yHKUeg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

perf_read() copies the values to userspace with the mutex of the
event's context held. If that faults the mutex is held for as long as
the fault takes. With a buffer in a mapping of a file on a FUSE
filesystem or in a range registered with userfaultfd it's the caller who
decides how long that is:

  locks held by perf-reader/212:
   #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360

Since commit 2e498d0a74e5 ("perf: Add support for event removal on
exec") perf_event_exec() takes that mutex whenever the task has a perf
context. And begin_new_exec() calls it with exec_update_lock held. So an
exec of the task the event counts for hangs past the point of no return
until the fault is resolved. It can't be killed either:

  locks held by exec-task/211:
   #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
   #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40

  task:exec-task       state:D pid:211
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   __mutex_lock+0x6d7/0x2700
   perf_event_exec+0x17e/0xe40
   begin_new_exec+0x1c1e/0x2df0
   load_elf_binary+0x340/0x4af0
   bprm_execve+0x772/0x1400
   do_execveat_common.isra.0+0x3d9/0x540
   __x64_sys_execve+0x8c/0xc0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

And everyone who needs the exec_update_lock of the task waits with it.
Since commit 6650527444da ("proc: protect ptrace_may_access() with
exec_update_lock (part 1)") that includes a read of /proc/<pid>/stat:

  task:stat-reader     state:D pid:214
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x5cc/0x10c0
   down_read_killable+0xf1/0x5f0
   do_task_stat+0x13b/0x2870
   proc_single_show+0x110/0x1d0
   seq_read_iter+0x2e4/0x1280
   seq_read+0x29b/0x550
   vfs_read+0x171/0xb20
   ksys_read+0x111/0x250
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

The values are gathered in a kernel buffer anyway. So hand that buffer
to perf_read() and copy it out after the mutex has been dropped. What a
read returns goes into a struct on the stack of perf_read() that the
helpers fill in.

Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae4..45b160eef6f6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6196,8 +6196,15 @@ static int __perf_read_group_add(struct perf_event *leader,
 	return ret;
 }
 
-static int perf_read_group(struct perf_event *event,
-				   u64 read_format, char __user *buf)
+/* What a read of an event returns, filled in with ctx->mutex held. */
+struct perf_read_buf {
+	size_t	count;		/* room in the buffer of the reader */
+	u64	values[5];	/* a single event */
+	u64	*group_values;	/* PERF_FORMAT_GROUP, allocated */
+};
+
+static int perf_read_group(struct perf_event *event, u64 read_format,
+			   struct perf_read_buf *rb)
 {
 	struct perf_event *leader = event->group_leader, *child;
 	struct perf_event_context *ctx = leader->ctx;
@@ -6226,23 +6233,20 @@ static int perf_read_group(struct perf_event *event,
 
 	mutex_unlock(&leader->child_mutex);
 
-	ret = event->read_size;
-	if (copy_to_user(buf, values, event->read_size))
-		ret = -EFAULT;
-	goto out;
+	rb->group_values = values;
+	return event->read_size;
 
 unlock:
 	mutex_unlock(&leader->child_mutex);
-out:
 	kfree(values);
 	return ret;
 }
 
-static int perf_read_one(struct perf_event *event,
-				 u64 read_format, char __user *buf)
+static int perf_read_one(struct perf_event *event, u64 read_format,
+			 struct perf_read_buf *rb)
 {
 	u64 enabled, running;
-	u64 values[5];
+	u64 *values = rb->values;
 	int n = 0;
 
 	values[n++] = __perf_event_read_value(event, &enabled, &running);
@@ -6255,9 +6259,6 @@ static int perf_read_one(struct perf_event *event,
 	if (read_format & PERF_FORMAT_LOST)
 		values[n++] = atomic64_read(&event->lost_samples);
 
-	if (copy_to_user(buf, values, n * sizeof(u64)))
-		return -EFAULT;
-
 	return n * sizeof(u64);
 }
 
@@ -6278,7 +6279,7 @@ static bool is_event_hup(struct perf_event *event)
  * Read the performance event - simple non blocking version for now
  */
 static ssize_t
-__perf_read(struct perf_event *event, char __user *buf, size_t count)
+__perf_read(struct perf_event *event, struct perf_read_buf *rb)
 {
 	u64 read_format = event->attr.read_format;
 	int ret;
@@ -6291,14 +6292,14 @@ __perf_read(struct perf_event *event, char __user *buf, size_t count)
 	if (event->state == PERF_EVENT_STATE_ERROR)
 		return 0;
 
-	if (count < event->read_size)
+	if (rb->count < event->read_size)
 		return -ENOSPC;
 
 	WARN_ON_ONCE(event->ctx->parent_ctx);
 	if (read_format & PERF_FORMAT_GROUP)
-		ret = perf_read_group(event, read_format, buf);
+		ret = perf_read_group(event, read_format, rb);
 	else
-		ret = perf_read_one(event, read_format, buf);
+		ret = perf_read_one(event, read_format, rb);
 
 	return ret;
 }
@@ -6307,6 +6308,7 @@ static ssize_t
 perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
 {
 	struct perf_event *event = file->private_data;
+	struct perf_read_buf rb = { .count = count };
 	struct perf_event_context *ctx;
 	int ret;
 
@@ -6315,9 +6317,14 @@ perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
 		return ret;
 
 	ctx = perf_event_ctx_lock(event);
-	ret = __perf_read(event, buf, count);
+	ret = __perf_read(event, &rb);
 	perf_event_ctx_unlock(event, ctx);
 
+	/* The copy can sleep in a page fault. Don't hold ctx->mutex for it. */
+	if (ret > 0 && copy_to_user(buf, rb.group_values ?: rb.values, ret))
+		ret = -EFAULT;
+
+	kfree(rb.group_values);
 	return ret;
 }
 

-- 
2.53.0


