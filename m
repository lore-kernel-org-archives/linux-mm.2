Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8BE0606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr3hp3Dm
Received: by kanga.kvack.org (Postfix)
	id BF5BE6B05B4; Wed,  9 Dec 2026 14:44:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B803F6B05B5; Wed,  9 Dec 2026 14:44:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6EDB6B05B6; Wed,  9 Dec 2026 14:44:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7C43C6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:44:56 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0F4F11C3D5F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:44:56 +0000 (UTC)
X-FDA: 85525472592.08.32D5B5B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 62EDE4000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:44:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gr3hp3Dm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845494;
	b=EZx3zrwnOu+tcAPf/YqEV1Olv+SNUiZfchCyb4YIV31AWWcINRKlUdqnMkNRF+byYeQaQU
	31MW/jU+6A/klC/7MdF7tZ/Q2Ihxz6q4Nt51nwtHEgGSkuutmbH7Bz42Rwhk7XoyNFeaiN
	FUV/Cs7nWkRPQSLOGGyi8FwpND0RUnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845494;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VCQW9jQadInh6hGuZqVZcGDk8b8FOP0sQ1QN42CzfA8=;
	b=NpKXjJW7qcF0vRVElfwQqpyYTpsbDHvc9zB+6Jj1/lXBkP7JEyApGZhVZm4QUBE6b0nTD1
	4u5pbJr6y6rFhB7jlAodnfDRR215Dt5ZzOOHSQHW91qjzu260o2SjBBwtooZ4lFQEIwXKA
	CCF32Rdy7IiI7yaYRjAdsTjMVig9V0E=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gr3hp3Dm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7185560CBA;
	Wed,  9 Dec 2026 19:44:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A8E1F0092B;
	Wed,  9 Dec 2026 19:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845493;
	bh=VCQW9jQadInh6hGuZqVZcGDk8b8FOP0sQ1QN42CzfA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gr3hp3DmdWMukYB0ZKe/YSmbMrelgRPLLbbp+TvEzoEjuUraWxG+AYZj9B3ttQy/R
	 LIjtcc/XSjbhNOFq8r5DmWuEgsh8zf9S6mQU2jSnlKwQk3qvAbAdTa/UIxg5JVN6hZ
	 eJ+h/s+mz/AmUPDkFqj371oZkwUYAJa/j3CI/dzMu+WTrhA33tYLPx4Q5wRJ/21PsQ
	 hoTyqKQIt1G4tp/RMQZh0a2wNXQ/LtaecfcYqrMB0r0oaG8QCsSRl3c24p0jMFd6P6
	 xRuQQYz9qRdMgGcKnOYLkCVsdxzPhQuKjckMc2tuR326USFF3uwMTmKaqXTi9peb7N
	 T8nfYJO1CWvQA==
Message-ID: <sashiko-outbox-259533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] printk: Convert /dev/kmsg read to read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>, "Petr Mladek" <pmladek@suse.com>, "John
 Ogness" <john.ogness@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
References: <20261209-nowait-printk-v2-1-8b1c2ed4c4c5@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:44:47 +0000
X-Stat-Signature: zid3ee8z4x1p9mqo8no8dz13f54pfqji
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 62EDE4000A
X-HE-Tag: 1796845494-926849
X-HE-Meta: U2FsdGVkX1+sG/dUDdplUXESN3gb59QBwMbSEd1CqAeGpZI31lJYfu5jjcf/Njw0YBGMTks0Or8oVZpjFgk09qq9uJEGTVdYPybjGO4Z2FhKSTzTB19piOF2lj3buxbCCj2YBFmnW1vf5o1/v21wEiDo9x3CK7jL4VVIAj7OF9gGzkCcAIhh30xCBfKSderWJcosmdCCE8ig8D5fTezP1WE03Zi/v0pjfdIgpzthwhp/PeB21foL8b8SvAaZiR1tMcGAtzPZ7tvj0bEdzKM8IZDZqGPMGmwywjR4J/8lYZsREXphjbStT0olZnRvMCbkznhMA9ebI8TqOnzfrCX4H+3NY2CbNZMKcAbiWkaF2xBo+Npn8uY/PIcfaqtu+/FPo0jzNOGeMbmu1FMRrnjEGpSdKu67Mwsk9Mxs908de/J6+8ytR+T1CqKqGeTOMOyewBZim3IhKBNNfb2cmp9uBtW9YHIpANflkY7DouOFkrd0y430oYJec21T+ZYc2rca1EgJCAQoZmzYF0upNB8FO+IgPX8wwnKwnaQ/dalGOjyADMIMUTvKHwgu9WyUfcaLens4uASPzZcgtSZeSx0ONoxnYfYYmT6h2eycEWEhRHmNbdqZKilhuSDKltOdKSYzceUHmDFINjxx/jcZUnZg7wLS0noK941202W+FEKBm1oaInomGIcoaNYY+AfdGb0gK7U7fUao6jhDDO6RkqH/VuDNZdzv+1A+ZxBQgk53+jT5DtLpfycq7N+/QIzierkoSjz7XbfiEMylq8uGM0cmNlon7AtshTYlbKiLLy2CKqwFYUbQXv0uv7gj5YzNaTqj2Q+VYYdFjm3PHlAcibF5dh3xGNPt+mzFvJDAr3mIRRSbqloU7G+jjs26x1TLZ3/Gju3nAg738kr/ssQywg6aCUf7vzEHaGR1mqqVp/lR48Byn2K6WWDR+pTEHGAs9kta/Dnfa769+/qKPMneCc7
 lE7nvHfp
 FNehWun1QySh/pr3b7cGSbXFPlCQw//ACWYGcvHTo+wN++83ooroasUE7mc4iIT5HVYwXG6wk7iLXZZNTazhTNoz1c7drj6KEdDSoNSB+hd+LbJvlZjb5+BIlViwXPNGtNZnutcxv9Oq+mJoc2h7IOzFc92RWLEwYy4wqfQcsemiiUJ6TI7E9IxS/vSTIYaXKBVzf8wTJ46vZzky8bb4NwOLF8OvTH0+94qVZAq9C5KFbGhJ4xVss08s8J7tuSv6CsDwxZlE6LI0t1LJ1eI4g0h1hOxeJwbwWh1atObIcnzxF3pzDsJrFbo0JPxb0cZzHJtoW0dcYK3UuLIyAhUPOuKrvMHREpMa/j5fSuCEWRj4nBx8EB/ReqpVGQUo14m1Hj5SpzyNgtTVt7BaYXrqz+A+ct2Oz1OtKj2Y8uznpt7kbiuYDdPT9MdFnwPlvEciDhNuuwiY98kFKjXSKsfQMcR6bFNCY3jyGtC+wWdnjjEz4r1SP5/PzlpPr1hgAWYkKs1rTC/zkm/G9C/mMlHrQTQ76XMReZn+vV8bs6MLDKLyxBVlZCpfL7sDqfA+1BlbfScsXgRH5dgTXhJlr4N17XZZaxFhylQCD2a9FawkRDQp18OzcDMfiySPibS+rTDAT8RZP8Hjn9CgMEADMJOQkhricmK0QrcLuiL8rUGJIgAohyWJ0aapRD9Z7aEtMFdEdfIFcXaM8hN3ZGO8dTcWiiAo6KYFif+wVY7y3NEeN00B0EOP9AY2q2fxenlyOyrDPUceAvJ04KhdenLBdkGJNNaMXoDy8SVaRAY+o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] printk: global log_wait wakeup storm in devkmsg_unlock()
- [Medium] printk: devkmsg_unlock() uses exclusive wakeup on shared
  log_wait
- [Medium] printk: devkmsg_poll() ignores user->lock causing EAGAIN spin
  loops
- [Medium] printk: FMODE_NOWAIT lets devkmsg_write() flush legacy
  consoles inline
- [Medium] printk: devkmsg_unlock() uses wake_up_interruptible() on
  shared log_wait
--

commit c1be39c5368b7d8815b39bf65a8a8da379a095a3
Author: Jens Axboe <axboe@kernel.dk>

printk: Convert /dev/kmsg read to read_iter

This commit converts /dev/kmsg reads to ->read_iter, drops user->lock
while waiting for new records, uses mutex_trylock() with a contended
flag for IOCB_NOWAIT reads, and sets FMODE_NOWAIT on /dev/kmsg.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 5dbcf8a9909bb..8b0e373e8bf64 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> @@ -798,9 +799,17 @@ static ssize_t devkmsg_write(struct kiocb *iocb, str=
uct iov_iter *from)
>  	return ret;
>  }
> =20
> -static ssize_t devkmsg_read(struct file *file, char __user *buf,
> -			    size_t count, loff_t *ppos)
> +static void devkmsg_unlock(struct devkmsg_user *user)
>  {
> +	mutex_unlock(&user->lock);
> +	/* an IOCB_NOWAIT read failed on the lock, have it retry */
> +	if (atomic_xchg(&user->contended, 0))
> +		wake_up_interruptible(&log_wait);
> +}

[Severity: High]
Can calling wake_up_interruptible(&log_wait) synchronously from
devkmsg_unlock() allow a local user to trigger a global wakeup storm on
log_wait?

log_wait is shared by every /dev/kmsg, /proc/kmsg, and syslog consumer
system-wide, as well as IRQ-context pending_wake_fn().  When
dmesg_restrict is 0, /dev/kmsg is world-readable (0644), so two
unprivileged threads sharing one fd can loop on read() and
preadv2(..., RWF_NOWAIT) while holding many epoll watches on /dev/kmsg.

Each contended unlock acquires log_wait.lock with IRQs disabled and
walks every waiter, causing thundering-herd wakeups of logging daemons
and IRQ-off spinlock starvation that can block pending_wake_fn() and
risk softlockups or hardlockups.  Also, if the retry mutex_trylock() in
devkmsg_read() succeeds, user->contended stays set to 1 and triggers a
spurious global wakeup on unlock.

[Severity: Medium]
Could wake_up_interruptible(&log_wait) lose a wakeup for an
edge-triggered EPOLLEXCLUSIVE waiter on /dev/kmsg?

wake_up_interruptible() passes nr_exclusive =3D 1 and key =3D NULL to
__wake_up_common().  If an unrelated /dev/kmsg or /proc/kmsg fd has an
EPOLLEXCLUSIVE epoll waiter ahead of the contended fd on log_wait,
ep_poll_callback() returns 1 for pollflags =3D=3D 0, which sets poll_woken
and skips all remaining WQ_FLAG_POLL_EXCLUSIVE waiters.

Because devkmsg_unlock() already cleared user->contended to 0, the
contended fd's edge-triggered waiter is never woken even while unread
records remain.  Using wake_up_interruptible_all(&log_wait) passes
nr_exclusive =3D 0 and prevents an unrelated exclusive waiter from
consuming the wakeup.

[Severity: Medium]
Can an unrelated IORING_OP_POLL_ADD watcher with EPOLLEXCLUSIVE steal
this wakeup in the same way?

Both epoll and IORING_OP_POLL_ADD insert WQ_FLAG_POLL_EXCLUSIVE entries
at the head of log_wait in LIFO order via add_wait_queue().  When
devkmsg_unlock() wakes log_wait with key =3D NULL, io_poll_wake() skips
event filtering for mask =3D=3D 0 and returns 1:

CPU0 (fd2 lock holder)            CPU1 (fd2 NOWAIT reader)
devkmsg_read(fd2)
  mutex_lock(&user2->lock)
                                  devkmsg_read(fd2, IOCB_NOWAIT)
                                    atomic_xchg(&user2->contended, 1)
                                    return -EAGAIN
                                  /* waits via EPOLLEXCLUSIVE on log_wait,
                                     behind unrelated fd1 exclusive poll */
devkmsg_unlock(user2)
  atomic_xchg(&user2->contended, 0)
  wake_up_interruptible(&log_wait)
    io_poll_wake(fd1) -> returns 1
    poll_woken =3D true
    /* skips fd2's waiter */      <-- lost wakeup

fd1 wakes spuriously with no new records and stays ahead of fd2 on
log_wait, while fd2's watcher hangs indefinitely with unread records
still in the ring buffer.

[ ... ]

> +again:
> +	if (iocb->ki_flags & IOCB_NOWAIT) {
> +		if (!mutex_trylock(&user->lock)) {
> +			/*
> +			 * Tell the lock holder to wake log_wait when it's
> +			 * done, as poll doesn't know about the lock. Recheck,
> +			 * the holder may have unlocked before seeing this.
> +			 */
> +			atomic_xchg(&user->contended, 1);
> +			if (!mutex_trylock(&user->lock))
> +				return -EAGAIN;
> +		}
> +	} else {

[Severity: Medium]
Will devkmsg_poll() ignoring user->lock cause retry storms and busy
loops while user->lock is held?

When another reader holds user->lock (for example, stalled on a page
fault in copy_to_iter()) and unread records remain in prb,
devkmsg_read() with IOCB_NOWAIT returns -EAGAIN while devkmsg_poll()
still immediately returns EPOLLIN | EPOLLRDNORM.

For single-shot io_uring reads, __io_arm_poll_handler() sees EPOLLIN,
immediately unlinks from log_wait, and returns IO_APOLL_READY, spinning
through 127 task_work retries (254 log_wait.lock acquisitions per SQE)
before exhausting APOLL_MAX_RETRY and punting to io-wq.  Level-triggered
poll()/epoll_wait() callers using preadv2(..., RWF_NOWAIT) spin at 100%
CPU until user->lock is released.  Checking mutex_is_locked(&user->lock)
in devkmsg_poll() (while setting user->contended) would let waiters
sleep until devkmsg_unlock().

[ ... ]

> diff --git a/mm/char-mem.c b/mm/char-mem.c
> index 53ce0034a4c13..f761470939e5e 100644
> --- a/mm/char-mem.c
> +++ b/mm/char-mem.c
> @@ -701,7 +701,7 @@ static const struct memdev {
>  	[8] =3D { "random", &random_fops, FMODE_NOWAIT, 0666 },
>  	[9] =3D { "urandom", &urandom_fops, FMODE_NOWAIT, 0666 },
>  #ifdef CONFIG_PRINTK
> -	[11] =3D { "kmsg", &kmsg_fops, 0, 0644 },
> +	[11] =3D { "kmsg", &kmsg_fops, FMODE_NOWAIT, 0644 },
>  #endif
>  };

[Severity: Medium]
Does setting FMODE_NOWAIT unconditionally here allow IOCB_NOWAIT writes
to flush legacy consoles inline?

Setting FMODE_NOWAIT in devlist[] applies to O_WRONLY and O_RDWR opens
too, so pwritev2(..., RWF_NOWAIT) and io_uring io_write() will invoke
devkmsg_write() inline with IOCB_NOWAIT.  devkmsg_write() ignores
IOCB_NOWAIT and calls devkmsg_emit() -> vprintk_emit().

On non-PREEMPT_RT kernels with a legacy (!CON_NBCON) console such as
vt/tty0, vprintk_emit() busy-waits in console_trylock_spinning() and
synchronously flushes all pending printk records to console hardware in
console_unlock() under preempt_disable() (and mdelay()s if
kernel.printk_delay is set).  This can stall an io_uring submitter or
SQPOLL thread for tens to hundreds of milliseconds.  Deferring legacy
console output for IOCB_NOWAIT writes (rather than returning
-EOPNOTSUPP, which io_write() would turn into an EPOLLOUT poll that
devkmsg_poll() never signals) or only setting FMODE_NOWAIT on read-only
opens would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-pri=
ntk-v2-1-8b1c2ed4c4c5@kernel.dk?part=3D1

