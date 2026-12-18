Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8204B606C6A5
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls5hgjo8
Received: by kanga.kvack.org (Postfix)
	id B61DF6B0652; Fri, 18 Dec 2026 14:21:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC3C56B0653; Fri, 18 Dec 2026 14:21:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98CEF6B0654; Fri, 18 Dec 2026 14:21:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 604516B0652
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:00 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9A4648015E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:55 +0000 (UTC)
X-FDA: 85558071270.13.77A6FEE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id D1A1A1C0010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:53 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ls5hgjo8;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621653;
	b=AZhDjjyw+cDcCmZI1FhWXZDLyMTY2TmlqFyrjruV0YI0NfBP1KvBghpGiRgRt6oX6Kuij9
	xMZGIIffuOhwJAKauLefMVTdxQgwc6E+vGcWeJ8clWFrULxI5Osvz13gbr8llTO5DLRyAr
	7G53DDU1ml1F/vz38qFN3QcVV5x+KL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wg2akphdBU+dFyVjzBpCs7FNLTa9NR8squ3yhpg8AGo=;
	b=pq6uWmYcTjEpLX0dhR0OXHLEWrd5zIphWlOihA5UFyqNvanoosf2+7m986W+nPLINRw1TC
	n6tKpckuMjgml0kIQtvo/k4iq1whSsBYdRWx+atZbTCrzqU16WirZXmsSNoV1YAolLVMYK
	5WrtMdYHipbc51xACWVHbnlyBxjhOsE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ls5hgjo8;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6AD0D62E1B;
	Fri, 18 Dec 2026 19:20:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06A91F000DA;
	Fri, 18 Dec 2026 19:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621653;
	bh=wg2akphdBU+dFyVjzBpCs7FNLTa9NR8squ3yhpg8AGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ls5hgjo85OsnFi+GhHbDmYL/JgLuJyQ2GZMDudBPOev0rht4UBuBthJsd/sK96/Yc
	 YTke/Ahkl9vKYxN7Z28Jl9xDVaP7UUnzUUCo/4tdQ3N7+cA86V2ql+NA3Ehln4ZaZL
	 mvZu0Ixiwwi8002IkeNc9BdzHApvCTs5MCnIS8BsxJJK0NeNrjhSGaH6JmfeTgOp1q
	 Y8ekm2T9pYHge9M5ktPNnDyjKQ55aHmRTcExs0GFjeIFEw85JXhCGagKcGBLo3azR8
	 0usuFov3+bkofaGAz2R+kND5LW9GFok2eqNBSaNYgbdx9C4e6By7sYxHr/VnLRYay9
	 u5BnvZZnQ9WyQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:19 +0100
Subject: [PATCH RFC 21/83] splice: add splice_lock_pipes()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-21-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=4054; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Z9ObedTd/1eqqtYZx0iBDUiRC+no9L7ohUKuz/ZrJWg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa/TVsmIXnlikI8LipbzZqvJHwjrf4NqH8UA
 gODZN/F6ZmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGvwAKCRCOsFbVPuyx
 LQLKEACDpLgp+1frsofcdbyFr0utPmxuuyqGJUhUao/IXr2w6ah+mhL1ZUMpZKqxmh7UAH6ByBf
 dL7SD9adp3+y1A8s5ZmtTzpXQdkiQ3v0IzW0c5wGS5edhpOINgcqy8Hzt357tTd3EvmctU3y4gg
 K/0UY2U7CHqHKysIGwgcgbap7GXGYHf5SU0NKgnTPGx9Nfzpy7CMGatlF0EbIfmQyydCv1fcofu
 9A1m9AF5FOxhbhP9JbKP8oRMBDmF7H0mxoHOYGC7mkUWNbKGh5FKDLIjTrzLptyWgCVg6YgT5hl
 sC85lB9esEROI36GLa2t9SVlgJBBHfl6J0WqQaTbHIX8E7ewXsXSWbTY6fB6M7mny0Fyi7SwkAE
 enKLH5bOtjgVhPeA3ztwf8U0n9CIUL/kGzkYYeQLJXZ4NpRwRT1ZXeYJIUM2UBG2wQ4nufqLBId
 1vbmyRz2muKY8erEP5nbnQfHdrBFz1VrZr3jvqa+m6h5vl9kbonluPsU8HCWuzhNoDK65TywqX5
 KeDtxrUMBHnv5llpKU5efAEIGJXh/UTvqTiSItq1VPAvHb8X6hJ4I4c8mI+oDg8cdMWq/TLfhnL
 0G04bapSNhXX5A78wX/lSPVPk6MhPmWTsWoFtVF6QDBF+wPNH/wOMM4FFIZSboPF4PQx1RNctd9
 oM75h6FCucj4l7w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: D1A1A1C0010
X-Rspamd-Server: rspam03
X-Stat-Signature: t1ajttyh4j9shue9cyb7fop1pqc7p14d
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621653-450308
X-HE-Meta: U2FsdGVkX18xH22TauGZEaeLUjv1Kzya3x9U7yCTlV+1Ll6Yy/ByvrndK+N2hc+gM/aL0w9cyFD153gj8L/ujo0k+Q/Dzw5GiTBViCwe85lsTckDTk+BpXDR8zKtgdR7uP0tUld6u+qh6Gc72nFCP/mlupJYU6anGrZJ5BKmNdumuaWrLaxB3r1JkVd0DfTxlNbdMr/yVspS+vYB3HzXket0VCEaEd6/aCynQpWab4JXmreLi2NTvnDbnGk3Qm9atn98P7VYmpB7RDttVWy17OM6OY+nP2tI5exwibYi6TCQPsexCdNQt2oJZ5R8PNFuHZJV5GHGsIeocritTl7qURVg6cnqJAjYqQYFLNOkRbSg/oiiTkUFdjDy4Of0n7TQM7r0gHYBA/WmdCKqLrUqTK8Z+IgngWbq22UQG83aAaosPA27IMhaAkRz5pZmUSPgjmjoKjoZ/056nKxpuOwlSbclxiYPb6Zra0Bj8pnRZ64wroeZ2No1dG6q9F31eN4sT9gs2PYyQbgVphJQmXIfPNjBSdBJe0EC31YMY90iRBjRkYHGgeqp7PFHzbyCWO5NaipPVFQ68vnW/2wUvVPoQU6g9pFIO7peVZmN0l3xhcwzJoRNs5cijg8/qIetZdssOadat0+v2upEw8RC968R79wEzU1KzCj9nRyMbaCgRZd6ePX2mkEuO+M+d24mpBqqoeO58USJk3o/gXsbJLcrI2OToGazrMH3olnXip4UrCV2APPAsHpSIdi9AwjMqvem4N2aIQqY8Tog5Io9BPeD4Mw4/ZRDxgQz2JoeAuPSrypnnf7Cy3yI1/fPBkz2Z67CdkYDfcsUuxHD9WqxClASMKJQZ0RireYti2Ndzk7vXLsXr44bkosaoBILlwPDfluPmi+HxXwwytPj09Xpob+mqxndHvUMUZ8/Rkl/QwQ4Rfa/ed9s2kpXLahuG8HKYGwbZDjwcJzLVhYx3zLrOgy
 LN6VOYY4
 HomrpTfhTmQPBTjYwlET9krq4nPQMyAJTxZMgtKiL86sh6omaYkf/T7LV1A/EpUJf857FXGJBiylSMMdNfgHjyIwX3DcFdUinVKULr6a9C6ZRPkrT1P0KxCB1DrJYCdutgPM4WJeDPTEvwNuzmuhIFDeB/Uba6qA8Etm8lNGNaAPw/2ELNDAkY3LypwstN4ISzQQdVRaFU3NEjcLJyCuq4UpiwUiWzcWwA/o7ADK/gt1ox28jszRH27UBHejeXVjBSc7I7N/fZU8rnyE8q2LnqgC5jBJbn4bXXdqDOWKflE+TROu8PRxVK2JEuvBdksUMHfau5GSztqdjjJYvofWYEkyDyAJU/54F+K1+JatW5h3wOEZ1Zp4G26btkZysd1imgI7AtG5vcaqVHmfLzgOKjnP6c2Wuq/S45kfunfKgj8NojQfzTCyS0fIc0WeAEjzCAHkh+Gd3mFZLA2kx2p01FNBSsldKL4jlrtWfYTsY50N0EYk+RuRUnQDna4kWSqS2K+SROR4xJnINn6g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tee() and splice() between two pipes call ipipe_prep() and opipe_prep()
to wait for data in the input pipe and for space in the output pipe and
then take the locks of both pipes. Turn opipe_prep() into
splice_lock_pipes() which does all of that for them. It looks at both
pipes without their locks first so that check moves out of ipipe_prep().

In a later patch a task that had to sleep for space counts as waiting
for it until it holds both locks. This way that stays in one function.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 69 ++++++++++++++++++++++++-------------------------------------
 1 file changed, 27 insertions(+), 42 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 42008b0cb9f1..475d98ba8805 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1586,16 +1586,8 @@ SYSCALL_DEFINE6(splice, int, fd_in, loff_t __user *, off_in,
  */
 static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 {
-	int ret;
-
-	/*
-	 * Check the pipe occupancy without the inode lock first. This function
-	 * is speculative anyways, so missing one is ok.
-	 */
-	if (!pipe_is_empty_lockless(pipe))
-		return 0;
+	int ret = 0;
 
-	ret = 0;
 	pipe_lock(pipe);
 
 	while (pipe_is_empty(pipe)) {
@@ -1617,10 +1609,11 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 }
 
 /*
- * Make sure there's writeable room. Wait for room if we can, otherwise
- * return an appropriate error.
+ * Wait for data in @ipipe and for space in @opipe if we can and lock both
+ * pipes. Returns 0 with both pipes locked or an appropriate error with neither.
  */
-static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
+static int splice_lock_pipes(struct pipe_inode_info *ipipe,
+			     struct pipe_inode_info *opipe, unsigned int flags)
 {
 	int ret;
 
@@ -1628,13 +1621,27 @@ static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	 * Check pipe occupancy without the inode lock first. This function
 	 * is speculative anyways, so missing one is ok.
 	 */
-	if (!pipe_is_full_lockless(pipe))
-		return 0;
+	if (pipe_is_empty_lockless(ipipe)) {
+		ret = ipipe_prep(ipipe, flags);
+		if (ret)
+			return ret;
+	}
 
-	pipe_lock(pipe);
-	ret = wait_for_space(pipe, flags);
-	pipe_unlock(pipe);
-	return ret;
+	if (pipe_is_full_lockless(opipe)) {
+		pipe_lock(opipe);
+		ret = wait_for_space(opipe, flags);
+		pipe_unlock(opipe);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * Potential ABBA deadlock, work around it by ordering lock
+	 * grabbing by pipe info address. Otherwise two different processes
+	 * could deadlock (one doing tee from A -> B, the other from B -> A).
+	 */
+	pipe_double_lock(ipipe, opipe);
+	return 0;
 }
 
 /*
@@ -1652,21 +1659,10 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 
 
 retry:
-	ret = ipipe_prep(ipipe, flags);
-	if (ret)
-		return ret;
-
-	ret = opipe_prep(opipe, flags);
+	ret = splice_lock_pipes(ipipe, opipe, flags);
 	if (ret)
 		return ret;
 
-	/*
-	 * Potential ABBA deadlock, work around it by ordering lock
-	 * grabbing by pipe info address. Otherwise two different processes
-	 * could deadlock (one doing tee from A -> B, the other from B -> A).
-	 */
-	pipe_double_lock(ipipe, opipe);
-
 	i_tail = ipipe->tail;
 	o_head = opipe->head;
 
@@ -1778,21 +1774,10 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 	ssize_t ret = 0;
 
 retry:
-	ret = ipipe_prep(ipipe, flags);
-	if (ret)
-		return ret;
-
-	ret = opipe_prep(opipe, flags);
+	ret = splice_lock_pipes(ipipe, opipe, flags);
 	if (ret)
 		return ret;
 
-	/*
-	 * Potential ABBA deadlock, work around it by ordering lock
-	 * grabbing by pipe info address. Otherwise two different processes
-	 * could deadlock (one doing tee from A -> B, the other from B -> A).
-	 */
-	pipe_double_lock(ipipe, opipe);
-
 	i_tail = ipipe->tail;
 	o_head = opipe->head;
 

-- 
2.53.0


