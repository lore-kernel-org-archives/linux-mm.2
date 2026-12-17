Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17872606A682
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YWO1Slo6
Received: by kanga.kvack.org (Postfix)
	id 028FC6B05B6; Thu, 17 Dec 2026 10:58:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C036B05B7; Thu, 17 Dec 2026 10:58:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E58BE6B05B8; Thu, 17 Dec 2026 10:58:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D68706B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:58:15 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7729D1A036B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:15 +0000 (UTC)
X-FDA: 85553931750.17.9CB00E5
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by imf17.hostedemail.com (Postfix) with ESMTP id B4B2840013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YWO1Slo6;
	spf=pass (imf17.hostedemail.com: domain of 3lAYkawYKCJEDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3lAYkawYKCJEDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523093;
	b=0K+4sjaDmsGpM53G6kz4hucf1XUF82/OIXoaUnE69VTx8L276uVJ+XCLmCog8Xhz3HUMEg
	RNZ1BJwONRgpxUYIKHHcwCG0sa5C9NEeAEtWyF2OF++gLooc0tGZ8qo6Q/hk+kMAzijIqo
	f97/R4HSj1NE7v4CDDwglla8Bf1rljk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523093;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pmFel/G2IRyJAFQaTAPaAqey5hANqp6R3L2wNnSxhQM=;
	b=QZZVLi64SRfse28IOUl0T8BVrIT2ME0XcjrXTe8FVtcn7CLK9pXoQ3GLAbRAHGOy+G9ha3
	5OWGgKUSyGHKazrS4+YQjGg8pBSK9Yh+0urjRku675hIR5Pyx/fRmckn7+YQQYY9/E0Ue3
	D/UcCy/Y2XVkpkbVZMx0fKNFz6WgaJY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YWO1Slo6;
	spf=pass (imf17.hostedemail.com: domain of 3lAYkawYKCJEDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3lAYkawYKCJEDFCz8w19916z.x97638FI-775Gvx5.9C1@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45e83fd0663so707994fac.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523093; x=1798127893; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmFel/G2IRyJAFQaTAPaAqey5hANqp6R3L2wNnSxhQM=;
        b=YWO1Slo66etzcXy4Z7ImWGmBDCWyqpGQZZJLQ4Bp5a6k/1/1JkpB5MArIH+650RVaB
         /JTwumxB2gmUjDe8sUvEc9+CMh+gFYsrP6g+FvCNW/9iyD3MAZMCpIT80pYyBVhwExji
         uUTbZKGqobOF3pMsZB87vAxMaESeYZLY2kTe4FoG+3s44x7DTRC5Vh5HwFEt0B8n5QBF
         7L9i1d00UpMGBaJ06lT8O30aP/l9DvUzv3X00Z8L5FkjCTZp9n2MiVWjq/5hLwEKtMLC
         +iFKkkojzESVoqcljHD3KSPTyB1D8iD3o69d9o3MBBtYOvZDvdkMGgZaoWMtgCTPuUt5
         IQrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523093; x=1798127893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pmFel/G2IRyJAFQaTAPaAqey5hANqp6R3L2wNnSxhQM=;
        b=wnNnNGYjZF3zhyG9xIBRfNgwTc7WXzRGonz8CkS2ByB+iPKfo3/qZqKr7ZlGL6upjG
         pUDfhMa+S7egeWTZv0B3FOaQZ9iDIn/n9/UqIbYm4jcT2J4qhcgSVo8f43BAdY0SXG60
         Y+3j9+SBvQSZVk10wfWhV/H7rjCAiidpz5FIzlTO8cTFMBCcBtafsmOesXgC54QdJQJg
         jKCikAyRhkcIMIVwR/mmCAjajwL0Ub7p3NmqQRsefp3FFziUa8AJ4GhF5LG1RtsU2XAE
         wQO9m6e08Cy1OoLSLxhKpika/BWw0dRnSZtxaAdAjVXgh2N1fvhPmC8Fsw0R9E3738IJ
         xsug==
X-Forwarded-Encrypted: i=1; AL+hErE6HXuXeHcWAMkEKNBM6EEd/sCNkhHOqo03pYd51HobxxIwZrAlrtR75kCzDumZeCL3kYWGePFq1g==@kvack.org
X-Gm-Message-State: AB4q+uGBl2Vm/+bM+poV5DKSyN/qLMnNAMEWbqvkBnguUw5PHH5ycUPp
	DdPTsgiB95G+nF5Cj6/g1+3eeCvJPBAnAUoBQACwJxwQDxnLvdX7OqBS0vSWG6B5ZjXUkqrngcH
	Ohvvy2A==
X-Received: from oackd11.prod.google.com ([2002:a05:6871:bb0b:b0:4a7:25a5:4c2e])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:aa86:b0:448:89e3:4c58
 with SMTP id 586e51a60fabf-50c8c1a8a10mr1503799fac.18.1797523092284; Thu, 17
 Dec 2026 07:58:12 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:53 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-3-surenb@google.com>
Subject: [PATCH v2 2/5] mm/vma: return distinct error codes from vma_start_read()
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
X-Rspamd-Queue-Id: B4B2840013
X-Rspam-User:
X-Stat-Signature: ne6aeme6eb518mxgumgehufezmw8zhmm
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797523093-260555
X-HE-Meta: U2FsdGVkX19HuA9yoeLZkA4Fgof5yIyj/rSKEBBiezoHHiLru94WEll+g5OwVP+HhU+cfX3stNOdYPVHyEAzm36OBCajQPj/0I7oQZqZamFIps4s+mGcwLaCHNef1UBoVfV4gITULoB+iH+OoAwVLZrGqBpUefRKpK+fUkGSbzzBVtfYVOIJeMXnNWrzsS7DiRRMIlE6BiSbVxLFbnl+mmihF5Bo+C3Zp5hPHnl33CJEYgmrFbCKCee1SVJiRahAZ1Be0r+J6kibxu4N1AQxbcbRaPxpM2bnfiyvv1jXPL6CCCQlYbzdeSJO4UwxkkUS9nHGg7plqNNlXyr+7i0gxHszJ/Iyz6yzqBLbDUpTF7Uc5G2s+Bps8FHhtqYEG8rtjdxP9GaldHd1PhYw7pQSux6CK+ki0DSyAfZrImdQrXIsaKyljAjuFoGixSPIXlZ1MwFuHOzdhyNCPYAEUoBiDg4uDAx+IRtj68SsrdYY/AK7ie4edcC5OgFPqLpJRkcSNSi+JNMKYF8kX6LhHCRLqjOeBqXFxYTB5B6sGCOmcCwOU20VXUkZnM5zewaIh+m8YFrfj8JvCW0tz5pALqKgE9iyeDoScCIJlfHnFaTPLrr15PgkFFkVHR+biWkH4SnHnaIBihaZDRqWrA/VK1xDJdHG8BMyRSYqtIUESD4AaaIpn93/5NGQFxKobHwmyA8DbGIs3TZIKs5hTn+M7Q5z7+NHZr6wwkzju5/6gA3lqlzK4JmAFjJx9T0BIhFv8msXDn3cp+7Tq6eHY0DNQNt7sP6zFXB/9F0ITgxiSnettmWtyJfQSN4cjNBIaXsGnLFq7FU2RXxoPyngcjokfr444+YVvktQUuCbp0xhiP37qnKOE65B/9GbYZLxsu1IP3THl2G2L9GJCZcIIEEg63PS1OI4ZH3pGKIjzpc73mMhqnpjjsYPE9OgUUzhQ2qxiIH/t2PNTIavP3MlG5gcpE7
 ffbLe48Y
 X0vkaWfmGNauc7CUwJ9dfoUVTXEF1na8IIe6lUyWGhiNruDU5zJitaIve0IHAlWvZfD3FSZ14TaYl2zeEsl6WW9cFm3yz5Bu5T0Xxpam5wCk3YLaa6D0QXtIytElmpAbZEGzge4I2oK4AEMvBISOeWgauPsSwArPZKO3yso4hSWc90qv48CUBFt5INTAaJer+u1GfAh314mgZxIzGz83YcqgDYXlvhNyYoO2+hb9eru0W7dBYo4pD2JKksrrHjRrH77M7M9u9a3FsE1eUdxbIcE18oMu9kwMHu1767d9aklAaJMEtWM3AfoCAB2LwvAmsSB4sHPxB0RDEDSQyORz64HJTR/Pp5AvxWOuwaIfhjmpq3DlkFK/n4gYX2CZI4iIWmOv+bdyTuqkm5f3BW3BrLRQoX9mdHYDwkQUkrkqW4BrdYvV6nAgre5kBmV38KRGeYDUze7F5icLfiRM6l7EGY5OZ5f0+ZvE7jDJkq3WLLL1wI0hz8Y/dFugMXU+sygkC4TQEAiMzLTh9BsefRAoX6WsawZ/lmv//4mZLtpg2jN2enyTLZKbnyM6DZLtv0uPuqGciXT1WJnhm74TwhJVx9KjdWjjMtzAi4pVTri64ImgNnTyuuKv8y/gZSgpwNBz5lXC1KQI8v6c69Pn/24cVPc4KE7OZk2AYc2FCXsoZzpOOWLRCnRGVTh0hAdQPEXZ97jWvqlgGOKCTJ0Cct3af6+e1TMNE9LyPJYSL/Tz3mkprVjwI23o3Z4Z68aL1t9DL2rwCZTwQFL53WKOJaXAZoJtuF+g/32nfSNAy4sJ0iS2MPNfpemL09EB2aw==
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
---
 Documentation/mm/process_addrs.rst |  8 +++--
 fs/proc/task_mmu.c                 |  4 +--
 include/linux/mmap_lock.h          | 19 ++++------
 mm/mmap_lock.c                     | 56 ++++++++++++++++++++----------
 4 files changed, 50 insertions(+), 37 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 04b649818cc1..e62924d0d437 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog


