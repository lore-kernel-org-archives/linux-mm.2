Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C6DF606A33E
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnDz7ixZ
Received: by kanga.kvack.org (Postfix)
	id 594276B05BC; Tue,  8 Dec 2026 16:28:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56B606B05BD; Tue,  8 Dec 2026 16:28:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 481A16B05BE; Tue,  8 Dec 2026 16:28:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D2A706B05BC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:28:52 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5DDDF40219
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:52 +0000 (UTC)
X-FDA: 85522105704.06.248CA74
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4E64380005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DnDz7ixZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765330;
	b=WhNmTj9Eqo5JVCLgQss2+S26rDn04gvkjBreQ23HlRzzZHJG7ASpZgDLKzvbh0uhECu/G/
	OjIrRR2JdM6/y9F2lpgg7BeUBtPiqhNiv40aJOxMYu5bk7eEHklPEfpVXooTf+rkRJKl02
	b+eO66KBxBIkSqpM+ZFsHqBeBeaDGdM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4E+yOT7olVtqIgXQDXMtz4rcKzwKUdkYnZ1SvjarslA=;
	b=IlPsPCqqYd9XXy/hkYa0JShUcxR/u3I4S/DaOaZEyN1HG0vTIRdCOx60Jupd9Um06YZtJ6
	qFNOXEwF16TUFcB+Zin5QdCifoxy4fpxPJQ3euOia/NaMbAjQy1dPTbiqushDlc5VHD0nY
	lcNc1K8rZuHYCSE8ggra8EJE4/sLMQ0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DnDz7ixZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E17E41253;
	Tue,  8 Dec 2026 21:28:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBD01F00A14;
	Tue,  8 Dec 2026 21:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765329;
	bh=4E+yOT7olVtqIgXQDXMtz4rcKzwKUdkYnZ1SvjarslA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=DnDz7ixZ8vR5aFTD3mNR+pC3vCrVb8lv/U7WnhG9kilLLh9GG3LKHv4Z4Sgo3tdgS
	 AupLWJrr56aYqIMVAUwFjvep28NXHFU8s+j+xjdnWSdZn5E9pvyT8eJ7QrDERRS4eu
	 AJA9eYYgy65MKHiHEZbGsm+J61N/a3aacy93XfGh71S92QjoDy3BpggwjzmMcpq+To
	 9lVKvyPKXSy16YggQ4hvwJygfKyIIC74dZqj1yIob0yTq7NEiNrHgc7XejnhGLTNir
	 +gtBqli1fR4TrSHJm2alGRyvO/FzWzC9Cnj2VAN+mkGkbv4vf/2aY/GU2NPxi5fwWz
	 NLoBwpOVcKXzQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 6CEEC780043;
	Tue,  8 Dec 2026 16:28:48 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:48 -0500
X-ME-Sender: <xms:kHYYa3HkFhTu3G2v-2Dj9hIwHNn06IqOUMzxqU3rjemO9cpSZ0RDmQ>
    <xme:kHYYa_Kdt5DQ4wsnl8By5L07gVrBNC9tBopF0JTlcVi2ymJ-FIRUIu8e2ATKlEz9D
    qK_IDmKKeRgHq8FUnVAfcYI61Fx4hrsZNJ3nqhafMzWtp7hvlM2pMU>
X-ME-Proxy-Cause: dmFkZTGTGvKXT5llskpu9+++uWaRiaHMh0+hzOKgs917Ia7xhr2i0cWJEcZ3ZJr/Bpjh6P
    u9teW/TBwxGGNeixBK4h/zMf+mFHfVqEQa6MW8Vt2yaeD40xjE06QFQULRwKKMB/SAHLw1
    7iM3WL1UPMuMZMfZbDqaE77V9Bpg4RcANN0MYkcBvokMVaacCafAM+mwV37DAg0JuRijsC
    mMMVcxLfc3WXyMWHTS5aFcNu6pdWSWZvewzR54tELNd8g7CrfnO2UkFx8QbKEGgSMnwHHh
    e2A1wcnjbeQFFKldj0/F8j+o/85psKRwObH0PHeAkuHPPAvEN+ZH8evOzv6Jq+8asH4tUc
    ujgxi3tS23jgTlHD007hKu/tuE7o65ME9KgL2XqYyVIIkCje0IueyMZkO8wKfWdZ+vflgY
    9/qV3awLVRQab5okng+DyUoCSYRWtw3uOm4MfCmYrSIw3n8KaaGZ16omBQ/bvAs4FZGo81
    H92MmJVDCbyExgZR7RNdCtTt2nPK6jkksUl8fW+EClTsm8SyCaVHzBAUZwFT1j8fXTo0IG
    xWHpMwRDt/UaBMfqGhWZlVDZElJ848/LssuzY110I532OOmSGCrlRTCDsnVAmQG7WFrwan
    qrrEd/oeUhhertKIU+SmorpjOvsdPaqC3YKzoAd3i/8QELSu5FsrQI+FgecA
X-ME-Proxy: <xmx:kHYYa9Tor4OLxz9V2MxdPfdZSIZvNak-4r9Pn7COyjJS3ShEzMzjbw>
    <xmx:kHYYa3ij99k0ZmXu_e1REvNdM635Bd9AgkVOyuRyo1CKT5BTqN0JAg>
    <xmx:kHYYa7uZszuo1QM7gJAIuVolpenJ6VsWRqYWtQJCitnZ78h1Q3njjw>
    <xmx:kHYYa84Mme_c-BF8D0Yi9kldLqn8od2OKUqcqwqRGCbTNLVh9fQdEA>
    <xmx:kHYYa1rKZdJEcb0jo52PjAlF6NrE99ufMdNpP1JmKPbaT5o4UqAD4mMn>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1A6E6F60088; Tue,  8 Dec 2026 16:28:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:28:27 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-5-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 4/7] drm/amdkfd: fix exit races in kfd_create_process()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4E64380005
X-Stat-Signature: uqeqbo9atu5erhqhhi6fdqjgcz9u31w7
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796765330-702117
X-HE-Meta: U2FsdGVkX1+io7g6Xt7r8K+XVhSYCvJshsgIPIlIL5mYrLXdisJd37HC5Y0jnASlSPtWwPQ+4LDLaw7CAHRW008WXTY0Kvav88yrhh+x9HItiV2a0QpWaVWz9RnaI0kcPZiVLboHUIzZSMsR1Kwtc8qF9TgYJvlrEwI4O15tGPOLmLS98TxhIP1jWA2DiwZv/CbeSpVLVicwFhn/NkDbfbleis3yu1FM6OIibEIYMJP79sjyN3wKw9ivr60GhyYadAp3MZfDFShspTwrfgPeIlvTDyyx2aiT31JF3bdiu5GB0CmssHl3sHbwAQc4NlNeW9ul23uaA+RRTTdVZk+qPFq28+pt5LXRH56e0hcgUL0R4IYzcJBf70XFY/WRjK/LaiPGnNKkModJ5AHg+8bHIebkb08ufaiYhBVvmzdFZnshZdL9+PZM2XFOMw5X7HWr9g8LoVQ33Mnqw0a+Ief/LAXFRZsDs/7v5cB0AMGsTg98W4GM4ZxXnS3bpkfnZi6vQpnniEErCQHjp/Ki5wQKMhB7wYR0ygX1RbSbSa60KclPbkL7ci25+yJVk+6sr75f1+mdlgbfBqjfVpGREhp0WODj1WeH64X/xxl7s+eZpAdGHDnoLOeCWo7YwR4v3HuLfgHFqATVXQuZogSFAPcqilRn14ODoqPcfmoYwO6vKG+/8/wQEuaSGpT0ZbU3FrHoQmhMjH2X5g22eYJPQGx54OBwhh8Jddkn1yOqLBbvADwgIstEUtLHf049SaCe/MLqjuw1T9phqkJ5v5/5pzY0YwedYv4ptaACLy5+HfKUKGfkjYQ4JjAYObmX14wlQ4WDOz/tWX77L/VvUuqWkoVT6Q8VNaDLsHU+G7ObosxvJ4JC7Nt/brgP59i43z41dn28aj4AqY3X2ak+nsY4zwYekLjUtJ1+Sibbc5aMQHzm5chQSWnHgS7rLj5HXY2Ei8ZIKEVAQr9L5gHu71ePDh/
 mO5+c93k
 39fm6kS9PXxaysEhBfZd87xVKO4toR+/Vl8rwaIRlCCYZWrnZ9AcxqMdvzS4mZU6APqI6LidAe4V4NueHWOJNxnHc4zJoBDTYU0avNgu71rrJWlDAS1UQkLJdXuEXDnHXvOH1IeA+8PVSKmn+LcO0Em2cXZkgvSdvI9dfUk1yuxgxMpsW5irN78WP4m1W3L9FvE7Nrjfc+zK/luF4Lbyoa4Tams91KBFdyL6Qx61Jcc0vk4NlzyjUtfrv8RToA7lVYZGaES/93p0WWB56puNJVqyrNxwBopKQM3CX1nTuv6fa/mqHr0lrPJFoMPIfdMWAf9dDZ/J5jN9AdfhbQfhiOZae6cAy+NGBTyhw1p676KMI1NCgfGVhdTUA2GZb5Eyl99g3Bh6RROKLaJAThCMl/7LzqrSzoB3fme9MRWkQv2WcH/twEgsDL3mRPgIgawVKnj8a0mH9G3j36joQcUoWlwSNIET0Vf76tLuHX+TJxVjWRMBDFnw+kMr1cojez8loq8RPRZmObSQxX9ARwJu9pisTefi9zKVNmkM48MCWM/zwauVGGlpxzrrBLaJQPxdYVGoWANCoIJwA88o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFD_IOC_DBG_TRAP_ENABLE causes a use-after-free or an oops if the
debugged process exits at the same time.

create_process() takes a reference on the debugged thread's group
leader. But nothing keeps the leader once that thread has been reaped,
so it may already have been freed. kfd_create_process() also reads the
thread's mm several times, although an exiting thread sets it to NULL.

The fix used here is to read the leader and the mm only once, and to
take a reference before they can go away.

Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and disable")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |  2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  3 ++-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 33 +++++++++++++++---------
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 3984b2c3bf45d..a46a4e498ac51 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3363,7 +3363,7 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
 		return -EINVAL;
 	}
 
-	process = create_process(current, false);
+	process = create_process(current, current->mm, false);
 	if (IS_ERR(process)) {
 		mutex_unlock(&kfd_processes_mutex);
 		return PTR_ERR(process);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 70d67f9d8cd75..e70d47ec8617d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1113,7 +1113,8 @@ struct amdkfd_ioctl_desc {
 };
 bool kfd_dev_is_large_bar(struct kfd_node *dev);
 
-struct kfd_process *create_process(const struct task_struct *thread, bool primary);
+struct kfd_process *create_process(const struct task_struct *thread,
+				   struct mm_struct *mm, bool primary);
 int kfd_process_create_wq(void);
 void kfd_process_destroy_wq(void);
 void kfd_cleanup_processes(void);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 336c66d9c5a73..6d35dd7db4c6f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -66,8 +66,6 @@ static struct workqueue_struct *kfd_process_wq;
  */
 static struct workqueue_struct *kfd_restore_wq;
 
-static struct kfd_process *find_process(const struct task_struct *thread,
-					bool ref);
 static void kfd_process_ref_release(struct kref *ref);
 
 static void evict_process_worker(struct work_struct *work);
@@ -966,9 +964,11 @@ static void kfd_process_free_id(struct kfd_process *process)
 struct kfd_process *kfd_create_process(struct task_struct *thread)
 {
 	struct kfd_process *process;
+	struct mm_struct *mm;
 	int ret;
 
-	if (!(thread->mm && mmget_not_zero(thread->mm)))
+	mm = get_task_mm(thread);
+	if (!mm)
 		return ERR_PTR(-EINVAL);
 
 	/* If the process just called exec(3), it is possible that the
@@ -999,13 +999,13 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 	}
 
 	/* A prior open of /dev/kfd could have already created the process.
-	 * find_process will increase process kref in this case
+	 * kfd_lookup_process_by_mm will increase process kref in this case
 	 */
-	process = find_process(thread, true);
+	process = kfd_lookup_process_by_mm(mm);
 	if (process) {
 		pr_debug("Process already found\n");
 	} else {
-		process = create_process(thread, true);
+		process = create_process(thread, mm, true);
 		if (IS_ERR(process))
 			goto out;
 
@@ -1025,7 +1025,7 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 	}
 out:
 	mutex_unlock(&kfd_processes_mutex);
-	mmput(thread->mm);
+	mmput(mm);
 
 	return process;
 }
@@ -1680,7 +1680,8 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
  * On return the kfd_process is fully operational and will be freed when the
  * mm is released
  */
-struct kfd_process *create_process(const struct task_struct *thread, bool primary)
+struct kfd_process *create_process(const struct task_struct *thread,
+				   struct mm_struct *mm, bool primary)
 {
 	struct kfd_process *process;
 	struct mmu_notifier *mn;
@@ -1692,13 +1693,20 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 
 	kref_init(&process->ref);
 	mutex_init(&process->mutex);
-	process->mm = thread->mm;
-	process->lead_thread = thread->group_leader;
+	process->mm = mm;
 	/*
 	 * Take the reference on the lead thread before the process can be
 	 * released through kfd_process_wq_release(), which drops it again.
+	 * A process that's being debugged can exit meanwhile.
 	 */
-	get_task_struct(process->lead_thread);
+	rcu_read_lock();
+	if (pid_alive(thread))
+		process->lead_thread = get_task_struct(READ_ONCE(thread->group_leader));
+	rcu_read_unlock();
+	if (!process->lead_thread) {
+		err = -ESRCH;
+		goto err_lead_thread;
+	}
 	process->n_pdds = 0;
 	process->queues_paused = false;
 
@@ -1816,8 +1824,9 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 err_process_pqm_init:
 	kfd_event_free_process(process);
 err_event_init:
-	mutex_destroy(&process->mutex);
 	put_task_struct(process->lead_thread);
+err_lead_thread:
+	mutex_destroy(&process->mutex);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);


