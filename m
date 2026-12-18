Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24C57606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGNyDFjo
Received: by kanga.kvack.org (Postfix)
	id E10B46B06C0; Fri, 18 Dec 2026 15:04:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE9136B06C4; Fri, 18 Dec 2026 15:04:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D25356B06C6; Fri, 18 Dec 2026 15:04:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9FB286B06C0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:04:39 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0DFBC40929
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:04:39 +0000 (UTC)
X-FDA: 85558181478.08.8F436C2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1D7ECC000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:04:36 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XGNyDFjo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624277;
	b=lvQwGFIa6QZTYlvyjYAyTJFuXLYVjn/pTjaGbanmDxSkyn8JRzFkoGoPwT/OalP42qbk1U
	O/q75l9D9RkDmIgK1ZE2qllienuM4jAB9m/luhKQv/6eqsVShXXroUMlYAJqmrUr84GoVJ
	NEiVNvHmzzvzjQoi7wOy6B0ICpNwVdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624277;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9hjL25QXY7jCUWPWeNmEDcG10Hf+0zNObWhx64LmYy0=;
	b=35CtI0bk62WarXmm6O7SFI+n2RhIKTqvDrlyYaYTAABSOfe8EPNBlDkhxHnb8pK8wj9Z/b
	bnDbCUubeqfAzLJW/I78xFgOtMGfBw1FtKY8giNS79fmLO+HWrG77KVcDg5TkgoKrAM6ds
	3tHOoQgJhP8v9J5acM3um52A6RSwKqs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XGNyDFjo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88E2461212;
	Fri, 18 Dec 2026 20:04:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7726F1F000DA;
	Fri, 18 Dec 2026 20:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624276;
	bh=9hjL25QXY7jCUWPWeNmEDcG10Hf+0zNObWhx64LmYy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XGNyDFjoi5LVEs4h3baUenuXnj9FOTHfnjhFTlRO9pl0O7tPqUJKiOJGy2Axz0jG1
	 W6WOu6S9XsFdXUGvrQiBGfG6rAqagq13hunNg9TW3eNkVw9jmCF8G21WfaxrorV2WB
	 DcdKBvXRtj1O3AXnZEkA1RqXUYM0I0oLOirr+0AlhQchSnY6iW/QHa8Xnhw5OIPUg7
	 2ii6OlvJ/YsU2rZ9Y5/TmoEW2387frV9qC/KRoQDuO6SkjGBBgQejvzs5p6fLYLzQz
	 UmUYLI8//sTGON3ntzFxpEwPKAOPa/OZNrCe/KlaWYkdMFqtJ8L6hgmKmqY9FngDnP
	 ru7nPiG2q850w==
Message-ID: <sashiko-outbox-278609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 67/83] pipe: turn the pipe lock into a spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:04:35 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: i8ocn8466pgxycmiqjgwehdpeo5o4ut7
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1D7ECC000F
X-HE-Tag: 1797624276-634902
X-HE-Meta: U2FsdGVkX18UDWTT5KYfOG8SC3tdbvarvMFPt28HdAtJdg6nGyraBexwR3tlEaukOK/oxapCxh9zxFy9Sw4IBQhPLf1QwGvlfAp3KUnpg8qdZ4RUVreRgcp9WlWUTlLlde0eIREytBn4NkpCC/esEUZLahi20EIH8vL+hniSnfsQe7yfbPoGVoMa935SizTkbZs2TkP4iXiGir9puxc98ASbSfypNmYAL4q9K/fR8Fm33KLB33xJ+EhwnDfMMkn4HXzvBB+Fdk/b1atx0QNK2lRePdL1UsppdH+1vLROT0Z32yObmpse45tl3ZeUd4d9aEUCzlmFH9v+XhDQ2veLNpFrf3MCYaXm4ZdezkYK6qLFNPezthj5YNDTFcqrk4ENxlGxmlSJC8YFxXWVvckWUTflgJGwMSpKsQWAsLxFLv9/7jNonNQvkZfddAoaXaRDavoKVtsm2g5vSL7l4SUMPDhqzgBsfvJ7D55j8VmuA1aFBnkOitcpvfqD/ZXT6eeB+quT4D3X9ewWVFE1MHUBnzEdKxeykQRA7P5iCA/c00ARPyQHk0o5fFk08+GarMSTmg2Fw3cWZxKDQZyItb4vbOOUndNRS9aHrh7JVjunxlZtRGJoOWt10L+orX6Gh28k7CiBtLwFzIYls7r9Dt2DcCP3t3xXDkrvwcwqz6Z/qEysqp4bKxp9jpL3pI3VkN3YycMapvsmXB/5YgQm8Ak7ZKjHjd+2ljiK4849g3k5Vh5t9WidqibhmrzF8wy4zh9fZmZ/Wc684l5e8O19t1BZXkLS3q5MTUqmgFaE9JdVmgexdXmiBDQvTBAFR7ixw4ayJYB7Jy9JXanvgKieg49filLJEcRpzF2gfyByAPVENyK6rJKTX6BZALABhr3bNSZK2Z9ZS5foHmszQf4GsI82WuaF4eNBWywgEzWDQeO6D8gVBGtI2hBNva8pLOLtEwSsljrWzOogSxl2D355xbB
 O2XEyIZe
 tujxCnj5Fk3lFyCcw2T3ZS9ogoPbOCwTLcdqo/CPoYZmhtRTyQ+WeQwIqajBq61Pwvf7SaWyRIixQcXrSoMw7fvHjiMita/MLJZh6t9JbWpwFkbfNODvgVDT1FquNPsKH4GYI6YV7DrqvnDaQtojV7SWCkJ+MykGwm/NrWfIYumZToJyzVcglYRHYHZlE1Hb5uUhavncK2nXFU8x4lCBzat5uzUQgonFBCM8JkA+lxp1IfjM4lPRy/zps0vqRKHylncoIvcBAqelCqOFMAcbODdiQHXJd6pH/MI4Ns8dYMUjZLBzKX+B/eKcxdz45KCiK4H1gf9WlyCotmHktbe0pXdT+clruo/klIXGp1JGDT5ch3IWtultD92EepBXcTuxyESjGxaOyU6zlpYS36FUMw6FMHV1rQWtuUSfFJJVEWKrJr29fDFjc2R7HVsXWCLb7zNb6TO2RGdE2+JbqNNVleMbBDlXR9hhV2NzNvYqJ79/PnrymFL+3lbTirS2PWa6DTqlWdObUCYY4vCdJHWs0XeGwd7I+BiMcOI1Fr6lROWKpNCfVy1h5LxdAU05gd57tR0u8eZ6yXYtGpyTeF6+F3yyZ0Jd3QSVpXHyEvM9ty7O709X2MAKCvFHHyPkmCT2tLFh0m4ABufMGqnJsEXKEN2M5sFDYuXh8pJESU5nndw9QEGZrYRBO0QrwSNZXIzUwc+r2vKFiXqthSVvpNKJcaP7ul3oKJU5PhRtpapw6723Xh9IA+y50gqdJh3dT6a+lNH7SQUXyUyraOy0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] pipe: non_block_start() in __pipe_buf_release_nosleep()
  breaks PREEMPT_RT
- [Medium] pipe: unbounded O(ring_size) walk under pipe->lock in
  pipe_ioctl(FIONREAD)
- [Medium] pipe: unbounded small-buffer release under pipe->lock in read
  and vmsplice
- [Medium] splice: byte-only bound walks up to ring_size buffers under
  two pipe locks
- [Medium] virtio_console: pipe_to_sg() copies up to 2 MiB under
  pipe->lock spinlock
- [Medium] pipe: rollback paths free up to 257 pages under pipe->lock
  spinlock
- [Medium] splice: splice_pipe_to_pipe() and link_pipe() walk unbounded
  small buffers
--

commit 65c825ca060d87f7d3f6a63cd25b9293f870f546
Author: Christian Brauner <brauner@kernel.org>

pipe: turn the pipe lock into a spinlock

This commit replaces pipe->mutex with spinlock_t pipe->lock across
__pipe_lock(), __pipe_unlock(), __alloc_pipe_info(), and watch_queue
filter updates.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index f481670e2edcf..d569ee2508135 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -95,7 +95,7 @@ static int pipe_lock_cmp_fn(const struct lockdep_map *a,
>  /* pipe_lock() for a pipe that has files. */
>  static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
>  {
> -	mutex_lock(&pipe->mutex);
> +	spin_lock(&pipe->lock);
>  }
> =20
>  void pipe_lock(struct pipe_inode_info *pipe)

[Severity: Medium]
Does non_block_start() in __pipe_buf_release_nosleep() trigger
sleeping-in-atomic warnings on CONFIG_PREEMPT_RT?

With CONFIG_DEBUG_ATOMIC_SLEEP enabled, __pipe_buf_release_nosleep()
increments current->non_block_count around ops->release().  Callbacks such
as anon_pipe_buf_release() and generic_pipe_buf_release() call put_page(),
which on the last reference takes zone->lock in free_pcppages_bulk() or
free_one_page().  On PREEMPT_RT, acquiring a spinlock_t calls
__rt_spin_lock() -> rtlock_might_resched() -> __might_resched(), which
logs a sleeping-in-atomic warning and taints the kernel whenever
current->non_block_count is non-zero.

[Severity: Medium]
Can pipe_ioctl(FIONREAD) hold pipe->lock for an unbounded ring walk?

FIONREAD loops over all occupied slots in pipe->bufs under one
__pipe_lock(pipe) hold with no PIPE_HOLD_BUFS limit.  On a pipe enlarged
with F_SETPIPE_SZ (up to 65,536 slots), a single FIONREAD call scans the
entire ring with preemption disabled, causing scheduling latency spikes
and spinlock contention for concurrent readers and writers.

[Severity: Medium]
Can anon_pipe_read() and vmsplice_feed_user() copy and release far more
than PIPE_HOLD_RELEASE buffers in one pipe->lock hold?

Both locked fast paths check only the byte count against PIPE_HOLD_BYTES
(64 KiB) and do not bound the number of buffers processed.  If a pipe is
filled with 1-byte non-mergeable buffers via vmsplice(), a single read()
or vmsplice() can copy and call pipe_buf_release() on up to
min(65536, ring_size) buffers before dropping pipe->lock (256 even on a
default 1 MiB pipe), causing long preemption-disabled latency spikes and
contention.

[Severity: Medium]
Can splice_pipe_to_pipe() and link_pipe() walk up to ring_size small
buffers while holding both pipe spinlocks?

Both functions cap len at PIPE_HOLD_BUFS * PAGE_SIZE rather than counting
processed buffers.  When ipipe holds 1-byte buffers from vmsplice(), len
decrements by 1 per iteration, so the loop can walk up to 65,536 slots
with both ipipe->lock and opipe->lock held and preemption disabled,
causing prolonged double-spinlock contention and latency spikes.

[Severity: Medium]
Does port_fops_splice_write() in drivers/char/virtio_console.c copy up to
2 MiB under pipe->lock?

port_fops_splice_write() calls __splice_from_pipe(pipe, &sd, pipe_to_sg)
while holding pipe->lock, and splice_from_pipe_feed() feeds up to
PIPE_HOLD_RELEASE (32) buffers per lock hold.  For each buffer,
pipe_to_sg() runs kmap_local_page() and memcpy() for up to PAGE_SIZE
bytes, copying up to 128 KiB on 4 KiB page kernels and 2 MiB on 64 KiB
page kernels with preemption disabled, well above PIPE_HOLD_BYTES.

[Severity: Medium]
Can rollback paths in vmsplice_link_fast() and anon_pipe_write_commit()
free up to 257 pages while holding pipe->lock?

In fs/splice.c, vmsplice_link_fast() runs up to 16 IRQ-disabling
get_user_pages_fast_only() calls for up to PIPE_HOLD_BUFS (256) pages
under pipe->lock; if a trailing page faults, its fault path calls
pipe_buf_release() on up to 255 pages before unlocking.  In
anon_pipe_write_commit(), failing to merge calls put_page() on b->mpage
and up to 256 freshly allocated pages while still holding pipe->lock,
even though those batch pages are local and could be freed after
unlocking.  Both paths release 8x PIPE_HOLD_RELEASE pages with preemption
disabled on a default 1 MiB pipe.

[Severity: Medium]
Should splice_pipe_to_pipe() and link_pipe() bound the number of buffers
processed per pipe_double_lock() hold rather than only the byte count?

With pipe_double_lock() now holding two spinlocks simultaneously, clamping
only len to PIPE_HOLD_BUFS * PAGE_SIZE lets link_pipe() perform up to
65,536 atomic pipe_buf_get() increments (or 4,096 on 64 KiB page kernels
even with 4 KiB buffers) and splice_pipe_to_pipe() copy up to 65,536
pipe_buffer entries in a single non-preemptible critical section.  Adding
a buffer-count limit to both loops would bound the dual-spinlock hold
time regardless of buffer size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D67

