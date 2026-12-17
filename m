Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BABB2606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jTmLpJGs
Received: by kanga.kvack.org (Postfix)
	id A63D56B05BD; Thu, 17 Dec 2026 10:58:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A5246B05BE; Thu, 17 Dec 2026 10:58:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83EEB6B05BF; Thu, 17 Dec 2026 10:58:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 279616B05BD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:58:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 476661A0382
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:34 +0000 (UTC)
X-FDA: 85553932548.12.65F38A3
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf10.hostedemail.com (Postfix) with ESMTP id 741B9C000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jTmLpJGs;
	spf=pass (imf10.hostedemail.com: domain of 3pgYkawYKCKMVXUHQEJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3pgYkawYKCKMVXUHQEJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523112;
	b=UExFrwZQKshK7M1Um0jn06EhGESiRTldF1PVBVXe17As4owZoscF/0JefGI6Wkb9rhcJHE
	gAjoTRrJdjwcO15dnjvjY2zN+cPgPNOlofErWA1D4Fk+15ZVRSDXdxofuDzpZiqOxMRQb5
	EIZxBuuRemG8dwFGRRUCtVSzvLXeLCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XirxdO52Ao0HH3Cj7XKYaNa0xR9NlRVgPSd+QN5vsso=;
	b=oeOjHTVVhVKytjyvXwLUStjzNDlWC5moVP0CRg12lWNwFuqCfpvtQKFlr9sRiuaX52aEAn
	TJdkPCIdzNQkTRsXyZ9Hm2eieSIl7HNw3/J40yAlyIDtlx5AJ5v25o6stcoc4Y0U8z8Ra2
	l8ovlhoZCPOSdOH/eoH3HJ4HZLYRnXg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jTmLpJGs;
	spf=pass (imf10.hostedemail.com: domain of 3pgYkawYKCKMVXUHQEJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3pgYkawYKCKMVXUHQEJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1038132eec.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523111; x=1798127911; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XirxdO52Ao0HH3Cj7XKYaNa0xR9NlRVgPSd+QN5vsso=;
        b=jTmLpJGspH6LDDl/FkgQXW34TsVcqhpQPh4A+6BJcKSY74qqm4iSV8ONsIKNir2iYe
         dH19AcEEPy9NXwJaEqFjZfTYHl8NODsWA5WCsOjYBL2IK53cVZLF1U4CRysupL3/Wbt3
         izSgN5fvMYjmb3mD8uZYJb98a8sVDWzSIMihVPELFH1cx3cyvtVQ/EwrDbzvx/TXBmNz
         Mq4UuOUJ3qPz1S7Yew3c7Za2rNOyq/sDBnuqA+0cBPCRNyBSo4YA2FZXWgEncLb5zg1Q
         JrRsZqr4Qv6ANYCbjVGOtY+bk4lc8SzMLUgAPAVJJY/m6g4iWQkscTHMW+6uETr5Awyq
         SUDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523111; x=1798127911;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XirxdO52Ao0HH3Cj7XKYaNa0xR9NlRVgPSd+QN5vsso=;
        b=vzHvJg/ed1fX8jxOHvMCc1IYEaaJ85Z8qBq9RaA1Otkhp5944m9xruct5cWbjIGcf/
         46eEb/15tmbrfqOqp9wQcf+2SHZNMEjGh9jxvgsOjyZeaojEFu7jph2cPWj624pJRUy1
         ROV3kuIbOthHAGDfNI8PoXucGU7cAoMRD4MKSi3YdZlaaNxFaEPTLiakdvdqX1bCdz1T
         9hPChNs8A41X6wEr7HgXuYn1WrflTvOT7oViZS/YadRapV4EVPLmBZsyDUro7mQOtzFt
         w99MDpXtUJnec1/3jQhmlF0cbbuH7zGYi/0RDBLo31UIlxW68iG89uAasg1Yeb5YSUKy
         GHmA==
X-Forwarded-Encrypted: i=1; AL+hErG5FSjDBv144SyiAKn7Z+9Rh0d28SfCAk6gQ/+HDOlmZddyz8OfwM+KO/styCNqyHY9YgXjbshB/g==@kvack.org
X-Gm-Message-State: AB4q+uFu5PfMCrVzPzVqVUwx8m0G92lOESukEdxeME15yihfPgmaJ1s7
	QwnQi056NhSwwjRbN7qAjb9mwTfq7g3ty1G4G4ZCRcsfwmRAcJ9/ForIB2RSFIu/EazreuU8i+h
	CE0ebAg==
X-Received: from dybci25.prod.google.com ([2002:a05:7300:a499:b0:386:c2e4:36b6])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6148:b0:389:e2c2:9705
 with SMTP id 5a478bee46e88-38a7220bc86mr2860183eec.4.1797523110663; Thu, 17
 Dec 2026 07:58:30 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:56 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-6-surenb@google.com>
Subject: [PATCH v2 5/5] mm/vma: add struct vma_read_context for VMA lock or
 mmap_lock readers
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
X-Stat-Signature: ssmgjy98ki8p17oz41poz4jfqyff93eg
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 741B9C000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797523112-122005
X-HE-Meta: U2FsdGVkX1+esF76Y6cv7jFiXPuF5uEP5tyKbB9btTX3xt0Z1YYDLWkyxWeAae5x75w/EP5JJuToVeoPoSBtlcGsZ1iUjWCozg8PnbZXx85UHYWjBHnqBNWEKcmkOpSlvr2ie3TpvzpzOuJajGVp38I43D/EsgISayz1KGyq5QRZlVRbIeDAa7eMFz75J6cjPTdDz0glpeZp3d+rXyFtLi2jjzdg83nD7OaWhKLqlpOoAVFd9xoTw4wJBseRqFR4JZPeReNW90uMHIcf4F53sPj1YnvzTt9U3DZsB1/ppl52ft4nyUWirU5KqzzksJQKs+wtbuZ1MNkpBIsUgSHcDdA4irUWbSztuKa02DYn9hU9s4rRr0GbF4xe8L4gp4jNarwtwFoycyNk/65SJAa+fq0ZopTaa9F/yBjxzoaqkSMK/h6rkbryfFwjkIwrWKT0V6RXk+UqEeD7Jk38pR+1+hpG3+GJ5jRTBC5hdNfDyLp8XJklJh6I28cdSLmf/kfHpXnXry+PpORkrnT2NVlEVmq7YOUcBQxWEL15buzv7DppCUltS0r5I/eDFs1wfPVWZnI2CjoMPND7beTQxY1XR3EOXl/UNnJKDpnvpUClcTswUEUZpwyMYawSA35if3oK4nHYOYW4hMKBOb54JkbkENWU2Uwa0lF7LMBj8T5Us99ZeuiXf00yd6RQe1xFLPiMEu4e4dNIcBy6ODNdhN240Bt7B7ypBW6GOEhqsV5HRw0mm/Srvr1z+VnEnvaC+pZgVpNVZtZczqSPxdFVma5wVHxQz9pn7+zcpL98Gh2Zcjlvu7jnQSxLAhbRVEyHn+Jh0910H67IA5vylkLm5laDBWAyzbH86onUTeeVmp1kM28MdoUj/QUcfj5E/2eNQ/ItWuQc9C9+y2HPfiOeHdK2lReofXXBelEEIugHfgGZ/lWwikcPOaq5Ns0vcP17mU//lqkbyzq3AKQCQCoUpBX
 Wn/7hCJi
 GAC0NEnVxRky0wRt8eE1L0NE+KsVbU50zN6PhjzkqsPnetCfRTaM4FTDsjHVd1NXL3/oEa8bC1HFzaLFf2nvYZjFFXvk3OG27d8PDAocQEDTvgceBEy4zkjwpct6AJzYQ/5QfXgnFJxXiQUp76fliwlsxrOWBpoBTCu/Q71RQmBChoxrTFy+WC7mtJ/tGkWi/oXTKkW12EvjG4IfZu+j6XEbdpWLon+CznJEh/JtLaZVzuDSStvXk/QeMH/FRu2xoIrz18onPKJJw3G2d2BVEupSYI+CFKRbQKDMgF7TlWvJeqvNZOcTOpX7lx4lzoglvBlHz8yJu0p+BuNekHuVV0nOXh3jadKvs7wy88QTMA8yU7ml8QeKLp3uYI+1XeXPRnaJmCEdoWO/HfISnrzx9S5VdumQ6t+UWyeMS5jD048HqBSKA5UaTvv3hWE1rONwCS+1/F3Nr9iPog/ITRoTWjTyewWSkyEbczIhCrUqvVwXYF9yV//hKTLq/Dbb50oN5ixplSymQJUlAY+tTCwaJVzQTZ9S8ncwMcelm+xn5/WXUxfX3ZQ3NTXUa2agHA5R6CBLOdkkUgcgljooxKNnvmglsjvKAl4mf8l0yYX+m5+cUWojzyLDrEb6Q7KVatQfpOsIlKwVJm1vc7SohUmDg7NNTRhz9lM6l6fAeI8feZ3zWyCAuJWaQh9pMvQ+DHjitrcmzUhnUVdMe4RabCzfy3v88mXWVzw2wDFbVaGfe68H15nAVwAw4CRRMM4Ynvx7IboaD3BxPkp1dgZ44ZX47owNvE1NH1TntS+OQj1imjfukDHs+nXPWG6LXjlQ1MMyLZLhckTOtsvNqrnrfotMMe5LP6B4zaD6t2v5zFuq1kChpuRI=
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

Add struct vma_read_context (with mutually exclusive locked_vma and
mmap_locked state) and new VMA locking APIs:

- vma_read_context_init(), which initialises a context for an mm.

- vma_read_context_is_mmap_locked(), which reports whether the context
  holds the mmap read lock.

- vma_read_context_trylock(), which finds the VMA at an address and
  read-locks it, using the mmap read lock to get past a writer only if
  it can be taken without waiting. If the VMA cannot be read-locked even
  then, because of !CONFIG_MMU or because it has too many readers, the
  mmap read lock is left held instead.

- vma_read_context_lock_next() and vma_read_context_mmap_lock(), which
  support iterating VMAs under the context and falling back to the mmap
  read lock.

- vma_read_context_unlock(), which releases whichever lock is held.

Use the new API in both places. The stack map code loses its private
locking helpers. As a side effect it now resolves the build ID under
the mmap lock in the very unlikely case of vm_refcnt overflow, where
it used to give up. procfs drops its private locking context and helpers
and uses the new context API throughout.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 Documentation/mm/process_addrs.rst |  10 +++
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 132 ++++++++++-------------------
 include/linux/mmap_lock.h          | 116 +++++++++++++++++++++++++
 kernel/bpf/stackmap.c              |  80 +++--------------
 mm/mmap_lock.c                     |  62 ++++++++++++++
 6 files changed, 247 insertions(+), 161 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index e62924d0d437..54e52e17ceb6 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -779,6 +779,16 @@ VMA read locks increment :c:member:`!vma.vm_refcnt` reference counter for their
 duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it via
 :c:func:`!vma_end_read`.
 
+Readers which have to be able to operate under the mmap read lock instead, for
+example because VMA locks are not available on the kernel configuration at
+hand, can use a :c:struct:`!struct vma_read_context`, initialised via
+:c:func:`!vma_read_context_init`. :c:func:`!vma_read_context_trylock`
+stabilises the VMA at an address with a VMA read lock if possible and with the
+mmap read lock otherwise, never waiting for the latter;
+:c:func:`!vma_read_context_lock_next` and
+:c:func:`!vma_read_context_mmap_lock` support VMA iteration; and
+:c:func:`!vma_read_context_unlock` releases whichever lock was taken.
+
 VMA **write** locks are acquired via :c:func:`!vma_start_write` in instances where a
 VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock is always
 acquired. An mmap write lock **must** be held for the duration of the VMA write
diff --git a/fs/proc/internal.h b/fs/proc/internal.h
index 9af1f63258b7..22a79b9547ca 100644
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
+	struct vma_read_context lock_ctx;
 #ifdef CONFIG_NUMA
 	struct mempolicy *task_mempolicy;
 #endif
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 023868625acd..fc1a8cfb5776 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -135,59 +135,35 @@ static void release_task_mempolicy(struct proc_maps_private *priv)
 }
 #endif
 
-static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
-{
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
-	lock_ctx->mmap_locked = false;
-}
-
 static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 					   loff_t last_pos)
 {
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
-	struct vm_area_struct *vma;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 	int err;
 
-	if (lock_ctx->mmap_locked)
+	if (vma_read_context_is_mmap_locked(lock_ctx))
 		return vma_next(&priv->iter);
 
-	unlock_ctx_vma(lock_ctx);
-	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
+	vma_read_context_unlock(lock_ctx);
+	err = vma_read_context_lock_next(lock_ctx, &priv->rvmi, last_pos);
 	if (err)
 		return ERR_PTR(err);
 
-	lock_ctx->locked_vma = vma;
-
-	return vma;
+	return lock_ctx->locked_vma;
 }
 
 static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
 		loff_t pos)
 {
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 
-	if (lock_ctx->mmap_locked)
+	if (vma_read_context_is_mmap_locked(lock_ctx))
 		return false;
 
 	rcu_read_unlock();
-	mmap_read_lock(lock_ctx->mm);
+	vma_read_context_mmap_lock(lock_ctx);
 	/* Reinitialize the iterator after taking mmap_lock */
 	vma_iter_set(&priv->iter, pos);
-	lock_ctx->mmap_locked = true;
 
 	return true;
 }
@@ -195,7 +171,7 @@ static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
 #if defined(CONFIG_PROC_PAGE_MONITOR) || defined(CONFIG_NUMA)
 static void drop_rcu(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return;
 
 	rcu_read_unlock();
@@ -203,7 +179,7 @@ static void drop_rcu(struct proc_maps_private *priv)
 
 static void reacquire_rcu(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return;
 
 	rcu_read_lock();
@@ -245,7 +221,6 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 static void *m_start(struct seq_file *m, loff_t *ppos)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx;
 	struct vm_area_struct *vma;
 	loff_t last_addr = *ppos;
 	struct mm_struct *mm;
@@ -258,8 +233,7 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
 	if (!priv->task)
 		return ERR_PTR(-ESRCH);
 
-	lock_ctx = &priv->lock_ctx;
-	mm = lock_ctx->mm;
+	mm = priv->lock_ctx.mm;
 	if (!mm || !mmget_not_zero(mm)) {
 		put_task_struct(priv->task);
 		priv->task = NULL;
@@ -267,7 +241,6 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
 	}
 
 	rcu_read_lock();
-	reset_lock_ctx(lock_ctx);
 	/*
 	 * Reset current position if last_addr was set before
 	 * and it's not a sentinel.
@@ -320,12 +293,9 @@ static void m_stop(struct seq_file *m, void *v)
 		return;
 
 	release_task_mempolicy(priv);
-	if (priv->lock_ctx.mmap_locked) {
-		unlock_ctx_mm(&priv->lock_ctx);
-	} else {
-		unlock_ctx_vma(&priv->lock_ctx);
+	if (!vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		rcu_read_unlock();
-	}
+	vma_read_context_unlock(&priv->lock_ctx);
 	mmput(mm);
 	put_task_struct(priv->task);
 	priv->task = NULL;
@@ -335,18 +305,18 @@ static int proc_maps_open(struct inode *inode, struct file *file,
 			const struct seq_operations *ops, int psize)
 {
 	struct proc_maps_private *priv = __seq_open_private(file, ops, psize);
+	struct mm_struct *mm;
 
 	if (!priv)
 		return -ENOMEM;
 
 	priv->inode = inode;
-	priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
-	if (IS_ERR(priv->lock_ctx.mm)) {
-		int err = PTR_ERR(priv->lock_ctx.mm);
-
+	mm = proc_mem_open(inode, PTRACE_MODE_READ);
+	if (IS_ERR(mm)) {
 		seq_release_private(inode, file);
-		return err;
+		return PTR_ERR(mm);
 	}
+	vma_read_context_init(&priv->lock_ctx, mm);
 
 	return 0;
 }
@@ -518,42 +488,37 @@ static int pid_maps_open(struct inode *inode, struct file *file)
 		PROCMAP_QUERY_VMA_FLAGS				\
 )
 
-static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ctx *lock_ctx,
+static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_context *lock_ctx,
 						     unsigned long addr)
 {
 	struct mm_struct *mm = lock_ctx->mm;
-	struct vm_area_struct *vma;
 	struct vma_iterator vmi;
 	struct vma_rcu_iter rvmi;
 	int err;
 
-	if (lock_ctx->mmap_locked)
+	if (vma_read_context_is_mmap_locked(lock_ctx))
 		return find_vma(mm, addr);
 
 	/* Unlock previously locked VMA and find the next one under RCU */
-	unlock_ctx_vma(lock_ctx);
+	vma_read_context_unlock(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	err = lock_next_vma(&rvmi, addr, &vma);
+	err = vma_read_context_lock_next(lock_ctx, &rvmi, addr);
 	rcu_read_unlock();
 
-	if (!err) {
-		lock_ctx->locked_vma = vma;
-		return vma;
-	}
+	if (!err)
+		return lock_ctx->locked_vma;
 
 	if (err == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
-		mmap_read_lock(mm);
-		vma = find_vma(mm, addr);
-		lock_ctx->mmap_locked = true;
-		return vma;
+		vma_read_context_mmap_lock(lock_ctx);
+		return find_vma(mm, addr);
 	}
 
 	return ERR_PTR(err);
 }
 
-static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
+static struct vm_area_struct *query_matching_vma(struct vma_read_context *lock_ctx,
 						 unsigned long addr, u32 flags)
 {
 	struct vm_area_struct *vma;
@@ -605,7 +570,7 @@ static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *l
 
 static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 {
-	struct proc_maps_locking_ctx lock_ctx = { .mm = mm };
+	struct vma_read_context lock_ctx;
 	struct procmap_query karg;
 	struct vm_area_struct *vma;
 	struct file *vm_file = NULL;
@@ -638,7 +603,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 	if (!mm || !mmget_not_zero(mm))
 		return -ESRCH;
 
-	reset_lock_ctx(&lock_ctx);
+	vma_read_context_init(&lock_ctx, mm);
 	vma = query_matching_vma(&lock_ctx, karg.query_addr, karg.query_flags);
 	if (IS_ERR(vma)) {
 		err = PTR_ERR(vma);
@@ -712,10 +677,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 		vm_file = get_file(vma->vm_file);
 
 	/* unlock vma or mmap_lock, and put mm_struct before copying data to user */
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_context_unlock(&lock_ctx);
 	mmput(mm);
 
 	if (karg.build_id_size) {
@@ -756,10 +718,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 	return 0;
 
 out:
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_context_unlock(&lock_ctx);
 	mmput(mm);
 out_file:
 	if (vm_file)
@@ -1259,7 +1218,7 @@ static const struct mm_walk_ops smaps_shmem_walk_vma_lock_ops = {
 static const struct mm_walk_ops *
 get_smaps_walk_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return &smaps_walk_ops;
 	return &smaps_walk_vma_lock_ops;
 }
@@ -1267,7 +1226,7 @@ get_smaps_walk_ops(struct proc_maps_private *priv)
 static const struct mm_walk_ops *
 get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return  &smaps_shmem_walk_ops;
 	return &smaps_shmem_walk_vma_lock_ops;
 }
@@ -1410,7 +1369,7 @@ static int show_smap(struct seq_file *m, void *v)
 static int show_smaps_rollup(struct seq_file *m, void *v)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 	struct mm_struct *mm = lock_ctx->mm;
 	struct mem_size_stats mss = {};
 	unsigned long last_vma_end = 0;
@@ -1430,7 +1389,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 
 	hold_task_mempolicy(priv);
 	rcu_read_lock();
-	reset_lock_ctx(lock_ctx);
 
 	vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, 0);
 	vma = proc_get_vma(m, &pos);
@@ -1468,9 +1426,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 		 * To relieve pressure, check if it is indeed contended, then
 		 * temporarily release it.
 		 */
-		if (lock_ctx->mmap_locked &&
+		if (vma_read_context_is_mmap_locked(lock_ctx) &&
 		    mmap_lock_is_contended(lock_ctx->mm)) {
-			unlock_ctx_mm(lock_ctx);
+			vma_read_context_unlock(lock_ctx);
 			/*
 			 * Even though we previously fell back to mmap lock,
 			 * we try taking VMA lock for the next VMA, since it
@@ -1478,7 +1436,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 			 * we will fall back to mmap lock again.
 			 */
 			rcu_read_lock();
-			reset_lock_ctx(lock_ctx);
 			/* Resume from the last position. */
 			pos = last_vma_end;
 			vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, pos);
@@ -1494,12 +1451,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 	__show_smap(m, &mss, true);
 
 out_unlock:
-	if (lock_ctx->mmap_locked) {
-		unlock_ctx_mm(lock_ctx);
-	} else {
-		unlock_ctx_vma(lock_ctx);
+	if (!vma_read_context_is_mmap_locked(lock_ctx))
 		rcu_read_unlock();
-	}
+	vma_read_context_unlock(lock_ctx);
 	release_task_mempolicy(priv);
 	mmput(mm);
 out_put_task:
@@ -1526,6 +1480,7 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
 {
 	int ret;
 	struct proc_maps_private *priv;
+	struct mm_struct *mm;
 
 	priv = kzalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
 	if (!priv)
@@ -1536,13 +1491,14 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
 		goto out_free;
 
 	priv->inode = inode;
-	priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
-	if (IS_ERR_OR_NULL(priv->lock_ctx.mm)) {
-		ret = priv->lock_ctx.mm ? PTR_ERR(priv->lock_ctx.mm) : -ESRCH;
+	mm = proc_mem_open(inode, PTRACE_MODE_READ);
+	if (IS_ERR_OR_NULL(mm)) {
+		ret = mm ? PTR_ERR(mm) : -ESRCH;
 
 		single_release(inode, file);
 		goto out_free;
 	}
+	vma_read_context_init(&priv->lock_ctx, mm);
 
 	return 0;
 
@@ -3487,7 +3443,7 @@ static const struct mm_walk_ops show_numa_vma_lock_ops = {
 static const struct mm_walk_ops *
 get_show_numa_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return &show_numa_ops;
 	return &show_numa_vma_lock_ops;
 }
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bd08f0924735..138483a1a323 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -686,6 +686,122 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
 	up_read(&mm->mmap_lock);
 }
 
+/**
+ * struct vma_read_context - A VMA stabilised by whichever lock could be obtained.
+ * @mm: The address space the VMA belongs to. Set via vma_read_context_init().
+ * @locked_vma: The VMA which is read-locked, or NULL if no VMA read lock is
+ *              held. Mutually exclusive with @mmap_locked being true.
+ * @mmap_locked: Whether the mmap read lock is held. Mutually exclusive with
+ *               @locked_vma being non-NULL.
+ *
+ * For readers which want to use the VMA read lock, but have to be able to make
+ * do with the mmap read lock because VMA locks are not available (!CONFIG_MMU)
+ * or because the VMA could not be read-locked.
+ *
+ * A context must be initialised via vma_read_context_init() before use.
+ * vma_read_context_unlock() releases whichever lock is held.
+ */
+struct vma_read_context {
+	struct mm_struct *mm;
+	/*
+	 * @locked_vma and @mmap_locked are mutually exclusive: a context holds
+	 * either a VMA read lock (locked_vma != NULL) or the mmap read lock
+	 * (mmap_locked == true), never both.
+	 */
+	struct vm_area_struct *locked_vma;
+	bool mmap_locked;
+};
+
+/**
+ * vma_read_context_init() - Initialise a VMA read context.
+ * @context: The context to initialise.
+ * @mm: The address space the context operates on.
+ *
+ * Must only be called on an uninitialised or unlocked context.
+ */
+static inline void vma_read_context_init(struct vma_read_context *context,
+		struct mm_struct *mm)
+{
+	context->mm = mm;
+	context->locked_vma = NULL;
+	context->mmap_locked = false;
+}
+
+/**
+ * vma_read_context_is_mmap_locked() - Check if a VMA read context holds the
+ * mmap read lock.
+ * @context: The context to check.
+ *
+ * Return: true if the mmap read lock is held, false otherwise.
+ */
+static inline bool
+vma_read_context_is_mmap_locked(const struct vma_read_context *context)
+{
+	return context->mmap_locked;
+}
+
+/**
+ * vma_read_context_mmap_lock() - Acquire the mmap read lock for a VMA read
+ * context.
+ * @context: An unlocked VMA read context.
+ *
+ * Acquires the mmap read lock on @context->mm and records it in @context,
+ * to be released with vma_read_context_unlock().
+ */
+static inline void vma_read_context_mmap_lock(struct vma_read_context *context)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
+	mmap_read_lock(context->mm);
+	context->mmap_locked = true;
+}
+
+/**
+ * vma_read_context_lock_next() - Read-lock the next VMA into a VMA read
+ * context.
+ * @context: An unlocked VMA read context.
+ * @rvmi: The RCU VMA iterator, see vma_rcu_iter_init().
+ * @from_addr: The address to continue from, normally the end of the previously
+ *             returned VMA.
+ *
+ * Wrapper around lock_next_vma() that stores the read-locked VMA in
+ * @context->locked_vma on success (or NULL if there are no more VMAs).
+ *
+ * Context: The RCU read lock must be held.
+ * Return: 0 on success, -EOPNOTSUPP on !CONFIG_MMU, -EINTR if interrupted
+ * while waiting for the mmap lock, or -EOVERFLOW if the VMA has too many
+ * readers.
+ */
+static inline int vma_read_context_lock_next(struct vma_read_context *context,
+		struct vma_rcu_iter *rvmi, unsigned long from_addr)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
+	VM_WARN_ON_ONCE(context->mm != rvmi->mm);
+	return lock_next_vma(rvmi, from_addr, &context->locked_vma);
+}
+
+struct vm_area_struct *
+vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address);
+
+/**
+ * vma_read_context_unlock() - Release the lock held by a VMA read context,
+ * if any.
+ * @context: The context to unlock.
+ *
+ * The VMA must not be used afterwards.
+ */
+static inline void vma_read_context_unlock(struct vma_read_context *context)
+{
+	if (vma_read_context_is_mmap_locked(context)) {
+		VM_WARN_ON_ONCE(context->locked_vma);
+		mmap_read_unlock(context->mm);
+		context->mmap_locked = false;
+	} else if (context->locked_vma) {
+		vma_end_read(context->locked_vma);
+		context->locked_vma = NULL;
+	}
+}
+
 DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
 	     mmap_read_lock(_T), mmap_read_unlock(_T))
 DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
index f25f5585e578..3bcc2856be51 100644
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
+	struct vma_read_context lock;
 	struct stack_map_build_id_cache cache = {};
 	struct stack_map_cached_vma *res = &cache.resolved;
 	unsigned long vm_pgoff, vm_start, vm_end;
@@ -337,13 +276,22 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 	u64 offset;
 	u64 ip;
 
+	vma_read_context_init(&lock, current->mm);
+
 	for (u32 i = 0; i < trace_nr; i++) {
 		ip = READ_ONCE(id_offs[i].ip);
 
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
+		vma = vma_read_context_trylock(&lock, ip);
 		if (!vma) {
 			stack_map_build_id_set_ip(&id_offs[i]);
 			continue;
@@ -354,7 +302,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		vm_end = vma->vm_end;
 
 		if (vma_is_anonymous(vma) || !vma->vm_file) {
-			stack_map_unlock_vma(&lock);
+			vma_read_context_unlock(&lock);
 			stack_map_build_id_set_ip(&id_offs[i]);
 			stack_map_build_id_cache_set_unresolved(&cache, vm_start, vm_end);
 			continue;
@@ -368,7 +316,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		 * of the same ELF binary): reuse its build_id without re-parsing.
 		 */
 		if (file == res->file) {
-			stack_map_unlock_vma(&lock);
+			vma_read_context_unlock(&lock);
 			stack_map_build_id_set_valid(&id_offs[i], offset, res->build_id);
 			res->vm_start = vm_start;
 			res->vm_end = vm_end;
@@ -377,7 +325,7 @@ static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_build_id *i
 		}
 
 		file = get_file(file);
-		stack_map_unlock_vma(&lock);
+		vma_read_context_unlock(&lock);
 
 		/* build_id_parse_file() may block on filesystem reads */
 		if (build_id_parse_file(file, id_offs[i].build_id, NULL)) {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 84e2fcbfae9b..2091830b2b6f 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -412,6 +412,68 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 	return vma;
 }
 
+/**
+ * vma_read_context_trylock() - Find the VMA covering 'address' and stabilise
+ * it for reading, without waiting for the mmap lock.
+ * @context: An unlocked VMA read context initialised with
+ *           vma_read_context_init().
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
+ * Return: The VMA spanning @address, to be released with
+ * vma_read_context_unlock(), or NULL if there is none or it could not be
+ * locked, in which case no lock is held.
+ */
+struct vm_area_struct *
+vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	struct mm_struct *mm = context->mm;
+	struct vm_area_struct *vma;
+
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
+
+	/* Fast path: the VMA read lock, without touching the mmap lock. */
+	vma = lock_vma_under_rcu(mm, address);
+	if (vma) {
+		context->locked_vma = vma;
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
+	if (vma_start_read_locked(vma)) {
+		mmap_read_unlock(mm);
+		context->locked_vma = vma;
+	} else {
+		context->mmap_locked = true;
+	}
+
+	return vma;
+}
+
 static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
 					 struct vma_iterator *vmi,
 					 unsigned long from_addr,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


