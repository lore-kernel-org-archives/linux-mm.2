Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDC00606A339
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=agwekykJ
Received: by kanga.kvack.org (Postfix)
	id 049E16B05B6; Tue, 15 Dec 2026 09:13:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F16676B05C1; Tue, 15 Dec 2026 09:13:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDDF16B05C2; Tue, 15 Dec 2026 09:13:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B0FA96B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:13:09 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 41EA51A04D8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:13:09 +0000 (UTC)
X-FDA: 85546409298.25.D426860
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	by imf19.hostedemail.com (Postfix) with ESMTP id 532791A001F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:13:06 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=agwekykJ;
	spf=pass (imf19.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343987;
	b=GXaCPhItQQccqB+QVRWOajz+VLFQdft0GP+ah6zSr4y8cvobURykeJu23v/Ea3RfmzcNfc
	l93KT01Wb+soG6R1tMB11RZesUlPFd/sHxenE0Gx390iL4ibSUaXvKZsJE9Cd+5FoiiWs4
	wSdVG0a1UPGcHRBENfYGTz8xv3heGs4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343987;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UvnfpHbHC9zguuaw/EXKnR26xFs1ricX6JW+/qrcyo4=;
	b=ETygNRlvnHQr0FV2ULlstfuL9bcKAZ2usi14oXkaTUPPTztIxyvAvUU8JCERzShOq370vz
	Xh3aj0VQCAO1kczE2/jPfdWBKCcyTRXnI2wcsMcr1VMRPZ9FDIcNaCXGO383coDmeTeViF
	gcKp02ifHgCqlhGnfAYCBNg+deict3E=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=agwekykJ;
	spf=pass (imf19.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.230.112 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797343978; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=UvnfpHbHC9zguuaw/EXKnR26xFs1ricX6JW+/qrcyo4=;
 b=agwekykJ7RHuAvRcGjFTzNhxzOwE9E17L9usNvNyKbX9SQovs0gK+y9j9VhUR6P7nV0nqu
 70MkWW/wMcWkFC2CLMv+3o7VUB8uLxNJ83OFhkbHmDh43XtMkKnrO/bhqeJhoF1Pz54217
 GZ1RMI/FtUHPwDBzRBOdZ7LwV9x1IO757Te2UHdI4rcBcUkxFbWpZLj6tNQDkVgx0KxrpF
 c2hY/PCsU6dO6zU+ounP/4iQJcOi0sZk1Zrw/1qqX2Xq5GSUh75bDYo7H4CefKGRfUY/Ts
 p43bpVIeRBIVbj6cZvhn5KFcP513oNWI/sMUOg2RdKLxvaXGvfKjxSAG08MinQ==
Subject: [PATCH v2] writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
Content-Transfer-Encoding: 7bit
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b214ae8+bac178+kvack.org+zhujia.zj@bytedance.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, 
	"Tejun Heo" <tj@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
Date: Tue, 15 Dec 2026 22:12:52 +0800
Message-Id: <20261215141252.22749-1-zhujia.zj@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: "Jia Zhu" <zhujia.zj@bytedance.com>
In-Reply-To: <20261214124906.60735-1-zhujia.zj@bytedance.com>
Cc: <linux-fsdevel@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
X-Stat-Signature: 6gxm6rdz1yb8hpufbe34gtayuwccibab
X-Rspam-User:
X-Rspamd-Queue-Id: 532791A001F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797343986-548724
X-HE-Meta: U2FsdGVkX18pUcBLlpMem708AgiUi8l3/FbtWjdWC5bJXNrnwnxQxKG/cY5yt3WB5MFaoyzz4X3Dc39Pd7fLAsgxPXJR5o7ph78cAiGhFalEIcCnWquVNyWHNhiFeUu/YLRQnqjitNxFcePGCY+5LLRvoUIOiBs0oh80GB02QdY/T3a5Jpnux04QJok1beuB3GBFiBUrlTA/oczTMRaNv4P9FQsSirwhrf7tL1dmBEIyh5mOn9LRMg4hGpYErZa1QmeGTl7OGpWMdy8jx+YVOHNVTtn1coZ2Fy2mGCx5zM7p+F0/7Z3ro20ML6U5NSKJLK30Sf40sEHZ1B4wL4Zdx9ne++kb5Y2CSs8AZgH0Ld1MFuuzGzaE7z9Mpwu64ZRnrrWhasvD+DsGZhrRAQW2YfQC1uaY2G/smyBig3TrS+oIc61sLuNC6lRCYdsr0yD2MJnQhBSO3hZowj1aMtQGBihQOpQMPjnVBH1D7j5If/WQBkTK6PJaz9XbUjQ3qSkTl+u7Jb6mxRRit2v9YGMzWB4F0YxxTLxmjM6iBXa7IP1m6JiCP0HXkNPY1TMTpOy00zmNDkeu8Np3mZ0InEgB+kqNEyfty+Sc/AcLAt0+R3a2Isp3SepHDbNx5+rAXgLdhEaV8ijbnpt86Jo61sKkvWaNTqYuXvScySh7ByZaTftyEc7ACBazjaGveefaxJ+Wy0W/TD4nRNHC/CFF2doY8nflKe4BXf1vPgz4FnGxQR63giQ9CI0ET/qWJzNc5LmA42exCNsUnoElh2snFdLJn57rkHomccBfluE5/Rrnhgs/UnTt2lIJtrvW0kob+qTrHPigo8zaltH1e9FFoSmw6OMo/CIKq6Ei1e19nC0DXREoq6FBQ89RSdFKHQzN3/+IjaeiAQCjqZkEU/MNHtO0HfPlX2xNyHiGv3J1Qlw2obIn2H0cfZCwcpk9lqPBm/64XaaffJzEf5j5NcesQh/
 UWoaQFlE
 GLYyRDCal/KbmHRZ5rkD23r2Be4fmkdXn3Z/5U6X7P/gKS7tDQ9EQxcvOmorUqVc4MCqNQBaG3eUj2PAd4WIQTic74qscG5d3awv8/PPhNjCWoCJZt1SE1F4LRYWTvXXUWqAz5ZohSKIEd1x55Z3rwtYHnnxGUwV7/KRe+8g97uHTsLkGofzrzE986Qg+5y7MiTTXxSnJcOkx6+jzcH7GsCIuLyxEX18EJOMbUULaHIPHfIC1LYUSGDnk+VQa05GM4S38NMAvrWi1Vhfbe6zf0wyrTx6jlfGW+8Rbbk4H6tIW+zm4+f/JyLSo3EvlRgd6ixHHRskLcndJQGWh8R8HSLlwA/P7n8h6SfHvUDuWREAZA/hia/5FkJTzCKYJz5k0AHMXVv5MhsQT6chsPNTiyEqUXXqR1bBCMTXXCsU5LpmN/uT021uMPAsaF9XvBdASxSuz6AZAwH/oMC3PsvYqju3J7EOKthooh1vZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
entire isw batch, keeping it held across mid-loop cond_resched() and any
preemption between unlocking the wb list_locks and up_read().

On busy storage/container colocation and short-lived container hosts, a
batch of up to 126 inodes with many dirty folios can be rescheduled or
preempted repeatedly while scanning i_pages. The accumulated runqueue
delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
subsequent switch workers, and cgroup_writeback_umount().

When need_resched() is set with inodes remaining, break out of the loop,
drop both list_locks and wb_switch_rwsem under preempt_disable(), and
cond_resched() before reacquiring the locks for the remaining inodes.

4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):

                                        Before           After
  sched_switch holding read lock            51               0
  wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
  sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us

Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Changes in v2:
- Defer wb_wakeup(), wb_put_many(), iput(), and cgroup_writeback_unpin()
  until the full batch finishes instead of running them per chunk,
  avoiding redundant flusher wakeups/refcnt updates and mid-batch iput()
  blocking while I_WB_SWITCH remains set on unswitched inodes. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261214124906.60735-1-zhujia.zj@bytedance.com

 fs/fs-writeback.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b0..de1ba8dbafd50 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -524,17 +524,13 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 {
 	struct backing_dev_info *bdi = inode_to_bdi(isw->inodes[0]);
 	struct bdi_writeback *old_wb = isw->inodes[0]->i_wb;
+	struct inode **inodep = isw->inodes;
 	unsigned long nr_switched = 0;
-	struct inode **inodep;
 
 	/*
 	 * If @inode switches cgwb membership while sync_inodes_sb() is
 	 * being issued, sync_inodes_sb() might miss it.  Synchronize.
-	 */
-	down_read(&bdi->wb_switch_rwsem);
-
-	inodep = isw->inodes;
-	/*
+	 *
 	 * By the time control reaches here, RCU grace period has passed
 	 * since I_WB_SWITCH assertion and all wb stat update transactions
 	 * between unlocked_inode_to_wb_begin/end() are guaranteed to be
@@ -544,7 +540,9 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 	 * gives us exclusion against all wb related operations on @inode
 	 * including IO list manipulations and stat updates.
 	 */
-relock:
+again:
+	down_read(&bdi->wb_switch_rwsem);
+
 	if (old_wb < new_wb) {
 		spin_lock(&old_wb->list_lock);
 		spin_lock_nested(&new_wb->list_lock, SINGLE_DEPTH_NESTING);
@@ -558,19 +556,26 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 		if (inode_do_switch_wbs(*inodep, old_wb, new_wb))
 			nr_switched++;
 		inodep++;
-		if (*inodep && need_resched()) {
-			spin_unlock(&new_wb->list_lock);
-			spin_unlock(&old_wb->list_lock);
-			cond_resched();
-			goto relock;
-		}
+		if (*inodep && need_resched())
+			break;
 	}
 
 	wb_io_lists_depopulated(old_wb);
+	/*
+	 * Release wb_switch_rwsem before enabling preemption so a pending
+	 * reschedule on spin_unlock() does not preempt us with the read lock
+	 * still held.
+	 */
+	preempt_disable();
 	spin_unlock(&new_wb->list_lock);
 	spin_unlock(&old_wb->list_lock);
-
 	up_read(&bdi->wb_switch_rwsem);
+	preempt_enable();
+
+	if (*inodep) {
+		cond_resched();
+		goto again;
+	}
 
 	if (nr_switched) {
 		wb_wakeup(new_wb);
-- 
2.39.5 (Apple Git-154)

