Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06DFB606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 01:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NF/0Jdvn
Received: by kanga.kvack.org (Postfix)
	id AE2276B05B8; Sat, 26 Dec 2026 20:45:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A92646B05B9; Sat, 26 Dec 2026 20:45:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90C256B05BA; Sat, 26 Dec 2026 20:45:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4BAF06B05B8
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 20:45:50 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 87D851203BD
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:49 +0000 (UTC)
X-FDA: 85588071618.06.657D2D8
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf06.hostedemail.com (Postfix) with ESMTP id BEECF180007
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 01:45:47 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="NF/0Jdvn";
	spf=pass (imf06.hostedemail.com: domain of 3yW0wawYKCMY463qzns00sxq.o0yxuz69-yyw7mow.03s@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3yW0wawYKCMY463qzns00sxq.o0yxuz69-yyw7mow.03s@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798335947;
	b=50gwRXwFE77NYQXug8G7wMPO+NHSH7WWkv+SX2U35FTwVBPOFychHNT4bSAcG0XbLro4f2
	9d4Y2h+5byEBY+porlm9gaHxNKLhbRz/ZVYANpbZiYJmcRScHtg25F3aHu3Y83WloXDN8s
	ck/RNPP0uek19cx8JPGjQaqQV1e2PRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798335947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bsJzAGuztunesydeQkSxwaVPNP3g9VoSpnpaLK7G9wM=;
	b=dEdgM5iKlzEy+TmrZRBNuF0/B0eUqTESZGXfoKkrbBm/Np75Fv0mrkeV+r+F8N2i1yy02y
	qrvsu6b3CAt4UoITQ4LsuEpKqMiwTWzCmnYhKL16aos2PAHfw/067T5FFfa+18/rzJwFyQ
	GySU3cqYLmAy0tJbJNXRSf1irh7ZQkU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="NF/0Jdvn";
	spf=pass (imf06.hostedemail.com: domain of 3yW0wawYKCMY463qzns00sxq.o0yxuz69-yyw7mow.03s@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3yW0wawYKCMY463qzns00sxq.o0yxuz69-yyw7mow.03s@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so6278096eec.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335947; x=1798940747; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsJzAGuztunesydeQkSxwaVPNP3g9VoSpnpaLK7G9wM=;
        b=NF/0Jdvnqi+50xUY5U5XSmlGfzFgThHljg0frXamDXy79YaHeA7Pv5Z2H6RTo5kpiA
         quNhX2CWqsH6nG331v0obtcvkgodF/C6+hgtrNFOcmPkFPaTJrGJTX2d0Y5282g7aOaY
         XX2fJJqTXZSg25Ou0vZTnTQw8jEQ5sLDvT/nmwh++F1vjN4REUb7AaH2pvHpLSToM/j2
         Leu1n+tVJyDDtNmUgTf1+DapJMaeBggR2JGziX4zckh8oHxpVnj9+dsq98rpv+vB1baN
         ZOWPt25Nqu65pr2N/T0Hg1vrVyskIwv8os7c9AEp7NDFrX8BuU78YtzCazPRx2rn5vKn
         YN3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335947; x=1798940747;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsJzAGuztunesydeQkSxwaVPNP3g9VoSpnpaLK7G9wM=;
        b=Bps2gB7P8Jpha91kRFGGKPbpw2GfXX5XGg4IsJmzJU54A9D5KkMpr07+TACFujLM4k
         josUAE3UYd5tC9VdeetkZ/Ev+1VWXIbd8yjVbsTpegoB0DszZRqiFRLrhftEDOpj3OSP
         9W4H6PqwGWC+N8vD+NubW1BdA3uOlTWWqhdJSwQrzxTVzA8caUBd7EBYLebIhqk68LdU
         eWQ9E47Jy3pV6lFZcSnuEjhS2IMdZrqabbp3vYXU6AgludwQdAyoAZAW39WRsKMb4GNE
         2vhbStOFOBsbEVjwffELXp/I0ziRgn6P602HOwotHL6N1Rv15DoEZMddhkfBgTdDPwRl
         psfw==
X-Forwarded-Encrypted: i=1; AL+hErHbq/d8g45EPNIcE66AXk9PW5e5zvxDYOQeKrXEf+jV9SNRqbHmBSutNVVjIz7J1gJObHFMXbVy8Q==@kvack.org
X-Gm-Message-State: AB4q+uE2enXzpAwf7Obwdb7Ialh5vyxM1LJrBnqx3EK0NMIEA41d0E/8
	PboYOIIf8TKwAUZgQIxT91QqHH2BNptJ4iVVQt90tBQgi34k9U+ob7VngSboL7Qmjtf/YMvRit0
	m21aFOA==
X-Received: from dyckx9.prod.google.com ([2002:a05:7300:c7c9:b0:38d:997:9865])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:504:b0:379:f7aa:1013
 with SMTP id 5a478bee46e88-38b182a901cmr24125783eec.15.1798335945910; Sat, 26
 Dec 2026 17:45:45 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:31 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-5-surenb@google.com>
Subject: [PATCH v3 4/6] mm/vma: add trylock_next_vma() for iterating without mmap_lock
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BEECF180007
X-Stat-Signature: fffpppf7i3qd5wj8qyhu7pkaquky1zn3
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798335947-260250
X-HE-Meta: U2FsdGVkX1/z5LAsHuPNRWNb6PzpuE9GUZWeEX7d+CPSyqBUzhSupG2xFGoLDtrWyCLTiwIjRC+FpD3KCZqKcUSOVQO2wW2aqCNtf9QBuhvSjiCMsOEdRN5AjIKQdEmbX6iSIzdNlxvtsmUdJ82afMHvxo08metX86Y7VL5qEm5meS71JI9/VbbU099Zcl10nybVBLnnGoRsqe3jSKkGF8QEJDE5vzdedC32TFcIntKjFNqeJ+VncP+UwQJD9IndkdgFQeALbI+RpjFJSgYbNGM57hY/9yjIl61d8InjahAgvZUPow8IT37hUTZHqp9k2qhi+wEA7XJ4IZNLtUkcO1PNOrjqCKMyYbjLmL24f/WCk7evGD03Ezd7j1bvExT1dmvCVb46C0gFsUHQUr1uaBOHYf/UzfoeiMA4na2PcvsS8JoJrzjXBJl6ASfTCN+gToEPHMV1vwnKQO3Gz9gqLWouR0hqyMwAAEmPiCqBNY+EqSa3sySRlXwcaF0RQC/rEwHdwOeXinZZ10kkArlLxjqVGrVlvyLqAARj3kBXzkZobmL/ywifSLOBQkI8WkWyWI/atuaUIj6ek/uOqSObd8AnBD+ng3nz+fNG0NHIj1iStlMlMe6YODBn0A34UCdehxhEgWs4YV7+631WEMNcLk5aR9vKdV/uqoa1Vj2bjhXvsII3jLEqCNYNzo3BzMpfAKynI8kTcOLcfPTPkZMAeKAEooTNdx6zwoLcnOqb1zcBWFfO1HfyW4wf9LTagWzM1qLovsP5c1sNrT25XG+sFbOnKbsmIVVbi2m6tiWy7tmY7OGmzdQdGajwTZzTdJsG2CkGyDbmZPkbToLU9EtfLAFB8zFKozf3QfecbQNENxYDllpRULNmypTlA04+E+947LswaJnIu72sjPh+hSDMPqknDmbNAPCfnty371Y5lBZMu4RwhnAnLM5LjBgoSYLWzjSpY2Fqp8cRqEKbmo2
 H16GPmAx
 2/ZrSUb8LgDX6o5K0ccnNeKv+vObVB8X7ufkG/gCl6DzNJB5YqHECmgfjPqKaR+6QdAn6fI0GjnnqqbEeLNy/B81XCkctWFRMlCLQRdZPOHmra7J4PYA9Db2MGKDio1INJouR+ZCOkCxca67sCr0fAKqdrvK6Je1nsf0zk7hr8S+zETtp7MDZlXlxQMRldBnoiwIeTquARZbfCma8NCyQTN/Ciq3UK09fKN/oT/4PNKg4TgZfPzFXKtAPrn833Xj3jENde9ibW1SJ09tTYYN1BKuOYtZZ5XcDt/81AEcdiG3bYeqryxVF3rBjUvMh3he2VYoBeQFLoqnqsF+l15z4MfstEbKD76ymGrICg3QGiof0ycko6b7TLnNSvIbrX2vNMjXV4kJl4QK7Trm0ofpVk/b2BtEzJgaI8wXveyM7Q9FHjdceA8Bm/V3k56wQhzpCLNzC4nAMDdws5OxXLWF+V5Q/wITjkvAgjG9pkR5oa+ZAvYyoMmz+eL8jgLQMle2di2eQuUyBzntfc/37ccP/opq5X994Vn0XgIOE+8OiD0SoSfHGRCiORDs8+eMoJD0nWygB1VvhQ9KSpSSkN+Bq4mL81TpQQjJ1JsSn9WP0kvLCGJQ2xNddzj4+BDERKkFhYckMNhGRGWGzs/dkWW/WXqJNUrlH39yRSQnCLRQ/EFyF7tYTLnj/JE/xZILX4Ns5nW4S3GHw6iUH4bU1tbo9Sw1z9U7gjtENsV+St3MXoIBkvMy6wyzkRn14eI0eJOQv2lHtSLcn8s4xVVyP0hapbOeJezgcVvIlGRjrW+DuyLe6F2IXwYPBxS0Fvb25iXUTKwFdlGeLuD38cQnP2/nNQeaoO5EEqw88ZPRrjHotB95BFuo=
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
- -EAGAIN if the VMA tree changed during the lookup (leaving the slot
  or locked VMA at or behind from_addr, or potentially skipping an
  earlier VMA, checked via vma_outside_or_skipped()) and it should be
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
returning a VMA when one might have been missed. Also return NULL in
bpf_iter_task_vma_find_next() when data->next_addr exceeds ULONG_MAX, so
32-bit kernels do not truncate the u64 address to unsigned long and wrap
into lower-address VMAs after removing the prior 64-bit comparison.

Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
before and after this patch with a debugfs benchmark over a task with
one-page VMAs (the worst case), running both versions back to back in one
kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
of 24 runs over 8 boots [min-max]:

  VMAs   before               after                change
  50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
   5023   344 us [342-346]     199 us [197-200]    -42%
    523    31 us [30-31]        17 us [17-18]      -45%

With turbo off, the change is -41% to -44%, and BPF task_vma selftests
passed during testing. Subsequent fixes for the -EBUSY/-EOVERFLOW
lookup-validation path and the 32-bit ULONG_MAX guard do not change the
uncontended 64-bit fast path and should not affect these benchmarked
numbers, so they are kept.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 fs/proc/task_mmu.c        |  22 +++---
 include/linux/mmap_lock.h |  29 ++++++--
 kernel/bpf/task_iter.c    |  59 ++++++++--------
 mm/mmap_lock.c            | 139 +++++++++++++++++++++++++++++---------
 4 files changed, 170 insertions(+), 79 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 87b9d3ee5210..f30b4835495e 100644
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
index 8013e3d6dfa4..7ec50d114505 100644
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
+		struct vm_area_struct **locked_vma);
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		struct vm_area_struct **locked_vma);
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
index 89661d74df92..111740bd4cfb 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -960,47 +960,46 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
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
  */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
 	struct vm_area_struct *vma;
+	struct vma_rcu_iter rvmi;
 	struct vma_iterator vmi;
-	unsigned long start, end;
+	int err;
+
+	/* Avoid truncating u64 next_addr to unsigned long on 32-bit. */
+	if (data->next_addr > ULONG_MAX)
+		return NULL;
 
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
+		/*
+		 * -EOPNOTSUPP (!CONFIG_MMU) can't happen because it was
+		 * rejected in bpf_iter_task_vma_new().
+		 * Skip the VMA if it can't be locked.
+		 */
+		if (err != -EAGAIN)
+			data->next_addr = vma_rcu_iter_last_end(&rvmi);
 
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
 		goto retry;
 	}
 
@@ -1036,8 +1035,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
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
index af0f46fa7af3..ccf6b7c83986 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -412,16 +412,17 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 	return vma;
 }
 
-static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
-							    struct vma_iterator *vmi,
-							    unsigned long from_addr)
+static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
+		struct vma_iterator *vmi, unsigned long from_addr,
+		struct vm_area_struct **locked_vma)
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
@@ -429,12 +430,14 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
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
@@ -461,8 +464,61 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
 	       !vma_range_is_empty(rvmi->mm, from, to);
 }
 
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr)
+static bool vma_outside_or_skipped(const struct vma_rcu_iter *rvmi,
+		unsigned long from_addr, unsigned long vma_start,
+		unsigned long vma_end)
+{
+	/* Verify the vma is not behind the last search position. */
+	if (unlikely(from_addr >= vma_end))
+		return true;
+
+	/*
+	 * VMA can be ahead of the last search position but we need to verify
+	 * it was not shrunk after we found it and another vma has not been
+	 * installed ahead of it. Otherwise we might observe a gap that should
+	 * not be there.
+	 */
+	if (from_addr < vma_start &&
+	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma_start - 1))
+		return true;
+
+	return false;
+}
+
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
+ *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end()
+ *   (guaranteed to be greater than @from_addr).
+ * * %-EAGAIN - The address space changed during the lookup (which could
+ *   have missed a VMA or left the lookup at or behind @from_addr); %NULL
+ *   is stored via @locked_vma and the caller should repeat the call.
+ * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
+ *   via @locked_vma.
+ */
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		struct vm_area_struct **locked_vma)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -470,8 +526,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+	*locked_vma = NULL;
 	if (!IS_ENABLED(CONFIG_MMU))
-		return ERR_PTR(-EOPNOTSUPP);
+		return -EOPNOTSUPP;
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
@@ -480,11 +537,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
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
@@ -500,36 +557,52 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 			goto retry;
 		}
 
-		vma = NULL;
-		goto fallback;
+		/*
+		 * Concurrent in-place maple tree updates can shift leaf pivots
+		 * downward without marking the node dead, so vma_next() may
+		 * land on a slot ending at or behind from_addr, and other
+		 * concurrent modifications can cause it to skip an earlier VMA.
+		 * Callers rely on vma_rcu_iter_last_end() to skip a VMA, so
+		 * returning err here could cause them to stall, rewind, or skip
+		 * an earlier VMA. Return -EAGAIN to have the caller retry from
+		 * from_addr.
+		 */
+		if (vma_outside_or_skipped(rvmi, from_addr, vma_iter_addr(vmi),
+					   vma_rcu_iter_last_end(rvmi)))
+			return -EAGAIN;
+
+		return err;
 	}
 
-	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback;
+	if (vma_outside_or_skipped(rvmi, from_addr,
+				   vma->vm_start, vma->vm_end)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
-	/*
-	 * vma can be ahead of the last search position but we need to verify
-	 * it was not shrunk after we found it and another vma has not been
-	 * installed ahead of it. Otherwise we might observe a gap that should
-	 * not be there.
-	 */
-	if (from_addr < vma->vm_start &&
-	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback;
+	*locked_vma = vma;
+	return 0;
+}
 
-	return vma;
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		struct vm_area_struct **locked_vma)
+{
+	struct vma_iterator *vmi = rvmi->vmi;
+	int err;
 
-fallback:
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
2.98.0.rc2.307.g244b56dba8-goog


