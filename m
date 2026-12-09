Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B504A606A687
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHOThU3J
Received: by kanga.kvack.org (Postfix)
	id EE9B76B05D6; Wed,  9 Dec 2026 09:54:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D88236B05D7; Wed,  9 Dec 2026 09:54:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2A2B6B05D8; Wed,  9 Dec 2026 09:54:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B3156B05D6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:54:11 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 361B11603EF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:11 +0000 (UTC)
X-FDA: 85524739902.22.09BE819
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6B6781C0003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:54:09 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KHOThU3J;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828049;
	b=NjvbTdhIrBCECPoEo3CSpt4A2KjuX5DJi29XeasgLwYr7wdV3H8VPHOqf4HAxCfClX60vk
	3MmU+Ykm5jlZuYS8EmLXdKWTZlVEpHxCSOYWcfk3bXQxnPCCI/zEdchYVLEdTlWqkdiSEK
	tC0xjE/cH8EOnPvD6mNhQIRWsyxydVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	b=5TDsekeOuPV7X4Xpj6h16oqPAWB/M+fEFu2bz/0JH/mIneP6hVGsZ7tn4Dl2Jbi5WtDENv
	r21iuvC4JJmFX19o7Q6OWDchcoqe0G/QKw6+PrwHBUdNn82xmviMKkda0JmlXrQ5evMmgK
	mIttJvB9p80Dyr2jh9DaBrd+JRqOsTE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KHOThU3J;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B86A645636;
	Wed,  9 Dec 2026 14:54:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B8B1F00A1B;
	Wed,  9 Dec 2026 14:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828048;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KHOThU3J0wlI6ybB69bCaJPrLAOJmh8F/5CxlRcS5UxbBI7yPtwlbkiNCd9fRx4tE
	 CTViPudL5AdTc9n2jMdhZTI/K3OKYhqU/ui8/08vi8Z6xGOIKrf0ngAkEhMkSDcSwm
	 Vpq8BubkERlTruQ5EK8DrkyHOtNFMKLb9ZWqhZ9E/8sRl/Kytfiiq77rwKDmvMsUgB
	 H0sXdphXP/U2KqTAx8szzXwGMbsQEyqPJYe7NyvhFGCSOVeqSsfNmz7ZvRech4UGCV
	 9sqBCNF9OJiqDA5nYiZqrlfHzUHF2/DWt6nbBc1f1TvBFRVIPjc17h7nzydD0OFBRL
	 GZAG+SZ+CMvQQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:05 +0100
Subject: [PATCH RFC v3 22/26] exit: don't take the mmap lock in exit_mm()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-22-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CaYSwCwf/fMoSViY/vIeFS7FrBHZLRthgFYXR8dWoo8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs2JpXi42WvNMxophigfBGpJO4/dmMdul8+F
 rzxfvEqLzCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrNgAKCRCOsFbVPuyx
 LRvGEADjhwK7F263p4mM5S3fI4ObdIAJxxQdvxLvRnvVvdFlYVGhZkOqClVuabBpEGDsBBnp0mW
 Jwg9Nq411MExo76FH8z2QuXX60xSJ34xZHKz1hVSNzwHmM5GLm6xYIWjOxEyZe76kUHZc/n0L51
 9vfi+904b66x1EZ4ZYIk0wOtwoCyAFW/EGDql2oatjxEGUiEDuucmnSGHGacjl5w6t21SNf+Hpj
 v92RSMQwtUrdjsmyv/s6L2kx0QTtY5fpEapl0SkWIz6h9tHd/GhH8hEXTmYnlRX1eAWo9GeRoUE
 9t83EmUMtSnXk6DIixzWMKqz1FMYdebzhKqOgjacC6vNFcaO8kRdlVB7S4qTRP5r4385EZ4wThe
 +KuRpr/FfDPWzvT8Jf9iicBuVKxfJAI3gcpwNtjWu2E1JtZ5v7l2NT8HIUgQmKUJkCDvNv1sIUC
 yi55eLTFyxJ9nRgDqKa7MWUH7c+STirBLIyNk52RX3Aul05eEEmxly+Fr0U4qd7ffm9VRoc67N4
 aoKacLjH5aG/4O85u49dW+1wT4rQEQ0YzP+sFwDL3gYFLjfwskh/anRx9wMX8pye4QA1u6mg1pC
 9C8nMFzhrcpZgjsQug17DZVvJlno212U3Mu9MkWaiuXGdSJB8oRG5wg68AW9RFzcpD/z9j9hTHf
 ugeW+z0opBQ5PgQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6B6781C0003
X-Rspam-User:
X-Stat-Signature: rp68kb1b49addpds89hie1cesdwpxxns
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796828049-366303
X-HE-Meta: U2FsdGVkX19e6ITAAlhNMZz/PTZzOHX2T9Nxt4Y7sf66lFTmm5xfu4mqQpyPAUWT1BaHhem1SFdx4zOMWwDWKbWGuu0QEcSWbwtFiWIzSy6vndiuLl6H4rJIO4WLKL/Laz8SMNATQasj+eVm5iuf6Zl7WwaVpFMZmuQAdODx7gUkyHhwdHSKn8OpDp+PwfYJHkKSWbSOAJ5DsMzNH8iWV+0eECWlcVmnp17JYTE7T+9JR3CMpVliT5m5f7+mKDPUUolLcMbR3ZF97W/oUaP+QOrto9vHndIXcZ4SLlaeyPagXXuCE+zkxow23OJRD9BZF3sRaNmwLdoKsWQdPNI/Ou/be9txdLTwnePThvX8TW5W2icdSeHGnq6afV6SeXMUuRtGH/dT6RgTd3vSReTqrp7mmt6bpxF0ii7vIbG3mbyNtGqKNB3pmBPLsfQiY1MTTMwPvRr6KEnkO9/bSPx1mGxqbzpV1ZN4NBPDBlwRXGN/vsLUlFwLHo9NQ7keN/acCAs3FP5JRD6ytYWqKkwNeUdeR9bJT9KC6VvMh/XR+Avwe8SEYX6LMqbe7x+7lez7MvidkZnSbKVqsYj5cHezZ2PMimItOj2u0p7m4TfH465W1j5cX3mT1ll8gXwmtuPYTMHZJQDC3Jf4bfEYAghbBtdP5LdO62jnqWqvyQ2LMUFyGYRm2Vri0c9nTN9wCf0YxQgLbczLkRyflgMZcladOR9bh9Ks4H6J5+LeFsLUfq8xFHgz4LEF2oYfJCIidgXPbCg3kTX/be6rGPOx5kkZoe1kCTsq3zR1VxejRqvid++zAaHcMh1LtdJ/fstWAxVP3/h1tSsWcnGrOvWKIDF8xBoMknLLcy7RUSbjAhhowfQyLpUF+6VJl3ACtXOHQvppcUJ0hP8BzZa2FxRo0gxD1gmZQ/9X/4BsMfUI+zyxBpJYkJQ/Fqf5qabQJ6mEr/l3AIMOeqkr4pLprSsOt5W
 32AAV+KI
 5gArt5gwIE4pn+wj4CtPXM/XeArC9HbiZwBcTUkm8jAg839ocWvTbOmlAAiyeJINiksRI8zI5495JUkHo3bwavyw25UYi69N8IpIxlbGQXWJXf16Cr6Ax4Nt4qMVltI9b8ACyh5/HjO8i5nD0ljKrodCvdNi6WZ9Z0xYhqLojYi1yKKj0Huy4+f8k8haFL+JylsimGmttLcJDs/RzaR+WSO7OwDOWZreFZRUqouPQP20i1umfVuRzOyd3fRGfJQznif/VaX2pOt1VztmGiKE3V3M0C7xiaovcOFkyFIwrdZXVLj1PiF2iiBEHTQDSX+Lmd6Y3o/Vsh6Y6K6qbTvpZ8SJFkoeyKQWRNhP3KdvSgrd2aCyOeI2Q0HCGRjQ8/CpwKboN9LJoXX1V5GslZJNdKcupxPp2DjPzwz5VApt1hEMFfgmKPLYuTrX7MMbNywmIaN6VRm32uktvC3uyPH37N29PwygurspzMI+KNHdTuvf7rgAubnEuSAdaYbo5soaoLYhzL4KHJUfn5bY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exit_mm() takes the mmap lock for reading around clearing current->mm.
That goes back to 2003 (cf. [1]). A coredump took the lock for writing
and counted every thread that had an mm in mm->core_waiters. An exiting
thread had to look at core_waiters and clear its mm without the dumping
thread getting in between.

Commit 92307383082d ("coredump:  Don't perform any cleanups before
dumping core") moved that check into coredump_task_exit() which runs
before exit_mm(). And commit 0258b5fd7c71 ("coredump: Limit coredumps to
a single thread group") moved core_state into signal_struct and the
check under siglock. Since then the lock in exit_mm() doesn't protect
anything a coredump looks at.

So don't take it.

While at it, drop the comment that calls task_lock() more a memory
barrier than a real lock. It's the only lock that's left around clearing
current->mm.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/history/history.git/commit/?id=99365bd4725d431255ff4bdd51fb3dca60c47322

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/exit.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..38de318a07aa 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -559,10 +559,8 @@ static void exit_mm(void)
 
 	sched_cache_exit_mm(current);
 
-	mmap_read_lock(mm);
 	mmgrab_lazy_tlb(mm);
 	BUG_ON(mm != current->active_mm);
-	/* more a memory barrier than a real lock */
 	task_lock(current);
 	/*
 	 * When a thread stops operating on an address space, the loop
@@ -581,7 +579,6 @@ static void exit_mm(void)
 	enter_lazy_tlb(mm, current);
 	local_irq_enable();
 	task_unlock(current);
-	mmap_read_unlock(mm);
 	mm_update_next_owner(mm);
 	mmput(mm);
 	if (test_thread_flag(TIF_MEMDIE))

-- 
2.53.0


