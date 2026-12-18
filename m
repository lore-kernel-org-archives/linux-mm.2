Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17091606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZHsRoiZ
Received: by kanga.kvack.org (Postfix)
	id E454B6B05E2; Fri, 18 Dec 2026 14:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA8C16B05E3; Fri, 18 Dec 2026 14:19:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C97C56B05E5; Fri, 18 Dec 2026 14:19:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8320F6B05E2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9DCD61608DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:58 +0000 (UTC)
X-FDA: 85558068876.21.DDF9E24
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id BE1DD4000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:56 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jZHsRoiZ;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621596;
	b=aOQbTiwpoEf2H+BeJbW7q5OG0lek4SKqQb684/yeT+NJyT2p3XIRoLppMW0XgoMddOKmLi
	cb6ZBQM0mOQ5f0uuooQzXYY5F0BNxPGpJGXVBDdYJUxVBdFSTcFuOjPiZmMVoNwFjtcZiN
	oP6ETGqvAqjtf/Y2hcWabY0kS9gYDq4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621596;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jtISghKPy6dErKL5rKAK4PctBKiI1TiZUVHSNxtzc9s=;
	b=o2wC7PP31EQFYX0lXpLrm5YiwxA/Rm1wfFVvba7BzE8lh464i8LAP3Z5wnoUwYI0274lwc
	d04Ai9hjK1yoLGp4Z3xPdir0hnhzPhKN7QzLeZNE2fZaTBrNzf1C+5N0YwJXfXyQcSAAsu
	9IcXzHKd/eMI5VQOTXuQ5lSjrhsDw44=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jZHsRoiZ;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D0C240A7C;
	Fri, 18 Dec 2026 19:19:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9A21F000DB;
	Fri, 18 Dec 2026 19:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621596;
	bh=jtISghKPy6dErKL5rKAK4PctBKiI1TiZUVHSNxtzc9s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jZHsRoiZQg19otfAwaZweJkB/JofqhJa3Qal+07RlWXJ1IP0WEaiw0LLZA4hZVMR9
	 59oDOXXSeZghvWJKmVvV0fXS06q/dIbvc4DTLcP+Mx8y9zvk/Q2/WYX21VSHZyW7YP
	 r5YmwwqZFggc9bp0bkZvSSzjccTBdrFlMDqDN8wWBazItGKMHhpP+u8Pugk33Fubid
	 t5JtHWC4UUsSczFE/yBFaxsersYynhkxURc6Htsl4YbTjJYXi+3gT0Md924HknN7+H
	 o/kEtbKgBbcPskqKP+69YpfzgLNn9KD6BmBXzItYUGq1pUUIvRr/p9cmH+U2GkGJ6g
	 pc0EW3YKpQHUw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:07 +0100
Subject: [PATCH RFC 09/83] virtio_console: don't wait for the host with the
 pipe locked
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dOaHQeYxQmkXcQQ+T9TIYS6I1SQkNQBi0PHVQHqU2RE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYasQilM6OpnnItlU1KgnIBOKEeSL3O7OiihU
 BNuM6HS2oGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGrAAKCRCOsFbVPuyx
 LbHKD/kBWyEjMe/+qhOOA37DHi7m8hAFMN5c2TuXpLEIOh6PgGrY6VTf+H4DkKDtd5SPbejMDLZ
 eBw0dSlBsW/bjVd9cmGb1icQN42Z+SqDB2u9Nv+OdkTKpqbAsvJ97PqE0tdz16VM5BPCxncKKMe
 F/6HjMZgITPBir0eRTkIV4DoeD+/CZWBuniM2sGhvieYBTTVoDXtU+o+zIN79oFZ3cJ94mxhi0U
 4TV1K1fMzN9bP4uOCP/nanuV+bADg9g2GMoTRts9fG5VlmcAk9jdSXXk0UGkaewpO7+07mJjoK9
 fzll5Qr9qePCauCf8E80r5F1dq8wBALTYc2R/w0ErkTU8kw0abUBwdpxBqqKqCOu6qbGmRmI5FN
 YJ997/zE2J3D4tr7f2EnPphOUmOSWmrP6u4HpztYMfdCkzYS0Vun5Xty/ZkCS4KmXS8GEOhJdEs
 Y7Pj4BWz+u1V0fWmwkIaaHjfHWI4cftlBR4q9p8VYfydvGlmBM2igoJnNsQ2oT2hQUq42xnSw43
 G2ufeHU6Joyee3W3I2ekkfJHRW+3KovW31QN11p6wrw6wXPi10FpfdLVqQMEa4u0gwmdua5ktNJ
 37Hp9SbNdulcbwV0b9weMlOn8QghYipcr6O5H89Q6vRVk3/SQ6egQzXUBbHEE2LJav8EDL+xg+9
 on72hF61rq7mOMg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: azx3xgrunb3ryi1yu3ipniumdxzbpj9y
X-Rspam-User:
X-Rspamd-Queue-Id: BE1DD4000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621596-478702
X-HE-Meta: U2FsdGVkX18w/lJNtPBKz2k/h2DIIdCgb6HEAKmrLLEvGPDY4NBxo8c+Iq9cQ8pZ6SCD/CiayJzPnZMitFebQBr/O72MXAre9AXm2cv10aOPucg1KSU77fDOdisjzYz0K0vY68wcPiKrtozqTxeH+xFEy6RQE/Kl3pTMrAlAj9nW2tAiHZZvPX1PEVGXuDUyh3ddwJyxTcG5qceOtQR4OFxO4C3VbKixCvmZ7Z6z+bptcw+ZEDB3RGPt08wQhgq0Dy0Neq57n5UsZPZRl8Si4CNAsvze1N+iC7ab3dz3g10kOid7/97B9Z5jq6qtdMyezZGpkW+JYXqwYVn+gwZD5uSYflamaI58j5bNribcW7Gh7KMrWo09Ztpe5cSP2pnsIWmQd97c7NcPqzfARkRb7b4Tw2HPDFIvF9UTgMTRYNwjdgbFlVoo6LYD5wgu0lJC5pQV2cFnpWYE0Z0F/FR8N9pzGYtabezIWN+xqLbDVAgWF1lEJBbBThi26xEeR8EF++PuU4vkew3oCfnHRKr8PDqXuv1vY06Qh4xaup96osFZl9z5Q4EAaf7pb44n2r1telkiXsH4x75aUyVJteXUq+6U1mlPYxbTtBEYqwzRidQy66XITyoTVifWPhebah5tZvtU4lDgKKX+00XOV0/BWsTvYmHnTkzmm5jry73HGjlM3v0+MVtgbkTOE7MC+a/J8Kt97NxWNerPREaKXq3jNOF2r+PSLni5z4QnapRVhLsm6f0EMWcIkXTWEKWvlhrZ2ys61bMV4Wo6BgWjmOzXB0RpY4Q4mgZ+4/A21ZMeiKZVm97er24r2OptUdeOc+8zNXUMHwMmCSmAUSza54Nn623nvU251pC3icdePGuOO78IJqYpBfBJVuxlE+Wpxkq8RgmuhRM7z6BKvO67/+HtCX7KMphPY7C9X8FYzdFvbRQnVcMgwnLINFi5szwFI8SawNPAmcZqrXSwZpM5riE
 hnGGZ+aK
 xf2NU3FLAKLAx7RDhGIwKYWXzeWD49eOhwfXcaS8bAVzAT29gyZNnF9EPjWN7kXl74w2sJqg8qykIWERLVqvtWiHv8+WaWxfZBz9c8mPOe/Boq2xdNmP0PeBXVbP/HRazUA4MwnOzZxAJ8TapCyJBc8jSG9Dta0PY1WCbjsAb1ihENcXYpzE9FT58cj7QwmGjUtbhw0MzB1F5gLSQI30p2r7tASmOgOZurqaA39JGAyTaXe/U1dE8mOcuhR7y2V872BNoZaAazHLn3C0yCgKneQodtxamMr22y/aDCwuX/UGVKsQc8k9G35OZHpsmsPEckIS5gcwnHyFtMu4Wk1lnG+3eL1DmS/2sW+RgMPx/WDYc9wbEZN5jwP8241UeDrc+0jqobQdmenwyv5ahikNb4iXgbO0TeekhHK/E/v8BUMMBUUDWZ7yfXVhUmYLGsz+rP/qoX3drPvSp8H9sIsx+pEq1RI6HAgI40CL7h/MFtM56l7wOTAFBqU4pd5HDRv3kDwcvcL6kHRCa444SK2JG4ShA/TmGpVBOBlmRF154iSTwfbo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

port_fops_splice_write() takes the pipe lock and then waits for the port
to become writable. If the host doesn't read from the port that takes
forever and so does everything else that wants the pipe. Reads, writes,
opens of a fifo and even close() all sleep on the pipe lock and none of
them can be killed.

Wait for the port first and only then take the pipe lock. The pipe may
have been emptied in the meantime so check again. Other writers could
always fill the port between the wait and the write so nothing changes
there.

Fixes: eb5e89fc70bb ("virtio/console: Add splice_write support")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/char/virtio_console.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 69046ae583ba..36588f8cefd8 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -944,13 +944,21 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	if (is_rproc_serial(port->out_vq->vdev))
 		return -EINVAL;
 
-	pipe_lock(pipe);
-	ret = 0;
-	if (pipe_is_empty(pipe))
-		goto error_out;
+	/* This is speculative and checked again with the pipe locked. */
+	if (pipe_is_empty_lockless(pipe))
+		return 0;
 
+	/*
+	 * The host may never make space. Don't wait for it with the pipe
+	 * locked.
+	 */
 	ret = wait_port_writable(port, filp->f_flags & O_NONBLOCK);
 	if (ret < 0)
+		return ret;
+
+	pipe_lock(pipe);
+	ret = 0;
+	if (pipe_is_empty(pipe))
 		goto error_out;
 
 	occupancy = pipe_buf_usage(pipe);

-- 
2.53.0


