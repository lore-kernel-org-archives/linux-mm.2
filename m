Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1886B606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/scKT1z
Received: by kanga.kvack.org (Postfix)
	id 1E6EC6B05B2; Sun, 29 Nov 2026 22:21:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 171426B05B3; Sun, 29 Nov 2026 22:21:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 038306B05B4; Sun, 29 Nov 2026 22:21:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B21106B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:21:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1738DA091B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:21:00 +0000 (UTC)
X-FDA: 85490333880.08.C9A1B9B
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	by imf16.hostedemail.com (Postfix) with ESMTP id 49009180003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:20:58 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Y/scKT1z";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of pocj8ur4in@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=pocj8ur4in@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796008858;
	b=4lLN4B19Y+WTJRPd0eIdz9UT2UkCH18BbHzNKqCLpG58L+wr/YlfmBgYKAuc/mHouPdLPq
	7ZznaSKsVvaUeMqJXQowSzTI0gu81Lg8xWdiXYK2O8tHw0mHeWf+Dm3aDs0GIEGhsQnYGM
	uXJgzqaOgG6JxzjhzMTmxZ0G3EVo+xg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796008858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=t4/jgDWgSk3Q8F88A3unW3wVUI0Qv9T6IN3/KvX7xIs=;
	b=6kDqbMm2ioN3AUR3sRe2znb0suvxPhTK6DJX2WtOYHn0HDtPGEPXPCNnRCYCemk8yuLkmP
	Vc5i5AYBJZkMXRHmb9lo9kvfolcrF4FAKLt6ppQ4tKkm+k1bwpgwx7USAoNbES7q+BlBcq
	PAq7arlLmvtWErDsMk6uP5Si2kzOhkg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Y/scKT1z";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of pocj8ur4in@gmail.com designates 74.125.82.49 as permitted sender) smtp.mailfrom=pocj8ur4in@gmail.com
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so14969371c88.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008857; x=1796613657; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4/jgDWgSk3Q8F88A3unW3wVUI0Qv9T6IN3/KvX7xIs=;
        b=Y/scKT1zD7b1SU6uuhmndQFwOH5MCTRmc3ClGsrXaVqgS1slZQC6WC9AlBMn1/QQps
         mxfY5N7ub9hEQcKg5nx+2szbXNvN2K1x1xtyfxhyGXUrvxwdM2f9IA7Wlg4Vv9aQmrlg
         ZbCwOZQEJJMfdOMO7zUclSt/3Mkcp1mxLU2S9ihW8xe5ejIaxMQwoInEELhkmlfhvB5u
         KIUN2UeDvtxa9kVzpFa5BQKL7q5+Wi2Qdag66nvJJa8DAGrZu3BHPP5aT4X+2dXiuRe7
         THISHLZi29jeA2FwmqoCSFFG7OhLxX6sbrsoZO9YDbe0qjGNTejMnTyLbIABfRAX5RWq
         4VlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008857; x=1796613657;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t4/jgDWgSk3Q8F88A3unW3wVUI0Qv9T6IN3/KvX7xIs=;
        b=QkASWcBkThj8pXOdtAOIn4xrE/K+fyFsy3VjpTRgmkui/CHuMITWSkMR9oxm6cZkTN
         9P9mcMgKIfcJluO5qotX6Jiyct7+yVNEtLEgzkj4gwNK/N0VjWtc97Xspm2ZFAw0jgxP
         ynnxMWUPF2CvjlePnf1jCnU9cqpY9eysZrb3GB0u4u3EIfNmVLnwKgfsd1oU/t2Y1QT+
         mLJ9UaxhKYNB3txFe6QQMoGwXm+0+lbQgZcmCJx4KVxISM0EUjV7iisc7DqysEi++Uis
         3ATOO2c0BfPLLZInjSBdWggr56vEjaNPmq2TS9kRwluT1CJLEX9ED/suovjcgSik+3W2
         EZJg==
X-Forwarded-Encrypted: i=1; AL+hErFRGUyKrn5IWEMbJq6zWwtl5ngPEPLItpBvwShwFRRrCqXuoztPXJQ3+cDJF365cYl/rcOmAkypQw==@kvack.org
X-Gm-Message-State: APuU4Z/CW9pFWRTSKiuVuxrR3g4tqB3nWyoYOLJ7pFaqz+oIRQoO+uZt
	g0hq2sKi7OywGsNhLcxceWT4w/g1XIfT5Qzs8hz9R6OM1kCG3KKtPk9g
X-Gm-Gg: AZFdTZcodWDKR8UnTVOicHbDRp4RboA71ZG9k9CPzHAQ8wSwK/hJ05zd14+f/tn5aGL
	vbZbjpuhKvuEfOukBHt+OqUPc69dSBJCMESwzCAKBXQdlFWb2SpSsPN1yvFrV9eGrBlhuLQLSnb
	mky+tTmOw9WvMYeLtrTB95tBA2EUyMAV/EwNAvU5ducaktwRT4FlEB70o3Aircz56zrho2AcMcc
	VA5z74vlyMsGsQ2U/1gFAzjrYlA/s0blEDtC6RiA+qn6Y6lvuGE5Ny0bU1kG0ZR3+ri0kGX+3tL
	r/yhL8jW76lbZ8v8Pe3nfgfSRRaOjYQVO3nuxyVV5vdsdBfD3NFEXVSHE46S+5Cw7idRtLV5w1w
	99lfZTedKQOPDhcfArnU+V8ACln/aTcNjVftPO9euiM7bZ8NPtNAc4idS7ylCi/ey6YCmC035XP
	s4OkY4UAB5WRpXHM81UzGKKCxoFry4E85luUInGIZL+aGGHekUSOE7OIytvWC5SHgfMeCRXVBww
	avBD8tML4O0dbTyHtBklLYjRuZmFXu80kpg8GVtQQbkMvFvEDASjSB1iHU1X3FejAjOPomBnqL7
	ZOBrUMsz2SIikwVMy9m4dKyR+/lUx6QCEdo=
X-Received: by 2002:a05:7301:4281:b0:386:a193:9afa with SMTP id 5a478bee46e88-386a1939c38mr28504891eec.11.1796008856804;
        Sun, 29 Nov 2026 19:20:56 -0800 (PST)
Received: from [192.168.45.62] ([218.48.198.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm118552910eec.11.2026.11.29.19.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:20:56 -0800 (PST)
From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
Cc: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>, David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 RESEND] mm/secretmem: Keep locked memory accounting until inode eviction
Date: Mon, 30 Nov 2026 12:20:21 +0900
Message-ID: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 49009180003
X-Stat-Signature: rqhzr9hfmimgjwgyqnxmeckxieo7niyd
X-Rspam-User:
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796008858-532054
X-HE-Meta: U2FsdGVkX19Q/K7qWa4DGAIRzDC9VnHbPzS3kBERdv1QeVRxPm27epxPDe8IrgSpuYE5eiRCSzgwrmPMuN70FjENBCWWqq+BK7tkrsloQc70JxKL8JSFZwkef+2qn1YXliH1scX2y02K8KFfiNNuh2th+MJfr0A808QPW3FBkmY1i4x4DrDnFVf1pIYX/UfJlbeKsykACm/lUOMsYU4rwhZPcTnXmesa7eAOXp0V0ucUkfK2sp3pEgIaL1llshzI+7EXwSQRwtBdeARbRaBfcRYkfxAxKln6TKDRgSNv+9rvpdPYSnT6dkc7pmSk2AaY6y+ZZPxqIk9gc2tiSviNktW8dhaAyZI2YiXJs0ys9T9MDlYwAX9gjnyftSham79XAj8+Hu5wfcJaEzdGv+yGGOVOLX+kh462fV6ggsyRRHs0Gflu4OBh6YJR4UbyRwbDi9xtmdJ+SgEhuZWMFLsn24oFiaApRcou7FAThVzsotPT2wj3x+g2jjo9m/duUGst9yKz7oehJGwid/IbTQaw5FMKxojDw7HDvapJguqptgxHbB9LIVf3Ky3YzMJblKK9Kg2/y7nH+D+aXUMJUTNH/z/j3KwEMBVsQv1+nODrkTlTpBBlgP2OcV3DnIqy6N+ii0XAv4JdMiDyGPFhZD+IopipycYozMwJRgBt2weJStfDDrsoAcp3UXrd4toHNP65qTkfkX8k4obKcD0dUp/irzi//QUYquT1+WVzzkUQvWNcQb4X6Oi+wBCxOdlrkuJ0viCID1Y4IbCob1ANtDtCUwShv7Az38vxMZ3NGtmlToK50MiqmlfQlIROA80ytgdgc6ZMNu2e6rYmObNPt+yn0csBSbi1rF94yHtySwK9+CqG+aOIqzldPHwgCylu82QJEn2lJk2xzdCRXSF21fZKtSg6yY9qTFkhxudtlVb9K2G3HJeat0Txvj/DkiNjPes933ioK1QEAdYy4mVczRK
 HFvVLJul
 ohTohvfgP7SvCy16IDw3Ha2d0C+BIzkUVJTbE8ty3ckTdd2SRWk5kTEmJrBYnSWWOBhUGB/r6Wv0QxDnWM7GwdWrjawoq+fjgIV/q+iDCD2GWKGG99Lfahm8rocK4rwrbfg/tGca2vrALjnwLZWJJvumAa38XoziWQQbV6cQzBcuJZEqx+2iQCLn5lvK17Q9vgKLWMHMyU9hyf9HzdXYQPlWhZLCWMB9TokrNC8fdbPMOl4TgUjctz6FxYXt0X+nCCujYyXWXA5E7JRkLyQ6eLIIqRdRAEQQmfzL/sV7loVL3oGcC4Lra8/+PjVCErXI8+poCQZ+hv2ng68ALNZppN+cUhOJTPWBZUmqYv6a+4aTUgaUb31lFHv6Xoc1nLPEWjn5FHtC3pEEYdhkBMdEa3ykI7ao5AxUBpzDBhPg5GirMEnXBRljNmHrQACewohQZPHdNzUOQ5V5e6cOX9jYHjAfrjRRo6e1+f1DoIu6TgIajJ2QIM49qw/V6SJgqT2kItjzzwwJ8GeN/WrLjt9leXdoQrIzJ+isV0WB01dtJJInvnDLo+k68Lt0iOUvVQGDk33wu1X2YJuEtebGOWSWnNRD2bgZgMWly0AHJCffwn0/XlhyA/sKzcc0YPIGCpLZJfd5ywHHGGwxeq5akK/+M3ykfeQmYjsC0FNqMPWjXp6HWnsrylhAHa5wztFybR6glAvLxV6Al/Hpx/SnNJBeKNRqm9GloJM+Wl2mREdYhONDC8wA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A secretmem inode can outlive its original file. An O_PATH descriptor
opened through /proc/self/fd keeps the inode and its unevictable folios
alive after the mapping and original descriptor are closed. The file
release path nevertheless drops the locked-memory charge, allowing the
same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.

Move private-state and locked-memory accounting cleanup to inode eviction,
after truncating the page cache. Keep secretmem_users active over the same
lifetime so the hibernation guard covers retained secret pages.

Initialize private state after creating the secure inode. The filesystem
root and an inode evicted before state attachment have no private state,
so skip private cleanup in those cases. Once state is attached, iput()
handles file-creation failures and releases the user reference on eviction.

Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
Resend: the previous v4 delivery wrapped the diff; no code changes.

Link to previous v4: https://lore-kernel.gnuweeb.org/lkml/CAGDrb2WMTPt2Aj30TtUPyWn_VtUaaTmpmphERgdWLY-9zY80NA@mail.gmail.com/

Changes in v4:
  - Restore private-state allocation after secure inode creation.
  - Explain why inode eviction can encounter a NULL private state.

Link to v3: https://lore-kernel.gnuweeb.org/linux-mm/179586776810.146060.16432032400935006500.c113-v3@gmail.com/

On arm64 QEMU/KVM, an 8 KiB RLIMIT_MEMLOCK allowed the original kernel
to fault a third 4 KiB secretmem page while O_PATH retained two pages.
This patch rejected that fault until the last O_PATH reference closed.
Injected security-init, state-allocation, and file-allocation failures
returned the expected errors and released attached state at inode eviction.
The hibernation guard remained active while O_PATH retained the inode.
W=1 used KCFLAGS=-Wno-error for unrelated GCC 16 warnings; secretmem.c
had none. KASAN, lockdep, a full hibernation cycle, and long-running
concurrency were not tested.

 mm/secretmem.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56..706ef6e1b 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv(struct inode *inode)
 	free_uid(state->user);
 	kfree(state);
 	inode->i_private = NULL;
-}
-
-static int secretmem_release(struct inode *inode, struct file *file)
-{
 	atomic_dec(&secretmem_users);
-	secretmem_destroy_inode_priv(inode);
-
-	return 0;
 }
 
 static int secretmem_mmap_prepare(struct vm_area_desc *desc)
@@ -216,7 +209,6 @@ bool vma_is_secretmem(struct vm_area_struct *vma)
 }
 
 static const struct file_operations secretmem_fops = {
-	.release	= secretmem_release,
 	.mmap_prepare	= secretmem_mmap_prepare,
 };
 
@@ -274,6 +266,7 @@ static int secretmem_init_inode_priv(struct inode *inode)
 
 	state->user = get_uid(current_user());
 	inode->i_private = state;
+	atomic_inc(&secretmem_users);
 	return 0;
 }
 
@@ -296,7 +289,7 @@ static struct file *secretmem_file_create(unsigned long flags)
 				 O_RDWR | O_LARGEFILE, &secretmem_fops);
 	if (IS_ERR(file)) {
 		err = PTR_ERR(file);
-		goto err_free_priv;
+		goto err_free_inode;
 	}
 
 	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
@@ -309,11 +302,7 @@ static struct file *secretmem_file_create(unsigned long flags)
 	inode->i_mode |= S_IFREG;
 	inode->i_size = 0;
 
-	atomic_inc(&secretmem_users);
-
 	return file;
-err_free_priv:
-	secretmem_destroy_inode_priv(inode);
 err_free_inode:
 	iput(inode);
 	return ERR_PTR(err);
@@ -335,6 +324,20 @@ SYSCALL_DEFINE1(memfd_secret, unsigned int, flags)
 	return FD_ADD(flags & O_CLOEXEC, secretmem_file_create(flags));
 }
 
+static void secretmem_evict_inode(struct inode *inode)
+{
+	truncate_inode_pages_final(&inode->i_data);
+	clear_inode(inode);
+	/* The root has no state; failed setup can call iput() before attachment. */
+	if (inode->i_private)
+		secretmem_destroy_inode_priv(inode);
+}
+
+static const struct super_operations secretmem_super_ops = {
+	.statfs		= simple_statfs,
+	.evict_inode	= secretmem_evict_inode,
+};
+
 static int secretmem_init_fs_context(struct fs_context *fc)
 {
 	struct pseudo_fs_context *ctx;
@@ -342,6 +345,7 @@ static int secretmem_init_fs_context(struct fs_context *fc)
 	ctx = init_pseudo(fc, SECRETMEM_MAGIC);
 	if (!ctx)
 		return -ENOMEM;
+	ctx->ops = &secretmem_super_ops;
 
 	return 0;
 }
-- 
2.55.0


