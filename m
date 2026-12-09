Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73790606A693
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAWP83L3
Received: by kanga.kvack.org (Postfix)
	id 2B5446B05D4; Wed,  9 Dec 2026 09:54:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2643C6B05D5; Wed,  9 Dec 2026 09:54:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 153886B05D6; Wed,  9 Dec 2026 09:54:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DBAD06B05D4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:09 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 78B6C80432
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:04 +0000 (UTC)
X-FDA: 85524739608.09.A7E3827
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id A5CA44000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:02 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bAWP83L3;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828042;
	b=c49Pwk6y23ZaRnjPM/NjaF7PbXmePd4UiC7e6EqxVRpliLMXhIxp8RmrfiVtUscXg969M4
	JtJrt6BhixGiE0+vDP1PiXo2RxhuZOeZsh2wVYCHgUbeGYrn+1lntBT/7nzvNzBF/wpZW0
	qvBSevdq0iTPrfmlOxUORuEH3xuxXCw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wi72e0WTQnWpi7rQ4krEL49QIhRz793LNcgMLjDsP+c=;
	b=zMAZMoiw5AvPbHY1oA2VucE2vykCKaIkv/wX8ACzHbOuskhJ/sN70crfuueShJRAq4BrO/
	hz8M5h09Q84K2snGdopwdbtJDLIbbER5za8s6y8WOmHeNN+NvD8BG8Wy7nm51F7Y1+9uad
	w7/hbUx3lWjjU5iP2silAZXI1A8RG+0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bAWP83L3;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E0C962548;
	Wed,  9 Dec 2026 14:54:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241C61F00A1A;
	Wed,  9 Dec 2026 14:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828042;
	bh=wi72e0WTQnWpi7rQ4krEL49QIhRz793LNcgMLjDsP+c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bAWP83L3BFGivyIpR4yFnFvHpQvqW7pRoWw3kgBNSQdySS9IFP/FLHrYph8GlCBfr
	 lV4Znb7saMGXp3eAbk4OG//Gtifb4I5wn9rgoPq7WX03PiicqMw0ftkVZb8MQCi6XP
	 cdJ+l31zywkBTb9Al6O6YHZY93FaohGUbUJemBvOGbmSjAhAA+HCdEEFQ+fgxagRfz
	 2+EMM7LlzTkHj4LrkVTh+UoJiOrXKPlhwWCptCmaisAu3mzmQN+9dm5fHKtyjF0Xuv
	 iesIpNIMDlnp1ilLNgiUhV8Ljmr/u5/FfvP5c98UwqopF65GEY23RkxUFb+fQa6Q2X
	 Fh2svmP5CLirw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:03 +0100
Subject: [PATCH RFC v3 20/26] exec: prepare the time namespace switch
 without exec_update_lock held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-20-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6612; i=brauner@kernel.org;
 h=from:subject:message-id; bh=PePTn8GGPBX/q2hVVmdnVFI80iT+Ut3YggScEVetu0I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWszpqkZ6Lx50kkq/Fb2mn72MGfg+P1MwrjkX
 QEg4D8+IDyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrMwAKCRCOsFbVPuyx
 Lfy8EADZ5dfhBeviFScUGTwKymeN7MHR9arPlwTJZdouOyozbQYeYn6ET13djSLUrTthH2Ayagg
 RdqaMPo/XekDrg1YmXkYSAGhLQFMhGzK/+YZ5W0SZM9TFNYoc5xYOKlIqhdJVfdz07pta374B5N
 u/PjlXbTOpX5yCaF/jjI6C61Re5INCcFP+d1UrJw99Ha+Fe3aRLihWESdHyCkhhdOkovGqLZnLM
 p2Eawu/wDUGigUCldNMLn/eCexc5e+hcvMjsvPv/JC4INUeucQsHCSWsgPaE4KYxlrOYACF8ZGn
 VLt5ywUvE6ggMheW0x9KkeqfeT07m/tiA1X5AKsZw9tQtm2az1D4yFT1HP8USU85AYjYEo+72G5
 J4z2Nro7VYWiVNs6/kMwTHbkQEq9M/dCeza1pJRC1fms3rcKuj0pJ+74DNm12q/EQ5xB0mkkKRL
 RNYoTGfLXAN+Dx7jWhRhuI1y48uOQzv/jfGppQCjIitFXeprPKGVXOS6fgg83TFnte8c1CHQMvX
 0d3OAMu4GgkdckJAP2gYnZkDyyQ77Gf7ER0P+Qsd6Lpt/GZjkOqoFDK4Ufsai+zXtyYf1LPY9Ti
 af9IwVutn205I033tnaFUeZaXbuNdxGWinwsQR/XpWD49uUT1N/JDY1Lly/wd2sjM1oEl/dIZMb
 QvbpGY2wo1YaLUg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A5CA44000E
X-Rspam-User:
X-Stat-Signature: 6xrjb7dzdpjxwytwerfjcu3euiwfqqqd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796828042-201859
X-HE-Meta: U2FsdGVkX1++CBaPQBb7Bs4+3hnqFmYz925GgSe2dRZR9nlSJcChaChZmJIzBpWHrnhy+BwXglcOF9f2e8P0sSrmEz0qASrCYAbaRSOim1+zs4BDoSLwr7ux1zE7/+fYV8TyZEvIGb4TEJ2NZKZz5QK+D5qK+9OiEOv2VktXGUrLnt+VvwFM2U+o7qA+hGcvVrl2kSAjENCwjSM8s2WVH2r5xTFFZVtxY2K5nxbuFRGDDVZTY+oI2lIAL3AQclJvt0uPNJzd75REiAqEYFxscER+2++RdzZmaIIdhwMMQuAF962+odQI4py6vKlPn4fQ2h4fZ1SHycFXeBfL/1nQSQJ/F/3YqrY67KivimpfW8yU6rmz9rNvNMcSp0nONUbeHblux4ubUMRDy73dUH82+UaSS8DHk0ujjXzml9+LEkMARqsqrqX/KZ/ItugqcXuycKFCr23AwiNN0s72elz/9OqSGUDGQb5wR18M7HpA+yOHm40fr+ShczijtCON3Wnu9djFY79HSVoLVvIK3o9di3KWEmT0Kz2jUo//No9+qV5UEVwx+4ginyGLNpWrfTvKj1Be7J4zv1ucfWhXYv/XUFStNkx/wPn84QYhGuzo6QFYJqzdsk8+gepfr58MWt0sjk8a3sasDNBBWsmcRFsqBGtbWBsIpYMLuMfC5iqjtAA3x7NnN991EvKshyWI+ep0qa/qGb99AUapGmYnjwVKXEwZx3bMw9VqExkCxhtxMu+oBMa9IX/ISZ6RuG7J+15QEDJYThwBCegZmXwtjrCueQlNj854pIxjMCxDvGgY1CPS/40Q6NbBYK/YByWHkrQLDT3IfnjQ9Dwuesijk+HVP09V6s6vSD3WPjeXZP9bjXjBJpCYJkKEI1xOhhFBdgwWD3OXy+Xd1fNxeGulN1yq2BVvfE+qGYHHQpcD/XA5+3ijB0ih3ibXwcDnOuxIc5dYRPrOdpITz9blofFLfH/
 KX4YF7JK
 hwPZNo0nSOEZ/4SOQwRiR74vNcWWG2bYYEaUzPDMMpKYNJsvhEjSu6NKfD6+W+zs6CCDC/1FIfcd+ekBnR5Vt2o6EA4MY7Web+tnK88LbBB8yP9XzgMI+e1gaD7KXLPWa1uyJi4sNgKOAIXrGPWCEEPWKG2Qvbqx2bjzT6eKuoxXvB3BmjEegNaU/gf2olYS0wOAoDA7kl4ZttmwkxJUJI3lCkDLqVIHXMS8NzyNyBcjJyzly7svxiglEd1Z9zRmalzZ1hzgeYG1y6nZOzTjw0FlOtlyoolRcmfdJO4cFd7feyIxOvLAhi7pYOBQljWf327vwRE3mIiesHnH1DUHO3c/16kqG1x5JLiAlC3FTQiNgd8sGYKErww0uBEwN6SUybykXi+AcHt8asbiNHlZvlqm9iKV4kbICcxwAUewbpXAZHb+6zhHERwgIfNUDSAj+HjamArtu3LS1ApgBFPOvS7himOK0V2wPnyh4hd/ui+YH5Wj0a7F+z6CY8bLYOb5J+i+zfhZJHFnbApo4XPPG21QkXmvKIIWq/qPTUme3l2vm5/jIPyrb9q+db/YwIBBeeBTiuxNJAEwElCI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the task has unshared its time namespace then exec moves it into the
new time namespace as it's getting a new mm. That allocates a new
nsproxy, may take the timens offset mutex and the mmap lock of the new
mm to switch the vdso data and may drop the last reference to the old
nsproxy. Currently, all of that happens with exec_update_lock held.

The switch itself has to stay there. If it happened after the
credentials were committed someone who only has access to the task
through the exec could open the time namespace the task is about to
leave and could set the offsets of the time namespace it is about to
enter before they are frozen.

But none of the rest needs the lock. So allocate the new nsproxy and
call timens_on_exec() to freeze the offsets before exec_mmap() and drop
the old nsproxy when exec_update_lock has been released. The allocation
happens before the task is renamed so that it's still only a fatal
signal that can fail the exec between the rename and the mm switch.

Now all that happens with exec_update_lock held is that the nsproxy
pointer is switched under task_lock().

Note that the offsets are frozen before the mm is switched now. So an
exec that is killed while it waits for exec_update_lock leaves them
frozen without the task having entered the time namespace. That's
meaningless as nobody can rely on setting them once the exec started.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c               | 23 +++++++++++++++++------
 include/linux/nsproxy.h |  7 ++++++-
 kernel/nsproxy.c        | 40 +++++++++++++++++++++++++++++++++-------
 3 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 4c8cc99f9097..351aae7d518c 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1128,6 +1128,8 @@ static struct file *bprm_identity_file(const struct linux_binprm *bprm)
 int begin_new_exec(struct linux_binprm * bprm)
 {
 	struct task_exec_state *exec_state __free(put_task_exec_state) = NULL;
+	struct nsproxy *new_nsproxy __free(nsproxy_free) = NULL;
+	struct nsproxy *old_nsproxy __free(put_nsproxy) = NULL;
 	struct task_struct *me = current;
 	struct files_struct *files = NULL;
 	int retval;
@@ -1222,9 +1224,9 @@ int begin_new_exec(struct linux_binprm * bprm)
 		would_dump(bprm, bprm->executable);
 
 	/*
-	 * Allocate the exec state before the task is renamed so that only a
-	 * fatal signal can fail the exec between the rename and the mm
-	 * switch.
+	 * Allocate the exec state and the nsproxy for a time namespace
+	 * switch before the task is renamed so that only a fatal signal can
+	 * fail the exec between the rename and the mm switch.
 	 */
 	exec_state = alloc_task_exec_state(bprm->user_ns);
 	if (!exec_state) {
@@ -1232,6 +1234,12 @@ int begin_new_exec(struct linux_binprm * bprm)
 		goto out;
 	}
 
+	new_nsproxy = exec_task_namespaces_prepare();
+	if (IS_ERR(new_nsproxy)) {
+		retval = PTR_ERR(new_nsproxy);
+		goto out;
+	}
+
 	/*
 	 * Rename the task before the LSMs revalidate the inherited files so
 	 * that their audit records carry the new name.
@@ -1272,9 +1280,12 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	bprm->mm = NULL;
 
-	retval = exec_task_namespaces();
-	if (retval)
-		goto out_unlock_exec_update;
+	/*
+	 * Switch time namespace now that the task has a new mm. The nsproxy
+	 * the task was on is dropped when we return, i.e., without
+	 * exec_update_lock held.
+	 */
+	old_nsproxy = exec_task_namespaces_commit(no_free_ptr(new_nsproxy));
 
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
diff --git a/include/linux/nsproxy.h b/include/linux/nsproxy.h
index dc2447f5f092..fa172ce088a1 100644
--- a/include/linux/nsproxy.h
+++ b/include/linux/nsproxy.h
@@ -2,6 +2,7 @@
 #ifndef _LINUX_NSPROXY_H
 #define _LINUX_NSPROXY_H
 
+#include <linux/err.h>
 #include <linux/refcount.h>
 #include <linux/spinlock.h>
 #include <linux/sched.h>
@@ -98,7 +99,8 @@ void exit_nsproxy_namespaces(struct task_struct *tsk);
 void get_cred_namespaces(struct task_struct *tsk);
 void exit_cred_namespaces(struct task_struct *tsk);
 void switch_task_namespaces(struct task_struct *tsk, struct nsproxy *new);
-int exec_task_namespaces(void);
+struct nsproxy *exec_task_namespaces_prepare(void);
+struct nsproxy *exec_task_namespaces_commit(struct nsproxy *new);
 void deactivate_nsproxy(struct nsproxy *ns);
 void nsproxy_free(struct nsproxy *ns);
 int unshare_nsproxy_namespaces(unsigned long, struct nsproxy **,
@@ -118,4 +120,7 @@ static inline void get_nsproxy(struct nsproxy *ns)
 
 DEFINE_FREE(put_nsproxy, struct nsproxy *, if (_T) put_nsproxy(_T))
 
+/* For an nsproxy that hasn't been installed in a task. */
+DEFINE_FREE(nsproxy_free, struct nsproxy *, if (!IS_ERR_OR_NULL(_T)) nsproxy_free(_T))
+
 #endif
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105e8ee2..ba86ddee3d08 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -281,21 +281,47 @@ void exit_cred_namespaces(struct task_struct *tsk)
 	ns_ref_active_put(tsk->real_cred->user_ns);
 }
 
-int exec_task_namespaces(void)
+/*
+ * A task that has unshared its time namespace is moved into the new time
+ * namespace when it execs. Allocate the nsproxy for that and freeze the
+ * offsets of the time namespace. Returns NULL if there's nothing to
+ * switch. An nsproxy that isn't passed on to exec_task_namespaces_commit()
+ * has to be released with nsproxy_free().
+ */
+struct nsproxy *exec_task_namespaces_prepare(void)
 {
 	struct task_struct *tsk = current;
 	struct nsproxy *new;
 
 	if (tsk->nsproxy->time_ns_for_children == tsk->nsproxy->time_ns)
-		return 0;
+		return NULL;
 
 	new = create_new_namespaces(0, tsk, current_user_ns(), tsk->fs);
-	if (IS_ERR(new))
-		return PTR_ERR(new);
+	if (!IS_ERR(new))
+		timens_on_exec(new);
+	return new;
+}
 
-	timens_on_fork(new, tsk);
-	switch_task_namespaces(tsk, new);
-	return 0;
+/*
+ * Switch the task to @new once it has its new mm. This doesn't sleep.
+ * Returns the nsproxy the task was on so that the caller can drop it
+ * without exec_update_lock held.
+ */
+struct nsproxy *exec_task_namespaces_commit(struct nsproxy *new)
+{
+	struct task_struct *tsk = current;
+	struct nsproxy *old;
+
+	if (!new)
+		return NULL;
+
+	nsproxy_ns_active_get(new);
+	task_lock(tsk);
+	old = tsk->nsproxy;
+	tsk->nsproxy = new;
+	task_unlock(tsk);
+
+	return old;
 }
 
 static int check_setns_flags(unsigned long flags)

-- 
2.53.0


