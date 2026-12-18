Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9564F606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPRYuP53
Received: by kanga.kvack.org (Postfix)
	id 40F716B05D5; Fri, 18 Dec 2026 14:55:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BFF86B060A; Fri, 18 Dec 2026 14:55:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AE866B0627; Fri, 18 Dec 2026 14:55:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E543E6B05D5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:55:45 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1FBC7A097E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:45 +0000 (UTC)
X-FDA: 85558159050.20.7AA56AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5D9AF12000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:43 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YPRYuP53;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623743;
	b=pgIWUqwQO/unvSvJhHzSwCLuq3r/3+dOUZ/pttKvrCnGLqMA8MNfQ0Ji7ZfDTZO3P7/1Ha
	/0T1tAtbvT7Btt5GVDN3PrCslS/acKvhFSB+heLZ2n73f6vFjWxnSwy9DCRenqi/JMwucc
	W0TcUPyno5h889fTbu59+sBI7ogmjGI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623743;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZFuFyxmhTB4Vc2T1KAiInCKHzL8VZvwrftg8HEFI68E=;
	b=UWDNXn4NNiWqs8Etv4uY9sDPhK5NLqZhXltHaH4inPTOuCjMP/oQyznuXTtMl4DjyvFMjT
	OyR6oJOw1KtQ1VnLDyDBN+XLK1GdA4YXtMDcZOb5Jk56EUmXt6ZtdRFS+nJaT0J2jqROS2
	F2NKaBMCd91XRMKOGKOqo1U4NEzXqlg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YPRYuP53;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5107414FA;
	Fri, 18 Dec 2026 19:55:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC831F000D9;
	Fri, 18 Dec 2026 19:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623742;
	bh=ZFuFyxmhTB4Vc2T1KAiInCKHzL8VZvwrftg8HEFI68E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YPRYuP53Ghi2e3pwzjwsBBH9AkbYHLYD52lflQjmhKSWQwW8LM5v98rOvTcDCi6Kw
	 SyZ688Vnx2K0xnmb+7uqU9gc0wnYV6IaYdGPU1vsvIvzYh5ayIzl6t7U6ACXMUrebC
	 TK93wDgK43DMa9ReuKGr5rQvXSY0BCaL1/Nz4a/eL/2kX1NzHSGYijRaiJMej0IOmK
	 OD6i6Pm2BzSfWnrphk87S8Qsk+n27ehimNQkbIrHaCUXSlWg3AstezPBu/Wjr1CxSw
	 FjMSYW2+eJl+XHbYUwdwCtNWY6PYQbgS0KD8vSY8EOzkgSMmbCdI68P3v/V3s7fH9b
	 U9+oHJwHBLquw==
Message-ID: <sashiko-outbox-278591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 36/83] pipe: let a consumer claim the buffers at the
 tail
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:55:41 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5D9AF12000E
X-Rspam-User:
X-Stat-Signature: 1m3bkjp18paq6kojy8dfyx69akum5zfe
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623743-801649
X-HE-Meta: U2FsdGVkX19Xup77/0vDczSMM8ScRFtbrEKy45gLE0ri/jJ4EaPt57jnQO5k6CaHm6Y5fWcbc/08OxgchaShGIg+a5y7Mg9mnK1+TDqajNSqYaDldkvtEwu6cSagtiqudKlpBrWoLkwrGAR8TnhOCxWvKnxWJXil826VaXuS6sdLYUwtDG4LEusipw0f9vhcJn//+Pna1nZjvBC+RIxy+G5Ezg2Vcl/bvQoVwAccFvDgghNPc1pMVYWHmA/5bj66nI85xccyDu6nC6/wvUUny7406jX53yH3a+7pntWeFKYbJLl2THW3D7vpyyEu9rl4x4ApyBd2ptCKICQX0nxrgBz1l0SgZUHReDGvwvFOsrvW1i9pAwWvNqZ7e44e4+Qrdxmdh387w7y6mOQU4FmCDqwNguED/Pv1MyrjfwoQhQSIDMaxYG+k/2ZShe3F56NfntHNnjxynlXYS9g0X16V2Nhc8lx0KCFQ8LO9BQZd+1QBEqYXJFIhkBZOy4vOgTIzdCPgudlEJBXRWFBwaaZ20nmTC4TMc9Tf40/cCbXXkvGxaflUqw4HQPvQqG5q24WgJE5/kH/QR9nNF+EGe6r8wV7FTcmKMF+N/3u9EyIsEfe8YmFwuFhFd1C+5fJagXX9vvX8SBLrfKtDrQ5Zej2+zAAw//9kfg5kVegK6V2kPO+g2RGq634nhooJJ08xQs9xC/X+ZRhzdsZ4kh2i8WPWEE3WboOW2T1xt22q2EBgzyK963HD3jeCcvhHRoXKAuobNjSV25OW5D/FHA6XF4o7axka36eoksqXtSKSJxi7Q2vbfrA9iZHgGWBG1JuiYmjKOgwgnqst56IvvHO2cpabuiHkXgZqHrsDkgeLCRobZQpG8qWc2UQ/6/SUXvz58E2NV8hmzNN0SFqNkQN6H4/VXligEeK3qZTOf8pjeRqIN7EYbh+IHTTMPEca/samUcRvCmxPQfMseI3ilUxP37A
 DMl+ntMn
 rYuVCOFbSUFxHuBmzO5iY9dba+eh4T/3+l5sJtfNBtYqwlUSIO1gQDP7L8cmVkLyK3Mz3X4oTR3nhJJHZ+gEFeYWyq5UO/9ugBgAGe5H/IylJM7++FC+awVtbKKbj5PxmZuikIRMkYKZKkG9jwRgWgoBZzspQ8UhYFHN8s7zx9dPmkr1nnhu5Xb9tocBEeTOohqMIbi/LLFlWUf7WJMC5lmBBMSM5aPDd34w6o1GinI1NBIBvxUkioVi+ONTBgyLKvnD5b3OwSNoH+e+9T1QMB02e5OnH9GXFPdsMlnNsfyCfTmc4q2Prhb4KRsOLT4Gbv9gwtAZtlQ4do57s+1QlsuxunjFv/nFTUO3N7hCcC8qfnoXUBGBfmA+Jgy0PUgF76pmln8QuQgi2NpqkH2g1qz17e1F8kWwOh2GfXf7lSJYVMD1MjbCU6dhWNl0FIKk1Lvya0m5SOM9XtLhvp78sNxXZyJFSUYQoH355byoa3FydNY4PxJbjdQ+ph6eCaKCanNVJBEHp7zloamZ4OX36nLmOEYc4AnpBFAfKAJlgJQKQbPfKUwZCGsuPbm17z3hHVS4Z2bucQnb7cPY9Zn6ik5NloQ5iOs4mn4PS3pEa6Z5RHGyMlNJ3gak8WgR7G6C9Ut09iQoHvJ79SYnreswV5SrL2HiyUPUoFS0V/X5m3vE084Wtj/cr8et3gK0L9fVKsxw3z02LpAKhhmzXucux98mMhkq805LUc/xN/QzYvF8j+yDRIKnFdA4rIF7ZWW2BifAJsOdt0i83N6pK/1MkHPZ/i3Wp8go0iv8gV9MHZhu6Xg2/9BdQUOxKt/P/G75IGv3TtCsCII02ruA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pipe: redundant wake_next_reader scan after
  pipe_wait_unclaimed() in anon_pipe_read()
- [Medium] pipe: multiplexing claim waiters on rd_wait causes O(N) scans
  and spurious wakeups
- [Low] pipe: premature PIPE_WAKE_SIGIO latching before woken claim
  waiter reads
- [Low] pipe: unconditional set_bit(PIPE_CLAIM_WAITERS) in
  __pipe_claimed() bounces hot cacheline
--

commit 67f6261f2a738cddaf66a488b90cb60a367de4c1
Author: Christian Brauner <brauner@kernel.org>

pipe: let a consumer claim the buffers at the tail

This commit adds pipe->claimed so a consumer can claim buffers at the tail
of a pipe, drop the pipe lock while writing them out, and queue or hand off
to waiting consumers when the claim ends.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 390af8dd2c1c3..b81f447999227 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -431,6 +460,271 @@ static bool pipe_read_made_space(struct pipe_inode_=
info *pipe)
>  	return pipe_clear_nospace(pipe) || pipe->space_waiters;
>  }
> =20
> +/* pipe_claimed() found a claim. Leave a mark for pipe_unclaim(). */
> +bool __pipe_claimed(struct pipe_inode_info *pipe)
> +{
> +	set_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
> +	/* Pairs with the smp_mb() in pipe_tail_freed(). */
> +	smp_mb__after_atomic();
> +	return READ_ONCE(pipe->claimed);
> +}

[Severity: Low]
Can the unconditional set_bit(PIPE_CLAIM_WAITERS, &pipe->flags) bounce a
hot cacheline during an active claim?

pipe->flags shares a cacheline with writer-hot fields such as
pipe->prealloc, so concurrent pipe_poll(), non-blocking readers, and
entering waiters repeatedly dirty that cacheline even when
PIPE_CLAIM_WAITERS is already set.

A blocking reader also calls pipe_claimed() three times in a row before
sleeping (anon_pipe_read() -> pipe_wait_unclaimed() -> pipe_claim_sleep()).
Checking test_bit() before set_bit() (with smp_mb() if already set) and
reading pipe->claimed directly under the pipe lock avoids the extra writes.

[ ... ]

> +/*
> + * The tail of @pipe, which is locked, is free. If a task was turned awa=
y we
> + * record the wakeup and perform it once the pipe is unlocked.
> + */
> +static __always_inline void pipe_tail_freed(struct pipe_inode_info *pipe)
> +{
> +	/*
> +	 * Pairs with the smp_mb__after_atomic() in __pipe_claimed() for the
> +	 * store in pipe_unclaim().
> +	 */
> +	smp_mb();
> +	if (likely(!test_bit(PIPE_CLAIM_WAITERS, &pipe->flags)))
> +		return;
> +	clear_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
> +	pipe->wake_pending |=3D PIPE_WAKE_READERS;
> +	if (pipe_readable(pipe))
> +		pipe->wake_pending |=3D PIPE_WAKE_SIGIO;
> +}

[Severity: Low]
Can latching PIPE_WAKE_SIGIO here deliver a spurious SIGIO on an empty
pipe?

When a woken or handed-off waiter reacquires the pipe lock in
pipe_wait_unclaimed(), pipe_finish_claim_wait() calls pipe_unclaim() or
pipe_tail_freed() before the waiter reads.  Because PIPE_CLAIM_WAITERS is
set and data is still present, pipe_tail_freed() latches PIPE_WAKE_SIGIO.

If the waiter then drains the pipe while writers remain open,
pipe_wake_claim_waiter() returns NULL and __pipe_unlock_wake() still sends
SIGIO (POLL_IN) to fasync_readers.  Deciding whether to send SIGIO in
__pipe_unlock_wake() before unlocking would avoid this.

[ ... ]

> +static void pipe_add_claim_waiter(struct pipe_inode_info *pipe,
> +				  struct wait_queue_entry *wait)
> +{
> +	if (!list_empty(&wait->entry))
> +		return;
> +	wait->flags =3D WQ_FLAG_CUSTOM;
> +	spin_lock_irq(&pipe->rd_wait.lock);
> +	__add_wait_queue_entry_tail(&pipe->rd_wait, wait);
> +	spin_unlock_irq(&pipe->rd_wait.lock);
> +}

[ ... ]

> +static struct task_struct *pipe_wake_claim_waiter(struct pipe_inode_info=
 *pipe)
> +{
> +	struct task_struct *next =3D NULL;
> +	struct wait_queue_entry *wait;
> +	bool handoff =3D false;
> +
> +	/* Lockless: a watch queue adds to its pipe without the pipe lock. */
> +	if (pipe_is_empty_lockless(pipe))
> +		return NULL;
> +
> +	spin_lock_irq(&pipe->rd_wait.lock);
> +	list_for_each_entry(wait, &pipe->rd_wait.head, entry) {
> +		unsigned int flags =3D wait->flags | WQ_FLAG_WOKEN;
> +
> +		/* Only a claim waiter has it, see pipe_add_claim_waiter(). */
> +		if (!(wait->flags & WQ_FLAG_CUSTOM))
> +			continue;

[Severity: Medium]
Does multiplexing claim waiters onto pipe->rd_wait cause O(N) spinlock
scans and spurious wakeups while a claim is held?

While a claim is held with N claim waiters on pipe->rd_wait, every
concurrent wakeup_pipe_readers() in fs/splice.c (and anon_pipe_write() with
PIPE_PSEUDO_EDGETRIGGER) scans all N entries under rd_wait.lock because
pipe_claim_wake_function() returns 0 for non-NULL poll keys.

Neither path checks pipe->claimed, so poll/epoll waiters and fasync_readers
are also woken spuriously even though pipe_poll() returns 0 during a claim.

Conversely, because poll_wait() inserts at the head of pipe->rd_wait while
pipe_add_claim_waiter() appends at the tail, pipe_wake_claim_waiter()
linearly scans past all poll/epoll entries while holding both the pipe lock
and rd_wait.lock.

[ ... ]

> @@ -575,6 +869,17 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *=
to)
>  			ret =3D -EAGAIN;
>  			break;
>  		}
> +		/*
> +		 * Wait for the claim on the tail to end. A signal restarts the
> +		 * read.
> +		 */
> +		if (pipe->claimed) {
> +			ret =3D pipe_wait_unclaimed(pipe, false);
> +			if (ret)
> +				return ret;
> +			wake_next_reader =3D true;
> +			continue;
> +		}

[Severity: Medium]
Is setting wake_next_reader =3D true after pipe_wait_unclaimed() redundant
with __pipe_unlock_wake()?

When a woken or handed-off reader returns from pipe_wait_unclaimed(),
pipe_finish_claim_wait() has already armed PIPE_WAKE_READERS.  If data
remains, __pipe_unlock_wake() already wakes the next claim waiter (or
grants PIPE_CLAIM_HANDOFF) or calls wake_up_all(&pipe->rd_wait).

anon_pipe_read() then runs wake_up_interruptible_sync_poll() on
pipe->rd_wait, scanning all remaining claim waiters under rd_wait.lock
because pipe_claim_wake_function() returns 0 for non-NULL keys.

Across N queued readers this causes O(N^2) IRQ-disabled lock scans and
spuriously wakes poll/epoll or exclusive waiters even when
PIPE_CLAIM_HANDOFF was just granted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D36

