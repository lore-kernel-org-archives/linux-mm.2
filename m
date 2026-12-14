Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C29CD606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kl5qPW51
Received: by kanga.kvack.org (Postfix)
	id 364346B05BA; Sun, 13 Dec 2026 21:21:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33BFD6B05BB; Sun, 13 Dec 2026 21:21:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18E9C6B05BC; Sun, 13 Dec 2026 21:21:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D3C666B05BA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:21:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 53E9E1A0238
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:38 +0000 (UTC)
X-FDA: 85540987476.18.6C5BDDB
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8C7BA1C0012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:36 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kl5qPW51;
	spf=pass (imf18.hostedemail.com: domain of 3rlIfawYKCDEfheRaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=3rlIfawYKCDEfheRaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214896;
	b=CcANyeChXPyM1W4u2eEPH7tmf8mkj1mX2kkwPF39ubKxd4dqv2i1JoqJDR0uJ7sclkzakD
	ymH2Z3sLfJ91hld9dEOe9+E15qi3EDzot/uOPOPBPtnGdH5IvrkNHXaIACM4SJxPM+phkV
	SHZdZt+QdfvPaVubpIio7sO7Ej9G9NE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Tv5QnPglRyJHMIxPLn593lXP1E/Ux8gJjEpgo7rJ+A=;
	b=8AQxMJ26zUN+eKSyUPnvisbEJPTPJI+A0sCRvttEoh6qItnQWwnsU1oVMOjjgVToatjHGW
	16yzESR0dvR5n1LtSmwLdNf+yXMWXX7w0q5m1sEeNuew/34O1HRh6193NvqzEGh05c+AKZ
	r1X9hLXrWd45AwGzUuxc0/Bt80W9W0I=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kl5qPW51;
	spf=pass (imf18.hostedemail.com: domain of 3rlIfawYKCDEfheRaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=3rlIfawYKCDEfheRaOTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1065866c88.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214895; x=1797819695; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Tv5QnPglRyJHMIxPLn593lXP1E/Ux8gJjEpgo7rJ+A=;
        b=kl5qPW51gRX6UlOyoHAnMKY+AbDVU0ee4+1FBhDfgtDeBjyRoKgXaTrhbtbhPb1BCf
         C2HvT+AyIgIy9WswBDVCBQa1u7fo64sPCpS8srFgkM82L8WmEr9zZkaUWBlrrgutq2gB
         9qEkN2Y4559gA3jXBWNIw5OU9iMKB/5QUE180PBAjGwe6f7VEBz+dCOLGEJSjXlXKgyv
         i4lmVCU55rGTDv1ZvcW1YAkaehWoI7zI/pGS/LZVBNekZbbeNd5dvZZT0xMOwDglF0KE
         yVwcOomRm5CbjB+ani3xnQmVQziCwGbzUFGx+M5k8DZvMko4EL5EW3mBsLFf2DFTQC0M
         c8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214895; x=1797819695;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Tv5QnPglRyJHMIxPLn593lXP1E/Ux8gJjEpgo7rJ+A=;
        b=iEDqf8N6DYuuqcvPFvscZlSNbk/dH1eL+Oa8flVo9yLOapZzcYKP/RxhJvS3H3r8Tv
         GjOt/xZ2fzKeVgQCX7ZnuRBT73pIgB4WxpAVtPtX8MvdD6HP2aBrsAiIl+3twKvy4GoJ
         sCVYsKgDI+UBmT+b7GCUxqa4N8PmtHaHZ+KDYtam43nb3CxYkF0No7CXpXRqSDybeiw+
         CiPUe92otM6+LcOkLuceoaukbw3GUV6orDOzh/qSLZlNxwkoCTL7u389aOIMvdENA3hn
         nDVJxKWRu/T4h/6+yNmEMLurY6LXUHJJylwFcrGt1Kqbv/EXJSHVYm6Kijtakup1HAN/
         kE7g==
X-Forwarded-Encrypted: i=1; AL+hErExfvVHVUE3ym2LZHcH9RHD2d/RQHPi9dRi7iwkobY/79rZERxf9eIurV8q+zMjw/tJlX1QEcCtcQ==@kvack.org
X-Gm-Message-State: APuU4Z/RES1b4Y/he1WPy1AeURDr4kDKfGvnZTbtS1qBvoXyBjEooK2l
	bcTs1n+qaXyi4ixysbb9yE+zGfUykLLb7ZIu3pSLdYi6DTdjfKYLs+VYCIn7RjEnO26/7PSg2pV
	+LAc4tQ==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b6:1fc3:df7d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6995:20b0:1b7:72bd:c9b8
 with SMTP id a92af1059eb24-1b772bdcb30mr1013649c88.4.1797214894945; Sun, 13
 Dec 2026 18:21:34 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:24 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-4-surenb@google.com>
Subject: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without mmap_lock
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
X-Rspamd-Queue-Id: 8C7BA1C0012
X-Rspamd-Server: rspam03
X-Stat-Signature: h4e5r7guhqjfqmx9bpdjakxmbuweysy9
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797214896-873332
X-HE-Meta: U2FsdGVkX1+4Yqgl07OrBH/DgYJqFCHizB8Mw9pnKDIqb7fWBED5FGxX0sZpnkS6DnbIChatw91Kmom3Q8IEyQnde6IwC3MlpyNENf/VGqfxXYipGxVzHOL0pb9IUfEZEJjbqj2DCChxiBb1YqsCWRa+r0BLp8L+5K7zXAtP4PHvkg3XTpDwITrSI/SEFb2KTDJbnBBWpS5ko+1ckwANN7SjR458SYQIzVFikn2xqmzHVyFZV8iXGrgTB94dzA26bn17ZMv7RH1+a2BZpsq3xOAPVCG0XMiHP/1VZJR0qU0yduITw/M6fXcv3+FtN9JPZcGAiZSxdZ1bFkmpsX12gBcQJFNf411rm4dMIp76wTLCenQw681qkw2LHA2jjPcTszntVUBL7sha5SQ6UUxIfnINg0LZ8NHIpFY9dmUS7QXcIWQmH3qsqfMkNNal1L5yjL69t0fv2n7yI+f+bflIlbOsoovNuBdhoAQbPwAXTluGIcGR2G4sGWhadaSY9wx/EbwU++3+PD2tsQtDAYUVHHEhTzyG1q20+9PUV3aYG9g6jnw3jtGI9joDsMwuxox4+Rma8O06Gq+NCzQ7XDmegrAhtJ4er6dHgW3hh3cwYtQTzSYrNj5niXNDjlm51hK8wQaiTftBbZjSE6txCEjZxFZhgxdvn+TQ/VROMtozDyp8s+5ODb2vvr2ITeYjXhFNPGQAf6g6Nmgfh68QcG+25T+NLg63HnH/fNfqFhG2C0WKk3lPMzEtqvXL/l9nveosDl8ZYLeZGFWfaFn8SO4hJtrXhlKRFcCTzxxArByj9fNJ+tYg9R+iDf0QNlX2Ul/TK//7egQ9aCqjSmHbXMPGm0chG5HAxSKH5jIATrMCwcbYS9LrohvvwkTMzg+9PY6kuCv1XPiqaXWDTmdcBgAwgffS0yhPdsYOHrpdYfAdvfhukqrDbP45P1UW2UMENbUi2+Zp5SbALH7XfCH1zvU
 csEAd6Sp
 yFe0jwG4pk7vVpYK2q3P7TvdsZ8mjB86N7zxB2jPtK42sfBFEgtPm4767sY8eSi05CO5LJZr1aQoeRuEWB/zupfM4Tz8EIFFRj1GAaV2GMLU6DRrr5z7eWGCSS+kEjC8rR0bNqVvp1zhVzydHk5TF9DIxvZItxOzqCXpnUtAgcJi6jkrCnYx/i/opJ/erN8IlkX0rDeYKXAXCMMjMHJRiO8rdWx5Wx15EIyErns8pyb5Zw5xaEzUjRiyYK/U06ZXmXxlswVVXFBE/MWfIoSEuhJocOify3nXMq8Ux7iy1svtNHI97dsgfeqeGGIJXWBTyYnu3esnDmpZb0s10dvzFrcHL7h4JwQKF1pm8KwTuxdyeuMpxvcjSdw+Suo9FeKyrnudSuQpNL/a44wwC51uyeh5ZbJsM1f785pzAjl2wXgpKR/iPSuSeAvkG5uqE3NPVwO1PLbsMa0rn6358TgMxx0+f+74eQYGUZpgnPr2M4qbIuS82h0LEZfNaN4WOs/vjOuD52o3T3veVD2cE0pgd5TDtIvCoQV6bYwFg7siJyWiu1tB1ViLjLM5PJUJqmWjndN2UU0WWjSY/n9TNi4A93UC8jqjE6FvVvpR4MZUStEbyH0FNBStzeolICuiLm124woBTdagwbKhCQCeRjgrzmUYbhvW8y/2BWAu7ml9qGmvYV4VeAFNTUx9vmiVjZ2aU1wuKYIewr39F3MU9IzbC9MR3+Ow94BfUV4IFfrpobcus2+fnZ4iV0XwBQUZGVJW8kq4Nxk+DncbR3Ec+fTgroPGIpI46q4cfXIVHcZCGgxT4ZEA2OpiMqblOzQ==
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
the fallback. It never drops the RCU read lock. Where lock_next_vma()
would take the mmap lock it returns an error instead:
- -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
  iterator left at that VMA so that the caller can skip it using the
  new vma_rcu_iter_last_end();
- -EAGAIN if the VMA tree changed during the lookup and it should be
  repeated.

lock_next_vma() is now a wrapper around it which adds the mmap lock
fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
is now called before the RCU read lock is dropped when falling back,
rather than after. This is safe, vma_start_read() does the same
(calls vma_refcount_put()) on its own error paths.

Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
it cannot lock, but now takes the end of the skipped VMA from the VMA
tree instead of from the unlocked VMA, and retries the lookup instead of
returning a VMA when one might have been missed.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 include/linux/mmap_lock.h | 12 ++++++++
 kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
 mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++--------
 3 files changed, 87 insertions(+), 45 deletions(-)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index e42f391a8ab7..cd5cf930c457 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
+struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
+					unsigned long from_addr);
+
+/*
+ * The end of the range occupied by the VMA the iterator looked at last. Meant
+ * for skipping a VMA which trylock_next_vma() could not lock.
+ */
+static inline unsigned long
+vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
+{
+	return rvmi->vmi->mas.last + 1;
+}
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..202c715b7a2a 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 /*
  * Find and lock the next VMA at or after data->next_addr.
  *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
+ * This can be called from contexts which cannot sleep and which might have
+ * interrupted a holder of the mmap lock, so lock_next_vma() with its
+ * mmap lock fallback is not an option. Use trylock_next_vma() and deal
+ * with its failures here instead:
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
 
-retry:
+repeat:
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
+	vma = trylock_next_vma(&rvmi, data->next_addr);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
+	if (IS_ERR(vma)) {
+		/* Skip the VMA if it can't be locked. */
+		if (PTR_ERR(vma) != -EAGAIN)
+			data->next_addr = vma_rcu_iter_last_end(&rvmi);
 
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
-		goto retry;
+		goto repeat;
 	}
 
 	return vma;
@@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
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
index 83dda71b59c4..259fa11d96b0 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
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
+ * Return: The read-locked VMA, NULL if there are no more VMAs, or
+ *
+ * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVERFLOW) if it
+ * has too many readers. The iterator is left at that VMA, so the caller may
+ * skip it by continuing from vma_rcu_iter_last_end().
+ *
+ * ERR_PTR(-EAGAIN) if the address space changed during the lookup in a way
+ * which could have made it miss a VMA. The caller should repeat the call.
+ */
+struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
+					unsigned long from_addr)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 	vma = vma_next(vmi);
 	if (!vma) {
-		/* No reason to fallback if nothing left in range. */
+		/* We are done if there is nothing left in the range. */
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
 			return NULL;
 
-		goto fallback;
+		return ERR_PTR(-EAGAIN);
 	}
 
 	vma = vma_start_read(mm, vma);
@@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 			goto retry;
 		}
 
-		goto fallback;
+		return vma;
 	}
 
 	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback;
+	if (unlikely(from_addr >= vma->vm_end)) {
+		vma_end_read(vma);
+		return ERR_PTR(-EAGAIN);
+	}
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 * not be there.
 	 */
 	if (from_addr < vma->vm_start &&
-	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback;
+	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
+		vma_end_read(vma);
+		return ERR_PTR(-EAGAIN);
+	}
 
 	return vma;
+}
+
+struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
+				     unsigned long from_addr)
+{
+	struct vma_iterator *vmi = rvmi->vmi;
+	struct vm_area_struct *vma;
 
-fallback:
+	vma = trylock_next_vma(rvmi, from_addr);
+	if (!IS_ERR(vma))
+		return vma;
+
+	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
-	if (!IS_ERR_OR_NULL(vma))
-		vma_end_read(vma);
-	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
+	vma = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
 	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
-- 
2.56.1.987.g2ec0ab4260-goog


