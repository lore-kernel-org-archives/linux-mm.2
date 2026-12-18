Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B01960A2637
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVV8puQM
Received: by kanga.kvack.org (Postfix)
	id 459F56B05D8; Fri, 18 Dec 2026 14:19:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BC8E6B05D9; Fri, 18 Dec 2026 14:19:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A8C06B05DA; Fri, 18 Dec 2026 14:19:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE6CC6B05D8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 52A4C1A0973
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:43 +0000 (UTC)
X-FDA: 85558068246.30.961F677
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 931171A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KVV8puQM;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621581;
	b=mL6EtdAbXxE6gff8ZxKzP4fCGPrjqX5lZ34RsvmvAUKt7xbJMlR/ZzuGu8UdVOfr1iZo6j
	V9K2DQVFz7esFBCAHyKP1sgJEsipoSLT9VMNBns0Z7aXtI7Dx2nIwNgiiQuWdzKOsuldXQ
	S7i4h0OIKrFctyAIlWgIs+rjepAIQgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HS3O8LNm4aeW+iq8cdo4B8mWoYtSwzblZYJwwHpNing=;
	b=lzTTpaIvW5pCXxK2nzLw/kNsqH7eeDdxOukR9UsViz1N3/8YTGpXVUhsgUbIUtV79gges6
	qufsOFgDcXiwD2IQqN3H0dvp65eFFnth29fuTkP024qy3LJXsTunV6xRZcPEksN6e9sxCF
	7zelz8pn5weW9xDjLwkOzA7JShxV4wY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KVV8puQM;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 35C0762E54;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FA21F00AE8;
	Fri, 18 Dec 2026 19:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621580;
	bh=HS3O8LNm4aeW+iq8cdo4B8mWoYtSwzblZYJwwHpNing=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KVV8puQMG9KZIFhKhw2S8hHk5qnAD5HQvrQgeBWlrF8AOcQnyzG5wapaf/aE+3lw+
	 9S5W8RNP42ixL3T7ncHOFLRZC142J1bjaFfkbOaNXHTY5pC8sJxVxJt+RlRt8+lVPl
	 nUUO5gwHeDRWfs3SwEtoVneQA8NnF1KyRCvBNFjSlWJXw1s+gcuGYXuwUaXcJSdHpC
	 AbeVAgbeSfxwQ2kxizSlPQCzFfpxtLd1BzjGblyMYA8SxjviFTnsp0/YEHfmtM79g9
	 8gTAYh33tzk5jBAc4QxVpdwSBpNbgcw3HVNkN1iaRQnmJ/d6xxU9p3Z2GN7mDNYt/h
	 a8M59HGcl6Ipw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:04 +0100
Subject: [PATCH RFC 06/83] pipe: annotate racy checks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2211; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7xWbycVdaQ+kkEUSjVpBIO09U3iOViHlciUNyH2wICY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaneWB0OTFbpyLx1S0Ro7LrF2eXYtOrJUJiV
 Owemx0mpeWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGpwAKCRCOsFbVPuyx
 LSH6D/0XVOvZbJ5WD7l8ULYybNs99basBBmD9Uh7Ej3akI3uIgs5Lwz7Y91kqZqXfZAgak+qBVp
 MsW2gtRvhHMbiOGnad+vhOeDex/8Kz6WfjPJP7WUwv14zSUOantOrmAShzR+IjmC8TSRL1novML
 DeIpOpcHx6g+LJUSdiVtSsRvV/x6htL50nTr7aToQGCBR9fRjZbGf2TRPMvBKcrNQjwunOfEYQ/
 dstZMAORRjT1OOfTDl5XQ1mxLol1Ve2+EP5PoBjVsekUAVVRJAgNBUdQA7HwNTwjhaoELw9XdC0
 0LNpmZV/Ylrh2CoEkMT+6bahF38w5YdClX/PaMlPakru1WQT5pjaAGPU7pIZ6FZkr+l+gNVtzae
 YxYcuOcNdVzZIjdZ2tMBljXFXQNGC43i5dc2oUF646Lz+P8dtK2RoH9tWHduRuvidQPF5CvzD/1
 5N856E9wiCzqsFSD8woJS6BTM8HLa1HyqXgUj3wHDqCDHdBZXn2/OwNDTWd2uP9NlT9sgQ2ko2u
 N/Keae3z0lih6ILo5fQvU35A+40UwL5Wf+2eXPCwKnfWVOWuZcJ1ok7CGrsS5oZNlYFG9jKFmZK
 7L9+qaDzOK1kI4QAegYik5+5j8XGNl6vmiTk7upF5LdT6GOAh4YyXjjsjIkawEI0gM7fxZeGGfl
 yVY7lbCE2A5baeQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Queue-Id: 931171A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: j6p4o4fjkcnp3eiq1py5t95xej17pang
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621581-990899
X-HE-Meta: U2FsdGVkX1+Zs9/Elp6GgQW2H0XWR80Hi+Y1zo/3iSKYInFix/Ksuf9S1LIefhEdM1jJURoI3cML/7/d9IFptLJocEvnJxeN5aN3mMRlLfCGMGMsnVGEx3vR6PJOWk1RuZmEvnpledE5p+KivHq5H4l0eyNtFuTb1PjvNt6LUbUknqJl4/blJT01NGAAnJgyHc9+MhSBZcvqkRAoNGJPbPBZUNuvmd6FRMaqXGlf0qP7HWZjq2PUe9p8WEm0oOec2rzr472gl30+OXzYdlcIq4Do07WNW0Tdtl+F8tvjiq/6LA9HJg8fT/v3LXAODGVE2h2E5wG8M/QFlxV9mRhhcxYlxDZeoluuPNKiBc8sv0Twzqpv6BpihEHnmSe/rurWkQvarBvle5VuwJlt2PpG5pynoNtrJhBlz4mbRErqG1Ysiuj53CSp1RALdqSJPdL/yBrTHuolkYSmt516tqrlwTrk4maAmKhPX6XlOt9ssJjm/DlLp+2OsRtjfVtVusX4EBoZjG40mVYvMHI5IQrk5QrJCAPMkopePvPZ5qEGHiUVLWACd8mWPJq4q4NOSF/b9Xv56VAxylTgmkQVI98RIEwMw6A2ih4fT5wF165O7iubv64Qm93vAIA2rXxo7HD1b2u1jjY8TJhxgDhKo5txgm3YjebKsLZeeqPiMJx6l0Ac6TW8nLtOReQO5xpgl9EXLM5O/w4SsHDLLqoVdF5EiP13JFud9AdUt3Bs9IlXkIoxgGdFG93asHzHOuF5P+xETikX/0YVreyXmWn7Sjzy/K5Swi+ZRnvtYxb8akLa2ZVkh/FtGx5nyQFRX06XZvy2P1sgVd3mYoaJqUsKHB3Q3t6D4yCqceOhEZopt4O81WLoSyUyBTlVLeX7e0WY6PjXqzF/pGGRt7qOhDaCs3pTZVQnWAZDcvc38AmPWD69VQSbflYV9cehMQhL/gceFZ7XNB2ioEjvPnJwIGOREBl
 80L27NrQ
 K7tvTDlCQybUVKOqlffzguj/bA3pNSm/41vSi+YuIxwbmXsXKX4+NL2IiTWlkMyzHbyIkcL2Xwxpvflwt+H38HTkKgxG07G3Kkk5jHjr5PQvlNiEMKHDjiccwLqUevXiGnUPG1ddiJJ9hyNUqAk2f2rFW4eDzmmj8xLdGdSuA6EBYEBT+7R2Zj2PXLJ5DYveP/03tHE7fHUv/LPrjJ5D3xix+iXIxsVTMrHcv7qoMuNwB/qath/VYlGAPAZS4EhDrWJdyJidmNDi4CqhjBLzXawr0v2B61/uJWLKfHNVLfWVGmoQL0lREibE9cXSgQAcSmf5GBZPt4w0AFzWyr9hnCFr7l7ZWOU9WBiRIwlZVwRPR6wCNW88K8x+ca++3Mewb0ojqXeKumwdKzbptHo1Y8NdpWSQW+b7teTd3qM1IsLcraH7XINsdf3WqDQt9QDyrPulkR/9DhWcMVUnJu84UC7lnbB+4PvVXnRoGNE9ELL3b9XMkZvEDqGk8BHjuyqg6Tr6HhBG5MJHIRKFB7KvolstUOcYIvtvTGuJMsC46a3uJx2nuDjpk864V+OrJ3BLgh3NbUdJJRcAuGSNuLfiyCyl2CWSYYHdSOEBQWQzNlcjb2tC4hRgxRtbhDsPSh6i3SZiQ8KRHTyxciXEMH/m1SwHv7741Qr77H13FSzqKuCZzs7Lnx7pUKDBoV5y72VPRdugCsoU1CGhR8DowvTaWM45uI556xtHqx8BMjCmiPLi7FfQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pipe_poll() checks pipe->readers, pipe->writers, pipe->w_counter and
pipe->max_usage without holding the pipe lock. wait_for_dump_helpers()
does the same with pipe->readers while it waits for the usermode helper
to close its end of the pipe. That's fine as both check again once
they're woken. Annotate these races by using READ_ONCE() like
pipe_readable() and pipe_writable() already do.

Reported-by: syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/r/0000000000001d314b061fc9d5c1@google.com
Link: https://lore.kernel.org/r/20220308025820.2077261-1-lv.ruyi@zte.com.cn
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/coredump.c | 2 +-
 fs/pipe.c     | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d115999..f3d7f2b58402 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -607,7 +607,7 @@ static void wait_for_dump_helpers(struct file *file)
 	 * We actually want wait_event_freezable() but then we need
 	 * to clear TIF_SIGPENDING and improve dump_interrupted().
 	 */
-	wait_event_interruptible(pipe->rd_wait, pipe->readers == 1);
+	wait_event_interruptible(pipe->rd_wait, READ_ONCE(pipe->readers) == 1);
 
 	pipe_lock(pipe);
 	pipe->readers--;
diff --git a/fs/pipe.c b/fs/pipe.c
index 4c1122597a3c..b5eea3a991c9 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -728,18 +728,19 @@ pipe_poll(struct file *filp, poll_table *wait)
 	if (filp->f_mode & FMODE_READ) {
 		if (!pipe_empty(idx.head, idx.tail))
 			mask |= EPOLLIN | EPOLLRDNORM;
-		if (!pipe->writers && filp->f_pipe != pipe->w_counter)
+		if (!READ_ONCE(pipe->writers) &&
+		    filp->f_pipe != READ_ONCE(pipe->w_counter))
 			mask |= EPOLLHUP;
 	}
 
 	if (filp->f_mode & FMODE_WRITE) {
-		if (!pipe_full(idx.head, idx.tail, pipe->max_usage))
+		if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
 			mask |= EPOLLOUT | EPOLLWRNORM;
 		/*
 		 * Most Unices do not set EPOLLERR for FIFOs but on Linux they
 		 * behave exactly like pipes for poll().
 		 */
-		if (!pipe->readers)
+		if (!READ_ONCE(pipe->readers))
 			mask |= EPOLLERR;
 	}
 

-- 
2.53.0


