Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D81DC606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ny10AZ50
Received: by kanga.kvack.org (Postfix)
	id A28256B05B5; Sun, 13 Dec 2026 21:27:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B29E6B05BF; Sun, 13 Dec 2026 21:27:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87A556B05C0; Sun, 13 Dec 2026 21:27:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 54CCD6B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:27:13 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D7002A8805
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:27:12 +0000 (UTC)
X-FDA: 85541001504.06.2A920B9
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf27.hostedemail.com (Postfix) with ESMTP id 21CB54000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:27:11 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ny10AZ50;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 3rFIfawYKCC8dfcPYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--surenb.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3rFIfawYKCC8dfcPYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797215231;
	b=StVcqJW7HSODKYXLemagjPNhag06hQbILuEB3NMtTt1kcEm0lN9Bdnas9qRlA2VRDoxVq3
	+D8/+I9RF36HWFR3aVokH7wQgeZ3AN6sy60ehwAQLxyaKIAwSPg/8kZIdxZYSe54fUIgqG
	3VgKbBBemkf8NFQ/QM1mwlXhYKi0j2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797215231;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k9coxOw4f9teGvzjAa6ph0x1kXzOcLNdri2z0GKmx4M=;
	b=0htq9suRFr6TxlFbYYKyJw1tvhkilu/dKAyeCOvbJtK6o7Elz7TyIK7edN4VQVpn/5po7A
	DVfKjJRfKYZkHpQmcjok1b12iGRlPZSGv/TQBAItBBM2nmFoyudTRoAPcrE4ygsBwtY0ET
	NcywH/zd7GxVfAYjFUyAL/ZmHLNBm7I=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ny10AZ50;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 3rFIfawYKCC8dfcPYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--surenb.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3rFIfawYKCC8dfcPYMRZZRWP.NZXWTYfi-XXVgLNV.ZcR@flex--surenb.bounces.google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd66551e02cso2741311a12.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797215230; x=1797820030; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9coxOw4f9teGvzjAa6ph0x1kXzOcLNdri2z0GKmx4M=;
        b=ny10AZ50zcz159zLhIha/a7F3IlKaa1xxJhPGmVkxbsSk0txKYbMA2db/7QLAIGC5R
         IYJ6/cZGBcbyLukNQgIMd76NdrjSxRBaKvsUQgS0qffLxtesfJ+s9Je/EEa/rIi4WSnO
         YP7YGQEBlojYia3ZAwDziP6DcrHJGbR4v4wqaFDuKuWcRLs73CGi9sgjCTXyfV1Sf4PZ
         cAN24Stf803cAJyf0xoYlqWK75yg0svx7VfcWWkgC5mFmm0PxSHDBOXlO3jhY5SnJDPt
         NLJXJKeJSIQhRILN/IwmIjI0GAJSq5TvZiDTF3BEoV5hln5gQTLNeVI07uGXgT7Z8fa6
         7FRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215230; x=1797820030;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9coxOw4f9teGvzjAa6ph0x1kXzOcLNdri2z0GKmx4M=;
        b=GjAiRlslV03sIZGEV0xIUxri5+Bx5Bo8Uguich76MmBn5C8c/ydhz/+CPo3ByhZ9ig
         Zm0MXlHU9hOomhv1W89WVqCcrZGEb+SePxlhfU1tnRYZkYEc1UWZV0PYni6lpR+iLfan
         PdIdmN/QAknvnNXQ1TSMnvJF2QJETbTaqvmbExQNA+d3/1nMaHQH5Bs1wweZnXcTyx0J
         Q2/b0cTC2UR39s6xbQ4EFuiPrbviDNCTYVjkXahYbJSFEX0EqEOdrY2+lPow0eyVOgdb
         eoj7KiL2IETNPcLjO6zV4zC26zl0Mru9JHDyXoZ7u0P01xvL8AoU5s3VSoO14qSBlDcX
         VUeQ==
X-Forwarded-Encrypted: i=1; AL+hErG0eJ41CeGhPdPEq98jxOGQ45KQDkL5Df6ae8QaH2+xDWubSfYLTMrIInvrYHcVmsKQ+fy5taSo3g==@kvack.org
X-Gm-Message-State: APuU4Z+8eNn7BgCQMTg/5ccqmRvHrlwG2/U8ucsUTAfOutLLfsiH/TVu
	GkeBYnnc7VJKtamrKpGSRDlr7pR4z31VTy6LoJ38xanT+1/3DVlSWR4e++WLkOv4ly6JwJdH/HZ
	MWuR8qw==
X-Received: from dlad28.prod.google.com ([2002:a05:701b:221c:b0:1b7:7751:f9])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2391:b0:389:ae9d:d3dd
 with SMTP id 5a478bee46e88-389fc9a2c06mr6804009eec.40.1797214892966; Sun, 13
 Dec 2026 18:21:32 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:23 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-3-surenb@google.com>
Subject: [PATCH 2/4] mm/vma: return distinct error codes from vma_start_read()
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
X-Rspamd-Queue-Id: 21CB54000C
X-Stat-Signature: y8wm67bj8hdh1ozjjhcdcy9zqxzjrfxe
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797215231-214895
X-HE-Meta: U2FsdGVkX18wh9UQAYOoiTCUMh2w+n2sacKybU7MJKs2bUz0G0RGBXiPGH+aV8CmMblhix8EcvDj88Tdwi5oSh+gsTi6lf34tdIFC/CNFejWvONQs9bylA2aQB/hHyTNhwpLE/Eqqv7Tk5bxT45SZAmPOzrVaaQa+MOYHdgdll00GzUdqQrnALl7ir7WqGvSz8Lc9NEqDsgiuAp5W2EndLYOQWtRSYZD5f5eay7h1og2LRF3F27VwOM11lrBUj+ORrc6jaZGcyJ4Rvq1uO+/v3Vd8sabBvtujHTW/a3VO7AtdALE3o5fJSfljjR705knEuSfFdOHnqRAl4cTXICf6VtEJ5R5kw6DLotkmxryIUhVd91WdgyiLVNT5IgygcbigFvKaR/v5zWBmsyhqG9bVLIl3xV4Hgyt1t6MBCqN70U2pdFVEUJSRUUeuDv+tFB+e5yWzfDca0lJLiidLK2mUiNg4p2T4iCqOLuJJWIPAU2sSq7+MoK7ZLd/DXeOiFe4H5gs1XjKde64s4xkEwFsj26XKWb2Fc183LRHMR6UnNVjma8hofUrafXYDg6+760o3jVg1Iuj8v7V92nrfA/F1+pmETVQzvMTJ/ypfi+FBkkuCZe7NkQjljlwfJQ0pYPdhsbVUK+WmkL+bgEvds65E3MSDGype5Hu/zCLd+Jq5n1x0GvpDS9L96jludIFPg/xqV+6RSmorq0oymR1UkyVWgP7YuhERv4SIoITyUPbsEgbkDKgD9pXbf/O5Ch7ih0WHNNg2VvvyijdrxNcAN9ItBQN7oSNv5vcdh9AQq8GYO6JtSfIQSKXXPNSFyI46H2kxgALfw6FHFmsgQvUTOMHZsOBoaUz3CgRjcmO3GhEsih02SaYvAG9LXacIscjR6X/2raajjbtjENGFNuS4IIs5/0uJsk48eMQdyTXrXk6Ln1q9EFyoTzN63L2sew1dfwTym82xfTmzLEw2eybDKK
 rgd3v2wX
 fyTNdImeR0EqYpFUrGJPxATl5mg++hFCvMVlIm9FftL/jvGIkFHHgaCoGDyqM7scuN5VoAz4wI88wWA51vieYE09DqKdQVpqL9u9TzsXOGV7XfvGJAEFxpY11hTu/ikE18ltCOy1a5o8aHBHWFC+EUp+9eRxP9agTReku4OLTvTEPuaB65BQ+k7s7JMYAAzVJhKfA/lXWUAxkPpG2qH2OqfpD88crTEu5M6wJsBRx9jpuPTaV3c3qakKlE7/LsUT+/ebPIN2go5K6H/oKAuovywESCwkkRe+mIYnpwtNiWqY+IFmNlYFY8YoGxyO2GXuvApaKnppAGvWqy5PXoz8VgSLEhkCRcpdp/GGJae4GwCqTVDD0ghZoV60KZVC8kJLR2J8qp25UMf5KokRYFcDVB3oTAcXcZqCfzAsAupCs0x1pAzX8MZP6wbpreChR9C8csaCu5AmqAHkPS3tO8JGKs26CBcLRL7KhJ9i2jjy6P9PuAaGhKRSpDQipGUUTDp2/3uAmo4adMNkuYQ3dcWsdBF8FkwQCBQbwjhqyFbaXGarzk4jB29uOWahr61d06t77iXE/BYuUFNJtAxDWJX8vIEVZxSuiGEZoR+vggKQu3EquieXQqMJG/EcHUDnbMv8vXqMOLT5p86DqAnD/qaDZLHUZGye2AI8CR6w7d5PWVgMBDvDfjPo3Uh5F4Y/NrC2kjUaKXgk5Qgr0/Tu1NPbVTHTLS9mgPt7bk8+rHgIitcd1a4PvuAglZQ59TtHXa2CwhicUMb+Nqj3NmqRVkVRs3q++BDNaFG/nevA5UtShJkQA8pCuurjQSRSgaZUShEZbC+B+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vma_start_read() reports failure in two ways: ERR_PTR(-EAGAIN) if the VMA
got detached, in which case the lookup should be repeated, and NULL for
everything else. The latter lumps together a write-locked VMA, which is
worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
which is not going to go away by retrying.

Give each failure its own error code and stop returning NULL from
vma_start_read():

  -EAGAIN     the VMA got detached, repeat the lookup;
  -EBUSY      the VMA is, or appears to be, write-locked;
  -EOVERFLOW  the VMA has too many readers.

Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() too
and update its users in fs/proc/task_mmu.c accordingly.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 Documentation/mm/process_addrs.rst |  8 +++++---
 fs/proc/task_mmu.c                 |  4 ++--
 include/linux/mmap_lock.h          | 19 ++++++------------
 mm/mmap_lock.c                     | 32 +++++++++++++++++++++---------
 4 files changed, 36 insertions(+), 27 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 04b649818cc1..e2f00cf3f12c 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -801,9 +801,11 @@ reference counter and sequence numbers belonging to the containing
 :c:struct:`!struct mm_struct` and the VMA.
 
 Read locks are acquired via :c:func:`!vma_start_read`, which is an optimistic
-operation, i.e. it tries to acquire a read lock but returns false if it is
-unable to do so. At the end of the read operation, :c:func:`!vma_end_read` is
-called to release the VMA read lock.
+operation, i.e. it tries to acquire a read lock but returns an error pointer if
+it is unable to do so: ``-EAGAIN`` if the VMA got detached and the lookup should
+be repeated, ``-EBUSY`` if the VMA is write-locked, or ``-EOVERFLOW`` if there
+are too many readers. At the end of the read operation, :c:func:`!vma_end_read`
+is called to release the VMA read lock.
 
 Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lock` has
 been called first, establishing that we are in an RCU critical section upon VMA
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 1a3e04c4fd78..c7394f80157e 100644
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
index e2651ebfd689..83dda71b59c4 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -217,8 +217,16 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * using mmap_lock. The function should never yield false unlocked result.
  * False locked result is possible if vma gets reused and attached to a
  * different mm before we lock it.
- * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
- * detached.
+ *
+ * Returns the read-locked vma on success, otherwise one of:
+ *
+ * ERR_PTR(-EAGAIN)    - The vma got detached from under us. The caller should
+ *                       repeat the lookup, it will find a different vma or
+ *                       none at all.
+ * ERR_PTR(-EBUSY)     - The vma is write-locked. The caller may wait for the
+ *                       writer by taking the mmap lock.
+ * ERR_PTR(-EOVERFLOW) - There are too many readers. The caller may use the
+ *                       mmap lock instead.
  *
  * The RCU read lock must be held by the caller.
  */
@@ -241,7 +249,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
 	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
-		return NULL;
+		return ERR_PTR(-EBUSY);
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -253,8 +261,14 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
-		/* return EAGAIN if vma got detached from under us */
-		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
+		/* The vma got detached from under us. */
+		if (!oldcnt)
+			return ERR_PTR(-EAGAIN);
+		/* A writer is excluding readers. */
+		if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
+			return ERR_PTR(-EBUSY);
+		/* Too many readers. */
+		return ERR_PTR(-EOVERFLOW);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -284,7 +298,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		return NULL;
+		return ERR_PTR(-EBUSY);
 	}
 
 	return vma;
@@ -301,7 +315,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
 
-	return NULL;
+	return ERR_PTR(-EBUSY);
 }
 
 /*
@@ -410,7 +424,7 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EAGAIN);
+			vma = ERR_PTR(-EOVERFLOW);
 	}
 
 	mmap_read_unlock(mm);
@@ -466,7 +480,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 
 	vma = vma_start_read(mm, vma);
-	if (IS_ERR_OR_NULL(vma)) {
+	if (IS_ERR(vma)) {
 		/*
 		 * Retry immediately if the vma gets detached from under us.
 		 * Infinite loop should not happen because the vma we find will
-- 
2.56.1.987.g2ec0ab4260-goog


