Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 256FC606A33C
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZRN/PJRd
Received: by kanga.kvack.org (Postfix)
	id DEFFE6B05B5; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9F676B05B6; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C40396B05B7; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 77A896B05B5
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8146B403E1
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:44 +0000 (UTC)
X-FDA: 85588071408.23.C926462
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by imf26.hostedemail.com (Postfix) with ESMTP id B7020140002
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:42 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ZRN/PJRd";
	spf=pass (imf26.hostedemail.com: domain of 3xW0wawYKCMI02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=3xW0wawYKCMI02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335942;
	b=Nu+YVC2SU/ftu8asD5jDgMHbhfV7j8EFw2kW2JkvdhxE87ixRvrQ/REUQcE3fGo3vUHBRg
	1xtCLSB/mqKRP4Wib3pc422kZJSZ5Dzm1zf9RK/+xlKM1d8g5rFGRnrVuib8nDOuRusQ9Z
	2ZNKPnkQSdQpc/jM3VeN//CPdyU+JTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P95g2dqqRrt6NUKR0sJveG1UCFN1iyVVLtTIBT8iTWE=;
	b=dL6/Z7LqmLpWCh4dpUs2z4NHWq7uxVq06dzyugKi9yjFbmKa4vvnAb6Deek3psMjiBrOBn
	JkMaX9ZsRpQ86CgAK+iPKSKVOscIu1nmF4kMUcYrZL6D0UpktjwI3/Upe8XYkNc4leyqpj
	PUQYcvprHCclAgvvUbx2rMka2Rt6DZU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ZRN/PJRd";
	spf=pass (imf26.hostedemail.com: domain of 3xW0wawYKCMI02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=3xW0wawYKCMI02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so4711647c88.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335941; x=1798940741; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P95g2dqqRrt6NUKR0sJveG1UCFN1iyVVLtTIBT8iTWE=;
        b=ZRN/PJRdxJlyot7PXlwJJNrGiJVtrv++y9BJ1YbvZzJtC9uFvqs51TNJyUOZ49KsoI
         Y5VV9oCJPT8Ff6Xu4mfRV6ojEbppDdV2AMmfTut/p0hprh0As/hBNQ+8TeLWZliGGRkQ
         YvmIruJo6Wxh9zkbTRHz5bRzPDbbrVXaJvcJtU9k3hj3kQstiq5erqGhIi9g6kX0Oub6
         ZHYAdlfKq9YQm09n7fz7zkLH5pJCWJ54FzKc0bI47DAQLWD0KBNzUK/03AqxKq7c/SLA
         PTAkG81eevnrDu79JjAB9aJhZ1GIGHalyYhq8FkxdmSAcWqFZBsugGzFzh8TTQtacQl2
         gCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335941; x=1798940741;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P95g2dqqRrt6NUKR0sJveG1UCFN1iyVVLtTIBT8iTWE=;
        b=IZpIjI+AZRryZToOj6pcMFeAd7zxKO0mlIatUx8aiWQhC6Ea9RCetdWpTt5fuIkKgq
         SR315klJhWDp1EarF2XjwWskDlOzI4ggtVqk6zVLqBOMNRT3NkobcL+ji73hFsyS5Moa
         no5sH0oRBMagJvAwqTf4UkQvqBkmmPOM1RKzQqkzhC8Qq7pfMuLyE1ZGcuDLwizYSCsm
         wCMAcUWvepCWUr/G/usvBCnOdDLykVfoIFbaULf6jJE74b1syX6cwi1/qRhVWMitml4E
         46vi/oXgK6gSOPzkl8awJcM+9cFjC1NEYqMSe0gZc6RAcYM9QHRQBknbSRPIVQN1LKRQ
         8P4Q==
X-Forwarded-Encrypted: i=1; AL+hErEDRlwypH56O0M2Tnxc8Z+PP70g/eAjbW2fuX4l2rtLrkzGHmNVIj/hlg3TBYiPJv/NbVa/PkCGiQ==@kvack.org
X-Gm-Message-State: AB4q+uEAcQCFtFYRnJIaK0NRKoFvW/gg5CnAUGb31P/dUrC+nrT2W9gI
	nYM941UpTme1dUsVBNIOOZwpoGCTTQ7GJIHzgKQDMIZxXA79eaY8pq95dsjDnMBMp1qtwPgUoO1
	tGuMjsw==
X-Received: from dldyr27-n1.prod.google.com ([2002:a05:701b:451b:10b0:1c6:431:4d81])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12
 with SMTP id a92af1059eb24-1c9b78e390emr15204283c88.24.1798335941304; Sat, 26
 Dec 2026 17:45:41 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:29 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-3-surenb@google.com>
Subject: [PATCH v3 2/6] mm/vma: return distinct error codes from vma_start_read()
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
X-Stat-Signature: fs6h6bqyq16fpcqigft46gkththupcn9
X-Rspam-User:
X-Rspamd-Queue-Id: B7020140002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798335942-230386
X-HE-Meta: U2FsdGVkX19hLabJiuTOyxut9SZVsXmv0Q/PYo2Dd5GqgSQZ+s8xmNiwjWouGAgSneit5oucI0LquATqueFp5s4vovyV27rLF2oTJ8BoLvht0Gteq0AhLH+IPb37tRLCP311Tltme48mTuL7rALxbO1vMk+3UlNjs3luBidn3njbA1Q3mXAyUGMZS/V5qjxXOeH5y6DMXXtb+cUHR3Y5Dn+mtexYJMkOKCXWm5Yv9+xATZg/ANBPnahMo3ueweit3GVO0teUczmLYem1fccMVFGy/950tfq7e1CWeNxVIJay+qS+FYM5TB45yoSApYIPSK2stSMgtrk764TvD0zQajRF3ugFJw+ev431vwAz3e0BhPbtou1xNiOlaWwi0eoan0J7D+KHynDMGXhTWRmR5RMoHVX5eqEjOK6tph32p0fbUz0u6DTjR993tz5USb7oEfp7WfFgzZ9nlEMHpCNvqkdG2H6ZfjIrSxXSIBB7uUE8qsBoaSjIN6xOX9dsqsta39ht8tXFaH6+7oXsy+yzzMPUI7ah0ELln+bWC+pb03CBUzlZ/otJfdQg4h3U0q3kBuOoa4SMe7as9fi4NZQKWYikYetmDEq8e3EdoAZh6JBNl6SV6nc9Yx06/r7FT1LE+3t1kzEiRa8wrwfQHkmvzc+lsi67jH9XBEtX2wfwS6wDR2jf6mgOJKWLtdC2hUCrgbWCeH9pvdi9L/P9cv5iryZgHQ6xTJG0KJ0ynA1v99nB0gK8bgUCYPR8h5XqIwWiJQGl16t/Lx1a6WnJPJNebfCGzJB+3gMNVyLyISS12n6bwoM+rorBlpaasDeW6zhCzw9IB/K1YK4TcC/FvBHIJYWJ2K3FhQoyV7Gubjfpdj0OMUtHZWUT9VTy6yLzF46Ww7iYTegCB2TZ/FfHxC0TEaYXxdmoRsqmYwfgXxF9ETQoFdUXhLp1maKOvLpcxwtEUsZw+C6nn6UxHQLXs86
 1twafz+A
 nrUaAxQnzJ3NDRf/LH7XIMgw5S+d36Eog2sPdk63Gt4Tjlur+ug/EH+B1gBGbIts5ZhcfSn9uGInL4a6tH8F9BRnWLfpfWF3ubXNWv4id2+E5kHBaOiILC53P7rZTfYfbcvgElLxMqL3ZgSJR/MXgsEiZ4OHxdiaT25NUpNjgGKo9z962aXFhnyQSgIVQkwBgZVKx3Yj7j7w947J97JkLwpQnZA6KAkXNIiD+dTsdU2bjf4N9jcA0H9Xz8kuQIJ3Dniex3mTGa3RwZDDg39EGBJnE1NAjesbhBv+sb19perftu0uIDhnLLOFPRG8bLSn3gvLXku6VO1s9/qf/L5/LHpqIGBQOzmwWAanxkx41YgjFo39T7NjQ1z9lfm0lJJN3OCYN5RlKwegQoUdvuI78we8atJnplQokaBY5N2z2gSAtgWhttjrIlogCELTCvG0T4z+fP391vgyUyLjuXSmhsfKn0p5w/dnzuIRdo0/b4gbFuODSDsfS+dC/4YBXuvEXJJq3VLeh1txpBhmIehxYjCoIss2PWS5uD3OSFMc7X8tSkq/zO+s5GyqafTgCqvs5LDf9yPWLXwFM0RzzsjSrXPXWe59ue9OSA7H+MbKfNm8f5yLFzgJgImJDHqbDY9sd1TIng3UUlgnu9NW4ZF4H8oj2ahCF0egIFwhH2ZXwgSoR+Ee0EPtm3FeGbwWdLP7ZcS9LDSQH7rWYaDaoc7W5n80NZ+1VFLWAlYjTJembCe1RE4VUhDh3ujP6cBsYU5wwNj2NA4qWq7rJF/4kuTXJB4n+hvHSVvS6QHKsHHjrUs+f0bQtEaoFDFh7osl0KqkVCcL6uc+s12o83a0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vma_start_read() takes a VMA pointer and returns that same pointer on
success, while reporting failure in two ways: ERR_PTR(-EAGAIN) if the VMA
got detached, in which case the lookup should be repeated, and NULL for
everything else. The latter lumps together a write-locked VMA, which is
worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
which is not going to go away by retrying.

Change vma_start_read() to return an int instead of a VMA pointer: 0 on
success and a distinct negative error code for each failure:

  -EAGAIN     the VMA got detached, repeat the lookup;
  -EBUSY      the VMA is, or appears to be, write-locked;
  -EOVERFLOW  the VMA has too many readers.

Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() too
and update its users in fs/proc/task_mmu.c accordingly.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/mm/process_addrs.rst |  8 +++--
 fs/proc/task_mmu.c                 |  4 +--
 include/linux/mmap_lock.h          | 19 ++++------
 mm/mmap_lock.c                     | 56 ++++++++++++++++++++----------
 4 files changed, 50 insertions(+), 37 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 761c48bc85db..1210265cd517 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -801,9 +801,11 @@ reference counter and sequence numbers belonging to the containing
 :c:struct:`!struct mm_struct` and the VMA.
 
 Read locks are acquired via :c:func:`!vma_start_read`, which is an optimistic
-operation, i.e. it tries to acquire a read lock but returns false if it is
-unable to do so. At the end of the read operation, :c:func:`!vma_end_read` is
-called to release the VMA read lock.
+operation, i.e. it tries to acquire a read lock, returning 0 on success or a
+negative error code if it is unable to do so: ``-EAGAIN`` if the VMA got
+detached and the lookup should be repeated, ``-EBUSY`` if the VMA is
+write-locked, or ``-EOVERFLOW`` if there are too many readers. At the end of the
+read operation, :c:func:`!vma_end_read` is called to release the VMA read lock.
 
 Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lock` has
 been called first, establishing that we are in an RCU critical section upon VMA
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index cfd677c078b9..87b9d3ee5210 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 	/* Store previous position to be able to restart if needed */
 	priv->last_pos = *ppos;
 	if (IS_ERR(vma)) {
-		if (PTR_ERR(vma) == -EAGAIN && fallback_to_mmap_lock(priv, *ppos))
+		if (PTR_ERR(vma) == -EOVERFLOW && fallback_to_mmap_lock(priv, *ppos))
 			goto retry;
 
 		/* Advance to avoid spurious buggy seq warning in dmesg */
@@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 		return vma;
 	}
 
-	if (PTR_ERR(vma) == -EAGAIN) {
+	if (PTR_ERR(vma) == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
 		mmap_read_lock(mm);
 		vma = find_vma(mm, addr);
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..e42f391a8ab7 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
  * VMA can't be detached while we are holding mmap lock, therefore in practice this
  * function can fail only when there are so many readers that vm_refcnt overflows.
  * The failure case is very unlikely and is already annotated as such internally.
+ *
+ * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
  */
 static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
 {
@@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int
 	return true;
 }
 
-/*
- * Use only while holding mmap read lock which guarantees that vma lock is not
- * contended (nobody can concurrently write-lock the vma). vma_start_read() need
- * not be used in such cases, as the mmap lock already excludes VMA writers so
- * its sequence number checks are redundant.
- * This functionality is used to obtain vma read lock and drop the mmap read lock.
- *
- * VMA can't be detached while we are holding mmap lock, therefore in practice this
- * function can fail only when there are so many readers that vm_refcnt overflows.
- * The failure case is very unlikely and is already annotated as such internally.
- */
+/* See vma_start_read_locked_nested(). */
 static inline bool vma_start_read_locked(struct vm_area_struct *vma)
 {
 	return vma_start_read_locked_nested(vma, 0);
@@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR if the
- * process was interrupted.
+ * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
+ * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
+ * which case the caller may fall back to using the mmap lock.
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index e2651ebfd689..785ebd909c18 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -217,13 +217,19 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * using mmap_lock. The function should never yield false unlocked result.
  * False locked result is possible if vma gets reused and attached to a
  * different mm before we lock it.
- * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
- * detached.
+ *
+ * Returns 0 on success (the vma is now read-locked), otherwise one of:
+ *
+ * -EAGAIN    - The vma got detached from under us. The caller should repeat
+ *              the lookup, it will find a different vma or none at all.
+ * -EBUSY     - The vma is write-locked. The caller may wait for the writer
+ *              by taking the mmap lock.
+ * -EOVERFLOW - There are too many readers. The caller may use the mmap lock
+ *              instead.
  *
  * The RCU read lock must be held by the caller.
  */
-static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
-					     struct vm_area_struct *vma)
+static int vma_start_read(struct mm_struct *mm, struct vm_area_struct *vma)
 {
 	unsigned int vma_seq;
 	unsigned int mm_seq;
@@ -241,7 +247,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
 	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
-		return NULL;
+		return -EBUSY;
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -253,8 +259,14 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
-		/* return EAGAIN if vma got detached from under us */
-		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
+		/* The vma got detached from under us. */
+		if (!oldcnt)
+			return -EAGAIN;
+		/* A writer is excluding readers. */
+		if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
+			return -EBUSY;
+		/* Too many readers. */
+		return -EOVERFLOW;
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -284,10 +296,10 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		return NULL;
+		return -EBUSY;
 	}
 
-	return vma;
+	return 0;
 err_unstable:
 	/*
 	 * If vma got attached to another mm from under us, that mm is not
@@ -301,7 +313,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
 
-	return NULL;
+	return -EBUSY;
 }
 
 /*
@@ -314,6 +326,7 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 {
 	MA_STATE(mas, &mm->mm_mt, address, address);
 	struct vm_area_struct *vma;
+	int err;
 
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
@@ -322,19 +335,22 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	rcu_read_lock();
 	vma = mas_walk(&mas);
 	if (vma)
-		vma = vma_start_read(mm, vma);
+		err = vma_start_read(mm, vma);
 	rcu_read_unlock();
 
-	if (IS_ERR_OR_NULL(vma)) {
+	if (!vma)
+		goto inval;
+
+	if (err) {
 		/* Check if the VMA got isolated after we found it */
-		if (PTR_ERR(vma) == -EAGAIN) {
+		if (err == -EAGAIN) {
 			count_vm_vma_lock_event(VMA_LOCK_MISS);
 			/* The area was replaced with another one */
 			mas_set(&mas, address);
 			goto retry;
 		}
 
-		/* No VMA at this address, or we failed to lock it */
+		/* Failed to lock the VMA */
 		goto inval;
 	}
 
@@ -410,7 +426,7 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EAGAIN);
+			vma = ERR_PTR(-EOVERFLOW);
 	}
 
 	mmap_read_unlock(mm);
@@ -448,6 +464,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
 	struct vm_area_struct *vma;
+	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
 retry:
@@ -465,19 +482,20 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		goto fallback;
 	}
 
-	vma = vma_start_read(mm, vma);
-	if (IS_ERR_OR_NULL(vma)) {
+	err = vma_start_read(mm, vma);
+	if (err) {
 		/*
 		 * Retry immediately if the vma gets detached from under us.
 		 * Infinite loop should not happen because the vma we find will
 		 * have to be constantly knocked out from under us.
 		 */
-		if (PTR_ERR(vma) == -EAGAIN) {
+		if (err == -EAGAIN) {
 			/* reset to search from the last address */
 			vma_iter_set(vmi, from_addr);
 			goto retry;
 		}
 
+		vma = NULL;
 		goto fallback;
 	}
 
@@ -499,7 +517,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 
 fallback:
 	rcu_read_unlock();
-	if (!IS_ERR_OR_NULL(vma))
+	if (vma)
 		vma_end_read(vma);
 	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
 	rcu_read_lock();
-- 
2.98.0.rc2.307.g244b56dba8-goog


