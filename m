Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB85A606A337
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=AtAH/Ww2
Received: by kanga.kvack.org (Postfix)
	id D2EF86B05B4; Wed, 23 Dec 2026 08:19:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D06916B05B5; Wed, 23 Dec 2026 08:19:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1C7E6B05B6; Wed, 23 Dec 2026 08:19:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D2966B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:19:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0FE171407A1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:24 +0000 (UTC)
X-FDA: 85575304248.29.16DF444
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	by imf31.hostedemail.com (Postfix) with ESMTP id 25D2E20006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="AtAH/Ww2";
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf31.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798031962;
	b=XhPjrilUnlsc9CkF9OSlrVdR1x/JZOlLVo7eetcuYSSlXC/oH4ERSW9FKkOSD93PftqRSC
	wV4LRln3g19/ohyB+DVB5UOPbo8jehiz1GScc934SWqgQ5vk7ZyE1bwbRsS2ldFEjiGH4f
	ZDM6xjfCKj4mXnTZS0nt8CwvIz4aPrQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798031962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GOYKnqW8S76bRaqexDNb7rwAWZ/9y4fBofwyOG/gKXc=;
	b=vQQpw4CCKVMk4VnH5kyVLj5QX+L3Br0ckxBVW4S9tJIxcB6OWp4sE+hlCs3h5K3IyCERfy
	8L8DqF4rNIkZHSpMfMoiOIOY9NypgSRq8CAMVKdo66uDAnWe7gtnewAwUQJdPsPG/aSLFz
	oFkEtIhfGAILFOq5YF9u9LSOL06I6Sw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="AtAH/Ww2";
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf31.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GOYKnqW8S76bRaqexDNb7rwAWZ/9y4fBofwyOG/gKXc=;
  b=AtAH/Ww2NUmugY7lGnuc3yuRbH/LZJ7+IL/KOnB480ENL6pUrKyOrKDj
   pXChAGto7Ze7dvWZbWVAb0gWtnoDrt+t1xY6Z7F0N7tZc1XMhpXrS7pQi
   mUM4K2DewdTHcY9QB2l4lXrfVwXiqbxHvs+QTq8xSOv78Ql+dBKpPGn5S
   U=;
X-CSE-ConnectionGUID: NuyeK6e4SdyOPLTFxkjGuw==
X-CSE-MsgGUID: s6vof9fbRxSfjDO00E5YqQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753752"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:21 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Frederic Weisbecker <frederic@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime at exit
Date: Wed, 23 Dec 2026 14:18:32 +0100
Message-Id: <20261223131830.478701-3-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 25D2E20006
X-Stat-Signature: tdofee6eid9fogkn4p7yxjkg9xb75uej
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798031961-979303
X-HE-Meta: U2FsdGVkX1+VXCDzG5hBV9GB94X/KVcP03mIdp/LXMqVEmWws3qMnguUjev9108DytycYp4EdnrIrvEZmd2oCWGlXm1ap0PCQTWPeJtWFEH5jBOTPgCDsbpLso4CM701LIaVL5jklH5oNxx5dSt+ie/X8pBxCoOc5AVLwEbovVDwyy5mqOXYIX8ymxtoYkld6E8q9P6WohEGiWO4Urlxu65jbb/OmAk2fvgUru5wxID2sBkhHKZn0/0u5nx4S9aRWEFXLVArrqlc7hF2SW8Pt8LVa8gR3hUD0qvhohFoXLabIHt5ZmtiMFcviQ/2GNCNh5bVD8jJGFrdsRK3RoWKZ2iaDwVynCZhLWTWk9k6NVP5r/mMIax27LuTaKR2fSOVUWWAS/4tmCQR2obFDio0fW1BIIZYyLFvzZyUgEprnkRmcFdt+Dd8qEfmElfJ2c0hQclVxKZiod9Z0r1bZjUrtGZm53og41wf5zzupRc+5KP/YDcI24K9zO9xvU98oMc5cCZqWMql6+roi+4dEL2Y47exubWRLp2kYHDoRCDZRONOTPn80Y1MZ5KLhKyVrSIgRg5SdCknfdqVa/H1hcl6/Xh8nGWY4RKBcYwcRjC2fItelsECz4vhbLl/tA67rnuSVGk2L584WGPcHJfHF1/4CS6RUtgSfuUNjHoR+5KuWB6Mp9sKtNRJI6gr+6YAhZnnJnQPScWF+BdqPdegaYQcrqw9NSmj4uQzsPGBbHKPIHyNF6drZESWZk2QcytY+/v+en+h4GLj2o4AMEnTzILAVCVrxlpHChwQX49TjSP2MdhcQsDkcT0/6gQuMlFeRLidnRBTbxk433McmS/rjI7rN2j2P+3MP3Y5RzCyMF6Uj47x+gIpczu9pr8g46JA5gpc8o1eqn8MWBRFY4Nljp6USMxsqfUe2KFjCcnAiM9PGTBsI7y9nceHkBV3cmv0e0xrhUvt/bO3e9sHZsG9ZFg
 CWyA7U5O
 W+UfHG9kgSmiU8zosJ1vaWxIalEkQ0wN0irG9kGDSHIJah+4ZIvuIhM6NsS8yC/7PRPDd2GxIbifaSTidOZUPW0DEgcW1wKlH7S7P+bPGlM+KdxYcNDKr99K1Due8UO3xqR//mdOX59Bbr0FCyXHOGNWIFvY7KAQiGBflyP0yeK6gOTwP1yOTwN1BJQGweHT0XTU0rv+NFMnLFiA9bQvAM0oKbnMvduWD0tyuAHCiXfCXDbfi6Z/hRFpp231tFL2f1gqsItxxKtojahIEwB0KPD6wmz2pX00K5fCr2C/2QDQKTFk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With generic vtime, an exiting task calls __exit_signal() in VTIME_SYS.
task_cputime() then only adds the pending system time, so the pending
user time of an exiting thread is lost from the thread group's utime.

Flush pending user and guest vtime in do_exit(). The task does not return
to userspace, so only system time can become pending after this.

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- New patch.
---
 include/linux/vtime.h  |  2 ++
 kernel/exit.c          |  2 ++
 kernel/sched/cputime.c | 23 +++++++++++++++++++++++
 3 files changed, 27 insertions(+)

diff --git a/include/linux/vtime.h b/include/linux/vtime.h
index 82825e775499..82a27f9d951a 100644
--- a/include/linux/vtime.h
+++ b/include/linux/vtime.h
@@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
 extern void vtime_guest_enter(struct task_struct *tsk);
 extern void vtime_guest_exit(struct task_struct *tsk);
 extern void vtime_init_idle(struct task_struct *tsk, int cpu);
+extern void vtime_exit_task(struct task_struct *tsk);
 #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
 static inline void vtime_user_enter(struct task_struct *tsk) { }
 static inline void vtime_user_exit(struct task_struct *tsk) { }
 static inline void vtime_guest_enter(struct task_struct *tsk) { }
 static inline void vtime_guest_exit(struct task_struct *tsk) { }
 static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
+static inline void vtime_exit_task(struct task_struct *tsk) { }
 #endif
 
 static inline bool vtime_generic_enabled_cpu(int cpu)
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..125b1923a074 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -71,6 +71,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/uaccess.h>
 #include <linux/pidfs.h>
+#include <linux/vtime.h>
 
 #include <uapi/linux/wait.h>
 
@@ -923,6 +924,7 @@ void __noreturn do_exit(long code)
 
 	seccomp_filter_release(tsk);
 
+	vtime_exit_task(tsk);
 	acct_update_integrals(tsk);
 	group_dead = atomic_dec_and_test(&tsk->signal->live);
 	if (group_dead) {
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 822c55a5e4a0..8241fb37df0d 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct *prev)
 	write_seqcount_end(&vtime->seqcount);
 }
 
+/*
+ * Flush the pending user and guest time of the exiting current task. It does
+ * not return to userspace, so only system time can become pending after this.
+ */
+void vtime_exit_task(struct task_struct *tsk)
+{
+	struct vtime *vtime = &tsk->vtime;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	write_seqcount_begin(&vtime->seqcount);
+	if (vtime->utime) {
+		account_user_time(tsk, vtime->utime);
+		vtime->utime = 0;
+	}
+	if (vtime->gtime) {
+		account_guest_time(tsk, vtime->gtime);
+		vtime->gtime = 0;
+	}
+	write_seqcount_end(&vtime->seqcount);
+	local_irq_restore(flags);
+}
+
 void vtime_init_idle(struct task_struct *t, int cpu)
 {
 	struct vtime *vtime = &t->vtime;
-- 
2.34.1


