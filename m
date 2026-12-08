Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D52C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=m23dRm2N
Received: by kanga.kvack.org (Postfix)
	id 7505C6B05B8; Tue,  8 Dec 2026 01:04:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7036B05B9; Tue,  8 Dec 2026 01:04:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 624276B05BA; Tue,  8 Dec 2026 01:04:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 304636B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:04:15 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1D914120B90
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:04:14 +0000 (UTC)
X-FDA: 85519775628.05.4744D67
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	by imf14.hostedemail.com (Postfix) with ESMTP id 46E40100010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:04:12 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=m23dRm2N;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf14.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796709852;
	b=e+xqYefpNPgHTffVI/jZAmrYscR8XbnYqWe9OJZ98YxZ9ELkCTcVPOXPvX45GlNrl05S+U
	wj1057elbytciVDqVRPA2bc8BIQiZpmnT2HkQ9OGVgvSsa7nLcDEO9GzNeYAqF6U8iHo6f
	ttND7lmoaReZ8SR4p8flillrH0gO3h8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796709852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JKJKscm3hfUuCGLLa5TFslSAxjfaMr/jT6n9AHubg24=;
	b=ChVRn95G1mra+ETibNuWfOj8xfep4TR5cP+u60cWy+e+4MoFKkrpEKNQ/aTxLduE1NZuRb
	G3EaRpEd3yg9DM9N5/iUR1Qtfh4JGJXfAQrNR+WCVrWcPs07M0Wa87fPuSPtXB/bMdbINa
	gFLpzkB20Xi/Gf45QnqfIG1p1xuNK8A=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=m23dRm2N;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf14.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 2454D638;
	Tue,  8 Dec 2026 07:04:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796709848;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=JKJKscm3hfUuCGLLa5TFslSAxjfaMr/jT6n9AHubg24=;
	b=m23dRm2NM6kX2qqWOhe2K3uQYNrZMeco5cr+jQUmDVktRfWPbsr5ikijQtoMeK8J
	ESw39FdF4ElrE/QqX6AmLQtIqxwrCQxaA8izi5j0uPI8lKopF1qQgSK8diZpJdGgZQX
	dkJvVp3i8lJUYlBwgiP8TuV8dbeL4HilnBmgAEez2vhqdDIIN6Bf407/Nc5F1BS2Uxc
	rzn+DTBMVldgjlUlOrrFsSkqISs1uC6TGlJtStWm7f3siqsILxZxJHrBf5rmyJBj/pS
	hnztmooHxwviHjlBY+wsAFD3NVPoieY+iy1+FZIW7LrvVqrfWSXxb1GrwCxcEYQaOrw
	M2HBB1JIXA==
Received: by smtp.mailfence.com with ESMTPSA ; Tue, 8 Dec 2026 07:04:07 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Kees Cook <kees@kernel.org>
Cc: Rik van Riel <riel@surriel.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>,
	Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] exec: randomize the argument block's offset within its page
Date: Tue, 8 Dec 2026 07:04:08 +0100 (CET)
Message-ID: <20261208060257.644536-3-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208060257.644536-1-brianwitte@mailfence.com>
References: <20261208060257.644536-1-brianwitte@mailfence.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: sKSqWbwSojDkQe8lYwU+XmbNcmCPzZg+2LdiRKnijgM=
X-Stat-Signature: j9prt37tsnjxa431fk4yoasmad944e86
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 46E40100010
X-HE-Tag: 1796709852-190929
X-HE-Meta: U2FsdGVkX19MOzk128a/wS9z9SKrK+lPAkn51Fv4mjBBWldYVr92jmzXKn0KAd8enstJa6vFMv5WA8iEjoFvV7uTc+rFV+3LJdygVYN4iHcwyntrCLxXhLqWFSqLgWiqTBTLRpbIQdETKrY4Joi2fHX6UpAH1SpompaMtHrpGnlBlo4zg//ZUJ2cHvXxYawrInTt6Zrn5xGExeP284nOOv6ospVWuzI/GAubqhEZF1N/sxBrkKfNNb4BclxHOpoXQE6V6AnHptf9nPRKQvP3yDUQYMcXKUuSAV2RD7Paj4L2VRji5h+jaJV1iE0eG8trLIPNVQGjS03Qb3expIe2h5AE8tmkRDgPp67AQ8TDuTYA7Zze1QOzLqbfmbT01ihgRIkItPAlKDYmjCt0upPUliYgYqnqpF7fiLGzcOY8kvOGh+y9uXoH9y1V1Cc5BHyNANuh9XzFZgnG+HLRc3o0d5QeVQuO5h7L3xBsJ46rL+AKILzZg8HcISK61618wQdruI8G6MWrj15YFtgw1cP1iqc01b2P5eY4GshVL9qQHPbG/WoOnWFaK31749i03weQlfUACq5PZrRG4oYYXk3tLTK2T2jJY9gmrBx9eNT64O6xWjribsPeLo4vzSJ9Oc2G5SXYQkJZwdHTtOamHW0GE846wJ3Pvh4I5HmllT48iArW0F8bq3ZFXXx8kJU7SIM+XK3xEP5+McetsxWIRP5IVjoxSe913037B060xJ8vJetY9bbOnA2Vy8calf9Mwv5qEjyF5BBhO/et8nK601H1dB2kh5tRKMwd8rWl4FIrprpd6Sdj/fEP2fC7XejjOdrEuf2rJKUcMIU8rmCjApjDoxj28p2fxefiPUBPKSToOKAqNe+oQi+fuNtL2AsjaA3jUZOiNgBRbKb2fjFdQAXhXOtcpOAiWIYNAmIXZcUbPU3l6WOtKgD1+Kd8aPkADdp/rrmIbmVIOcxeoHj9TtU
 iimUCq9B
 sToe+rxsxairBQG6ZhPbF10ci4yI2NGkGpVXiQIS96+tI4oUhk36fWuhpl1zqPybhCA5KAd0HhGK6vnmT6nbR85K/FOL9ohhYgeHLHRoCnThelwPQ1hH9Sf/BGE6EhhTpG8tirVzWBTmAcFtsBhz5uqqRvcZ+dlenb2XaxToL1bM3pfAKqOdv7oM7OBPYXx8qqwFZRwypeeuzr7ytTYU6DW6l7efYKKTZT3S1+XvsFfskynPLnjrPwKR28+Ozl70okWJm4UPQ2JOJYiN7Nc20m49GsiRBuheZMjpgBnqiIX7VWhhy5i6jgY6p8LmWpAHuTVMvl5EL+7b2dX93AaKuNawKHh2QNnDRgREeTc8SSZ3x2RR1VcbBzCHGF6SqrCSiHS6lyDRsrHli4oMYg4t6U7UnaokS9Lsho21xD/5FgQ5B7JascoWckwK/8KnBwaLzfTfrbtwkrEt5iHsiHxeyB+AfOid7a2XCNqQddvvS2p63c9hG1XNHDcF9YhHxLok8IBsbtG7QAaRmu/R1itYuMCB5JT/8jeCoSH8e8l6HUfvrQtB6TDTQP/18Aac362Vg5n3au7UQ0pPWgN0ipDL3GHh39H5M6NIt+Q2wjbx25RyrZWTtW5MO7Zye4CHASIP4MnFltEAiQmQcEATgLe7pCLQFphz3OK4ctcq5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bprm->p starts one word below STACK_TOP_MAX, and setup_arg_pages()
moves the stack only by whole pages, so the argv, envp and execfn
strings sit at the same offset within their page on every exec. Three
execs on x86_64 put argv[0] at 0x7fff78341e70, 0x7ffc25af5e70 and
0x7ffcbdc93e70.

Lower bprm->p by a random amount under a page before the strings are
copied: about 12 bits of entropy with 4K pages and 16 with 64K.
bprm->argmin is derived from bprm->p, so the argument size limit is
unchanged, but up to a page of RLIMIT_STACK is used.

ADDR_NO_RANDOMIZE disables the offset; PF_RANDOMIZE cannot be used,
since load_elf_binary() sets it after the strings are copied.
PER_CLEAR_ON_SETID also clears the flag for set-id execs only after the
copy, and moving the strings then would mean copying them all.

So bprm_fill_uid()'s set-id checks are repeated early, without its
inode_lock(), and a set-id exec gets the offset regardless of the flag.
A racing chmod or sysctl write can make the offset disagree with the ELF
loader but never affects the credentials. The checks need bprm->file,
so they run in bprm_mm_init(), not create_init_stack_vma().

Only the file passed to execve() is checked: set-id interpreters, file
capabilities and LSM transitions keep today's fixed offset under the
flag. A set-id script does get the offset under the flag, although the
kernel ignores a script's set-id bits; that only adds randomness.

The idea comes from PaX RANDUSTACK; linux-hardened carries a version by
Daniel Micay and Levente Polyak.

Suggested-by: Daniel Micay <danielmicay@gmail.com>
Link: https://github.com/KSPP/linux/issues/283
Reviewed-by: Rik van Riel <riel@surriel.com>
Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
 fs/exec.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..2bd7fab69aaf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -70,6 +70,7 @@
 #include <linux/user_events.h>
 #include <linux/rseq.h>
 #include <linux/ksm.h>
+#include <linux/random.h>
 
 #include <linux/uaccess.h>
 #include <asm/mmu_context.h>
@@ -195,6 +196,37 @@ static bool valid_arg_len(struct linux_binprm *bprm, long len)
 	return len <= MAX_ARG_STRLEN;
 }
 
+/*
+ * Called before credentials exist: treat ADDR_NO_RANDOMIZE as cleared for
+ * files bprm_fill_uid() will treat as set-id.
+ */
+static bool bprm_randomize_args(struct linux_binprm *bprm)
+{
+	struct file *file = bprm->file;
+	const struct mnt_idmap *idmap = file_mnt_idmap(file);
+	struct inode *inode = file_inode(file);
+	/* bprm->cred, not yet set, will be in the caller's namespace. */
+	struct user_namespace *ns = current_user_ns();
+	umode_t mode;
+
+	if (!READ_ONCE(randomize_va_space))
+		return false;
+	if (!(current->personality & ADDR_NO_RANDOMIZE))
+		return true;
+	if (!mnt_may_suid(file->f_path.mnt) || task_no_new_privs(current))
+		return false;
+	mode = READ_ONCE(inode->i_mode);
+	/*
+	 * Setgid without group-exec once marked a file for mandatory
+	 * locking, so bprm_fill_uid() only honors setgid with group-exec.
+	 */
+	if (!(mode & S_ISUID) &&
+	    (mode & (S_ISGID | S_IXGRP)) != (S_ISGID | S_IXGRP))
+		return false;
+	return vfsuid_has_mapping(ns, i_uid_into_vfsuid(idmap, inode)) &&
+	       vfsgid_has_mapping(ns, i_gid_into_vfsgid(idmap, inode));
+}
+
 #else
 
 static inline void acct_arg_size(struct linux_binprm *bprm, unsigned long pages)
@@ -279,6 +311,10 @@ static int bprm_mm_init(struct linux_binprm *bprm)
 	err = create_init_stack_vma(bprm->mm, &bprm->vma, &bprm->p);
 	if (err)
 		goto err;
+
+	/* Randomize the strings' offset within their page; keep the top word. */
+	if (bprm_randomize_args(bprm))
+		bprm->p -= get_random_u32_below(PAGE_SIZE - sizeof(void *));
 #endif
 
 	return 0;
-- 
2.47.3


