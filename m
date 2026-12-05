Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25555606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga8ljIKo
Received: by kanga.kvack.org (Postfix)
	id 474AE6B05B2; Sat,  5 Dec 2026 08:12:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 426136B05B3; Sat,  5 Dec 2026 08:12:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33E4D6B05B4; Sat,  5 Dec 2026 08:12:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D162A6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:12:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5B57FC04A4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:12:25 +0000 (UTC)
X-FDA: 85509968250.02.F25F4FB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 501AE100010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:12:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ga8ljIKo;
	spf=pass (imf14.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796476343;
	b=mpd3So9ilsAEIMsjgB4nHXcIx/2VfvHsNsV2Mx8WXrCpf518SnphPz/EHdUSGTYy5BLRVt
	cB3oI82LY+K3nppqtCWutzUh0jGXK6djtQruOsF2StiRtk+aSHD4r6aWNaScczF5N9verE
	ItNRmFVzRKUFoPUhI+bwgLs/Ss5kZ3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796476343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eM7PA07fY8POtyfpuynVvgTnlMSaqFALIYU/PntdyUY=;
	b=1/EPGP+hOrDrGMAgOFKoUTXMHOANN1i/1vVTC65qvdJZ0CBWdFzn2Qweu1uQDJeJI7yEkN
	bcrRtEM6gGKxjW0hprKAKU+Zx6UsSPXr+1hgEVNvdoKwr3J8unzI6pOkRzejgmw86Uzmg4
	3rgWmYHVjEP8hS+gPGqWoQBEYZExuGA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ga8ljIKo;
	spf=pass (imf14.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC3D861380;
	Sat,  5 Dec 2026 13:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E9B1F0092B;
	Sat,  5 Dec 2026 13:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476342;
	bh=eM7PA07fY8POtyfpuynVvgTnlMSaqFALIYU/PntdyUY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ga8ljIKoG86euckcFanmRXXoUldqaJcfxro0kgMIn9Vgh5Bu/Ph2PdlrkFhjlcEKf
	 QHRILSr28CWU0YHJxgi8gJoSSpJJxIbwfr6X3x2J2EDQXbbqlqMgupGRxcFal8YaWv
	 lJSJ7cosdp0LYs1ZSbjedRNuHA0jrPTLCEvy2rOQ90XhGKGavGgHa+fDcb9CNvb63O
	 kP0Ex+u36NM6ozjeD4DMTixW/mf8bpzIwvkABfayBD+Mc3UEIB2UlSjwYYNb5ZfcaN
	 nW4dQcIoTDlUjxUyVVJDgnbEUcyXc3yRbqJM8MVBv3p/utgc89s8r1rqiWWWuz259M
	 OMuRjB6nSWzAg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 63387780043;
	Sat,  5 Dec 2026 08:12:21 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:12:21 -0500
X-ME-Sender: <xms:tQ0Ua3uK-HlYKlQFiqBHwYRzOR1NeKmIdUTxznmQG2-XkQHhrM5K4A>
    <xme:tQ0UazRMMGr7W9EEqwTXmgPiga0c4rv_Ra3BXFsqA6W2186vl29okpvVwyrfSerh7
    AfpNe0mDLiVPiSkYjxje90xkfBO6LgEEwujNzlvkNopEchBGzxS1-2Q>
X-ME-Proxy-Cause: dmFkZTFq+Kc9DnW6RKmBEq6GeEuNHCzie/EEpHczT4JiDPIEzFTZr8abuwEHkqoEEIcsKr
    Z/Lz3V6CwQMEoDSer/7cKuky6tIQrHGP16ujU7teorn9NeBxdxsKZ41ZpZuCo6t8MFgnqQ
    c4xVnyNnbdwLWEnSpZY0F7yHKidRQAtyP4PfilZWIv1rudEqM6z3Ac1oYIvZ+fX308gtT9
    vT0YYI3u36+Y8ZYFmi9kbuVUKR/DsXq/lmAUEuaOcrEp4IvaiCHfjHGxqKGmAfIRdjwwfI
    IrBcyj4ttW35MLna8TZ/U3Im1kKI7yMG5dH8FBpOuolXjikywENF22UuNqwGjAJI1/rgB5
    dht6Cgvje6yzrV50WRnS73GoX+ffuZNhpb2l9Pudf5jYGVWG2ygTsbOLHNAuU4nV0abg1f
    7MmwQ/HdnhBAdbdMcD5ZiiLWv7iAwP7ZJ+e3ce+QEjgWnxx+06oxw9UeeohwoxubCEIPfP
    W4srmdsOqNXS0e9sdLaFqj688lli73+pFBL58a0bkLt8r++/WTajCk7ldKSmAx3HlCqOwa
    97zrROub5ui4YoskoGNujbQXn1KMyCZZpa8dgpdxd39kV01IXXicXuXL4Ybi+EcL7MJHLL
    zNj59Thtr4F5zcpvwRnGUbIz6TZ/z0W37m2W7Lx8Zr9Yxu7sYAka/iBMRH7Q
X-ME-Proxy: <xmx:tQ0UawS1vnLhF6FibcZR-2thY9MEvyuGfW6WJRcEJntUwCCMqztPjQ>
    <xmx:tQ0Ua2kamOBnJJUC2BaK-h0dVWWsEVyCa5zGQSs-3viDBG44C0Dbpw>
    <xmx:tQ0Ua0xPHrG6RXWzcGAupBMxztuVX4hK0hwYhQ2Z3wLiuXv2CJLt9w>
    <xmx:tQ0Ua9lAqXHcSiW_hqYVvLhTZ9-xdp40rN5pcjOWaJmXmFtwSASRcQ>
    <xmx:tQ0UayaKLci57zebc6-duAYavWFHkCNMaxCmhXm14q8jI6veGdh44g5M>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1FA4EF60088; Sat,  5 Dec 2026 08:12:21 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:00 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-3-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 2/8] exec, cgroup, prlimit: prepare for group_leader resets
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9qstdhghzk19n4w91qrk68amjp3997gi
X-Rspam-User:
X-Rspamd-Queue-Id: 501AE100010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796476343-829481
X-HE-Meta: U2FsdGVkX19sttW2LNDUn3+rFstmEBkTMQRNs2R7Ai8Zx6O8RS5Tw99hExDUhknhJ2AnxNkP2SK+ifmjPC+LiLNTXRWPuadW2oGoCRUuNw/3LJip6Vm2GX6tiyHGu5kDngsUgYhlk1tGmnOo9hpfwFYGALY+6mih2IaW3yKTqkA5cOiYnQ1K7GAI3OwMBvUszIrByjMHGXFIQKG3XeVvPbZVHtg5UiPXMAoZ0BlprLD5hXeXg6csLY2UxJCTSeHicoS7sjCditkFkFJeLTZHuSb5WP6zlWn5T8Z8nkzB4YGR1ER8PkDhwFaiX0qJzmYTJCNKaK95MGJ16edrtdDpKLYD+QE67GDeR5mSKCgr6faJbUHwHTaYsSk5ZcgJEWYLaNevTakuUzQzALOwI5uEIJMGHyRw9zlTr/NjIT9kYWk/VVbxQywVioPImzZK72kVnDqA5DgOaNm/DPXSCWRzW/E7ZDlDA2b83k0hSliwlJ9DUL+CY0WijuBoxBcpXTLZG/jue6L8oacCJ6WBG1plsScCf48YJ0UfhU20QStp4JlCX1YS3SMA8g20WoC1QfAeHfJRNKVEkIdN7VOckVRgmavmgKjV+oK5C2fDvH7aXUFtVIbAFKcmhosqf17vgeRsBYiE6FTf3kpbnOVg4eL+jKcxZs+DMF1iCFagUWTrOtw3z+inBIVmY16qy9jnL8N+PngQFpJTkrv8UdyxhQQHT0bglnRt/ne4ql1+m2KZ/7qa9NBunfEz31UZLzeE/ejUVlH98eT6pnRf290bIqQY9oKCJeL3Izc/4/7CS8SdE55hbEiK9UI8vi0YXhfmqlle37XFVZ2Gq72jFHy5K7+dHCYDPTHmMTaxka/tsVXbRdIPlL4hG4xHkAxqHQyUidYd3uPhts7AX3lotlizgtei15ZyNfPPgE6nDBC28R1khuxy7y6ZPGm5gZRFoqacvcfY731ktB/XLQLyORW//fk
 iWr6j5gT
 QQZOlOwU5HQc55Jk06kw2yMXdfode9qdGwMn5QRYAreewP0+kXapWKMgz/zKXxFzqNIATd7HsgY5BGJGbkQFR5FFvPtQVdcpmn7VRgXNkpdSVXOdyUxge6MwLaDvjUTovEk2bvSMdjl6og9NxJuhYrZCXjt7P+TE4bkyZQAZdpFZW8ytEbHI6zQ/NB/yKdSScuPmsxBVGy18cgccolaWr+enVhQBkMB6mt9LCVU3lvHgHAi2oq8UerMgb2cvw3xh6HZ2Q8UW6ReXHCcPQuYteuuW6FnsPi1TO7/YKZfr3J4iBZ/zZAStQQRSU30YgN4t3JipERs7HoqsqLUzCWFguTtqhkoJ4AZ+d/z190ULnZ0llZxsrqFSqyXgeevSFEmRpr94uyXCvM9MNPmC9RAs7bSy/P4YZoTnh1dibn+9VBb/Pnwaas5exfUDxuzi4l6NQVN1RNoQyT4zLli09faN7pj+Q240R6xxIS/sj+Ik15TKFwB+LDqpiLF8LvR6ll2cUnSf/qVGg2ZdbgsNmmS2U4YcOwy8+1e51trRc1S1xt2U2vDc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a prep patch that allows us to reset group_leader in
release_task().

exec and cgroup migration walk the threads with next_thread(t), which
wraps from the last thread to t->group_leader. If t is released meanwhile,
that would be t itself, and the walk would never end. So use
for_each_thread() there.

do_prlimit() reads tsk->group_leader for task_lock(), and again for
task_unlock(). So let prlimit64() hold tasklist_lock unless tsk is current.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 fs/exec.c                    |  4 ++--
 include/linux/sched/signal.h |  4 ++--
 kernel/cgroup/cgroup.c       | 24 ++++++++++++------------
 kernel/sys.c                 |  4 ++--
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455c..b3b80a47fb657 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1621,10 +1621,10 @@ static void check_unsafe_exec(struct linux_binprm *bprm)
 	 * from another sub-thread until de_thread() succeeds, this
 	 * state is protected by cred_guard_mutex we hold.
 	 */
-	n_fs = 1;
+	n_fs = 0;
 	read_seqlock_excl(&p->fs->seq);
 	rcu_read_lock();
-	for_other_threads(p, t) {
+	for_each_thread(p, t) {
 		if (t->fs == p->fs)
 			n_fs++;
 	}
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab15428..cf73f4dd6946a 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -663,8 +663,8 @@ extern void flush_itimer_signals(void);
 extern bool current_is_single_threaded(void);
 
 /*
- * Without tasklist/siglock it is only rcu-safe if g can't exit/exec,
- * otherwise next_thread(t) will never reach g after list_del_rcu(g).
+ * Needs tasklist/siglock, otherwise next_thread(t) may never reach g
+ * after t or g has been released. Use for_each_thread() under RCU.
  */
 #define while_each_thread(g, t) \
 	while ((t = next_thread(t)) != g)
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b3657e72db99e..640af2d4551d1 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
 	 * spin_lock_irq() implies RCU critical section here.
 	 */
 	spin_lock_irq(&css_set_lock);
-	task = leader;
-	do {
-		cgroup_migrate_add_task(task, mgctx);
-		if (!threadgroup)
-			break;
-	} while_each_thread(leader, task);
+	if (threadgroup) {
+		for_each_thread(leader, task)
+			cgroup_migrate_add_task(task, mgctx);
+	} else {
+		cgroup_migrate_add_task(leader, mgctx);
+	}
 	spin_unlock_irq(&css_set_lock);
 
 	return cgroup_migrate_execute(mgctx);
@@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
 
 	/* look up all src csets */
 	spin_lock_irq(&css_set_lock);
-	task = leader;
-	do {
-		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
-		if (!threadgroup)
-			break;
-	} while_each_thread(leader, task);
+	if (threadgroup) {
+		for_each_thread(leader, task)
+			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
+	} else {
+		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
+	}
 	spin_unlock_irq(&css_set_lock);
 
 	/* prepare dst csets and commit */
diff --git a/kernel/sys.c b/kernel/sys.c
index 755bfa5ccd92c..9cb8eac08b7d2 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -1764,10 +1764,10 @@ SYSCALL_DEFINE4(prlimit64, pid_t, pid, unsigned int, resource,
 	get_task_struct(tsk);
 	rcu_read_unlock();
 
-	need_tasklist = !same_thread_group(tsk, current);
+	need_tasklist = tsk != current;
 	if (need_tasklist) {
 		/*
-		 * Ensure we can't race with group exit or de_thread(),
+		 * Ensure we can't race with release_task() or de_thread(),
 		 * so tsk->group_leader can't be freed or changed until
 		 * read_unlock(tasklist_lock) below.
 		 */


