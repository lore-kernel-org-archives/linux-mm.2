Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C195C606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6O2fsLE
Received: by kanga.kvack.org (Postfix)
	id 9EDC76B05B5; Thu, 17 Dec 2026 10:58:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99F506B05B6; Thu, 17 Dec 2026 10:58:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DB296B05B7; Thu, 17 Dec 2026 10:58:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 683D26B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:58:11 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E65684030F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:10 +0000 (UTC)
X-FDA: 85553931540.23.E55A606
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf03.hostedemail.com (Postfix) with ESMTP id 298D620015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:09 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=K6O2fsLE;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3jwYkawYKCIw8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3jwYkawYKCIw8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523089;
	b=5AVVIvwFXQvU/USnKVJAQuT3BOkpt6BYrNnEg469DyJqgl4FggQraT2bym+sGzl62BG3QC
	qW7LH3qRc4Z9HGCJhj+E6J97zULfpuVnScfkB3BFMs1mM54fli8M+k/SyQd7NosE8xIHg/
	qMIIfYhe02o7qcjFF2Xzdd+mubZUoT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7F8SDuZzuJR67kOaZDfLf/TFsYKxaaghCpfX7QLYnoA=;
	b=I1vz6qhJbs4UoOis71ZaT5a8kNl6sOYDlDk7s+tDwb5Ope3QnRtEBBswvHYkzRKjAlGRFb
	yWGIKYlXOX+BRojzthTfGjCR1b3kT7/hbCfjVciJ8dfwE41xoyGtEty1qFo7BuFB7uPn/9
	zLcTuPUmcT/PIL7dxfj+fnt8TochlcQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=K6O2fsLE;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3jwYkawYKCIw8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3jwYkawYKCIw8A7u3rw44w1u.s421y3AD-220Bqs0.47w@flex--surenb.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1192127b6e.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523088; x=1798127888; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7F8SDuZzuJR67kOaZDfLf/TFsYKxaaghCpfX7QLYnoA=;
        b=K6O2fsLEjvTCw7Ke1qRxKrfEo2NAuNUhWMqRB5MG9pd/6+1NE4JF/sKjG/ugESaxE0
         VQzpG2q5qffkX6SdmCMlvuTSigBQtQSmjglF719a6vACy01VMgi4gRKSAMqKyqakXv+l
         JvIaV+nEh3B2JA5xcAiLlCenV+gzQdqvNb5qHLL3nHDdgWWB/yTUB8lfcLMj6Iwl+CdU
         Wwb7w9GwCFbC8nhIB+LVjZvZbLrze8qQ0CIbuGY9EkAgog9UB5zvCAGTsXNDBy9CmBkb
         bec+Vn5dfjZ2icGditDp7PAcAqtx7tTWzEt+Q46m/WthuLJPwW9+d/0SkkY+91/actIv
         tQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523088; x=1798127888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7F8SDuZzuJR67kOaZDfLf/TFsYKxaaghCpfX7QLYnoA=;
        b=kyE1Hmwl59nwACpqWKwK/LbjTS6ACLzxPZTYPfgGUsGZJhVGkclQRQbnsSqNi1Tqmc
         L1m6WczzyjUxQbpShli1OroAdr5lZPKt8tkzG5GAIul20sfj+YdO2rzyc/NcWxKKXwL8
         onPutat9MLKEG/a1WGNI99vvzrSizPchZ8cpYEV4K+UeYAR+cNF9HJ8z8KoVZxSlP2a/
         pCTrngEzpTW7WDsIY+vBUdSzfgsZpne6rPA0Fda6OzBJVryhkgHljQ+vUrWkmX/3xzLN
         X/3/JLMUxRqtSpMl3hrASwMbD1D4GjGSZmqG5XvCQ4PRO09LO46jCCHbgUllBoZIlDF9
         hHkQ==
X-Forwarded-Encrypted: i=1; AL+hErGo1VxGsHvKy/TCKRROHAZCUPTTAF3eEebeqynphB03bYYuZVmIrEUPu1ymqT7cZUclZ2PLzdJlKA==@kvack.org
X-Gm-Message-State: AB4q+uHE1DopilWh+XiANcKYKf8rw9dB9yac7slH/3e3ZVf/rU0/uMzz
	xJ8natE/OZ5TgHLkdADdRptlKGrUzlIAbtFDzKaSEZ/xHHhv/YLc9E6m9tA/QC2G/LyXueJZFF8
	AHA4bow==
X-Received: from ilhh16.prod.google.com ([2002:a92:d090:0:b0:555:286b:8b92])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:14c4:b0:4f0:1b0b:4dae
 with SMTP id 5614622812f47-58272c9e3a0mr1644450b6e.20.1797523087730; Thu, 17
 Dec 2026 07:58:07 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:52 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-2-surenb@google.com>
Subject: [PATCH v2 1/5] mm/vma: do not drop the RCU read lock in vma_start_read()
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
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: p4hbssgnmwuegog4e4qdjjcosb4jx76a
X-Rspamd-Queue-Id: 298D620015
X-HE-Tag: 1797523088-632752
X-HE-Meta: U2FsdGVkX18+kVcOEob4Z3aTVKlw7hxvSU5Igy4NSTOplUZQQlyrTvk4M3zFsc4mZBnbvPhM5Ef8qDfLHybqu6jJTyqr45InmIy+Wj3rRrVJ8beznHiRDv4paPVPZydxyehBf7zDifdV8OTTjgFZjUovH9Fz3N0XKOcB8SRhTPAiSmQO4Evl2WX0e/3qApXz1thp5hEcXuEK5W4+fZ1rKL5OYevK0u9Dk0wLZojZC2TmXcyjkc9q8tP/qVsn1zox98kAZalGQrA7c6sIXxASn7S/xyjptR/IHK1bDncSGRtOMNcg6WreLN/t5k3UR+Ts/curbTovwLgvnpqRd3r1yaBOV9mtLfClLWP8NjhbuBxjGcOFRmVgI9+Id+5RJFEXFwyn39iQlDqFD+YXFDlfKtMVpMpvVKkVa96YYS1A7EPVwhA7MnFRwOZCPD1Nbbl2QWmXrjKdI1yG6BCEg63hGdNHdqIfsIKTdP70fFTQemnQLuQbX+Yq1MjsR3NVeFyTmIIPGkOGDwikXUMh6+y/zFr2z+LAB9cTxm8IKCSwDe52/RUprsP6ijKXH7HU7eRkqUz4HnE6wwfM6n8kNhc3LtMWn0Uw/kXGciF7Y2ON2t2L9uiDsbYk6wHUI0NbVrRRNWMOZHGoQbY2gHntPfGbyRsxSOq3fBJDgNyGHRfeua5VFrqFAfsuIO8c7Lpm0Vs8p6PoFyI6kx4kUA8VoJMWEoFBeNBHX70zG/vfLNw3JumOVn9hM8IuoGjIVgKmnI1HgUm6bLuIoz8LVBF6ZCYW2ySC+vEZyHm8EmBEvnisvfz5OwxkTTX1Z2yCC2m1MmpGp7RyPSpLZ9xN2fJxHzX/M5bJRqP00HR5ct0nejy9SfGxUqoONtYLDLRR+CJyargOt4N67/mvjULzMbEOo66GZnnToU7omc3r1iRqQb+AEBG7WbFP4Da47mKbevnQiMw5o5L+3uW79gwK8pLFEsS
 Rni74k/r
 cISjjXezB3FB5visMfoV8v0ywpJZup/4gAvcTVwCtV3NB1dU12YQWj8kY/3FtWSSvJ0RUqSkz4bMfOzP+8Q9OKL6G6g1k2HFs5rtaTPqUjTmXskhDRFKE/6c2cJtKiH4nrBvEs8jzguPWj+hITNt4zYG+4NWptQ03n++QTaTfwnpiqMsu0nkudUgGdTailG4w/cczUkeWAnUmlFp6QzyzBdNINBW4dXVOsrrqy5y7ixtoN6345Ow8V4Sifod6+3p4WbYLRaDNd1z2GKrz0lpRNVPYcBN/Ko7U0qrGeqg1AEe+YYABVwkcz800TXndFTmxRYIH5RBHcF3UsvvYouePGRanNiCeiZ18XHwM9JQ/TNAMBUi2FNOF8DMrJaKkBFx+5TTe6U27QUAFSVyCyvMze1IIBagQiwKjdzcwgtGRNh+ucZfV4aLihPw0Kr49PwRjQyrdKFiJedzwOLLUwmK97KVyPajXxAiVhWiku5UIdBDQ/2l5TeVRGSSn6G1FEqRXbKIX7cwHzMrm8AuA2MGUm9xT1WDaYGak07vjjqRvso0LB7bYoC2q3fffQ9faeTpreTBoFM8PuEqGNwsnnyQSpcobbZOezrUX/sabNsifCU8leZuvV2HTAtu+fSEALcHpHRdnblTF3f/Gau2um6G/H6v78q+OyFactcR/17QakF9aMXWtMMGiHwGIWRcHhe/gHQFI1I9Q4/RoMEqulSHEGB7KIJjGhqOwanLSFVtfwSxEX1c0SnO4aoyBfUVObZTR3nM0xPiTq7Pjfv0B7LFEN9Bge4c8/JMZUYrsh63budkcTypSnMNfExsSUzSY8Y/Rr7Lkk2KF5EV/9EG3gcgNeRu48v9r9ckpiO+PIcfmYqQKZFowx7AVSVsktNMjIWQ9vF5BWVj7VcX1928=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vma_start_read() must be called with the RCU read lock held, but it
releases that lock if it fails to lock the VMA. Callers therefore
have to track whether they are still inside an RCU read-side critical
section depending on the return value, and the two callers compensate
in different ways: lock_vma_under_rcu() drops the RCU lock only on
success, while lock_next_vma() has to re-acquire it before retrying a
detached VMA.

The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
vma_start_read() to drop RCU lock on failure") because mmdrop() had to be
called outside of the RCU read-side critical section. In the current
code, the mm is dropped via mmdrop_async(), so this is no longer needed.

Make vma_start_read() always keep the RCU read lock locked. This makes
the locking simpler. Simplify its users.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mmap_lock.c | 49 ++++++++++++++++++-------------------------------
 1 file changed, 18 insertions(+), 31 deletions(-)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index cadd85b304ea..e2651ebfd689 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -220,8 +220,7 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
  * detached.
  *
- * IMPORTANT: RCU lock must be held upon entering the function, but upon error
- *            IT IS RELEASED. The caller must handle this correctly.
+ * The RCU read lock must be held by the caller.
  */
 static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 					     struct vm_area_struct *vma)
@@ -241,10 +240,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
-	if (vma_seqcount_is_write_locked(vma_seq, mm_seq)) {
-		vma = NULL;
-		goto err;
-	}
+	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
+		return NULL;
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -257,8 +254,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
 		/* return EAGAIN if vma got detached from under us */
-		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
-		goto err;
+		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -288,14 +284,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		vma = NULL;
-		goto err;
+		return NULL;
 	}
 
-	return vma;
-err:
-	rcu_read_unlock();
-
 	return vma;
 err_unstable:
 	/*
@@ -309,7 +300,6 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
-	rcu_read_unlock();
 
 	return NULL;
 }
@@ -328,14 +318,13 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
 retry:
+	/* RCU is only required for the lookup and the lock attempt. */
 	rcu_read_lock();
 	vma = mas_walk(&mas);
-	if (!vma) {
-		rcu_read_unlock();
-		goto inval;
-	}
+	if (vma)
+		vma = vma_start_read(mm, vma);
+	rcu_read_unlock();
 
-	vma = vma_start_read(mm, vma);
 	if (IS_ERR_OR_NULL(vma)) {
 		/* Check if the VMA got isolated after we found it */
 		if (PTR_ERR(vma) == -EAGAIN) {
@@ -345,18 +334,18 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 			goto retry;
 		}
 
-		/* Failed to lock the VMA */
+		/* No VMA at this address, or we failed to lock it */
 		goto inval;
 	}
+
 	/*
 	 * At this point, we have a stable reference to a VMA: The VMA is
 	 * locked and we know it hasn't already been isolated.
 	 * From here on, we can access the VMA without worrying about which
 	 * fields are accessible for RCU readers.
+	 *
+	 * Check if the vma we locked is the right one.
 	 */
-	rcu_read_unlock();
-
-	/* Check if the vma we locked is the right one. */
 	if (unlikely(address < vma->vm_start || address >= vma->vm_end)) {
 		vma_end_read(vma);
 		goto inval;
@@ -473,7 +462,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
 			return NULL;
 
-		rcu_read_unlock();
 		goto fallback;
 	}
 
@@ -486,7 +474,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		 */
 		if (PTR_ERR(vma) == -EAGAIN) {
 			/* reset to search from the last address */
-			rcu_read_lock();
 			vma_iter_set(vmi, from_addr);
 			goto retry;
 		}
@@ -496,7 +483,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 
 	/* Verify the vma is not behind the last search position. */
 	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback_unlock;
+		goto fallback;
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -506,14 +493,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 */
 	if (from_addr < vma->vm_start &&
 	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback_unlock;
+		goto fallback;
 
 	return vma;
 
-fallback_unlock:
-	rcu_read_unlock();
-	vma_end_read(vma);
 fallback:
+	rcu_read_unlock();
+	if (!IS_ERR_OR_NULL(vma))
+		vma_end_read(vma);
 	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


