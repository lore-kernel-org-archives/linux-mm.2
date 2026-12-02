Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 336A6606A68B
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=N5jBa4+B
Received: by kanga.kvack.org (Postfix)
	id 3425E6B0607; Tue,  1 Dec 2026 19:28:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 319646B060B; Tue,  1 Dec 2026 19:28:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16C356B060D; Tue,  1 Dec 2026 19:28:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D11FA6B0607
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:28:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1181A160153
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:09 +0000 (UTC)
X-FDA: 85497155898.01.2A4D713
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	by imf04.hostedemail.com (Postfix) with ESMTP id 87D6240008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:28:07 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=N5jBa4+B;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf04.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796171287;
	b=YxYH1r50dYkRum5SoSVwBSVF3ELcR3xFVCn0tkaWUbrvzAbscGMRNMfJpvVQgYpsx+H3kD
	ag12Gr6hyIErBvKPyIgp/hy/2uwBf0QbkiIn8pqSi2/RAo7739pwaVHdjqr/UgNxA67djr
	yCVEKeL8LmVyhLObfveYtfBbgq0itJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796171287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TvaOzU9uY9K6pVARHaGnIoRZymF3YvaskNUDZvpIPDc=;
	b=1Kn+MRcVlU1TIh5UWl8khGNP3bHh2YKDc0M0CSBITdylKlJTqFPdlw6vzabgC1gwV2BbBn
	nhebyenKIqDcYR5CVLyNvjyYf/CFYBIWpl+3AcEL/e8bn23LNVCPWZIa123vu+u9MKP/eA
	cG1cvzNL3nbkSkFINSQ1+/oMI64tPco=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=smtpout1 header.b=N5jBa4+B;
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf04.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 158.69.130.18 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796171287;
	bh=TvaOzU9uY9K6pVARHaGnIoRZymF3YvaskNUDZvpIPDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=N5jBa4+Bqcvls1jHQXE2m2/ZnO5Hx5ghGmNhnwX8r71vkj2EsywaclivPkd01CjnP
	 qxmBrXMte8s9Qj3xzsCZoYWR4HYdB00T0ZfKZewXVRmP/vxIdJr0OpolxNYgW+RZ8V
	 WWxeb9QiKKc4X/S8FX4GYjvLdQtkkHyXh8RXMWo0tU0KRxv3AWiqLHo8qw/eYMiPvy
	 GWJNsYcZKZosReWWgBJ5pYEYrtvR2MBkmRVvs0FLswWbFO5ib9TeFYrZPIaGXHZEO8
	 ad/aHQMYqjHIyR5PrEvjQxrgtbQONch+XNlesij4hgOmqL74r20X3W+VBfgF1T15dz
	 0WGXXPR7J1uHg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfJWV5X0kzYRC;
	Tue, 01 Dec 2026 19:28:06 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: tglx@kernel.org,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kmehltretter@gmail.com
Subject: [PATCH v2 04/13] sched/mmcid: Give no concurrency ID to user workers
Date: Tue,  1 Dec 2026 19:27:52 -0500
Message-ID: <a90ebc59893e6a994c5f93523e688e611960536a.1796169827.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
References: <cover.1796169827.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 87D6240008
X-Stat-Signature: z3kzbn1u5fy8c7dtrkiaq7j37zcsxr5r
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796171287-353348
X-HE-Meta: U2FsdGVkX1/YcSZc18e4zVAwbdqfKyd+FLc6VwkpslYVIoNRsdqZ18Xh5CYNxYdV+HvmUdAIVj9u/TF8SQcnx3UCcNCKiEBn+vRVHvwmViF5pBU5wXFfozE6qhAgsSOA8jwosHLd43zSgal0s12imuxMh8H8SiHUso/uC1HbpBe4k+2J9LrOPMH0FdBdJ5m6whO8CkU8Yt0RreiOz0gg2oox3KqetoSKF7zSfCtubTsi3zK1pYN6M9Cez3sUkCRaRhJ4I/I1xDo4hw/fz4B+S8Mn8mCzWs6JEl7jYAjPAmzTq84BPuyilUSIXXId1bbn7cmfwLJYRggBunuOgqkN/ao8UfJ6P8cSNT6rUPINXQkaIbw4ElWYwxl4STXUgXY0Lcr7WxQ39wzK7eVbF3OPEFMTBN/Z/VXSEB/QLVucqULlEMs75gXCgWgU7QlCX8btl5T1dteJICvu9VWfkiXT3tay9QuDqxlQ9rUEEVSESY4pRXPlsjov4wG4uu30iXIZ/pyhG2b1ksCo9cZAXBD6xZIOlaJTtuypKbmaWwa29Xy60hSs3Dvif8fsC7/KO+6ik3o7cW5YM3XcLWA5GUlNspTYigpCAHIRqouwaAG+cAKWSa1CokjjO+PUt1+w11OTMvDPo97sUDoua56soZ64AXQ3Z8ADVRqhhkMdJNwQxDkUjMmw6qL7jq+njwrT38jsDFjHdYYen79WHA4mjmEm3aB/jgsoraFTGoaoGngfSr4zcH/x7PCeEBKhHxAhl1U5/EDNlFGEhM65xJRqmovTaC81yzIM3/ip2xMJnmUzlY24AHX/ds+TZKGdEM5l/Vd9WypFiU2OQeH9RBBwenhPs6gR5sm7IauWim+2m8RJSBkbvd2xdPsVT7JeYZd50lCcF+rTjMt3HTAx3tl2LPxdnjl8kkbCghiwLX3KWMoW8mJPlNDu1PGHkZ9GPTenqS35bS1gttVXxf+Qf7zxSvR
 7e9s91Ey
 BM8HLh/Z0cIq5cxghOXj+Cxsb4Pa9eAqFKKGwUSahT74fVXQ0weGLhAAm+LJt0ms24VaiGTlKuwbFEIpNgQ+9cCqfsRcaqOdwlbLdGk+bTPJGfkKa0xA8JMwJ79LxP9a2k8SCOR2VvajJW2Xva8vhdBTTAP46DobxA15lrOPm2AqO/aucvc9SD9OsrGQWbhEpu4gKaDhA+jc68u92qcQOqt25GDXLy665IzrUmhvyvZOdzddfNIZyCvgn8gelPGhfq+p8pEoWqu7YaTD0qOqatne6cKBLy806pILBCPDs4txxVCGhBMeyuBZUYO3yYJWvL1Tqd9Vpn+ClPSwQAk3yV7n1yz8b2QEb/yyWWqnYvkcb7ZahHXpW5C+vgrGrSlP4RkdUv1ydb4hBHPfNBchlasxyWdU5xuvYzrRyZLo6I85Zw3Sm1PPjdKY/iy3Dr7tQPF+hCyUwD91aLGA9WjcRg7imRWf9ARV268kYXRueAlp3zIA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The workers of io_uring and vhost are PF_USER_WORKER tasks. They are
threads of the process they work for, created with CLONE_VM. They run
a kernel function until they exit. They never return to user space and
have no rseq area, so nothing reads their CID.

But sched_mm_cid_fork() makes them users of the CIDs, like every task
with an mm. The kernel aims to keep the CIDs below the smaller of two
counts: the users, and the CPUs they may run on. User space can then
keep compact per-CPU data indexed by CID. A worker adds to both counts.
In per task mode, it also keeps a CID which the threads of the process
cannot use.

An io_uring SQPOLL thread without a fixed CPU sets its affinity to all
online CPUs when it starts. set_cpus_allowed_ptr() does not limit this
to the cpuset of the process. The allowed CPUs of the mm only grow, so
they stay wide after the worker exits. The CIDs then spread over more
values than the process has CPUs. They stay below the number of
possible CPUs, so nothing breaks.

In testing, a process in a cpuset of two CPUs created an io_uring with
an SQPOLL thread. Its three threads then read mm_cid values up to 3.
The Sashiko AI review found this case.

Skip user workers in sched_mm_cid_fork(). Their mm_cid.active then
stays 0, so mm_update_cpus_allowed() ignores their affinity changes.
Kernel threads are already skipped, as they have no mm. With this
change, the three threads read mm_cid values of at most 1.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 575813b1ae97..cee702c981e5 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -11091,7 +11091,11 @@ static void sched_mm_cid_fork(struct task_struct *t)
 	struct mm_struct *mm = t->mm;
 	bool percpu;
 
-	if (!mm)
+	/*
+	 * A user worker (io_uring, vhost) never returns to user space and
+	 * has no rseq area. It needs no CID.
+	 */
+	if (!mm || (t->flags & PF_USER_WORKER))
 		return;
 
 	WARN_ON_ONCE(t->mm_cid.cid != MM_CID_UNSET);
-- 
2.47.3


