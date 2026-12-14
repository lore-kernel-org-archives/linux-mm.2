Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81EE0606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Lys6kbxf
Received: by kanga.kvack.org (Postfix)
	id 9C88D6B00EF; Mon, 14 Dec 2026 07:49:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 979AB6B05B1; Mon, 14 Dec 2026 07:49:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88FB46B05B2; Mon, 14 Dec 2026 07:49:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6AA2D6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:49:20 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 03AC0A753B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:49:19 +0000 (UTC)
X-FDA: 85542569280.11.1770280
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2264014000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:49:15 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=Lys6kbxf;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf23.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.231.112 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797252558;
	b=khEdXCswNs8sTq2fTYNfrORXUHdsMpF3ayAYn3W8DhpjTwRt/qkgsnOwB1HCA8cD7Lf3us
	lvk9qCfENZ1wl6i5gVjfBTnMq9Ubn3QWQX06i0BUDV+SYLlwt+nOM1K3THTqIGM0tFJT4s
	LkMnpe7ITkgh8d/xwjGgpEYAUko/x9k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797252558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=C5+xXPbsUHCXHfGNyDMjT37yLZoo6XFh83uu25G1hO4=;
	b=kdvETwDBnwtzeOvZOTAdxaLmmAtASwa1n2iqn84GWntTyC1DRLdxRl0rD4tybHCD6oweRY
	ALohZb5xHX+rjgLYOyl+AOcBxkAijWoAdyR98Gat64vyRmtbEpKX7WTtoxVToqnatMXaiC
	KMrt17lPeDBDvQZOsenv/wrsaCl2LU8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=Lys6kbxf;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf23.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.231.112 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797252551; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=C5+xXPbsUHCXHfGNyDMjT37yLZoo6XFh83uu25G1hO4=;
 b=Lys6kbxfy8lyz+YFxgfb6ol/h1foWRlCUWGOzMvqjump29t2cS6xwuckmYI5NUrU2o6f4e
 tYcGZgTjOIMPx5NKaMWtNf9a43drSorgvlp+R+ZygLB1zhwN4VA7rP2DrCS0TLSQP3A6wX
 3kXoT5G51nKNzGis2EqH8hoOiewBwRtUzpqxKO5oNNhb9LZmlGxaAOVuIS3hzZwdE/6BxQ
 kuBCaEg24SWYmhuQDDPL65YpmV6sYnv017GoDUznFcyBzFTC9yygctgIWNM9TZcRaAtbfL
 Z3Q5c/R4XUyZsPcOqKz/TSNLS+48VfPFALLWGDd0Me0UBKQ7MKbycXcOtaQ/pw==
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b1fe5c5+8ca416+kvack.org+zhujia.zj@bytedance.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, 
	"Tejun Heo" <tj@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH] writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Date: Mon, 14 Dec 2026 20:49:06 +0800
Message-Id: <20261214124906.60735-1-zhujia.zj@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Cc: <linux-fsdevel@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Stat-Signature: rffonm3ne1ftfx8m3ff5w454rg5b4qsz
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2264014000F
X-HE-Tag: 1797252555-594438
X-HE-Meta: U2FsdGVkX1+u5ZEscJMNtkJYpTwN40MbmaT1xx7tnO6Xy1f2F5O5fB7ocLoilub2ayR9fLqrZ3yq/kmn/+PXK6LTBfOnLcEFuI1Pme1qHTq2atfvN/gymQStTwTg10ABmL1ewnE+SZpkSsx/iKcxjVEvvdjYh4p16BJwl3yUQ04rmlTyYpzsILtDHwzGkReCc8/AFHO660VFkB3jDPiZDKpTmHpJ64YtIkSy4cg3MJJCSQDewrtFPsW+5D6CXSzpBUiYBpdp7eggQnipf8RGuergg3WZt1z3XfuuFJU5Pp4plx2TM9T4QuP5TdY4XUxwqGiJvu/3TuudfXAvvF5rJ6YxJZJEKll3Zrf9mnCJN4LOzTf7Dm9pnhPPvYqMvj5AvJp7TRl31fiRYEfo7YYFGq2reXmFuOH8MM2qNKXREAnACq39BrSvf05S+UKSVrbAwYICS2b6vSZ2xNPYHVkXCUajTDkIcHsSpadozNsmjbdzEkKTrqEFyBK4mJf76eSx5B5dJ7Y1MobpiNssqvew3L6TuBERznpAzc0VhCK1U3LvviQ6/sy6QicjfZ3onA7bsfL6FsA0G1TnKyHug1UZ5J0LHs4H7MKedQZsrwj9B7RxmM+Nq0WbqPsmSRiAlMJH7n+7iQeSf0yKOvrJyVNUdYVrJ/TTxY3Cuqda6MjBEOZmfRXbzKUmMBhduPpfE5F8ipxKt5otW5ZUSHsqFVutp0w4JPGmPB7OwK5rg4NN5WYiTRxe5cD58I9zj6Dqecge/Sc3Pv826e05PImfBmEe6sUn/he04s04IXP/8d+t7wFdbAlP2YkuzPu9oiFSNZIjj+DDyeoROxvSYkMAWLSf3O6KtfN2O5+mS4PzlPQNv4EeJDyhCpc6u7wIkw5czhBE/PI8NhyvBytFKpDe0CjuMI/YUNCAO6LPoOJGBfTR7OH032xHhe6Ziy3uNKRP+OgUMeSTjcIhzqjMiErE/EZ
 EW3zN52H
 MfUr4WICHa1CME3PT1XX/T7NQUH6bzcNZYqmAXdsVEEpHuWECrcYN8Qqnu8yfBDl7t63eI9folhrYnHYiAUuEdIikHcjMseyyKuDfzT3sm/uFDRTeAUBCCaBAK4bBIEJBYOgWiKxdTDlLJhOWgXMt8NLfB0w8E///TG/LcxbNr5I0ccxvrhVhnFWCnb07G9AtSyVrdKId0XnUHhu734orV0JRB/EJj3MyfV1TymwoOQexunfZC2h9Wim6uKffY4lM4WoN3jyk/4phDApsmx6qtxD1NnbspO7TwOW8EEkRPK4s+emv8KQGT0jTavMBWmQqikigAn/funj4mXSopOFRlnrC9lUkhPzmzMk0ampsmL2nev51AZYju46jiLbyYqd6+EnHqsGnqnRif7lcM4KUK8Z7T1ewMzSEgMydbYxEltImFOJGrUFdidDgeuiqZiz/2Oeoh4gNa5PaviT31fugtRmOyU9d6IyYpC1cNx4EsqUBBpsf31BIUT27wg==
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
drop both list_locks and wb_switch_rwsem under preempt_disable(),
finalize the processed chunk, and cond_resched() before resuming.

4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):

                                        Before           After
  sched_switch holding read lock            49               0
  wb_switch_rwsem hold p99/max   5.9 / 12.8 ms    0.7 / 1.6 ms
  sync_inodes_sb() wait p99/max  3.0 / 17.3 ms        3 / 3 us

Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/fs-writeback.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b0..1f6da3b9eeaed 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -524,17 +524,14 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 {
 	struct backing_dev_info *bdi = inode_to_bdi(isw->inodes[0]);
 	struct bdi_writeback *old_wb = isw->inodes[0]->i_wb;
-	unsigned long nr_switched = 0;
-	struct inode **inodep;
+	struct inode **inodep = isw->inodes;
+	struct inode **donep = isw->inodes;
+	unsigned long nr_switched;
 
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
@@ -544,7 +541,10 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
 	 * gives us exclusion against all wb related operations on @inode
 	 * including IO list manipulations and stat updates.
 	 */
-relock:
+again:
+	nr_switched = 0;
+	down_read(&bdi->wb_switch_rwsem);
+
 	if (old_wb < new_wb) {
 		spin_lock(&old_wb->list_lock);
 		spin_lock_nested(&new_wb->list_lock, SINGLE_DEPTH_NESTING);
@@ -558,31 +558,39 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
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
 
 	if (nr_switched) {
 		wb_wakeup(new_wb);
 		wb_put_many(old_wb, nr_switched);
 	}
 
-	for (inodep = isw->inodes; *inodep; inodep++) {
-		struct super_block *sb = (*inodep)->i_sb;
+	for (; donep < inodep; donep++) {
+		struct super_block *sb = (*donep)->i_sb;
 
-		iput(*inodep);
+		iput(*donep);
 		cgroup_writeback_unpin(sb);
 	}
+
+	if (*inodep) {
+		cond_resched();
+		goto again;
+	}
+
 	wb_put(new_wb);
 	kfree(isw);
 	atomic_dec(&isw_nr_in_flight);
-- 
2.39.5 (Apple Git-154)

