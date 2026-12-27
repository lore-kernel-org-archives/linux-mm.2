Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37851606A321
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QogIMplm
Received: by kanga.kvack.org (Postfix)
	id 208A66B05B4; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B8B26B05B5; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A7956B05B6; Sat, 26 Dec 2026 20:45:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 969B56B05B4
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EFE041A041A
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:42 +0000 (UTC)
X-FDA: 85588071324.29.1935291
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf19.hostedemail.com (Postfix) with ESMTP id 40E731A0008
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:41 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QogIMplm;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3w20wawYKCMAy0xkthmuumrk.iusrot03-ssq1giq.uxm@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3w20wawYKCMAy0xkthmuumrk.iusrot03-ssq1giq.uxm@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335941;
	b=Zc/Q7BBzxnofX7lI7tQDgilcAkYI+JCXHdGbArBm6aHGayueUt7O+Bd6tTtVvJHFycUdTg
	S8mlCNb5wAirGmfVMJuhZZBYBuuPkIui0Pl6dfLfGzTp9p61jvRXhCSEHZDRNhVpLNWxMc
	2BvCV/MmwiukdD/vJ0QxfjShhYbIsS4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IMl0DurFilZPRoj3TcFeBciSEd7Db2OIwZkoaHg76Wg=;
	b=HKTpuD3UORUr1JH8r8JpWObjKIdchBHdGTf35aZqt7JucLbi+rvTGae3PAdV/HMBmRWvDc
	L0VdAjm5fk47w4gF3bM1tqzoqoRKXKqt14TviKVxHFoFro87/5FbbaQWW3dK8MT2Du0P4V
	v1gIlZ/jIooT4vtj2V6s37evrwvqIUg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QogIMplm;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3w20wawYKCMAy0xkthmuumrk.iusrot03-ssq1giq.uxm@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3w20wawYKCMAy0xkthmuumrk.iusrot03-ssq1giq.uxm@flex--surenb.bounces.google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d06971444so4100935eec.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335940; x=1798940740; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMl0DurFilZPRoj3TcFeBciSEd7Db2OIwZkoaHg76Wg=;
        b=QogIMplmnQk2uok7r1yGFFp2ocYzXyO60Xy3gWkuTqJb5VCdUT1qp0PxvkuXbyIHlS
         16ZYKitBd2aNZldr0K8OisJ6PFL4dg4m+mZ9xqJzGAMDbN+9q88S7aJM1moLAR3PDwdd
         fEY7a3EbrkPcXIjTP9S0hDwcqdHqnZhl3MDC7BsWU0euvU2HtsyJ+rQMazL2X0Rn9FIV
         SGsLUPDVjq203KcrofHHIApd+Wvq/AHpRlxeyXe9oRoBdkQkv1FBD2/qDdODF6Jm1571
         GGqIbg/h12jlYRYoC1XLqLHa4wtsKROYponCyDrj67Y0/oH1VXsmCVFKkQCOecRT+nNg
         IsrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335940; x=1798940740;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMl0DurFilZPRoj3TcFeBciSEd7Db2OIwZkoaHg76Wg=;
        b=v+ZNvOvxd8E83gdkU4e2vRsW5LdEGqsKZYhMkKK7o8slobDCMSDPM5zXcfH2tfrfD7
         7vFjvDXQnbViCh16Dxk/Zbo9vzkhrximAP4hwyNmcSDH1qLmdi0lSKayJ6NreWxwNVS+
         E0DEukoRvDeaoS4xaXLqS0VtouZedlZT0HB5oK3CiYj0vMXqM8O1puBctgWgqJMwylCX
         RLfy0lh8PqWxPdOMEX0XqHCaF8JIlFAc07uOm/XX3tw7gcbb27LK7A5+YobMM+DuEvTE
         sJNzZjdQksmMBdzKG3nHkhAW+PXtqAlVCzx/ZNSu8ZWtSu+0MPFHswNoA1qwg7YlUw9o
         1TLQ==
X-Forwarded-Encrypted: i=1; AL+hErH48PMomHoZvKZo0Cf0Ql5g6NEk38p6d0HDljTQM3hQwv3rOjJ6SWJeZHcB2Vq11jov68rDpEjAjA==@kvack.org
X-Gm-Message-State: AB4q+uHYBxFehxuBPV45P9+zJpDSveCbaZAVIz0KFk4Y26PbaNjgvgmL
	eAcDY7Gx2RZpCmLvCP2A/dgw0wOrf6ovL1tVZUjV23Q+NXcc0v5kOzkuOUBh1y3HSeHdMdF0jyg
	AfSnoGA==
X-Received: from dyba9.prod.google.com ([2002:a05:693c:63c9:b0:38a:c007:d9ed])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5808:b0:38d:356c:ca6
 with SMTP id 5a478bee46e88-38d356c1dfcmr6933921eec.32.1798335939370; Sat, 26
 Dec 2026 17:45:39 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:28 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-2-surenb@google.com>
Subject: [PATCH v3 1/6] mm/vma: do not drop the RCU read lock in vma_start_read()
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 69bhd1xnbgakojfuwe63fienuif7fnuc
X-Rspamd-Queue-Id: 40E731A0008
X-HE-Tag: 1798335941-648228
X-HE-Meta: U2FsdGVkX1+4r2O7VMttNRfdM1bcz5w4jnql+ayYPTjdV5zKXMgNUari9PaALm9Zdv8S3s1Ng/UgAN2h5N6HXxOn9hL10Q+Z1Fx23OZ1BOC9/U+fzPORdLbMsmAmBY/c8wuA+yJuymqZIYwyhfCf07ZGpp/IYkBdau7mMjNo8ig65eVRamk10hlSaS90CWfRBJNBNjPDrgNmgDa/IZZsoGa88JkR8FDXSH4T13S2GZlPgzn1ziKId66Ai28+ens3W7R7qEMhTah5Yxv4Qcz+OG8LHa7ZHz5LUtqLV5Z8mdeXC3UO8Or++vDXhpkN9LBWTOj9BeWnVFnir5pf647N/u5lckncV5By/cfbFY1bpj9i8QK6s/gOf2vjsJFPJHNkhv9RtJcawAq1IO7UVHJ1NCqda45xggRoZoO08a9Hn47FWApOuHf8SQ46ROFIzJYpFU/cmOSUrcIMk8ZoW8YY3xuA5fnUcElG7tAXaawVzyJ2J0EskYMmqMiqON21tFkDCtrWcxIO749kmD9m/xhoPLXlJwlKfLYg1TBW/QhIu47DqlhkFcKPTeBp5P6RnVakLlvNsNolYTUMVUWbEKQGD2WZsmYtCCGIcRJipKvqlgibvRfE+VrJjG+eoyobZiM3TDS5YRf4npiFNcHSL5Rw+QKJcRZQEY8oKwFmv8o9ppuVoW5d6wXDhyU1MHF7FdcNP5nA26ncIC4icvTWq49uTAJyO9ciBLPAr4HjwlYtqJfFFirKBcIiPh5SumaQv0X8VemUNmTLqnLUBcqmznkjgyKUDiCMznnvMEPAHLA57QrZrT0Q0OxctJEqUHn2ki4OxpOn5aDp4dRFeRhB8rgosyghpiMraO9OR8Stx3+8+zl0giMSb98vSIIbZWMQ3d1fayiRnsVng+uLLbzVeOjbw4eviKDU39QnKfZ7LjTFZaJ63t3br1mWaTrsuC2Ja54YS3gdH50zvDls89OIQ+F
 sJVAbEXv
 ylOAa+1XTzeK1ByProCtmZsdHqRQm9uUKrjzD5LQm+ntkY2kU1bPeSAjfxSeORuKFJ3kwOivMPgnSObmHc3jgVmbWjiaIMowtj8PwZywitZGRwkxbHYNmru5hN3kEJp++gB4ZMT2zaE3CK2EUPpiDKQ4ySbbVF8atCz53/znU0XrOkcbS0lSgOLsTI0PxDFS9ejPJgVg1XwpTFrXpzBJeiXHgIDsjKafHqYcfZkEM2vv/eSnl0HmDclGjwAuGrHYKVi4MFzkfVGm1Sw+tr1SNM8ik8u4ai2pGca6BdhFIyrEMBHlXSgSZ9AhGRkB7cEjJxweBFp2vH/G5PBcdSk9njCbU1J8d4+roAYNXegpQ7UREQmMVaJ5YSDi+6+bi4X2rZ9gBw8UJBCawuLTKK4ryPS1RQlu4acrhlUeGg6lWNVqF2VMZEpD/pybVAjpiImzm5Z/fYEr/lU6WRkKKsVO5eOuGJtZFwh5suMhdBEXMzo9LBwFNB01syTuFqWWUF9ArcpEzEQv3Of5dTgH+KfL2BwqvRRcH2J7dXoRhrENo4hsV8qEfrfJzt2pEaGSHV1ME8uTIVbRhI3FFdpN+ntCeae21cCARQghe+NRQX4FnixAp4eQTaREAN6PARZF0alqTKTlp0DCdGAdcWquXFutksb2ZRkQLSQ/gXAtpVG5V+cgCk99pf0qzsG9moH0X07gymbtEsRZRfykl4c3bVvfiGKP0Fmx7+p+n8xJ59KKVvBN7ijWPkVMx1xj1Uetry1iGothaq+GBz1XQXDoFN2f4hScdq9N3uQzsBoxbwymv9YpcH3pHXYFMrJVup81ppOaxyUXmMrM4Ma7z6mzcDKtwBN/8JO7nbz/j7DLZLmUq2ly4uWQGmfvJ/XIiH/ZyO8siUbju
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
2.98.0.rc2.307.g244b56dba8-goog


