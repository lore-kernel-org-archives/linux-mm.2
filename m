Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB7F0606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfroeRNx
Received: by kanga.kvack.org (Postfix)
	id D7A7C6B05C1; Thu,  3 Dec 2026 23:51:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D52AA6B05C2; Thu,  3 Dec 2026 23:51:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C68826B05C3; Thu,  3 Dec 2026 23:51:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8EEF96B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:51:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D81F114020C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:51:53 +0000 (UTC)
X-FDA: 85505078106.25.5C52F2B
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1C58A80009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:51:51 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DfroeRNx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of yusq77@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=yusq77@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796359912;
	b=AFxbwRnSkCIarlmyxKx5YRpXx/60m8rODrsCpwX9PsC+/WNdkRcS/7JY9Kh2KwYzpjUYXH
	2Ozvt7FRbuolwiowYX09Xhl14dXqpYaJW5bk4+WP463ghAScGVKtAxqFl6WVj8OA0ciwSr
	vm+/a4hSBBwGQxIL3ncarlmOqXa3j+8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796359912;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=FAOOKo92Nkcjdfs2VW58YpyJptFbq4DkTlkWnNo1ZRY=;
	b=D6Pa6mEyTEQIxDw1r6xDCPW2gy7l7L0Kb74SD5G837uksjEeEWespvKiYQt48vNii93UEJ
	6s908/ovEn6hnemNT1o2ARbleCkzlJdtfSdro7BUNTbQkp/9/OMspZD/UB6IwgRVcDYqWx
	yIIKeUUBcEEKVxeKxqGmintvY0CprmA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DfroeRNx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of yusq77@gmail.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=yusq77@gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso2831815ad.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 20:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796359911; x=1796964711; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAOOKo92Nkcjdfs2VW58YpyJptFbq4DkTlkWnNo1ZRY=;
        b=DfroeRNxaiLHzNIQYnu5s4A8SQKGGhwTPXretmVj3n3TF7Enyy6T9s+VCW3FuTxDmj
         E5J3snrc+1u4AWJdH7ra2KlBvmW85YulKQbnTYKOqLDv6eTxScGlZTzxPbzHqDGRIFdh
         O3c35rOUOyHUAKxIhiP1wvqc5qqx+GcwycUJNu3Bus2mcuL0Rz+cG/+5B9YZQQzVoBAw
         qQTfVbekyuYIzMDa7KxPS9eVoYuBgM+g7EuzOZCcqsWHczwG/w0WUCID2oghdNCOmJrD
         UdbqtOOkls8Wa90HUPWbuE7syXWW30GeS/KrYxN8tujNpXu96kAOhplE7ZPoo+HJ5MrN
         7oLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359911; x=1796964711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAOOKo92Nkcjdfs2VW58YpyJptFbq4DkTlkWnNo1ZRY=;
        b=M5V75SGlw82WMuDRqjdyBB0QX20HqnQ4048rhPWcdGdRjDrQiu86saYnqy+MZ28eQ5
         +k3JtgJAfiYn+IbrwU+S5jD95fVJAJnSoeNLhoDbThyaZPu/afG6Tp0FLY9BPJj6pzXV
         k9F8NhmJBeoAvSFsOhZHaK86utZu9XuyBhyxZD+tY3Wp4ooIeN5/9HO0WLi0vzxR0NCU
         hdBYTYoipt2A6KyX3qRC3fnEIH+F0ArVJNXgERYenaC1egojoPXF/guuBnmRdMNp4uzw
         UlhMcR/9Tuq+V5vka6lZIDpGV3E34yZHu4Mi4CT3oz+O4m7iIOKo45nNN2kua7yrUKs3
         lVkQ==
X-Forwarded-Encrypted: i=1; AL+hErFaNOC5q4l3cKgwhrIKCWX35orQGa+l5pTmNWQ79z3dzBaA2n8LQJVon3PAOAZrBSy6m5rSTW0sDQ==@kvack.org
X-Gm-Message-State: APuU4Z+kFgw3Fh2oCUMjwFMuMcA1mt9wjUr9/DPC3TmhdPZP/CCuYn/Y
	/zDi3rqxEdk5+YBdGkn0dS/3BAPGgdW8Sx4pM1sG2n7DVGodLtnZZy0Z
X-Gm-Gg: AZFdTZfnYUiPMWuTngDFK6QPL/In7aZ1M3L2oQX90rzQEFwnEHrIwA+Z6ROIrpMOnce
	UY+tJra59G8j5b+LOEkTsg2sLZBhvr4ikLCBA9olAHX9dKc9J0AZ0GuijiglvvG0uk5MIWWiSHi
	5GiCJTHxHLRdiqc9KGu7KP2Cgs8Fhsv06bBWVYfekwcf1yfqf+NkBF9Ovry8/rKGWCYXEaiPsbc
	UfPb1EnsTOg8l2NjZ4PSg3EUMQ03o3xlstSqD35x22UAL6h7ZkC3u8XaQu6ulCui4ee6NNi6paH
	tu0MbXMoo1blkwb08sIc527LLKTwFZ7N/++H8b7QUwqwpdchZ6OIPyU1KfV0tTVDMMbrmqooixJ
	2XKWerQBSBndhFHNWFVgBqs88oktgWeIMi+yoS4GFAdY57NCFWKs3MtSRCbL43nU4hTLdlpFU3p
	UoheT5yyuwIjhmjJqMm+l3d8IOCxeP92e9Jfuts3P++Pa81pcuEWtMz9vdeU8+fiUymjnNr+Ry4
	osafSPe4cQeu2F4w4U6FwSbV7GBPCHR95IJcdjx/p0QV5sKF1B8NMpz7DCHN0PK8EdlNE9XF/ds
	lROBRuFnRO1iQQ4wFQ3WlgkPtP9eD0zWpqpK+A==
X-Received: by 2002:a17:903:3905:b0:2ef:f37c:722 with SMTP id d9443c01a7336-2f1ba135620mr7560335ad.17.1796359910431;
        Thu, 03 Dec 2026 20:51:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm4363065ad.31.2026.12.03.20.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:51:50 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: ocfs2-devel@lists.linux.dev
Cc: Franklin-Qi <yusq77@gmail.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	linux-mm@kvack.org,
	syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
Subject: [PATCH] ocfs2: destroy the jbd2 journal outside journal_shutdown_sem
Date: Fri,  4 Dec 2026 12:51:31 +0800
Message-ID: <20261204045133.110057-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: r6ijpicafj3abmj6iwin93ssip58jgpp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1C58A80009
X-HE-Tag: 1796359911-102531
X-HE-Meta: U2FsdGVkX1/BEjycLkuc2GmbYvlfIOKuSqJGoLEAGpoedZC44CmxokfAc6FgsQpgZzItut0GD8YcKsr1T7oT9jzfMVusOF2fbeKi+9Y65XoYU9ZiQEWgKjatitfb1UY5GqV7Xgy4dw2cMcYlNvmyPUW9UjmFviTRzOx9Y9qzL7rqm2GXWzOr5qm/EPUhzPNlFJ1jcNVx9fkld+bmR2uV5RlSSR77vOacp9vCAXCADRPcuyzPfaLUz5+VH0TRJ1ctUYboYld5qThd+imLmNyb4ltvlJRqYYLLBS0sk4/kVB0Ggs6FpbKefl3EtyO8LRK0uCMiAr6B73amCv86DIdxOKbzYFUxjy+jSk9TBKzXKU0963VO5fGnBwaULwRjvyqVftllOS0WDj8GSTuTqtBy2nd29S2W84zXV07EA/CPRCTX/ViVhM0vx32LQBq8h/qhpHVqTu5IR0G1nY523+Tu1v10QPl4v8QWXO5cSiVeqSu8dzbP+zZSIHXlx55o0ituTPANO36nyrm3d2Bx8vlHxJNGgIjlDfjiQeTvG58nRTdmex/uypRJmucLuks+1g23lpuecRhEsIlM6zhgbPUdSUtLttNGUIJwYZVZL/K9/mP1xTiyPTlUFTQ8ZvBESbEjB9xQoHD+pXccHqxq+Ghxzulp5u8riyZ55vvU31rOdtp1aHyawCouv8Ks9cGflxlrhQUoZqAkczmIq8eBlRfAFZIzasvS4LGoKv3YaOgs3qDWoCs3OsWIsJXFE23co1nYyww+fPyNIbOZ3zyxoNI7aUTT9t2ZboK6uE7ofUbiNxBtR4/5wL08XjYuRpCi8wRw+mG95g2P1bQ1gfc5pGFzlMcsovg4qzSkLtvk4TnBD4+yvuhyncDcki45dPjNONwkl/w4XdPOfiC7S2dzLEIg1muj0RTABY/jp2X0UCOpjn4jZoN5AjaMeqsaMLfqCEfFSbysoOEQncaofWn6RCq
 2CdGy/oc
 zDb4GyIp1wxp/oR/I2vFHj1AQVDhat7PI6HAZETn13qHs6R36Hdy0ppKTlbwdIk4Xt2rqSbrXioddYPuJ2u9lDjFrVguQddWAynurhJXtBSRtcM5e3oSOy4KfkqOGT7yilmLuE6nS0YcmEhF4r9K46dWGodh9X7vJO4/c2l4k33JY9mluwJWvEmiSzs1ywsMaVLtQ6t4fEx4Gqr5oO++W61vo/F/ZuJ7fCK7rf0LJD3Tq5tAqLTMhDjwwLzcx/AYlwLXJEq6IEs/CjfJZhLTOUSp0I5mg9tIRkOiJFdkLqPI9QEf0FItaKwK5+MPLZ8LhLMglCfO96BxjaQWeGdxlu9ZsELtRuE2Sk0uQkWM4MiufCAeIYPHbSIo5SKaahkV/t4zAfFl6b6AdQaDeDfP0zK77GLrJGYan5YP0xG4OAxdKi774erTzJTEgyYFwbhNQ7zsz414VRlrzMRBzIuRvuSV3wNYCAfkwGPbDeQ6ZvMroD98K56vqgS9mPWcVEJqcTI4iTagYOtP0cc4+QgHS+OtrtGGlukAU47k3QuN8SfgecNGlP+2u0nqzU3OhcM+kYZchKkUaWb+2Q5/RYxo/3EylGT9ghDSd0gjU67NEXP/VYrdQrRyeaxR1HO3/31S+L+MMn7QXDoKF7Ah5L0GgL8gNr9h/b2gX+bMt+/dQBBjXeCGhhgSp+2Q/b1YntRO70SzgFH/xLfMkZWAyAtIdqNQ0RdRDhigNtMiy6VWuF5v+mQK9x8aW+WoAdt4bPGuj7SQhOHXJmiIBift6C2oSoOqmnshBll0smh24Hevff0QmWhjV9b59i3Wu99l5vZFGob9TIj/yNYH2qZmPMJnnzow5HGN+Z6eNJHaJnCYL7Hl/HzfJZqH+6Mqz8yQuKky1FjF2d0BA90MslJsukas8H3nXTXdeamAJZrs5CytZZ14m568=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ocfs2_journal_shutdown() holds journal_shutdown_sem for write across
jbd2_journal_destroy(). Destroying the journal frees its shrinker and
takes shrinker_mutex. That mutex is also held around GFP_KERNEL
allocations, so it ranks above fs_reclaim. ocfs2_evict_inode() takes
the same rwsem for read from reclaim, and lockdep reports:

  journal_shutdown_sem -> shrinker_mutex -> fs_reclaim
    -> journal_shutdown_sem

The journal has already been flushed. Detach j_journal while holding
the rwsem so ocfs2_clear_inode() skips jbd2_journal_release_jbd_inode(),
then destroy the journal after dropping the lock.

Reproduced with the syzbot C reproducer in QEMU (PREEMPT_DYNAMIC, KASAN,
PROVE_LOCKING, 4 GiB). On 007722b8211f, lockdep reports the cycle. With
this patch, the same reproducer completes both unmounts and does not
report it.

Fixes: f277230d002d ("ocfs2: serialize inode journal access with shutdown")
Reported-by: syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=00969d07ff718daa64c0
Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
 fs/ocfs2/inode.c   | 10 +++++-----
 fs/ocfs2/journal.c | 17 +++++++++++++----
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
index e225a96d3753..8f8db3528414 100644
--- a/fs/ocfs2/inode.c
+++ b/fs/ocfs2/inode.c
@@ -1318,13 +1318,13 @@ static void ocfs2_clear_inode(struct inode *inode)
 	oi->ip_blkno = 0ULL;
 
 	/*
-	 * ip_jinode is used to track txns against this inode. The journal is
-	 * flushed before it is shut down, so an inode cleaned up after that
-	 * has nothing left to release. Hold the shutdown lock so a journal
-	 * found here stays allocated until the release has finished.
+	 * ip_jinode tracks transactions against this inode. The journal is
+	 * flushed before shutdown and j_journal is cleared under this rwsem
+	 * before jbd2_journal_destroy(), so an inode cleaned up after that
+	 * has nothing left to release.
 	 */
 	down_read(&osb->journal_shutdown_sem);
-	if (osb->journal)
+	if (osb->journal && osb->journal->j_journal)
 		jbd2_journal_release_jbd_inode(osb->journal->j_journal,
 					       &oi->ip_jinode);
 	up_read(&osb->journal_shutdown_sem);
diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
index 9c4a48887c9a..f11bc8967a6a 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -1067,6 +1067,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 	int status = 0;
 	struct inode *inode = NULL;
 	int num_running_trans = 0;
+	journal_t *jbd2_journal;
 
 	BUG_ON(!osb);
 
@@ -1116,13 +1117,20 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 	}
 
 	/*
-	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
-	 * the journal is destroyed and freed.
+	 * ocfs2_clear_inode() takes this rwsem from reclaim and releases
+	 * ip_jinode only while j_journal is still set. The journal has
+	 * already been flushed, so an inode evicted from here on has
+	 * nothing to release. Clear the pointer before destroying the
+	 * journal: jbd2_journal_destroy() frees its shrinker under
+	 * shrinker_mutex, which is ordered above fs_reclaim.
 	 */
 	down_write(&osb->journal_shutdown_sem);
+	jbd2_journal = journal->j_journal;
+	journal->j_journal = NULL;
+	up_write(&osb->journal_shutdown_sem);
 
 	/* Shutdown the kernel journal system */
-	if (!jbd2_journal_destroy(journal->j_journal) && !status) {
+	if (!jbd2_journal_destroy(jbd2_journal) && !status) {
 		/*
 		 * Do not toggle if flush was unsuccessful otherwise
 		 * will leave dirty metadata in a "clean" journal
@@ -1131,7 +1139,8 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 		if (status < 0)
 			mlog_errno(status);
 	}
-	journal->j_journal = NULL;
+
+	down_write(&osb->journal_shutdown_sem);
 
 	OCFS2_I(inode)->ip_open_count--;
 

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.55.0


