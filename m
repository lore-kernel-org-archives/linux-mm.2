Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B38E606C695
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdC9WuKO
Received: by kanga.kvack.org (Postfix)
	id D5CE76B05F9; Fri, 18 Dec 2026 14:20:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0DBF6B05FB; Fri, 18 Dec 2026 14:20:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFDA96B05FC; Fri, 18 Dec 2026 14:20:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8F8936B05F9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E17471608BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:50 +0000 (UTC)
X-FDA: 85558071060.28.B2B5BE8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2703B40008
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:48 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QdC9WuKO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621649;
	b=XpVZu/y58w9fWKuvKbQ+rsMhoECB/vGTFOvwxoTIK8Xtoif8CV9hRak0dZCSXM+zSZ5ovs
	P7O+W2LbA9aFTvxvRFKhgyBiCcZ7up3k4So548tJv/QqXeXvfxipzr5sfc4P8mLJIryogN
	M3NBlYk4/xI2GAXbWSX/WtjYHIGAbkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2OMfd+OH60YGLIllxMZZHdULzXFclBOSQErBLjenagw=;
	b=KKZVwarqnPEKDl7gUOaaXCmgalM2NV6uPCYyRzubexMMy/x6QYDeDd7dyzm0gUlm865ia9
	6uvpxHbsQMM7kz1rz4boY0+c+2fMKJJvBXr6YATVW4HZ6AnIkzqjXdZGTayqtRZsltnhFh
	/MSHYakHR9vHWJadKVXYNmyTr7ehlKg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QdC9WuKO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7341F42375;
	Fri, 18 Dec 2026 19:20:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2099A1F000D9;
	Fri, 18 Dec 2026 19:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621648;
	bh=2OMfd+OH60YGLIllxMZZHdULzXFclBOSQErBLjenagw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QdC9WuKOoz0jAZmW798XcxzLc8ADAS0eojpRWJwhJ4aMJPJB8bgR2R4KFdAZT8lHw
	 spK7EkBhfKtt70Ggxtgb/kcMLDLJFunB/rC3JbT3tbKyCA1sUu1U4oU2Up9843IB5l
	 S+W1O0wYe212OHsC/jqmtwEKOhS0ally8blwlpHJJu4bFz6Dl70Jj/nLUCZkZZ2gmH
	 GhAKuv8Jixps90/UXPK2T5HU86sSmL0lW/LnlXUO9al4zdq6EtrAD60xdkuhvxTkx5
	 H4Cj8B6KBBKUtMbpIn1COlnD54I28Ga7BkD5FAq/YzG/PScXJ0eRSzooMkXUw+NSQq
	 n6t71bwLB6QaA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:18 +0100
Subject: [PATCH RFC 20/83] splice: use wait_for_space() in opipe_prep()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-20-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1292; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7+Fwt9x4Y80k04ED4lsF2A+A1GWhZ38ABOezSu+a/ys=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa+wMqXpW9w1pjYtRY+/INxHhsN2tSXuO1rR
 gdQjxdAo5SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGvgAKCRCOsFbVPuyx
 LaMzEACmm8DOLhJSVmNySfxHTCkbq+6TlA+waKJslWa7ZlImoWraL/i1DZwcgGF4UnQQRhd/HeP
 trWYSU0p031TkZ5RYRhHBmkOmxh7FYeY9XZP/4B6a1ZgsL1A6LJguPZr1CXdIjMJFVDbMJpGHsy
 uF0xZEoykydCDCmf0YGT36MW9bB0uL983ujKjIvcOeoo/nuS8tKKUsCP52qPn/YA0OwWQ/pdhFr
 pxTKms8z6YCgK2hJwglWYcaEXvcfQqTzDRN0VdaxxeNBKlaytgwmiU/tND1+MrNASiq9KVdkepV
 uuXgkfbTYmoMFlgMwI3SLDIvSqBU8SgF8ydKmqSHBlv+c037W5C4tgB7+avCy8YZ9z0YAoiGOUW
 ICUxFSemvPeQJqe6WNOuPDINvIZPUNmqzxlhYy70ymqtT1kXla818dRgCcfaFKigXqUB7KSprxm
 VY7uSvRtgymHdebR+qN5o/NizVvDv78GF2nktdFAWFs6dj2SFP++berYu5LvcLt2h9WeJucFAxN
 e8/8BqH5H9TjPPyx7MGxTN6c+BMD2Z8YMRxtYVuaTnVRg0437wHgYheWd5nqdZHiLAuIdn6VU/L
 2sdGBaVypwF9XiRDKnBcv54tUmyCop6z+yg9JLSqoHhM8dpTTJGNea8jGOdMjiO3BUQPLlGqy+f
 t2nc5VpG0Dzm37w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 2703B40008
X-Stat-Signature: q7bwzeqkjpxdu7z49ew6b1f1mgjdi6a9
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797621648-575260
X-HE-Meta: U2FsdGVkX1/T5hQILWeR/GIai6T1j0LqqoDsea+fvRX6kTxTjKmm+6XWbyINJb+9bvGQvqivHW+tTIodIazjX1ipORDuMHM2xn/IkavGFbJt1W5ta98Jrw3JEyXyQvdo4pLXBSSN9ABrHaDyQ7SwieIfvNXT9kN5o+USUbZ91vZpmpE13Eabc6PTajtYmcvSXK+djsyGPT0WcfB6CxaQ9ixNq9QTy11XR4XzZYtdQQb3A4yemv9BDSx+8L/WEYU+PLopDftX51j3DgIuXA5YytaJjFz+D3omfZ93wZZZJy9bnzoWVWK0/mw2aiaxNPsEg4i62fa9RWEhNdUNQ6F9VdPYsCFQOcWC3crKvIyDYvam1yKBAyFcXAXLlCiHI2rpxBDGtzPw6bTvQAPH2Qv4lZIrTmm3GoadKbTdu4yARZ2hK3CAGemWRnbHOkwAre8ixQiyGCdyuXuBfjRwL53z0Cz0RksaQVw5H2+38ZEog34O2ADLDuhqEf7gocxaAKnZB94emk9gyfIEuKkkAjbfulpWzlNQdlsJVwx6pCGC35JZB/gMp1cAslbuHJCsqmiV9tu61Ql3C8FojxYIOi+mWIFIzxz5pN9Iu33Itjef87Gxq+U5hU0/MKOt6Jydq5RJroXakZWjTj4AxEXEP6efFBE0MJaDbrAhjx5vlMZ/M/r2KVR4H1XxAN7ncqwejafrTRGJh88h02kX/oL6CHi2f1jgSZMZJDLiRZVe6PHX/ET7+Cru9D4Z4yFb/aOdR26F1l56B/qspwiBNoTEwfz0O++s1QgwsAlCfffDplEmaKZJ0xPXRX4qWfUs1E0zXDbeopFh6qmi8iY2qgWQZYtAuRD6mZE18THWLdB/HZ55oU8CaI4Sx4MNXRCKiXG0JU8VEP1uz89NiS9rrpLlMjPS+saarnPH2SUa7usuiM4b+IXwB0i598xsXQEjFL9WovDvFyCXSlzwwV8yQZKZ5+z
 SpEg0r9u
 9J8gBeIGq3dLC8QWPmyDwGq3m3YKu8HYeA/7nSMB3Z1Y4S0/0R+fHKC1N2EiyHP534311K0IrrSWdVWr4rW5Jxzf8IxH3vJq3UPgrPdWJbNgjPosqKtE/hjwsjE9Oenq1t3lUorX0GUu5lrz9gKBziO8RQTCC7/t50KpPw0vflBsU5EGFsbiZcT6GdWPPNZzmP6cOkvRQc1ySeA3s9API2jMoj3rIQgtvwWjZEvy7y6EzNN7ifsHzmrQwyMI9bwavACoSv+mld86MlSehuVgxGcSoUE9Rd8T93cRyoPXuOQRuwlyT3sn8bULipcbjvoqXQ9X5yotqt0wXf99Jl9GYwuVPaHNyFyLdvACXaD5Dj9jQi+2XhGsYwsOKUwSyuR9QUjX5fXt+2A7Syn0iFVJ0AqcGxuyY1Nv9twK806BHoh5R5tOZY7dZieASmfuYJUriS5e8tkK8RyYITD4YhOeXuGs9hOvscAqdkMvET/nc73A9rQrTkMjeH2+hFiaEE/+SuOWw2mu/DznC7XU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

opipe_prep() open-codes the loop of wait_for_space() for the output
pipe. The only difference is that wait_for_space() looks for readers
before it looks for space. If the pipe has space but no readers
opipe_prep() returns 0 and its callers send SIGPIPE and fail with -EPIPE
as soon as they have both pipes locked. wait_for_space() immediately
does the same. So just call it.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 55e7693c43e3..42008b0cb9f1 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1631,26 +1631,8 @@ static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	if (!pipe_is_full_lockless(pipe))
 		return 0;
 
-	ret = 0;
 	pipe_lock(pipe);
-
-	while (pipe_is_full(pipe)) {
-		if (!pipe->readers) {
-			send_sig(SIGPIPE, current, 0);
-			ret = -EPIPE;
-			break;
-		}
-		if (flags & SPLICE_F_NONBLOCK) {
-			ret = -EAGAIN;
-			break;
-		}
-		if (signal_pending(current)) {
-			ret = -ERESTARTSYS;
-			break;
-		}
-		pipe_wait_writable(pipe);
-	}
-
+	ret = wait_for_space(pipe, flags);
 	pipe_unlock(pipe);
 	return ret;
 }

-- 
2.53.0


