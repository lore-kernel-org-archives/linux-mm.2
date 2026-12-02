Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A1F6606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DahPVmd5
Received: by kanga.kvack.org (Postfix)
	id EF7046B062A; Wed,  2 Dec 2026 08:26:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECEFD6B062B; Wed,  2 Dec 2026 08:26:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0AFF6B062C; Wed,  2 Dec 2026 08:26:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C19BD6B062A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:26:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DD6BD402FD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:16:27 +0000 (UTC)
X-FDA: 85499092014.24.AC83311
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	by imf13.hostedemail.com (Postfix) with ESMTP id 163252000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:16:24 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=DahPVmd5;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf13.hostedemail.com: domain of shawnq1@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=shawnq1@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796217386;
	b=RPxAXouU05GJ5VtDRob4H3JI/WCVhehkjFUdVsElly6b36sDlt1liAp3p3HJjZ0TF06RX9
	HunQ74gfw5VZMaR26vd48HNssV02i4+xVwClXG+4AScFUdEYLlNI6QQ77gUy5YYHUD+4ea
	wSdC2ZljlNRwF9MYXJ+48WpRYikg4N0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796217386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=CS3KV4WwDiiH1ehzrDJtjAQEmnoQ6sWaFsHnvUiMZQE=;
	b=xyDei2IJKCtcxq/vuaOj1nomwBTR9M+uVWRo3MDwKixX9BKYLVnkcB+2aKF4hRclUttu8/
	X2LrCvOIHYmSVA1PwXLGMxZa+/FF3OUBfmd2YfS5dmH6osoK+/ODIyhV0Kj+wJZVkNWnuw
	u1m3xQuClEbDySYrPJbFGk9H8q+gFXM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=DahPVmd5;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf13.hostedemail.com: domain of shawnq1@163.com designates 117.135.210.3 as permitted sender) smtp.mailfrom=shawnq1@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=CS
	3KV4WwDiiH1ehzrDJtjAQEmnoQ6sWaFsHnvUiMZQE=; b=DahPVmd5/pYRbOUNAK
	YB5/KWWfE3UUEqak0TAoStfb/ab+FLpWrMZYT8AmPZhM65mXbadR+2ncIDQPfoVI
	cp8zZUIYp3hvrV6cY/QLAB9BwlDSW6S1LyDeobZcAOJTDLmBMwfQlpEKd3aS25Fj
	7i0dqc/CmD+zf/JOv54quN5y4=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDn12kQGhBrerl3Lw--.42153S2;
	Wed, 02 Dec 2026 21:16:00 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: akpm@linux-foundation.org,
	rppt@kernel.org,
	peterx@redhat.com
Cc: linux-mm@kvack.org
Subject: [PATCH] mm/userfaultfd: validate context for range operations
Date: Wed,  2 Dec 2026 13:16:00 +0000
Message-Id: <20261202131600.3164107-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn12kQGhBrerl3Lw--.42153S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryfCF45uF4kGFyUuw4rZrb_yoWrtF43pF
	1vkw45Xw42qF13Xas3Za1jv34ruw18Krn8Gr1DX3WFvr43ta90gF4xtw4FkrZYvFZ7Jrya
	va1jywn8Ww45uwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzYL9UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hFpd2sQGhElhgAA3u
X-Rspamd-Queue-Id: 163252000D
X-Stat-Signature: riiokwpzw3ohd1e6x5rezskj8a3oddum
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796217384-668020
X-HE-Meta: U2FsdGVkX18/WhjhQNmJ/1tLsQwCsor+UckOdB8uuEuPnPW/VaB4m0HkQ24UUuH8W0MB8h2uJWCrV7WbBUYh9EwKnnPYmTJ4TtJuEWg+BP6SRJsuI7uP51gUS7u3r1C4DOdNk5SVIcO+t/tyPu0IDVja6KnR8hbTYQ6HxTt5h/WbUjJvGMdDbpIOaXotFxSOpQN19Hn8roxlghxhEsP98G8qIJ4H+YDgLiEXhK+jkHC1535sZ5uqVCiLhYjVQZz0HV0q6LDOwa7YEkGZjHD5rh8LC2hgb20nwFmquZVjlkGo9Yo3jfCnJKYyJY7Ff/2yryIVaYtyrUtrUhP8AK2RcxNKKLu7BvwLF9n9ovPqGYpUq57cHvnpHncd6DZWTYUyG2kI35aZKZRZRWSNn1rOLJWrS1xtYKk9euc9tsMGGXYBGhikYVh5c9MHz6qpiT4FVJmu4698Kf/wX3CR0gDIn5mJ7Hc0uE8Bs4whnGUJJ5aLUB3LvdPr283ILwoQMpdbZVJXhtE2HCOFvWuTgNHZliLU4DTTqIetyHffXUnuUQ0wJadgUn6k9k2/aDzp2W+ivQizi3Fne807OslpkbICzM0TiisMi4sM2TIRczcy8yaxZPR/vpPPqbK6BgHUsvlK0xSlK6pEk7HTkhFuBtUHid4RGb/9QjOgv24dyUMuOsKS6dVbYIXo5oCVCEiLXcmAlbM1AYD+m8emuYWlLhHOz2zZEhXrdNgZkaWnab3CKOSdL/rlCxVO4CI5n4KjJcYjQ8cZAvtaLScsv8Ki2iG0XrGYTM/u+RYx/ecp0ZZ8wxcUUhdCLgGahGNFGGcjGI5gsW+9SjWCSn+TrKauKB/QUEQWHekR0tDcRGnkDmXHpeHTOjt18nWeusPfurh8c+j8BLdA+hU0bbvwdlYjohPjs6mPLzan58q0lNJtP97b74DroWOnyQs1HmFrAI0PCyiPBsU6Qznv9spKFTiXI4y
 8uSGTWTR
 BLiDeD/WP0OTPWF+7q4PKVCU9bqhmAFqyr/V5EcsMOlKFKseld+YeE1BmbiH47++K/eDAoCPENJ8eRF6X3G5ZcRfC7ZT0u7VSIWuO8pdJ5DUPnrgsOC0TxOYVvuk9FDnBkN90rBImgPCyTSfL1pSE29f8ekdz/DYt6Le011lpihk11AnQITKZGR0pjwGTJUwMG/T4SREBCG4SWm/UZeQk3SJ1TxJZLvChfE/rY3TG1r2PKUiiT6iQdcIblhxLz4fMBGK/3EsAjE3wst5X0OpOwodpN75AcqnVb1omL46spYV8C2QuqDxv0X0xY08b5nD840jghsiDCnP8opli8uie7AzGdKiP/SxdLxl96W98qM2QJ3t8e2WX7NhzI1QR/EJ9RqduVljZIWreSevw7Hqp9srrvi3HeimIoIvs2XFYZMnDhNNux20tmyGySEvwGnKIVoe4Em2vahDq8CTq9NTSRNeM0I5x9AdWqrIgEG3yLGc0yjM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

userfaultfd range operations locate destination VMAs through ctx->mm, but
they do not consistently verify that the VMA is registered through the
context issuing the operation. A fill or protection operation can therefore
cross the VMA's context boundary and can route a fault wakeup through a
different context.

Require an exact context match in the shared fill validation and in the
write-protect and read-write-protect range walks. Keep the same validation
on the hugetlb fill retry path.

HEAD commit:    693c2e04e3f1d4c59af236e1211b7b8cb165a790
git tree:       c2ddff65ad678839e4004d5e4f7f5d28aadd0e80
source version: Linux 7.4.0-rc5
architecture:   x86-64
compiler:       gcc 11.4.0, GNU ld 2.38

The issue reproduces on Linux 7.4.0-rc4 at commit
7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, with git tree
194227446ae61b4971eea1b7bed06856fe3cc477. The affected code is present in
the HEAD revision above. The patch was built and tested on that revision.

A source reproducer and positive/control results are available for private
review.

Fixes: 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory externalization")
Fixes: ffd05793963a ("userfaultfd: wp: support write protection for userfault vma range")
Fixes: 6eab8f2cc646 ("userfaultfd: add UFFDIO_REGISTER_MODE_RWP and UFFDIO_RWPROTECT plumbing")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 mm/userfaultfd.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b65..aeaa88d559e36 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -88,18 +88,20 @@ static const struct vm_uffd_ops *vma_uffd_ops(struct vm_area_struct *vma)
 }
 
 static __always_inline
-bool validate_dst_vma(struct vm_area_struct *dst_vma, unsigned long dst_end)
+bool validate_dst_vma(struct userfaultfd_ctx *ctx,
+		      struct vm_area_struct *dst_vma, unsigned long dst_end)
 {
 	/* Make sure that the dst range is fully within dst_vma. */
 	if (dst_end > dst_vma->vm_end)
 		return false;
 
 	/*
-	 * Check the vma is registered in uffd, this is required to
-	 * enforce the VM_MAYWRITE check done at uffd registration
-	 * time.
+	 * The vma must be registered with this userfaultfd. Besides
+	 * enforcing the VM_MAYWRITE check done at registration time,
+	 * this ensures that faults are delivered to the context that
+	 * resolves them.
 	 */
-	if (!dst_vma->vm_userfaultfd_ctx.ctx)
+	if (dst_vma->vm_userfaultfd_ctx.ctx != ctx)
 		return false;
 
 	return true;
@@ -163,14 +165,15 @@ static struct vm_area_struct *uffd_lock_vma(struct mm_struct *mm,
 	return vma;
 }
 
-static struct vm_area_struct *uffd_mfill_lock(struct mm_struct *dst_mm,
+static struct vm_area_struct *uffd_mfill_lock(struct userfaultfd_ctx *ctx,
 					      unsigned long dst_start,
 					      unsigned long len)
 {
 	struct vm_area_struct *dst_vma;
 
-	dst_vma = uffd_lock_vma(dst_mm, dst_start);
-	if (IS_ERR(dst_vma) || validate_dst_vma(dst_vma, dst_start + len))
+	dst_vma = uffd_lock_vma(ctx->mm, dst_start);
+	if (IS_ERR(dst_vma) ||
+	    validate_dst_vma(ctx, dst_vma, dst_start + len))
 		return dst_vma;
 
 	vma_end_read(dst_vma);
@@ -204,7 +207,7 @@ static int mfill_get_vma(struct mfill_state *state)
 	 * Make sure the vma is not shared, that the dst range is
 	 * both valid and fully within a single existing vma.
 	 */
-	dst_vma = uffd_mfill_lock(ctx->mm, state->dst_start, state->len);
+	dst_vma = uffd_mfill_lock(ctx, state->dst_start, state->len);
 	if (IS_ERR(dst_vma))
 		return PTR_ERR(dst_vma);
 
@@ -800,7 +803,7 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 	 * retry, dst_vma will be set to NULL and we must lookup again.
 	 */
 	if (!dst_vma) {
-		dst_vma = uffd_mfill_lock(dst_mm, dst_start, len);
+		dst_vma = uffd_mfill_lock(ctx, dst_start, len);
 		if (IS_ERR(dst_vma)) {
 			err = PTR_ERR(dst_vma);
 			goto out;
@@ -1115,7 +1118,8 @@ static int mwriteprotect_range(struct userfaultfd_ctx *ctx, unsigned long start,
 	 */
 	err = -ENOENT;
 	for_each_vma_range(vmi, dst_vma, end) {
-		if (!userfaultfd_wp(dst_vma))
+		if (!userfaultfd_wp(dst_vma) ||
+		    dst_vma->vm_userfaultfd_ctx.ctx != ctx)
 			goto out_unlock;
 
 		if (vma_is_hugetlb(dst_vma)) {
@@ -1177,7 +1181,8 @@ int mrwprotect_range(struct userfaultfd_ctx *ctx, unsigned long start,
 	 * process with only a prefix of the range re-protected.
 	 */
 	for_each_vma_range(vmi, dst_vma, end) {
-		if (!userfaultfd_rwp(dst_vma))
+		if (!userfaultfd_rwp(dst_vma) ||
+		    dst_vma->vm_userfaultfd_ctx.ctx != ctx)
 			return -ENOENT;
 
 		if (vma_is_hugetlb(dst_vma)) {
-- 
2.34.1



