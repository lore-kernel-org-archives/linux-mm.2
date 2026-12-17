Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAB94606A684
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YYBJ5iCr
Received: by kanga.kvack.org (Postfix)
	id EF9276B05B9; Thu, 17 Dec 2026 10:58:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECE3E6B05BA; Thu, 17 Dec 2026 10:58:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE3D56B05BB; Thu, 17 Dec 2026 10:58:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B29B76B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:58:21 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 411E91A0381
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:21 +0000 (UTC)
X-FDA: 85553932002.14.7718C72
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7C0492000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YYBJ5iCr;
	spf=pass (imf31.hostedemail.com: domain of 3mgYkawYKCJcJLI5E27FF7C5.3FDC9ELO-DDBM13B.FI7@flex--surenb.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3mgYkawYKCJcJLI5E27FF7C5.3FDC9ELO-DDBM13B.FI7@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523099;
	b=ig7nfMsANga/TZh2VMVFaBBbJuyX1IpN5ENa5pMVgHis90ShpuE9nOayvWeuz1w4dpHADh
	PdJCRwzNnL5Dx6fztlWhZpQCHHqX/GoBmVs2DMhoZcLumAuOpfYiuq68DbFcE3nYKVOoId
	/AMVprhMyDLm5ZXNpm3SKZyvBkuVxZ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523099;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AWtrXo5z5dCPcg5LmwvtiX5AmEW0I24zIg/f6gbPrFA=;
	b=jKYjNR7hi9w14uNeXwMWKsDwraIF/GFMGZ3vlNuoBQI8CHSDEyT1dCRzpRcqYIU01zFoZL
	NKyx6g7XspAQvF3MZHgTDmtoKiESszEwwp7MNtol77fmApyCa/jvC8xPV62qEvkfRqj6Gx
	nlwsLv57EPlw7t+5vGiTQPeC3xpTBYQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YYBJ5iCr;
	spf=pass (imf31.hostedemail.com: domain of 3mgYkawYKCJcJLI5E27FF7C5.3FDC9ELO-DDBM13B.FI7@flex--surenb.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3mgYkawYKCJcJLI5E27FF7C5.3FDC9ELO-DDBM13B.FI7@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b2d1eb484aso782424b6e.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523098; x=1798127898; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWtrXo5z5dCPcg5LmwvtiX5AmEW0I24zIg/f6gbPrFA=;
        b=YYBJ5iCr5wFiJg85hgEoLMdevUHrwxC821oyv+IQKwGwGNE5cb08Xi+GGJnpeEjqls
         SJpBp1xDRjn2rDLWt7r9oKuU5VMocES94EzxCWejHPVaUi0WXqvZ1uooQzAiTVEa7aaK
         1YmCOIr3WDPqKBD18zHx1FglS/nFlzJBr9Xa+FJJ3Shlo/rBN2mE4JLmLgezuZYv5VRk
         jbLlHXO+tiio8Bbi5bIKFhIW9H7CruQMhuX4DFJU/XFNyiVOK+CFm5OGdW31m9SSrv/u
         mSEMtzzaf1OjJ5e23lEmTFSEcY4tT9QdISZOgPK0SnsA5SxPcXH6cKPM91NJdWFrG1Jj
         wIAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523098; x=1798127898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWtrXo5z5dCPcg5LmwvtiX5AmEW0I24zIg/f6gbPrFA=;
        b=yhkJu2DBHRHKXMvvdXXh6Qj8SaaOv6NYE2hCv4XJw1WmCIdY5saZq64Li0o6agWaX1
         UDFXhZHtcvMrNJt37dx0WC7LD41DIrNS2X+c1oVLa9SHHL+b8OexlvT9I+Y2ylVge0W+
         ITNFkpS/Z07rmEOTW7IPfcfruahv+/b0njRAPnGrTotBOxsKs7nrJMn7Ep6Ni3WESuNv
         rln1y5K66z0Fs04962Bn4rC2NObYeArEb7OZ+wRb6q+OzsxsIa3w3yl01WSA/D2vLwS0
         HBgBus/zAu+kPMyK8tXBcXF2bBwHxF+ty9SZgvfmfk0yhsk0UuU8rz9cqQUAh/unrO30
         txpQ==
X-Forwarded-Encrypted: i=1; AL+hErH2WLNnORcDybznwzGot629xA3sjau72G4fetkewmNADojsUcpWRTnImMue3Bb/W23rjTHO/+JWpg==@kvack.org
X-Gm-Message-State: AB4q+uF3gPbHCzoUTQfyF7elzok5DXumTIHx0aQMqdrxE0FTgnhRRALQ
	cqt6SQTP//EMb1a+WbmInbkjezIfuGOVEhGpNu5GvGSlH2nTD6slh6lGGNG/D6PIWfpULI65IK+
	vbhB4zA==
X-Received: from jaan28-n2.prod.google.com ([2002:a05:6638:aadc:20b0:624:431a:23ce])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c2cc:b0:580:4e95:e93b
 with SMTP id 5614622812f47-582737daacemr1748756b6e.40.1797523098336; Thu, 17
 Dec 2026 07:58:18 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:54 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-4-surenb@google.com>
Subject: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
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
X-Stat-Signature: y3963h8euqt71yfahfwngnyxgjadk5tm
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7C0492000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797523099-873212
X-HE-Meta: U2FsdGVkX18AofLBtLs4Mq1NjCcwXFUpBVeJKoCh1uN54FG9V7Zw1rliPZ1klluFlYJBcPDT5YQosYXucwLTIx/CVeEe+vRCsHVeS7oBEv955maOJRnK0EbqmaSgooz1hNP9lxNrn2JzNNvhDthHwc3g0v+kWMRfu7Ib2kyE3Z/qwOFj4+FJ64UgFPiKa3b8OxlB1RkcIspddJFWqbHnD/vRW8FGS63UAYGh/w/ZJEJC7tLNKFeSIp9DjOkleV/Jz9c2536fmCohRt6lBlqwhvE07WsdcMM+EKsndugDO5C75pFcypVrOlwoqJepJaBnfD23Dc1jSYRq1aZM7dwRtY/dLE2XHMB3qESWYMjt+D0VMTWtX5cMqud4AKA4elRgr/IPFQzSHxL7nXkDPt+Zg7rIlIY9YL0ddlm7qcMXrVo2QhynW3xefeAwIJYy/4YhsT3kIaNUHtgB2CRUgurNmo+/x7KhJvrsEO3zh0qC29kaztXk8CiRTX7tWXSwzKW2Cbv1GBf7TBJZLD7pTUAxHkm7/3yuDMDxIlTap7JOty2pD4KVfcBl248UYItKmuvGvGaK3cy1kV58eCPAUNnsg6Oz/MTGJB5kFN2lSKQyC9837aCBlqGhXAShs4hexon2hRyiPvBos0AbtGBL3KCdcNe5ALZN+6HNswXiKeSa6g4UikvwfeLMlDoYRAdRnylF590mlZ5N6KfEvv2RiiuJvjFvkHUH2R/XwBxk3fl0Lyrdc9QzS0c7ja9IRU8vnp93VrF8I71w4UmRr7/fXKqz438C56mCU+FVn0WhZ7jwjYO1q/r1StwKYL5Hbwty69/OPibg1PUlgOHVA9JV4t+aLg2j7X5DZZ0eQS4amLmg9LGzKhUpH4cV8ak9DYQkrzN1+UOGXGU5EShFmTRTrxsGt2AeuLjeW2Hyma6Xg0zfrPu6szi8mneuySc12Pslxo2KpvghWC6rIifYbs+FZJI
 UNR6MMRc
 XUtXRXcZRcm5EAbcb8elbs/J0kEIkIbQktWU1qyS77BAvDQu7CBBPr56vBM/Rck5gJjC+Y6swYPRY/xl4f1WoymQtPGozJX7f7129yZK+QDLKWraFQnH/RPbtl2yBn+5hiVxn1JH5ecD4Q8K42yj572ZvAiHBdteF6Dy65NDwmsMOvoZnppVIGP5mlX/7oogzLc76Sb3hhBX++tdVYrlgSPsGnSpKV6m3pTO7kjiZX0OJcCmOa6drySsOmWnTpeFoJrf4RhNJVdLXXGRFrAtx9o9M/qxFUEaklsdGpjKQhevzfl2RSREqztz3qZPfdUSWvESXcM+Fz0pzK36tWg1/oBxohILQNR0q5FeYgAZgFGs2UpOOtryUbQ50pHfRIoD0dazBhT3B3M5SyEer0bjThJufg7snFDMsr7E48ZI3CpAzR7vhoh7ToPCu9g2b3YxuffhXfDLL5qi4l2ZXe/zeTUFukXfD/vLR9JAgCryAsmitjc9m1HhBXNxhZTcXTKgJN1Y4dWtyBcBHRflNbC5Im4PkLvVpRYLwxLJeNaMCbTjPXKi7IguqyHg2xRqOQ2m0ez8DCygm5x7m5aFaAgePldJgVMKk2P+JBJ9uhIJm3551WQynO6zriBWzd9MrSgtuHGoFHNB7zhqKm+uCWtJdbWSads7shckzh/4cDkxK7Q1Cm1KxDGz9OOiznRRjgt0lKIIxqcYZd0P/Aq37IhA44zlNLweVxwYHGz87vmHN4x809BRtdTZ9AzPVsm82sfA7KMXOCE90CkHOTcSiXHRKd2n4DteHxKs890ih6+a1fxPpEo+0V1VphqN+4UBCC/vXDuHcpXVwRfVcUQSWajaHA5lAniV/UBD2+GETUcVQJuO4dPE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
vma->vm_lock_seq is never set. Several public VMA locking APIs do not
handle !CONFIG_MMU explicitly:

- vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
  to increment vma->vm_refcnt, which always fails on !CONFIG_MMU because
  vm_refcnt is zero, rather than returning false up front.

- vma_start_read_unlocked() falls back to taking mmap_read_lock(),
  looking up the VMA, and calling vma_start_read_locked() only to always
  return NULL on !CONFIG_MMU.

- lock_next_vma() finds a VMA and calls vma_start_read(), which sees
  vm_refcnt == 0 and returns -EAGAIN, causing lock_next_vma() to loop
  indefinitely on !CONFIG_MMU.

- vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
  wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.

Handle !CONFIG_MMU explicitly across these APIs:

- Return false from vma_start_read_locked_nested() and NULL from
  vma_start_read_unlocked() on !CONFIG_MMU.
- Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
- Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 include/linux/mmap_lock.h | 21 +++++++++++++++------
 mm/mmap_lock.c            |  9 +++++++--
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index e42f391a8ab7..8013e3d6dfa4 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
  * This functionality is used to obtain vma read lock and drop the mmap read lock.
  *
  * VMA can't be detached while we are holding mmap lock, therefore in practice this
- * function can fail only when there are so many readers that vm_refcnt overflows.
- * The failure case is very unlikely and is already annotated as such internally.
+ * function can fail only on !CONFIG_MMU or when there are so many readers that
+ * vm_refcnt overflows. The failure case is very unlikely and is already annotated
+ * as such internally.
  *
- * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
+ * Returns true if the vma is now read-locked, false on !CONFIG_MMU or vm_refcnt
+ * overflow.
  */
 static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
 {
 	int oldcnt;
 
+	if (!IS_ENABLED(CONFIG_MMU))
+		return false;
+
 	mmap_assert_locked(vma->vm_mm);
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT)))
@@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
- * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
- * which case the caller may fall back to using the mmap lock.
+ * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
+ * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
+ * has too many readers, in which case the caller may fall back to using the
+ * mmap lock.
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
@@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_struct *mm)
 	mmap_assert_write_locked(mm);
 	mm_lock_seqcount_end(mm);
 
+	if (!IS_ENABLED(CONFIG_MMU))
+		return;
+
 	/*
 	 * VMA seqcounts are not updated on unlock, so once the mm seqcount has
 	 * wrapped, any VMA still carrying a sequence number from before the
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 785ebd909c18..af0f46fa7af3 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
  * looked up, if a stronger guarantee is required, take an mmap_lock.
  *
  * Return: If a VMA exists which spans @address, return that VMA, read-locked.
- * If no VMA is mapped there or, very unlikely, a reference count overflow
- * occurred, return NULL.
+ * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU), or, very
+ * unlikely, a reference count overflow occurred, return NULL.
  */
 struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 					       unsigned long address)
 {
 	struct vm_area_struct *vma;
 
+	if (!IS_ENABLED(CONFIG_MMU))
+		return NULL;
+
 	/* Fast path: return stable VMA covering 'address': */
 	vma = lock_vma_under_rcu(mm, address);
 	if (vma)
@@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+	if (!IS_ENABLED(CONFIG_MMU))
+		return ERR_PTR(-EOPNOTSUPP);
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


