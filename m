Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88263606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Snffjs30
Received: by kanga.kvack.org (Postfix)
	id 479C66B05B6; Sat, 26 Dec 2026 20:45:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 402D66B05B8; Sat, 26 Dec 2026 20:45:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CA566B05B9; Sat, 26 Dec 2026 20:45:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8AE8D6B05B6
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:47 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D95D1A03D0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:46 +0000 (UTC)
X-FDA: 85588071492.19.5E17338
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf24.hostedemail.com (Postfix) with ESMTP id 26D5D18000F
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Snffjs30;
	spf=pass (imf24.hostedemail.com: domain of 3x20wawYKCMQ241oxlqyyqvo.mywvsx47-wwu5kmu.y1q@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3x20wawYKCMQ241oxlqyyqvo.mywvsx47-wwu5kmu.y1q@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335945;
	b=ChzBcTo19YTJUTGT9Ic/07Beuk8YuVQqBbaC/05px+KVIYv91/7xcioRu722J/RnqMUDcp
	78+nW7p/M9B6CPnAFpFCR+zK/t6ShZBwZFlkWWF+l66iPXHblvkZ1bhgMiiyiPt6MvEFN3
	Xz0DymZhkFazt8AUgdmxKoGxHdmoFDA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=74fp/9gwu5QyrZf4Um7yAaek13zXRsFJ0BnPwocFKeQ=;
	b=Ox0+Lec+ARNzW9OPDiTfXc5COKUCFlXYCWUFz4EkTIBkil6t227WnN5iIHTtaTq/q/ah0f
	KTQSWQ+B3Hd24wL+kAZyjkkwF0GKGeKxGEAZDgCXsH2tDQ/bWaoEkFFN+laix6qcAHqqcx
	GwFGjhvAC8xqPXtkfXzF6lM4d1lB+ks=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Snffjs30;
	spf=pass (imf24.hostedemail.com: domain of 3x20wawYKCMQ241oxlqyyqvo.mywvsx47-wwu5kmu.y1q@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3x20wawYKCMQ241oxlqyyqvo.mywvsx47-wwu5kmu.y1q@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa7b42477so7725544eec.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335944; x=1798940744; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74fp/9gwu5QyrZf4Um7yAaek13zXRsFJ0BnPwocFKeQ=;
        b=Snffjs30mOiTFaj2GUbFgSj8GdE9l41qwVKl3XKAGyGg+QEsNRx1WJxOM8Amg5ojHi
         SbBv+yENpIAaVcZ1ZMyNZpmpH6dEQ8jzpRaXEMVCnpw6twwi3bxB+mkxIfQ0koeuWkHH
         OiR0kx26D905h6NMg0um85jMhYQDxzk/i/cJ59I4RSdkZCtScMHdsFfYiOadCrvpFoUk
         sGlj5nTwf0NRsGFHnnhjNseI97bB+Sd8YrXVinbNHV6w4y/wbhmBGQjg8vh++m79oeBS
         TyASGX++VIv++rE1/8kQaYqQc4pJU6Oi5PZcBUYB+e0ElCgGq+vfNIhjUnsKKmE0TGYq
         Ubvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335944; x=1798940744;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74fp/9gwu5QyrZf4Um7yAaek13zXRsFJ0BnPwocFKeQ=;
        b=IzRLNmws/A2zPSn24+wCUmta//yMAJBOXEZRZLAbhU0WHpQTvORePCbkCp0CEt9npW
         bDRiWIj2Df0WnvbQfXacvJEVKT4IlH8rGoo5zdGcz1TspSXhX4RaVBTmV00pQ8aqh9GA
         dlo7TawydpJ4U1OaSh52yWASI8bov1G0wPJi11nNRVsEZi/91V5Ke6OuCHVniaQ3sX4P
         kH0ZcrJaTg9oZSisXsMxcGUX08pw6CdhZ77rvfDx7NUEjsDDNsfb+rMOwjM7OynhXQRa
         xZ2hcVOxxmWKKBgR0wWCVmuaV+x2eclkK/xvy8qvq33tZz3YINhULicfKljrwjyyBQe1
         wJbg==
X-Forwarded-Encrypted: i=1; AL+hErHhiMJqeC90WgHrPotQ18irASH+TcQwC2IbOSTArnVNMfN4sNwB6ZVcqZgVOA0G9+MbTI0f7JrqWA==@kvack.org
X-Gm-Message-State: AB4q+uEqvFIGFGJVAd0cg9XfC1DZlkZwjkh7k1YyUMsC7q6meH6H+Uo3
	nXv/+EwRJT7MdTU8ryt5l6Co94eHeri6eQbPjHkpeVk69Tp0deCMgupVN8IRJINzNAPmAz55gtW
	usX2knQ==
X-Received: from dycoz11.prod.google.com ([2002:a05:7301:fc8b:b0:38a:a431:3f41])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:80d0:b0:38d:9b2:6eb4
 with SMTP id 5a478bee46e88-38d09b2715fmr18569306eec.1.1798335943474; Sat, 26
 Dec 2026 17:45:43 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:30 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-4-surenb@google.com>
Subject: [PATCH v3 3/6] mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 26D5D18000F
X-Rspam-User:
X-Stat-Signature: 8ot7c6y1pwz46gumq4x4rzyiihe8b8bq
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798335945-340428
X-HE-Meta: U2FsdGVkX1+0DOk7IGSEVCVQtw8J0tp9k/IU8hYu9ccQhP6soyUr3Y9dzD2+WM7YxzSPSMG4c2dN9k34UDQvkIJsd/1f9i61AASBler+77do+rQXQrJOGfNAqEfjuNYCdH4Lq0hAc7KORy2u7QRIaFhUmC9xbmD+e9i6HQouNl+GOdlUquPkJdN5YR1dxRYqzVk9T7K3aG/8W8KNFPUmWOhxkPztqKx8awnuN9VvG292pk6yjHvanBdgYtZxASadWhfF5Lez2a+50dtqIeO/tuowrszncIzHSIf0LXasII8gP9/umMnaqTfIP7bICCz+rDfbiG8BFfvaww2pYvlrnL64H6wu4pjmakKy4NVcqJzYDeLCuGgOoBd4BESFpdszN/AbysG6UNc4QO6mvwRtB5t9E8rCg9zgci7fGzwLoUZpX1YWbgFNDOnv8Y7xt/yt9ubUPvz2wjVJJa84Lc16agLNZeRvU6MnChJksaIj+I7cEi2jI6h+PdsaBTTMDHCGdu7G/e8vRfEv4ZSVZaW1oci2JaJ1TJ5EviwtEmUHkE+LWxAcHg5RS7zfDjQyraHv52aaqtuZd9OoM9I3+lO1OEOdI+yL+H1yTkS+1QnINifS4qyRjpA5frqEjm/JtCGFI6cA7YaMYeVd37MjCIDSK/3ldMtsjBq9oHFW9/ttVEgv4PeykKlZz3jLOCnib9AKHnE8ycOGlNCTg33dRJYK9Xdeydh2DVbvcdIsYUYD8S/jSDalSYJ24xDZYzM/NqgePK/iThq42bMG34jh4hQpyR8Jk4caCZm/r9k8I8TyKSJdodhQbaOWU5vhkt7Y2X9NHpBOySQUgYbZ1ty3Jfq/qo2hV6r+JSCS0cKFYvFgPqFxxuDV60pQv5ZK61ZWHA+Vfl8Y5PsPhVPmobr+eWm39NNPko/0KdhYLqKWCD4N9P6fI51ZbYbQ+v+io0WNsCEHOaWlzbS1c/QQNbJp1vA
 1ScSd8g9
 kcLXqDDs8XcvTp7zvXFPoiwVAnIlYzY9urQ0BbIa3O0ee/DqiD2F6uMDULY7olh/6ZAzgqeKJYtZw1YFtHUWor0AjEKNUfqD2o5odW9u2c4XNonrWqikyIZSCDJP9q1Vhzk9iALkiABtmvzblLG4Hpjp7hOIbDrv20QOnyRAOz4dxRqcdXCeUe92apFQhgCuDbMi2zAiCxqg7JEId7YL3G8sHjOncNK5bWn1QV0cko58cOvCDjW0Q/p1czZrYzU/T2YRzQ6/ddzNtczWD/wATni2tLNh5uV84i8GaXZP16DPxYOs6cPupj/mCzjbpwgwGyOOlugKU5l0Loovjf+085kHboHboulrUNfVI+jqGkWQ4+CAzamymGVBvQ/EHq7brzXMH5962IgwscfHjqwSkRb4Xi/kUnoyHlO5XoMvZtWYWjG9TEXvFpAV758XE4ZsnOrqu4PK16EmRxOd0PoWEW26VskbtpR8ETn5omRT+7A3/g+ipKHHgBfHJN6gn+Zdb0ZWyUWVX9ompxq9r1XOW7GfDJfu9/+Tfooa7K4iPM8IShU0r2hPjNAPsdejoM2RvcYKwKjpNqXdSEjqAUVlc8YB3FQO6UoIwJa+M0dD07AqX1eKdT2P5q6LT5pNqzixLgNDfpgDYyG8DDGE+5HQKmLx3m6zxm8lcN2G0FK1gcBYvM/JDvADXOQ3lBt8BH5C5UJJxC59wc+2U8DAPyiePTm5nq5VHaKY+c4d44BfykrvkcBgzKG7imP8lcKHPM5vRbfskD45cxIVBnuFXD7iZ1ATmvtKtbhs8+oF/A8qUKInQLPogtWb+IQBx7RtcMn7qMAYDmf62BSmL8LDmBJlF/3/bj6f99FkXs255e14uvHyrblpnvnxfYAn1pg==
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
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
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
2.98.0.rc2.307.g244b56dba8-goog


