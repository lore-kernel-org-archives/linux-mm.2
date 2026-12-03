Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA558606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BXWhnp3F
Received: by kanga.kvack.org (Postfix)
	id E21A46B05B2; Wed,  2 Dec 2026 21:04:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD1746B05B5; Wed,  2 Dec 2026 21:04:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC2316B05B6; Wed,  2 Dec 2026 21:04:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 948196B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:04:22 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0922EA058D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:04:22 +0000 (UTC)
X-FDA: 85501027164.08.C52F683
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4A39120009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:04:20 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BXWhnp3F;
	spf=pass (imf03.hostedemail.com: domain of 3Is4QawQKCGECLMJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmnk.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=3Is4QawQKCGECLMJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmnk.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796263460;
	b=yVzjJE9h6H+6tO174ynxMSNVXOKGGiYxO3Akx7MCCu1BBGwqAA6NmK0LYWeqci6pE1891x
	1R+wu+GUM0KRha8ye2D9CH5HcsCKDtDrZugWDHzkq6dbV0CVL7BVAyWOsKYZlm5SAp2fuj
	Lbb35Azkqarx1n/Mu5gQqejbZjoBxKI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796263460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=E7+BW2HEdqSFmkQaPXU+Lxd9ZKxjXhAoQGr1OnDgECM=;
	b=wyFrQvJEndHKH80CjU2b3qW/lqEzxFYgqJ2RMYRokrJT4jRTEayQacJINIrUTiYGlyDxIw
	RI//TDaFzkVU7XY/4hBvsaKMub1vSuJbWpzMwhlNoHfMsR4h2oJYVWWJWFlWgVgMFW7CQk
	jfe9rJffHef8/RWznQAuWmb4+ECRakc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BXWhnp3F;
	spf=pass (imf03.hostedemail.com: domain of 3Is4QawQKCGECLMJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmnk.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=3Is4QawQKCGECLMJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmnk.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so97562665e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263459; x=1796868259; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E7+BW2HEdqSFmkQaPXU+Lxd9ZKxjXhAoQGr1OnDgECM=;
        b=BXWhnp3FyuX2U9KA4l9huUtqkH/KTplSdhWz/QChQzkbB3+AlRoAUmG4r0ytNwFK5/
         qy/dsr17Rcg9RzzLFhfcEshWHqW2zmd6d6o7hexdG3sVDZA41rHLsccoYv0TxZ7CM7LV
         i1QHQSmEnWeP3IHjCaA4wPT7WtpLtBmE1u8qQap8fHK8qhr+OiUUuQrGiiIkiN0H8RMW
         16kQ8TokTvg9tZ9SCBC/6N3TMR8MmV4phA2u3KdGAA3rfinxfugQMv9f4we9uCxNIKMM
         0lPdXU5G9zd9xSRnjVW+ZBKJqpxUpA3VmsdqBPx9roRT+RHf5ut4DTYqrum7QBCXCH8d
         7I7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263459; x=1796868259;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7+BW2HEdqSFmkQaPXU+Lxd9ZKxjXhAoQGr1OnDgECM=;
        b=tGG2FlCIotMYFrAY8sBwE/zddgS22FqzHFqlXpKTrXf6qaJ1/bpC0t9J4+j5Qv5xg2
         U7MTySivW8PxMa42Bl8gtQbjKZT14jd3Z6CFLrUFBP2vlMg3tvXkBFDE5suJHqHfJm5p
         63MHr8c89nc3VAxSvYuYKwn0kNx4IHX+hU6y/gq32ZlT5vJ/fHCBuHtME2ZzwVBBQTLH
         YCbiZKtIQIqtP97GnYKm+j8qIoZWPtMAuEH/uhletKoiYgHQtEZ7xsvly5ADLTRLG0qS
         p3qBD3Plw8FG0AYHHWx/zTzX3g/movh2fB0+0qJCeh/AaE53sadwLV2XtXRRTVKSRIpG
         cZQA==
X-Forwarded-Encrypted: i=1; AL+hErGT0qnciZog1aLTqXKfOKox2uWrZ9D2WvH5LJEFH7IY62KbLN2hJGW6KCN5xgPZWP+uBHEbMYc/ww==@kvack.org
X-Gm-Message-State: APuU4Z/LO0o2E0NgVNti3G/E0b/NQr0AoA2+kC1RzBbghkcbsplw5Kii
	SnmX8i7MK/nkD2/pQ/Ge2fz9Nk7lG3IdDJZHyYQKXFgvxp8aNLWS6zwkJ2/WLWLcN3OQMcucTw=
	=
X-Received: from wmil12.prod.google.com ([2002:a7b:c44c:0:b0:4a1:70b0:32e3])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:1389:b0:4af:83ad:8f70
 with SMTP id 5b1f17b1804b1-4bb88924f66mr828608135e9.35.1796263458377; Wed, 02
 Dec 2026 18:04:18 -0800 (PST)
Date: Thu,  3 Dec 2026 02:04:16 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.663.g77904e546d
Message-ID: <20261203020416.3569911-1-dmnk@google.com>
Subject: [PATCH] backing-file: enforce write seals and writable mapping in mmap
From: Dominik Maier <dmnk@google.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-mm@kvack.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: toqa6qegkg6u3ity8tkutrcpwb63x1fg
X-Rspamd-Queue-Id: 4A39120009
X-HE-Tag: 1796263460-429913
X-HE-Meta: U2FsdGVkX1/wVxGkmAO0wcFGWgU8F8lzbip062PB/5+jci9M0i9e2+smTo8IM+unZpIQKFOWld4gaUm3LcUJFjqBfUCxSgOfYq0e5YVC3jK45q7tFvI7BohwQGc4j5dUzvnJ1ANS711t+hi4Bc7aUZinTOpvEKJzgGT8k93mMK1eQHy7sV3ylG5HpbmHys7lAnao4ZqAwKa38+XSypmTtXBl4FTusHGl5bCzfde0qarVQF1rfzjVHv7yhS6mk6tYRHfqsa4OG7A8psmTuDeXLkJ2TT4onWni81TxdSv1E5K/+BCxdxdeRXbzbWymbwq2Ri1iQi5Pzu6zcbNa2KKl9GjUK7TTEXDl5zSFnU15rvVwlbSEz2Mn3ko/ge9QmJrivwmg/wVzA9RZLa8VzwNhD6YqglR6Cmf0GDgqwlaO6aAWH5C1bptVDdBwMlyv3yPznmsxVJ77vgFfYNh6H7VxzsOywt/bApGLSYAN+5/SwDTjWiweseNVA+Gk61JFtkx7BhDfhU4ngGTvwZMGe1o7ZjzKP8LHbDlzkf8eFmSsoWWNgF0/jmZzLaHnKh7yRXjH+0h/UyQMDt021XcGt9J2g6W6YTUZ1LwuWGT0HFWq5xh9wl4iXuQTNRKHaHjXZy0B/Rvo5pM1TpSKkmXbmMdspz1HKvFhFI0jw9leZnp6Rn0OF+8RKXeYPrrswDGddG4UHu1o7/Gijox2wmNOyug94f/QhHrSyno7QfdidVyaYoq3YYP/3SvUFbsmhA5ht2J1GJ1Moj8qKc/Am/BM7ZnRV1i9vWLG3yEcHZxfwuMQ4zZ6qtnPpasib3J0CYZAOZzMklQPruqhKScBaVVO4rjftyRyelgKMI5TJfUapDp2n9hEpr2mxtoEwi57hfBovOZ33JrgF5WW3IL6IsC0a9maifulaK8z2V6X80HhED4Wd1uio/5bQ3ga9tzRwpetzaBZfhsuosQFoooxOtRif2i
 1EJOfrZ3
 Pu+SSZJ6Z1ZVDe4bg0enspiznECBZVFA2O+TxRNBNevs4077TVGQKyeKc7ibFURgc445LwUbktyVzfNgMBfyzg9+ZrfSAx6uynn1bnnDm87zzSUsANsNWsRBkKtQuaW3Y9aBAEUzcbtdaoQg88PPrEHdTqYOt1JS91KAklQNdQ9LgAc0FiAtN5UnCfKwFLCtCJkH5vQcj0nHyxs78MLFlEx+WBBfiTZIbXAgdWCsw6u25ujWKQljTzOuKh5BTkKINvLvGD8iBEzyTgJrTrYhpNSEWceWyJrQzd7g3S84yQwIeLH5v+oYFMpr179zZfgPaUSMPz4pH3U7pvsjvPWk1atJP3OIkob0UtQ7fiPHz4P6CJU628IM5IE4W3SYD+2zXNbkXJ9i7+RDDIJRaVM6P+PoSpI9clN7/t9ud/i/Tq+arMU800JY/qeCV5r4yP8peUj76eDr8PABaJGW3kKAB93HJJf+R6Xoj8Ng9N4eijVd4vUEcrnj+c9ABUpdTX5cN3GlbTq0KjCDae6h4JvT1EOze8rCXRRWGsrpDcHk0t8oSjL8EoqlXcLayUZ7TT8HBg5of0ZFb2MjnIZrYCL84H36FB0WYOWOzpuHZMrRC1NxjDqQTAqzv+BncM7fAgMrgG00UADn+psLBZdF0h/9+2TB3jDKMQqiMkA+i1kPSTAJg1KRkTetujOmqJfj4qykU00iaQ3JIWegk7Bm+4gr2Y2Q+ZpjUWPXv7TeTK/jJAxLLKHPzZ087jRTb3lGU6MS6m0MFZ7LYG9JdTn+BqSkXxhDQmcu06NAgQABEqByC4JQ8BuKxjHd4xbwbKNL/POUxz+47B8U59cVi9PeK6RlG+QIaWtJu6/FKfp8Olp9ISnBRRpxVQJqPyuKJ0dEuRJhDHveX/cKWXyEf0gI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
mapping_map_writable() on the outer file before calling ->mmap(). When
backing_file_mmap() switches vma->vm_file onto a backing file, those
checks are never repeated on the underlying file or address_space.

Mapping a FUSE passthrough file backed by a write-sealed memfd
therefore bypasses F_SEAL_WRITE and F_SEAL_FUTURE_WRITE, granting
writable shared mappings over a write-sealed memfd or racing past
concurrent F_SEAL_WRITE additions.

Check memfd seals and FMODE_WRITE in backing_file_mmap() before
vma_set_file(), downgrade read-only shared backing mappings to match
do_mmap(), and re-validate seals while holding mapping_map_writable()
across vma_link_file() whenever ->mmap() swaps vma->vm_file.

Fixes: f567377e406c ("fs: factor out backing_file_mmap() helper")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM across shared writable, mprotect(), and concurrent F_SEAL_WRITE
passthrough mmap tests.

 fs/backing-file.c                 | 10 ++++++++++
 mm/internal.h                     |  5 +++++
 mm/vma.c                          | 20 ++++++++++++++++++--
 mm/vma_internal.h                 |  1 +
 tools/testing/vma/include/stubs.h | 11 +++++++++++
 5 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/fs/backing-file.c b/fs/backing-file.c
index c601b27..f0547d1 100644
--- a/fs/backing-file.c
+++ b/fs/backing-file.c
@@ -10,6 +10,7 @@
 
 #include <linux/fs.h>
 #include <linux/backing-file.h>
+#include <linux/memfd.h>
 #include <linux/splice.h>
 #include <linux/mm.h>
 #include <linux/security.h>
@@ -373,6 +374,7 @@ int backing_file_mmap(struct file *file, struct vm_area_struct *vma,
 		      struct backing_file_ctx *ctx)
 {
 	struct file *user_file = vma->vm_file;
+	vma_flags_t vma_flags = vma->flags;
 	int ret;
 
 	if (WARN_ON_ONCE(!(file->f_mode & FMODE_BACKING)))
@@ -385,6 +387,14 @@ int backing_file_mmap(struct file *file, struct vm_area_struct *vma,
 	if ((vma->vm_flags & VM_SHARED) && IS_APPEND(file_inode(file)))
 		return -EACCES;
 
+	if ((vma->vm_flags & (VM_SHARED | VM_WRITE)) == (VM_SHARED | VM_WRITE) &&
+	    !(file->f_mode & FMODE_WRITE))
+		return -EACCES;
+
+	ret = memfd_check_seals_mmap(file, &vma_flags);
+	if (ret)
+		return ret;
+
 	vma_set_file(vma, file);
 
 	scoped_with_creds(ctx->cred) {
diff --git a/mm/internal.h b/mm/internal.h
index 96cb55d..3a8bea6 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -279,6 +279,11 @@ static inline int mmap_file(struct file *file, struct vm_area_struct *vma)
 	return err;
 }
 
+static inline bool backing_file_is_readonly(const struct file *file)
+{
+	return (file->f_mode & (FMODE_BACKING | FMODE_WRITE)) == FMODE_BACKING;
+}
+
 /* unmap_vmas is in mm/memory.c */
 void unmap_vmas(struct mmu_gather *tlb, struct unmap_desc *unmap);
 
diff --git a/mm/vma.c b/mm/vma.c
index c82e930..7a240d0 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -2668,7 +2668,8 @@ static bool map_same_file(struct mmap_state *map)
 }
 
 static int __mmap_new_file_vma(struct mmap_state *map,
-			       struct vm_area_struct *vma)
+			       struct vm_area_struct *vma,
+			       bool *swapped_writable)
 {
 	struct vma_iterator *vmi = map->vmi;
 	int error;
@@ -2687,6 +2688,18 @@ static int __mmap_new_file_vma(struct mmap_state *map,
 	vma_clear_flags_mask(vma, VMA_LOCKED_MASK);
 	error = mmap_file(vma->vm_file, vma);
 	map->vm_file = vma->vm_file;
+	if (!error && vma->vm_file && !map_same_file(map)) {
+		if (backing_file_is_readonly(vma->vm_file) &&
+		    vma_is_shared_maywrite(vma))
+			vma_clear_flags(vma, VMA_MAYWRITE_BIT, VMA_SHARED_BIT);
+
+		error = memfd_check_seals_mmap(vma->vm_file, &vma->flags);
+		if (!error && vma_is_shared_maywrite(vma)) {
+			error = mapping_map_writable(vma->vm_file->f_mapping);
+			if (!error)
+				*swapped_writable = true;
+		}
+	}
 
 	if (error) {
 		UNMAP_STATE(unmap, vmi, vma, vma->vm_start, vma->vm_end,
@@ -2754,6 +2767,7 @@ static int __mmap_new_vma(struct mmap_state *map, struct vm_area_struct **vmap,
 {
 	const bool is_anon = map_is_anon(map);
 	struct vma_iterator *vmi = map->vmi;
+	bool swapped_writable = false;
 	int error = 0;
 	struct vm_area_struct *vma;
 
@@ -2782,7 +2796,7 @@ static int __mmap_new_vma(struct mmap_state *map, struct vm_area_struct **vmap,
 
 	/* Invoke callbacks. */
 	if (map->vm_file)
-		error = __mmap_new_file_vma(map, vma);
+		error = __mmap_new_file_vma(map, vma, &swapped_writable);
 	else if (!is_anon)
 		error = shmem_zero_setup(vma);
 
@@ -2799,6 +2813,8 @@ static int __mmap_new_vma(struct mmap_state *map, struct vm_area_struct **vmap,
 	vma_iter_store_new(vmi, vma);
 	map->mm->map_count++;
 	vma_link_file(vma, action->hide_from_rmap_until_complete);
+	if (swapped_writable)
+		mapping_unmap_writable(vma->vm_file->f_mapping);
 
 	/*
 	 * vma_merge_new_range() calls khugepaged_enter_vma() too, the below
diff --git a/mm/vma_internal.h b/mm/vma_internal.h
index 4f73f0a..71b552b 100644
--- a/mm/vma_internal.h
+++ b/mm/vma_internal.h
@@ -23,6 +23,7 @@
 #include <linux/khugepaged.h>
 #include <linux/list.h>
 #include <linux/maple_tree.h>
+#include <linux/memfd.h>
 #include <linux/mempolicy.h>
 #include <linux/mm.h>
 #include <linux/mm_inline.h>
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index 9f5b8e9..e15d903 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -441,6 +441,17 @@ static inline void mapping_unmap_writable(struct address_space *mapping)
 {
 }
 
+static inline bool backing_file_is_readonly(const struct file *file)
+{
+	return false;
+}
+
+static inline int memfd_check_seals_mmap(struct file *file,
+					 vma_flags_t *vma_flags_ptr)
+{
+	return 0;
+}
+
 static inline void flush_dcache_mmap_lock(struct address_space *mapping)
 {
 }

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1.911.g883d8bcb20-goog


