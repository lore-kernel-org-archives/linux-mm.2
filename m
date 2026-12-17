Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FFF160A2637
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SaFriO/d
Received: by kanga.kvack.org (Postfix)
	id C60FF6B05B6; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C12076B05B7; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8C2B6B05B8; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3E7716B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:08:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BE20212036D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:57 +0000 (UTC)
X-FDA: 85554109914.30.E02D83A
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by imf08.hostedemail.com (Postfix) with ESMTP id E9ADA16000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:55 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="SaFriO/d";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3JhckawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3JhckawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527336;
	b=L2Z02ZYMNNBqx/2AwkG42bVQc/STtx5QJjD63nuboqjwgCO4x+6dfDI4yUOzF2Zfi4sZdW
	ffcPyLmNYjTO6HOPq+nPL7hMidSqhyxT2g5P80zNqgLbPVluBCj5JetgZiytKDxRigxXN/
	lzVBe1wPTZCLHhYngya39eQlo8xRuLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527336;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
	b=lMFxnsnBmnTVlu5mNkR/AW9R5hZ7HYs3Fx92JJQasSKNoeuM9hfCP1esSGBw4SboPNK10V
	sgpxaVET1sXt+pZcuDF5k/awlGs0ORybUmfOSBUKE/NXqhQYmap2R49ROhN7tJwt5SaqFZ
	i3ccuKwikMRt9Wyp/CJkUwfuu12PKLQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="SaFriO/d";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3JhckawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com designates 209.85.160.70 as permitted sender) smtp.mailfrom=3JhckawkKCEUwluno1hunnvvnsl.jvtspu14-ttr2hjr.vyn@flex--penghuang.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-49dd26d6f07so767053fac.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527335; x=1798132135; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
        b=SaFriO/di7OMCtw4KtROLJMqa1YBwWR3qZZZs/SPmJPESpDZ/LY9Sts2EI9+JBGUSm
         tKwjHFxjUyJaAZUfB+PAuUCqmKMPvoEOv966ntibI5Wd3vL5nKGLwKYKD/S2rx544R5c
         LquTE3RnWGRNV2zzGWhZVqsKMuOENV/ue160eJ6tizojkn/awLGLyOdSV9FvHwh/FT0d
         bnQ0aRHmOCCzRH8Ee3K65sRjkshbnprwrsNUGyKwwoNOOfCnEWkeRVI2CL0mRasQy8ij
         20BIBhYTsOWS8eUBCdA5i4/Eon4wNA1nsH6d1BVP1MeYH0qVB2Dgn4wDMLNGr3Jm08d4
         AeNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527335; x=1798132135;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
        b=b+uwMYckZlkHhU8xDghXCFrVsrc8bAjx96aDWK80CkxgfsRkNGDlkF3hAtfto2JkZq
         Ismsl3CYr+0jVPmlH4zRE4/sG4G/wc95z8hQoj1z7Wi0TsZv9eaiCuw8WrPTS4cA8cLc
         RDnNQ7JYBrUOX6ranP5F962ll9HVY1Za7KHaz4yNwTgZb+Ak0/JZvFLBQRNlzUVyshfC
         Em4MTa5zAH8elcPuoZlPIbLMxhVbYKWsszOBx3XZSx/eMmdGl/KoGJDsxDeBMTkjGGqU
         ZaH/hXkdMnjc1483gfLlSCXtImL9hXHaczr1DLhQqTgus5+rxU5N1WKqz1GyClmV77T6
         OVHw==
X-Forwarded-Encrypted: i=1; AL+hErEwPgWwpxneXRI4HmX7FqNFCVsTcff6cOeeYp0lffQ7G5dqPpCaQ+QI2WjLSOE+ZZXvcOaKYIRcDw==@kvack.org
X-Gm-Message-State: AB4q+uEYMUSCEZdJNzHXYY2x7OvxMTZjr2HG9HLtevV2jydFKpy2d216
	TZyIkYNFITQUnBwF5sVnRvKGC7H9Pyj25Frs2RqTBUlAS+vEgFpxSb5vBcSeZS2aqKhOTVUYAXQ
	3hYcDFsDYO14Hzk5ncw==
X-Received: from oabze15.prod.google.com ([2002:a05:6871:6a0f:b0:50b:9dbd:9b0a])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:9d8d:b0:507:3119:12f with SMTP id 586e51a60fabf-50c8de32f42mr1838222fac.13.1797527334622;
 Thu, 17 Dec 2026 09:08:54 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:41 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-3-penghuang@google.com>
Subject: [RFC PATCH v3 2/6] btrfs: Use rwsem_disown_read()/rwsem_own_read()
 for io_uring reads
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: cp9pioag4tcuuc94myhior8uuqrhuf4h
X-Rspamd-Queue-Id: E9ADA16000A
X-HE-Tag: 1797527335-82473
X-HE-Meta: U2FsdGVkX19h5PBClDFE0HrOiAf3/LSeZ33PlV+ADvz2DDa0BMjOjJ+vfH60NG0IFzqWKZPSKbWdYV/GE7+MMMCWqnMXDQOnws+qJ1s934QWx/0W32xzmDprARNeIaQUxbjTjtBuDIxBuE2D8zkdOGOpRcFtto95XNP4PKcYQ3b+u4q6/Xc07ePGb1Dkj3+yCmM0A1MoS67sDcl/T4gCF7X3eXkYYirm8mCOli7gifyMAU3R3XA8RCWL6fHbMPbyKbGpLwZ1ENohOpr7UIvaNihli5nMgp63ponslUNgbHpB2KmX022ul79OGPPEiP2hVdqK2zIIBJ9EeOgdiuSfgeHP/JTfrL3ZGsaJJ88wUq0m6uAjBN6Z7ZZ+ndsiK2+BcuIpTsCzAtXAF9QqPZwiRKYIyTseaZs5m38m+FRPeneqMct6gtz/CNtXN9OQXC3EAJfZgSvTsL7ve+XmA/ssYjsxSQIkiskKx0kzW3JWAzWZzR+TulUOkl2EyEy4D4WhjWruflZnFZTEVVsFYH5i8a6XvjU3NWES3g4MXSNevq5K/ICZX3VGg7xEPbdn+XwKHl+hmNNU5xzOCuUCnFXJgPseIEpYNBds+SgdV98EEyNsdVGf7KCXFrQnnu+mJNs3oFUc0DRGPU6glGviSGZp1L4+9oQT2sexiAHZJCCmYHINxPWP4jOIE6BpyIWpFXato5duzoY5WgO+1btgUpaZpm+zHqwdbzKds0n13CqD+fsB0QhwiksZMQVL8cp8dqzZEKmGeiaIOrSP+zDKK9zXO+KBtr9eSDXaKyY6jf5IgP5hHbfuL2npwhX5Udc31NuOgnlEoymENDycg3jLPQ8Ayua+zuvUQwOm3Q1zKjrhCVZGhxmay0hMvb2EmuAO8e4QuivnhU0sBdCv3dEWf/VSLtoONOkJNNXdW9eC28LnTFs65DMpLBddBQJ6aJBPRmnm7/r6eUEeSEIBYhgjQ2b
 2GeBUljI
 dtKIczQGP07S5x/KE5sZPDqfSHn/fnzEEjVpeEqn8gi303jx5YyaXCg/aRnjdL7HZSKo6riOqdla5gh0OHYokSrEXqBEMeCEex6mInjncEwXQvBrk3LdTfUEBPfgymhTyJdqMslS0hoEJALul1YUBiMbxap1sHGs0nEbb7w1ii3STIm/NCQL/5oxMcIlT3PvDRU4ICqtkWe4OLVQcQA2UttJRaWV0y0REc2HghQlOY2Xo8tTh+dBwtQ7Jg4qSLSPdb3LAaPrPDTR6WtVAcJ4p5yhJzQgF8LcpySn52Lfy7kyNKuS9wTGo+zAQaTi3y6AFSn7nIWxm61YOVXhLHaG8DLMxNzGdQDgiJPhlET3uAuyrPxtvI9BNQG35CxnlFGJjpsimDPkBzFvODm9nkyldepsLuSJKCnmZ0XM/YZJoOrUeIS9pgOQ8l11l0P1cf50PcwDSEJfnmzwFbyvS6nrA+xb474EBamqLayEV4zpzR0lV9hAE36Ic6ARjkgWMVbkH5cM8PsOc7gJI7Kqb6itQVYNl5psf2kRf+b8MT8+M+TQrksN2cayDfGuMl3Uv03heUNRSACDDgFetEZRfBJwRmoVdfdaJd8aeJC+KnMTVfg1k4ms+AANbcqfBCuiOyimpXNEDFyfY+wc1jWuvGqDS0297J05HUVpAGefPQaHn7ze5MTBf+EJ3dqxGAsylGOXKLEa3nEDP6PZfmOOuPt8MNIp7DpurgMfBtgA1OSbk92SMG9Coiv5HYixgf6NdkIA7WF7wKHYS04YH3SOmN0ruYLHszyK13QtcUZwhNH4nK2D9Fj2iNaZWD+yzWLHcOjs4r0GC0VccJH8gpqB3F02h0GsCklOxq4Jzuy39Xx/06f6RaJZhTm/3VB1sXvOEL0XQaf/zQU7kKFQoefM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

btrfs_uring_encoded_read() acquires inode->vfs_inode.i_rwsem for read,
submits the encoded read BIOs in btrfs_uring_read_extent(), and hands
off the unlock to btrfs_uring_read_finished() which may run in another
task.

Replace the btrfs-local btrfs_lockdep_inode_{release,acquire}() macros
with the generic rwsem_disown_read() / rwsem_own_read() helpers.  Call
rwsem_disown_read() before submitting the BIO (reclaiming ownership
with rwsem_own_read() on synchronous failure) so neither lockdep nor
per-task rwsem boost tracking races with completion or holds a stale
reference after the lock is released by another task.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Peng Huang <penghuang@google.com>
---
 fs/btrfs/ioctl.c   | 21 +++++++++++----------
 fs/btrfs/locking.h | 10 ----------
 2 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ba883db107b..742923771f6a 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4626,7 +4626,7 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 	ssize_t ret;
 
 	/* The inode lock has already been acquired in btrfs_encoded_read(). */
-	btrfs_lockdep_inode_acquire(inode, i_rwsem);
+	rwsem_own_read(&inode->vfs_inode.i_rwsem);
 
 	if (priv->err) {
 		ret = priv->err;
@@ -4725,24 +4725,25 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
 	priv->lockend = lockend;
 	priv->err = 0;
 
+	/*
+	 * Hand off i_rwsem read ownership before submitting the BIO: once
+	 * queued, btrfs_uring_read_finished() may run in another task and
+	 * release the inode lock, and we return to userspace with it held.
+	 */
+	rwsem_disown_read(&inode->vfs_inode.i_rwsem);
+
 	ret = btrfs_encoded_read_regular_fill_pages(inode, disk_bytenr,
 						    disk_io_size, pages, priv);
-	if (ret && ret != -EIOCBQUEUED)
+	if (ret && ret != -EIOCBQUEUED) {
+		rwsem_own_read(&inode->vfs_inode.i_rwsem);
 		goto out_fail;
+	}
 
 	/*
 	 * If we return -EIOCBQUEUED, we're deferring the cleanup to
 	 * btrfs_uring_read_finished(), which will handle unlocking the extent
 	 * and inode and freeing the allocations.
 	 */
-
-	/*
-	 * We're returning to userspace with the inode lock held, and that's
-	 * okay - it'll get unlocked in a worker thread.  Call
-	 * btrfs_lockdep_inode_release() to avoid confusing lockdep.
-	 */
-	btrfs_lockdep_inode_release(inode, i_rwsem);
-
 	return -EIOCBQUEUED;
 
 out_fail:
diff --git a/fs/btrfs/locking.h b/fs/btrfs/locking.h
index a4673e7d95d7..5d9f5ed39c2b 100644
--- a/fs/btrfs/locking.h
+++ b/fs/btrfs/locking.h
@@ -128,16 +128,6 @@ enum btrfs_lockdep_trans_states {
 #define btrfs_lockdep_release(owner, lock)					\
 	rwsem_release(&owner->lock##_map, _THIS_IP_)
 
-/*
- * Used to account for the fact that when doing io_uring encoded I/O, we can
- * return to userspace with the inode lock still held.
- */
-#define btrfs_lockdep_inode_acquire(owner, lock)				\
-	rwsem_acquire_read(&owner->vfs_inode.lock.dep_map, 0, 0, _THIS_IP_)
-
-#define btrfs_lockdep_inode_release(owner, lock)				\
-	rwsem_release(&owner->vfs_inode.lock.dep_map, _THIS_IP_)
-
 /*
  * Macros for the transaction states wait events, similar to the generic wait
  * event macros.
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


