Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A34DC606A6B5
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYJBjZ7J
Received: by kanga.kvack.org (Postfix)
	id 0B8576B05D3; Wed,  9 Dec 2026 09:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01AA16B05D4; Wed,  9 Dec 2026 09:54:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E24796B05D5; Wed,  9 Dec 2026 09:54:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B3C306B05D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:08 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B1E5F120135
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:07 +0000 (UTC)
X-FDA: 85524739734.06.C6BA331
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id ED90B8000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iYJBjZ7J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828046;
	b=JNm0xhqqPgsQIgpqYjPwGZf4EiZQdTyHpNzbxoXW/7eRQAGYMQ33/JhQtIIlr+vI0mNLR5
	LzOk2A9+5BtS0oZOysVXiYZT8J3tmAeMje6CbCOoPn6Y/C2ngpkeb58M53I2jZAz50JCTL
	qeOuWapnsMa/sLFrax0apCVS3Gfrufg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mBUs9egSBvGYeRinJOgDw2WAAkCfgyRLykiWVuWRiIE=;
	b=MCJMKvOPAlloNduDvl5R9Nqr3X1GiMNWUrXaQlh7pQ1EhleeMSkaBcDyMEU0b2RP8W2LHx
	y214RyuRgLWX/nJEk+fNnPoNsXBVbAn6N0+mLsuZIeZYhazuwcSGJ7si7UwIuUev0bz4Cp
	qcHnqPQzfWgiYlsjUcloF7eqzF3n+jU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iYJBjZ7J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9296F62522;
	Wed,  9 Dec 2026 14:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EB11F0092B;
	Wed,  9 Dec 2026 14:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828045;
	bh=mBUs9egSBvGYeRinJOgDw2WAAkCfgyRLykiWVuWRiIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iYJBjZ7J6A6CrsxI6N47pPRZ1ZBf9/0iUG5HE96iZCcxnn0j5fLGPMqp9E60HxjL2
	 o79UFfimeTMYxO5ji5TkUnIhl7oMSfdvPsS2iIETu4Poid94DLMPaun2gvB9Tz+vaf
	 AwV5v2+m8sKdhB0tIN90irJg4vJosnVpo5SzBX4qH23LvTTeX96CY3P3tfzBZdG47W
	 e4ChMHqfyq2VQ9gY21EOuvC3BfG0DbEOhYFZwBV+5qbwL8eHjcVkKP3rDwM0Gmfy29
	 ZjkcnrCq1i7rj3B41MsSkb+E6IAJA9nMTHNpyoZDNPNxC8U6QK/tjn1vtk24w4t8z3
	 Fy7S8WX17yDtg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:04 +0100
Subject: [PATCH RFC v3 21/26] exec: don't take the mmap lock of the old mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-21-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=brauner@kernel.org;
 h=from:subject:message-id; bh=j90moLgaGrGYEhKDfyc+cvcFWIAoXFzf2/mKKBp5WOg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs1/mYScPKLJMBPU1rNS2ESMxgPXPEAYO+vy
 x83+WNl7GGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrNQAKCRCOsFbVPuyx
 LZ/sD/9ldYhu11RmJL0tyKDFgSRoJtuCymVCFYXoP0Fxx269cp4tRC72cyce5dJpHYnC5Esedjx
 mtl6sv36jyfXADxbzpmN5Gb2ZlwzbK7z3YReZiMBeQOaO3fFxwSNe40J6AKiySsgrQXldpfolFC
 YsA1UM1zpwt+LXkqfUfVf2WiHzXdY+sM2BPm0zXkg2fmMaAB6ubM+r/oys+8dkk66g8zbHe/TMM
 QzeAKhx0J1a6ocETCyOVzjlGrTkh7j9UE2TmiUY6SDMYnkyyPTF7DEZhFC4CItgc3Xyd1LlJOiE
 7YTvPAIBJiWs+qkn1fLiYeS8FOdrCE1GLoxaPjoXBwFW99QD8RUvQNtXQSZZl4GmQJ7lMt2pc5n
 pYhO62SaNyzYsjYkQDjNEZvccUihVF9Kiv3b6S9BmkiOVyizqKRwHnD1N7PaUAhIYbJpjY/46Og
 cGy6FOqhy5OjKX+ovX5vz262918lyaJQWGUHrJAjNIRR/kLytwZsY8npNM77Xw48bBJaiq0ONi0
 Sl6DmjeQVHGA/WIr+ktT0E3MsapjPKnOwZjnJNn83OUyiNINCX/WoE4CMhRAZ5edsnXrQRg3tsh
 ydMKGaywS1q3xzDf4mjr981VNm8vO2MmfsTwvs4Wl5F86JBd/f+ee/2ZEBjS1rGdTwfv36HHa9m
 DvLCNXBNYgjHFbQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: krzh6kqramrfabecf6969o4qpbf1w7ki
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: ED90B8000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796828045-314938
X-HE-Meta: U2FsdGVkX19czkD8kKKSShJEOKEwq2NNUyX0wh+6qdn+iIO35+eKEO+oRz9U2fOo3KzPpaesZI31L1xqEIimTvLqeZrgDN5Fm6+Kl4A+nu2MjUT7Rd5SFpQEiaj2/BpwOLRfP6iqW83BrJaTLaDeh6feolMUC6uxciUPU9AzrMqDrDyh5cjuLcTNYsxSpGWMIz9HEQInq8MD065NjabHbgMLTyHQN0cjLyGlyUXRBmDcD6LRAUoV0gpH4gO573zW1pR/P/g039uWrBmIj7/G9p9Erqy4X+1cwc6ayBZHMw4eQXN/BcytwniSMzCx2s2D6f8BJNriJuROMeJHEL4D6aZ3MXnFA9pOwA7j5oaD+mm8XYmMPZVi4NddvXkrtsxr9BHMCbObDMgviF9nEYRE28q6cXXG6Wat2dkxpvvxFAS99CZ2FWfOZG7HM3B1QApI32pvUQHnTDktmwhYUx5MkL74lIRRxrq9E+8zdwltQE+AtoaT4JWE7UjJIqJ+GEvJw9cFDD/3rwFI6B7tUG75NBJVkao7V4yVOGOHxYhwxyz4MYCK58tGkt+rQ1vro4QXcsfNF3kBc1SXBXQ9ggijWh24rR68T0kF4pPMw5SR+PsJw75UPuEchVhUosU8V9DeJIwbidFe5a9LaapTY3aZbB/QtqR+xdFLKCtRvOdxn0oyiKQzytMOcoOlRwLTyOeOLi5uQzyb1tOvW8ZS8DHpzYma6Kw++PBsYAA02Gj5ZAh3ArsYhGO/6dMrD/2QxFvlhbaIeDT4ARSTy8ARS3Bz1XEtRTMZlOXeJ2OXqrTHlr6WERyYFNHPU8fS/KaMCEo7dtmx835YuXzJcazQVqP86FlfS+svs1Fpdl1ZGJeVm6b5p9u2jhhwns8zh1qIP5vtAxvp03goDTmSTehMU9z15qX84caobURHb0QRhhEl2NHl+ijR375GRXIJ4ns4MJ3822vwfk0iBk7SzUox7T/
 CYnzWXIL
 CaaV7ewuuBF1+dBTrIdrczzGML+lA2HBJLEY20TVxznJkP0uzbUqXB6dgdcTUlEw7VMulGdAvHAhka6wOMFPho1xC1/7MrMe2APJQSQsUQjmVw3fN28rKwwsSA9X5w5Gxc7oSes/K22r4aHoHExZTUQEJOp+Q4suHY3wTyRJvUobOb4gQZz/i8vh2HMnRZbkSfbMNq1+W5DGsxTH/tB334NiYPYg/TOoQLR9t14OhZwLCui2h75OSYOMCV3XQevXcgmcIEgiXXNz48X/DCwA4pW9aCgdxdCuzcvSwAqJVTUYpG7bYf+4Vx0i2CrYaOgDzBRAu3NDnCc0FXkCQeYwqec7lbPr5Jo7o38CX+M67pnrxvX3Zqqpj5eHHBspUYnkuN0D/vVUwo8tVGoAGzsbpKg5i6adeyZz+JxPsFT+ZhMDHTVwxdOpG4LXzK/RJC18lhibl/b173GwQKInEEyEM89D0bN5E59gFZNwWI8Bmk0kw1cnCzxIqUCSr2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exec_mmap() takes the mmap lock of the old mm for reading while it
switches the task over to the new mm. And it does that with
exec_update_lock held for writing.

That lock was only ever needed for coredumps. The coredump code used to
take the mmap lock for writing and then killed every task using the mm.
So exec had to check for a coredump in progress under the mmap lock
before it left the mm. Commit 7e3c4fb7fc19 ("exec: Check for a pending
fatal signal instead of core_state") replaced that check with
mmap_read_lock_killable(). And since commit 0258b5fd7c71 ("coredump:
Limit coredumps to a single thread group") a coredump doesn't kill
anything outside of its own thread-group and doesn't take the mmap lock
to find tasks anymore. An exec in the same thread-group is serialized
against the coredump in de_thread().

Nothing else relies on the mmap lock to keep a task from leaving its mm.

exit_mm() takes the mmap lock for the same historical reason. The next
patch removes that one.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 351aae7d518c..87ea944d3183 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -861,19 +861,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	if (ret)
 		return ret;
 
-	if (old_mm) {
-		/*
-		 * If there is a pending fatal signal perhaps a signal
-		 * whose default action is to create a coredump get
-		 * out and die instead of going through with the exec.
-		 */
-		ret = mmap_read_lock_killable(old_mm);
-		if (ret) {
-			up_write(&tsk->signal->exec_update_lock);
-			return ret;
-		}
-	}
-
 	task_lock(tsk);
 	membarrier_exec_mmap(mm);
 
@@ -900,7 +887,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	task_unlock(tsk);
 	lru_gen_use_mm(mm);
 	if (old_mm) {
-		mmap_read_unlock(old_mm);
 		BUG_ON(active_mm != old_mm);
 		/* Defer teardown to setup_new_exec(), outside the exec locks. */
 		bprm->old_mm = old_mm;

-- 
2.53.0


