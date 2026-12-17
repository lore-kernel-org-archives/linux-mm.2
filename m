Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E295B606A333
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N8ZoJ9U1
Received: by kanga.kvack.org (Postfix)
	id 225946B05BB; Thu, 17 Dec 2026 10:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D7526B05BC; Thu, 17 Dec 2026 10:58:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 029296B05BD; Thu, 17 Dec 2026 10:58:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8A5936B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:58:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F3A72C0377
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:27 +0000 (UTC)
X-FDA: 85553932254.12.EC83A2B
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2866720012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:25 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=N8ZoJ9U1;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 3oAYkawYKCJ0PROBK8DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--surenb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3oAYkawYKCJ0PROBK8DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523106;
	b=cw/sCmH8EMJBqiAoIL5XEzdscRE9TWRgnviyYbv4ZC+358kvDmgC70/V5Ao0QDeA0caADX
	eQFI/JjIh7jbiz6WmAa/TwSI+aYmCPXbelvxSueNhyhba9pVOgv4Ifk4LybtJs3WPvahoZ
	D7Fnck/f1VfD8taPWuPnSCyT2o/kRP0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
	b=3Qd6RFiWUDdQQWnpCNTT89rbVS5J5nPOuz3eFuDs6l4S865UJ1WD3b5fACGS56mWu2KAAN
	ZNB8R2vTQQ2bXy1GzCGBm4AR9GPExmFqbcxrjtyJqUw74G99N4n5H9j+jp9SY82Edr1fZB
	o133VSNiA118i63TXPIYsUZ/iv7CF3Y=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=N8ZoJ9U1;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 3oAYkawYKCJ0PROBK8DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--surenb.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3oAYkawYKCJ0PROBK8DLLDIB.9LJIFKRU-JJHS79H.LOD@flex--surenb.bounces.google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so723793c88.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523105; x=1798127905; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
        b=N8ZoJ9U1p5fWjT9XFO2ByWsGGBLBDBsWl8ldTUom5XQ6X4bB1rmb9yHDDsQe8aH0Jh
         sjGp7lymhOEkzSSDN210LT5Ef6C48TZNxDaygZhlVTuOl7Rb35fp3K3sy5DtlbJiUauj
         +KiqwEGfcIFkxmvWttEZBCgv/Ms0+8I9YPJ0JZBoh2U31KnAhTxibp5tHqfkoVATqNFp
         oDRQmatfMbPqU2K2tOCw4lXFWjqd48L981hdP6tk3yfXHNuj0T8fFyLOPzyyAJbvTcqv
         lQJ/++SJ/3b3rBOxUi3x9eokxCeLSH1PMKgPJH1YVnMCCQkxM+FKOfJPrLwf/XKhSASg
         6/4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523105; x=1798127905;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
        b=cbYrVCPfhVwQ4wVYB9NyUI0RmKIYQT0kJdF5cYHl1RYaJxR4PojucBtWhgeFavbgzI
         +DBdb4G2n03g5lSLBLOVx3JsqphgIM22vwHeDXw6lVRJt5VeS35laVk3bCo7jn/bVnOh
         CyKo8wIjku5vu97YyWx1qP5uSHe7JR98GI/zqSyduWfnCp1K6BZsNgF63QNU5VIhqqUq
         KIOoft5an+jeY3B+QIYXkg9+oVUD7KW5uOC0D54Uqw/2HF7PpUko0F+szDcGkN6lJ2tw
         w8ZwtE7QWLsxsMz5qIEwKCzxikjWLg3ntHFqqcQ0ma8DXfkawaXqmmZgPKu1VpQeSjTW
         hqsA==
X-Forwarded-Encrypted: i=1; AL+hErEzul3hQ3D5WFVFVeLXDaP2fZfRqR6yQL36IO+sVSEzoHh8FI5bT8DgfMHi4+DVHUVOfj8Hs6couQ==@kvack.org
X-Gm-Message-State: AB4q+uGePIIo1GXdh8YhgF3xcoanJ/Vrk+m7fzjakJ70lLi3zGNkBGn9
	SwNLs09ioYLQdQJJ4WIod+zwkex3JP1vWSJv6ipkGdhVoEe26CB8SIBq+7aNU8MjAzTfEhIGu0h
	762Ov/w==
X-Received: from dlbrx10.prod.google.com ([2002:a05:7022:170a:b0:1b6:23cb:ef51])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8145:20b0:1b5:1c22:6fea
 with SMTP id a92af1059eb24-1bbffe32485mr2156177c88.0.1797523104264; Thu, 17
 Dec 2026 07:58:24 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:55 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-5-surenb@google.com>
Subject: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating without mmap_lock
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2866720012
X-Stat-Signature: bn4ortgesgr6p4jujdnkdc8juiinjifp
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797523105-443781
X-HE-Meta: U2FsdGVkX1/n3uM7V8P9z/J1tbQ4xNKI70XlmkkC3mrdXM6qbqn97fvQWglDhLgV7K2XdaS5TSi6kD5wX0x9zKp8WJLumAp5i+D1eUWagdngT5yZ6H2BYWPxuA9mNFJzOr8nVtYba2w6UuVB7RcX5Cu/KivTj6EQX52SvEkQKmSuyqUN3kqQdlknIbyG16Ahn4DqVVEmZJbvvLA/tUs9eymI9WhLGfN5Tgp8TavpfD6RMsoND2WV3y87WO+SR7LIunAJHE3V/b6/wHN6iZmZNk8bVL8Kg+lqoKSLF9WHfq2U39nuTfqYvzMJ9fIihXry3XX1xgbOh4d/H4M/01baucS+xvUWaYPztsch9Ri/Sgss+Bcq4BcKLYaled2E5cCXUCaWl98Zd15BXHQbhgHiQzluv6adqs94yCildr3Y5O83HxMRBS7h/Qrkj/oHgbu4ypYWxO2e8RmaU7C3tWZjTT2V3F0FDkQyQc6lqJju+FFT4zBd+fzFEo8iefjWvDLr8nhwWyfEqppiJOgP2q4JOM+th7fC0FkyL6ohgjqEqbO0/ij/wtA2iQm2ddvSOfgLHKfe7hCuhtAkst4AA0/nhI/SZ5TvzDuCCCZrbZJVat9xggP+FQHdYj20rY/6lgF0X/+mDSAS0+tjf7yC/gr/2Q9duqq2S8v30JkOy+YnivryJ9U2+0rGeMHs/Q45VHHpm9trsnVcYYFe7Lbsq+MknE3sApsMe+LP87ZIkECfwsAnrzBMWX20uE4z6j/DRgaEFnTEeoNNgnOiwNddFjwzsEc2ZWe3RmXrpwXNMJLkMmDstLExIdXpJKsux++kA1QcD8DvQECiAm9gDBHRT/0BPFaUPTOcqkQk2N56qJ0MexdMBIgjSu0fKPf7odvYpaxggNkQRJIqX4+gEz5WF/KolY44UNqFh01AGUefxDJJbgbv6pJ6AK3EOtES8t67dnQWi0khstkFWndPP/XK+0E
 7dV8YG5/
 3lv5yCsM7ldI/c6Z3ULQmG75q+Owu5J/XM7l12G8s9au+0I+98mZVNYbprRxqLOU/Z5P2uMf53rGnErXsxsQPFXZG6NjB/ks0cKTgE9biPNlwa9QtLnSO0IiMGMkFi7sSGuJwJDQvYxTmhaSCE5lxneONLJWIQ9of6x1BItk4FYAe/1WbACmnchgcscvpAiKL8S3aQaptwHcDe8TSCYbnM2EV5gRxYbzV96H9djgCGTujBzRAJnyn0AWWYdj0oFoloy5eTuKeTnfZB/i+iuBYRXO9T1qP1YsU+Ar0SvmhvNhwwr8VCHKx8M2gAaL1sXDsYqjpd/zljSNVryhS2SY0Hk6OkzhbJr4aXq/u6Kobo2lx0HZT1c/lwyrpHNBHN0XfFmPd6MJlNbA0w0ujEP+F/+ovmd3NRRCs5wzg3+8JxBbl4fxN0moG311XYCiRQU7xWbzNrmj1xqB74tSKvQ06x3INYTcoiu0IZbpFVDOYyp/uiq/xVPNym8t6Q2YQb0D3irAeUbSUXKctH6va6+HBWw0d+TSYM2CnrWS+4cafhjAoU8N+495fpZaHWFXNdPwqiXQS1+5QtSUBH8kHH1alWJLUNBQ1VH9aOrQNbqIj2Swp3+H2nzuxuLKrHxVvqaJVmTjAOJM40RhtvbBFf7+aqelLgLIaBCQYyP9l7LHiK+53H5hlKzJwed0lNNrkV0gUg44umA/rQT3kNXk/Vi2Bt+dXXgWQ24sVTj3dp1LcqbgbtR9wCmdySmxM/tEfkPBZT0DZkilXregGCxAwpvrrswGevfFcgBo+hoYQzFy31OTTv5/eEXO1eNASZdRsJebKzqFQ4+ODGo5Ca/2wlvnwZGo9yAcQHYSFXN8LXZXIl2MQymgiadgT3gp231zjGD41igykgR2qlUwrGUM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BPF task_vma iterator cannot use lock_next_vma() because it can
be called from contexts which must not sleep and which might have
interrupted a holder of the mmap lock, so it cannot fall back to that
lock.

bpf_iter_task_vma_find_next() therefore reimplements the lookup without
the fallback, by walking the VMA tree under RCU, remembering the bounds of
the VMA it found and then looking it up again by address with
lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
hold a lock on, has to step by PAGE_SIZE when those turn out to be stale,
and has none of the checks lock_next_vma() performs to avoid missing
VMAs when the address space is modified concurrently.

Provide trylock_next_vma(), which is lock_next_vma() without
the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
returns, have both trylock_next_vma() and lock_next_vma() return an int
error code (0 on success) and pass the read-locked VMA back via an output
parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
Where lock_next_vma() would take the mmap lock, trylock_next_vma()
returns an error instead:
- -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
  iterator left at that VMA so that the caller can skip it using the
  new vma_rcu_iter_last_end();
- -EAGAIN if the VMA tree changed during the lookup and it should be
  repeated;
- -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).

lock_next_vma() is now a wrapper around it which adds the mmap lock
fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
is now called before the RCU read lock is dropped when falling back,
rather than after. This is safe, vma_start_read() does the same
(calls vma_refcount_put()) on its own error paths.

Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
it cannot lock, but now takes the end of the skipped VMA from the VMA
tree instead of from the unlocked VMA, and retries the lookup instead of
returning a VMA when one might have been missed.

Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
before and after this patch with a debugfs benchmark over a task with
one-page VMAs (the worst case), running both versions back to back in one
kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
of 24 runs over 8 boots [min-max]:

  VMAs   before               after                change
  50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
   5023   344 us [342-346]     199 us [197-200]    -42%
    523    31 us [30-31]        17 us [17-18]      -45%

With turbo off, the change is -41% to -44%. BPF task_vma selftests pass.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 fs/proc/task_mmu.c        |  22 +++++----
 include/linux/mmap_lock.h |  29 ++++++++---
 kernel/bpf/task_iter.c    |  57 ++++++++++------------
 mm/mmap_lock.c            | 100 ++++++++++++++++++++++++++++----------
 4 files changed, 137 insertions(+), 71 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index c7394f80157e..023868625acd 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -160,14 +160,17 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 {
 	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
 	struct vm_area_struct *vma;
+	int err;
 
 	if (lock_ctx->mmap_locked)
 		return vma_next(&priv->iter);
 
 	unlock_ctx_vma(lock_ctx);
-	vma = lock_next_vma(&priv->rvmi, last_pos);
-	if (!IS_ERR_OR_NULL(vma))
-		lock_ctx->locked_vma = vma;
+	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
+	if (err)
+		return ERR_PTR(err);
+
+	lock_ctx->locked_vma = vma;
 
 	return vma;
 }
@@ -522,6 +525,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	struct vm_area_struct *vma;
 	struct vma_iterator vmi;
 	struct vma_rcu_iter rvmi;
+	int err;
 
 	if (lock_ctx->mmap_locked)
 		return find_vma(mm, addr);
@@ -530,25 +534,23 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	unlock_ctx_vma(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	vma = lock_next_vma(&rvmi, addr);
+	err = lock_next_vma(&rvmi, addr, &vma);
 	rcu_read_unlock();
 
-	if (!vma)
-		return NULL;
-
-	if (!IS_ERR(vma)) {
+	if (!err) {
 		lock_ctx->locked_vma = vma;
 		return vma;
 	}
 
-	if (PTR_ERR(vma) == -EOVERFLOW) {
+	if (err == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
 		mmap_read_lock(mm);
 		vma = find_vma(mm, addr);
 		lock_ctx->mmap_locked = true;
+		return vma;
 	}
 
-	return vma;
+	return ERR_PTR(err);
 }
 
 static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index 8013e3d6dfa4..bd08f0924735 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -548,13 +548,30 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
- * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
- * has too many readers, in which case the caller may fall back to using the
- * mmap lock.
+ * On success returns 0 and sets *locked_vma to the read-locked VMA, or NULL if
+ * there are no more VMAs. On failure sets *locked_vma to NULL and returns
+ * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, or
+ * -EOVERFLOW if the VMA has too many readers, in which case the caller may
+ * fall back to using the mmap lock.
  */
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr);
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		  struct vm_area_struct **locked_vma);
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		     struct vm_area_struct **locked_vma);
+
+/**
+ * vma_rcu_iter_last_end() - End address of the VMA the iterator looked at last.
+ * @rvmi: The RCU VMA iterator.
+ *
+ * Meant for skipping a VMA which trylock_next_vma() could not lock.
+ *
+ * Return: The end of the range occupied by the last visited VMA.
+ */
+static inline unsigned long
+vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
+{
+	return rvmi->vmi->mas.last + 1;
+}
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..736d9b630fb5 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -944,47 +944,44 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 /*
  * Find and lock the next VMA at or after data->next_addr.
  *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
+ * This can be called from contexts which cannot sleep and which might have
+ * interrupted a holder of the mmap lock, so use trylock_next_vma() and deal
+ * with its failures here:
  *
- * Between the RCU walk and the lock, the VMA may be removed, shrunk,
- * or write-locked. On failure, advance past it using vm_end from the
- * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
- * to PAGE_SIZE advancement to guarantee forward progress.
+ * - If the address space changed under the lookup (-EAGAIN), look again. This
+ *   only repeats for as long as VMAs in the range keep changing.
+ *
+ * - If the VMA cannot be locked because it is write-locked or has too many
+ *   readers, we cannot wait for it, so skip it. The end of the VMA is taken
+ *   from the VMA tree rather than from the VMA itself, which is not stable
+ *   without the lock, and is always above next_addr, so this is guaranteed to
+ *   make forward progress.
+ *
+ * - If VMA locks are not supported (!CONFIG_MMU), stop iterating and return
+ *   NULL.
  */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
 	struct vm_area_struct *vma;
+	struct vma_rcu_iter rvmi;
 	struct vma_iterator vmi;
-	unsigned long start, end;
+	int err;
 
 retry:
 	rcu_read_lock();
-	vma_iter_init(&vmi, data->mm, data->next_addr);
-	vma = vma_next(&vmi);
-	if (!vma) {
-		rcu_read_unlock();
-		return NULL;
-	}
-	start = vma->vm_start;
-	end = vma->vm_end;
+	vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
+	err = trylock_next_vma(&rvmi, data->next_addr, &vma);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
+	if (err) {
+		if (err == -EOPNOTSUPP)
+			return NULL;
+
+		/* Skip the VMA if it can't be locked. */
+		if (err != -EAGAIN)
+			data->next_addr = vma_rcu_iter_last_end(&rvmi);
 
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
 		goto retry;
 	}
 
@@ -1020,8 +1017,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
 	/*
 	 * The verifier only trusts vm_mm and vm_file (see
 	 * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
-	 * on vm_file; vm_mm is already correct because lock_vma_under_rcu()
-	 * verifies vma->vm_mm == mm. All other pointers are untrusted by
+	 * on vm_file; vm_mm is already correct because taking the VMA read
+	 * lock verifies vma->vm_mm == mm. All other pointers are untrusted by
 	 * the verifier and left as-is.
 	 */
 	if (snap->vm_file)
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index af0f46fa7af3..84e2fcbfae9b 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -412,16 +412,18 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 	return vma;
 }
 
-static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
-							    struct vma_iterator *vmi,
-							    unsigned long from_addr)
+static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 struct vm_area_struct **locked_vma)
 {
 	struct vm_area_struct *vma;
 	int ret;
 
+	*locked_vma = NULL;
 	ret = mmap_read_lock_killable(mm);
 	if (ret)
-		return ERR_PTR(ret);
+		return ret;
 
 	/* Lookup the vma at the last position again under mmap_read_lock */
 	vma_iter_set(vmi, from_addr);
@@ -429,12 +431,14 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EOVERFLOW);
+			ret = -EOVERFLOW;
+		else
+			*locked_vma = vma;
 	}
 
 	mmap_read_unlock(mm);
 
-	return vma;
+	return ret;
 }
 
 /* Is there no VMA in [start, last]? */
@@ -461,8 +465,39 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
 	       !vma_range_is_empty(rvmi->mm, from, to);
 }
 
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr)
+/**
+ * trylock_next_vma() - Read-lock the next VMA without falling back to
+ * the mmap lock.
+ * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
+ * @from_addr: the address to continue from, normally the end of the previously
+ *             returned VMA
+ * @locked_vma: output pointer for the read-locked VMA, or NULL if there are no
+ *              more VMAs or on error
+ *
+ * Finds the first VMA which ends above @from_addr and read-locks it, confirming
+ * that no VMA between @from_addr and the returned one could have been missed
+ * due to concurrent modification of the address space.
+ *
+ * Never sleeps and never takes the mmap lock, so it is usable where
+ * lock_next_vma() is not. In exchange the caller has to deal with the
+ * cases which that function resolves by taking the mmap lock.
+ *
+ * Context: The RCU read lock must be held.
+ *
+ * Return:
+ * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs)
+ *   is stored via @locked_vma.
+ * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too many
+ *   readers; %NULL is stored via @locked_vma and the iterator is left at that
+ *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end().
+ * * %-EAGAIN - The address space changed during the lookup in a way which
+ *   could have made it miss a VMA; %NULL is stored via @locked_vma and the
+ *   caller should repeat the call.
+ * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
+ *   via @locked_vma.
+ */
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		     struct vm_area_struct **locked_vma)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -470,8 +505,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+	*locked_vma = NULL;
 	if (!IS_ENABLED(CONFIG_MMU))
-		return ERR_PTR(-EOPNOTSUPP);
+		return -EOPNOTSUPP;
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
@@ -480,11 +516,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 	vma = vma_next(vmi);
 	if (!vma) {
-		/* No reason to fallback if nothing left in range. */
+		/* We are done if there is nothing left in the range. */
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
-			return NULL;
+			return 0;
 
-		goto fallback;
+		return -EAGAIN;
 	}
 
 	err = vma_start_read(mm, vma);
@@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 			goto retry;
 		}
 
-		vma = NULL;
-		goto fallback;
+		return err;
 	}
 
 	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback;
+	if (unlikely(from_addr >= vma->vm_end)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -515,21 +552,34 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 * not be there.
 	 */
 	if (from_addr < vma->vm_start &&
-	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback;
+	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
-	return vma;
+	*locked_vma = vma;
+	return 0;
+}
 
-fallback:
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		  struct vm_area_struct **locked_vma)
+{
+	struct vma_iterator *vmi = rvmi->vmi;
+	int err;
+
+	err = trylock_next_vma(rvmi, from_addr, locked_vma);
+	if (!err || err == -EOPNOTSUPP)
+		return err;
+
+	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
-	if (vma)
-		vma_end_read(vma);
-	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
+	err = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
+					    locked_vma);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
-	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
+	vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr);
 
-	return vma;
+	return err;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


