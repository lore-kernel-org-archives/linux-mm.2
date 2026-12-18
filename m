Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5922960799A9
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/sO6rMm
Received: by kanga.kvack.org (Postfix)
	id 682A86B0671; Fri, 18 Dec 2026 14:22:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 632DE6B0673; Fri, 18 Dec 2026 14:22:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AD756B0674; Fri, 18 Dec 2026 14:22:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C6DC6B0671
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:22:13 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8815D4090A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:12 +0000 (UTC)
X-FDA: 85558074504.05.47069F1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id B43714000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:22:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/sO6rMm";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621730;
	b=h0h2M3bqD79P0BC9dDgi/SKqqrLl1CJaf7zAAeYvcbmi7y61kGWx1IpXCQzN8TcYwDsOHU
	30c3JsE2KVP3KyKMxM21BfOA7hb35+b0i8n4X807qUBbnIeux/hsyJ4GBODZVZmvBNJJN+
	miAJ3H+1ho21K9LXA4cjLg9MAxLF15Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1T2aISH5ea0trL1CH38kI8T4K/QBcWlacfzsv754u2Y=;
	b=lbXgcPY0Qbhtw/PnOn8yqEsTh9NcYYmYuRJf4oSICUnLm52tTxW+b14ygWsWae1OaTizeP
	m0qk6f4ouRb9IC5+ZonBh9GY9cb9ijNqxWv50XydseTDZHdja/J3AmMxkymynxZUOv5yc6
	0t+Mp6Z1BOHHaXK7efuUijmTDPVEm5s=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/sO6rMm";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A18F6401D3;
	Fri, 18 Dec 2026 19:22:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD331F000DA;
	Fri, 18 Dec 2026 19:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621729;
	bh=1T2aISH5ea0trL1CH38kI8T4K/QBcWlacfzsv754u2Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A/sO6rMm3jmzNm9fPbUj+eXtacQcy5/PW24gXRa0eh7+iiMjw4+x+g98DRiQewflQ
	 nJgFCmN36PD4Rklz4D8fwKLw6GDrXzAssM3lvIVB7cRq1bHH9OY4655FDQkfF+Fkhm
	 7h4/VW9aMDmZsxoWQcg5aFADF6jJww/jOfhbOtUvOX4AE3KLqmLs7+phee/2IMd93o
	 vwMs/DhrYW3vMRmdUIYzZzUY78fSR4wp5lAHEO8U5oWjmwn5ENIZ97zj4cvPHBd7iM
	 +/Cox2jkQ/2CZ9oSE1t7dVUKqTIH364KCx25frBCKWqdzKRC9RMLHNpJIDUUqxuOu3
	 gd3+v9VWo0wYw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:35 +0100
Subject: [PATCH RFC 37/83] fuse: wait for a claim on the pipe to go away
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-37-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2144; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CuvYzMoOiTJl6Har1Xu1HDy4bWVKkV6Kem0cYaTlRc8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbZmVw8oovO0EYC1gjSfd3x4L6kzhSlLbUCM
 pkERgTMeq+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG2QAKCRCOsFbVPuyx
 Lf9ID/9eq+t69z4nOBgISyXCN5d1sasYlQV/YoQPX+E+LGcHYLJac70WocGY5AUlePKGBhLmaeC
 FZS2W5zdFHT6LfNEKF7zlX0k7NnhzGWRGmJBbuXNtIYjIcrHCBaZ4JyxJpMl0V0TIwjo08dkYD4
 Yg+Jod5HkJNSo4ED4+xSVyAX5wFCEuAlDq+B4a+AcUA0c+KewkDqtiZNbXCDgUUuDM25wdQ5Gd0
 U1nvTY452CJf0rzdL5YpbvBxOaDP6mbmazvjSFSFWrtf4XTMyUYk0Cr3eBxYdclcCARftFsyon5
 r26SEGn0u/Zg/1o7jYAxChP9Gw2NgCEH2AG2oVoGqUO/ayqt/u1z0y6RNsiWPoPC8FLuzdnmfLn
 VMA6cZb7du6PfkAm7UAEaOCL2y7S7b52QHYLF5JqNTSY8YPxUrJy2Np6VqoE/orz3sebkSXIcsv
 iXJBeQh/2oUNPt9L66valyq+EBY2wT7z/d868iervEjWNqUH8AA+9ChL+x8Y2/hxCAud41zMDCH
 wvc6Wda4QaxN4Ig9XHgZotKiPI29kT/q/Up1Lpk1cqQSC7t5YlK3arKwlDMDDYuuAbiTW5yT8i1
 sl2xiWlSWegwZH78s/OTOzu2N1uSijqWtnkfu4med6F1kuv7ZnIzliiRGHhyD/5PccSD4dl0AZQ
 hzL4cUqeK6I/0aA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: ziz8j3t3fs13k3hcz8bmadoq5jddub9o
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B43714000A
X-HE-Tag: 1797621730-867154
X-HE-Meta: U2FsdGVkX19ePudv/Ee+R4Fgq8kB4EF1FzLxYuizrnbh56DRyY9lwhilF0BSDkMhs5qtOA7/+Ptf9TAuVPdIFdao0vVIqQILC2zcUdSZodAZeb3In39l/3ArKOS4W45TqO5o2P1I51sDxLaDL7dX8N0lNQA7BrnDNgwbYYHIWJsDuDfkqzFWwJ9zoB8WHRkm3aKR7cd3vXjOFgx5q2lADTbpcZZuKy/KQujgRb+vVxAOK/M7wYXkpWQJRYJfm+8zlgeKVPdvKvEew3SzBIs8T+pXohJdU+f6IYPcaLpbGVxG98Mw8kqXn5FzPS4V+Jr4sWStZeWO9j/SCHf9pM2Xud5h6kAFqRwhrz/IkyDHwD1ME6EjwqNJ3q3+sOGmYdXkNHGzTNa//lbe4Gh3Z2dLS4yLYVhhu6rl+OO7+ASdJSjw0BTsDeWI7xc4qAWiLmxplq+RaQRThnFIu+VtPKj7tx822NJqJkvDOzdo78y0uudo4cAdZj2IWQdCn8MjWqFx0UCgRuONU1r3Mp906qEmMWUxSkf5uS6MiYm731Z+RQ8wB+g+xcttUyNn/Oe4arO0jVbebBvWZbbziDqponfKmEtB5e72tn2FuzmYkgCU76tyCvhlZ3IObTRztNzj42NFv5w+EHmYTv2BPG2JsBhpkb+ZxhzGc0IAY/vhV+nTiLHjJerGz3Odgli20hVro042LEkoMaLSej0CELj/BnuO2i9pCTRmDf0aIZkbCfgJTvybieWADzJ0Tsd7Z/nm64vCVXCmoUqSPRloblG3nWc0MxkSM8cOG9qqb/bmywL96FeIY0o9+d60jWYFNHfK/8lwkCv1THRKpsfxjOhtNMjjbfE632vUh/Zi/Aa+zx3PhwyqXeW8KE61W9YkRB3AeHcVovE0sEQ/DVFtSHftrlYpWGxD6EblZyFl5MZE3V0PCXepREDSYoWAtxodT4ogCveafbeFNvhrWnegOYKyZBi
 3P40TT7L
 q0BI/uTWv3zi0r/qYz5xA3gvSuWvzUq8kQu1kpDbcFn2pcQRKpkNcvskgagqs5BpkJaoCUzEkst300IhtbLzVAO2R7MDX3PJAcMBsj/+2Ura8c8oZtVfUhnIkudlBLDvyukMtYmLzMgq3yROFmvZnE26Q3aoALB4VHAYJ24wdJ5JRSBsQPlsAkZGcXRdzLMaT5xH52/D5as87GZX+jMPl2b+NtAjIgvXiRjvyN9Nc5OsP/i2+DYuSgXmY61HWQKS10lEm5yM4J7BFs/9NVcCzkbMtbireGMZfjLZhXHHi1M+mWTtrjwfVnDjT2BGKLJ5qRqdIN5wfvVkyjOqGCig7wYqG9EDVsiJKwcumFyfe63es1Rudjq9XrJbe9Arns1bqnbNjU2AGuURpcRHbFpFLNWFdMuRzhY+DQubnvraVAvcKyVvne7rMef8mIiPkWZZG8Ubn2XozcSy8As7wHxbInGxWWlkp3ePVFCYoaTPfav/BzX5JXOwIrTfzOv3s5hp1t3Ud
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fuse_dev_splice_write() doesn't wait for data. It takes what is in the
pipe and fails if that is less than what it has to write. It must
not take buffers that another consumer has claimed and it must not fail
because of them either. So wait until the claim is gone. Currently,
that wait happens on the pipe lock.

Nothing was taken out of the pipe at that point. So we make the wait
interruptible and restart the system call after a signal. The task
takes signals and can be stopped and frozen while it waits, which it
can't on the pipe lock, and splice() doesn't fail with -EINTR because
of it.

io_uring does its splices in a worker and has no system call to
restart. A request that is cancelled while its worker waits here
completes with -EINTR. Currently, a worker that sleeps on the pipe lock
there can't be cancelled and the task that is destroying the ring spins
until the worker comes back. The request also completes with -EINTR if
the worker is stopped or frozen while it waits. That's what io_uring
does for every wait of a worker that a signal can end, like the one for
data in the pipe.

A caller that doesn't want to block isn't made to wait though. With
SPLICE_F_NONBLOCK we fail with -EAGAIN. splice() also sets that flag for
a pipe that was opened with O_NONBLOCK. The caller counts as turned away
by the claim like a reader does. When the claim is gone the readers of
the pipe are woken, poll() reports the data and SIGIO is sent.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index 432f9c15499c..a93dd7f6fa88 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1905,6 +1905,14 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 
 	pipe_lock(pipe);
 
+	/*
+	 * This doesn't wait for data but another task may still be at
+	 * the tail.
+	 */
+	ret = pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
+	if (ret)
+		return ret;
+
 	head = pipe->head;
 	tail = pipe->tail;
 	count = pipe_occupancy(head, tail);

-- 
2.53.0


