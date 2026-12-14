Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FE1D606A68C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DcugT0cW
Received: by kanga.kvack.org (Postfix)
	id 5D5196B05B9; Sun, 13 Dec 2026 21:21:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ADE86B05BA; Sun, 13 Dec 2026 21:21:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C36F6B05BB; Sun, 13 Dec 2026 21:21:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 22ED76B05B9
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:21:35 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 99D2480228
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:34 +0000 (UTC)
X-FDA: 85540987308.18.1A55DAF
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf14.hostedemail.com (Postfix) with ESMTP id CC8F2100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:32 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=DcugT0cW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3qlIfawYKCC0bdaNWKPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3qlIfawYKCC0bdaNWKPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214892;
	b=gZ7E1cpdTPC6bC5yaQ1jdmHcphBwtePnsbkoTOwFsY9fZuibkP22ZLzBPMJVLKJEMhwuvI
	ERYGqapICEKwROJMjnGNIU3UNdVhdvpvKKkWNeqL3tVp+uQcOEO/TbmUvvXCjbS6LTcNd8
	7NsXluddElivJ8p5PXhva6u6YXa/UJY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
	b=hgCdHFgOGS6wfJdo6n3xOjeoGCGucFyF0z9MlS05m0FSmoyHkpYtUvUOh4Pt0J0Bebf6Xp
	2tE1ibBWtjFb9jJFVDfVTBrhNB8XjfSNBGmIFVzN6rm46Uc7ytJfrFYxzStdHdkrJJwJOJ
	MiNHDDDrCHDs2aakWz7oRxwtg4Z7ssc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=DcugT0cW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3qlIfawYKCC0bdaNWKPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3qlIfawYKCC0bdaNWKPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--surenb.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso4050276eec.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214891; x=1797819691; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
        b=DcugT0cWb5CkZdsrWgzEEhn7rk6znR13scnI2UJ1U1p08Y+kaomJXj74Ad5dniNfDk
         QMnTMGamkWHLKdr8s2i4ZQfKWrIaiunSdmiZykmx9gswca0auYr1Yqxti9A2KQ4Dm5tX
         PdNUuAMzDe6JFSUXwQFGpafEiih+XKXCYS3PAIbWw7lpVlmyxhe6NlseGajsWgDDMtH+
         EADfawZ9PgoEUkobnXt6iHcU0ryF0h+9CP+qDlpX3EarXrVCj0r46Y83YSHdLLWLsDL+
         2fK4S0PI3xW5wEB7G4gxHqi64qXDIWy7/NlPzq0yFFKIY+43o7bOONIQbm2ALJgr9qbL
         9pQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214891; x=1797819691;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
        b=lvWK3np2RJB9c+WNZUdIahjDgmfITcyGr3BzFaDnwlFrFPw64+21c57n7u4OYpjQ/k
         DYCOZmky6BYRIYC4/k4Tr65fk9E9g5gaUr3ibvHEvn7KtUTRBdUCVdv8sNUZuDfgtX+V
         aFzjbk7+nXFC/j4V8iiIu1fbeLVr62nsaN+UmoqjWd6FaFI5J9ukXV0gqIofH4ZxtDMR
         K8dj9/oYUXNns1x8aUkKhR8Wd5Ue7TCkPGXQZkQBKWIowFO0Vis+m5E8vE9A1wwZ1udt
         VAKgxb57q9URre488CZfrbLUXdH2Jyt+T/mSf2sz1s9KHXkypnACmoTDvGRsycwjt8z+
         4JeQ==
X-Forwarded-Encrypted: i=1; AL+hErHa2BPd6i+L7KbECTLrz+izabKUQ/kCefbn+H6R6l32xBgPCenBnpo8SKaK/ZaNNOhgLfZ9GNWrJw==@kvack.org
X-Gm-Message-State: AB4q+uEH6pNd9OUXFy/gmX6TeozbWdQMwZPEocgMVaFRZW5NwE1vRK+R
	feb9J9SWa6Fh8gseIm1n2cFKeqRJ7tlWCW9tkWWsJIygSY+hTk65tGRZ9OLOJORwhjpF7f9cM9C
	pF6ZDOQ==
X-Received: from dyu28.prod.google.com ([2002:a05:693c:811c:b0:387:55a8:cf49])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2150:b0:389:9758:295f
 with SMTP id 5a478bee46e88-389f6414da9mr7306038eec.29.1797214890983; Sun, 13
 Dec 2026 18:21:30 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:22 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-2-surenb@google.com>
Subject: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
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
X-Stat-Signature: fumhoe6w81mpmnkpb6tdi5jyjcdzo3i1
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CC8F2100012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797214892-315333
X-HE-Meta: U2FsdGVkX19MFXEi8plktn0M4qxzDfyGTUm+YxhZDX6UrRHuEtBd45SYIQLs42NYH/nPuE7g9isW7ZgjMSUnW8EIbgHWwXfI0KImlImDXWET9OZCch/AgjFZ0inzBBn3Eivw1sd22jpaTKj7fUQy8wItn9G8H+mkJmYGmyCif02NLKeRhkfFPvGbyyaTLRkcl2txSaUxgZPJIeiYFNpaTRMyOcINGNWxmArdn5zalpwE6DghO8hLh89Cnmgmv6IsnxtJWkKl6I552OAJEtswgO7ISWiECgwNv0VlgYulcPjw85Io1uD5dSqAy640KWpHVqXWuqAxrOFP9xMxJ+AXar9frM/CKjrzD7BnR51ed1I4AymOMJQUBil8cYBTmtazcWP5lJPbm9oTPYxp7x6+dYstRPamyIz7RauVQWvOVRTt3in6Tc39nzA+Cr9rYRn5hRvP7BgxfVfdj5hD4+W13ZTrKmAcRnCG7JtFUD6c28NO+YO7pwqd4UGh+ktoiTgOQUiEXwY2lA5w/3/qJsd+Ydts9azGmNRXdp2j4FJ/4eow7peV2pjCb4pqqRT3wJBs2nPNnf2L45TN4w0GhFbs56V/3NcWkG7D1DD6avrPLkPux0p0dGU3m4/6r4lq8Rh1FxuIrFCAXgwyHpOQDz2pyemi0R1i2/wq9yqqOTiyScIb62CXlOOD37DSa2ybqVDpyjMpqbxjQ83qZuDoOGh33Y49Lqmu0VklgGKW1K9h7DuZrv6JBt2xkPiTvmitsOllNKKVzBLgjc45nPOc7WIdqNqYpET207dzOImyK2Aoemk+eqm6k4OmJc5+mOkspKdN8uoc2WCeaAQoiF/2D5RyCG/RLNBvD/KOQ//aGTYEfc7kESD9+nyaRBNRkPBHlHZU3tx2lQenb4ZRMj1OT6QIQs1QIquxOhH302vMreLdiyMgQNL1FjPhZ+jZmUt+laQNHyhHeJ/58VbhQMd19dq
 lAie0eWE
 o5WtpcIhuTAPL39fyAxIFSn0Iwfl2oRB9N2Zd4XC+PHkok38XguaPmexfp9+VSiDWkpnFyjbS3bfPbUofh4w8ozYNFfkVeGfbIneHLPxgfdEDeKOnyPx5fOu4lxUKUHQtsSlHGeWu8rgnQNUofWum6g7pCCIY6qwFadTApGPWwyPUJs2DCoITI8qskOvhENpUOGh/DKh7Ljpgl9pXMWiynvvwfDhcGXwYmiFEvd2VcqfGuGEZ4o4HhUkvKnC33Uz7ItT3xdIzv41flQD7vEu6E+TTNWnfx7RCaQlmEIisfqMBektGVPfLM30925mRurcldqAkuw/PLpBJpzm/0wrms9WOvWF/BE+y0NtknTfT7p5m7xCYVduWsvmaE5N3cYNToT0hHFJMGmgRK1hNmD9V1hSFKniGIIjHe8yVjAbF7EnFJdhwPHYwTt5q66/0opGJZOyvcEYp3CBIuK3NXHBVjAzgisVtaodsTuyKq2S3C7TgB8XGKRRMs2qWv/GwKi66Qff3spSPpW6zWvnB0JBjZdFBWR05iG0db6IZ10N+itEdqlyW+k7suPGrnYqCqyQ8fHFqd881IRHlYllxQZP65fLc9h/bCdl8aqzybHALmdlsQumFRgYy8+Oy+D9tLGNNQTVbvIwbYzMKuPsYyk1fuLtjHBMgyQRfLXA00XsS10gxVu7l01Vh3TtX7b2tPZDH4ty+glanf8cbhkcDckE/DMtfZ8IyYNZifTzkB71/K4CGxuKNL1wUmpm5H74jO80Ic75fpO/bjf0Xz1biLntTOJ7pI35o6/LOQNDVElUzlElCHy0oSMLCzDrq4Us1YD4U3MRLKxbyy6knKpjyJwpZePtTtQ==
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
2.56.1.987.g2ec0ab4260-goog


