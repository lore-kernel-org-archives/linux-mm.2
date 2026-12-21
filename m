Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 224CF606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=keG5qwur
Received: by kanga.kvack.org (Postfix)
	id 38B106B05B0; Mon, 21 Dec 2026 09:41:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33D1F6B05B1; Mon, 21 Dec 2026 09:41:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 251C16B05B2; Mon, 21 Dec 2026 09:41:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F19A86B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:40:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 742121214FD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:40:59 +0000 (UTC)
X-FDA: 85568252238.13.D79715C
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3DED54000D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:40:56 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=keG5qwur;
	spf=pass (imf04.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864058;
	b=NacxGqPJppHYL7MGB1AVN+yAA4LTO3jWx+23rvsbUppkYYqxVD9aqCagh9Fq7yUFz3Led4
	WfCmFyNKTJSjb7VBVdZMuwHnhIJxys4O7u2r/C2jN4tEtxrGLJMNCsSzSGDPsU+s5/QRQ7
	n7Rw4++JbhgOo3+QB7sxQVY/I0gz8cI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=X+H6e/DV3uLug5wx/yhstLtFBo05M5S4wzdhwrbR76k=;
	b=rpDjb2s0GBSJs0l6f4a4eV3AgypqV2r3CBeCMo9GRY9kwQpT4cdr1086iTEV7Gh3BiXKGh
	+t6fY6Ruz70fs5GXjWOYrl1M6bNggk2znP5Gr4CRmKh9PjGTHPpLXRaOIOXNHA/YcNYMyI
	94O/jPMFepC7iS1QitOwoQHV2Wunrdk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=keG5qwur;
	spf=pass (imf04.hostedemail.com: domain of zhujia.zj@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=zhujia.zj@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797864050; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=X+H6e/DV3uLug5wx/yhstLtFBo05M5S4wzdhwrbR76k=;
 b=keG5qwurVOUth/aWHwhTRYCBcruwFJEV0VPto7Mz1HZMJWgSyAvKPWX0wdo1WbrHgfMacI
 6YAGF1tbrW85HawxFz3pSJayUHeEdkivx7yjFwcA1pePQbK7SxIGwOig7SC4QH3oFTFIdo
 aQ16fBhQd9ojDICvPZsX23FPel5TGiIXZBidZsuN+ex2mHJUAayzg5vDQddD9FqS7zlZ3v
 yZ4NqAceV6fKpqpqTP6fDKG56AAE6g9k0AKqW7epbRKgGo1l3Ph2r1OOLBtEzUnAHWSMx+
 aBGeAYYcXNGqpQfNUtZlOyXJ153B9x7bnIK6Jof2QNQSEZEkloHTgHSWt1NuTQ==
Subject: [PATCH] writeback: wake queued completion waiters on writeback progress
Message-Id: <20261221144045.20429-1-zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b293a70+d2f6f8+kvack.org+zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 21 Dec 2026 22:40:45 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Jan Kara" <jack@suse.cz>, "Christian Brauner" <brauner@kernel.org>, 
	"Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Tejun Heo" <tj@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, 
	"Julian Sun" <sunjunchao@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	<linux-fsdevel@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Stat-Signature: bqk8oriqdzmikw9idwkjsra9xj3megz1
X-Rspam-User:
X-Rspamd-Queue-Id: 3DED54000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797864056-111264
X-HE-Meta: U2FsdGVkX19Sym/RDtj+uTm5qjiK/rX/ZCI9SdaXICPqziQloHUhNcy/F8rZ7jCDAAgTYQd5xvAAiSVEehwbIB00Rz7J8t0JEcGb3mAkN+6ZaVd5oNRef35svrVS7Hz6e1trejCSnpPFQcHfeDt2stjQADC+nzr9TqhU8ee9C/H9/Z0vpLAhFuH8/Kg3Zx5jQiSUrCSwvKGFed0Ahq6U/YihcTWmpoDnjF+xE/4IkaIW5QyT/EsAbFdXeVbLvEY6d5JeqYVBMFAalhGlPxYx+Kb1BAbZm480re6XhucPxiIvTl7romJxiHWiu5gWP2F8b6BwGMw3t5Xp9rehEVGHEzp8uzPPTA9TVQjAf4DUzkG50UoYCA5mzJxmLeSt64sP8AIuy+FeHDUTXfz4HTAVOJ3mDQ87l+bxb6NDrQtatj286QXbjSNiHmx9obEmXaSZYcExmUZnlYnM0ga8+nqx/BpNJ4j7nslpP1+ir4ehN/GX0nZBockw17kHW8BxZbxnKGxmTwIlW4HuFm+fhnPtWI8nJLrLSzuBnwdMn8rsTb+4ou2h3wFMFRp7kyViSd0/wWGg1kX+isj+delCbILI4M3dDPVxjvnWEMOxe41WZ+k5WsQ7H/t28dLbCCTcASYVTkriZyNXMrYvFoJCJbvcLIu4wqLx1ZhTGm88R0kh58iHjqcBnXNZOwAw0Ne9YVuQ4LjZekTjUvG3zpK5Vy6jedQZaB/WuOnysNfBvAu+cGPDrS/p80KZ5f/3ULQWvCncMXSUPN5ziZsfzfUcGh2Lja5Cv0z/FHbCfG/tyqwpmz7k3LPBaWrXcPeFmz8bf1MwTzqtobe13KoQYTncleNDP+PMgOr+c9/LPlw8vpNPK4RrKUzLcoHnenppBB7DnBqhbTpGOMLhpIZoHrOL7x3ztM9YiiBY3y+4buO334RCJu7iDzJvHldUW1ktNhfkatamHAWthn7Lp2s3V3gbiVs
 yTITPAp8
 Ccvh5QLARwcOACQOu2x/cEy5kjrm6X5A2g2WWfZffMEY2yVl5W8sbdBhVDpgxvxD4F5G5CZF05rrG+UMa5ZDHelCAy4spuVKtO5CdezhhA38oX3vJ+4gsffZ5a+JANGMabsqWVFNLBLyez2NNJZyehaz+wpf/Zuc4p/btakOs7bLzxaxe96x7rQFEdytiYHoFmOZEYSWogwkjydOjWEXKJhvMHSxpd3F3f84+Km2IOgwc6xveEHGR6mwLui4gOrvzZ28o2O/pPy8ovT7El7TotPywj3rqmczd9jnG45BfsfdojhM6fHpOabp/knO642gpUYDvCYORa5/jUHDhD5qky4YX8aFjc48SYwHfbkHWmWRCLK8syUu+Qlp3hhhZ164huetfcku9PuMld+dA127VH7hj6wFb96P/G3tj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 1888635532fb ("writeback: Wake up waiting tasks when finishing
the writeback of a chunk.") prevented false hung task warnings during
slow writeback by waking waiters on the active work item's ->done.
However, it missed waiters on work items still queued on wb->work_list:
when the active work has no waiter (e.g. an online memcg's
WB_REASON_FOREIGN_FLUSH or done == NULL) or uses a different waitqueue,
queued waiters such as mem_cgroup_css_free() still receive no progress
wakeups while waiting in FIFO order and trigger false hung task warnings
or panics.

Track the earliest enqueue time in wb->work_list_stamp and scan
wb->work_list in writeback_sb_inodes() only once it ages past half of
sysctl_hung_task_timeout_secs, coalescing wakeups past a quarter-timeout
to keep wb->work_lock off the normal writeback path.

Fixes: 1888635532fb ("writeback: Wake up waiting tasks when finishing the writeback of a chunk.")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Tested in QEMU (CONFIG_PROVE_LOCKING=y, hung_task_timeout_secs=10,
hung_task_check_interval_secs=2, 2 MiB/s throttled virtio-blk), queuing
waiters behind an online memcg's ~49s WB_REASON_FOREIGN_FLUSH:

Waiter                   | Wait | Hung warns (before/after)
-------------------------+------+--------------------------
mem_cgroup_css_free()    | ~45s | 17 / 0
syncfs() (bdi->wb_waitq) | ~47s | 17 / 0

With the dm device suspended (dmsetup suspend --nolockfs, 0 writeback
progress for ~26s), syncfs() still triggers hung task warnings after 10s
on the patched kernel. No lockdep warnings observed.

 fs/fs-writeback.c                | 47 +++++++++++++++++++++++++++++---
 include/linux/backing-dev-defs.h |  1 +
 mm/backing-dev.c                 |  1 +
 3 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b0..d610989cfb44d 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -188,6 +188,8 @@ static void wb_queue_work(struct bdi_writeback *wb,
 	spin_lock_irq(&wb->work_lock);
 
 	if (test_bit(WB_registered, &wb->state)) {
+		if (list_empty(&wb->work_list))
+			WRITE_ONCE(wb->work_list_stamp, jiffies);
 		list_add_tail(&work->list, &wb->work_list);
 		mod_delayed_work(bdi_wq, &wb->dwork, 0);
 	} else
@@ -201,7 +203,7 @@ static bool wb_wait_for_completion_cb(struct wb_completion *done)
 	unsigned long timeout = sysctl_hung_task_timeout_secs;
 	unsigned long waited_secs = (jiffies - done->wait_start) / HZ;
 
-	done->progress_stamp = jiffies;
+	WRITE_ONCE(done->progress_stamp, jiffies ?: 1);
 	if (timeout && (waited_secs > timeout))
 		pr_info("INFO: The task %s:%d has been waiting for writeback "
 			"completion for more than %lu seconds.",
@@ -227,6 +229,37 @@ void wb_wait_for_completion(struct wb_completion *done)
 	wait_event(*done->waitq, wb_wait_for_completion_cb(done));
 }
 
+static void wb_wakeup_progress(struct wb_completion *done, unsigned long thresh)
+{
+	unsigned long stamp = done ? READ_ONCE(done->progress_stamp) : 0;
+
+	if (stamp && time_before(stamp, thresh))
+		wake_up_all(done->waitq);
+}
+
+static void wb_wakeup_queued_progress(struct bdi_writeback *wb,
+				      unsigned long now, unsigned long timeout)
+{
+	unsigned long wake_thresh = now - HZ * timeout / 4;
+	unsigned long next_stamp = now;
+	struct wb_writeback_work *qwork;
+
+	spin_lock_irq(&wb->work_lock);
+	list_for_each_entry(qwork, &wb->work_list, list) {
+		unsigned long stamp = qwork->done ?
+			READ_ONCE(qwork->done->progress_stamp) : 0;
+
+		if (!stamp)
+			continue;
+		if (time_before(stamp, wake_thresh))
+			wake_up_all(qwork->done->waitq);
+		else if (time_before(stamp, next_stamp))
+			next_stamp = stamp;
+	}
+	WRITE_ONCE(wb->work_list_stamp, next_stamp);
+	spin_unlock_irq(&wb->work_lock);
+}
+
 #ifdef CONFIG_CGROUP_WRITEBACK
 
 /*
@@ -2120,9 +2153,15 @@ static long writeback_sb_inodes(struct super_block *sb,
 		__writeback_single_inode(inode, &wbc);
 
 		/* Report progress to inform the hung task detector of the progress. */
-		if (work->done && work->done->progress_stamp && timeout &&
-		   (jiffies - work->done->progress_stamp) > HZ * timeout / 2)
-			wake_up_all(work->done->waitq);
+		if (timeout) {
+			unsigned long now = jiffies;
+			unsigned long thresh = now - HZ * timeout / 2;
+
+			wb_wakeup_progress(work->done, thresh);
+			if (!list_empty(&wb->work_list) &&
+			    time_before(READ_ONCE(wb->work_list_stamp), thresh))
+				wb_wakeup_queued_progress(wb, now, timeout);
+		}
 
 		wbc_detach_inode(&wbc);
 		work->nr_pages -= write_chunk - wbc.nr_to_write;
diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 4f10849373150..67ca66af17ed1 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -142,6 +142,7 @@ struct bdi_writeback {
 
 	spinlock_t work_lock;		/* protects work_list & dwork scheduling */
 	struct list_head work_list;
+	unsigned long work_list_stamp;	/* earliest possible waiter stamp on work_list */
 	struct delayed_work dwork;	/* work item used for writeback */
 	struct delayed_work bw_dwork;	/* work item used for bandwidth estimate */
 
diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..1601e0f1b3992 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -536,6 +536,7 @@ static int wb_init(struct bdi_writeback *wb, struct backing_dev_info *bdi,
 
 	spin_lock_init(&wb->work_lock);
 	INIT_LIST_HEAD(&wb->work_list);
+	wb->work_list_stamp = jiffies;
 	INIT_DELAYED_WORK(&wb->dwork, wb_workfn);
 	INIT_DELAYED_WORK(&wb->bw_dwork, wb_update_bandwidth_workfn);
 
-- 
2.39.5 (Apple Git-154)

