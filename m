Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70E2C606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v+h3u9dx
Received: by kanga.kvack.org (Postfix)
	id 0C2326B05B9; Wed,  9 Dec 2026 11:24:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0725B6B05BA; Wed,  9 Dec 2026 11:24:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA4506B05BB; Wed,  9 Dec 2026 11:24:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BAC976B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:24:35 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 597EFC03B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:35 +0000 (UTC)
X-FDA: 85524967710.16.8D984E6
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	by imf30.hostedemail.com (Postfix) with ESMTP id 435A780002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:33 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=v+h3u9dx;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.175 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833473;
	b=4FIqd7P/av2Kxp+EO6iGCJ+QvBGk4aHI3spw6LvUWEkb3q6hmhecPvnNeCRjOAVcZNrUQ+
	5IhBiH6zyfPeqH1V5AkuXhIAQtE+GWpa5GAFY0j9EQmmB/E9yE1QfDYACl1ffWubHwSWQM
	PvUDiPM8VAPK1hlTmtAOht24mRWFLC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mZIaB6urakFtmX+w0Vq2Ly/gzykjugk0QUPQUBIG0gY=;
	b=Gsck4lbBk3A9Tiqa5NstyvCcbeagp8SN0hD4zOlW7vtXzs2if3Cha5unye0/PRZTWWG/dj
	AThSpBEqd1L7UC/dq0c9QYFB6u3D5I2t98agYtL6ALGXbxGDfD4BfQGGYo2e/cLTlm48KM
	SegPtbrFat3Z80G9PY127FDuyqRkCkU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=v+h3u9dx;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of bradley.morgan@linux.dev designates 95.215.58.175 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qvWw5ce3pGqMB6meJkXOs2Eat4pZoGn+78hwYMc9ni4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833471; v=1; x=1797438271;
 b=v+h3u9dxf1eT821TWtNdoBCQ7Tg5zWGgdU7l9KcrrgfGmgPQmvw8uEJl+AtUQvBr19v9HE3c
 efonLY8UUAXO2BWUtBVWuoYyxjGxWv+MR+z/Ukr5RoAgDZGOFqoYiBEkO4N12ytDhmsxN98wEs/
 VHduuqx4VMpzScQKWoCojvcU=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 93abe27f015a09b6;
	Wed, 09 Dec 2026 16:24:31 +0000
X-Mizu-Trace-ID: 93abe27f015a09b6
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 2/3] taskstats: fill missing fields in TGID accounting
Date: Wed,  9 Dec 2026 16:24:22 +0000
Message-ID: <20261209162423.843454-3-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cnrsq7k1fwxtqnzr5cri7ousiyizpodg
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 435A780002
X-HE-Tag: 1796833473-83938
X-HE-Meta: U2FsdGVkX1/oSwhXn7uzQDfamhIcK02XHNQ1kkdkrOWqBgcdW1GYKl/9IIO4Hd+bhLolQ1uAFFimJFAdv4CqGoErhHrk6pBaUsQ1aKGzH+pdwLsmmAeV5ED/aCI5DD7cWgeGqC2SVHaDFAJGCH7Sn2w5LlrHNp1d0YQQLhE50zwKiap4TxLZDkZnoPXOInHkdAmLUZzGUOukoiJwBL2aV/HE8w4WFuuXELajZLlcfnkjPBBGh1GjojxBtPv6m+doKVtIKiMKQdK6CNBHn2EXRwVKD8Bu6tp2N4b6kHJAhBt9XVu02dx1gAYBysh46+awgoVE54ZoEc+tcG7dNfW74k9Fl2AE/5dMmwyfFirBao1waBDGJWsJuWVuUMQySnbsXf9YeYuHSjx08UT3DoR35cupO0Q/Uzga9UtMw/LB3hf4L5dvSIvSWVAsxMrHvsUbcKn4G7Pg7uL3wBywlG8qnurU80fo36t3rISffwxxdNUUk3/37QsGmbLDgt4/QYzdzoEJRKF7b+gBsSatORuRyhmX4vjC97YTlExGfzEJURIkqRLJ+TVA/97bXbOa4JqlWlpkTgsw54gieTwoeWCCoh8obZPhDQjCvXzo8sBrPK0uscHnBDXC6eAeO3rWjScjd06SpLdXrIsWrD8KD0ryzF9ccfYcPFVL99cW2/HWFQJNSaB23CmRftXzTXqcpYumK284CfRycrabydVWexZ5CyF6lZnr6UJpATvxsbC62m5G6veGQwMei5z9BsrgrmyZBHfRR16U8mvKu4kttxmkNCF+tc7KXQAJgpAJ0S1/SeCas6ZjtPl6FGdcFQ6BzOjLBhSoN6gBaDM+DQSEeIuv1OmfZWlmh7dCXYg+1g/z44RkTTne0AKJX2Y2AfrP3q9s+Bxb2SkUCvL+3m0zmFxeG125HrwGmvImf7i9QQ4wAT2F6JYmgqqlEPVRkEt33heDmK5ETCBV37MfpstYqha
 wMmvKWn3
 cQk1VBDxE9tvty1L33HGe0s5faBySkpSJXDvkGvibwE2oRFwQfN9YVmAZjc4IxHnDYlqehfs8ZUj0blF7CjztRMw0UZPI52wS2vL3qlKZoOI4Vl6+mYXsTh/XYOShhcHnBN/Cv35q2HG7XqJ5ZM8+iN9JC5fTUjVGWEXJUsAuLA79w53vZUGAyAylBQfKvF2ohWidmNWxUmyJSfVOJheb7WyD+kLablmJFiHgUDD8HJHkUT0smv0Ra+0v9alsSRT9SUcbcgAH5qc2ukMc4U+WCyx33JeDYB6/jsvZsgL+0YTMkRXaRvoC8ZWkRBXVSYX5pmOCp7N2VO6LawculxQRYgZOaulKTaWxhnXsBdRIVArrPYNELSz3MqBiTcO9UVVxmUmtW/EUbdYpXeLtUXrKchv6/hIO8NPG9D+shNJerEAxoUVN72ygo0AejcICEcMbPaZ2hx7iffiCmIBujBtdkYNJYdwQ3yShfLa7UOYDwf30oBdS5rortvP8KgcpXusBNv+M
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
in ac_tgetime, set from the group leader, not summed. Exe dev and
inode from the group leader only, every thread in the group shares
the same exe. Well, the counter bit is a edge case within itself,
dead threads counted once at exit, live threads counted on each
query, the live scan is never written back so a thread is never
counted twice..

The highwater and exe reads happen at exit time too, before
exit_mm() runs in do_exit(), so the mm is still there to read.
Whether get_task_mm() and get_task_exe_file() are safe under the
siglock there and under the sighand lock on the query path is an
open question, see the cover letter.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/tsacct_kern.h |  3 +++
 kernel/taskstats.c          | 24 +++++++++++++++++++++++-
 kernel/tsacct.c             | 35 +++++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
index 000000000000..000000000000 100644
--- a/include/linux/tsacct_kern.h
+++ b/include/linux/tsacct_kern.h
@@ -21,6 +21,7 @@ extern void bacct_add_tsk(struct user_namespace *user_ns,
 
 #ifdef CONFIG_TASK_XACCT
 extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p);
+extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p);
 extern void acct_update_integrals(struct task_struct *tsk);
 extern void acct_account_cputime(struct task_struct *tsk);
 extern void acct_clear_integrals(struct task_struct *tsk);
@@ -28,5 +29,7 @@ extern void acct_clear_integrals(struct task_struct *tsk);
 static inline void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 {}
+static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{}
 static inline void acct_update_integrals(struct task_struct *tsk)
 {}
 static inline void acct_account_cputime(struct task_struct *tsk)
diff --git a/kernel/taskstats.c b/kernel/taskstats.c
index 000000000000..000000000000 100644
--- a/kernel/taskstats.c
+++ b/kernel/taskstats.c
@@ -209,10 +209,10 @@ static int fill_stats_for_pid(pid_t pid, struct taskstats *stats)
 	return 0;
 }
 
 static void tgid_stats_add_task(struct taskstats *stats,
 				struct task_struct *tsk, u64 now_ns)
 {
-	u64 delta, utime, stime;
+	u64 delta, utime, stime, utimescaled, stimescaled;
 
 	/*
 	 * Each accounting subsystem calls its functions here to
@@ -226,15 +226,37 @@ static void tgid_stats_add_task(struct taskstats *stats,
 	/* calculate task elapsed time in nsec */
 	delta = now_ns - tsk->start_time;
 	/* Convert to micro seconds */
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
+	/* extended accounting, summed except highwater which is a max */
+	xacct_add_tgid_tsk(stats, tsk);
+
+	/* exe info comes from the leader only, every thread shares it */
+	if (tsk == tsk->group_leader)
+		exe_add_tsk(stats, tsk);
 }
 
 static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 000000000000..000000000000 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -113,6 +113,41 @@ void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 	stats->cancelled_write_bytes = 0;
 #endif
 }
+
+/* Same math as xacct_add_tsk(), summed, highwater is a max. */
+void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{
+	struct mm_struct *mm;
+	u64 coremem, virtmem, hiwater_rss, hiwater_vm;
+
+	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
+	coremem = p->acct_rss_mem1 * PAGE_SIZE;
+	do_div(coremem, 1000 * KB);
+	stats->coremem += coremem;
+	virtmem = p->acct_vm_mem1 * PAGE_SIZE;
+	do_div(virtmem, 1000 * KB);
+	stats->virtmem += virtmem;
+	mm = get_task_mm(p);
+	if (mm) {
+		/* adjust to KB unit */
+		hiwater_rss = get_mm_hiwater_rss(mm) * PAGE_SIZE / KB;
+		hiwater_vm = get_mm_hiwater_vm(mm) * PAGE_SIZE / KB;
+		if (hiwater_rss > stats->hiwater_rss)
+			stats->hiwater_rss = hiwater_rss;
+		if (hiwater_vm > stats->hiwater_vm)
+			stats->hiwater_vm = hiwater_vm;
+		mmput(mm);
+	}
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

