Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CB77607D1CA
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC6q6qlC
Received: by kanga.kvack.org (Postfix)
	id 17BA66B067D; Fri, 18 Dec 2026 14:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12B1E6B067F; Fri, 18 Dec 2026 14:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 019F66B0680; Fri, 18 Dec 2026 14:22:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6B0F76B067D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:41 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CEEE41C4348
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:40 +0000 (UTC)
X-FDA: 85558075680.01.C8578DC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 260DC180002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:39 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RC6q6qlC;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621759;
	b=fZQrS9ERJBB6nzdjANir2HgVoWFmb3Fa7rhc+7+BAgxAdx8RBgaUTkuc2DMnlNX0UqK3Gp
	Hsq6fnUPj31aOoN7ylmxmF0oG1hXulnmrsaW/D8yRvMdMLE/XgHkQRk/UR15tsRPx+M9gJ
	g3hvf8nJ4R1DMWWjhUIbH3S/Nhx2VZo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k4C/5xsSQJFrx5pXdIxvJ4iUhqO6S0QrYsIqo9MKFTc=;
	b=nI8ZesjvGAXZSk1FTQ7V+gcWMkVxy4R0f+rI+oUUgJrVLGi0UCIvXI+TsCxRZonkHZQI3I
	OYUGCc18sGX619BtZC9IYb/pUWNf4HGLduRXH3Lwbku2axwFseXwZ5YN1m0k2ZOS7whU1q
	6cTl7HdhDccJUChbPB5AfxYElvzDxNs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RC6q6qlC;
	spf=pass (imf24.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCFB760F94;
	Fri, 18 Dec 2026 19:22:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FBAD1F000D9;
	Fri, 18 Dec 2026 19:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621758;
	bh=k4C/5xsSQJFrx5pXdIxvJ4iUhqO6S0QrYsIqo9MKFTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RC6q6qlCqH+Wi9JEWIdDQX/TGraQ/snUwe5nm17hQxXZDhaR3PqCZup60BQywoAte
	 icGx456HVfsyj2O2vcuWD6s4SXRpx8gEyUgO659BH9QN0YJQIe3i5k/XHN0cg/nVD+
	 BL547e9Rj2kF4ekOR8PxETx0Wh0qBvZ1Myl7TCuJhswF2iBysFQSazIgtyYNX+5d7L
	 sKXRtM2PtsW7fwEB0BUKlLg5o0Ll8oSg06Y8CANtZWU2DljAO3UC1nUQX+LoAuC4dH
	 8YFQrIzEHdxCZGXjDLfD/ss4GFJDX68PGcwrKv6N2LHGvn4iFv/JTCdf6t35mQVeLH
	 vjMixJGzqV9dg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:41 +0100
Subject: [PATCH RFC 43/83] pipe: add anon_pipe_consume()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-43-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283; i=brauner@kernel.org;
 h=from:subject:message-id; bh=FrFC69lgZIp2LNkHJ1iWChvv0s0bpOtDThuH2oHKqLg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbj2vWcHYmyre92TlVnmGzgZB06fZh3CMJTf
 yhhpnO5oiCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG4wAKCRCOsFbVPuyx
 LcuAD/9ZozP5HiQ1aHbXJ2t0GYcqZAgWyoMoLd63iSZ6c0l+/U1D6NsVD5YyCZyxDPrzL8FzF2O
 S2bHtmmfg2iQbCngWOfDbp9dUgs7HI8MiW9n2ZflyzcNvVRa3FMxUTcLHa0sLLU0ClMoCEGn9XK
 YTLiyjGjEJXEUDGZ7SeR1Hb+/YTu6FiQVVcpUOuExKVhwFBSg+uj8RTVBy7RumFZNs+neKw31fy
 8WenQ1L8ghLbShZDZD4gTOkwC7jqZ70Yzh2cHX1Jc5ZKfODJ84xk2ye3FW5dUn/lA9Yh0JQytBn
 1GWa3Fpvbo1ZuMt4oVatcSajXXqY0I1C6XP/yNCOTJfcJ6iV+77SFb3KDBctUCvtKR+zmnmuBPl
 xmtl4J59TSQhaU7vj15AhgCcRkWo9a4937a2lLc/n6Gi6XZJ6wIv3Vwm3HAW8QLwCtn9j2goeJq
 8BZji7Rv8TbQvbOln5qmoXxIy05LQ79hfrIwSdebtKBFj8vJpAkq7bHwwsIFDDZ3BUSe+ENyrfj
 JpsB+Qp8bBuYNUTDqaPojszMGUN1JO2qri6hf035bN/RRmLuYr2QZVKQiYiQPCxt4q6/egrBgdj
 OKIYBrcaeKaGKV+sN+OznTnjwLm0OlFKYdUNLv/E03dRj01J8S9qseKl7r9i880te9JftKh+1jE
 QZNb6uEZB5huvLg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 260DC180002
X-Stat-Signature: fizps3s86gemjirnduzwt7dqu5c3yhhc
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621759-322613
X-HE-Meta: U2FsdGVkX1+NrjCgDbkivl1Wa6K4ORqamwSJiIDTG0QrUCmd+jhmsxondWxer3VVB9UI/6ttwMATb7dBSqG/Ubd0sl7dboQN01T9ByfFu7EiemU9hJEc5SQtMvyqBofV95LyZSrdVCy9Ywj08CyitYgOKn4QGwI4ttuLKt15cqCY7dBk7KCfxorqsF8jSRJEIhGlU++C6UGNCYfd4p1WHUiHKz/6cqFAsoCI1Ex/eLpdD19bnP/uUAL2sn6tp+OmNyh4SCqnPBK3n9+BVNmlkRhQZIsPC5AQG5lU/5Xdmm5Vh9UAo8elD8OeLJncd3sQ8TuJKFFohnH/fWICsQhBPf0764a2vVs3v6aShTgBC5ygigzIcqVk6fczYUHOa0ymtUifZ/qUg2e4xR3nNzKFbuHwSftaNqRSh881nEsaMn6qxSUCIIByOk+XuiM4Rtf/L2eTA8BI7KZqEteKyhPJ8qZe/FPqhyycNmG1cYDvqFQBsCSwsph/5R64tavyliuiecwuDl6Uu6RyKYEqJdxEdY9vzlCszyp9k7yAkxmZXlaGGU1Z424YBpFS52r50ltpzl0tYBO+4Lz+glYD0xEBj4b5G25fcMAnAOvHJ77yARxCHEoIBhtco0xsBIf+XVudeVxcagEQ1q214OZ9PA2wPL30xmECP+Q9ZUNrvAEecORtNG64pLgA4iFPGLEZC3Ykppcxhg3GXSK0LT/pLDxEN0k0ezWDowApfk4DwyzvufgOUzeGVfv+gncvO7TIR4lDPTlgbjQY+LQeRJWW/Cqi7fMLrl0e3TC71UtxlC8fsbwdpqGyz8D+MMizrWaS3FOmKgzGLFpV71VZzl0meaQpo82OiyLr0ScWHIyDUQy+XgHewP0A9SFtEV43MQykbsaAkn+taxIQq4nKeSET4qPAdgrWVOmEGahaY36Qoekh9V/f/GsQMJaL13AASPkna7O4d1Y8CmHQ92Yw5LfeOma
 ubAXUsFv
 AChziY+FOAVuJZinqULUlMruER5LTbHxKrHl91/W31Zf0n4nAJLy5nOyLbKw93CnOVok8GKITuaSj6XsjUUlxKFW5yAYXS7TXlIdYKViurQScI6FsWhaGXoqt6Fr0eOAmYPsd9SaK4ANeplNW5M59mhwE/Topu8Wge8i9SV1rwe8FBavGpmm48wxh23YRH/PziWKobuxtE7C+0o/ZsIuekkfLAnroYTMk7gn1ypGjW397YOE+bc+gQngy0uKX+u8y8hWSDDXI77SzrXq0USdKiBgprvV8AO41MOwVDvANdkA0H73zFBqYQe6YMzF/Py+ueYPZelCszsQKWTYH1v6gX2mt/RdnrO11sJmQlRGs3fcs8MYFJTZlXIS2lQbz6AqZaDY8YNXLnoqvO7dpU6MC1u7Y50Ju9QXoY1AfxJ94e4cHwu39U8sXoWIi7N0KroWSkZ9CEuoTtHTmMElJHYYysDljfdFwItjrmfCBYKydDQm5retSPDnozVZaE1PeEbxoy1tnszMvgmWmNjU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split out what anon_pipe_read() does with a buffer once it has copied
from it into a helper. It counts what was read, takes a buffer that is
used up out of the pipe and notes whether the writers have to be told
about the space. The next patch copies buffers without the pipe lock
and has to do the same for them afterwards.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index f1169044acc4..9edc7a167209 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -764,6 +764,31 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 	return tail;
 }
 
+static unsigned int
+anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
+		  unsigned int head, unsigned int tail, size_t chars)
+{
+	struct pipe_inode_info *pipe = rd->pipe;
+
+	rd->ret += chars;
+	rd->total_len -= chars;
+	buf->offset += chars;
+	buf->len -= chars;
+	if (buf->flags & PIPE_BUF_FLAG_PACKET) {
+		rd->total_len = 0;
+		buf->len = 0;
+	}
+
+	if (!buf->len) {
+		bool was_full = pipe_full(head, tail, pipe->max_usage);
+
+		tail = pipe_update_tail(pipe, buf, tail);
+		if (was_full && pipe_read_made_space(pipe))
+			rd->wake_writer = true;
+	}
+	return tail;
+}
+
 static ssize_t
 anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 {
@@ -846,24 +871,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 					rd.ret = -EFAULT;
 				break;
 			}
-			rd.ret += chars;
-			buf->offset += chars;
-			buf->len -= chars;
-
-			/* Was it a packet buffer? Clean up and exit */
-			if (buf->flags & PIPE_BUF_FLAG_PACKET) {
-				rd.total_len = chars;
-				buf->len = 0;
-			}
-
-			if (!buf->len) {
-				bool was_full = pipe_full(head, tail, pipe->max_usage);
-
-				tail = pipe_update_tail(pipe, buf, tail);
-				if (was_full && pipe_read_made_space(pipe))
-					rd.wake_writer = true;
-			}
-			rd.total_len -= chars;
+			tail = anon_pipe_consume(&rd, buf, head, tail, chars);
 			if (!rd.total_len)
 				break;	/* common path: read succeeded */
 			if (!pipe_empty(head, tail))	/* More to do? */

-- 
2.53.0


