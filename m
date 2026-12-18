Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09756606D065
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAV1J7D7
Received: by kanga.kvack.org (Postfix)
	id 4D3086B0659; Fri, 18 Dec 2026 14:21:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45C076B065B; Fri, 18 Dec 2026 14:21:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 323D56B065C; Fri, 18 Dec 2026 14:21:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 05A3A6B0659
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:21:15 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 87662408F7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:15 +0000 (UTC)
X-FDA: 85558072110.27.AF80599
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id CBFE01C0013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:21:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAV1J7D7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621673;
	b=c0ufnly6NKiCDgmi06+iB11l5orfcV4KsqnDAUp457FwNsEZPDbi7haxvO7R57/2oCa9+d
	v1gNtaTnmDNZ3li3gjezdVKm3OEgjX31vzGNj/ELs3kCQgMX69gQl3GGSo9er6QEqTCgBa
	O6u4QTnD1l95YgjupR1QhQoXxj8i/7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bRfmFYl5nW1dU1f3r539/SVfvuH7XYXdoFkQ4kDHw3w=;
	b=RrFVwRdI+yOE5OjkDllYQxgr0w889gkoUYpYFWCPYYOieIpuGgkdO87j35T0/7tWSTe595
	Nkg7J0LQVkN6v2fTmQGZ4d8fcdaecZXxvhUyUQFePQlZYZ/HtrdTdJXUMEhiCCbdKEeIXP
	dLkUjSj4Xa1Dt6bNHz/Ck89tuzsCSkg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAV1J7D7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A45642256;
	Fri, 18 Dec 2026 19:21:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14021F000DC;
	Fri, 18 Dec 2026 19:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621672;
	bh=bRfmFYl5nW1dU1f3r539/SVfvuH7XYXdoFkQ4kDHw3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oAV1J7D7TaXOf+cGKoWVKbMsLLIVTeSnVf8eO7+L0KW7BfVkWWidr8bjONXNVBo12
	 M2soJqEFAivtR/xuTHdCrscIAUZiZvURkERz+JefwnPWgRwi3JNOPm+oNiidAnlh+s
	 oDwcaBLdpiEjeOqNqQwi8UR3mgI8AuGGGIZYLFG2ow0djlclxe5ndBDFF+lvtEx+T7
	 NlDzqAvEi+L+VjC99BCC0GOPEY+T72Qm778Uus38bxmODRFdVBVprTizkIxDPfFYnS
	 rGTQ0cq1k3Luw6BdjOiSLxt8iNoMFdWRMUhugLfBKOt9MjZcvIYSqDmWuu154g6C78
	 9Eig6dgGS0i8Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:23 +0100
Subject: [PATCH RFC 25/83] splice: don't call cond_resched() with the pipe
 locked
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-25-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=brauner@kernel.org;
 h=from:subject:message-id; bh=f0klVj3OeArdAM6OP98yoS0bpRpBdTFTStdYJBZl1o8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbGI5ZQAiGC1lx2d06hrHN3zR23Nl2vTTXeh
 CGF0/h1QW+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGxgAKCRCOsFbVPuyx
 LQ/6D/46DY9qI+9bYaU7u9wx18yPDBgkqxiK+MmujdKlvMYFTRzvqpN36tVjcUcwUgkqZ3LnRNt
 nw8FE4F9E3gZaweRF0xnAQN0SasXX9exZJGXMaPCjQIjGngZC+GAFnXMHZxVgaebq+1VZTilz3/
 84GO4k0glmb5BSyzfABVes7tS5CV5bISDIgwM+KrOKEoYKZ07bmaTjGolNj6pYINBkZNuiqHufi
 VAbi05dqfOi4vmZAvwrADChSbP6yZOKkeXTPRvVZpkUA3IjZZAuHwgS6ldFrJpD/9heyLlO58Vp
 8+KMfge7TZVMqB1LCwd6h85rTS0wWrq0obtmJQ9szh99/so1hQ5JdMC5Y33vWTffRuvqzzu2fvk
 RM14Vo43G619A2xWyAHHbIgcBDacwqjcOouXdzcxJLgTKKcQ5OKtle1lIAne9uUUBlU2QC3VKID
 s1HzeBG2z2fBtLb2UoUSBmzqHQ7mupusxk3JmV3K7pD2YEljUKGl7v+NBeKGvkqW/pImgKpKr59
 Fue5DEW9rSJA7f5A/JlBxPAJJ6rPhWatx3ZNZ7QWXrfsfQSrOX22vzam2ovoP903sccUeiQFo2Z
 4c55jmYArCJ31xmuEm/b7EZhOHClBVf5d5CMndQqqVbOEkqDmjjokQIvDDDJ7QOll/Nv596aDYR
 KsjTAynXnB6mJqQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: thx3zamxr1h5xx1xutmiogz7wd8scwgw
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CBFE01C0013
X-HE-Tag: 1797621672-153524
X-HE-Meta: U2FsdGVkX1+4rIIPZPW1gv4ztaoRD1loPV31NezjsdG2YCA51fwlyd0w8uuR0qNQmvLiYPqEwf+QCUu7b0W41BFcY+g0NXu5nPEQOEk9Qu6QTgDsVjR22e8Hvd4HUclh7BT5NBChNl6ICcDiPLSkz6ah9RodH2DOCc4hkgmsO+1bSJvR+tm865CGHe+rshEeoGuUH50F34GKiunzbJ4UWA5z8JzfblNkGY9CbwnDNj7K111tEfmifl2APIFPm8tknmQG0CLeDB9IEa9ey4YWR/bWV5/3V3GPeyEehO8CC70KH7UNNgWt/W8cpGccfQ2m3GhetHCIaZ8h/mnYvC9AQYJDCT3HX3vSCAVt1bEwdy9PkfhQdIDmUkhb4fK2mhSJLhRPUVHclI2VwpZOh1VLRmw2A3s1feqM+h8o/E0wmmtYH8oIuVJyWe68OV3z9nZjp64UnpQ+8aoBNUsrvO80BdyWC2J9JzX9GIR3DbggkDCSOBvahYuNtjCySmWphRErWkteUx77cS8uNNO2mOn9CCCYYLzNDznfhBiT9BuOjOGhwwmQf/2ukbQHovuBLw33ua3Xp+DpLkHKM/KZFd6XbmqyJ2wbGdRdJbfOugB/BdDP6oNSSC6Sr33aXx9aWCrhdBVUXsjIugXUOsYFOBjtvJ1hsjt5W3JdoLH0f5OI3OUFdoBZmEfymahvCAJL25Euh8jCB7f9bCX95QrGSy3jSpUOtKrDJJhWM+ITCVYd2XpAbxvSau0/JWVd731l5P4tlJ198MTk5uULSy8o5Gi6gREV6mExifkGb/17TG9wy3GnFtDxkM4mfEG5KWvGQQAsRvdYZ7eYU7mUxthRWr5ySEyBVzLLL+ya51YAdsffaGlTNU4AFp2jjYwBp8ZaVIRPxcOk1ImwXH6ZdNrrOqyQKk5P23I/SRQku2vNr1+D31NLPpaJilHXmcOGSBTO9+WBbSmD3KwIGTbEEL5dtmU
 /1nfZQOH
 kWY5ru16gusbTwmb3OmjhZlZjaf7gEbOZJluJeAYto/AY2e6huWO2q93akP8ErXtckpgk+b7a4eCQB6l7PtSD484ZCrwuCu1/xdyTpcyGR2SGsnucOAq/DJx7R1iwLIGbiPLPxGxps5dKm1mtIROqtXeSy+JMZR3lFxBm2+6ZvXfstuBimPM8IxgSCmWnYSamswV1gZnOQpsHKPf9fu6HiwN2b0LiF6pbb1TjIOe/IY4vTbnfugvAyjUxt0ESMaGpBYE9FgyPabR01y+p18z6CDY1YtC3KnW/2yukw7VUUPkG3KuKRICNUlL5mLkudzMahNpVlH+dsPy21IBam+GPUQUlduVESYoOZncg6Ju28rU+GwefemEzUCEO/q+LcymyKTYoxD7GbxfqsjZF+3YXkTGDrlHIboyxdGzxwTJhwMmo0ups395DXG/++uAYlcZHZQ8Pie8gkso3qRHxebLF92+wuaLOcNpjfXOZI3pEoXAGY5kB5AK1k127d8EF4QY8DTyKZq4h6M+xC6o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__splice_from_pipe() calls cond_resched() with the pipe locked and all
other tasks that want the pipe wait for as long as that takes.
Commit c2489e07c0a7 ("vfs: Avoid softlockups with sendfile(2)") added
it for sendfile() which loops in splice_direct_to_actor() over the
private pipe and had no other place to schedule.

We don't need it for a pipe that others can see. No other task can add
to the pipe while it is locked and once it is empty the loop ends unless
nothing was spliced yet. So a call takes up to what the ring holds and
then returns to userspace.

The loop in splice_direct_to_actor() still needs it. Neither
->splice_read() nor the actor has to schedule there. For example,
copy_splice_read() and splice_write_null() don't. So move the
cond_resched() into that loop where no pipe lock is held.

Note that cond_resched() only schedules without CONFIG_PREEMPTION so
architectures with lazy preemption don't see a difference.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/splice.c b/fs/splice.c
index 475d98ba8805..52ca3595aaf9 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -525,7 +525,6 @@ ssize_t __splice_from_pipe(struct pipe_inode_info *pipe, struct splice_desc *sd,
 
 	splice_from_pipe_begin(sd);
 	do {
-		cond_resched();
 		ret = splice_from_pipe_next(pipe, sd);
 		if (ret > 0)
 			ret = splice_from_pipe_feed(pipe, sd, actor);
@@ -1002,6 +1001,8 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 		size_t read_len;
 		loff_t pos = sd->pos, prev_pos = pos;
 
+		/* Neither the read nor the actor has to schedule. */
+		cond_resched();
 		ret = do_splice_read(in, &pos, pipe, len, flags);
 		if (unlikely(ret <= 0))
 			goto read_failure;

-- 
2.53.0


