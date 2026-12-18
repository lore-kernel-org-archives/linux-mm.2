Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5921B606C694
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1pAEc72
Received: by kanga.kvack.org (Postfix)
	id 51FB76B05F8; Fri, 18 Dec 2026 14:20:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A90A6B05F9; Fri, 18 Dec 2026 14:20:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 397736B05FB; Fri, 18 Dec 2026 14:20:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AE6886B05F8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:46 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 397C31A0973
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:46 +0000 (UTC)
X-FDA: 85558070892.12.0A8F95E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 690B780002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g1pAEc72;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621644;
	b=cCgy60xJ/n4OX6vbf4HkR4VtTBxddTY5/HYqr0b+y11o32xa3MWdgvvEJBwQhYS7Lg8Psn
	WNpAYY/mtt2I9Ky5/9dChieAJLCZ2T7bCdxq1l1IjnLe1HXgM8a+wyYnqabgDh4oCe75U2
	2nbB1/xion/1Jare+YJ26q5lmWPhb5w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d7//R0gswSOL4xLvrAznu2SZnyHnB0CMNadvMZzC+dc=;
	b=6A0H2V0A7eLj17FbOq7Ks+LBG6XFcgVyKEI0dOvv7UvGsgTqqA6BbIFgZqUL190Uktsszu
	qw9AJCfWUDg7nbRrTwDtwb7aC3hUwPI2gid98ERnB3d5S3e9/LKE/TM1X41vqbCGGwQlca
	/zuUMyq8M8iN7uYfphp80tr2Qlr1q2c=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g1pAEc72;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B205D43C52;
	Fri, 18 Dec 2026 19:20:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FCC1F000D9;
	Fri, 18 Dec 2026 19:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621643;
	bh=d7//R0gswSOL4xLvrAznu2SZnyHnB0CMNadvMZzC+dc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g1pAEc72Mc6nY3swux4sXoGLGgYpaiva6E494SwWrbtib8FA+l+woX8Jyrm/S3An+
	 Pz/dlNTC9c5XZCyt3w4wuSLP+NcQ68XPbe2zazPAI8MpVqoPTqjEI/m5lP82C8q1L5
	 nu10xUn/cw8OFFT22Uxs7HohAK22e9sDQ27op2FbxgONo1fkgtdul/hlVByRwKl+0b
	 IDkwjDoRyO4mkbIVwNnIvRmPrZISfMMFCdp8WuxgoKpmJ5191snMdZ+E6olgzwG6RJ
	 MjcE8XFetXb9oL1bEzUq/oG1+HF4ym+fDwlNxWQzmwd1zKd5d9QDE27oTJvL/YFzoO
	 DlypUmgKRYWCg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:17 +0100
Subject: [PATCH RFC 19/83] pipe: add pipe_is_private()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-19-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2757; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zFfZmAjpRO/t+Q0hDrJyV8xMZ9RY0wRbspHcgAKBTZg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa8jaB4VUi4aHpX0LOmpYQDntmb/5RqShcuC
 Zimtc+1RgeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGvAAKCRCOsFbVPuyx
 LV/9EACEnz7SZmkrsUVpaJ32TeQJDaFBt6sL1QPIGs/uOtZGZLN9sqaJRWhFQJJyS2anZOHHK3k
 sOr5i+L2F8ifz1cn5c6b1i49MS4Urt3vhlKyxA4yV2UQq8hLYb53Ezd4/xzL7888yLaUR9FZliu
 /4/MY/i4Kvjn7BQP4IPuLdmsrEVXZ2JaLZblYQLFxtz1JJjnOi92QWFrVRD/JYyVvT37ICDJLj+
 YD5hlyG4LxWNqgWxs4787gYm65zSx1unzMmlCB09XqqCdtAlWkjLw0F6oohYhLM8sp/GqQgoifC
 ULQbh+0MY4CGsTS++J0kNEKVDnytTCb53zbDIn0QRIoTZFA3VnokQ1FBvCbKSJBY8dlNKwBI92z
 JCWezHyp3oKSbHWrNVPQeJJZ7ei9Wgw2sHUcd+sat7UVxjib2rdhgC9tZw//tE0i+c58qccQNDi
 CDQDunrjuCsYPbLCyGztROCDr68MG+qHizRYX2Crg1XEVKIMbZasUvIpelfW6R9W0NUqFSFVAy2
 um39F2GNocdPrFni68jm12tVkBivlo7R6Tt/MY09yUfttwNfateSoRJ065R+3ZF87YpfbUCjWYM
 ggy8FOzdQNi9JOiiamkcqqirp56qgJeAEbjcKTW4xUxUWOpND+2B0SVh5HBK1r/tRwzOiqWiQ5g
 g0PvDXkdRTl29Tg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eb6dhe8txwhuuisnyfepmayez4x1zodz
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 690B780002
X-HE-Tag: 1797621644-697026
X-HE-Meta: U2FsdGVkX1/eUUn0NAM0ypwrBHJSkoy6uXN2BiiTb0d4xNiY/jnKjf5mUfd+Tfzf3xA1D2vjjZ4+cqauQ58NtO//uk3Nud+DXascGg9mNKy6q90IBSGDP6DUUaSIaehBSSuOC+H5JA1+MFhe4VYX1rYSQPYxBHphVg7HtvCw7W2C0RKPkvPyJifRY0cN0mQGNiC5zvhwzKNjUuIKuMcjXAHpxS+bEKsik2CB1v7Az1xvvJOmOceRwlbV1yd+HcLNpaIMPup5JsQTcvad9hNc3eq2MQT8RPJjEPlnhxgqrmwrHqOEYY7F3lEdf8CjKhwJgdZKPifYqhC5zcrP0maHo988EGPoIpGgTnAqQy6jSbr17SR9x02oQzxDF4V4/Hu44DL4EnK5PFpT481LO+jUwA/ni34yjbgZckgIcHEqShuSsA1fxvROuVSdpma0zDq3RrTpFUroxDZbC6mLh+rm3PaOlUkHibwdZg2cxU9BOKtov8PKdZsf973yBC9G9Eg9kpxJwFmHEKCEimCYYx71puSha7xvXscj/yoH+J6K6DuEyb3uVii/o1XXVhP8ZtDHSflYFjFc9XDwdci3PoLPu9x1SI2hLRWW7kQxOOGykWjnRu3wdtsZwx3lyb2ccqctYL3iRb6ZojfdBaNMOj47DaXq9GmHSBceegBgbK19s7QzRmc4RK9wOoz65Pi4ZysYczTRNWBgovUOwQmylfrpCAgMxEow4oF17QCLUBMOCyXiAZuJBQLDTGe89pgjdY9dqbkHO+iWOZs3c4wfANOYow2pMvlUfzIO5QWbQvF7sZsrqWS0jA3kodRMDxDJ4OaINqBswFU7oKkcQjNwY9TkYwdBat5RY4bICxU94HDLz9z8e8lhGh9txmNIOFQI9dBSJuM8zAZgT270ciQydsKFkl1YZIMsisBo6b2Dbfv3J13nLFDsZFDMUJ2P6JKL2URX3wRyvfsT8AsE6cjTLI1
 MHmIzj22
 GeypJqlGA5+bJwK4RO3yszoj0mSOvFtwZk9HoHtohRnlklpNNigHBo7s6erQ4+g+8S/S5PCP/hw7GpsyoJv2K4xT3okONjsEgfv+yb2wOv4F/cTWOQDu3M1wDrxRvTBwCGG74fMugbopyxOm8V8E3lSQWMx2fvjzfMFpy+R5g7kbX4bD3oeduzVeLwSY+yZkaN0JcH7lbT4eW152xA0bTKK59c0Rm/D7HjjSKEKwG+SDvRaHLx290lUYpMAoWkEjQMysEi50qb7YaJQlnnGGsO18oVQ3l7zdcws1bLSJ68YXHn3v8bTAbOHQOtgNeegmXyXQhn12F81nxmrHWvYIwpyIP9Q7NWiXBJpqN8zKcDwD2d7nCqE9TCMxcpj9ARpL2efjgaVmT81atkckFt+okUADbQ55gIBGMtUEmpec3oNX7ggd5laY70wacfE5739fv2im4xRPBhqP5cC5ebCUJN7qGhWYGkHF6ghj2XPGrFvXQ1exW2DINuh/rweOn5+j/0bMR725f08g2Rus=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pipe that a task splices through on its own has no files. No other
task can see it so it isn't locked and it has no writers that would have
to be woken up. pipe_lock(), pipe_unlock() and the splice code check
pipe->files for that. Add pipe_is_private() so that the check says what
it is for. Later patches add more of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   |  4 ++--
 fs/pipe.h   | 10 ++++++++++
 fs/splice.c |  6 +++---
 3 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 46cc273ff094..b2fee64aecc2 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -94,7 +94,7 @@ static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
 
 void pipe_lock(struct pipe_inode_info *pipe)
 {
-	if (pipe->files)
+	if (!pipe_is_private(pipe))
 		__pipe_lock(pipe);
 }
 EXPORT_SYMBOL(pipe_lock);
@@ -107,7 +107,7 @@ static __always_inline void __pipe_unlock(struct pipe_inode_info *pipe)
 
 void pipe_unlock(struct pipe_inode_info *pipe)
 {
-	if (pipe->files)
+	if (!pipe_is_private(pipe))
 		__pipe_unlock(pipe);
 }
 EXPORT_SYMBOL(pipe_unlock);
diff --git a/fs/pipe.h b/fs/pipe.h
index dbb4f2b666e6..0ed0ad2e1a17 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -4,6 +4,16 @@
 
 #include <linux/pipe_fs_i.h>
 
+/*
+ * The pipe that a task splices through on its own, see splice_private_pipe().
+ * No other task sees it. It has no files and no writers and is never locked,
+ * claimed or waited on.
+ */
+static inline bool pipe_is_private(const struct pipe_inode_info *pipe)
+{
+	return !pipe->files;
+}
+
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 
diff --git a/fs/splice.c b/fs/splice.c
index 4acca4516b95..55e7693c43e3 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -401,7 +401,7 @@ static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_des
 			pipe_buf_release(pipe, buf);
 			tail++;
 			pipe->tail = tail;
-			if (pipe->files)
+			if (!pipe_is_private(pipe))
 				sd->need_wakeup = true;
 		}
 
@@ -683,7 +683,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 				pipe_buf_release(pipe, buf);
 				tail++;
 				pipe->tail = tail;
-				if (pipe->files)
+				if (!pipe_is_private(pipe))
 					sd.need_wakeup = true;
 			} else {
 				buf->offset += ret;
@@ -807,7 +807,7 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 		if (tail != pipe->tail) {
 			pipe->tail = tail;
-			if (pipe->files)
+			if (!pipe_is_private(pipe))
 				sd.need_wakeup = true;
 		}
 	}

-- 
2.53.0


