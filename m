Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 095C0606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jFvowc/H
Received: by kanga.kvack.org (Postfix)
	id 452A26B05BB; Sat, 26 Dec 2026 20:45:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DBA56B05BC; Sat, 26 Dec 2026 20:45:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2071D6B05BD; Sat, 26 Dec 2026 20:45:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D129B6B05BB
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:53 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 269A380267
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:53 +0000 (UTC)
X-FDA: 85588071786.12.73AB9D9
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5B6F240006
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="jFvowc/H";
	spf=pass (imf27.hostedemail.com: domain of 3zW0wawYKCMo8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3zW0wawYKCMo8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335951;
	b=AP3g7BqU6kuZ60vUxVgnbVgwoM0Aj2KXTfhJSPepsh5Y2kjjZ1txxaZ8G6tHzTQ5rKadmi
	aG5XouQVVzU9QWFAy8+Dhl7vssC2Lzb2H7j7234Rww+pderlFqbGM7oyEvqX51Fl7twm/8
	oTvpyyIXx3cP87Gpm9uhBvpctSHH0GA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JEVggh0A/Zvg5gAlxFzJw7qY4iIW1h23xUcP2R7W4/8=;
	b=UYqYAlBMY2stxGbZJ+wlmrlbOGs8ZF7rmhPVut585kWOq5mwRHU+bb5lgZkSFKES/+/Jm/
	RQw2LbPAk6JmDY7OrXmISnIN6tU7BcyH7rFWvApJBtaVk6lIjabspl+9Xhj2YetZZi2njW
	5RmkZT9S9f+4Q+RPbrZ2h9GvVTNTNX4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="jFvowc/H";
	spf=pass (imf27.hostedemail.com: domain of 3zW0wawYKCMo8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3zW0wawYKCMo8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so4361834c88.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335950; x=1798940750; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEVggh0A/Zvg5gAlxFzJw7qY4iIW1h23xUcP2R7W4/8=;
        b=jFvowc/HrmKCcFoQqv2afXTX5PrZaAix+5lKxrmMwU6IqO47MDgwI70iYAx6ixW4kv
         hVSb1XP9xOx0cJIX7FHEbB8ZhPx5RdtohDu5Tsg+sum7wb3BypBeZbKwDc32t+Se7Y4E
         BNNfrAAvSEn1MzmhikUzHt9dy/Mhj3M0tn7dIse0507DOldvNf7c8oFKpt8aHX+VErfO
         5cgli9jM1YR5beIClPOdAmd1wcMUaKM83dwuCFBPW1A+1/++LAOA3PHNYafUhixEjJ/P
         omJeF75HWuXLXiB/UmWN8Q1SXcQunPXlcHx3ejHnVvS49dxzJ08nJe3SUq/FA3Jhv9Kw
         Ck6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335950; x=1798940750;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEVggh0A/Zvg5gAlxFzJw7qY4iIW1h23xUcP2R7W4/8=;
        b=VaXfeGWM/+x9vO84YAKDx1Lez1naqOQcutsBIZgDvqQMuV1Nz2++95JdyrNVouNTHo
         r/MnRL2GhayrjeWL2lsF8vSfBrCt8iI4dsgYzkHJIIDVXqKBGXK3jirV97U+eD7Y9LIa
         FPCIPzeT8AjhVZwFL6ted/ZuWd05DOz7RkOzLI/sWUtgoBoWM0rAyWNmpfDcTIutpEb4
         ny33Tf+Hb+pDE7itTxgk5Y0vchYGhiDdO1L8jLgq0YNlSKPTgDEOx9cWcMYG4t+H4/B/
         gN8FBfJtDSr4uAa8Kpp5OpQlC99YPKVStJRcLCvPhiwyq2DzsAtTXXW8Nu4eQafkMJgM
         JfAg==
X-Forwarded-Encrypted: i=1; AL+hErG6YEZ/10EURpjayLArMQyABJtM5eImf0GNJZRZUDsBR57ere5smB80BoApvgLjeYuT/Jq2SrMuIQ==@kvack.org
X-Gm-Message-State: AB4q+uHDyXSng0Jc8BTKiDQwB6qaTlAITbJ8r1H1eDe7Vltc6MRiBifC
	i+Z75T/g+I5HGxFVRIAxtB75Xpk22pHK3aR0bb3F806u3lz75fDJsUC6qeZcBFSmJ0nZFEa3Hvx
	wwBktsw==
X-Received: from dlad26.prod.google.com ([2002:a05:701b:221a:b0:1b5:1a6c:af45])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc01:10b0:1b6:2426:d846
 with SMTP id a92af1059eb24-1c9b7410682mr17381870c88.17.1798335949761; Sat, 26
 Dec 2026 17:45:49 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:33 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-7-surenb@google.com>
Subject: [PATCH v3 6/6] mm/vma: add struct vma_read_context for VMA lock or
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5B6F240006
X-Rspam-User:
X-Stat-Signature: xa5iuqb1argnf9d6rafqfugc18okdapt
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798335951-985024
X-HE-Meta: U2FsdGVkX1+EkZpNNM9o1ngL6wBP671VCjdcoGwC8ONn3mgSlsXwFzhTA0ce3klMrfSuEFNAjkl6fbXdOBNG5V54pg3kp1qIFVm0WWbe7lAEihj+d98XT2IZNzyx4CXO1/p4wJ0LfPYaC/RNNu7JU4a+K42kWF5Md3GEtshj0AZGVs7wDQHzmmMTLC99lEjmEipJKBDBLder++jKWMS5eiA/ANulcQoL+YT1ucwm41gyaBwuZdl5MkFgatnMDIW2T4PyFroFsc/u8LGmHwo8JYMyuCafZICOM4N9ZvJQJnBX67LEb4NwgaWIJQldf7xkaqLK9VJsg3LBRc7CPaqI5NsWXSSKo2WhZwvr5KH2pXOTQZ0hSkDUCr999aQ1JaW+KcHJnoV3kldRFtiNUGVycwagTgJVnpFWSwI3RdmAgQq4rKlKCiwHfT+9fYgMXhPZ8lUsuzoH3IahtKLyQDVXLGu3xxFBY/2gP0uh+Mztjf3wyQTZTX+KkGL89kAs996A7LZ560MpOKC8aXy0CmsITxFxUUTZIEpG6GZKEhi8mhZdHFHrAQ0AS6tVPYsAW4qP0KGyOOStX60q9Ai3PAxcXdShNcwzAunydxA7f1nDIUIXfAvHk7xjmkvprJiJpeAfr4GgkK32T5Y6yIYgc72y0ciaW0eyT1A4UhZA7DJYqN7Kl1351jBOynjermqNV3mbBqyzy+dX/AvoH3RYglr0D/9Y8E0VvHE5dOK0iqGa1w5+to62VuCj2her3uuuYGMbbZ61phQKVdylQEDSGJ+B0p/HO0sBwx9d0PktIL2uxg5x8TZEis79x8/lI1oO5AXQOCCCxlnAviK+q6OQ69blbUyVddh8F6iTifq5iQ29sd+XQq0lLyU7iv5ZWJnE/Q4VSHtmuBRGoA0iesYnYyKTNgQGtBHSo5IjEU2xYAXAoWZN0K8mBSO/w959sImoEYBsudTEqSHyazKoMwlbAiG
 ILTubVDy
 P7JFABVIF8Bx7c6z4907W0p0nVei/ieQYuJxT4utdw/bIGi4bO3NYAmisMGFXEnLEH0q3sZmwTVYiILSa3gZfTXz1h9FmVpfSL3IFH8HEviQ/N0m1aaUZUuQHJL87cnxMnhXzXYHjAM8ht34K5UqeukjnTuorskcx5yLs2cogxv9SQhcH5+17FqebSUca9B1BkgV/1WFh5e6kwjL6YxBxg06kJ1mRG6W7G+fRfgcgMLcH9PSSpTIaj2bJaBkjk3OoZE0h1y/oYaU7W6D+r6ancQ3RZZGeqU9BpZDYeFUqigORoJw9D4cEBIZnx6fGt/Jp9xKE2RPsPSdUQxuNiR92Jf7jlvGyt44bgOGdiqPRAbusqMNxuF9ty6Wxx5Bb5HBT4ulvW+jBnH/XMiruYm3E7QfqCsotJrg16dtR+9sSIhd9EaW1wyl6cd+LzRuI0e793gEoAotIvRZCy3uLUKnhb4MjQySbEnEKDxTV8vmmcIj1TxRuCQ1EH6mwm0ui6EqY3F+dbyeq514GpOV0mJ6EnNDrPjfzeseX9aekBNFhznRUML8fJGI7ItpG+pRV9R9CqzZkAXvyu2AH+6PxLOy2nVwY9TADp8FaUuOjXL5bIsvCGVjqRpuXL1HyAP93pwoVaa2uVzPzbhuB39/l2LrrRshG2t7i7WvyLaFAApZkKiXmZGB/xBw2fr58IG+Vx+XJwfQDQ2fanyrv5Me0VHp4wnDA1LmxNmC+g/+I+mvx4Jt0R4OmP9tqh71rNjgdfiiE20mJe7ntwFunT5fMBj1gi1xHRggu2Bge6M1KoZbea/Ogdt/BPxdhaTUmywslTB1DUuFyYml7IMnnGmJEQcuCUAmZ5dVj7OOk2AuIeBr5pHKjCrM=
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

- vma_read_context_trylock(), which shares __vma_start_read_unlocked()
  with vma_start_read_unlocked() to find and read-lock the VMA at an
  address, using the mmap read lock to get past a writer only if it can
  be taken without waiting (returning NULL on contention or vm_refcnt
  overflow). On !CONFIG_MMU, where VMA locks are not available, the mmap
  read lock is left held instead.

- vma_read_context_lock_next() and vma_read_context_mmap_lock(), which
  support iterating VMAs under the context and falling back to the mmap
  read lock.

- vma_read_context_unlock(), which releases whichever lock is held.

Use the new API in both places. The stack map code loses its private
locking helpers. procfs drops its private locking context and helpers
and uses the new context API throughout.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 Documentation/mm/process_addrs.rst |  10 +++
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 133 ++++++++++-------------------
 include/linux/mmap_lock.h          | 120 ++++++++++++++++++++++++++
 kernel/bpf/stackmap.c              |  80 +++--------------
 mm/mmap_lock.c                     | 113 ++++++++++++++++++++----
 6 files changed, 286 insertions(+), 178 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 1210265cd517..8147126b6090 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -779,6 +779,16 @@ VMA read locks increment :c:member:`!vma.vm_refcnt` reference counter for their
 duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it via
 :c:func:`!vma_end_read`.
 
+Readers which have to be able to operate under the mmap read lock instead, for
+example because VMA locks are not available on the kernel configuration at
+hand, can use a :c:struct:`!struct vma_read_context`, initialised via
+:c:func:`!vma_read_context_init`. :c:func:`!vma_read_context_trylock`
+stabilises the VMA at an address with a VMA read lock (or with the mmap read
+lock on ``!CONFIG_MMU``), never waiting for the latter;
+:c:func:`!vma_read_context_lock_next` and
+:c:func:`!vma_read_context_mmap_lock` support VMA iteration; and
+:c:func:`!vma_read_context_unlock` releases whichever lock was taken.
+
 VMA **write** locks are acquired via :c:func:`!vma_start_write` in instances where a
 VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock is always
 acquired. An mmap write lock **must** be held for the duration of the VMA write
diff --git a/fs/proc/internal.h b/fs/proc/internal.h
index 6c18496aad93..3750eb2df159 100644
--- a/fs/proc/internal.h
+++ b/fs/proc/internal.h
@@ -502,19 +502,13 @@ extern unsigned self_inum, thread_self_inum;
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
index 43ee11e48e82..ca5652572d6d 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -135,59 +135,36 @@ static void release_task_mempolicy(struct proc_maps_private *priv)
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
-	err = lock_next_vma(&priv->rvmi, last_pos, ULONG_MAX, &vma);
+	vma_read_context_unlock(lock_ctx);
+	err = vma_read_context_lock_next(lock_ctx, &priv->rvmi, last_pos,
+					 ULONG_MAX);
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
@@ -195,7 +172,7 @@ static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
 #if defined(CONFIG_PROC_PAGE_MONITOR) || defined(CONFIG_NUMA)
 static void drop_rcu(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return;
 
 	rcu_read_unlock();
@@ -203,7 +180,7 @@ static void drop_rcu(struct proc_maps_private *priv)
 
 static void reacquire_rcu(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return;
 
 	rcu_read_lock();
@@ -245,7 +222,6 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 static void *m_start(struct seq_file *m, loff_t *ppos)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx;
 	struct vm_area_struct *vma;
 	loff_t last_addr = *ppos;
 	struct mm_struct *mm;
@@ -258,8 +234,7 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
 	if (!priv->task)
 		return ERR_PTR(-ESRCH);
 
-	lock_ctx = &priv->lock_ctx;
-	mm = lock_ctx->mm;
+	mm = priv->lock_ctx.mm;
 	if (!mm || !mmget_not_zero(mm)) {
 		put_task_struct(priv->task);
 		priv->task = NULL;
@@ -267,7 +242,6 @@ static void *m_start(struct seq_file *m, loff_t *ppos)
 	}
 
 	rcu_read_lock();
-	reset_lock_ctx(lock_ctx);
 	/*
 	 * Reset current position if last_addr was set before
 	 * and it's not a sentinel.
@@ -320,12 +294,9 @@ static void m_stop(struct seq_file *m, void *v)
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
@@ -335,18 +306,18 @@ static int proc_maps_open(struct inode *inode, struct file *file,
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
@@ -518,42 +489,37 @@ static int pid_maps_open(struct inode *inode, struct file *file)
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
-	err = lock_next_vma(&rvmi, addr, ULONG_MAX, &vma);
+	err = vma_read_context_lock_next(lock_ctx, &rvmi, addr, ULONG_MAX);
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
@@ -605,7 +571,7 @@ static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *l
 
 static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 {
-	struct proc_maps_locking_ctx lock_ctx = { .mm = mm };
+	struct vma_read_context lock_ctx;
 	struct procmap_query karg;
 	struct vm_area_struct *vma;
 	struct file *vm_file = NULL;
@@ -638,7 +604,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 	if (!mm || !mmget_not_zero(mm))
 		return -ESRCH;
 
-	reset_lock_ctx(&lock_ctx);
+	vma_read_context_init(&lock_ctx, mm);
 	vma = query_matching_vma(&lock_ctx, karg.query_addr, karg.query_flags);
 	if (IS_ERR(vma)) {
 		err = PTR_ERR(vma);
@@ -712,10 +678,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
 		vm_file = get_file(vma->vm_file);
 
 	/* unlock vma or mmap_lock, and put mm_struct before copying data to user */
-	if (lock_ctx.mmap_locked)
-		unlock_ctx_mm(&lock_ctx);
-	else
-		unlock_ctx_vma(&lock_ctx);
+	vma_read_context_unlock(&lock_ctx);
 	mmput(mm);
 
 	if (karg.build_id_size) {
@@ -756,10 +719,7 @@ static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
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
@@ -1259,7 +1219,7 @@ static const struct mm_walk_ops smaps_shmem_walk_vma_lock_ops = {
 static const struct mm_walk_ops *
 get_smaps_walk_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return &smaps_walk_ops;
 	return &smaps_walk_vma_lock_ops;
 }
@@ -1267,7 +1227,7 @@ get_smaps_walk_ops(struct proc_maps_private *priv)
 static const struct mm_walk_ops *
 get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return  &smaps_shmem_walk_ops;
 	return &smaps_shmem_walk_vma_lock_ops;
 }
@@ -1410,7 +1370,7 @@ static int show_smap(struct seq_file *m, void *v)
 static int show_smaps_rollup(struct seq_file *m, void *v)
 {
 	struct proc_maps_private *priv = m->private;
-	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
+	struct vma_read_context *lock_ctx = &priv->lock_ctx;
 	struct mm_struct *mm = lock_ctx->mm;
 	struct mem_size_stats mss = {};
 	unsigned long last_vma_end = 0;
@@ -1430,7 +1390,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 
 	hold_task_mempolicy(priv);
 	rcu_read_lock();
-	reset_lock_ctx(lock_ctx);
 
 	vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, 0);
 	vma = proc_get_vma(m, &pos);
@@ -1468,9 +1427,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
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
@@ -1478,7 +1437,6 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
 			 * we will fall back to mmap lock again.
 			 */
 			rcu_read_lock();
-			reset_lock_ctx(lock_ctx);
 			/* Resume from the last position. */
 			pos = last_vma_end;
 			vma_rcu_iter_init(&priv->rvmi, mm, &priv->iter, pos);
@@ -1494,12 +1452,9 @@ static int show_smaps_rollup(struct seq_file *m, void *v)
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
@@ -1526,6 +1481,7 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
 {
 	int ret;
 	struct proc_maps_private *priv;
+	struct mm_struct *mm;
 
 	priv = kzalloc_obj(*priv, GFP_KERNEL_ACCOUNT);
 	if (!priv)
@@ -1536,13 +1492,14 @@ static int smaps_rollup_open(struct inode *inode, struct file *file)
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
 
@@ -3493,7 +3450,7 @@ static const struct mm_walk_ops show_numa_vma_lock_ops = {
 static const struct mm_walk_ops *
 get_show_numa_ops(struct proc_maps_private *priv)
 {
-	if (priv->lock_ctx.mmap_locked)
+	if (vma_read_context_is_mmap_locked(&priv->lock_ctx))
 		return &show_numa_ops;
 	return &show_numa_vma_lock_ops;
 }
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index efe8d9498771..fc8288445df9 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -687,6 +687,126 @@ static inline void mmap_read_unlock(struct mm_struct *mm)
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
+ * @from_addr: The address to continue from (inclusive), normally the end of the
+ *             previously returned VMA.
+ * @end_addr: Upper bound of the search range (exclusive); pass %ULONG_MAX for
+ *            no upper bound.
+ *
+ * Wrapper around lock_next_vma() that stores the read-locked VMA in
+ * @context->locked_vma on success (or NULL if there are no more VMAs in
+ * [@from_addr, @end_addr), including when @from_addr >= @end_addr).
+ *
+ * Context: The RCU read lock must be held.
+ * Return: 0 on success, -EOPNOTSUPP on !CONFIG_MMU, -EINTR if interrupted
+ * while waiting for the mmap lock, or -EOVERFLOW if the VMA has too many
+ * readers.
+ */
+static inline int vma_read_context_lock_next(struct vma_read_context *context,
+		struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		unsigned long end_addr)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
+	VM_WARN_ON_ONCE(context->mm != rvmi->mm);
+	return lock_next_vma(rvmi, from_addr, end_addr, &context->locked_vma);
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
index f25f5585e578..d504417d8bc4 100644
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
+		 * the mmap lock on !CONFIG_MMU. Waiting for the mmap lock is
+		 * unsafe here, because the caller BPF program might already
+		 * hold it, causing a deadlock, so it is only trylocked. Once
+		 * the lock is released, the VMA may be freed.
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
index 8b50c7bdcdad..0d86999f421f 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -374,6 +374,74 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	return NULL;
 }
 
+#ifdef CONFIG_MMU
+static struct vm_area_struct *__vma_start_read_unlocked(struct mm_struct *mm,
+		unsigned long address, bool try_lock)
+{
+	struct vm_area_struct *vma;
+
+	/* Fast path: return stable VMA covering 'address': */
+	vma = lock_vma_under_rcu(mm, address);
+	if (vma)
+		return vma;
+
+	/* Slow path: preclude VMA writers by temporarily getting mmap read lock. */
+	if (try_lock) {
+		if (!mmap_read_trylock(mm))
+			return NULL;
+	} else {
+		mmap_read_lock(mm);
+	}
+
+	vma = vma_lookup(mm, address);
+	if (vma && !vma_start_read_locked(vma))
+		vma = NULL;
+	mmap_read_unlock(mm);
+
+	return vma;
+}
+
+static struct vm_area_struct *
+__vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	struct vm_area_struct *vma;
+
+	vma = __vma_start_read_unlocked(context->mm, address,
+					/*try_lock=*/true);
+	context->locked_vma = vma;
+	return vma;
+}
+
+#else /* CONFIG_MMU */
+static struct vm_area_struct *__vma_start_read_unlocked(struct mm_struct *mm,
+		unsigned long address, bool try_lock)
+{
+	return NULL;
+}
+
+static struct vm_area_struct *
+__vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	struct mm_struct *mm = context->mm;
+	struct vm_area_struct *vma;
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
+	context->mmap_locked = true;
+	return vma;
+}
+
+#endif /* CONFIG_MMU */
+
 /**
  * vma_start_read_unlocked() - Find the VMA covering 'address' and read-lock it.
  * @mm: the mm_struct of the address space to search
@@ -390,26 +458,37 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
  * unlikely, a reference count overflow occurred, return NULL.
  */
 struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
-					       unsigned long address)
+		unsigned long address)
 {
-	struct vm_area_struct *vma;
-
-	if (!IS_ENABLED(CONFIG_MMU))
-		return NULL;
-
-	/* Fast path: return stable VMA covering 'address': */
-	vma = lock_vma_under_rcu(mm, address);
-	if (vma)
-		return vma;
+	return __vma_start_read_unlocked(mm, address, /*try_lock=*/false);
+}
 
-	/* Slow path: preclude VMA writers by temporarily getting mmap read lock. */
-	mmap_read_lock(mm);
-	vma = vma_lookup(mm, address);
-	if (vma && !vma_start_read_locked(vma))
-		vma = NULL;
-	mmap_read_unlock(mm);
+/**
+ * vma_read_context_trylock() - Find the VMA covering 'address' and stabilise
+ * it for reading, without waiting for the mmap lock.
+ * @context: An unlocked VMA read context initialised with
+ *           vma_read_context_init().
+ * @address: The address that the VMA should contain.
+ *
+ * Read-locks the VMA like vma_start_read_unlocked() does, except that the slow
+ * path uses mmap_read_trylock() and fails if the mmap read lock is contended.
+ * This is for callers which must not wait for the mmap lock, for example
+ * because they might be running in a context which already holds it.
+ *
+ * On !CONFIG_MMU, where VMA locks are not available, the mmap read lock is
+ * left held instead to keep the VMA stable.
+ *
+ * Return: The VMA spanning @address, to be released with
+ * vma_read_context_unlock(), or NULL if there is none or it could not be
+ * locked (including on vm_refcnt overflow), in which case no lock is held.
+ */
+struct vm_area_struct *
+vma_read_context_trylock(struct vma_read_context *context,
+		unsigned long address)
+{
+	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
 
-	return vma;
+	return __vma_read_context_trylock(context, address);
 }
 
 static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
-- 
2.98.0.rc2.307.g244b56dba8-goog


