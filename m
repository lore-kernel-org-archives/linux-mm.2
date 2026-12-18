Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1BAA606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWi6/a8b
Received: by kanga.kvack.org (Postfix)
	id 339B86B063E; Fri, 18 Dec 2026 14:47:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C3426B063F; Fri, 18 Dec 2026 14:47:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B2D86B0642; Fri, 18 Dec 2026 14:47:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CD4E26B063E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:47:35 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3C0721C3BD7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:47:35 +0000 (UTC)
X-FDA: 85558138470.04.B67CA65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 734DB4000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:47:33 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RWi6/a8b";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623253;
	b=1k9GJhlWMP2uBJ9DP2IyFxIsXr4C4I81VkplOFB6ERIRMY+MWbQCRC4Lu3d0W9jfL0GVwJ
	wpSwPyIvPHcXLy5s3lCTUSAg3ndWw92TEAQycHLQbwAkLha2E6GeZgNQtr/Rj7T9XlPpTT
	XNFSAM409chc/MAdW/IN+M4c5oMC2Og=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623253;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PSIlVNeMv6x6dzXwL7SJNbLMJIwjmazmsIJTTgOYht8=;
	b=4t+QYl1nsPqDjS3HhP58Yqu1hcVaJjyt5PNwC3nSqJHVxFAfl3ifBOkEBCKgmEpjDS3dPV
	lOJTSurzdeKyD2npt2TxPSErwfIfSXV03cBGIYEppkn9k/BptnYCi44aCtHV051ELFwsd5
	rPaVa0GwALDJHw3KWEkri3MrMcP+9j8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RWi6/a8b";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C645142B27;
	Fri, 18 Dec 2026 19:47:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEC1C1F000D9;
	Fri, 18 Dec 2026 19:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623252;
	bh=PSIlVNeMv6x6dzXwL7SJNbLMJIwjmazmsIJTTgOYht8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWi6/a8baKfPnE8k2TPUKeM0pRogQFEDzQSgrmf+7uZcUbprclGEdrO6XqKLjm5x9
	 0hmtIUw2mWsrg0tWOJxg8lKWVV52EcF/mbskoZo/6poRXuXjOMeRg6vI6/SK2jhpF/
	 RWeqGCl7uJMBtJe3zxSLyfRJq9Cf5r9X/Qbnm+GhSmNxbcMEXWyS94L1zvSAFrzFuK
	 ujW9kCRbQ1reSy9fbpMdUDi7f9W27asszK3Al5tLyDMlGd8/MfLgHQluMgzQG+Z221
	 cC0aIKwQgNp8sCaWP3sAGCaYYQmYEc+KQWAteTPOMESnFkFgW6LgOtPaXAr1PVheez
	 fQYw50DbIfA4Q==
Message-ID: <sashiko-outbox-278574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 29/83] pipe: tell tasks that ran out of space when a
 reservation ends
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:47:31 +0000
X-Rspamd-Queue-Id: 734DB4000D
X-Stat-Signature: 4k7dgudj9q1ffnpgzgrmhgdh5h8h1fwz
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797623253-896977
X-HE-Meta: U2FsdGVkX18xGRvT+isA4Rbgjh8A7J+VclRsf+JdH26z5DaAJmr1w52Dv78jGnxrPIYPhDdH/6y26HlymXnQQS2C46R5YdXIGdzzimV000WIr3mmvOa8UFlF+xyAGsvc8N0aQYJ6XPXTdYYo2EshF3Igi6C+Y52LiSMx54nig5fkw+ehktFpaKZX3FlBy+iMdZeLqLoBh06rBHB8DCN8nCWYll/spHYUL/Fq+FUvr2J0dYcXsjzof0jMTLmDzTd7yYoWM5M553w+zZStD1IoR01Ku/qe8QCKfgOQl4RdYzvI/oaD7aDnfHnrheoOUlqX9RP3bxDmg3zZgsFgeNf9HggEaD/sQkNAbjbSR2G8EXvI6UjtqqMdly37N0EqP5/mdqDZEtQ4Qv+Kv6T93XAlJGMxjxeDLRL/GL4DDS+bkgbmONi5SUg8WtlAB6oOE5WESzde68/EbOcWiYiPxWyFZKnpybjiOVFeC95WFjkXeYK0oPb+LSZGwxLi0HkDhx5z8lDnRWD9UT3ntHdqFxVeipQT80UnxnhSFeLFaKXZGC+yWgRJDhtBPW/McDpzo43qIX6j7qV2Pv95juh+bWzKpn/biEBow8maOkL/EFT1JZ524LUNvWkLE7Z9msO18vSLoP27mJfDCA5k5N1+skDMrlDIaGwGxJ/ElPrXEluwMKmdFsR7anZ1xavtzeqzM5/L0Y9uHmgaliYO2dahpH4WOPoMD8SahQ9LBZ8wQyGw7KhqhzTnE0QXVeiR/18BnpadAeP1tYo1CdLE8AfART9qOHxYmQ2WuR2z0QoShJdqD37Sxd011tQylSWjKJDp6JP+KFLBeUzuL+HYzIPGDwIrQ8XB/JeT5O7kp7NQ18ptTtT7EggLoYkciEgBxPRkvl7ncRH9pAKpcSevI7C2dII7Vq8AO+wCQg0PT20D1cQjhStMcQ2gHmjqHeSTl9k3CtymE3ksYdwjbe1WdkDXiNU
 lIepatja
 T2VKpmAmo6oNxSrMXLv9RXmDAe4XQqx7GwCbVpMvalVuyH6t4zZ4hoaBNAAPi23YGo6/FG7pDkrbLh52QH1rNfOa+4HjlYCxdMbpTmrM8qrJNvYjaH2yjmuCSafUYbu6V+VCVc0nh5j1RH5thn1zj3C6MqmUwEpc6XkYHoG22lf23wROdseDKVckmpZ43Eov4PuPN5SaDjsw2pes7t+IHKQQ2ahnk42TB/qAUWoaKbpnGT4NwwGxtdi2XHE05nLcO7Wb14omRq1uTuDr/41+7tBkehBVYB09B59dPewaCYb2SBPQrGmIx1i5cd2bfTOAKk0UoKImZUnTWouMGI1v/zhY9SSosTHFs5J5wgwbSS4vEXXNWiWhvU2OESHR1Q5V4Pl9X8b84e+trUHIhnAvnZK2m8+hUrXOOixjU1smzsCqWJvRv9/sMpZtbiXud7JCR+yDAINWaAi0CXTzAoxbYRvj96ng0NhjYQtSDuUVo/9Iy6oZnj3FBS6YiFKCN666n2/jyxakrAwjnf8C+zcRG2yJzxz7qzPK06RRq2iy6JAAoIIEIIXLVqS8F94QwXiueeuUwU6hgnB0oAlPawza75wqdoHsSJYmzLzylvjSxBpKHrpiPiWPE7KZCxDjqT5NIo5ZrYO0siJrPAvumJSbxHzqu7Xk7yXOXy6TMLTGaQhaF/P26BKJFxEXRktgxE+D3H3Pu+AibjSJb/GiuScTHyAF5ZUEAxM+mcjs77wIBw54ufAUanJeOd86IWH8sHD6VvZBbN49ia34ujbxDyAekSnLkmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pipe: missing pipe_set_nospace() on signal-interrupted short
  write
- [Medium] pipe: unconditional atomic RMWs and false sharing in
  pipe_set_nospace()
- [Low] pipe: missing usage check in non-blocking pipe_shrink_wait()
- [Low] pipe: unmarked two-step max_usage writes in pipe_resize_ring()
--

commit c4b501a5a13aa933ee1b7ca709ffe21df079a906
Author: Christian Brauner <brauner@kernel.org>

pipe: tell tasks that ran out of space when a reservation ends

This commit adds PIPE_NOSPACE and PIPE_ASYNC_NOSPACE flags to track tasks
that ran out of pipe space without sleeping, so they can be woken or sent
SIGIO when a reservation ends or a read frees space while slots are
reserved.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 6f14a4fd9e8b4..cc459c682aa6f 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -347,6 +353,63 @@ void pipe_unreserve(struct pipe_inode_info *pipe, un=
signed int nr)
>  	}
>  }
> =20
> +/* A task found no space in @pipe and doesn't sleep for it. */
> +void pipe_set_nospace(struct pipe_inode_info *pipe)
> +{
> +	/*
> +	 * Both bits are in one word so a task that sees PIPE_NOSPACE sees
> +	 * PIPE_ASYNC_NOSPACE as well.
> +	 */
> +	if (READ_ONCE(pipe->fasync_writers))
> +		set_bit(PIPE_ASYNC_NOSPACE, &pipe->flags);
> +	set_bit(PIPE_NOSPACE, &pipe->flags);
> +}

[Severity: Medium]
Should pipe_set_nospace() check whether the needed bits are already set
before issuing atomic set_bit() operations?

When pipe->reserved is zero, pipe_read_made_space() returns early without
clearing PIPE_NOSPACE, so the bit stays permanently set on normal pipes.
Every subsequent full-pipe O_NONBLOCK write, splice_pipe_stop(), or
lockless pipe_poll_writable() then loads pipe->fasync_writers from a
separate cacheline and executes redundant atomic set_bit() operations on
pipe->flags.

Because pipe->flags shares a cacheline with hot fields such as
pipe->wake_pending and pipe->prealloc, unconditional lockless set_bit()
calls from pipe_poll_writable() bounce that cacheline away from concurrent
readers and writers.  Checking whether the required bits are already set
first, as pipe_poll() does for PIPE_PSEUDO_EDGETRIGGER, would avoid the
redundant atomic writes.

[ ... ]

> @@ -669,6 +735,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  		/* Wait for buffer space to become available. */
>  		if ((filp->f_flags & O_NONBLOCK) ||
>  		    (iocb->ki_flags & IOCB_NOWAIT)) {
> +			pipe_set_nospace(pipe);
>  			if (!ret)
>  				ret =3D -EAGAIN;
>  			break;

[Severity: Medium]
Does anon_pipe_write() also need pipe_set_nospace() in the
signal_pending(current) branch right below this when ret > 0?

If a blocking write copies partial data, hits a full pipe while slots are
reserved, and exits due to a pending signal, it returns a positive short
count without sleeping.  An EPOLLET or O_ASYNC caller that treats the short
write as pipe-full will then miss the EPOLLOUT wakeup or SIGIO when the
reservation ends or a read frees a buffer.

[ ... ]

> @@ -779,6 +846,27 @@ static long pipe_ioctl(struct file *filp, unsigned i=
nt cmd, unsigned long arg)
>  	}
>  }
> =20
> +/*
> + * Is @pipe writable for poll()? If it isn't we leave the marks and chec=
k again.
> + * We are on pipe->wr_wait by now.
> + */
> +static bool pipe_poll_writable(struct pipe_inode_info *pipe,
> +			       union pipe_index idx, poll_table *wait)
> +{
> +	if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
> +		return true;
> +	if (!(poll_requested_events(wait) & (EPOLLOUT | EPOLLWRNORM)))
> +		return false;
> +
> +	pipe_set_nospace(pipe);
> +	/*
> +	 * Check again after the marks are set. Pairs with the smp_mb() in
> +	 * pipe_clear_nospace().
> +	 */
> +	smp_mb__after_atomic();
> +	return !pipe_is_full_lockless(pipe);
> +}

[Severity: Low]
Can pipe_poll_writable() observe a transient, unadjusted pipe->max_usage
from pipe_resize_ring()?

fs/pipe.c:pipe_resize_ring() {
	...
	if (pipe->max_usage > nr_slots)
		pipe->max_usage =3D nr_slots;

	if (!pipe_has_watch_queue(pipe)) {
		pipe->max_usage =3D nr_slots - pipe->reserved;
		pipe->nr_accounted =3D nr_slots;
	}
	...
}

Both assignments are plain writes that race with lockless
READ_ONCE(pipe->max_usage) readers.  When shrinking a pipe with active
reservations and pipe->max_usage > nr_slots, the first write transiently
publishes nr_slots before the second subtracts pipe->reserved, so
pipe_poll_writable() can falsely report a full pipe as writable and skip
pipe_set_nospace().

Making the two branches mutually exclusive and updating pipe->max_usage
with WRITE_ONCE() would close both the data race and the transient window.

[ ... ]

> @@ -1589,8 +1677,14 @@ static int pipe_shrink_wait(struct pipe_inode_info=
 *pipe, unsigned int arg,
>  	unsigned int usage;
>  	int ret;
> =20
> -	if (!nr_slots || pipe_has_watch_queue(pipe) || nonblock)
> +	if (!nr_slots || pipe_has_watch_queue(pipe))
>  		return 0;
> +	if (nonblock) {
> +		if (pipe->reserved &&
> +		    nr_slots < pipe_buf_usage(pipe) + pipe->reserved)
> +			pipe_set_nospace(pipe);
> +		return 0;
> +	}

[Severity: Low]
Should the nonblock path in pipe_shrink_wait() also check
nr_slots >=3D pipe_buf_usage(pipe)?

The blocking loop below skips waiting when nr_slots < usage because
buffered data alone prevents shrinking.  Without that check here, a
non-blocking F_SETPIPE_SZ asking for fewer slots than current data
occupancy while slots are reserved still sets PIPE_NOSPACE and
PIPE_ASYNC_NOSPACE, causing a spurious EPOLLOUT wakeup and SIGIO when the
reservation ends even though shrinking would still fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D29

