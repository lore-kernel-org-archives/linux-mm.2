Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EE66606A695
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwUserj7
Received: by kanga.kvack.org (Postfix)
	id 263096B066C; Fri, 18 Dec 2026 14:22:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 214396B066F; Fri, 18 Dec 2026 14:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B4BB6B0670; Fri, 18 Dec 2026 14:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D97266B066C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 573A2A095E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:02 +0000 (UTC)
X-FDA: 85558074084.25.E8C5AA2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id AA126C001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:00 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jwUserj7;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621720;
	b=bxfbG2CgIo/GE7DiwkzrgcWimkH3XLH2rTiQuog/EXk3HkzAmE5Ydbvzu1K1iz0MHx2ucT
	Jrc1nQZAh3kjCwQMudQuik9xAvDpzAnHechxYSJcAZ+xudFhVrGEemxsaqJK6krQw6ED/Y
	gZNpfgciDgxOL4CBfPC6Q+GE3V8YZc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621720;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+gTABzGYwSHVxAXX52ksMzcgmeCBlTexKP3eIWhIfDE=;
	b=MwTq4IibNMZ9eh7ABr6G763VOLqIrvZUSLYh3/EcyA+ZF/EVsQQI0OlMc6gHxMFxG4yNSa
	iwc8yeI5aRDPzOr3xkpOK+mBUkxQbu20dcw7hD2r2YpdfXyw166qVKmioe3wp+H375Jjba
	Jtf9evLFNz3laM/K57KpK89KERYz6CY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jwUserj7;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4529560F94;
	Fri, 18 Dec 2026 19:22:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12451F000DB;
	Fri, 18 Dec 2026 19:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621720;
	bh=+gTABzGYwSHVxAXX52ksMzcgmeCBlTexKP3eIWhIfDE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jwUserj7szw6j+vZarYBiqoey22k4AWHINhd5+ddMVx1H7OqGnCGGreKIKBQA7rX3
	 ZMSnCRetLeaDRMbMrVpibCzWn1TjaDkFJnHO0wUfS3sdRk3tjc3Yw8Mz7sPGPnC2EC
	 wgRP9yILlyASe3xvpBWJF7DFhAbqkdkL3DT0EJH0iEV38QBR1+9FSvCb1zD6ABPFfj
	 FnPPNlgSytYJ0WItUxWUTU4xRmPsb7BkIzM6TaYoaA6Ae7yhTf8zasbw90Z1U/nJo9
	 DwOOTaCWOdDdqVK2BluO6EzXVliVtrdRu2VUzTDAS0wLeSQ4Y89vKfSd5qz0b1P3kM
	 yvBAXHPiU5G0g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:33 +0100
Subject: [PATCH RFC 35/83] pipe: add pipe_has_data()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-35-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2213; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SS3W0/chSCwNbxDTZyio57IVZLvzwDUeDkKNxRegfXw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbWf9ks2BdHX01gvFgfx1z5HXlQlzwMMGqSI
 lRvgyVSytuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG1gAKCRCOsFbVPuyx
 LejJEACchJZNb3DM5LKIVnL2vhaqWZYcv/uftkadB5suCm6Qn9AJfJGeVAj2LvvUhXqjztm5nIX
 /9+xyR2xNZbrsqNzxjKj+zsg6usfg6ISOXmX7t2iZEuwPuD/j/GauSF2EqiPNBGqwKcXYP1wRY8
 Hc092/8xsdDUScf9l8y7ENW+IGhp0iYjNcnjcWTmYrRlDr75LY2x1iCLHQ/nmXEmRyWL1Lnq24d
 VdHEoWkZMuqOv7G4WRLGvi2b/FkNlZw8xtPWo4LhIcaEBnzhrHBLnrkZKCuCUtU+weuAtAfjlRV
 HZsggq3ds4s7LA8zIbA40bZTMqmQbRwAJ3naO6eFC6aDRTO3cg4Oo4wTCUrimzQeDs8Y3cx5A96
 IkPCdsFR6SVSave7coRA6WDfgGKSRBHFQLVv9mj6hwT5DR73c2OXQxzfFDmyKFTRMbt1Ly83hKn
 JwbC/spsg6KqoNuSkRAjUoTHgu9jlhSZyfHIde+3ZGldDYkYIKOewQ10yIjaqy1D/SMBZ5Gvkfr
 B3zYXaYF52tThJKwNlBhJ2wAzMDefMtbkS3vdRHt3q9TyiW32pbcdhDfAPhuPai5oe9AKD8vpUA
 s6As7r6OzsTVtve54D6i115SAeF6hcw6Gb+GPh/7qD1/xbiiYxE+pK8kYfNpDmpj7Iyp78tziFV
 phgYdC0W5oYhe+A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AA126C001A
X-Stat-Signature: urdy8m7ikujss46eau9aepauh95s5znh
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621720-312294
X-HE-Meta: U2FsdGVkX18YpSjZiyghegW3R3pGDSLj5XhuO9mvuLAJzTnQfX+I501GPeB9bRDTd0Pm0W8kgaYd5/4mqxdZ7j+1LcFJ/YUM65os8yBLgot0V4KK57zlC9LibY9tnYFbBzcv9vWbx650LhmMlgy4/5xYKCkZ+F2+7lSEx77SWDEchU0RWoqRO8wkSHyNUckxGr3EC3a0HzYlgx53RMn2e0eGDxsxeMD9lGOn86Z2AVPcB89tIcmT4unNaCvg/2U8FzpYwwb4OWQgNredYFnhP5m3mZXVcZeSdrYFwC14dC9+Pu35ISKuf6V+Ss2LrNLkKZ9XhNyP0/z7HOpg7+Gt+XkTTy4Q/803JW8u0W1IPnvI5iKvMffWB692kluRVxtFAzSJuWVjj10/wAhBQGL4oq0YBzpaMxJBJz300hAJ3hf44bui6Px40wYlLdO/uRvhbYze8htu3ItCTwXOytJWMFpNH7yLXEkxisuCRFfYypY6tgrppBgNTvHxuOXvzMTpQzvlsFF+l7WOBQZDWn5BUGS9nHV7ro/fHqJt4z2iWI693ThL1QMOF4zTcdj4NCt+83mkJ/huLpHkwLyYCiQTWgxuOkJaRHUeZ+Ex6S3ZUavdGIe5y+ymgD3F9R9U3CKDcO78E6cJ7tM7mv0MbuuXEEUU1TOJfDOYeUt7ZJ7d66xgsMe+2C4bO60000Tj7cw6VSw7FHMBPgf3OktPy/QP5ZApnZ1d2SB0B5omGVRXveBGJQ7mSAJ3tdExJZfr/Uyy1iDWYKwGDOQs1cPeSHuzLog0du9JRODHaygE7yMxYbOjJREizAvryRNaJbHt9u+/WpqdKHokmwPy+aVFO0QHh0AhhKUuL2Vvdbx7zQ4QF/Afi2jSpZyKzLcKntOPtNYd7DU/8Q7XVcx5NcUHWdWoL/WzjZD+qAKLzcxnCmYUu/HtirGPKyzGKjuYVQutRgNvcjQnFEqauZkkBApZLW/
 blKhQU10
 BJ/2SnbnO/jf+eBN3p2XMRc7gdT7yVv/c2ST338UNXaiLtUfXHZCHID/Du0TUZnrYVGeahfUovC2NGcf5alrRmuRcn9O9emtvYvu5A1uJDYLPjLRklk6kjPYzqGHmZHsXutNTupT+B69nJ6QcExDW4EBHn3v3NMN+Vkx/BYtUjrGVNHDP04YNagrM1HS2Q82+unaQnvjTDJpxmbT3j9aATI0ILaPAg/wCFPkxVY9vPWNZE+kAJjxowdiuRaUxKghTuRUhmLGIVYwpDEMJPjg9Str6w8ycxNsEfx/oyINblCc3bE/DjwfvsV6oolaqszuPJYRogEjnSdO06huv9OWXxAXy8GNo3dkVEtimqmwUeIt1g39IDTcaWm02SOiAeEMLqgTlQp59RR3rA61AJqbfDy2LkxjXpP5QK+hu2Or5RL+on4lvNlQPCBfG/D1txnq3LzL/sX2sPW0s8/QaIVP5zcMYfOEzGEu+ohnLpNBYW18S5MZZsUSd1P2EPtcEeLuR2tEDRu3zU+yC2aU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Consumers check !pipe_is_empty() to find out whether a pipe has data for
them. Add pipe_has_data() for that, for fs/ only, and use it where a
consumer waits for data. tee() and splice() between two pipes only wait
for an empty pipe to fill. They look at the data once they hold the
locks of both pipes. EOF is still an empty pipe without writers.

This will be used in later patches for buffers that are in the pipe but
that only one consumer may use.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 2 +-
 fs/pipe.h   | 9 +++++++++
 fs/splice.c | 4 ++--
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 5c17d8c96a00..390af8dd2c1c 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -590,7 +590,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		wake_next_reader = true;
 		__pipe_lock(pipe);
 	}
-	if (pipe_is_empty(pipe))
+	if (!pipe_has_data(pipe))
 		wake_next_reader = false;
 	/* Consumed buffers may have refilled the pool; trim it and unlock. */
 	anon_pipe_trim_and_unlock(pipe);
diff --git a/fs/pipe.h b/fs/pipe.h
index f82fa9e8737d..bede63ee631c 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -23,6 +23,15 @@ void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_end_reserve(struct pipe_inode_info *pipe);
 void pipe_set_nospace(struct pipe_inode_info *pipe);
 
+/*
+ * Does @pipe have data that can be taken out? Without the pipe lock that's only
+ * a hint.
+ */
+static inline bool pipe_has_data(struct pipe_inode_info *pipe)
+{
+	return !pipe_is_empty_lockless(pipe);
+}
+
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256
 
diff --git a/fs/splice.c b/fs/splice.c
index de5ae4e3813f..f147b49c7cf9 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -447,8 +447,8 @@ static int splice_from_pipe_next(struct pipe_inode_info *pipe, struct splice_des
 		return -ERESTARTSYS;
 
 repeat:
-	while (pipe_is_empty(pipe)) {
-		if (!pipe->writers)
+	while (!pipe_has_data(pipe)) {
+		if (pipe_is_empty(pipe) && !pipe->writers)
 			return 0;
 
 		if (sd->num_spliced)

-- 
2.53.0


