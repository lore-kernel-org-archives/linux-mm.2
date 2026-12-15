Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3940B606A327
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A1ehMqML
Received: by kanga.kvack.org (Postfix)
	id 48B586B05B7; Tue, 15 Dec 2026 06:21:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43BEA6B05B9; Tue, 15 Dec 2026 06:21:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 303BC6B05BA; Tue, 15 Dec 2026 06:21:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 01FFC6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:21:25 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D7E75C06CA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:24 +0000 (UTC)
X-FDA: 85545976488.29.F979716
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6124714000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:21 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=A1ehMqML;
	spf=pass (imf09.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.25 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333683;
	b=v4YDIglBiT5o7cJc2iYjGoy4QEdO6njchyxKA9r6iWRMfAbK2i4grQPd0ogbdJG/5v2xEl
	clgbI+lmxJYAiB5Rb0yGBJFeymvlolmQkYDFu0e2TwssFFxrEWXRkYX1GwpyRrk8bPXRWV
	JWin5MpI79KV64my3irUD80W478eRSs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9vCzm43B2B5Vq3x3RLbILqiM9/OPC90ZLaK9AkatpjM=;
	b=YxXxfx4ebT8XDYB3BB/APqMeHIAEeS8a2YMwc0FvHQ2KUWu1EtI6YT3H+lItXTTJwBbnRs
	lpb9eO7VNwEIiW3EMP/g/VJPsK0gvTJEc/yQIjOxc9+iGxvaO6y0P/Xj843rS9ocqmmL8T
	o9GHCT74cffGLG4suLJPxJ6xTwDigjE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=A1ehMqML;
	spf=pass (imf09.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.25 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cCXZnkqYOYx0AqJwvEiOWipArlN/uIBA7vXrmJdks0A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333680; v=1; x=1797938480;
 b=A1ehMqMLwba23+NDtQ0bT4u2LDyl7ozQKFkHJ2MR6rg0QH/Ta7dMU87cqxFMkLxNKd1AtBlp
 11k6zL1WAPUS0JAIDXZYEL1k4h6Xf2AKaMan9rzzojq1AaCVCfwNDlJWCTvXqbpgRCGCe8A0VJu
 xc8fgFvuZ9I4EwxY07K/bymU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 42f136daa3b13cf2;
	Tue, 15 Dec 2026 11:21:19 +0000
X-Mizu-Trace-ID: 42f136daa3b13cf2
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID accounting
Date: Tue, 15 Dec 2026 11:21:08 +0000
Message-ID: <20261215112109.2101048-3-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6124714000A
X-Rspam-User:
X-Stat-Signature: okz46sdg1kup19ekfz6pfd3s5r9ofjts
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797333681-149693
X-HE-Meta: U2FsdGVkX1+bhd4waG2sKPJuXRlQ3qt59RNOmm2RkvJJBfd6jC3PDo8mpd38+IFM6eafGAqi2QRcnXNNzI8lqZ6pLetNJfR1usvI9eI9XWm/I1RnfFycUb1fLg/M5jRC3lvf4BW1+7GakzKSZDX/xrICh5Rod1VPCtFBkmERhabsT1QWZNpOuky4gHGZ62WZ6XmshU8qytHFDA+Og8+A9uPxAPBoRSDcX2cYv837jardgn2LGqrdg5w3Y9VBATSksZoUUpFol1d0iyx9vEvRa+/oYmKkxDpA9uhfpsxy54u52ihPrlUZX9MHd+J7cZyRV4zZV4lfGO5H0pqPOfGJsLNJ+EhQiULgqcQVM7MtfNDydQhavdKrTjHWQpdWW2oxkPMXI3C4t6Rbbr9IfFDaJExDU7vPKG3ar9R+wbjaRCaiW4HPF6vGLNTqj1w9MbekD27yZ6HF04MCvOU3tyVOnKX3JqSwJt6o3/kTwG7Xgr6uFqEKq3limyKVkPfQcIZDZyQAxCW0BfPGm0z8nCEVqNhi1vG1ALy0yF743hYd0biQoOWpVPIh2RJa2c1QqFg5ofqr2pKLEBk93B0r3TGocPkS/HTp6Ay30TeKe1gjovGaQ0SlzPP+w2M8x8HvmVdy4UEtcYOG26ZvuRaIjMXl9pVcq5MJKlhvuxaz9W3XyLer0SeKSg2fini7zrCj98ssBzMWvFIXAHC+Pg3D80s/LZ4KfOwhkChr4F2VCicZIsXYlMw381s2GB54K9MdT5imqYTg72dqZAP9PFgczMRcP1HUqw/SdMLQY0zClKc/r1j6vGS9/Bxpg1CAGTBsOumIZL0IuarMOUowRq2O/6H99URXUBa/yn2pAjHwrx1QrjuhqBte+Vp/Dj4S9/kXxvEHC2lfUTX3bdhRJUmAz54fgkkA96x3oMl2lClCwJ/ge5Wtkl58G4zaCYbsbbsnP8SgRQmSFkhCUqq73CurCq3
 kdx5BkEE
 FZNg8RkBv+6n54fC+WjRPVRsJjvvXcTIvQgQ4ZiG86XGNw2DSDT7ZbF68zE96ajwF5Cges5hTyHoYcwwEI6iXD5lSognG7ETHQANdWPSDd3VxwuaQTJjLMYW+V2kt2h6FvFjZueYfQfKCu9mQNRscF09LUkqmtbD7amWHnBfigBsfRSQ0qs+8ebBzKJ+ddwb3mpZQaZ68lx+AV+qhI3ed/Yt9N8073U42xdaP6WR8rIoRz34q33N5ZZDIu+xlBf+6JbABAQfMAbXXdIO9viW59EvCXKkc9lzCvAowaBulkFnMfI/HlDSLyK5W6xUm6r5+UHbT+R7xzkvmkGNaofYD/6pnmBlgbozez/kjmQQqdVCZw9Xz2eOY9cwIuSZboGM1QwN5ed/nVGdLpAb/Gm3ye0NvSDltMXNLvfCRz0kgsn/TGT8CNvbFdOyE8ggEaZj1wkvJgscaiNB/RdOv9HpZLaPiN7EMKBzqDr5UgNJxDHA9H8slytYmXMlt4cgjX7f57GhR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TGID record is still thin. tgid_stats_add_task() only
accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
nvcsw and nivcsw, and everything else in the record stays zero.
Thomas has to count every thread himself to get the rest, which
is the exact overhead he wanted rid of.

You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
assign instead of adding, and bacct sets per task identity fields
that make no sense summed across a group. So this adds an accumulate
version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
and does the rest in tgid_stats_add_task() itself.

Sums across the group, ac_minflt, ac_majflt, the scaled times,
coremem, virtmem and the read and write stats. Max, not sum, for
hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
in ac_tgetime, set from the group leader, not summed. Well, the
counter bit is a edge case within itself, dead threads counted once
at exit, live threads counted on each query, the live scan is never
written back so a thread is never counted twice..

Hiwater and exe are sampled once per group, outside the siglock.
Yiyang pointed out every thread shares one mm, so reading it per
thread just bounces mm_users for the same numbers, and sashiko
flagged get_task_mm() and get_task_exe_file() taking alloc_lock
under siglock with IRQs off, mmput() can sleep in there. So the
query path picks one live thread under the sighand lock, drops
the lock, then samples that thread. The exit path samples the
exiting thread before taking siglock, taskstats runs before
exit_mm() so the mm is still there. A failed sample leaves the
stored exe alone instead of clobbering it with zeroes when the
leader is already going away.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/tsacct_kern.h |  3 ++
 kernel/taskstats.c          | 92 ++++++++++++++++++++++++++++++++++++-
 kernel/tsacct.c             | 23 ++++++++++
 3 files changed, 116 insertions(+), 2 deletions(-)

diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
index d8ddce26e..01f06f331 100644
--- a/include/linux/tsacct_kern.h
+++ b/include/linux/tsacct_kern.h
@@ -23,12 +23,15 @@ static inline void bacct_add_tsk(struct user_namespace *user_ns,
 
 #ifdef CONFIG_TASK_XACCT
 extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p);
+extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p);
 extern void acct_update_integrals(struct task_struct *tsk);
 extern void acct_account_cputime(struct task_struct *tsk);
 extern void acct_clear_integrals(struct task_struct *tsk);
 #else
 static inline void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 {}
+static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{}
 static inline void acct_update_integrals(struct task_struct *tsk)
 {}
 static inline void acct_account_cputime(struct task_struct *tsk)
diff --git a/kernel/taskstats.c b/kernel/taskstats.c
index bf517788b..a5d5e88b8 100644
--- a/kernel/taskstats.c
+++ b/kernel/taskstats.c
@@ -22,6 +22,8 @@
 #include <net/genetlink.h>
 #include <linux/atomic.h>
 #include <linux/sched/cputime.h>
+#include <linux/sched/mm.h>
+#include <linux/mm.h>
 
 /*
  * Maximum length of a cpumask that can be specified in
@@ -212,7 +214,7 @@ static int fill_stats_for_pid(pid_t pid, struct taskstats *stats)
 static void tgid_stats_add_task(struct taskstats *stats,
 				struct task_struct *tsk, u64 now_ns)
 {
-	u64 delta, utime, stime;
+	u64 delta, utime, stime, utimescaled, stimescaled;
 
 	/*
 	 * Each accounting subsystem calls its functions here to
@@ -228,17 +230,88 @@ static void tgid_stats_add_task(struct taskstats *stats,
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_etime += delta;
 
+	/* group walltime, same for every thread, set not summed */
+	delta = now_ns - tsk->group_leader->start_time;
+	do_div(delta, NSEC_PER_USEC);
+	stats->ac_tgetime = delta;
+
 	task_cputime(tsk, &utime, &stime);
 	stats->ac_utime += div_u64(utime, NSEC_PER_USEC);
 	stats->ac_stime += div_u64(stime, NSEC_PER_USEC);
 
+	task_cputime_scaled(tsk, &utimescaled, &stimescaled);
+	stats->ac_utimescaled += div_u64(utimescaled, NSEC_PER_USEC);
+	stats->ac_stimescaled += div_u64(stimescaled, NSEC_PER_USEC);
+
 	stats->nvcsw += tsk->nvcsw;
 	stats->nivcsw += tsk->nivcsw;
+
+	stats->ac_minflt += tsk->min_flt;
+	stats->ac_majflt += tsk->maj_flt;
+
+	/* total tasks over the group lifetime, one per thread */
+	stats->ac_tgid_tasks++;
+
+	/* extended accounting, summed, hiwater sampled once outside */
+	xacct_add_tgid_tsk(stats, tsk);
+}
+
+struct tgid_mm_sample {
+	u64 hiwater_rss;
+	u64 hiwater_vm;
+	u64 exe_dev;
+	u64 exe_inode;
+	bool have_mm;
+	bool have_exe;
+};
+
+/* Every thread shares one mm, sample it once, no siglock held. */
+static void sample_tgid_mm(struct task_struct *tsk,
+			   struct tgid_mm_sample *sample)
+{
+	struct file *exe_file;
+	struct mm_struct *mm;
+
+	memset(sample, 0, sizeof(*sample));
+	mm = get_task_mm(tsk);
+	if (mm) {
+		sample->hiwater_rss =
+			get_mm_hiwater_rss(mm) * PAGE_SIZE / 1024;
+		sample->hiwater_vm =
+			get_mm_hiwater_vm(mm) * PAGE_SIZE / 1024;
+		sample->have_mm = true;
+		mmput(mm);
+	}
+	exe_file = get_task_exe_file(tsk);
+	if (exe_file) {
+		sample->exe_dev =
+			huge_encode_dev(exe_file->f_inode->i_sb->s_dev);
+		sample->exe_inode = exe_file->f_inode->i_ino;
+		sample->have_exe = true;
+		fput(exe_file);
+	}
+}
+
+/* A failed sample leaves the stored values alone, no clobber. */
+static void apply_tgid_mm_sample(struct taskstats *stats,
+				 const struct tgid_mm_sample *sample)
+{
+	if (sample->have_mm) {
+		if (sample->hiwater_rss > stats->hiwater_rss)
+			stats->hiwater_rss = sample->hiwater_rss;
+		if (sample->hiwater_vm > stats->hiwater_vm)
+			stats->hiwater_vm = sample->hiwater_vm;
+	}
+	if (sample->have_exe) {
+		stats->ac_exe_dev = sample->exe_dev;
+		stats->ac_exe_inode = sample->exe_inode;
+	}
 }
 
 static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
 {
-	struct task_struct *tsk, *first;
+	struct task_struct *tsk, *first, *live = NULL;
+	struct tgid_mm_sample sample;
 	unsigned long flags;
 	int rc = -ESRCH;
 	u64 now_ns;
@@ -263,10 +336,19 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
 		if (tsk->exit_state)
 			continue;
 
+		if (!live) {
+			get_task_struct(tsk);
+			live = tsk;
+		}
 		tgid_stats_add_task(stats, tsk, now_ns);
 	}
 
 	unlock_task_sighand(first, &flags);
+	if (live) {
+		sample_tgid_mm(live, &sample);
+		apply_tgid_mm_sample(stats, &sample);
+		put_task_struct(live);
+	}
 	rc = 0;
 out:
 	rcu_read_unlock();
@@ -281,15 +363,21 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
 
 static void fill_tgid_exit(struct task_struct *tsk)
 {
+	struct tgid_mm_sample sample;
 	unsigned long flags;
 	u64 now_ns;
 
+	if (!READ_ONCE(tsk->signal->stats))
+		return;
+
+	sample_tgid_mm(tsk, &sample);
 	spin_lock_irqsave(&tsk->sighand->siglock, flags);
 	if (!tsk->signal->stats)
 		goto ret;
 
 	now_ns = ktime_get_ns();
 	tgid_stats_add_task(tsk->signal->stats, tsk, now_ns);
+	apply_tgid_mm_sample(tsk->signal->stats, &sample);
 ret:
 	spin_unlock_irqrestore(&tsk->sighand->siglock, flags);
 	return;
diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c..8b8c4fac1 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -119,6 +119,29 @@ void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 	stats->cancelled_write_bytes = 0;
 #endif
 }
+
+/* Same math as xacct_add_tsk(), summed. Hiwater is sampled once. */
+void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{
+	u64 coremem, virtmem;
+
+	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
+	coremem = p->acct_rss_mem1 * PAGE_SIZE;
+	do_div(coremem, 1000 * KB);
+	stats->coremem += coremem;
+	virtmem = p->acct_vm_mem1 * PAGE_SIZE;
+	do_div(virtmem, 1000 * KB);
+	stats->virtmem += virtmem;
+	stats->read_char += p->ioac.rchar & KB_MASK;
+	stats->write_char += p->ioac.wchar & KB_MASK;
+	stats->read_syscalls += p->ioac.syscr & KB_MASK;
+	stats->write_syscalls += p->ioac.syscw & KB_MASK;
+#ifdef CONFIG_TASK_IO_ACCOUNTING
+	stats->read_bytes += p->ioac.read_bytes & KB_MASK;
+	stats->write_bytes += p->ioac.write_bytes & KB_MASK;
+	stats->cancelled_write_bytes += p->ioac.cancelled_write_bytes & KB_MASK;
+#endif
+}
 #undef KB
 #undef MB
 
-- 
2.43.0


