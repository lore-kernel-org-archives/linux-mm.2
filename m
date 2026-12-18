Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A52D6606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnYH91e4
Received: by kanga.kvack.org (Postfix)
	id 3463B6B05C8; Fri, 18 Dec 2026 06:25:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D0146B05CC; Fri, 18 Dec 2026 06:25:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BE4C6B05CD; Fri, 18 Dec 2026 06:25:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE6826B05C8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:25:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 72704406A4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:25:32 +0000 (UTC)
X-FDA: 85556873304.30.A993119
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 9935E1A0019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:25:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VnYH91e4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797593130;
	b=YQI2TWFrcVN0l8D0V30HXv24xghmioYRxGyLBkVxCMDk+3JMMqJepiteW3hf94+K2Pm/N5
	ASNtqesVxshXkFtuzWf4nbE5c13tw3JaIzwX+kvRL4x7ZtxdjA27Y9ir4zbGlwhup5pJwD
	n6nh4JbP9E8QSsrypVtqI4zNW6cgG5c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797593130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=wDOgMWZTdZl1oIeTPOiFFV75HX05QK0QwSAyvMf38cU=;
	b=oWYA2I8cwXT1atzeclHJjlBLL1aaFsvVneU9IJCpOvRdnhWzG0Sz1YEtqxEF4HkEpO9VWG
	QlsJF5D3bAYqsA2AgHP70zqLzOR4RK4fxhU7xpOWJy02HO77SWVbV/n0s91cpiz0nxVunx
	mxXGPwCg5gMS75jT8bLlYU8S3W+OKQE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VnYH91e4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB53060F8C;
	Fri, 18 Dec 2026 11:25:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55ABA1F000D9;
	Fri, 18 Dec 2026 11:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593129;
	bh=wDOgMWZTdZl1oIeTPOiFFV75HX05QK0QwSAyvMf38cU=;
	h=From:Date:Subject:To:Cc;
	b=VnYH91e4R0tLwNmh3aXtzw1Tu41QSZvPnmV/IS4HOFijnXbckhunInSRICFvZUS5U
	 aA8hdq6DQZRxG6/XBD22ynq7c2RxQcdmCkXAIqZ8QxHEHBEazNMHK3vyV+/klmxDbw
	 EUlHNmH3HYQjXU9BVyleykqvzuO0c3TsuOkAtuyfDihtt0nvdHWIAVDPL9QZdPwiZP
	 Nv3McVDpoWqIFZ6DK1DCNAwDfp+YnUVzmLb4ix98rhZwNexU8DurPcYtAlndWxfEXp
	 IiYFh1PALCoebrPQu0RfKoc9Lp43g0FltJbMTGMDrvqdfdvYNPfDQ6E7THeNvbWGUx
	 n09l3HLMd5/ug==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Fri, 18 Dec 2026 11:25:24 +0000
Subject: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6CMBBA0as0s2YMUwpGVtzDsGjoFCYKbVolG
 MLdjRzA7V+8v0PmJJyhVTskXiVLWKBVulAwTHYZGcVBq0CXuiFNDXrZ0L0jzrONGMfgPQ66trf
 SUF0ZB4WCmNjLdqL3vlAwSX6F9DkfK/3qX24lJKzcdSBjLVWm7B6cFn5eQhqhP47jC+Payiq1A
 AAA
X-Change-ID: 20261216-fix-dup-mmap-pgoff-c25a9041534d
To: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, ljs@kernel.org, Manas <manas@hacktron.ai>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5074; i=ljs@kernel.org;
 h=from:subject:message-id; bh=tRZzA1c3U90qpk7cUZrCYh7/GYDFcPXVomn+EicUGhc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJVJdTEjsUv2P3obL65i+K5r9NmzWXVOyl4kndt4DLvH
 R7zudlKO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCREgtGhtM3zBdfUc4L5HZ9
 smJSQGbD+as3Q263LlovtUnxoely8UpGhsusf/hcdm7qzJzEvbR0rVXvCofsSYIrzpuJbpHXjuH
 LYwMA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Queue-Id: 9935E1A0019
X-Stat-Signature: s9dgbpur1zo879rwh7z7hg6a7rohwxwg
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797593130-841436
X-HE-Meta: U2FsdGVkX19EqGnNafm6boJpfKVLhEyC3s9RKNbNPufGz7iyuwKExZkq6rdjx2tRsrQoAuhVjzK0TchrhkEQkCienS+K5ZHrSCSaxuHjV3Nz9jA6yuLAM6BGipyBkYZR1rFa6iqBrYInhGkfz9NLp6HZN6Z2lX6fSFq0bkiTR+BKlV2CNGApnuDsq8S5WBild+GwBGkTeKAOy7yjILa6jYKbxsdevkyKPNj80zx27E+1pq9u8TTIJVfMTBZtdmJR839u6L+p2xe+R2eDGYB2dKhfB0A3JgB7mbhX9LMLwKe9FFZMQGIO1jp0HPX038MVcLYETCGNRce8e+JfBXRFV07+LkLdFTiqinwQ4gzYYtw7Y9Y0vg7mfbdIjcj9ngAkEl3fFzmH5vc+3oNSUOqu4+Eq5f98AK43Q8gpBSfRi+UwOQdeLHADpV96HxUn8reTk/A+ApMO1y+FBBuevOv3u44ix7Dc7/NwtmUOgudjkbZzHPKkMGu+FnR3DasznFm040GP+Du+pvCX++JOqn50ctCEC2Q8+t4mDe6hzmKh4qQpscwQFVF4sQGraPHWrqTlj5LUv+oTxK+4epfQxbTSVny+voD6QGLR/+Thcy/iReDPlRDZMTO+kGjMCjAg7Ol0WQYRpaqo3uhrgYXQcpzokNMBMhNVfKHjrdkMeV9K0Gq9Xry+BW5fYBaOhiyDdD8vRx3U2yX39YMNax6fW1PcmxMwI3put6+1ZF8unt3GIYYG2B7kBD4rIZhIoC8wgIfJQfC4PM/qqKVaBCnlrLQ4DNpE+EoUt8EQUEC82YltBDhNhjlTL+P+vZBsEPcqOVoLjxawsAnMhtyKv3TuypP/pdKvMbNnFFhv8QbtDTOAkH8Ju3EUNyJ24GfFsnlsboDctd09M6tOrZl/wt1aXBIewu02tGi8StPCkQnvHMYoA1h9mFHOEcE9dhbRl2RS+IGpBAaj+9kaAdVVZDgABRj
 kSv0d3XJ
 S7lMjEO1l2Hh9bRhOXHjDlOyT+vY/T0sKYwnFtbH8nvJwosUdO1YE7FfgGLvuNGsnwM82OLZaL3Y77hLqDyX0G6hVomb/ljBKtseoKysZmKXcsTVjM55c8e1vKikSsRZg5cldX6E6etWe6DR5XfPJGLtXyJJRnsoL6cChS+GFV8ACou1KEse0ZlOMSmJjMuQ0BtAQJQ4nHr7KbN+h1sPI6YL/t4BGwnU6P6iGx6GaqK8Yk3zbUeXrxSTvK7RyQcAXCk1Z5mH/Fb0HkBbGJ1e6ge/p3M9CctFPFNlFog1YMgzvxPOE7VjYWBRgJc5SG1MK01sbm00D4A7/ffmyfDLhfelSRgpCzulXAIDDvVktBDxbicRIxq1I8XV+AfAJ1wYAOFvdwpNDOkdtexpynd3qz0PJSUQiKtBtq7Lxx/tk7kURCjeh1Jbe8Fb3DglkgwTiSmLeiKh3pN6m7F6QRjyUfh3jPvuWe0bsu68ogXCCy30VrAJYgAl9M7x/faaZKjj75h7VuJRu4iVl6PHxClwHP0dp7lK0ChhHit3sIJtyNgKpeZPLHQpT8DZDR6bvRRyzuYwffcYaheXgjOU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
child, leaving it unfaulted, but retains the parent's page offsets.

If the parent VMA was faulted in and then mremap()'d, this violates the
invariant that an unfaulted anonymous VMA has page offset equal to
vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
should the child VMA subsequently be split.

Reset the page offsets when clearing the anon rmap.

Since this operation is repeated in a number of places, introduce
vma_reset_anon_pgoff() to abstract it.

Note that in each case, if the VMA is file-backed, the page offset must
remain the same. Only pure anonymous VMAs have their page offset reset. The
anonymous page offset, however, is updated each time.

MAP_PRIVATE file-backed mappings also retain their page offset, as this
indexes the file whilst the anonymous page offset indexes into CoW'd pages.

Despite my best efforts there are still 'special' VMAs - that is VDSO,
VVAR, etc. - these have no file, but are not anonymous, and thus correctly
retain their page offset.

Add a check asserting that no VMA undergoing reset has an anonymous reverse
mapping - as resetting a VMA which has folios pointing to it would be
incorrect.

Since MAP_PRIVATE-/dev/zero is now fully anonymous there is no need for a
separate vma->vm_file check.

Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
Reported-by: Manas <manas@hacktron.ai>
Cc: stable@vger.kernel.org  # 7.3.x needs !vma->vm_file check in vma_reset_anon_pgoff()
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags (thanks!) - however dropped Gregory's Tested-by due to
  fix-up.
* Only update vma->vm_pgoff if anonymous as per Gregory, Sashiko.
* Abstract VMA page offset reset in vma_reset_anon_pgoff() as per David.
* Add vma_has_anon_rmap() check.

v1:
https://lore.kernel.org/r/20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org
---
 mm/mmap.c   |  1 +
 mm/mremap.c |  6 +-----
 mm/vma.c    |  6 +-----
 mm/vma.h    | 15 +++++++++++++++
 4 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..a474eb76858b 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1772,6 +1772,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			 * don't copy pages for the current vma.
 			 */
 			tmp->anon_vma = NULL;
+			vma_reset_anon_pgoff(tmp);
 		} else if (anon_vma_fork(tmp, mpnt))
 			goto fail_nomem_anon_vma_fork;
 
diff --git a/mm/mremap.c b/mm/mremap.c
index 70b7264aa6bf..932d8e3fc054 100644
--- a/mm/mremap.c
+++ b/mm/mremap.c
@@ -1377,17 +1377,13 @@ static void dontunmap_complete(struct vma_remap_struct *vrm,
 	 * page table has been moved.
 	 */
 	if (start == old_start && end == old_end) {
-		const pgoff_t pgoff_unfaulted = vma->vm_start >> PAGE_SHIFT;
-
 		unlink_anon_vmas(vma);
 		/*
 		 * The VMA is now unfaulted and it is an invariant that
 		 * unfaulted anonymous VMAs have page offset equal to
 		 * vma->vm_start >> PAGE_SHIFT.
 		 */
-		vma_set_anon_pgoff(vma, pgoff_unfaulted);
-		if (vma_is_anonymous(vma) && !vma->vm_file)
-			vma_set_pgoff(vma, pgoff_unfaulted);
+		vma_reset_anon_pgoff(vma);
 	}
 }
 
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b11a..06d0c84e0b79 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3665,11 +3665,7 @@ int insert_vm_struct(struct mm_struct *mm, struct vm_area_struct *vma)
 	 * using the existing file pgoff checks and manipulations.
 	 * Similarly in do_mmap and in do_brk_flags.
 	 */
-	if (vma_is_anonymous(vma)) {
-		WARN_ON_ONCE(vma_has_anon_rmap(vma));
-		vma_set_pgoff(vma, vma->vm_start >> PAGE_SHIFT);
-	}
-	vma_set_anon_pgoff(vma, vma->vm_start >> PAGE_SHIFT);
+	vma_reset_anon_pgoff(vma);
 
 	if (vma_link(mm, vma)) {
 		if (vma_test(vma, VMA_ACCOUNT_BIT))
diff --git a/mm/vma.h b/mm/vma.h
index 3fc3b47a954b..c68e2b691a6c 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -348,6 +348,21 @@ static inline void vma_sub_pgoff(struct vm_area_struct *vma, pgoff_t delta)
 	vma_set_anon_pgoff(vma, vma_start_anon_pgoff(vma) - delta);
 }
 
+/**
+ * vma_reset_anon_pgoff() - Reset the anonymous page offset of a VMA to its page
+ * offset within the address space.
+ * @vma: The VMA to reset.
+ */
+static inline void vma_reset_anon_pgoff(struct vm_area_struct *vma)
+{
+	const pgoff_t anon_pgoff = vma->vm_start >> PAGE_SHIFT;
+
+	VM_WARN_ON_ONCE(vma_has_anon_rmap(vma));
+	if (vma_is_anonymous(vma))
+		vma_set_pgoff(vma, anon_pgoff);
+	vma_set_anon_pgoff(vma, anon_pgoff);
+}
+
 #define VMG_STATE(name, mm_, vmi_, start_, end_, vma_flags_, pgoff_, anon_pgoff_) \
 	struct vma_merge_struct name = {					  \
 		.mm = mm_,							  \

---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261216-fix-dup-mmap-pgoff-c25a9041534d

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


