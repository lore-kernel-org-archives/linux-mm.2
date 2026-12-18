Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF8C6606B632
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPisOtcY
Received: by kanga.kvack.org (Postfix)
	id 6351B6B0675; Fri, 18 Dec 2026 14:22:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 596F96B0677; Fri, 18 Dec 2026 14:22:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 486606B0678; Fri, 18 Dec 2026 14:22:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 14D156B0675
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:22 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7EC2BA86E1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:21 +0000 (UTC)
X-FDA: 85558074882.04.8ADD5F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B92DB140005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:19 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BPisOtcY;
	spf=pass (imf09.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621739;
	b=iaA1XVwu7fHy8u4AKLl2pKRFdyxC8nREWv4otSl/QlrZ6dlV/N1B0pSAIIzcH7IL03FNlb
	XmrL7nSPKTRapHlNqimK+9dRz+om1WZ3DTQ0tJ2SLz5sfhP4a5lyxtBF2kIUZ3Qogn8Kcl
	CouZc4hl2Qmb3WbCfSQ59zncA47rMJA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HRr88cGp0aJ6hkWcsN77WfomiuKofwdfs4HW/t4DLtI=;
	b=QyTIiOSvpks6sVa9IhAIW9eqwhlNn7AaaT0OkHeF/px8firRP/8moREkg15HuwXVKbtnQH
	phOZHlmNLAT4W87fl1DmZ/9C/V1juCFoUKXaEhTgPuEh1DMwLgF1iF1A3eT9+A1QVoGhvf
	cINtd5XAeK/VT+nw62ZZRR5jZdyBQxw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BPisOtcY;
	spf=pass (imf09.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50EFE62C8A;
	Fri, 18 Dec 2026 19:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E212F1F000DB;
	Fri, 18 Dec 2026 19:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621739;
	bh=HRr88cGp0aJ6hkWcsN77WfomiuKofwdfs4HW/t4DLtI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BPisOtcYGucjNtIMXZdjz4btFftczOloh3vcyml3TM6Y7Pmy6cvMWgEvYvcOBOGa5
	 6szDoKG4SC8lbjhRYPZcJYL9wW8bAAgb9Bd8mxfdX930gyQg00jjfH+rPI/cl8yrNT
	 eMC780sITIqZFzjjawbeMGXYUQpqiXIu9+3L1CXKX0ng+4aTSyvu+L9AnL5AC/lILv
	 qTQxIDPeSdjvn1keDCImOAqDrHEOi2Aq5ceiH7LdLJMM9iz/5s5kI1XLf+f/vs9K9F
	 C0LkS3WLw2YKv9rk3/GtJ+kkyA3/15GbawHnE7iPcjiDwqupU2W4jUBmKndsWxfre6
	 7ZgPEAOhJ+uEg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:37 +0100
Subject: [PATCH RFC 39/83] splice: add __pipe_consume_claimed()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-39-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2465; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nRrmY4gsLvC/2O/YcCRLywLQj5MfdYB2hM9gdTpuC4U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbdxpKYAT5pFJ8KR6x3XO+4u50qjLBUXfcV9
 /Hzi9HwTDSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG3QAKCRCOsFbVPuyx
 LRCUD/9lxqeO/jQC64lF1tqPlnrEgQE5xWEVY+jFu55gwFAPs3yiRdO2F2y4pWmAJi0EkDliGqg
 v86ROcGqNh9Tgfr6Rf5PKQvRIpryJx7PVh7fp81/n9xL9Xb8X433ozvmRoitL493TW4FQ+rThv2
 7fuAwFnjwfPNCa7fhx4faQwDvcUnLApybzLgzZsggn1T68jGTme/O0yK6dOA3ss5kCyHl3JOEy0
 mzxukx5L7IDMLVv2zOpQszE7mL6/LC79PR98wWFlG3DkkaTjg/q5pqKLn1uaXaNjC6zrdRbzUUT
 8M84e0Q5ZTwhyY44rwW//q1jCI9q/gDsAEYqheMXpvh+QsBDIsJK176E3PdUOBlmU7hWj9BIizB
 jQRIXwbitGBJmaRZ5j6t4WDxdypihDEUQhEaWrIOMFan0/LeQl2reOsQ2yBYZtEXGhrhe+vqYSr
 +dxKxD133EwWZ+k+67daTOQT8zWKAppd1NylHSDqWW47A4Qb00mK/A3c1yN+6aQeR3+9AvcHO1u
 qkV1BGTsUYQS7hPmywHPNpskRyNyl7UOZhf2fuse/rkbw+Gvdyu+EzjlRgzR2V2Ny9v4VoilHMj
 sFH/QG5nABqYktEEkZWJsI/NRorm7ElEIkD6oni6scB7JZWf5/lyCVhiAx2QsAXgHL5Y0ogCILz
 ra/B7JQe+KeksEg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B92DB140005
X-Rspam-User:
X-Stat-Signature: msiskjfw45muy4zhe71urz7mox4ncb91
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621739-735148
X-HE-Meta: U2FsdGVkX19TWalaa2SF/nM3E0Sa6h5/HSSIFNpJB+zf6V49UbWOS1fotSDjXNbrFLrCUhVFD4jm0xFBXOsW2++onX9yNm7yCyiGTOPmZ41CvVHPddy6qtZGbeHsLawpfU+33fV335nwAR/XKAKUkOkY9GPRWoxhIyCGklVYYtFd1mk4jHIO4MAW6ivNzxucHblEhvOyA6eOFClGECye8YE79NYw5d7DeKMgETKLyi1ohWaviw4kwE1cU4JnWkoRcLs/ILHCXJpRv+yLrbSfJQ6QK2QzY75apHiu7osGpsFH5JXAq4dmARJRvDrkvMn4IQ6kwg+MGQnnSbYqnO+1bBDPSNUz5VJ8nZjTthZd7w49bN00Pg7qU9YH5uTtgn/e7HOBnkZk6mTuH6k8Jc6qLt2B4B5uKkXMFhObhs2yMHGI1oTI1I8kw2yybs/lVo5s1CVtk25u6eM/BZxk8RvMWvEDdVG42i2xIfb3gReJXXDecdCM5aVtIFhi7JQJQsqE49dYIRu30tlYUnh6c/OuVrMW2fZAZccG9VPavSKQz+24hGMwxDpOTLIktpX7cCMb7ddVd0hHs9FTStxlpoXFnb6KCdZE12KVXhsf32QlTtfoM1QBKmIswlRL6GFAlaF0/ODeuw7DVOC+Mgl5PRJf1vxJMfx8hZPlsVLIbjCLLqmfu7NynR3gz7jN8daOSNxL83PzwZbQkgsBRXnYgTWyHbEpiZs5H/H50zEcI/ciYLU0TaXMvBmShX2iGM099diaMsO2nWFbvVMf/ltDa6JNd2D8Oq7stAE4uBtEtztLov1NjJf4AjHA4fAfmG+zCrfOF8CTcFgvpo19feBpvc/dLoLIX4drGZQO5yHyX36Eb2FtGE+UPx/DkCkg3FdyXakvzw1SAreQ1lpbAWmmhoqAoo0WgLxyjYx+z49jAkDQn6PuX26QYyOvDbX5YjuXqaim3kh1DG4yANeTiP08mES
 F5lpixdQ
 jlfxF3R0sfcpVtRuOpQXOEjq6MdYb60lr5+LlETsBpBlcjR2OugPxLEmn20EnF0tkSdDOLh3Nqu3/bT99rt1tXxbncX4nHKEK4GTUS9Er9VYSBTr9KR6rh8qUtkPt49p76F51H7ojfUXDSlqI2VhZYAqk7wHZzaSHLTWNRLAzkXCrZAPhHfrbMKWYb+t+KHq5bznbWzyEsiDiHCwiW+jn4KC/3YDFS4HSUssCFBAg2dppQL6bjoYhLwL6rHQTBPzRjObdynT1Aa5uOHpW2R51kpH9CSvzvAItQNkC/BgMrczxGg3v2kp7fsN8xS4qL3V1diZ/o57PLOrSiRhOleUxMKEQ1mm1fe8uwzXVkh51EwZ/AJM4VPNK9F0nIm/p3id0VcfDzqFUsa4lswF41KfQFNXZV4pKeO/FCDkVQK/8P624AgDjb5tl/bwjz9Gi1D3MoRxQvR9gbaDEUKjeKk1O8hgsYjKziq7ULG8SYOe403etiJXg9iFX9mEnet1k9NnEzqIuH2g7hl7bTs8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split out the loop that takes what was written out of the pipe from
iter_file_splice_write() into a helper. We will change how the buffers
are released there in later patches. splice_to_socket() uses it in the
next patch and a splice() into /dev/fuse is going to take its reply out
of the pipe the same way.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 50 ++++++++++++++++++++++++++++++++------------------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 5ced2a8af6df..29b3f80c9211 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -355,6 +355,35 @@ static inline void splice_unlock(struct pipe_inode_info *pipe,
 	}
 }
 
+/*
+ * Take @bytes out of the claimed buffers at the tail of @pipe, which is locked.
+ * The last one keeps what @bytes doesn't take of it. Returns whether the
+ * writers have to be told about the space that this made.
+ */
+static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
+{
+	unsigned int tail = pipe->tail;
+	bool made_space = false;
+
+	while (bytes) {
+		struct pipe_buffer *buf = pipe_buf(pipe, tail);
+
+		if (bytes < buf->len) {
+			buf->offset += bytes;
+			buf->len -= bytes;
+			break;
+		}
+		bytes -= buf->len;
+		buf->len = 0;
+		pipe_buf_release(pipe, buf);
+		pipe->tail = ++tail;
+		/* The private pipe of a task isn't locked and has no writers. */
+		if (!pipe_is_private(pipe))
+			made_space = true;
+	}
+	return made_space;
+}
+
 /**
  * splice_from_pipe_feed - feed available data from a pipe to a file
  * @pipe:	pipe to splice from
@@ -703,24 +732,9 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		sd.total_len -= ret;
 		*ppos = sd.pos;
 
-		/* dismiss the fully eaten buffers, adjust the partial one */
-		tail = pipe->tail;
-		while (ret) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			if (ret >= buf->len) {
-				ret -= buf->len;
-				buf->len = 0;
-				pipe_buf_release(pipe, buf);
-				tail++;
-				pipe->tail = tail;
-				if (!pipe_is_private(pipe))
-					sd.need_wakeup = true;
-			} else {
-				buf->offset += ret;
-				buf->len -= ret;
-				ret = 0;
-			}
-		}
+		/* Take out what was written. A short write leaves the rest. */
+		if (__pipe_consume_claimed(pipe, ret))
+			sd.need_wakeup = true;
 		pipe_unclaim(pipe);
 	}
 done:

-- 
2.53.0


