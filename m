Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA74F606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+5ZzmoH
Received: by kanga.kvack.org (Postfix)
	id 23C276B05D3; Mon,  7 Dec 2026 16:47:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ECA26B05D4; Mon,  7 Dec 2026 16:47:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1024C6B05D5; Mon,  7 Dec 2026 16:47:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 951926B05D3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:03 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BE8D11A09FC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:02 +0000 (UTC)
X-FDA: 85518522684.18.1B1E53B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id ACFB2A000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:47:00 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P+5ZzmoH;
	spf=pass (imf25.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796680020;
	b=keltd7s6NUjj98VZwPkJXqW3VP648ES/CWnYFxvt/Kra2ZgxIPddjq2osCkLEtqsdyxg4v
	fmQsNzC23StNAKDv+ybwWC4wFnAem/L+9ihVhz+zJ0O8BZSK81y0IG30Pt7ULE0/DpFujk
	WzsPDhXAMMh0dGDl2pUBGr17yBQLhpk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796680020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XCcC33EISWB60rf3w0cFZ9tWEedCayvKT8d5OE2JzhQ=;
	b=iF/NdXk+3xbPDi829bX1yC/ajnGtkfadFKLV9mtwX7q1Bsf1pOOsjlO6JFlrB//LFNUZes
	1QjaVPGHGTsMIDqKIUH2oLfnkHtI5YAu75Y1z9epYMqMoyYoxp3JVwU+nRDVBajyJxXitu
	gl6Nx8ViFkOplQT9PFiaCvc/oDwXKJg=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P+5ZzmoH;
	spf=pass (imf25.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06C564454F;
	Mon,  7 Dec 2026 21:47:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EFA31F00A07;
	Mon,  7 Dec 2026 21:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680019;
	bh=XCcC33EISWB60rf3w0cFZ9tWEedCayvKT8d5OE2JzhQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=P+5ZzmoHvQqDxVw3C4HuR6tc4bGwAV5chucTL3+qa1i2D84V5ry6OfzXW5KqFyeQN
	 n26VcIgunx456AjXS0wfbaPJT9/Amen0ZsyIX0XUYjGkkzugIIBDGkJAKlPivAw628
	 A8uRMfZhTGui0DB4lcqjDNZeqkGV80fEBMy4diSLnSBtLwP5gRD79rXjB+6f9CnQhw
	 eu8kSKgUrke3DxCNQZUpkMYNY9NFgyWYkEDMnwpGvoSIfd3QQrOW+3nbIqdF6WJAbP
	 18PmqnBXgvt/WmNQ98gUV49JKB1IaoPc9UHRqAA+3SCsCm8JtJwSHw1D/P8Wro666t
	 4hn7yXndSrsbw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id E6DEE780043;
	Mon,  7 Dec 2026 16:46:58 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:46:58 -0500
X-ME-Sender: <xms:UikXa4qtwewlELho0SR7Npb3-mywqCSac4Rljl2LRifDP3zasYPUyw>
    <xme:UikXa5ezJ1MRgvDAfxKyLWE1SA1mGdlhYL22G3H0tRVGKqBrWwsO5-R00zACa-wb8
    WEPWyyXU3NHT56CD8bhHSeYhJaaPJohaeAn8OFhj4iF6eH8Jgv4Kik>
X-ME-Proxy-Cause: dmFkZTGvYDCLKBtI91mmf8Yg26fdGKK9xnKIvHlEqjQPuGbpNZsNghePvoKRuFrzUeQ6XZ
    MNc9MDqq/HJ7P7WA8ALT251kF757bQwppSvOLQLk6SfFqeNr9YE7zoyfM6sCiYaRGyqtaZ
    QeKSezSGGP6UNSqHQSRH4P9RxjnGKLWml0DN4Uz1Icfi/Lg+UnvsCC8hoT5ceI1BZE1n5S
    jfZRbpP5MuzJH13ybPsG/sNfRl/tKlTJOTSpbiubwoqfFgq9Qa2ghn751X1/BsezfvfDLj
    TYU/9uWl4LKOUT+/Sr2SVsi6SJPyrRKaamm9cIth0pQKknR0rFEP1uGWVOUT8xt+9lMisv
    ArlM73OFd4hg5vRm8RibGDNgGvZStfrNUlr/zxUpjZc9qE1QGdjCLlTAT2+YMm+GyQ6TCK
    I6bL8ztornLj60hSjf5LDM/Krn3STpwIF+2h83/yGcoUPmDh0f8CNEFDNK7SE4L88Idzrs
    XeLqL+3LDbsdMnbQqOlq5Pp+SVJlnI0AquHe6Xj3Y/Ebkodp86yu8rrC0zOVAyV6sL8JNi
    REODg++HLFYbS6Y6CXYq2Q3iNhUnKOwtTbEJhHL8D7xiB6xXZtX7UzwEw2URjsRnm/nyYo
    0qlfq7umCR8mu/E0IhKWbtE9CfbYCD4sgh0Hd9QmYSQOjemvDJDXxx9eoKcg
X-ME-Proxy: <xmx:UikXax3AigYaMJJw_eMaJZB12eRrl4Q1soo3iuBUuiuPhW5d81Fz5Q>
    <xmx:UikXa_wJL-DDmZ-pgk4rENBUWdsKuOLJkxnRH009wBEZcsPSzlQGkw>
    <xmx:UikXa3s-7rjQPN2GNktjNm63EWCmcz6YqIgydBvfZRqxpO853fOKEQ>
    <xmx:UikXawNfyeeCWhL0jHsOz288ooiVQwXYeFGDYwtfCILtGuyYmBu-DQ>
    <xmx:UikXa_yV8SOZY0CiVQFyDnpyqAtH0jMqG3uDdnTYkgnCYA4dCyNraz9D>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B4EBAF60088; Mon,  7 Dec 2026 16:46:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AIz4UmlSrrao
Date: Mon, 07 Dec 2026 16:46:38 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org, mason@kernel.org
Message-Id: <20261207195925.14861-5-mason@kernel.org>
In-Reply-To: <20261207195925.14861-1-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
Subject: [PATCH v3 4/7] drm/amdkfd: fix exit races in kfd_create_process()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: ACFB2A000F
X-Rspam-User:
X-Stat-Signature: qg7a9xnd9xehhswkny31hbp3uerngfsg
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796680020-572444
X-HE-Meta: U2FsdGVkX19dZ0H2MnXSGXm/YrTqKS/NbGoanqg5/041HDK//1VQvVqOSjA2W/5DI97R8DzyGvraFjqH7eGytpbIgoyrmBfPm6b4MkMYlYN5Fz1VY4i4oMy/CBcDcMlMwgeqO2kvfIBlIS4kDywXrrd1uS2Z3NiaXErdMYeU9kR0AYf7KYMqEwGjMdCz1JSvhhqngHWL1Kqhp6m4UTDSWyx8hJE7/w+uxmpf1OTEcW2DRfeoELGf45jCKB9blpVRR4htmkIdDLJUpVH6BP5yCFvZpzL/p/m7SqRaMz2cLdkenmViE5R6+698NnC3/JeUXqsT9joVIuDExzHJ91HiXV6mUvLNkra7/x5093beC1lYUMqlVRsTKse/wpTttTu7zF07nse+MTyx2bF6OKfHie/AU7DEMcxCrM65SfBBYsjwQWE4nevxHBlHh0so/BNLqBv2Qv58ZtdH5uSSWXQ8MhuWOSvmdpiL0JLR7k+lDV92GYOIV8dOWlmiAGJblvtZRMKFCFTuJ50ZLCDLCvZO6iSUFuac1L1yHEdxqTa5R7mGK2xJm6/zx5CXSfhzlPvQNEmBlXa+PbSFJE77Q4HNM0NKDsgq+mddKUFgsdVKcXUqdIZTpXuRTdLyr6SvPis7q3Xq/khX4FCC92ZWs5vGbUlPBCUwLokPxxoG59vRxWUrZi29s4sigY3eH0nyiakQoKC3RyuIcmg75kN9z9Fy3axk55F3O/Ad3W9eJ3LqOF/h34TmCqPuiLlSuNkkw0iR6uwS9lYi31P48kPpd/3amW+wwljtypmi0MQS5N8mLmkaOH/+1seS2P48TYkC7ioWdFbiYkeF+KNN9ht2iZIruQ8DWO4zd7vhVclqY+uEl6roHLqZf7/K3K5FWIUyBBgKBLHJ86xnXXiHw23s8QiZI0FJN4mX5Mcj6GSkzhDExwXVahu4hj/pcq3xAJDMMl1bnHrORxxuyOMIEv16dFP
 NdS462Ld
 rNqnPoiML6nofzPAQWUZv9tmw2PDJerSeQhtHBn3fJq10fyTijNEHTlseCf77dKo6ApSTsw+tdfFw240bCzgZmTtSFO6xRp/lRnq0obZ/GD/N+mrEj0yKieFiECPgvSV1IcKY+tqTMX6qftSvR89tsfINgnQlj1UAm1YxLnZeUnVMnNc67TM7o16NFFnP8v+UpO37Rzq0+TwcarCKIAOIQXzVhmwlCkIce6o0gBiWOgmgr1MFR+4Lszk3HOINlDLvZhMxeWK3M8Sh3+kWoe44jUUCnjVYgtN+9frxi7Mi/jKktSxN5Szn+Cc0bkcNcf+Y4qlAJD1TQpR5dGW/JjDVXDVd3p+PoMgsael0HyxbgwbqEtWM0W0VAn11mWhJAYmY+AuzRUkdbsp/iu9pzOBvfrLlWZWx8Hz8oQ8J90mj6X8qQrsNKC/mN9JyjSsYaJbD3LlC8Q77lVXcRyz6/TiInnfg2DWDVGersXnddZfPu07kwuLlFwSZKeHuljNWE9r/vUoi8ufkBNDDdy9PdVURiY9tQ4q8CiveXswcTssavuZJEz88ZqvSuc44Kw==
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
 
@@ -1816,8 +1824,9 @@ err_init_apertures:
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


