Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C586606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 17:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+0r+toq
Received: by kanga.kvack.org (Postfix)
	id 10C646B00EF; Tue, 29 Dec 2026 12:17:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 096576B05B0; Tue, 29 Dec 2026 12:17:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9F316B05B2; Tue, 29 Dec 2026 12:17:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B33C66B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 12:17:35 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 24364809B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:17:35 +0000 (UTC)
X-FDA: 85597677270.17.D1FC768
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5367920006
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 17:17:33 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T+0r+toq;
	spf=pass (imf31.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798564653;
	b=Z/kYJ7jSDB90v7mj5n/iuE37AQqcaEPDCsXsO3rEfh364EHMlP7px0WxAS44Y18qMNhnm5
	kn9CG2MVZADBSQ1ToB/stBl1Hjq8/APb/cfgbnzss3MNpeNszgcfL4Nww5HeWKewyjtXpU
	nHAyTCCjpA2d27eGzwd09qKW9ZpV7wg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798564653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6BlRQD+6ul36cJG3iXMPA04n+snJTSM4RbDD8y7jIvk=;
	b=JL+6GlVOyrz+ISk3YNn/8pswmagNB83Ycjr+/FUakbfWK+J/GpR4Ot6xlcchy9xQ3nzt4Y
	YuzlD1xhW58uDlcc2Fbb6IoInKZvL32t7l4aBtF0mvBz2zbHCquHlWecLPGdaVWQx7SIXw
	wbAJ7v1iSfp3yKDrdqg8aXzvlGxwDQ0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T+0r+toq;
	spf=pass (imf31.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 213F14358C;
	Tue, 29 Dec 2026 17:17:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CC71F000DB;
	Tue, 29 Dec 2026 17:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564652;
	bh=6BlRQD+6ul36cJG3iXMPA04n+snJTSM4RbDD8y7jIvk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T+0r+toqKFPuexJgkiNBrt8iROa3XInC7hY5mbc6Nz+MC/Sriu8FqS9rqfJzeqUkq
	 JocQ9P7C/+8jAjwv9SiAfkkWWAtSJCywHvUqGJXzV6adf8cVDZ6XdE8BvdxarqAtN+
	 Uw1Yn7q7dTws4GqjfNh0m3bmft7i6ns/a6g4MnZFcJFRdlAAELIFBpYMJsSKfkBeJ8
	 xbjD65R+tDbwhqGa9avKyqK3UpIfDKuerMeAbv9XO4IOog4jKbgqe3YdIWhzwOEUr9
	 7MGb5pTeJGnxVdbHPvd78J08LqIwY43Rmvx/QOmovbcGewLhoIfn05I7oYa6Nq8x7A
	 Gu6EoHGnj0X5A==
Date: Tue, 29 Dec 2026 18:17:28 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 4/4] sched/cputime: Include all pending vtime in the
 kcpustat readers
Message-ID: <azPrKOZ7IUWcyHfK@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-4-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223131830.478701-4-keisuke.nishimura@inria.fr>
X-Rspam-User:
X-Rspamd-Queue-Id: 5367920006
X-Rspamd-Server: rspam03
X-Stat-Signature: 5a8ed7zz4itajj3hawfqmzzd7m9zf3qo
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798564653-195218
X-HE-Meta: U2FsdGVkX1+UOe2uZ1RJi5z2P+ugQRGMeeSCqVawweOCCOP8jMGrPvsXFQ0/LLIRaml7GiQSntKx9nhcWqEZHZpVs9XP8OqCX7snd6C4wVNDeE93xaNBFzJ0BNLdWFDfFwouaZmVT9bDC5n9utmEquIi1Xtyu/AAUw+9nvKPpUf5ug5TBiot90Dx/LfQbwGV3d4fNdl6Rj8+mu3W14oqL33eaboqtYNGxxa+y7J9+RAUgI35IS0m3QLjnLoubliOpl60A8GeEUHSydSWSD1Es8ocFooHtXDELdaCTJO6dmKmHYgx0804AuSrGD+HOKI79sM1dYagHyHtwjbBSAcn67Yik43Dd4Bu9pXdAMz3qaL9L+nGUsLyMlIiqqvIyP7EsFt7kYCWSD0c04p3n9iTUEOp0i84iiUtPhjjvUh/avTpGU6NggrCycZQcfpZYtbjX8FLD587NCO+0AZYvfXgnSVbIbB1cmv/X2dnua6a3jB6AwJIWeYGAxRxxF/Rd/Ye/uz0mW3u1aEFdTjTBj3cvI3cwZTmhGV1qhgfmQ7TK2DyKTCAOUSPO5UZi+yNwTiV3bvI1M5gte1wClPxvjsUuJlhLoKQ64cpLQINP7k6hsNjvjzS3gMQE/qyJaiTkj7QFZf4QDECT06cnpTaUFSDFvw6PkerwYs8T9zxNIf1GEmB3cK970StEAIVCwu7+nbTUyIUS/Lj3o9zHYx4Ex5UBaCzrh1fHVcjsAue0M832Zxn18wUNDmnZArytSseyJjLxK131PYWcDNQUYD7yzmar4K7yxTlKhSuZqcYomWbuVsW7Kt0FbH0fMCKaiDP23BHUzxsEzXr+C/GsO0FNI570C6PuzzrsmF7aqFHt3/7/5qhdqgH9eHBj6rR8dfysDgtJ+e3HhQVxZ8gGW6FXYrpX2d0c2eAR2t5NCi9DRobHb3d077dtMRCiwDYvMzL2cAavjAx+rd15s4lDTs5kaS
 r0gdXgMM
 pYjLUYDfXuziGSYDhigBL2f69JMfNddPHfOyoVpmG1RE9RHfaHeOjoze+1UQjCHZ7lSKfK0hs5ujJNEX+p/+eqO9zQaEifx0p8IvJD7wWur+3Pv+aAciGoDfjHyoOmhracYHs7LvB1rsVi125T8nJSJz6/0bZltKsJE6QAk7i6TsLfXC/tfL4y4FQMdCxGwXsgg8ji2U5511S3nEQYDuZXtisBbk7YgP/v1cITDbQRnsZ6CnLtO0AoKVAKPJZeSnTgkINb9qKa/sfBWZMwZw1Sp4FHoDWAmIgGfa4w5nZkgHUM+Jr4XoyfWQJNK4iaob/0Bgx+TiIntsTFfa30QI0p+wv+4aqh8yCTgG4qCQCo51mGQwv9W3At0WGKHgQLnS0JNuUOuXOEbnfg9s33/dOB0aNWYfOVwb5oINPaw+LdD4wWWRDwCkwd/L/FgbL8EzYbziCbbgbHA2sFHwPSMF3aHm32w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Wed, Dec 23, 2026 at 02:18:34PM +0100, Keisuke Nishimura a écrit :
> The kcpustat readers only include pending time for the current vtime
> state. For example, pending user time disappears from kcpustat when the
> task enters the kernel, so the reported values can go backwards.
> 
> Add all pending user, system, and guest time of the task running on the
> CPU.
> 
> This does not address the pending time of tasks that have been switched
> out, which is not visible in kcpustat until they run again.
> 
> This is based on the kcpustat part of Frederic's earlier proposal [1].
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.

So the problems are:

1) kcpustat can go backward because, depending on the context, subtick
   accumulation is included or not.

2) subtick deltas from tasks that are no longer on the CPU may have been
   included before but are not anymore.

The thing is, subtick deltas should always be ignored by kcpustat readers
because we never know on which CPUs they will eventually be accounted.

Would something like the below work?

Thanks!

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..f24cc319c2d7 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -861,6 +861,10 @@ void thread_group_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st)
 #endif /* !CONFIG_VIRT_CPU_ACCOUNTING_NATIVE */
 
 #ifdef CONFIG_VIRT_CPU_ACCOUNTING_GEN
+
+/* Roughly 1 msecs */
+#define VTIME_FLUSH_THRESH BIT(20)
+
 static u64 vtime_delta(struct vtime *vtime)
 {
 	unsigned long long clock;
@@ -895,7 +899,7 @@ static void vtime_account_system(struct task_struct *tsk,
 				 struct vtime *vtime)
 {
 	vtime->stime += get_vtime_delta(vtime);
-	if (vtime->stime >= TICK_NSEC) {
+	if (vtime->stime >= VTIME_FLUSH_THRESH) {
 		account_system_time(tsk, irq_count(), vtime->stime);
 		vtime->stime = 0;
 	}
@@ -905,7 +909,7 @@ static void vtime_account_guest(struct task_struct *tsk,
 				struct vtime *vtime)
 {
 	vtime->gtime += get_vtime_delta(vtime);
-	if (vtime->gtime >= TICK_NSEC) {
+	if (vtime->gtime >= VTIME_FLUSH_THRESH) {
 		account_guest_time(tsk, vtime->gtime);
 		vtime->gtime = 0;
 	}
@@ -949,7 +953,7 @@ void vtime_user_exit(struct task_struct *tsk)
 
 	write_seqcount_begin(&vtime->seqcount);
 	vtime->utime += get_vtime_delta(vtime);
-	if (vtime->utime >= TICK_NSEC) {
+	if (vtime->utime >= VTIME_FLUSH_THRESH) {
 		account_user_time(tsk, vtime->utime);
 		vtime->utime = 0;
 	}
@@ -1141,6 +1145,7 @@ static int kcpustat_field_vtime(u64 *cpustat,
 {
 	struct vtime *vtime = &tsk->vtime;
 	unsigned int seq;
+	u64 delta = 0;
 
 	do {
 		int state;
@@ -1163,37 +1168,39 @@ static int kcpustat_field_vtime(u64 *cpustat,
 		switch (usage) {
 		case CPUTIME_SYSTEM:
 			if (state == VTIME_SYS)
-				*val += vtime->stime + vtime_delta(vtime);
+				delta = vtime->stime + vtime_delta(vtime);
 			break;
 		case CPUTIME_USER:
 			if (task_nice(tsk) <= 0)
-				*val += kcpustat_user_vtime(vtime);
+				delta = kcpustat_user_vtime(vtime);
 			break;
 		case CPUTIME_NICE:
 			if (task_nice(tsk) > 0)
-				*val += kcpustat_user_vtime(vtime);
+				delta = kcpustat_user_vtime(vtime);
 			break;
 		case CPUTIME_GUEST:
 			if (state == VTIME_GUEST && task_nice(tsk) <= 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+				delta = vtime->gtime + vtime_delta(vtime);
 			break;
 		case CPUTIME_GUEST_NICE:
 			if (state == VTIME_GUEST && task_nice(tsk) > 0)
-				*val += vtime->gtime + vtime_delta(vtime);
+				delta = vtime->gtime + vtime_delta(vtime);
 			break;
 		case CPUTIME_IDLE:
 			if (state == VTIME_IDLE && !cpu_has_iowait(cpu))
-				*val += vtime_delta(vtime);
+				delta = vtime_delta(vtime);
 			break;
 		case CPUTIME_IOWAIT:
 			if (state == VTIME_IDLE && cpu_has_iowait(cpu))
-				*val += vtime_delta(vtime);
+				delta = vtime_delta(vtime);
 			break;
 		default:
 			break;
 		}
 	} while (read_seqcount_retry(&vtime->seqcount, seq));
 
+	*val += delta & ~(VTIME_FLUSH_THRESH - 1);
+
 	return 0;
 }
 


-- 
Frederic Weisbecker
SUSE Labs

