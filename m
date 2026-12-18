Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDB44606B8EC
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2H54J8S
Received: by kanga.kvack.org (Postfix)
	id 8307E6B0679; Fri, 18 Dec 2026 14:22:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BA136B067B; Fri, 18 Dec 2026 14:22:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 633C86B067C; Fri, 18 Dec 2026 14:22:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 221FA6B0679
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:32 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6D6191608DC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:31 +0000 (UTC)
X-FDA: 85558075302.09.FDA76CB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id A38E24000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:29 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2H54J8S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621749;
	b=WH/cbx7uxubXZWSoiB4UyFPjQ9k3DpmtldjwKJModvf0vQXNW7AHyQSlhxRrUSb+R9AEh/
	Q/1poyKDtIe7VaDYE3vXaw5tVTsBRAiAE+ZmnwVPCUjR8jO7oTWjuTlJLDshdkGXAbFfbC
	nUUIIquDU9I5AdASbbkCtY6SoGKMY7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x88g70YyESwdFxdXTHekoRXd/JvEhC5s+Df3MHvVssA=;
	b=5wnUghl+NeYHOE3FlljkwA+4mPeMhgEgiNlxF4Mw7ivc1Yw79Fd2i+Ui51XpAOzLRfN0PM
	QLrOYzx9oL+Ug7hju3gJC6pPiJ1pnc+dotEOicwqyghouVlFAN3OXV+h5V4zFv+YckCFiD
	0Yl299jEczc0QnitKXaiQTWEnVVNYBU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2H54J8S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D66560F94;
	Fri, 18 Dec 2026 19:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13A11F000DA;
	Fri, 18 Dec 2026 19:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621749;
	bh=x88g70YyESwdFxdXTHekoRXd/JvEhC5s+Df3MHvVssA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D2H54J8ShsWUBCXMUKhXX5ikgrdaZbxed00LNkt3CT8LHK3CRfsm02sMEmf8A7wUQ
	 qeOe0DCy3yhszGGIgdcq18NSuqiqOxVEthfNnRr4EjMKSahhQakXIm6BxKzNieXlTd
	 fOEOYazwHvmSLU78QXv2zkjGII6HI0g0rNayXZKgqm2asveVD8rzmdlNrvnTqdDp96
	 2SFOV4XMShFqmBtBpqGoad4Q6s/hvl/BmEwnfnOjvIcLls5fSXcm85cspDK1ooPk9i
	 VzBqkbHJoPUMYMwjTFuzxHOz9Av6Dmk3wEWmeXYbdwUwo3S8Ye1fGHuWYw4cqHsotU
	 iJrgoET9CPHHQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:39 +0100
Subject: [PATCH RFC 41/83] splice: update comments about the pipe lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-41-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1776; i=brauner@kernel.org;
 h=from:subject:message-id; bh=sxL4HIzFqY+2y1ukijgND3pQBmaVYorAurVro0AfLog=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbgmPTHNIHsH5YgW9DbnPic17T2s4QBrbjvU
 bfv2jfDHkOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG4AAKCRCOsFbVPuyx
 LRUGEACfFsqv6MwG1xbMoF5sHduz1WJVJSM+YVfMmUdEHEpbOcCXfhuGo3a2+3iRp+7oFuWcR5B
 1k2AMAi2367ssuwI9haORvRyBbnzuLi6yO39Gx5p569UMZi1FxfvbkmeiGbl1oiAa+oy/X92k+k
 nOw5/8MqZu0re0BlNv9dbVVgzww3eZvLB7YUOiIaQ7GUK3LsCcmdQWvUiJljPSvaSv6X3E4isOs
 uBGKIlFPKoi+WDDHXzFbrktcEx12NwEzkWTMo+ZgM77999BxXH+FtN4Uzi9qFsSB7LY1EuImUyW
 YxNDK0zjwqIvBkULrPEprHV6qZWDFIFMeOg/gdrLhf+pjVqOQwbTGhYo5RzJfHgMcXdncbLVWK7
 FJvZUhu1+ZrW2iZaic0AQ/BcySya1GN/9BzVavV27ip5giO+jSfw+5cdvmpDFdKJB7G2of0l5aj
 SqxH3OBzJaeavJ6EmLqt6lkKwdKDU6IZT64aF6bixvlnJ4U74cSxMear4NBDEvfPYIvuJMe2dX9
 Y7VnekYtl6IPH2xWUXII6bBud/IIpOwG0KSWY5/JSuaOlKI9RHp6sNa+qeDQ3JVhZJG8aZ1OXck
 iHVoUb3nvurVUiRrGHdlN6Ixhr/Tc+tkM0020cir9CJRskE2qkiHZ5AuGMOkC4desGaxq9/iii+
 r/O/7n7utkHmMRA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8sd83rfb647hsgf8h3qq3hsgk73co5c4
X-Rspamd-Queue-Id: A38E24000E
X-HE-Tag: 1797621749-81045
X-HE-Meta: U2FsdGVkX1/iGI+f0K2caJxUUn0yR0IFFDLgHAH2FvAWWrOwr5fUtXBNvuSqM4aWHl+x+LZLfAdq9Cok29lA9DEPlm/3kcnzStepqzG9NoyDaOj3LhXDdSaqEPVUIvB7MR7K1IdfImA/ZoEEDepbLU9V/2nkamh+cc1ckdzTHBX05QJS/rG9tkhrfliILOjMS2XlS39/GLa8cE6zd4aE5d40DWWSgYgWfKbPK0eaKfsi3GhBx423HDrRuGxUtXr5hQreDMXPfx/hCpYGPjVOCqvVHY/bbts7HiS/+ta5OJfpcjI5kWDTY0HYU72XfDK3N+oseOJdnorj+E/QOwJbOZiZlkrq07kyNnqe+sdTzi98LwhoM8q7qHsUU7vV/d6VO2aAcCgTPOnvjUKi21qMxdiA/uSRLrGi72UD7oqhAoTZYit6q4dryZCMcnzdpRdkJ3MSQt4wpXeJMcxxZvH4MYPzT2a34fCkhJMK9fDfZ5muqtBgyDTkNpfcPeWasyWtYsCYl0wQnPnesKHBWd9QB4m+Mw/MwybCk1QuV/GL0EyFWOpTw3Dv6aI7HfPNrTL6PE/lRcFT616H/Oi+QIx98WSeiSUy6uQFi0WxUVl7dtwSwodOu680X481oL3WWyMbGIM8y3hFCbupVdIlHKBWY0oJywddad1gw6PQKzigqp/QqF0065M2APBi+iVfya0IwrmvacggOd3raGOrLW4RKJG3ibx8hMQCcXrEx16oDERDsbgufhFYMGizWc15D9mzbN/P+vYMoTYQuIKUdQQmBqpkkYrozXH6JyYNkicyIyAcCTt3fJ40m1Amp5Pb6eogSjk5xPuO5BmqvoSfIvcvOFHxAx4p7hDr6L25ObueUaVIp7z7FR8JLiyp7dPPlby9NymTscEtWcJWjdRcIOiCE5QZ0HhhXUbLsQgczv0DZ5UycStV9EfquGr7pMMByGdSiBfB0oFvBOsWNMCRnzi
 f+E8mW3z
 zMTWCv5i7o4enSNxNxBnctycudPx2mYAEKonGQc1JCVwsQqjOZ2zYuoh19RqfiFi1A8Hfx9JT9xwOTkaIHEEu7otpKnLR9cwTlclmifUHflUBrQFRbVgXB681t3w3C2LMqovYJblo1BIbn9McpParEgmvRADhcWQ5wEbD3w7QtQS9HS47bzvr9S8gbUfsDe85W1OzCqPdG9mAEziwXFlfYimjd0FCGs5xS13mJmwv6PBkSSLK9dGp5h0kVhCjNRfJz+VqYnjh+4vaq9S2x0QJUg8hzwIZJn4+z++QHnw6n+KtIy+BuswJpCSkEH2aJVBpSAm+JrxUieWBWZ8eNi8rbhLgzOyXdmbgDVM2EEx8JVEGKxyNgvLfZtOAKK2OBOpFVFMM+7dXVQaTNH65ewsLhL5SInYFInCWBqSfwRn3eDLaNr/Ab71oMOI9F/ED2AAuKgCLOToK/h/nn9rO1nIVQegHFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

->splice_read() isn't called with a pipe locked that others can see
anymore and ->write_iter() isn't called with the pipe locked at all.
Update the comments that say otherwise.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/overlayfs/file.c | 6 +-----
 fs/splice.c         | 4 ++--
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 7433220d4ad6..eaf4f22f97a4 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -400,11 +400,7 @@ static ssize_t ovl_splice_read(struct file *in, loff_t *ppos,
 }
 
 /*
- * Calling iter_file_splice_write() directly from overlay's f_op may deadlock
- * due to lock order inversion between pipe->mutex in iter_file_splice_write()
- * and file_start_write(realfile) in ovl_write_iter().
- *
- * So do everything ovl_write_iter() does and call iter_file_splice_write() on
+ * Do everything ovl_write_iter() does and call iter_file_splice_write() on
  * the real file.
  */
 static ssize_t ovl_splice_write(struct pipe_inode_info *pipe, struct file *out,
diff --git a/fs/splice.c b/fs/splice.c
index c912a9167c93..7d080567a45a 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -929,8 +929,8 @@ static ssize_t do_splice_read(struct file *in, loff_t *ppos,
  * @flags:	Splice modifier flags (SPLICE_F_*)
  *
  * Splice the requested amount of data from the input file to the pipe.  This
- * is synchronous as the caller must hold the pipe lock across the entire
- * operation.
+ * is synchronous.  If other tasks can see @pipe the caller must hold the pipe
+ * lock.
  *
  * If successful, it returns the amount of data spliced, 0 if it hit the EOF or
  * a hole and a negative error code otherwise.

-- 
2.53.0


