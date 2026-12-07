Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACFB7606A33C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZ1rQBy8
Received: by kanga.kvack.org (Postfix)
	id 92B246B05CC; Mon,  7 Dec 2026 15:59:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DC486B05CD; Mon,  7 Dec 2026 15:59:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CA566B05CE; Mon,  7 Dec 2026 15:59:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DE7EF6B05CC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:35 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3AB56C0AD7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:29 +0000 (UTC)
X-FDA: 85518402858.07.ADE793C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 64C0EC0011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:27 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JZ1rQBy8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677167;
	b=BSJRUfJ4rc92qAhtztIM9Tou4Ss59JOFw7U0K4eJdXPXlqj0tyoY89UjvyZEmNqKCbWhsc
	Y32s7wLaYgDagbRJLb2FoFeM+VBcfzFHxuSyk2rj7cyyFcRjVE0e5UyzPQf7m00XvCZjzu
	f2qgX7FHd/nSl08xw0gdNNAcO8SzYgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	b=T1xQVNaoCTEy71IrYviuzFXdQzG1EKPozQU4rqicXFcg0OSXNCJFDeglOP3KDOFWnQhr25
	0jrGiSqMjbs0rElWrOqpw8jKpi+keKgRrQ98msIip3pqJlimujHIKmg7N6Nkew0mlNoczh
	WrX1wMoELiTe0jVpY11tx24S1CzztAs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JZ1rQBy8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDAA44048E;
	Mon,  7 Dec 2026 20:59:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C773F1F00A18;
	Mon,  7 Dec 2026 20:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677166;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JZ1rQBy8jQCYj1kpNBbtNdIhyJJuQQ42f5BtpFhmap/csQCmTWUbQPDxJYspqEwYg
	 btvxceA2gaoQ0Vd0qzpfhEixFb57F339xrzwhO6axMUDD9zddedwQea/PZd/n6XuF2
	 1KiztaY+Kz13bd15ZtQG5iquVGqv3hczCLaDgFlVkj2gJdrDNB06uT71HTaj9npms3
	 PYNgqI2QHQZsnENkB0ZsgfmYN/OMdI8AE+fwTDhXV2WmBtEhyi5E+Z6AL29N6q+eqI
	 kLE1Y/n6OCr0GV0NUuFoVnQ+QTBnyh1FV4N8/7fnTs6i4MK8LjE/kL4CNPUlpEhkaW
	 BemA1+s2FjGrQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:22 +0100
Subject: [PATCH RFC v2 17/21] exit: don't take the mmap lock in exit_mm()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-17-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CaYSwCwf/fMoSViY/vIeFS7FrBHZLRthgFYXR8dWoo8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3W6QEvmkcKEfgic+Zk1OnWZGJWs5jcu7yrn
 Us0xg8wrySJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd1gAKCRCOsFbVPuyx
 LTHeEACQAK8GpgyG6RHd2OPkrBNomKSRcNjRlIqSjp/7NqKsidp0S+uDeTLgZwNBZSAIC4sv6Yd
 42A8sD5/LiN9zFvxI6EqH+MhjTQWKXh8oCPBrdBpM91Dp0kwUFnktBbtrRReI55DKtdXyr27wcM
 87tPez0oO34lbM/wsEVAMphUJsFbl7+hCDoc+p4Qb78RVYNk94XOJla1kroe8Tyud2PsdRH2ji1
 aNFz6AKT0Vk502qnMFXC8P7bKhZ4/RbRFZ6fJ76KTVYs3zz+dKaPpPR/EHpywTV1shuZ9AXWkMT
 QSPdyUBeccrWSJqiv3RsMQQAxs26pVcV+QWRZtiXeUCRRgjYnImPW0Ir7MdV1Z9xIFMTolYZNJ2
 BaQV4BatDaCEPpIEPs6tkbH+ti7pE3gLx2CNLGBBYpp3+3ttetzvjJa+HIVbmp2qYaO2SRtl18D
 v6jbkeS4Bxnqy2oYzdtl7QTg9+nRHqByuIWQXZUz/xzLd+DCkzKvXiIPixv5cUlvIAXtr2K+V17
 4kkwjKvSLZsHFrckUjVqCz3oSUCzcqfmrSCg+4v/M+S6N7OyiMGVqQcd0c6dZ9jFfY7X17D5GDo
 L4J3D9iiZqsqhgp4v1/n88y1+Worp6b7uL2aCv3L7SG9RJPzbSFmXs1/FFAPAL61I5Ixc7tMdca
 8bsbozBI2w8K9Kw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 3s3m51m1gefdrufnioz5d49yq4ixgkqb
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 64C0EC0011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796677167-534650
X-HE-Meta: U2FsdGVkX193qIOBIgk4GJJHWTk1/F4LQEuwUpwl10IAmUHKBVWLbfI5RprXjisFWJQLddOBCzppFNKOfY/G3J86Q0tYYADBaGirg/SC2sDfqCk5lioSKWXTthRg2gpY+qdiy3eW0KHZdLjuqBRZzaQJyp0XVeNCz/09/Be247SdbzYvqmiQNTCD4TETAGvyOgX9jKX+dufPipItoHo4fof5wyinp8G3yFyLIs0bnJRktWbR1Gt0H8khnRjv4uqAydN/r6gw7L6/rQJN7Y4bBKuo7txPV+cT3cf8bEUpv6fIUxymyArR6yB/0A1QqdR7PjciUZU+OKrd97eIxOvLfrK1+JPBcXcyxq7+7XY5Zjk+oCfFNtZgTVwPZjgjt1m+3hL7Moz/AiW73XKS01Q2hiOhf2TkOoW6gjwZHvNsO5EPYntZ0080OKTifRAUi6shEENTwoIbixKnEXLI0SkkwEI4rFTLy7nV/uZLD/NwOSwBiaGL2emE94cahQRDk9RJCT0viooz+xuXjYaw7xu/8no0SgEd7DmQIpoV3OQ0NFbqfjUwLxM0E0SjVmfXV/VL6adF36yJZ7r+r8RFe/LHpnGUlGNnpXBo0XPNoH4bYagh44osNkAjqFP7Qbd2SOtK1GzmqnSsOH60J6zvbQeVgK60Z1IpPen7+A9kiFCE+r6QJelSiM/Js/ST/korNmoJII9kA9JaCnN+MJxX9p6khuvtGKf4kH9uFdrfM2RJD6dpIi3Tskz63F1tgQ5gY4wyLtMFVpmMbFYU+rCo2n1iczuSMAc8lkZJlFtIFtYUh5PQeHBkF3uDtJfpTK89PBy8gHl2eHiV+qh5krb2kfcAu1klGoD7zl2zJQ2RRRTSpe9TSWKk9z21oOHZzLZJq/ulay0pwDUtjhLcI/+pCuPR050HXSecfeVDqTIU11Zw5z9NWbo1VN42r59qWmT4vMDHWCH4CC1Oq6VUjaqZuo0
 L9KV5B9U
 5L9wD/GCLjDs6HY4i7DKnvNKpN+WbM5QTNe5h9jJs5C+3HLnHLH3NTym4vRIJf/HwG2YH4kWAxlFLnJ4EhvEl000vJwVu+df76gAlBSBZYpgz9g4+IBKzsKArM8+wFogPEoEQlrTxiYTKlm+hGvgwv8FFraRUz+hEzEUl9sktaFYXdLvhyo+amaAD/aML23MOuP2HKYNoVUoU3nPJ6Cqlj5orytf6/6PvPiWH0aR1wHPgiSotfVt7Hbwug+FnGLlZZnl/uuGRf5Ekcj/FGmSWRDP778psYT/TGmoIxGy9jGiP6UblpDQPqG8dgDVmx0TdkUncR0HGSn/70C/GLr7XM0TzMYjGz3fJU55Ba7w/V+RWLvSqUGU86HuGTEoUnyjHu/PktuRE81vf+fl2zqtT6oucmk731Jnap48hnVxyOzXV45urm2H5dWIbsEZMIa0WyPWHroJepCvtdXcXaJfVqJds2XupH8uRfO5HqxeNjUbOE0hgCaaGrMOMSPYERHtorp1tW2eylsEyaO0=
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


