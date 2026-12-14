Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A3DC606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l85Xp818
Received: by kanga.kvack.org (Postfix)
	id 539BA6B05BC; Sun, 13 Dec 2026 21:21:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 512C06B05BD; Sun, 13 Dec 2026 21:21:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 426E36B05BE; Sun, 13 Dec 2026 21:21:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 154DA6B05BC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:21:41 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7BA7F140210
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:40 +0000 (UTC)
X-FDA: 85540987560.28.672422A
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf06.hostedemail.com (Postfix) with ESMTP id B150E180005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=l85Xp818;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3sVIfawYKCDQikhUdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3sVIfawYKCDQikhUdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214898;
	b=n3I8PVWHq+sNnNtCDQqGZsqVXRSViyXP5ikbhGGJMW70wvoTD47Hh93yb5LbI8Yli29U/c
	uSDOWRe9TM4Cz8sfukP9/q8HhYbvH93n0mbqAPWFdbbBH10cokrKkQ8jkkiZPiswHSQiQH
	9H5PL3r9Q11HXxd341dRmCZd4rnAZl0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214898;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v4BMGVIkux6xWpryETBZFpqO2gyrlJvMy8mYuJF5u8Y=;
	b=yXfZCTpJoMoiyklM+czgmFP9FGp2fkJU3EToBSuRDwbKBgJQ5MTS3VLoP05lf35X2VwRl6
	uDy0uF2F8c755J6v3Yz6WnJpVLk7S7qMVLswjrvb0KYxNRzYN83rW5X0Nf22tt6HA/YrVl
	j80sYCeveJn5Owl8sUDjyjm8TEjtt80=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=l85Xp818;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3sVIfawYKCDQikhUdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3sVIfawYKCDQikhUdRWeeWbU.SecbYdkn-ccalQSa.ehW@flex--surenb.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so5508604eec.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214897; x=1797819697; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4BMGVIkux6xWpryETBZFpqO2gyrlJvMy8mYuJF5u8Y=;
        b=l85Xp818pkZdnS/Kq/pKeWvOwcrEtrRrGmTRL+qH26ECTn0lNOmwNvWiJLMIYhvpkg
         RElmvFvCBVfYyQV+YMzWIrCwS5Kk3rBT444T0FfrtErSdvHkzBFiR4GIgGtWgP1EZjCR
         EGdoNS+Y887NPxEG8ZDtxF6INCH9EChumQ3OHzlt5JEdvdCm39eeOvTRRu6wFp6Khjme
         avhQt7k0owG8R7PTMwhOg9sUGt5OfQCdL7QPW89urEq28YjpD6aDb27Sva5bdPdWSCqb
         ZMXLA5Ma+sqlWbqxexKgY4akDRy9s5JY3oU5saomyoH3zKIAFIjwz+q1GoiIW5lLEggl
         DkNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214897; x=1797819697;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4BMGVIkux6xWpryETBZFpqO2gyrlJvMy8mYuJF5u8Y=;
        b=2k4qQtJ/c1PfvfyGW5cC6+n3uUKKsw4PlPjlrCKLMYzuXMgAVYeucyRklBT0obXrBZ
         6D5elqc+P2kN8zBj/qtKKZN70aVWQqDXGe8DYfvppNnJwGNvTih8ySOmUD+KTntJ8Jph
         7bMQzQnJJMhGQojyv+sPhJ7Yt37jOSMpvW4EG0qcjyAhNd8CYHX//mAaA9wOMlYGyz1k
         JueuquNku2ahDUBp215JtEID/Xcr2yARVFfkF9zAR80gW5Gi5zi5mMtLSSldgq5Um5fm
         68pZ0jgJskuqJOR3vus4Cu4Hv50i9OSXsVn9Ty/RUHF0oTQe7qYFcUgpvUBF7tvIfzBc
         X6pg==
X-Forwarded-Encrypted: i=1; AL+hErEvVyOvNJE0pI9ys/RhzFcyt1YmSS3ue7rBmZgtS9pCTV/YKX8ApubnfzoCY8t9/cWeq0bi5Kjifg==@kvack.org
X-Gm-Message-State: AB4q+uHcGXvk4Waf3W8TAAtJ70Xm4MSOfafVbjVayaYt6I6LbEjN+PO3
	B4vpxFbdA36xQmfav1a6IgEbW5BrHfvplqW/sZt9A7lLkqHWkYG6bDDv2coGYVqg+3fmc33clWJ
	sQT64cg==
X-Received: from dyx14.prod.google.com ([2002:a05:693c:820e:b0:381:6d21:2e90])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:80ca:b0:389:147a:fc4d
 with SMTP id 5a478bee46e88-389f64011f7mr6994784eec.39.1797214897147; Sun, 13
 Dec 2026 18:21:37 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:25 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-5-surenb@google.com>
Subject: [PATCH 4/4] mm/vma: add struct vma_read_ctx for VMA lock or mmap_lock readers
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ppf941xegbo71jyuw9wqe4mjwehaogmn
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B150E180005
X-HE-Tag: 1797214898-884550
X-HE-Meta: U2FsdGVkX1/QR7JHzK46bHjOO1gDoyOPLq4MvQO3f5wx1tjtA3fE/HpT1S2oNonJyIhXVJirfzGjBHNknMjuxrToswH2Jjnm6drPAt2xuhmLVttUK3yPCs7cDGzfSgICh90W5QTkbaRXxeClH+FYbYePJJXNtUgLEjQIZcFFiqdUEEWvvhuFyIH0cF/izsJeMj/910vXMAti2T3uKt2HCy2jgU2o3flI3QQdQLHZx/DxdZn8F3LBQ63wGamp1cguS1wwzPkY9tRAlXiEGWJLEzPydr009IkLowG+5ZGcDUnkkUoK5Gbi+VkhJwsA5n5k7u3qIyNVLd7LuUcU4eOGJJbsK1CCqwdeNMk1tUbR395JC5zA2NH6XJ1CK8er6GliDhCvuAdtyMLpwb5a7EUjLmNgzC6ycRLR/E1ssuWRftkEdZ7F6EZv8T3Y2Q+AW04+Ej53NfwAbl/Sa43nylJ78sUWISXYx00OAfUucN4LJMwjjETTcFpWDgRyFQlNu3G2xq5OPP/jLqjrjXNL0cgbeLObqUpokJteo1Q42AsFVj7TsKCh6wnU17dF6/HeUE7YF4bLpdZ+Llj/KGdwM6X5ugt0TSeGmgwxrV5Vulpv8195KfI0bVOXRJYHp/WCwGmEJkKJ9+1xB5EP38wk3Xd1x/5uM603ZxHoD4f08i8vN5Ee8/zjjreRk28BKkDnhBd8kaUWHuYNvqgo/GuN8n6qJ7Qz0lHAvdkg6GDAQBHDp5Nt/lY4sdD4T0HQEmHuVrT0Lzg6cD7QzCRoeoKc+Vdr3RNVdSgTjZqTIdeB7r1BS1KDNyoQB+GxZdP6mowmdFPqMdKHtK/ZOlMIwxtCDhR1hdg5rZMZjUF8V15R86MCC+QkfmbfQtfAHCIK9NgzTJThQMn6VdwsF1KBfiYAVM27illKFzeezkmmJUTFRHUW9dVYRVk5HT1LIbCIp+WE48tLSaygAUz71rGBB+HcxXg
 9coNrx8/
 Ff23xl4WQalDptTabJbV78zyPDhxKcr3IKAJUH1lfCdopYrxIJuQcIRofpjJteaJVuxAxvcRCNK9rbaq26kbYuQX7FhfnR+4foXpZTF8bPzEiaNPgMI37KLX+s3Ddx9JGkDnbZPx9rfrWoByGoYfet0+dbmXq50mcGmA95PQgpoj3NRI0TFylkwSb6KtohyT8ggHzy+tlzj/N1M2zXlkD25hYq/Xu1gEMGLr5+ogUlPYCqI4kP+7kaKhWlm+ZcfSFl57toF6/jxJsmnXDFHuSZ8lHgFplpD9hGNiDmYuGfQn+PYv699OQyHcM8KNTa+ZNiG+nMq2r5WnQPGo8fNvYzAJvhXx8befNuW4QcMcQJSFw0AWFiyEyeWqDEOy9tmV7U/TYQS++JOI3Vzt+dvLXMPtLNoDrqlih2EAeHsqS7t6HAr73NeMhr6pP4InA9bWX46soBzw4UAqztp74H0MapyC8icsWfSK+GHLNEVX1dPJCbUhZcau6QOvRRTVR+lJcZsBObuOjmg/6d6PQQWdD17/rttw7DaSGcnVFOmIUiJvtEFkFsw5P4bacjw2FeiPsQsBraTU19lFUn8hvLdmrhAgaOfEVMMemFE6CzgLzkvJNmyHkDWuWST1FGdWZJ7EsPz3cb1r+x0R0A3oR4dTMT9A8ljE+COCZCCiVisdU4M1HVm475Q9ozjehoS2bNQK5Pdvrvu5PHFjCWExfcrj0eChSXxTlO5hj0+nUCE1LuWz0em1cZXZG+IhsAkBGirE6/SZJ+TdNUKtAldtHZVXdvZtk15cr1vQqzfSj2m2HVJaxLDRN+s/gkv4yshFoJPnaxc8eMhKnEmnjxSrO25ZV0s8DwAmevYkO2DZcimFcrzb5fWQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some readers prefer the VMA read lock but have to be able to operate
under the mmap read lock instead, and so need to remember which of the
two they ended up with in order to release the right one. Each of them
has grown its own structure and helpers for that:

- fs/proc/task_mmu.c has struct proc_maps_locking_ctx, consisting of the
  mm, the read-locked VMA and a flag telling whether the mmap lock is
  held, along with unlock_ctx_vma() and unlock_ctx_mm() and four copies
  of the if/else picking between them.

- The BPF stack map build ID code has struct stack_map_vma_lock with
  stack_map_lock_vma() and stack_map_unlock_vma(), which open-code
  vma_start_read_unlocked() with the mmap lock trylocked rather than
  locked in the slow path, as the BPF program might be running in a
  context which already holds it.

Add struct vma_read_ctx and new VMA locking APIs:

- vma_read_ctx_trylock(), which finds the VMA at an address and
  read-locks it, using the mmap read lock to get past a writer only if
  it can be taken without waiting. If the VMA cannot be read-locked even
  then, because of !CONFIG_MMU or because it has too many readers, the
  mmap read lock is left held instead.

- vma_read_ctx_unlock(), which releases whatever is held.

Use the new API in both places. The stack map code loses its private
locking helpers. As a side effect it now resolves the build ID under
the mmap lock in the very unlikely case of vm_refcnt overflow, where
it used to give up. procfs keeps managing the context itself, as it
iterates rather than looks up single addresses, but shares the
structure and the unlock helper.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 Documentation/mm/process_addrs.rst |  7 +++
 fs/proc/internal.h                 |  8 +--
 fs/proc/task_mmu.c                 | 68 ++++++++------------------
 include/linux/mmap_lock.h          | 41 ++++++++++++++++
 kernel/bpf/stackmap.c              | 78 +++++-------------------------
 mm/mmap_lock.c                     | 60 +++++++++++++++++++++++
 6 files changed, 142 insertions(+), 120 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index e2f00cf3f12c..66990eba66be 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -779,6 +779,13 @@ VMA read locks increment :c:member:`!vma.vm_refcnt` reference counter for their
 duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it via
 :c:func:`!vma_end_read`.
 
+Readers which have to be able to operate under the mmap read lock instead, for
+example because VMA locks are not available on the kernel configuration at
+hand, can use a :c:struct:`!struct vma_read_ctx`.
+:c:func:`!vma_read_ctx_trylock` stabilises the VMA at an address with a VMA
+read lock if possible and with the mmap read lock otherwise, never waiting for
+the latter, and :c:func:`!vma_read_ctx_unlock` releases whichever was taken.
+
 VMA **write** locks are acquired via :c:func:`!vma_start_write` in instances where a
 VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock is always
 acquired. An mmap write lock **must** be held for the duration of the VMA write
diff --git a/fs/proc/internal.h b/fs/proc/internal.h
index 9af1f63258b7..8d98166e3ae3 100644
--- a/fs/proc/internal.h
+++ b/fs/proc/internal.h
@@ -383,19 +383,13 @@ extern unsigned self_inum, thread_self_inum;
  */
 struct mem_size_stats;
 
-struct proc_maps_locking_ctx {
-	struct mm_struct *mm;
-	bool mmap_locked;
-	struct vm_area_struct *locked_vma;
-};
-
 struct proc_maps_private {
 	struct inode *inode;
 	struct task_struct *task;
 	struct vma_iterator iter;
 	struct vma_rcu_iter rvmi;
 	loff_t last_pos;
-	struct proc_maps_locking_ctx lock_ctx;
+	struct vma_read_ctx lock_ctx;
 #ifdef CONFIG_NUMA
 	struct mempolicy *task_mempolicy;
 #endif
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index c7394f80157e..c5c3e2e82fe0 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -135,39 +135,25 @@ static void release_task_mempolicy(struct proc_maps_private *priv)
 }
 #endif
 
-static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
+static void reset_lock_ctx(struct vma_read_ctx *lock_ctx)
 {
-	mmap_read_unlock(lock_ctx->mm);
-	lock_ctx->mmap_locked = false;
-}
-
-static void unlock_ctx_vma(struct proc_maps_locking_ctx *lock_ctx)
-{
-	if (lock_ctx->locked_vma) {
-		vma_end_read(lock_ctx->locked_vma);
-		lock_ctx->locked_vma = NULL;
-	}
-}
-
-static void reset_lock_ctx(struct proc_maps_locking_ctx *lock_ctx)
-{
-	lock_ctx->locked_vma = NULL;
+	lock_ctx->vma = NULL;
 	lock_ctx->mmap_locked = false;
 }
 
 static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 					   loff_t last_pos)
 {
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_ctx *lock_ctx = &priv->lock_ctx;
 	struct vm_area_struct *vma;
 
 	if (lock_ctx->mmap_locked)
 		return vma_next(&priv->iter);
 
-	unlock_ctx_vma(lock_ctx);
+	vma_read_ctx_unlock(lock_ctx);
 	vma = lock_next_vma(&priv->rvmi, last_pos);
 	if (!IS_ERR_OR_NULL(vma))
-		lock_ctx->locked_vma = vma;
+		lock_ctx->vma = vma;
 
 	return vma;
 }
@@ -175,7 +161,7 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
 		loff_t pos)
 {
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_ctx *lock_ctx = &priv->lock_ctx;
 
 	if (lock_ctx->mmap_locked)
 		return false;
@@ -205,7 +191,7 @@ static void reacquire_rcu(struct proc_maps_private *priv)
 
 	rcu_read_lock();
 	/* Reinitialize the iterator. */
-	vma_iter_set(&priv->iter, priv->lock_ctx.locked_vma->vm_end);
+	vma_iter_set(&priv->iter, priv->lock_ctx.vma->vm_end);
 }
 #endif
 
@@ -242,7 +228,7 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 static void *m_start(struct seq_file *m, loff_t *ppos)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx;
+	struct vma_read_ctx *lock_ctx;
 	struct vm_area_struct *vma;
 	loff_t last_addr = *ppos;
 	struct mm_struct *mm;
@@ -317,12 +303,9 @@ static void m_stop(struct seq_file *m, void *v)
 		return;
 
 	release_task_mempolicy(priv);
-	if (priv->lock_ctx.mmap_locked) {
-		unlock_ctx_mm(&priv->lock_ctx);
-	} else {
-		unlock_ctx_vma(&priv->lock_ctx);
+	if (!priv->lock_ctx.mmap_locked)
 		rcu_read_unlock();
-	}
+	vma_read_ctx_unlock(&priv->lock_ctx);
 	mmput(mm);
 	put_task_struct(priv->task);
 	priv->task = NULL;
@@ -515,7 +498,7 @@ static int pid_maps_open(struct inode *inode, struct file *file)
 		PROCMAP_QUERY_VMA_FLAGS				\
 )
 
-static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ctx *lock_ctx,
+static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_ctx *lock_ctx,
 						     unsigned long addr)
 {
 	struct mm_struct *mm = lock_ctx->mm;
@@ -527,7 +510,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 		return find_vma(mm, addr);
 
 	/* Unlock previously locked VMA and find the next one under RCU */
-	unlock_ctx_vma(lock_ctx);
+	vma_read_ctx_unlock(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
 	vma = lock_next_vma(&rvmi, addr);
@@ -537,7 +520,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 		return NULL;
 
 	if (!IS_ERR(vma)) {
-		lock_ctx->locked_vma = vma;
+		lock_ctx->vma = vma;
 		return vma;
 	}
 
@@ -551,7 +534,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	return vma;
 }
 
-static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
+static struct vm_area_struct *query_matching_vma(struct vma_read_ctx *lock_ctx,
 						 unsigned long addr, u32 flags)
 {
 	struct vm_area_struct *vma;
@@ -603,7 +586,7 @@ static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *l
 
 static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 {
-	struct proc_maps_locking_ctx lock_ctx = { .mm = mm };
+	struct vma_read_ctx lock_ctx = { .mm = mm };
 	struct procmap_query karg;
 	struct vm_area_struct *vma;
 	struct file *vm_file = NULL;
@@ -710,10 +693,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 		vm_file = get_file(vma->vm_file);
 
 	/* unlock vma or mmap_lock, and put mm_struct before copying data to user */
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_ctx_unlock(&lock_ctx);
 	mmput(mm);
 
 	if (karg.build_id_size) {
@@ -754,10 +734,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 	return 0;
 
 out:
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_ctx_unlock(&lock_ctx);
 	mmput(mm);
 out_file:
 	if (vm_file)
@@ -1408,7 +1385,7 @@ static int show_smap(struct seq_file *m, void *v)
 static int show_smaps_rollup(struct seq_file *m, void *v)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_ctx *lock_ctx = &priv->lock_ctx;
 	struct mm_struct *mm = lock_ctx->mm;
 	struct mem_size_stats mss = {};
 	unsigned long last_vma_end = 0;
@@ -1468,7 +1445,7 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 		 */
 		if (lock_ctx->mmap_locked &&
 		    mmap_lock_is_contended(lock_ctx->mm)) {
-			unlock_ctx_mm(lock_ctx);
+			vma_read_ctx_unlock(lock_ctx);
 			/*
 			 * Even though we previously fell back to mmap lock,
 			 * we try taking VMA lock for the next VMA, since it
@@ -1492,12 +1469,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 	__show_smap(m, &mss, true);
 
 out_unlock:
-	if (lock_ctx->mmap_locked) {
-		unlock_ctx_mm(lock_ctx);
-	} else {
-		unlock_ctx_vma(lock_ctx);
+	if (!lock_ctx->mmap_locked)
 		rcu_read_unlock();
-	}
+	vma_read_ctx_unlock(lock_ctx);
 	release_task_mempolicy(priv);
 	mmput(mm);
 out_put_task:
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index cd5cf930c457..a59eabb9fcd8 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -276,6 +276,29 @@ static inline void vma_end_read(struct vm_area_struct *vma)
 	vma_refcount_put(vma);
 }
 
+/**
+ * struct vma_read_ctx - A VMA stabilised by whichever lock could be obtained.
+ * @mm: The address space the VMA belongs to. Set by the user.
+ * @vma: The VMA which is read-locked, or NULL if no VMA read lock is held.
+ * @mmap_locked: Whether the mmap read lock is held.
+ *
+ * For readers which want to use the VMA read lock, but have to be able to make
+ * do with the mmap read lock: because VMA locks are not available
+ * (!CONFIG_MMU), because the VMA could not be read-locked, or because they
+ * need to look at more than a single VMA at times.
+ *
+ * A context is unlocked if @vma is NULL and @mmap_locked is false, which is
+ * how it must start out. vma_read_ctx_unlock() releases whatever is held.
+ */
+struct vma_read_ctx {
+	struct mm_struct *mm;
+	struct vm_area_struct *vma;
+	bool mmap_locked;
+};
+
+struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *ctx,
+					    unsigned long address);
+
 static inline unsigned int __vma_raw_mm_seqnum(const struct vm_area_struct *vma)
 {
 	const struct mm_struct *mm = vma->vm_mm;
@@ -672,6 +695,24 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
 	up_read(&mm->mmap_lock);
 }
 
+/**
+ * vma_read_ctx_unlock() - Release the lock held by a VMA read context, if any.
+ * @ctx: The context to unlock.
+ *
+ * The VMA must not be used afterwards.
+ */
+static inline void vma_read_ctx_unlock(struct vma_read_ctx *ctx)
+{
+	if (ctx->vma) {
+		vma_end_read(ctx->vma);
+		ctx->vma = NULL;
+	}
+	if (ctx->mmap_locked) {
+		mmap_read_unlock(ctx->mm);
+		ctx->mmap_locked = false;
+	}
+}
+
 DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
 	     mmap_read_lock(_T), mmap_read_unlock(_T))
 DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index f25f5585e578..15c8c31819ae 100644
--- a/kernel/bpf/stackmap.c
+++ b/kernel/bpf/stackmap.c
@@ -264,71 +264,10 @@ static void stack_map_build_id_cache_set_unresolved(struct stack_map_build_id_ca
 	};
 }
 
-struct stack_map_vma_lock {
-	struct vm_area_struct *vma;
-	struct mm_struct *mm;
-};
-
-/*
- * Acquire a stable read-side reference on the VMA covering @ip.
- *
- * On NOMMU configurations, returns with the mmap_lock held.  If the MMU
- * is enabled, the per-VMA lock will be held instead.  The lock
- * should be released with stack_map_unlock_vma() which will release the
- * appropriate lock.  Once the lock is released, the VMA may be freed.
- *
- * Returns NULL on failure, in which case no lock is held.
- */
-static struct vm_area_struct *
-stack_map_lock_vma(struct stack_map_vma_lock *lock, unsigned long ip)
-{
-	struct mm_struct *mm = lock->mm;
-	struct vm_area_struct *vma;
-
-	vma = lock_vma_under_rcu(mm, ip);
-	if (vma) {
-		lock->vma = vma;
-		return vma;
-	}
-
-	/*
-	 * Taking mmap_read_lock() is unsafe here, because the caller BPF
-	 * program might already hold it, causing a deadlock.
-	 */
-	if (!mmap_read_trylock(mm))
-		return NULL;
-
-	vma = vma_lookup(mm, ip);
-	if (!vma) {
-		mmap_read_unlock(mm);
-		return NULL;
-	}
-
-#ifdef CONFIG_MMU
-	if (!vma_start_read_locked(vma)) {
-		mmap_read_unlock(mm);
-		return NULL;
-	}
-	mmap_read_unlock(mm);
-#endif
-	lock->vma = vma;
-	return vma;
-}
-
-static void stack_map_unlock_vma(struct stack_map_vma_lock *lock)
-{
-#ifdef CONFIG_MMU
-	vma_end_read(lock->vma);
-#else
-	mmap_read_unlock(lock->mm);
-#endif
-	lock->vma = NULL;
-}
-
 static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *id_offs,
 						    u32 trace_nr)
 {
-	struct stack_map_vma_lock lock = { .mm = current->mm };
+	struct vma_read_ctx lock = { .mm = current->mm };
 	struct stack_map_build_id_cache cache = {};
 	struct stack_map_cached_vma *res = &cache.resolved;
 	unsigned long vm_pgoff, vm_start, vm_end;
@@ -343,7 +282,14 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		if (!stack_map_build_id_set_from_cache(&cache, &id_offs[i], ip))
 			continue;
 
-		vma = stack_map_lock_vma(&lock, ip);
+		/*
+		 * Stabilise the VMA covering ip with the per-VMA lock, or with
+		 * the mmap lock if that is not possible. Waiting for the mmap
+		 * lock is unsafe here, because the caller BPF program might
+		 * already hold it, causing a deadlock, so it is only trylocked.
+		 * Once the lock is released, the VMA may be freed.
+		 */
+		vma = vma_read_ctx_trylock(&lock, ip);
 		if (!vma) {
 			stack_map_build_id_set_ip(&id_offs[i]);
 			continue;
@@ -354,7 +300,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		vm_end = vma->vm_end;
 
 		if (vma_is_anonymous(vma) || !vma->vm_file) {
-			stack_map_unlock_vma(&lock);
+			vma_read_ctx_unlock(&lock);
 			stack_map_build_id_set_ip(&id_offs[i]);
 			stack_map_build_id_cache_set_unresolved(&cache, vm_start, vm_end);
 			continue;
@@ -368,7 +314,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		 * of the same ELF binary): reuse its build_id without re-parsing.
 		 */
 		if (file == res->file) {
-			stack_map_unlock_vma(&lock);
+			vma_read_ctx_unlock(&lock);
 			stack_map_build_id_set_valid(&id_offs[i], offset, res->build_id);
 			res->vm_start = vm_start;
 			res->vm_end = vm_end;
@@ -377,7 +323,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		}
 
 		file = get_file(file);
-		stack_map_unlock_vma(&lock);
+		vma_read_ctx_unlock(&lock);
 
 		/* build_id_parse_file() may block on filesystem reads */
 		if (build_id_parse_file(file, id_offs[i].build_id, NULL)) {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 259fa11d96b0..373cd74b69dd 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -407,6 +407,66 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 	return vma;
 }
 
+/**
+ * vma_read_ctx_trylock() - Find the VMA covering 'address' and stabilise it for
+ * reading, without waiting for the mmap lock.
+ * @ctx: An unlocked VMA read context with &vma_read_ctx.mm set.
+ * @address: The address that the VMA should contain.
+ *
+ * Read-locks the VMA like vma_start_read_unlocked() does, except that:
+ *
+ * - If the VMA cannot be read-locked right away, the mmap read lock is only
+ *   used if it can be taken without waiting. This is for callers which must not
+ *   wait for the mmap lock, for example because they might be running in a
+ *   context which already holds it.
+ *
+ * - If the VMA cannot be read-locked at all, because VMA locks are not
+ *   available (!CONFIG_MMU) or because it has too many readers, the mmap read
+ *   lock is left held instead to keep the VMA stable.
+ *
+ * Return: The VMA spanning @address, to be released with vma_read_ctx_unlock(),
+ * or NULL if there is none or it could not be locked, in which case no lock is
+ * held.
+ */
+struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *ctx,
+					    unsigned long address)
+{
+	struct mm_struct *mm = ctx->mm;
+	struct vm_area_struct *vma;
+
+	VM_WARN_ON_ONCE(ctx->vma || ctx->mmap_locked);
+
+	/* Fast path: the VMA read lock, without touching the mmap lock. */
+	vma = lock_vma_under_rcu(mm, address);
+	if (vma) {
+		ctx->vma = vma;
+		return vma;
+	}
+
+	if (!mmap_read_trylock(mm))
+		return NULL;
+
+	vma = vma_lookup(mm, address);
+	if (!vma) {
+		mmap_read_unlock(mm);
+		return NULL;
+	}
+
+	/*
+	 * Trade the mmap lock for the VMA read lock if we can. This cannot be
+	 * done without VMA locks or if the VMA has too many readers, in which
+	 * case the mmap lock is what keeps the VMA stable for the caller.
+	 */
+	if (IS_ENABLED(CONFIG_MMU) && vma_start_read_locked(vma)) {
+		mmap_read_unlock(mm);
+		ctx->vma = vma;
+	} else {
+		ctx->mmap_locked = true;
+	}
+
+	return vma;
+}
+
 static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
 							    struct vma_iterator *vmi,
 							    unsigned long from_addr)
-- 
2.56.1.987.g2ec0ab4260-goog


