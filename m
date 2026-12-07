Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79ED4606A680
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVH7tI6I
Received: by kanga.kvack.org (Postfix)
	id 5F58A6B05BB; Mon,  7 Dec 2026 15:58:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 557C56B05BC; Mon,  7 Dec 2026 15:58:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41F066B05BD; Mon,  7 Dec 2026 15:58:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 002936B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 27F0280AEC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:48 +0000 (UTC)
X-FDA: 85518401136.22.8BD9041
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5814B4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:46 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lVH7tI6I;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677126;
	b=7Eni1EwjbCxukDQTsFjkqIHq6BWO3wMlWLYtplT8H9OGwKlyPFVO0lwPpojAcLwJsjSqtb
	I5ODzqR0HBepToh7ySHX10o37vLZ97SjxXmieV5/QHzSWNwTK/24ma38lSbd7MVz8/nAKj
	d9Yq8q+llohgQzL+jdXs/zxO4AO586c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677126;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	b=AkrIttE55fTJnLLweDiSCZD4vIXSt5cMRooUMI6XWR49K6ztBPA1nyxxveZuFo0+dBfaZb
	cJtuhJhjdw/7V+XyiXwTzcjsB2IKxibkWKAygss5H9iBW7XkoslASzym9Ge7brNjEJmEJU
	Mo3pRH+f1LRvKLTRIrCxO8VOyRyUNQ0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lVH7tI6I;
	spf=pass (imf27.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8B0762470;
	Mon,  7 Dec 2026 20:58:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB88E1F00A13;
	Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677125;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lVH7tI6I3FEqt+I49dlWnZfREthDXa59bIRc5EV780Sr4VJ9P8LCSzj0vrfddp4Wd
	 foCgLTkaO9hP4oEZOTos5IgkDD5MjYyWk/vJc6CDs+LHKR2DWH0VHRWeCi+80RYCN1
	 0u/5FCYVtpgKj7d90ROY1Z4GKuPx8d7cMiEgSh/N59H9qikkL3YguAvYsAkM786m2D
	 tRWjx0cqpS22+Nd2LQ9eqxhUNL0aseELJhkWbR05yOY8fZFfvrYjmDpanoHnXHj8wt
	 j6P1Zzn3/K1JQynGqlQH3+Iij2Fs+EJbCXkykTgytYChq10hg94U7VV+9VK4PdJrqE
	 JWaFPRZuAbEhA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:12 +0100
Subject: [PATCH RFC v2 07/21] exec: move unshare_sighand() before
 exec_mmap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-7-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2204; i=brauner@kernel.org;
 h=from:subject:message-id; bh=pWVPxAwAMw0YvkeIRqynkrF5yt3eHd+5CejAQJ+duu8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3GC8RXGip7Pv1Y+Bscp95WlO4wQjfvNklt3
 vmJ9adXyXaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdxgAKCRCOsFbVPuyx
 LRfyEADoRfUxRoOmH5O1NcmKGjziclmhkhBiZtJLcYMpXK1Sc1s9plgZEV+t2btk5g49D8XMSxx
 DJHCSoQfGrFjUfYWrIJLhWkzNlK0fpomjyo09k/cLOvdj0TKUZgrJZ2jAqHWJ6VC2yDEmckWhJr
 /CBn1+cWBEQnKDFlKTSEtdhXo8HQ2UOqbA0NgaATrxi5O75Zthuzqd1V3DxHtwy7dS5EnhBChI7
 s7tK6oc3SdWimTVQeV7GhA3qR6JXCcaCvHZ6TN31gh8rxAhAbRiSuNJfS8T+7Y2KV9mwdiW+HAK
 U0x1rqIqQhVKEBxs3pOD+W0WHQfVV07Cmm/1/kK5odzjAP7dWrPxu+m4sZefqXBthuVgNtbwHHq
 HfaBccMdT81VRsdavJ6k+SIFg5kA6l4ZLZ8KgBY5I3g/IHefy2DNxT56jGLMN2tPx05SoGxQNpm
 OLg4+iHrXGwA7lWJcTK7rixzWcY7vdT7DEteMtNAWsXI8ExzIsDm6JYPuRVSzXCskq6JxloU6S6
 PZ4VX7t6iN30wpEEguvvBASZ0vnJl+Vr+lAyPNphKAPU8Do3q5Hzi3Z5gyIhlhaE1apMZdaS8uQ
 3trnKw/qIKo7FCkigqucL3cRPNtFaTRN9MLFzvr2lSztKiUzSNM+RvBVvVfdwDFIe890FIVxw99
 sB9BZ1R3mvYBjrw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: qpr1yjitpipzz5ix8jynoawcrpzq9y8a
X-Rspam-User:
X-Rspamd-Queue-Id: 5814B4000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796677126-386287
X-HE-Meta: U2FsdGVkX19gHzMsgtRyt2aDSG76tV229RV7Pulwi/yR3bHNrlnDeFIQgLJtEMeqvkq5Qw14BH/dnFId0k2IxxiyDCbTO4gzsIdnuungNlMPsKADbo6+uGZNtACQUHsUEfbqCxYdOdGzw9vQFvTUZ6tjRtqfQqFH1+KK+mQyKq9vX1tcmHIlOVRuXj7FfeYLKY2Dq4joADCF6QygWXQAqbaTEbTYQe5YWtcdLSLy0IvPAnm4UsazVqi09yIK8dKS1kFrtOgCYB1ZVmW9i1HtExZwSmTTCid5+yejO96hC6kgH8hAbq4j7pHMvxTiTjFASLiOvx6oDOsSeHBXyKwMxpSDDDdfg/4K2krM0FTNuUs8kw7AASbPa2F//nfRHe7N7tpJkFgmd+dXOkd5DRsqtFPWbU+9MobNpG3VC4Xby3li2QpLbGaWztjwJiKx4n3TOgrFh9gLawIzchBBY0NigTWWRw/CMv0Zcul342cuOvsInWfrSopTuuwi8BDVoFPj2xitD21Om2bSlybQLbJt2hdT6Z3qtiSOzY8ymYN9yhR7mEldpumpF5KPnxeFRRwateuVMZYXGnh4NSKQ1Y8f4jRqF6twFKh9wWwJCp4+NidIv2gOX4oUq4jUwb8buMoP1v/rghJnahzwYxGvDafWqI9r56KkFfCKaE2HjKn098k06c840EoOoRn/6s1M+1c3YzKdXCtQoaCSDgnSrG5JQSRl4B8LAW9Zfns8/dlQR1VxadiPIRdEE6Fioq8DhlG7tJNnt/GdhXU44agups8WC7mDfd1o9GrHUHkFgfZ8GooQ7y9wRIPgYLcPLeeEM/fWPK4dQt62AAzfH9Bb8fGaLBUpVjd3oLSyccT6hJfojfzbWr8+mRj93YnZmSfXQIBjbvnH1SpoBavN8Zs2F0p+m8/8ZeRj5k02VsFr2y/VH/T3dpQ7qvn/+ouPeAaw3e3K3+zE6aDESS0V8S0ThXr
 gP9HhQIS
 c7myCcqNbGAekzf17bllWutRbkwD4pHDr9gl0pirGor7BvSjLhwsw8+IEzDFeJRBJbSo4BhZDL8VCCQJzCWUdM5x+uwPZ5EGq0czx4sJ4Fmh+W/ur36FYogXQGXxMryITXLlBBs4vZf7BdsBZYUSTcH4ZebvCBk0upCBGavNsEaOEMInuzh0umpGbTrXWhjE2Sm2ziih+hIdzNz2YDqhnt7+/6tegDxcRwqEv0J2dBu3TKqFEpE4rY5B9fjTAGLE8ts4GL11njpd3eK+bsc+0LsJdpGFL76j1CLgoycueSgNcGaoR2j42jamT8jguOkZtpeEKPO56otRupvLHNqRtOVcpyIdyQi+nXiLGANcsGm6nqE6+zRwj7HxtLPoUP18qZ8s0ZmPEjA8ZH2AB/HM/9JjSj27omB1lk6GxytCtksbrezfPZB/91SNdgMUMBzH4TU6udW2slElPvk/xVqGUfV6rro8NboRiRgX5M3yd1dvZNoex5Ld5i1viG18NlScZ2aO08aO55q4hxJw/tIZogS13Y7QPev31j+pt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that called vfork() sleeps until the child has released the mm.
During exec that happens in exec_mmap(). A child that was created with
CLONE_SIGHAND shares its signal table with the parent and
unshare_sighand() only gives it a private one after exec_mmap(). So the
parent runs again while the child is still on the table they share. If
the parent ignores a signal right after vfork() returned the new image
can end up ignoring it as well.

It used to be the other way around. Commit ccf0fa6be026 ("exec: Move
exec_mmap right after de_thread in flush_old_exec") moved exec_mmap() in
front of it for two reasons. bprm->mm was to tell whether exec is past
the point of no return and everything that can wait for userspace
indefinitely was to sit in front of the lock that became
exec_update_lock.

Move it back to where it used to be, right after de_thread() and the
posix timer cleanup. Nothing in between relies on the signal table still
being shared. With that the table is private before the parent is woken
up. And the new table isn't allocated with exec_update_lock held
anymore.

Fixes: ccf0fa6be026 ("exec: Move exec_mmap right after de_thread in flush_old_exec")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..87b78fce609d 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1171,6 +1171,14 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	posixtimer_exec();
 
+	/*
+	 * Make the signal table private before a vfork() parent that shares
+	 * it is woken up.
+	 */
+	retval = unshare_sighand(me);
+	if (retval)
+		goto out;
+
 	/* see the comment in check_unsafe_exec() */
 	current->fs->in_exec = 0;
 
@@ -1223,13 +1231,6 @@ int begin_new_exec(struct linux_binprm * bprm)
 	if (retval)
 		goto out_unlock;
 
-	/*
-	 * Make the signal table private.
-	 */
-	retval = unshare_sighand(me);
-	if (retval)
-		goto out_unlock;
-
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
 	flush_thread();

-- 
2.53.0


