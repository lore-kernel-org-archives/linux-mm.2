Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA0BD606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c38kolPw
Received: by kanga.kvack.org (Postfix)
	id 61BEF6B0674; Fri, 18 Dec 2026 14:45:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A5BE6B0678; Fri, 18 Dec 2026 14:45:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4938F6B067A; Fri, 18 Dec 2026 14:45:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A7D0B6B0674
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:45:38 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 17F1CA0138
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:45:38 +0000 (UTC)
X-FDA: 85558133556.28.1DD7BE2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 6AE68A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:45:36 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c38kolPw;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623136;
	b=rrlvgAGFJocr0EcJaiKWb2hKEQn6TB+S/E6lCgZRam9V7TLTIvcXoczZTkgh6in+yM502K
	+7PDpv8qq7oyMQO3niG0mJZaT7I6y75FhTZI/y4+twA2GPUmQQybBZpdHkE2xHcPKKiJcO
	VOfcQFcgU2Qwd9ZbuzNO65HwRUuH7Tk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623136;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zNuzhMSbRuzA1v2Qpurm6RLTyv7C5aAZm/Ky97Pr2og=;
	b=GhegGMsfWjIKO/C0Ya/6sQsLQ7IhNcjJ+7N/VCwU3n/gFtutoFeZrNKlhjZdiPsiqf7U73
	A19of2RyXIYujIsOAnjJ7XXMjXam4wQPLjwkqP5DzoI4qJ3wN7xO3B1JrI4fqHnEIjoxE5
	QmcYrk343WZh49obnyFwOzGBmBygIkc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c38kolPw;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB340609EB;
	Fri, 18 Dec 2026 19:45:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBC581F000D9;
	Fri, 18 Dec 2026 19:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623135;
	bh=zNuzhMSbRuzA1v2Qpurm6RLTyv7C5aAZm/Ky97Pr2og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c38kolPwUVUxyLU1nEhQJNOpSX6o+MAG+kXas56/UxghcND9QjQwFMfURBjTcOdJ+
	 2wjyGF3VmSHed0UfzNrqogoknWN/c89x27WgotGHaDKEBblKWd27kUY3QT1MuaH+pF
	 Ctid5Qjf1I0WVkB13xCHw1M4snLAqU6XsoPPbRo7+dPSKIB/mp9aPlv8Ln24Mp+5fC
	 5xBd2awzX4UnYthMWPMrKU6RVSQ3uPgQs5H1OpVNksU3ywUK4YgAKuHic9y61W3T78
	 kndeR0YX+BDqEmsX7rX3k6trbnoaBgpOgrpqbkePH7rfoKnj/aAxw5HVkpes/Gnctz
	 a+rDzAuSteAzw==
Message-ID: <sashiko-outbox-278569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 28/83] pipe: let a splice reserve slots in a pipe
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:45:34 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6AE68A000B
X-Rspam-User:
X-Stat-Signature: fkp1brz6ujkq1ygocd69yoxkrs3h94n4
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623136-874286
X-HE-Meta: U2FsdGVkX1/IdRREIq7CZiMr+uf0LnC0G3SDo6beHPdhE93D/xxeO90O5yvQgnb0wsVNfEt/MwtZBWKY9Ed/T8+Vqpo2pm+Kt/WevxTbo+abG5F/u28Eh+T4VGi3fdFnd7grs49eMOoAPgA2P33+V+6O2oxdasQMP3I5fMRtF2T2EMOYOYI6uQGqoUp5FfWOZt0lWr5/ztSozKDW5A9kYwutjimIDqMeSrViFvBb2ZwwNE+WXxTYOxAEuEVACS9BkOCRlHVcOKmHdB82INLeflJn+4gdAv0UmM9qsAlJtRkb5BpuEG0/UXwEVjnoy5wIWEzQte2W7i6iIN8sgTk1qUeT3hg1mvclRxodQENimMjudRLIOL1uM/LO6XQt1602yql+L1a2MMCb4k2guL8I1npiL9c3qv0tVDDKzlrLgMibB0vthvK2hLqIbMzxNUn75WGWHUexdBnn3d/xjggiQIHnr5DMjQ81hLmGHTd7c4swEABExt5nTlohAUvstYdZMKJLKqwsnNIMZHyH2TZEN6zMdxlE/sUR40m7rfTzK/i6nNDZxMzlKjrNvruFrPvdE9eNtP/kM+AyqZPGq23SfNvqjVf/MIgFcdnvA/AvY5M+v1StXHNp9v7XLAYaq5zWBT5UjuIcJjLSi9qBhtR8kUydKXuwEK81Yn4NWfaxIbW9QBpRAibnj/LMH1iOSeLsfo6eTLO94Bkf+hhafeC7mH2WYSlNtMMxNPjkuA0ml9MlGy6X+098cDnnf1x+0AolU5zpcROIDY3nJI2huW9hNHSpbAgJVuoXOnmVjM0IFBYSx+4sCrCBouHH1RICXsRJe7H3aSSolN8p2KFnwa+xg/cx/fxDnqK79EX3PCa3HxqevNT5ZZskzsiLRf0NltzWvfwWu3SVufTcRaGKrOvMVOnJQgV8TTwdsKf6RCJjmvJjjApP9BWC5uo+VCwFYbw2NzKvFAfqzZnrJW3b/kW
 Pk5Vh4cM
 l+x6nuy5HA4Zm/xbBS03N1s2EWPqJFtl77AM0xR3IfA0/2d1DFd3Mm4UCKwZqv3NQ/9JfJTdJReX4c76m+9kWafVA2/6Z/SliAJaKAsb1LMtm5a6LyOE1pPH49qeJnYAPx7nKJRsICMCfgapmwyQZhQ6PRCDMgnP5C1ehr3aVHSnkVuj5GHQKpGrEnWq3CZcDzGeJfy7qSlTE8DF6UihBjKjzmAdj9l5HyR04S6wOm96uv2R6Uxo+/IjzZ3yjwGEW6A1xrgqfOyH2S2E3iRZajaYKjYHEkoO7EHPys02B4zrW/kGQkWLumT84tF895CfY6YDPZxuEvn29/Pi7TE0LTe8270dIcv6EiXVdUYtUsXEumw+0xuuXks5+4f2ZDVjAQgDewoUY8QgR7fzwyrylqeUS4uttb098trTp59cxwEh4j7DF1EHHM5soLDOg0ebTtzyAUAnOTDnO/KtKUygOwkKLVMmKeDziZjsgYqQ9BBi6W89xtklKhJmgcMa+HfHiv+YlcoK800tCbmzO5yzLhVDPDqAkjsc+rcgZ8T1Fcq8Hk9UwL9pDbjA6dv1Pq7cK8gkey8rpzcPsKGTVmjsvZskryTmiotVJGdwUdY8DRrApp+gxZ77y3H0287U60wDPustdVksNdyvuax6uGanU4+IOOL+6wooNf6sMd/0QNaJsUa+3T8X+vWB49VnX6njX5itADG3zssgX0mZ5OuhAjHJkxaloCzac/SKwm29xWr98F8MHp+6zJRSmHzywnju0BalxYh8JyL/PEjS1Z7HedKQXEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pipe: shared PIPE_RESERVE_WAITERS bit loses wakeups in
  pipe_wait_unreserved()
- [Low] pipe: pipe_resize_ring() transiently writes unadjusted
  pipe->max_usage
- [Low] pipe: __pipe_unlock_wake() calls wake_up_all() causing writer
  thundering herd
--

commit bf354334856bde201cffa9ebc316bf4f528a9df2
Author: Christian Brauner <brauner@kernel.org>

pipe: let a splice reserve slots in a pipe

This commit adds pipe_reserve() and pipe_unreserve() helpers to reserve
free pipe slots by subtracting them from pipe->max_usage, along with
PIPE_RESERVE_WAITERS and deferred unlock wakeups so F_SETPIPE_SZ can wait
for reservations when shrinking a pipe.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 9ca7fc233484f..6f14a4fd9e8b4 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -99,10 +99,33 @@ void pipe_lock(struct pipe_inode_info *pipe)
>  }
>  EXPORT_SYMBOL(pipe_lock);
> =20
> +/*
> + * A task that is woken up with the pipe locked blocks on the pipe lock
> + * immediately. So we record such a wakeup in pipe->wake_pending and per=
form it
> + * once the pipe is unlocked.
> + */
> +enum pipe_wake {
> +	PIPE_WAKE_WRITERS	=3D BIT(0),	/* all tasks on wr_wait */
> +};
> +
> +static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
> +{
> +	unsigned int wake =3D pipe->wake_pending;
> +
> +	pipe->wake_pending =3D 0;
> +	mutex_unlock(&pipe->mutex);
> +
> +	if (wake & PIPE_WAKE_WRITERS)
> +		wake_up_all(&pipe->wr_wait);
> +}

[Severity: Low]
Can wake_up_all(&pipe->wr_wait) cause a thundering herd of blocked writers?

anon_pipe_write() sleeps on pipe->wr_wait with
wait_event_interruptible_exclusive() and preallocates pages in
anon_pipe_prefill_and_lock() upon waking, whereas pipe_wait_unreserved()
waits non-exclusively.  Because wake_up_all() ignores exclusive flags and
event masks, ending a reservation while PIPE_RESERVE_WAITERS is set wakes
every blocked writer and poll waiter at once.

Using wake_up_interruptible_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM)
would still wake all non-exclusive pipe_wait_unreserved() waiters while
limiting exclusive writer wakeups to one.

[ ... ]

> @@ -1364,6 +1419,27 @@ static const struct file_operations pipeanon_fops =
=3D {
>  	.splice_write	=3D iter_file_splice_write,
>  };
> =20
> +/*
> + * Wait for a reservation to be given back. Nothing was done yet so a si=
gnal
> + * restarts the call. Returns without the pipe lock in that case.
> + */
> +static int pipe_wait_unreserved(struct pipe_inode_info *pipe)
> +{
> +	set_bit(PIPE_RESERVE_WAITERS, &pipe->flags);
> +	__pipe_unlock(pipe);
> +	if (wait_event_interruptible(pipe->wr_wait,
> +				     !test_bit(PIPE_RESERVE_WAITERS, &pipe->flags)))
> +		return -ERESTARTNOINTR;
> +	__pipe_lock(pipe);
> +	return 0;
> +}

[Severity: Medium]
Can sharing the single PIPE_RESERVE_WAITERS bit as the wait condition lose
a wakeup and hang a shrinking F_SETPIPE_SZ caller?

Suppose a pipe has usage 0 and two active 8-slot reservations (reserved 16),
with CPU0 shrinking to 4 slots and CPU1 shrinking to 8 slots while CPU2
releases one 8-slot reservation:

CPU0                      CPU1                      CPU2
pipe_wait_unreserved()    pipe_wait_unreserved()
  set_bit(...)              set_bit(...)
  __pipe_unlock()           __pipe_unlock()
  wait_event...             wait_event...
                                                    pipe_unreserve(8)
                                                      reserved =3D 8
                                                      clear_bit(...)
                                                    __pipe_unlock()
                                                      wake_up_all()
  (wakes first)
  __pipe_lock()
  4 < 0 + 8 -> loops
  set_bit(...)
  __pipe_unlock()
                            (re-checks condition)
                            bit is set again        <-- sleeps again

CPU1 goes back to sleep waiting for the remaining reservation even though
its 8-slot target already fits.

Also, if a reader drains buffers or a writer adds them while a single
shrink waiter sleeps here, neither anon_pipe_read() nor anon_pipe_write()
clears PIPE_RESERVE_WAITERS, so the waiter stays blocked until the
reservation ends even when its target now fits or should immediately return
-EBUSY.

Enqueuing on pipe->wr_wait before dropping the pipe lock, or waiting on a
monotonic unreserve counter, would avoid losing wakeups between concurrent
waiters.

[ ... ]

> @@ -1423,7 +1499,7 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, =
unsigned int nr_slots)
>  		pipe->max_usage =3D nr_slots;
> =20
>  	if (!pipe_has_watch_queue(pipe)) {
> -		pipe->max_usage =3D nr_slots;
> +		pipe->max_usage =3D nr_slots - pipe->reserved;
>  		pipe->nr_accounted =3D nr_slots;
>  	}

[Severity: Low]
Can pipe_resize_ring() transiently publish an unadjusted pipe->max_usage
and race with lockless readers?

When shrinking a normal pipe with active reservations, the
if (pipe->max_usage > nr_slots) clamp right above writes nr_slots into
pipe->max_usage before the !pipe_has_watch_queue(pipe) block overwrites it
with nr_slots - pipe->reserved, and neither store uses WRITE_ONCE().
Concurrent lockless READ_ONCE(pipe->max_usage) readers such as
pipe_is_full_lockless() and iter_file_splice_write() can observe the
transient inflated value and trigger KCSAN data-race reports.

Moving the clamp into an else branch of if (!pipe_has_watch_queue(pipe))
and using WRITE_ONCE() on both stores avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D28

