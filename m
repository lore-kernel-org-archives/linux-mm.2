Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEF9C606D056
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSYNh+1C
Received: by kanga.kvack.org (Postfix)
	id 17FA56B0614; Fri, 18 Dec 2026 14:25:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E23A6B0615; Fri, 18 Dec 2026 14:25:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC4A16B0616; Fri, 18 Dec 2026 14:24:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BC6EF6B0614
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:24:59 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3196B120917
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:59 +0000 (UTC)
X-FDA: 85558081518.26.A8AD279
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 3E67C100009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:24:57 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lSYNh+1C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621897;
	b=B6ChZCk1quVIx25fbGrcDxWw7ulWO2jtOSQboMmexYe7D154gzLK0OZsoPlX8EmloeM1nR
	K97mbCOJvMlVA7bvXlgDBsHtgvcSfaoyTEdmOPU/75jCqKcPWIK4PkJSGpUrBEozzVtk7R
	SID3TQV38kCamLbvpUS0nxZ3LQjv4Ys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UKgP3S8gqtOt5PurVizoD+pbEuluUHvxCmC4IwJSFyw=;
	b=lYxi3AcbCEiUXcW3ix1ShB6t1yjCz0CgzpyxY4RGT9Ajl1R30Citbvk91qVvZtpZ0eb2Tf
	oabRGsSnnVmYv421cDU1eOlpBA8BvNe5CL/xaQp+DXl/CUr/89sNY8xBAU0Vj64lFX5D2Y
	Nz1WftBITLiUuBzwcCajUbc7I6kxTr0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lSYNh+1C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E60841A26;
	Fri, 18 Dec 2026 19:24:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B491F000D9;
	Fri, 18 Dec 2026 19:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621896;
	bh=UKgP3S8gqtOt5PurVizoD+pbEuluUHvxCmC4IwJSFyw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lSYNh+1CtRhF/RW34suaQ6yOM/43iL82yoZ3RtiwrrYGPrHvvcEhoOXU2wRa9hYK6
	 sU0E+MmRfxkfB0lZ9+E8pqh4VppJBCqQ9OCbin2GwzVUMry1fCUYIT7kHc+PLDgnKc
	 xhYj0AjO7Mq9ZYfztQr4VvOQoySxHGXQQh/xaofwvyzUspYM9BE7QftlwegCqdGGKc
	 kYNbJlxsY5Cs0zcr4mRoDtBg34IYb+90bY/l63HZmeaNiTjtbn5Z6a0XRjj93Ae97W
	 QeyHx5hNxa+ldPij7yTw1XToVR1cfDM6/ipli2OdPSunZ/W18oXm4ox+sgmrAtiqQT
	 oc3zA8q2M9fBA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:10 +0100
Subject: [PATCH RFC 72/83] Documentation: document how pipes are locked
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16103; i=brauner@kernel.org;
 h=from:subject:message-id; bh=R61efUqr4/hKtK5hFrrJUTwCH49qFtntMqWs4yEe5RA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcTqBmsds8gy19WlkVhaHHaGLTAsVCV7LkLk
 g1hX5L37rKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHEwAKCRCOsFbVPuyx
 LZSjEAC5L6Af4BqYadkgvAaOq57t1Chf4M+SYOaqp5TZ7ZkQgzJZGk0cigornUUZZEHJZOIRPA2
 ZWuu3TUuUGxSo+B8V6krdjaeSTv+ZesWi+GIZIi1iFNpQsRc2bIk9LuT1tYCiFRG8nIzmuEVuGF
 iD4yIO+LwV68ktrDMI9SATL41wVPOK+7MvxAjLFFkzOhlvYBJhltAClnN5FfanAaS8yUkO/hs9l
 9/75c9FQlb0AVd8XLj8jz7i4td+MlUIugXY3PEIjarrJwLQpT0betKy+mJ3OgFN4/hOLCWyK7zY
 bXQbgEoXwSNwWR3TTuObbXTnSHS+RP+9Zz2sSwwNGDu8VRhB9DIRx3YMBCRAnWRwTOGZQVOOFUD
 /JR6BEJg3mnZPylo0K6j8lbB4c7AnVDJDVLVyZqcoVV5BX0p9B2mur3UmUIRwlrNpYJ7FhSLHnd
 zEg2q5iBXTQFcQeodRPneBhrd7tojb36vXeo4Tkcuz1fDMVOvGsC6vXmTmGboFVEKRIjbZiRu4+
 mjwMu7NiZ9nQv5vr00wt47IdvUIdpgWeIBIO6lhLcUy6ZTqcSnQ4UDrjLpt5a8mj8tSJHFty8hY
 7z++yd0FSrKFzWEb1POxeic7UzISOFQ9T+nq9AvTnhys44WdURiRPz6AKba7fltz0+i427C8KPJ
 ov2YWm+g4SRo09g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 5p5w8tmbjwyh4u6tdm8uimq6xyk7jzwm
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3E67C100009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797621897-136118
X-HE-Meta: U2FsdGVkX1/vWGip8VlDYsrqVcHv7mhxEykQE8QDrj5a1AolVVUjY91YFO3zXxb16DrLhP7iKUniiWO1nO8329Y4aYdMq6OwWqJfU8vUISL8ox7IfBqVE8c7YOn385t+YAjrC5kfm9XfapL3qc/iIPPu5KzoO/3uFF9/XuahGyApHVOxSEVxZQBCQlWP3Xda5FDVMjHKZavhvtaTt+4t2rgovV+IgXuHQxtmMwV5BEneAabJGDuSEzumYsn5OeoNXZoVRr7e2TxfS3ZszqyjlqxNnQNUp4U1SSONZoKoUFxyqxNCqclCvJW6LqO5t9sdqUP9tjHT5O6havhno5yP/qIA9MKAjvFz3USLPJvDm993jLDcns/w+MepoCMzYIqCcFSVvGfrHMOmco9U/g/BC9hzPrc7uuoCy0IfyZ1fW1U2cgaxwt5YiBzZ5IbuJypEpQ80hrSzqB2auhSHWXl5t/GCAzTqK8rznKR/URwvpx0WU7JU2IDT9pD/oJ1SPv3piuHVLpewUJorvw6E7WakrT23StCgxOauQQrWncBzObOQFvzBQTUt31b+SukIewgAm5ClgD83ihlxp0CeduY9yYtmHmLLVnTEkR24M++24E/Lo64ntmU5Os29MnpRZw5d1BxPQOFLjXAF1iBjMXafrXikt9WoN/jVvCgUmbE5iUIt/YK/uLr9F+D/AP+CFaWIL8o0WGgv2lXbYmwTP4igShehYvuXnjyJDv8oMaH/YgCHSoRDYhdyZUaGS7Gj5/qQk5aYjQYyhVvMAub4X3B8hR3MdbkjS9xeLqrTxlPZQgYXXfk6KP2DUHRVWSVK+TO+E+BAAViac2O/cSttxl4iCOzN37MPi0M9gf3CO978n8M7o3FLCx8Qkc3YpNdDfIi4vxz1FnTa6sVnhrb5+yr/Fz+fTYzbkSTP0eh8eapci7uVeIncZYm/rVGeYusDbNZtzWuG3mVpSK1cQYdd/Cq
 EsHLE76g
 DqYcQuS2WezeFLqMVB8esjHlnWDU2bJg7AxxTspSDst52nhyKuAqB9xsfEUwQZcjSPqJVzSMNWONEkMdgoYEWJYe1P5EGVh/FwlCpBjD1RcIfmMScSawwRF7wazG2nQWAyJkFwL1cf9wqxUqpG1ZO+7av6fUoqPKJ13H56Z5JZkHg4Ooeqt+0OrSdwceRsGCyNhL0Sr3sJ/3U30TQiDAEdr3t4cqjQA176v2pBsaXTidWojCwwmlxbxbo0SZR2gaKd8yPcE9x/7C/kcleplwkiIsM8MfTHiEH/8WjZoFOm+V6b43hNvD+ZZUvRXjf4tLEuJPgpuNHMJa1T8b5kV/yc5f1i+s24+1BRRW32Eg0pUndXmSYk77gT34RBEjd5+MqpigPqMdjVzgbVF5i4ioqvAL9xJkpbBNwSVLmjnQeu+kb2s+HFXfVXvYnd0+j6wquoRUqp3vpSGLB9WP/EFinvulE2nnr/zkPWmpEZXRqVm42zVfJOP+H/E4gxI8tlYCwyWZYRHFdDQZaZv3RJ/5lBkQZV/90Diall6mGpx/lQUA2X+I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that nothing sleeps with the pipe locked anymore and the pipe lock
is a spinlock document how pipes are locked. The document explains what
the pipe lock protects and what happens without it, reservations, claims
and how they are handed on, the tasks that are told about space, page
faults, what one lock hold does, dropping the pipe lock in the middle
and what a signal does to each wait. Point to it from fs/pipe.c.

Note that a page that read() or write() touches for the first time now
takes two page faults. The copy with the pipe lock held runs with page
faults disabled and only the copy without the pipe lock takes the fault
for real. That's up to 1 us per call. A caller that brings new memory
with every call skips the copy with the pipe lock held after two calls.
A write() of 4 KiB from memory that was never touched and a read() of
4 KiB into such memory take 1-3% longer on x86-64.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/splice.rst | 248 +++++++++++++++++++++++++++++++++++
 fs/pipe.c                            |   2 +
 2 files changed, 250 insertions(+)

diff --git a/Documentation/filesystems/splice.rst b/Documentation/filesystems/splice.rst
index edd874808472..b25172dc56ba 100644
--- a/Documentation/filesystems/splice.rst
+++ b/Documentation/filesystems/splice.rst
@@ -20,3 +20,251 @@ exported for use by modules.
    :internal:
 
 .. kernel-doc:: fs/pipe.c
+
+Pipe locking
+============
+
+pipe->lock protects the ring of a pipe, its head and tail, pipe->max_usage and
+the reader and writer counts. It is a spinlock so nothing sleeps with the pipe
+lock held. Page faults, the I/O of splice() and vmsplice(), waiting in
+pipe_buf_confirm() and memory allocations that may reclaim happen without it.
+The ->release() of a buffer is called with the pipe lock held and must not
+sleep. pipe_buf_release() checks that. A watch queue adds to its pipe with the
+pipe lock held as well. The pipe lock doesn't disable interrupts so
+notifications can't be posted from interrupt context. tee() and splice() between
+two pipes take the locks of both, the one of the pipe at the lower address
+first.
+
+splice() and sendfile() read from files and sockets into the private pipe of the
+task. No other task sees that pipe so it is never locked or claimed and it isn't
+charged to the user.
+
+The marks that tasks leave on a pipe below are bits in pipe->flags, like
+SOCK_NOSPACE in the flags of a socket. poll() and pipe_claimed() set them
+without the pipe lock so pipe->flags is only changed with atomic bitops.
+pipe->wake_pending is only used with the pipe locked.
+
+Reservations
+------------
+
+A task that fills a pipe without the pipe lock first reserves the free slots
+that it may fill with pipe_reserve(). They are taken off pipe->max_usage, which
+is all that writers, poll() and pipe_writable() look at. So to all other tasks
+they are in use and whatever the fill comes back with fits. pipe->reserved and
+pipe->max_usage change together and only with the pipe locked, and the size of
+the pipe is their sum. The owner gives the slots back with pipe_unreserve() and
+calls pipe_end_reserve() under the same lock hold no matter what happened in the
+meantime.
+
+A splice() from a file or a socket into a pipe reserves what the read can fill,
+reads into the private pipe and moves the buffers over. If the pipe is empty and
+both rings have the same size it exchanges the rings instead, with the pipe
+locked like F_SETPIPE_SZ. vmsplice() links the pages with the pipe locked if all
+of them are there. If one isn't it reserves a slot for each page first. A
+write() takes the pages that it fills with the pipe locked from the pool of the
+pipe, which it tops up before it locks the pipe. What the pool is missing it
+allocates with the pipe locked, without direct reclaim. It copies into the pages
+with page faults disabled and adds them once all of it is copied. If its memory
+needs a page fault or such an allocation fails it reserves the slots that the
+rest needs instead and copies into its own pages. Each of them shows up in the
+pipe in one go.
+
+A reservation leaves a slot for each task that sleeps for space, up to half of
+what is free, like XFS does for a new caller at a log grant head (see
+xlog_grant_head_check()). A write() leaves none so that a write that fits still
+goes in whole.
+
+F_SETPIPE_SZ doesn't shrink a pipe below what is in it and reserved. If claims
+and reservations are all that is in the way it waits for them, or fails with
+-EBUSY with O_NONBLOCK. It allocates the new ring with the pipe lock dropped and
+then looks at the pipe again.
+
+Who is told about space
+-----------------------
+
+With a reservation space can appear without a reader taking something out of a
+full pipe. That happens when the reservation ends, or when a reader takes
+something out of a pipe that is only full because the rest is reserved. Like for
+a socket with SOCK_NOSPACE only the tasks that wait for space and the tasks that
+were told that there is none are told about it then.
+
+Tasks that sleep for space are counted in pipe->space_waiters. A task that finds
+no space and doesn't sleep (-EAGAIN, a short count because the space ran out,
+poll()) calls pipe_set_nospace(). pipe_clear_nospace() looks at both with the
+pipe locked and clears the marks. poll() doesn't lock the pipe. It sets the
+marks and looks at the space again, and pipe_clear_nospace() looks at the marks
+after the space was made, with a full barrier in between on both sides, like in
+tcp_poll().
+
+Claims
+------
+
+A consumer that drops the pipe lock to write buffers out, to copy them to memory
+that faults or to wait in pipe_buf_confirm() first claims them with
+pipe_claim(). The claim covers the first pipe->claimed buffers from the tail.
+They stay in the ring and writers can still add to the pipe. Only the owner
+removes them once it has the pipe lock again, and then it calls pipe_unclaim().
+
+Writers can fill the pipe again while a consumer has dropped the pipe lock. So a
+read(), a vmsplice() to user memory and a splice() out of a pipe only take the
+buffers that were in the pipe when they started to take, like they would with
+the pipe locked for all of it. The call remembers the head at that point and
+ends there, see pipe_end(). Head and tail only count up, even when the ring is
+resized, so that is still the same place later. A writer can still add to the
+last of those buffers if it has space, and the call takes that as well.
+
+With the pipe lock held consumers only confirm buffers with
+pipe_buf_try_confirm(), which doesn't wait. A buffer that it doesn't confirm is
+claimed and confirmed with the pipe lock dropped. read() and vmsplice() to user
+memory then confirm each buffer of the batch as they copy it. splice() claims
+such a buffer on its own or as the first of a batch.
+
+A splice() into /dev/fuse takes a reply as a whole or not at all.
+pipe_claim_bytes() claims the buffers that hold it and gives the claim back if
+the pipe holds less. The reply is written without the pipe lock and
+pipe_consume_claimed() takes it out of the pipe afterwards, also if writing it
+failed.
+
+All other tasks that want data treat a claimed tail like an empty pipe that has
+writers. Blocking readers wait, non-blocking ones get -EAGAIN and poll() reports
+neither EPOLLIN nor EPOLLHUP. tee() and splice() between two pipes wait for a
+claim once they hold the locks of both pipes.
+
+A task that is turned away leaves a mark in pipe_claimed(), and pipe_unclaim()
+only wakes up pipe->rd_wait and sends SIGIO if it finds it. pipe_claimed()
+stores the mark and looks at the claim again, pipe_unclaim() stores the end of
+the claim and looks at the mark, with a full barrier in between on both sides. A
+task that goes to sleep is on pipe->rd_wait before it looks.
+
+A task that is woken up with the pipe locked blocks on the pipe lock
+immediately. So pipe_unclaim(), pipe_unreserve() and pipe_end_reserve() record
+their wakeups in pipe->wake_pending and we perform them once the pipe is
+unlocked. The readers aren't woken up if the tail is claimed again at that
+point. Their wait isn't over and the mark is set again for the next
+pipe_unclaim().
+
+Handoff
+-------
+
+A consumer whose write fails and that tries again immediately would claim the
+tail anew each time before a waiter that it woke gets to look. So a task that
+sleeps because of a claim waits in FIFO order. It puts a wait entry on
+pipe->rd_wait that stays there until it has the tail or gives up. When a claim
+ends and the tail isn't claimed again by the time the pipe is unlocked the first
+waiter is woken up for what is left. Its wait entry is marked with WQ_FLAG_WOKEN
+and only that task is woken up, with wake_up_process(). The tail is free and the
+waiter needs to come and take it. A task that is running may take it first. If
+the tail always went from one sleeping task to the next all tasks that come
+while it is on its way would be turned away and put to sleep as well, see commit
+5ef64cc8987a ("mm: allow a controlled amount of unfairness in the page lock").
+
+A waiter that finds the tail claimed again stays where it is. When that claim
+ends its wait entry still has the mark. So it has lost the tail once and now the
+tail is handed off to it. The entry is marked with WQ_FLAG_DONE as well and
+taken off the queue, like the page lock does it in wake_page_function(), and
+pipe->claimed is PIPE_CLAIM_HANDOFF, which is a claim for all other tasks, until
+that task has picked it up under the pipe lock. A waiter that got the tail
+either way tells the next one when it unlocks the pipe, like the end of a claim
+does. If no task waits or nothing is left all tasks that were turned away are
+woken up.
+
+So the tasks that sleep behind a claim are woken up in the order in which they
+came and a waiter that was woken up only loses the tail to one more claim. That
+only holds while there is data left. When a claim leaves the pipe empty nothing
+is handed off and the waiters race for what is written next, like readers of an
+empty pipe always have. A task that stops waiting because of a signal takes its
+entry off the wait queue. If it was woken up for the tail or got it handed off
+in the meantime the next waiter is woken up, immediately if the tail is free and
+otherwise when the claim on it ends.
+
+Only tasks that sleep are queued. A reader that doesn't block gets -EAGAIN while
+the tail is claimed. So a read with O_NONBLOCK or RWF_NOWAIT can lose every time
+to a consumer that fails and tries again immediately, where it slept on the pipe
+lock and got it in order before. Callers that don't block get no place in a
+queue in the kernel's locks and message queues either (mqueue, msg, tty, the
+trylock of an rwsem or a spinlock). io_uring has its own fallback. Unless the
+file is O_NONBLOCK or the read is RWF_NOWAIT it retries a read from poll up to
+APOLL_MAX_RETRY times and then hands it to a worker where it blocks and is
+queued.
+
+Page faults
+-----------
+
+read() and write() copy with the pipe locked and page faults disabled. If a page
+of user memory isn't mapped that copy comes up short. The call then goes on
+without the pipe lock, a read() with a claim and a write() with a reservation,
+and the page fault is taken there.
+
+So a page faults once for nothing the first time it is touched. For memory that
+is used again that happens once per page.
+
+A caller that brings new memory with every call would have that with every call.
+So each side of a pipe counts the consecutive calls whose copy with the pipe
+locked came up short, see struct pipe_miss. After two of them the next call
+immediately copies without the pipe lock. Nothing tells us when the memory is
+there again so the call after that tries with the pipe locked. Every time that
+comes up short again twice as many calls don't try, up to 64. A copy that goes
+through ends all of it. A read() counts once. A write() counts every time it
+takes the pipe lock to copy so a write() that waits for space can count more
+than once. Kernel memory needs no page fault so a copy to or from it doesn't
+count and isn't skipped.
+
+A call can fault for nothing more than once. A copy that gets through what is
+mapped and then comes to a page that isn't mapped comes up short twice as the
+copy is tried once more for the rest. A write() that waited for space copies
+with the pipe locked again. And a big write() that faults late copies the pages
+again that it had added under that lock hold so that a write that fits still
+goes in whole.
+
+What one lock hold does
+-----------------------
+
+The pipe lock is held with preemption disabled. So what is done under one lock
+hold is bounded, however big the pipe is:
+
+- It copies up to PIPE_HOLD_BYTES. That is 64 KiB on every page size, which is
+  what a pipe of the default size holds with 4 KiB pages. A read() or a
+  vmsplice() to user memory that has copied that much claims what is behind it
+  and copies it without the pipe lock, like after a page fault. A write() that
+  has space for more reserves it and copies without the pipe lock, like after a
+  page fault.
+- A reservation takes up to PIPE_HOLD_BUFS slots, which is what the biggest pipe
+  of an unprivileged user has. So a write() that fits goes in whole if it has no
+  more pages than that. A bigger one is added to a bigger pipe in pieces of that
+  size.
+- tee() and splice() between two pipes return after PIPE_HOLD_BUFS pages and a
+  splice() to a file writes that many buffers at once.
+- A splice() out of a pipe releases PIPE_HOLD_RELEASE buffers per lock hold. One
+  that feeds the buffers one by one looks at the pipe again after that like
+  after a wait. One that wrote a batch to a file or a reply into /dev/fuse keeps
+  the rest of it claimed in the meantime.
+- A splice() into /dev/fuse claims a reply PIPE_HOLD_BUFS buffers at a time.
+
+FIONREAD and F_SETPIPE_SZ walk or copy the whole ring under one lock hold.
+
+Dropping the pipe lock in the middle
+------------------------------------
+
+We don't drop the pipe lock while a wakeup is due. A task that drops it in the
+middle of a read or a write, to sleep, for a page fault, for I/O or to allocate,
+first does the wakeups that are due:
+
+- for the other side, for what it did since it took the lock. A consumer that
+  made space wakes up the writers and a writer that added to a pipe that was
+  empty when it took the lock wakes up the readers.
+- for the next waiter of its own side if it was woken up exclusively and leaves
+  behind what that wakeup was for. That is space, or data that no one has
+  claimed.
+
+Signals
+-------
+
+A read() that waits on an empty pipe fails with -ERESTARTSYS on a signal. If the
+pipe has data the read looks again under the pipe lock. If the tail is claimed
+it returns -ERESTARTNOINTR so the call is restarted after the handler. tee() and
+splice() between two pipes, F_SETPIPE_SZ and splice() into /dev/fuse are
+restarted the same way when a signal ends their wait for a claim or a
+reservation. aio and io_uring can't restart a call and complete it with -EINTR.
+
+splice() and vmsplice() out of a pipe look for a signal before they look at the
+data and return -ERESTARTSYS.
diff --git a/fs/pipe.c b/fs/pipe.c
index 7f722732d3e2..c6d21cb009bc 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -347,6 +347,8 @@ static const struct pipe_buf_operations anon_pipe_buf_ops = {
 	.get		= generic_pipe_buf_get,
 };
 
+/* Claims, reservations and handoff: Documentation/filesystems/splice.rst */
+
 /* Done while waiting without holding the pipe lock - thus the READ_ONCE() */
 static inline bool pipe_readable(const struct pipe_inode_info *pipe)
 {

-- 
2.53.0


