Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC571606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guFhN6Ak
Received: by kanga.kvack.org (Postfix)
	id D2AFC6B05BE; Sat,  5 Dec 2026 08:13:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D016A6B05BF; Sat,  5 Dec 2026 08:13:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C17866B05C0; Sat,  5 Dec 2026 08:13:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B0716B05BE
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:13:20 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3606080508
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:13:20 +0000 (UTC)
X-FDA: 85509970560.24.F5A934D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 263DF18000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:13:18 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=guFhN6Ak;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796476398;
	b=VjigqdVB35LZghGky7edDaOqTuTxvM26cpNZu6tkPPR2RXReD/r3V2AawnTIZRd1UHcPxn
	JiWu0JMlqQHTWdzzAJuVQaCJjj8kDVvgWLFadpa5GKGK2/8OOWG1yncD+pe5MmKlCxXml4
	xMmqrPNqmKcrJT2ITZe8JI0uXXvL43Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796476398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LXPfI1Q272rtoi7yKEE1dz6V8Yicp0sAfWfj5aH0snY=;
	b=MNpLZsbWnsspHmG7E5h5xFuMGo5ES8ieN10lnfAZAbxeA/uC+NeJypM947BGgMBssqSHPH
	ZHQv/frkXKKFqkamfqII5JHUOvb4zi1yp//GNh5wVpgLm1kviLXQhkASzqcH5g9W6wKbDD
	8R/DuFinvDH+sngAXREzj3KHpaSF59I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=guFhN6Ak;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C5B444731;
	Sat,  5 Dec 2026 13:13:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3D51F00A07;
	Sat,  5 Dec 2026 13:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476397;
	bh=LXPfI1Q272rtoi7yKEE1dz6V8Yicp0sAfWfj5aH0snY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=guFhN6AkmjZqCSvK/b5fVbGr2SC585B4hwfdkFtyFcy4u1BKsR5cq6vaHVGzp7cER
	 L2sG1A0GNHORQ6wZN5gRVXvB0XnD0x5j65G5mBSVMWP+5J9f5IQHCELJKM6RY4dEEm
	 rRCCc5MssJc57ZEmCSa13Q1Jij1DxoG2J5J7HVK/RNmE1GRlZvRUNir94Nkpmcs4wf
	 psGXyVFs/okAURJbEp0iQ4XFy65o0FPdJb7jR9rnv2yGSK12Jg+sAOEXAIaP2lvaOc
	 IAnDvOfzYJoBZ3/A+HjS0bHKiBu8RG3+6tDaM6ug6/NKPuHOwqhBeerAKreb0qzlHl
	 6oADddgW0vCdQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 54DE6780043;
	Sat,  5 Dec 2026 08:13:16 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:13:16 -0500
X-ME-Sender: <xms:7A0UayrKfCyY48Kf5GsndMwQB7TJQH_MLsAlka4Z8Tb1Hb-o6-raGw>
    <xme:7A0Ua7ejCrXGc1LeYltoYl_vKidpZhbE_8xUJzxii6_mxbcudJ5-kP25bd0NougE6
    Fo5qHqI3aZxtSuEHYQzHZD6ee8_GM8NlroRcjqLz060AmGnAhNGKbPt>
X-ME-Proxy-Cause: dmFkZTEsd1M+GZ5rDBTwEIZ8rQm416jL/+bHMYH94OxzkFdUw5DQTQL/lV3FMCnsg8zSrD
    VE8MGU6p6U91FXN8LPPIYOq918fdeweFb4HPEm3r2kKktcBZp6vlajoQKME2qNA3Rb+evH
    KtSDd1rfB5A6GCmcKZq/d57+OEsHoxIz0dhWzk1hSrxvIJ61K6ZSPE1P6TUimm3PEnRYr1
    mwnhBUs977s4Ec9wBHLjHzQaJpDCSLslld7nqJMNNshc4LLMkND9un038QEbIR5SWbhq2U
    iw0dqBsfhsTl2KkE2lrnYYOvk+w0OKS4M0EN9jhrT2xhTWLOXqY1TgYjuSQG9tlcEzNrDS
    AGvpAF1xvNFSanEr71zTuZUzxRJd9UDW8scckCEV4hI5OpmFAtINqVQNcqxHNKIXVbZpbZ
    pjd8EO6nd4Z3iOrnV2yNABjMQ5WAdYdDPZ3o9AnqkQR0HbvX8T4GzyEwDrhlT4/vS9Fp/S
    Nzr71lpE83gAs3I3m1dCcsUc/m/Sb27E7C+japn3vYEkh2gudMa5mJfqFRfKXJ41l34dTy
    n+F2Ncm5ykB5OGWdMK46kqDP/xMHIaghzLFlt+nLayJha/rdOJMvPOh7IGD5I5M9vAFWbZ
    t5WCWR3gfgAE+rk+YMyqTldf4n4/B9odE+AVaHwDiBISwM0IlBSMY3/wq5Bg
X-ME-Proxy: <xmx:7A0Ua3-lXwPLKo9xlgnIbRw4glqDpF83hnalR1nuQDnEZ00SIQeXbA>
    <xmx:7A0Ua-F47q_NH4jzr6d0u-6jeXhhlmcILa0pl1IsdszO09zbm8Wj3A>
    <xmx:7A0UawkfaVKsLEBAAiuMiip_haww5z8uvaj0PUAWScD2jrm-ybezSw>
    <xmx:7A0Ua9cHkEB2JlIfLUZv9w26aBlWX3vr16bySjbwrRGUDsh0VionSA>
    <xmx:7A0Ua2ASy18ZpiOrfmIOjZ1cb55A5uLtUoX2f5VdK-yTqq8AzWKR-pIy>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1B44DF60088; Sat,  5 Dec 2026 08:13:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:55 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-7-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 6/8] drm/amdkfd: fix crashes if a debugged process exits
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: sfqjyybft14zajqrspxryo7wctrcsr7s
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 263DF18000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796476397-737691
X-HE-Meta: U2FsdGVkX1+EcM0YdUarJITiwvdbQ8JdxMfd2xJz66RlIwolkQxJtsy1S7L7U/z1onhMAx7JnHosSy0LPrK9KnK7MVIXpomQ+bDkXK/hC0yVn6PC+lPV10O1v91iGrDISqxUsC4+Ckgq6X+OKPudW8lDhYyGfnGm7sgk9vyL0SLXHemIjUEU2usEAES695JvlVq4PGbeh/uRVA2xoWDuntClCHAuxR1/BJ58DbIfCJ3bq5KO0+kO/Imglup2wCs8z73gP6MCVglSg7w03w/DZEOS4RLlhyg45jtSPSzDh/JLl+UGr3XWQrwWislqTAZEQDbdtktMSeVoUqsRKprnHRnc4mtt5OHi3zKdt0i7NGm5sBMoz+Of3xU5QI7kTAN7rmoTtjPhVVFzBeR47YQV4kXDAXgqkgXvQGuG3iudwzYiJe36VYDs5v/xJsax0ilebRGewptmL4mxOcttvr5x96M6R3Z0E6y46KBNCgnJLZqhJafQCS/VWe8rTVRLYFXuxaxBjg7AbJCu744yaf3U1p+tLvzYLBNEcH4GyslyTyUDzjpRGnG/v5hcXil4Z0TM7gWKe5acL2g4jlYEuUuPEA/oVIrLrPKVRKD5+DcG3K2GkLZL1djUdXgWXaJcjRX2KFZKQjyOtiS47TrATRVhWnTlNwM7F6CiCOP3LLTLld75+G7LVpzSQ6clsTnnReGbMvcHzkjxyXSHmgBwf21O0iCji02x82uQbHAwqlnbw/LCTdDos0TtoCW8iGlwS4lAClFDpfifyxuEesKbgOyCyP6yIKXTtAVpw1mRdZHRFi9pEUTS6zh+rAf+W7dN2gUtvB4DvgcC0QdRG4RONSBhYv+iv/AslV6OD91QRq9Zb5VIBfOobw2ZXON9amnmHKyn3VWhvRennPedIgIszeXJwEuwrFD7aO+kEbNox/bK05QXtog21EVqBWMunt/sDNWxV1Z4mfCii3tcH4V9nKi
 QciVF4uo
 pHhWGsFYP9YfZoEZlQMRC0KaowHQXlzMrpleKPesVDqlb4Ndm+YGAiS5GiNxUOqd7q3Z24u+jIpdyN7K7KrCfRLsntG4ZmoHgTng7KFNHWDWGEXL45Rj2SRLGu2vEF+Nt/+TLaIKFQMlrfXRbM8psLqonEoztLMT90frlKJSIR351G80vQtPdQIBshSqY6CW0bWT5VjPPziKzrpMKhmfpsbi3F8GXrPdmOQdrxZyOK84JJaBMMZdqmBY6ONnfoCssqEHNypT5lpaqfNVwUGqd2QD6HGzcctTqiyjakU/mfvo9AM4jQmXbA1bSNFCdiWlhu+rVVUcaIJVd85knULJzoc3SqbUgG/1Saq0VyaFOcLPU/Gjzw9GWas3iTZXEsuLAQUKMm+zC3teOiBL/qgdTQX0d43ztldWdcoy2QIoiFQFvtNqGuaaMoW+nRiuuNByVpHqK56/MF8bmNcFQBwjab3k2qZ5oCAiDGpJLrokn/OvveVx6tP62SMJhKvLGtwXRyiXc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_create_process() hits a NULL dereference or a use-after-free if a
process exits during a KFD_IOC_DBG_TRAP_ENABLE for it.

It takes a reference on thread->mm, but it and create_process() read the
pointer again:

    kfd_create_process(thread)          thread exits
    ==========================          ============
    mmget_not_zero(thread->mm)
                                        exit_mm()
                                          /* thread->mm = NULL */
    mmput(thread->mm)
      /* NULL dereference */

create_process() takes a reference on the group leader without RCU or a
pid_alive() check:

    create_process(thread)              process exits
    ======================              =============
    leader = thread->group_leader
                                        release_task(leader)
                                          /* freed after a grace period */
    get_task_struct(leader)
      /* use-after-free */

The fix used here is to remember the mm, and to take the leader's reference
under RCU if the thread is still alive.

Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and disable")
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
index 336c66d9c5a73..458637a81f66c 100644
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
+		process->lead_thread = get_task_struct(thread->group_leader);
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


