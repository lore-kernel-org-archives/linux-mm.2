Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66D42606A690
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d31hRmIx
Received: by kanga.kvack.org (Postfix)
	id 6D22A6B05D0; Wed,  9 Dec 2026 09:53:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65BC56B05D1; Wed,  9 Dec 2026 09:53:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D5986B05D2; Wed,  9 Dec 2026 09:53:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 206476B05D0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:55 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 99BA4C0445
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:54 +0000 (UTC)
X-FDA: 85524739188.07.1CA8204
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id C959F160009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:52 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d31hRmIx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828033;
	b=nv5W7WcK2sa88KvAs95o3/6c5bhYH7VD/EgRdegtIsq5Y1pcOHX9rTIGv7t02Qd37C52U7
	VZs1rOU3zCNri2d9U02u8hQqFCHKBdE4gSTEgkuTPiyKbR/ucoUpMVEngLI1rRQ9ZU5RkI
	BaNSXMzfYsZWhkaWrAMo//aCM9R4fS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BKFL2lMmBjcPCbCYcZBYsT8jPQ5xExHyYLIC8OKXBeY=;
	b=BL6kQQYBqLPTQHXIsDTI8kFauvq9ljEtW4p0VPAA/tVZli7ukDHD6F8mTY1CR8+7j05rg4
	M5QyPBSdNEzKfJavu+i7jwdOZ7FLuyeC7c1lUMdRInhK8F5LAp+6LWOVt7j1sl4mBFUn25
	EaubXxxQKsCUp9MSLyjMMOHlTJNAFLk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d31hRmIx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2060940F64;
	Wed,  9 Dec 2026 14:53:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317E41F00936;
	Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828032;
	bh=BKFL2lMmBjcPCbCYcZBYsT8jPQ5xExHyYLIC8OKXBeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=d31hRmIx40nlPJfd0D/kJT8FQtugamooakvsveju68wAMwt+InCtyDI9VeHRgYLV0
	 WytbOMLUr2n5opqX7CZ9Hf99x+iih7BSfi+J7oafldiv1QMD1RZXmTj9pkE29LI0H5
	 C7A5mD61GOAjpZkMvwGcqxoPSfkoR36Voan69nPndfOtZzQwVCZlbpZcEeOVAUJgIZ
	 CX3sNYBE/ex3T5lo8R8HmaKavItMqYnoB8Um/gR1O5z0WWmRB5sCCdWboBgbxGYNSs
	 8+cStkttaLWvMBecUJ5MLpNKTPQHTKCNAWT+opPBVZCBPkb9vxEBfo5PfxVsROC0rW
	 trr+EK5BJvp8Q==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:00 +0100
Subject: [PATCH RFC v3 17/26] selinux: detach the controlling terminal
 without exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3081; i=brauner@kernel.org;
 h=from:subject:message-id; bh=2/dIIxwMSdteINw+LuFbBX0lbWUzdG0NIQKAEerfK0Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsua1QGJABbkmUujkcp2oVu6sd8kDls/f0ry
 +vYeN4PE6SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrLgAKCRCOsFbVPuyx
 LWjZD/9qCB3yuzFWeS43g4bNx+WCpG8/XvaBuuRMQwTodrzHCympIR+7b1TVfgz90jGoLmS61nQ
 6diHhI0c+ZFDnZSVY4zTghXdXDZnsVO3eQaU3OseLwXHPOjn9cncKgS10xD2lB2fDw9MZlpk46R
 sJDH9EM81sdpo4+dfx0F7vBfdNP01BxoJZUVoGfLhqmHfIaSLTqmtv8nflga3YyzMwpnb14srk9
 72SnPXl5bQQQOx9moCKRK1BGwccZ+Gf/MiQ1eynZ8g2H+EL22qreOpsfO0YbGd90JYAXuYbT2Zu
 Fs+pPqb/+J/H/rb3qQKbMjzHDDZKXy8n6ufBMwWxnhS40e53o7+c69kVPHNlVaTuUml1Ev0kTLt
 emmf9+lXF58W3P60YsrKyw+EzIxS3AQ04ekkt82fENFZNIzxYMonVZioh6lc4Rmfn5behPnsonZ
 RvveI9Fh3hcRsTnPLe4eyshp8gzz6XcdwGmqAHv7AIyuoDD7DwONj87e5xSLMS2niSHH/kPmGqy
 g3Mm2ZYYCPb78U6wogREPDv55iFTbSCuhiBvS6OJIqkEIqJntiakUTCbR4p+2CVYqOc91PpM308
 KGI2Fzfs6Xfkv0bfnvq4obIMH1gUzTAIBbMkxQ0LgwBOdzLE/kjK3yuhXRF2XtVGtu31kYke+uP
 ZnqAoaTvmgJgxHg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: C959F160009
X-Stat-Signature: myxejgd8x5fxwpdbfkox8mu4njqpdrom
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796828032-568385
X-HE-Meta: U2FsdGVkX1873mEazclSmTyF/MfeaUSj6e1WekyXS25z4gLhJKobWP0iN2HZThfJM/DbnrgW7ej+kJOnDCrBZs9l3ER7WgL+3rOv6s5LFe0clZy9cDkgAfgsuehGNVyl/iRiJtcpi3g2T305v6e38nB3wBkoYp/KCPsmFeYrjgaGKTA63yIY2T678DZXRfTtsJT6QpaHcACxyRY3NNtLTuCvLV/avvK0gKxy4EL9AthECiaYUHeGXGeMj1A9BUC7HDvvE7IA6dlcZiER1dq5XoYFIxbRqoYRXVQGq/kvOcGBMFdJLOZFCiDrBBRZOtv/skxDZuovkcnAQN/or2mLFnmB4iewxDJ+wAfmg1Fz3ogLQGzK2TFd3vXkNnbyrs0lgBqD254+RJP8FIXvKS0nOvh6LftAxIJKaYz1emNlwNIUqbMCyWY/u/H6ZeejneEjxBPfAaNDR+svIfu13DP3OwbkPXdXUe5WaY7u1A7nbIPhQfUhn3TH0mmthwrh8jWho2gJ0Pq0MoMQKS8ewpZjn51qZ3SU7daMILDu8P+7BNFAcK/oVC4JnfNP+KTtr7gzD1ChsKuZX4eMOac/7uKR9Q3XuXWIibK+2K8sq88hEzGPfodg6AXRXucNvOnYOdhUmWRuOlZo+cPLTFwzlVqSAmj6lAsfMHd4I4/uhY3m7+roEqFHnrA1WCWh5exmDCHc/EP9Hyde1YI8OmT2IP9z44Kp3g9VkNQUkCYfb+8FeCqifwsYNnMV25QUxYKVIg8pLp4vjFJSUJlpAW68uc73prvuKYlbSOYSCDFuGtdqU1JN2out6BU+mE1LtkTOhGSP0STWJMLA1zbeiVvOkb2esXaYpmRrWnxOW2nk0sF0ojAEOEzOuT+uJzFrfkhi4cuhOoNGTb60gzvbw+ruzOp/SGST8H5D0FIykwgAH46jwduJyjFDXoC/qDtX57KIS14TgolHCxBroZb2MxhmPpk
 PwPfgUEw
 dTFC9FpitMqyIYW2oMHaKtraa0jpXDmumwRzxVo2+DMbgclWAKLOELiTUL0gagwgdFEJiSuYvraZaJdmjFoznrUBpoJ8wn5xjW9r6jzs6vchvE1G3gyUx0+QzSIdFMwW+udP79Xnv4ikb0mjCkyK/U0iSJRn534Vj6CUN1FV2UmLASJbQ3xuEuzbvxNOv3Va3tPzgui7VXo4EVQ7NCGWzEtftl58yfyg021p11sRmkv7JjhQswcSzwQzEQXgxc1JCaZkbJoOIR8/nPW9BLNrChz8T3NiezC4eXiitmBAEKLHgoOsAV6BHpReUQ4wira/iwkLv4JBy+5g4Sx2BsSyNf8n78FF53vK4aeTCvfWyZlxljM1mzayTKAT5O80cFyUbAQGxCPLDln4pAIKsXZHLQk91HaQuWDkCmxZ+Jjnh1JOskTRqnJGLXcGwCJ7SbTiO4EW0tl/NGxoSBxNHqcQY1ADtGR7+K6TcGKo/6Q4skX6MACEsx+tdUG9SH4ROnUakASzTux1ywvkI8OI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the new SID may not use the controlling terminal
selinux_bprm_committing_creds() takes it away with no_tty(). That runs
with exec_update_lock held and for a session leader no_tty() takes
tty_lock() which can be held for a long time.

Use no_tty_hangup() there. It sends SIGHUP and SIGCONT to the foreground
process group at the same place and with the same credentials as before
and it doesn't sleep. Record in bprm->tty_detach that the terminal still
has to be detached and do that with no_tty_detach() from
selinux_bprm_committed_creds() which is called after exec_update_lock
has been dropped.

So the terminal is now detached right after the new credentials have
been committed instead of right before. The task can't use it in
between as it doesn't return to userspace.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 77af01716d51..e820695b6684 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2480,8 +2480,11 @@ static int match_file(const void *p, struct file *file, unsigned fd)
 	return file_has_perm(p, file, file_to_av(file)) ? fd + 1 : 0;
 }
 
-/* Reset the controlling tty if the new task SID isn't authorized to use it. */
-static void flush_unauthorized_tty(const struct cred *cred)
+/*
+ * Reset the controlling tty if the new task SID isn't authorized to use it.
+ * This only hangs up. Returns true if the tty still has to be detached.
+ */
+static bool flush_unauthorized_tty(const struct cred *cred)
 {
 	struct tty_struct *tty;
 	struct file *file;
@@ -2509,7 +2512,8 @@ static void flush_unauthorized_tty(const struct cred *cred)
 	}
 	/* Reset controlling tty. */
 	if (drop_tty)
-		no_tty();
+		return no_tty_hangup();
+	return false;
 }
 
 /* Derived from fs/exec.c:flush_old_files. */
@@ -2568,9 +2572,11 @@ static void selinux_bprm_committing_creds(struct linux_binprm *bprm)
 	 * A session leader that loses its controlling tty hangs up its
 	 * foreground process group and so itself. That has to happen after
 	 * the signal handlers have been reset so the tty isn't revalidated
-	 * together with the inherited files.
+	 * together with the inherited files. Detaching the tty takes tty_lock()
+	 * so that is left to selinux_bprm_committed_creds().
 	 */
-	flush_unauthorized_tty(bprm->cred);
+	if (flush_unauthorized_tty(bprm->cred))
+		bprm->tty_detach = 1;
 
 	/* Always clear parent death signal on SID transitions. */
 	current->pdeath_signal = 0;
@@ -2644,6 +2650,10 @@ static void selinux_bprm_committed_creds(const struct linux_binprm *bprm)
 	read_lock(&tasklist_lock);
 	__wake_up_parent(current, unrcu_pointer(current->real_parent));
 	read_unlock(&tasklist_lock);
+
+	/* exec_update_lock isn't held anymore so this may take tty_lock(). */
+	if (bprm->tty_detach)
+		no_tty_detach();
 }
 
 /* superblock security operations */

-- 
2.53.0


