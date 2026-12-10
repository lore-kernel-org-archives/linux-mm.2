Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE6BE606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUNXtNDx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EVnIw4PD;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zduVobed;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Ab+pjNv
Received: by kanga.kvack.org (Postfix)
	id 81FF86B07B5; Thu, 10 Dec 2026 06:55:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F6896B07B7; Thu, 10 Dec 2026 06:55:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70CD46B07B8; Thu, 10 Dec 2026 06:55:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C3156B07B5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:55:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CD651140688
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:55:08 +0000 (UTC)
X-FDA: 85527917496.10.8DA12EA
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf27.hostedemail.com (Postfix) with ESMTP id C586A4000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:55:06 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=FUNXtNDx;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=EVnIw4PD;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=zduVobed;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1Ab+pjNv;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of clopez@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=clopez@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903707;
	b=Ld7ak6vg60GKz05DpolIBfObr4yBm6DEYMWVXOgOggyDRqmaA3u0+tNzCsatVszyXll+8a
	qd9PIWnYzMk3Jo8qnD/6q/9kdptoPOuKo/yECNDu8nYqfk38BSzokHpfuMPAcYRVuLOERo
	prf4BLI2apcM+riGpjNMboCNGJeTia4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=tZUv8BF4qvysmBqgCrAFwOyd9YujIbkLQHiumsa7zizeuT2tglWllRaQSw0RJk9lWfXmrg
	Z39HK44mFPXQbI3HqmoNNL+st/gHOHTEx5qHOZZPwLhZjZFDcwE0m2IV0M5pgWrAmv52zI
	vrcqaRDKJ/jOTJwNduVJxwvBqzHa0iA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=FUNXtNDx;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=EVnIw4PD;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=zduVobed;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1Ab+pjNv;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of clopez@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=clopez@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7DAF21F7D9;
	Thu, 10 Dec 2026 11:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796903705; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=FUNXtNDxsYXVphFvvgtrInTo+TtVvVe/5bkFPpHcdmUvfbgyT2Z5H1+LCX9mU4HCimy8Or
	CcMyDL0gT3TAzfDyYiAJi5ipUFguCeW1Nm/x8SXH0T106mJxNAAPRy4g1rhD1ZmFLgmzUt
	V53mLku6OpbZlFnb2Sc2BJIUplL0yRk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796903705;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=EVnIw4PDw4loMaJlY7ogW8GXV5NXeuaVG47VPNG16Ju1U19SV2IizZXUtS1OXiFZgfXCJJ
	4NHkwms6L335F4CQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796903704; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=zduVobedsffRqssN5D39JUFpJpU7qThkq15scHDNSnIr8qeH2/gCEP06+Ko0JEnQONkZE4
	A7nMnxtsXLgYHDwG62oB7XAgvxUqWcAr5g5Gq09wPHVNiaOe8zUjc+lXNzeCorHqBRWoTJ
	NjRMXwDvQypBDQWnMfNmKIobBioB9A0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796903704;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=1Ab+pjNvmU4VnK4C5/B1gKkcgPp/Gg74LI3WfLrqVSZ0wW2UjXsJrd4Bf7gpu1P+UdHju7
	3Kb++GSxerTkVcAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 74C4913527;
	Thu, 10 Dec 2026 11:55:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id l2r5AxeTGmuNWAAAD6G6ig
	(envelope-from <clopez@suse.de>); Thu, 10 Dec 2026 11:55:03 +0000
From: =?UTF-8?q?Carlos=20L=C3=B3pez?= <clopez@suse.de>
To: david@kernel.org,
	ljs@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Carlos=20L=C3=B3pez?= <clopez@suse.de>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Peter Feiner <pfeiner@google.com>
Subject: [PATCH v4] mm: avoid write faults on dirty shmem after unprotect
Date: Thu, 10 Dec 2026 12:50:09 +0100
Message-ID: <20261210115008.623294-3-clopez@suse.de>
X-Mailer: git-send-email 2.51.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Score: -12.30
X-Spam-Level: 
X-Stat-Signature: upnad8grqf7xdw1c3xab178ap9b6sbyw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C586A4000E
X-HE-Tag: 1796903706-312625
X-HE-Meta: U2FsdGVkX1/l17C/wpryCAaeTcg1JAK+t0tJOR6YqUIRLFGGEYLIaip4HUjev0KQNUpiPNdxQX6mKE6l9Q0rOUaC+qhXN8GnAFtZGSY3T/SF/a5V682nPV+J+aEk5KQyg8x7fvla/LOzccN6o5JexS135aqJQ+gCSpQvgZHsf2JhLeOBu+XFp/t8jcnMiBukMaX/nXC8uxgOeK19OJ8uxyUGDaMPpD9eyijbw+1aAuXJeht6H+FWKhe/Td/4lL+rII4vh9HDP33QhWBDMb+2VYbHEkSdX3bqiefiZJyoDIakRFRLUFyILBp/sgor414UToVRN5Azibkf4fn1ejPhUKOYd2h9ra7sImwLL+QIhU7vc2OKh8h5yb/UxLdS044UUsQ/zcNEkTU2K8b58Xv0EPxjo/pPqgV1jcdqS5e8KaLRRLNM6ExQCl8WAo7HmW16rfH1r5Pvi0ONUxyL2Zp+1znnCElMnLngY99PQzbIKbYXqlxJC3scXtimeJgEPRRwd4sbDPDE6+VRgbDcZ1incy5UgdBRJGEhn6hHkpQE2xTf7hWRs3gJzfp+UsjReWwXuZN7dX4nanLiEdld5JKZRSneUvzkss0IZKkNE0/BOpIqZhLx5SLKWYcVbUZqJbF+0wyZRBuLw3zXbYBy8Yv7/A93c7WDmBnkgMbXfWKJ0ktZfSfi/h32GzKa1CAkddnJyiXQ/1xbq4kyLEuD/L8adbUcBXnAhtf7PzIWGh5zZ9h0D2Zf2wrzzRNsYUOi0Zu8Uhu4pxFv+RTI8eR/wzox4+0T37FVZwy0N3O7QGUlzrESRDq1yN3xuP2OR2Xv3aOez2vbv4afAC+Y7hFliARi1iTexVP3U+a1Iglwdg4TitGK0BYIgUgbf/3gEq5rxNgdL2JghBagg7gnZY16MLHyjC06gYkqqSOc9p62ZD0BpJj7bgYo+q/VAXN6ToIBy1hMVCM6rwmzK5E885PHGAz
 qdjHy9N1
 yKV47ZtPhWdcWyNP7g+M2lszmPIEjRvarTBQEH7q6GDjXXPz6tsovQlZgTBwfdCFamFvf0SG+jxzI+cv5mo5C2kH/Qvhuwyq9/Hz+bu9ZFfwZAkmafH5C3I81BEkhcABaeOR5PSGI2PiyGN8fTBLwg0CxP7eHY+A3ZP4/zJ9tEJQbFEgC+v5Rk3Q/Mh+FyJJXkq4mdNbFjplRcn8zaRNrvuoWACM/4/W8sR9VI73fNMI4wCVuu9uDjtx0AzvoROZijG7XVwgJPMULzgXKF8b+XHor5g5g0KX68YYSAGQnWNW4cYMxRTjMDqXa0CK/usFxmlS7LK07+8ZSxyw9pDJL6gBKEjN8vki4cAtTgbrcDa4LVqsYVbOn0gbmqL+x7fdYdF0F38LZ29KVcTvZk9DNG+UFlFoWxf/NEMIa9pTuZAzzccw4rU7H+jh98QwSVnSARH7O1plEBAhM2/4whgt8lMitF8Ss3keXS+Ta3yMsH9yZ3+3ilBll4/CeGxIRewi/tnVDFQFYsOrEaz37KAk4ILI2o1C+6uiscz4gUGPsSmS+T/fBF5hq53JBc+iu6tbDNlzI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When UFFDIO_WRITEPROTECT unprotects a dirty shmem range, its pages
should become writable right away, as intended by commit 931298e103c2
("mm/userfaultfd: rely on vma->vm_page_prot in uffd_wp_range()").
Instead they stay read-only, and the next write to each of them faults.
The same happens when mprotect() restores PROT_WRITE after a soft-dirty
reset via clear_refs, and on NUMA hinting faults.

This is because vma_wants_manual_pte_write_upgrade() returns false for
these mappings, so MM_CP_TRY_CHANGE_WRITABLE is never set. It calls
vma_wants_writenotify(), which compares vma->vm_page_prot with the
protection derived from the VMA flags, and the two never match once
writenotify has cleared the write bit.

The comparison was meant to catch protection bits from a driver's
->mmap() that pgprot_modify() would drop. Since the fixes commit below,
vma_set_page_prot() applies pgprot_modify() before the check, so the
comparison only fails in the case above. Remove it.

Unprotecting 1 GiB of dirty shmem with UFFDIO_WRITEPROTECT and then
writing it, in a VM (median of 5 boots, 10 runs each):

                 unprotect   write    faults
  before           3.7 ms   157.4 ms  262144
  after            6.1 ms     5.5 ms       0

Fixes: 64e455079e1b ("mm: softdirty: enable write notifications on VMAs after VM_SOFTDIRTY cleared")
Link: https://lore.kernel.org/r/20261112142039.907090-3-clopez@suse.de
Signed-off-by: Carlos López <clopez@suse.de>
---
v4:
- Split out of the KVM series (David) [1].
- Remove comparison instead of passing the recomputed protection
  (Lorenzo).
- Describe the userspace cases and add before/after numbers (David).

Benchmark: dirty a 1 GiB memfd, write-protect with UFFDIO_WRITEPROTECT,
time the unprotect, then time rewriting it and count faults. Patched
and unpatched kernels are booted alternately with pinned vCPUs. The
same test with soft-dirty and mprotect() gives similar numbers. Private
anonymous memory, as a control, is unchanged. Unprotect is slower
because change_protection() now makes all dirty PTEs writable.

[1] https://lore.kernel.org/r/91f70794-470e-4d37-bd84-023e832f36ea@kernel.org

 mm/mmap.c                       | 2 +-
 mm/vma.c                        | 8 +-------
 mm/vma.h                        | 4 ++--
 tools/testing/vma/include/dup.h | 4 ++--
 4 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..7d2b8086f82a 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -84,7 +84,7 @@ void vma_set_page_prot(struct vm_area_struct *vma)
 	pgprot_t vm_page_prot;
 
 	vm_page_prot = vma_pgprot_modify(vma->vm_page_prot, vma_flags);
-	if (vma_wants_writenotify(vma, vm_page_prot)) {
+	if (vma_wants_writenotify(vma)) {
 		vma_flags_clear(&vma_flags, VMA_SHARED_BIT);
 		vm_page_prot = vma_pgprot_modify(vm_page_prot, vma_flags);
 	}
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b11a..f2f4254b1a98 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -2280,7 +2280,7 @@ bool vma_needs_dirty_tracking(struct vm_area_struct *vma)
  * to the private version (using protection_map[] without the
  * VM_SHARED bit).
  */
-bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
+bool vma_wants_writenotify(struct vm_area_struct *vma)
 {
 	/* If it was private or non-writable, the write bit is already clear */
 	if (!vma_is_shared_writable(vma))
@@ -2290,12 +2290,6 @@ bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
 	if (vm_ops_needs_writenotify(vma->vm_ops))
 		return true;
 
-	/* The open routine did something to the protections that pgprot_modify
-	 * won't preserve? */
-	if (pgprot_val(vm_page_prot) !=
-	    pgprot_val(vma_pgprot_modify(vm_page_prot, vma->flags)))
-		return false;
-
 	/*
 	 * Do we need to track softdirty? hugetlb does not support softdirty
 	 * tracking yet.
diff --git a/mm/vma.h b/mm/vma.h
index 3fc3b47a954b..4c9b5208cb18 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -568,7 +568,7 @@ struct vm_area_struct *copy_vma(struct vm_area_struct **vmap,
 struct anon_vma *find_mergeable_anon_vma(struct vm_area_struct *vma);
 
 bool vma_needs_dirty_tracking(struct vm_area_struct *vma);
-bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot);
+bool vma_wants_writenotify(struct vm_area_struct *vma);
 
 int mm_take_all_locks(struct mm_struct *mm);
 void mm_drop_all_locks(struct mm_struct *mm);
@@ -598,7 +598,7 @@ static inline bool vma_wants_manual_pte_write_upgrade(struct vm_area_struct *vma
 	 * permissions as we properly have to handle COW.
 	 */
 	if (vma->vm_flags & VM_SHARED)
-		return vma_wants_writenotify(vma, vma->vm_page_prot);
+		return vma_wants_writenotify(vma);
 	return !!(vma->vm_flags & VM_WRITE);
 }
 
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index dc4927d26296..806132565de8 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -1484,7 +1484,7 @@ struct vm_area_struct *vma_iter_next_range(struct vma_iterator *vmi)
 	return mas_next_range(&vmi->mas, ULONG_MAX);
 }
 
-bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot);
+bool vma_wants_writenotify(struct vm_area_struct *vma);
 
 /* Update vma->vm_page_prot to reflect vma->vm_flags. */
 static inline void vma_set_page_prot(struct vm_area_struct *vma)
@@ -1495,7 +1495,7 @@ static inline void vma_set_page_prot(struct vm_area_struct *vma)
 	/* testing: we inline vm_pgprot_modify() to avoid clash with vma.h. */
 	vm_page_prot = pgprot_modify(vma->vm_page_prot, vm_get_page_prot(vm_flags));
 
-	if (vma_wants_writenotify(vma, vm_page_prot)) {
+	if (vma_wants_writenotify(vma)) {
 		vm_flags &= ~VM_SHARED;
 		/* testing: we inline vm_pgprot_modify() to avoid clash with vma.h. */
 		vm_page_prot = pgprot_modify(vm_page_prot, vm_get_page_prot(vm_flags));
-- 
2.51.3


