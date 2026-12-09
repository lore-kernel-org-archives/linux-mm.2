Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4EA7606A68D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMBEYSmi
Received: by kanga.kvack.org (Postfix)
	id AA3666B05D1; Wed,  9 Dec 2026 09:53:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A53386B05D2; Wed,  9 Dec 2026 09:53:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F3F66B05D3; Wed,  9 Dec 2026 09:53:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6955F6B05D1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:58 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EDF4C160172
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:57 +0000 (UTC)
X-FDA: 85524739314.17.1FCFCDC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 17F8E40006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:55 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iMBEYSmi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828036;
	b=ThtztJfDPthA/GBKkeVIrnF7yl9gF369fxXckdGd9F6Pxmz6tqQ4PVtoVgz0NzIRBhjw0M
	s89DiFFTTcrpSp6zh2si3tfGPvxVxO6jWFlQa9igxQqATTQGx8x7fXANrgSxxkd9uF86tI
	MtsA4hG3oghcI+otIaHNULpKDlbem0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828036;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5qKXF2UKwejTlOKwcC4et7v2DLWZfU+/2HXA3p1e72c=;
	b=HiftIz8PXqpibQL3vCjuau4ga01Th2P/BcS2EpA5D3J+GI9GtMINI8mgzH5KczlUmtj33E
	e+wqgqWVSJGYdHBGYBRuKMoEYXWw2QaxfW3oSfWe2lIPiur/kfm9lDlq/y+3DA0TWEbGJ+
	X/a9TXWy5QbYYgaXmpFyvMqEOhFFT2M=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iMBEYSmi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E9C7452B7;
	Wed,  9 Dec 2026 14:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE611F00A12;
	Wed,  9 Dec 2026 14:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828035;
	bh=5qKXF2UKwejTlOKwcC4et7v2DLWZfU+/2HXA3p1e72c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iMBEYSmiJYot0kikrJ9spBfgsbn7hxLyPUxNQT05dC2p4fV9vGkZYb4ZLVLdb8xaC
	 9dQcfVjd2deDIn0AiFfbqcsG9ueC4Kp4mBbwK5sDmejhE4h+3OJJTVaWMIr2OrMFB3
	 Ru2QmEo7EMwaOxY7ufG+rlB9W40luVTzMJ/bmGu3dqqCti2jKGGinsaoF/pD0NcxAH
	 hqbMAVCotABj/zIm78Vm2XO11LYRYtUo9I8VH/mIDpcvKUdJNdq41SKmTqROcOqXfY
	 qidTZSrF3EZl8X2/Q9619TmUq0ShMs++X0AS4DUus8e3OD7cGLMia9eG/pbp2UCTV8
	 HoB5iTSSWJgCg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:01 +0100
Subject: [PATCH RFC v3 18/26] apparmor: detach the controlling terminal
 without exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-18-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4181; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CG3xrSZSykq6p7lKTfYCtjtYgevxjGqA5SW60rMwoyk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWswTzR2u4mmg1YNCMhixGqqe/J++n7w6jCJu
 tFb7Oft12CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrMAAKCRCOsFbVPuyx
 LW6CD/9cMdPfBKktKuFVqnBBsLkhkKVLgYSygYpjzdWdCsl0lYquDScBa5iJReoWhGuDwSuZDkE
 wnnLTjOQYAOJYQgiCgiIYwXOcrE7wI4h1OlkRSFO500XrjXkmLXMIurXzed32n0Whk1lIZjZioH
 7IwpOg3vuy/edlXxYFLS1ASSkKBIaaPFWB3IUy9dOPubBZc8LWr8/mdWDwBvK1GiJ9yevrjkmWD
 QVE0Ze8HQqGahRdxXjD02ZXH4ZegAgptd4PQzOPRIPLcJPYQDumlnnDwqgFL6k9tCsVSXEIeaQ5
 HzhUXFMN7DnAgtRNR1lWpE0Omvixp11BsOF4VHxwuNwkJ49Pl4KApdNYKmK9YCmXuO2hpvYEbcw
 xwXdAZhFxOaUyJUG99BiTDN9VWyx9QaZN+Y4cHkQUMTjwyl5cc191FPbxHEuIEZqGdIipwHN04v
 lUSXh4WDGyaF4vvZ1lftCgpAkB7plRz4EQ9GGrEwojTYpL+jmIvJLPqEYjKYzZVhe1uX6Kqdujp
 KhzmJFXCMN3OA3+60WmqI5nbu7/Yptb78JUR6/vouA1KA7Jb9lNCyOL1SnjWF34rmCuDsoQmcDV
 IaaiwH7h3R/NasR7m2syiYinyq22pki3Hs4CVyslFC/bYdmU9waREIKBFnM77nIaHTbq2EXpzXr
 jDcDomfxECTYNKw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 17F8E40006
X-Stat-Signature: xzkqbpm9ebuz7ga53mo7zargd55ib1fr
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796828035-143159
X-HE-Meta: U2FsdGVkX1/DShApQVZb0miwJUdmEjM8tgMlLZFn6kxui10sqc9UHwO1Y6Aphvm1A+oPl4C+d5eVP9A5ogDocMpV2koP85TzybwJu+M3laQVzD+sym6BaHAzsYlil/f7p9CZMOVjRymLxCdzSuJv0cw8Zm1RY9QLhNRfNBMRVVYpGyodtXPpa52y0bQaA12SxQS22xxecdIZtRplvu4KRV2/vFtEsYBji/F18xpLcw07xT6I4n5C17/fly/kQKAiPFs39AT15/zsWkC64B/xIt5gkWF1VaX7wSTJd2EQCsKp3bUCPe88wgMouSooUiGbmejy9QAWVNrCQRwvF++Sfr7+yaBoLoiqns1rODDYbb/iZGWocWWWTH5qpYIp6A4b8h2+EV2PFjXX4uH9tFZkwcsR2yk+0AfzNZiM0tQsiQOjBHxaBO/nqQBN8RVhySJP3nYz3SOKyOUHwdy5F8pQolYF4N0HSadNxnpXkFPLIxJFei+Fc1rCY34sUHwSOlnzIiwSWqUwVZ85c+wU9p9O/0KQh/csSKFESJCuy6PLmtelQQC9/oH1gOksIT94nYItVsm6yBAfUReBlh/pU1UR5z/goiILZUawFapozEJAOo8Ls16jHzDssxgZscKASWIb+ton8ETBiEK/kII85SBrJxmwZYRJGYtjKtpyGiGAgu63yv0CwfUzmDfyGzxqYWbtvBSguqSnoDayFnTCZjA5MDniAykRLTqeLiPLbXHYpFkFIbX/4xFzO83Rf+gG8qRfQzOLxxrgDpw2tbUvSHmmwypQPTsJlFmxj1hcRuoI+ufrf2AmHq97b9VXNoi/k2naf/Yzbmne8Si40Nj3pJYjMAN7I/xgGFkvkkFMegHNePYmkLJfkxAhIzNOmuPq5MmYyUig7/3O+EaYBSbkVYSSDyBHpTJKRySDoKPkxVWOmaM6f8G3YK2BIHMasAC4U0cVHejw5Uv3Xf3q/uH57nT
 PIzbXvZa
 p0zj8g88F8/TnV081Jc5xymJHZeu2TUPH3knTUywYV19vTxgA7tLaLS+TVX+2DfXDsekRL2ZFxFPgHpN6Cx2sgpAwYWL9iGLKWK1Y9raPpk+jFoJWqwM/I1nYqQeohGv+2CitowgG6r8anG4/YsM2wXVEfVD7taLi3n2rIL3ffCOYUHHtbpR83sG/jvcnVBtBYAkY+GjpeIYsod/DHxkOopz88fWlMCFjawSGv4nwum8yRC7GFuLec+Ajm/pmYJzRX53HeuxGuKvvVr/8M/DwkndBrfDDnYppdXqu4jJlWy4d4sc1Pm5pswFa1pzTQqrPddKlVXxHvGi7b3q4O1uMIr9mi4kC2Ia/tOYbFTvYeROVzOb92q6myFd8THApilj3WLVwXfToNPuD4J/D/1o2h6gVO6lZM0P5vsU05hJ1LZZ00uXYU7BKjqjNW6aFSLifSp5XHlvcjrqg7Ta3UWTJbGM4pFZSHd+F5UBmbYGPDfITgtD5AtzS849RSp79mSng6wNOhAIpz2LMUJTnLKOFiseOn4rnKicUIT92nBTV1by7kxtxSOPZBuQjgg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the new label may not use the controlling terminal
apparmor_bprm_committing_creds() takes it away with no_tty(). That runs
with exec_update_lock held and for a session leader no_tty() takes
tty_lock() which can be held for a long time.

Use no_tty_hangup() there. It sends SIGHUP and SIGCONT to the foreground
process group at the same place and with the same credentials as before
and it doesn't sleep. Record in bprm->tty_detach that the terminal still
has to be detached and do that with no_tty_detach() from
apparmor_bprm_committed_creds() which is called after exec_update_lock
has been dropped.

So the terminal is now detached right after the new credentials have
been committed instead of right before. The task can't use it in
between as it doesn't return to userspace.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/apparmor/file.c         | 12 ++++++++----
 security/apparmor/include/file.h |  2 +-
 security/apparmor/lsm.c          | 11 +++++++++--
 3 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/security/apparmor/file.c b/security/apparmor/file.c
index 71fd10a5f18b..5d153692c6d9 100644
--- a/security/apparmor/file.c
+++ b/security/apparmor/file.c
@@ -681,9 +681,12 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
  * aa_revalidate_tty - revalidate the controlling tty on exec
  * @subj_cred: the new credentials of the exec
  *
- * Reset the controlling tty if the new label may not use it.
+ * Reset the controlling tty if the new label may not use it. This only
+ * hangs up.
+ *
+ * Returns: true if the tty still has to be detached with no_tty_detach()
  */
-void aa_revalidate_tty(const struct cred *subj_cred)
+bool aa_revalidate_tty(const struct cred *subj_cred)
 {
 	struct aa_label *label;
 	struct tty_struct *tty;
@@ -691,7 +694,7 @@ void aa_revalidate_tty(const struct cred *subj_cred)
 
 	tty = get_current_tty();
 	if (!tty)
-		return;
+		return false;
 
 	label = aa_get_newest_cred_label(subj_cred);
 	spin_lock(&tty->files_lock);
@@ -712,7 +715,8 @@ void aa_revalidate_tty(const struct cred *subj_cred)
 	aa_put_label(label);
 
 	if (drop_tty)
-		no_tty();
+		return no_tty_hangup();
+	return false;
 }
 
 /*
diff --git a/security/apparmor/include/file.h b/security/apparmor/include/file.h
index 807e8e49f36a..df478d832405 100644
--- a/security/apparmor/include/file.h
+++ b/security/apparmor/include/file.h
@@ -101,7 +101,7 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
 		 u32 request, bool in_atomic);
 
 void aa_inherit_files(const struct cred *cred, struct files_struct *files);
-void aa_revalidate_tty(const struct cred *subj_cred);
+bool aa_revalidate_tty(const struct cred *subj_cred);
 
 
 /**
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index 95caf5646128..643da651cb8c 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -19,6 +19,7 @@
 #include <linux/ctype.h>
 #include <linux/sysctl.h>
 #include <linux/sysfs.h>
+#include <linux/tty.h>
 #include <linux/audit.h>
 #include <linux/user_namespace.h>
 #include <linux/netfilter_ipv4.h>
@@ -988,9 +989,11 @@ static void apparmor_bprm_committing_creds(struct linux_binprm *bprm)
 	 * A session leader that loses its controlling tty hangs up its
 	 * foreground process group and so itself. That has to happen after
 	 * the signal handlers have been reset so the tty isn't revalidated
-	 * together with the inherited files.
+	 * together with the inherited files. Detaching the tty takes tty_lock()
+	 * so that is left to apparmor_bprm_committed_creds().
 	 */
-	aa_revalidate_tty(bprm->cred);
+	if (aa_revalidate_tty(bprm->cred))
+		bprm->tty_detach = 1;
 
 	current->pdeath_signal = 0;
 
@@ -1007,6 +1010,10 @@ static void apparmor_bprm_committed_creds(const struct linux_binprm *bprm)
 	/* clear out temporary/transitional state from the context */
 	aa_clear_task_ctx_trans(task_ctx(current));
 
+	/* exec_update_lock isn't held anymore so this may take tty_lock(). */
+	if (bprm->tty_detach)
+		no_tty_detach();
+
 	return;
 }
 

-- 
2.53.0


