Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3FAD606B7C9
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtTcIeD5
Received: by kanga.kvack.org (Postfix)
	id BAE326B05EC; Fri, 18 Dec 2026 14:20:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B10446B05ED; Fri, 18 Dec 2026 14:20:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B2216B05EE; Fri, 18 Dec 2026 14:20:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 520FD6B05EC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:20:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A3A021A097C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:22 +0000 (UTC)
X-FDA: 85558069884.20.18AE497
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id BBF47180005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:20:20 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VtTcIeD5;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621621;
	b=eypPnVBvUdG97m8ZguEZxTV3wqIFZS84W+IN2X4NQ0oVQqa+tRZmTYRwq7pn64HK5ZJATC
	4cXj0pZwrWUuJOkj/v0HRqY6tBCqfIsJMcXhWfLxF32kyQBgXrBCOG/kHn1+ZcsD/ATItW
	da0fWP6Z2jSaUME+M5QsWicpTzv6TGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621620;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=27CaOuRLekJuA/zbrLtHeKQvLi4Is3PdLjXK8oGfZAs=;
	b=TNqU330RnI/yaABwa+C4agP3cjKGTNgoffc/AQAstCEo9DxM9HZSaBtYSIfSi3LVbAHBE3
	KSn9w+cE+pQB8bsvh31cLZZyn3bx0HP3/c73OKd/qNlyXdKSmQlugNUiOxArlGreL0faJS
	uLkeqvOgOMfcemR/jR3D6l/DHMjLxE4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VtTcIeD5;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1FE35417B8;
	Fri, 18 Dec 2026 19:20:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DDF1F000D9;
	Fri, 18 Dec 2026 19:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621620;
	bh=27CaOuRLekJuA/zbrLtHeKQvLi4Is3PdLjXK8oGfZAs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VtTcIeD5nhfdCl6q3z1auKr5QiyeSHlwOLLU+ugk0KsLGHIN6FPaizxD8YGIvaicn
	 mv+LTYfKfchIh2idn842yZPlHI+dqU0CU0UU+mgmVZOE31k988SbepltQufzMl8Cxy
	 Lto959iqh1H+ok6bR8ULONfD41mNpMZlWSvg55jICDACVgQOO/4f+ykgqFjWJYAAIR
	 53I53YjKuvl3Tckxx/tJ5x7n+HeUdLlJsPeU3Ndrx8rzfZLCBcPOUqgCXuAKfjfb0b
	 IlOrXoCrCwNUHM+appWylD/Wd5iJeelBnWEIrEAVuOtyUkbi2A4i0j5fSdtPvbLop3
	 UZAALF7q1R+qw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:12 +0100
Subject: [PATCH RFC 14/83] pipe: top up the page pool when a write has
 waited for space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2058; i=brauner@kernel.org;
 h=from:subject:message-id; bh=aGNvimc+OP4jVZeWXnT8y+nR8oB7UedHGNpzjnDHuaQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa07XasULLXNq/6Z1KYx6JDmjwJIask70o84
 1l8XiyNwVCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGtAAKCRCOsFbVPuyx
 LdCvD/4xYImIyAOksZIwHmf9sWJ51CijkfufyHCfV6dtXYMfk4zGU1R9y02KMlAnKfNfwLB/RWx
 raVKKEkIrDqSodSF5May+ld/EMM58q8FkSUqPROZKR3gXMCJvldN3+72tkZYAHfvw7iKFRgnSU7
 aYO6co5a4ykIiGJEVpFeXGooF4sk93zk3MnvvhJdC7+DeUJUUCAlpYdEG8NXxzLLE6QxoCtX3GE
 TR1+YEi/YMmAnuTSF/ur4IvUGBC1+Ad9YS92sCrtAq+LXkGJFKfjVjxxlJzq7q1w2kIAwZm+E9I
 G9/GRgjWSU/etPpXAwtSQVjjPGtP9OcCR+lJXUgTdLhEZ8hQYhPwok9fvVzpeFBeFHq6PGYH+Ku
 tKkEnPo101woAAOeeIEDvjEKfgIorpW6V+LPnCbvAudbZXaOFTTWvHefNBl+uUtkgfQRSvjRWtT
 jtwDQFevFLkFiTb+FOW2ccm0WyZ4lE1UwWzsJsczwm1K78+GjIirqUIQrlsfN5Gfkzs1t7RchBf
 5O5R/iDoKUEPxVoZEdSd2sBjeWWiBG3FikcFk6JpUs1durPSKE9nq9Gg0UX47Ey2Rb9EckHv5nQ
 d+W25QWccbI+Jhpk9pzz3AQmYX2hRbe04P8QQ238k5KD/75mGAsJq57d4DHBa1hP6zUDAqQUN5P
 1rCLwsg0B50XIkw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BBF47180005
X-Rspam-User:
X-Stat-Signature: do1s8whyww4jdh74ph6e1ot74k75b9oe
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621620-835994
X-HE-Meta: U2FsdGVkX1+4MTQOStrVRHEZOE6ez2uEIKgFk9QkmxkeCftDkkxr7C9cNAMn0xUd1z/iRp88gNBJwA9sRZIT8GOciLNr3Q6RYo2pbZcewPvqAf6BfgsRIWHkpoOgKz9krQA36dL6k3az0hK1Ro54NoiqsFG+h4gLLoB7hcCnq1B38N6hiIXrlaVF8EUEIX307HsTQi6I00ls4RV3UhbcBtd95M7br8KjVwdkRizGOzAn7Ooo4cnU9FN3mgQ2RYlW/TnAZqvUkTQTKbFH8iAFKvHDVaaltiijEkmfFLMhU6KrD1E1GU1Lswftaj1oIFjjNKcaDd7RnFQyRctr0XMhwYJDy5mAcWEqRLQ5+focHq3XHkEjuUapBADG3IkUdZpwZsRCLI/o1eVpJMGjMlqMuKd13qKcHJnHAkcr1GoyrdJbHf8rxb/+I4TzlwXAIhR1KXA2pTP4F0dAwPi155M8Zcy6l211ZWVM5W/HZRD4zGIJewyEObYxS1BuC0k78G+FzG7Frjji/gdbJkxeaDcCJntNN6S12TQFEUZb2Jv0X3i7/4NU0GKwjuyi8QBPav+XVUkmZAyvUrnirnC3zowA/YaUhEvZQu4rqGmIh6NSB37iyyCr/CrkzlHwBUpC6O2UVW9kMwt80jmtd9IKA89Xew/vntS+ONOdtv5L05Fuu5BGU+IdqT+zqrPs7q4uMt7nabQwsvfejlxND9nKq7FE7UPkpIayRXSlDRyBWzT/tMyz6O0AP7TFRBspeC1tyRSGUEoIRiL7gZ9+ArYiA1QE5WdSQURLCPWV9DtiIzZggpEjxZ18VRURBaUpr8ippgG14o8SokKBz2FF16WsCsrgEuhcCZMGx02hbGCCrp4nVO3ogPg3ZnzI+1Dxv9p7cBweU7PZiD+2vVyrBroar3saJRxP9qFPKJPkcQeDOvQ0XooT0gAmsN4jRsCTMsaGDAUupv/2pOe5xuKXIyW3gqm
 Y0pyoTCg
 3cxKOBeH10dg2XmaPartYheAPAMF9IMRfd4xJJFPykrzWN8RPMqUGIupJRf4NH0niTkRO34JJ8GQ3jvHTSsqTlibIUPB1BN23uo4hK6rG6HU/Chs5RYUmLj06lJ9HI2Iew56C0Bi/jE9oQ3n6a6V8QT93nnqzoe7BlVo7Jdrv5Q0XwscF4+NHRd5z3aqD8XF9QuLrbHSvNbuLRT9wY94mDWUIwNWSCWNg40r5jzvwcrdBuulZ2R/fgLdU2h//HgQJvExqceAd/WOFuuhDfdUbK9QOWmiZHWkg99gm9okb2omThICNDLc++h6xwwSaZ8J5Vt/MKUWyJjqnx7KsJJw4TPvYgkl8hmbGrP9+cdoCURdnRJi7vjhu4CWLgdJsXGIgP/3u6KJbfmlsvZJSPCNacrmSrsKSG/qWikorJ3IMKiSKxYKJaWO76hFNWiByeSVez0xB2+EDLV4e66xGBmeelOyoF4m1dVnalXWQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write() tops up the page pool of the pipe before it takes the pipe
lock. But it only does that when it starts. After it has waited for
space it just takes the pipe lock again. At that point the read() that
made the space has trimmed the pool to PIPE_PREALLOC_KEEP pages. So a
write() that is bigger than the pipe allocates all pages but the first
two of each round with the pipe locked. That's 14 of them when a pipe of
the default size was emptied.

Top up the pool after a wait as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 1517cc492381..ab00d4d822c7 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -138,12 +138,12 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
  * lock/unlock cycle. anon_pipe_get_page() drains the pool instead of allocating
  * under the lock.
  */
-static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t total_len)
+static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 {
 	struct page *pages[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int want, have, need, n = 0;
 
-	want = min_t(unsigned int, DIV_ROUND_UP(total_len, PAGE_SIZE),
+	want = min_t(unsigned int, DIV_ROUND_UP(len, PAGE_SIZE),
 		     PIPE_PREALLOC_MAX);
 	/* Unlocked read; the pool is refilled under the lock below. */
 	have = min_t(unsigned int, READ_ONCE(pipe->prealloc.count), want);
@@ -606,7 +606,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
-		mutex_lock(&pipe->mutex);
+		/* The read that made space has trimmed the pool. */
+		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		was_empty = pipe_is_empty(pipe);
 		wake_next_writer = true;
 	}

-- 
2.53.0


