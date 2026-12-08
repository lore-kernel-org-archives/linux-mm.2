Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B826606A33F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeEeIZmF
Received: by kanga.kvack.org (Postfix)
	id 8D5D66B00EF; Tue,  8 Dec 2026 16:35:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8869F6B05B4; Tue,  8 Dec 2026 16:35:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79C6B6B05C1; Tue,  8 Dec 2026 16:35:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5341C6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:35:27 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D5C381C2BD0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:35:26 +0000 (UTC)
X-FDA: 85522122252.18.3F83D7E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 27563160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:35:25 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IeEeIZmF;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765725;
	b=3lQJY746uooXo2oPPl6Dv63t3W6ZVw/DW/VNbNKBVEuKwYq4xog3jG0MqKuftkqRbIr0Fp
	lIOdBF/zdZ/sylaialhz+En/DvWUBaw80Tt0E5EQEEnkZup8MwG7e5PJDUge7DFqJwXHUh
	OB1KIjN2sZMxwuLdNjScR0D7YxNSuus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765725;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sedl1oTzla/yFOPo0CUyfkLfJPhOa/aKeKJKqC/pcrc=;
	b=fcSf5KnJzar/db4er5X0I6zQfplkxX0JjiDVQZabIei00AnQVsJyV0U+USGLkHS+Hry4N4
	W6bVuSX64KXLPb7Ya1nVrFqtOzV67S15WZpFhc6ggNV5tB/kWXD65XFlFRwJqBIMdQkUqN
	GWaiRE5J0IaNfhO4FGYYwVVYsiTS54I=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IeEeIZmF;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61C41448BC;
	Tue,  8 Dec 2026 21:35:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED80B1F0092B;
	Tue,  8 Dec 2026 21:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765724;
	bh=Sedl1oTzla/yFOPo0CUyfkLfJPhOa/aKeKJKqC/pcrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IeEeIZmFYSOLj/k+EkIw3u3zpFHEoiAKkGdHTIMzvBQ5FiCcDxPfzuQfwIYI31f+l
	 YSWRsdOHyyCqb5OjaMgpfe5I3lSNf6U5pDeviIud0HlSyx1DSHcI7VsbEfcOaf8yVe
	 cvNsePpR5pRFAOOy+jynYTzJrQsw576aBXl/DcKPV0nIKbQHJS1Vqy+6qNIltTe56J
	 8sZqfcGcGVRcGfT7/RkWMqEE0uswt/esO4HNhNYgBTYh1qhD6cz1iP1HR7Bns23hrH
	 6Cj8Twddvp4E/8iUkT05i+KKBbCyTKDZGdLX7lR5TXXVaN3pLgSxUzOwW0Re4jTKm0
	 GvRxciqn86sNg==
Message-ID: <sashiko-outbox-257521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] printk: Convert /dev/kmsg read to read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>, "Petr Mladek" <pmladek@suse.com>, "John
 Ogness" <john.ogness@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk>
References: <20261207-nowait-printk-v1-1-c1a082a7bd98@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:35:23 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 27563160006
X-Rspamd-Server: rspam03
X-Stat-Signature: knxt4zz9d9yqtz4eto1rfi1xw1cjimdf
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796765725-938080
X-HE-Meta: U2FsdGVkX18V2ZUGdRZOVCtsihyiRSHvuwbvf5WGYuL6RdPdAalXCvcNwOI2NoLAVw5xpfJdsaeebgIuYDZCfu0W4L7HCJ+PtMmSqyVsUSDkAs/6yxTPcESLnm8B19p+AZLxMRAaEdisoLcaAKQJzd3+y+QJT3hxVQY3/Y3Y3EKhsD5HRdcgSlYqKn6zYr6cNkxWMGMppG4uQx1WHPf0Y6zYG6cQM38AjbSGTjAqrJWrXmhrv08DUnpHd9OwSERGL2o+Df+gqWrGJ4QnLqnKpqF4vbpvfoUHMTL73ScU4c38CV/AkXowzFTgdCWc+I2sh0oPHpA2A409pt9G/te4Fyv1uPDch/SmSniHueKWmknSVhrd0/8G6aUJ2XWTgRBBujvQGLaidwt+cnhRx76jCBvwp8TexoXIrGAoXC6JzVekP02BSEIXnGakiWnO04Cjm6sYvA0u636OQ5XKAcWmbwnopadZjMXhEHVu9wHnBxFl1XqcRVwG3aJvpA9DAEd3+fwhv0i1s7rCC1J0IChaL/bunktEjr0u1i+3IWLRBqTrN6HRRN6od6FA4Bt3RW6VnWcy5IVTfBx90xB6yUClfrnEu59SnvO2LFku76M+NKeeLHk8bLm+NUo4x8m0/RDpPpJ6K7/cpKtvyd6EV+toYKf5Iy0A8iuQw2EmY135HtVMqYdrL/lVnG/jRikC1fq19qgfaVzYoTHDyzw7+WmbfaAq0wyq6QP6djtjn9RsUH9Ay2jSCtsQNblDpAbbw3lfV2IDRinlCItJbY9ntceudgaORycJWZFNllwyDiqoYAx9BNBqw9ZBLRY/DkTJtuBR/NkUjN6UoRTEe7VLFusYuk9QiE1B4v/Uq1bTZKCyk+HwirIxk5mP0/2S1Rwkxem1qNBnH+WcdUqyxiMDmEloOjzjRSIv9bfEbjZq7VwtmLKluYYG7CLo4jlCZZkEBR0bXht9qKnGdwB6fidGSJl
 gib6K7LC
 lbFOEn+hfy22ECEh8lA3yKVycUkrAuCdjGRNG6C0d1hTgVhie5k5k6inU4wiztq+62FR86uTVTRM4A6UZ0opsJ9bTS6YMz9YdyQlCB8xwcPkXXjMwDIBH5CDkzyHiBaibDtgztZv7/U+ryFjzXKWiegmmkOSb2WxM3IJehC6CT8xjCdgz36NO8cyX6U5GvlqkSSTEdQqn4T64ZHf4p0OFp/9iC88HgWyCMXVkhcP78/+pn8Sfb61Sl89l/NTm4LM7HM1kdd6G9einZR8aDwPWSbxUGrnIWbk3YrTCJiKl3HyzsBtDvMjIzfQsyfeAe+tlzGpmJb3XTriWBjRIiosAsdfZEdnP9nwOy+K/MfRbXu/3tCvRbrBOmqAt1fTlEqqvlnQsnWptX/R6sTCSKB+kUcN1OiSZVb5Z2+f3Fxc38cp6r/OCxDRR9DQ1vYhnrL2qPse0YtnBswrGzx2DFcigvNCPzukNLM+uC5O19W1cz830iNia4Lz1MMya4kxeVdvkgjsHAnxoTK5BFvuvDqI+jMGdUTp5jzqF3k+lf1uIQAuEIG28kOK7OufjXrhA67Ueebuvd18RpdMKqFVnnn5PFO3Sso++slj2vBZ+VlVDtlrmJRoclmhYNe3/49WJO+tKoeiWyFNr99EHAhBqK0jOKXY9WGNj8Eo+xkKOMOie6g0qEVyv4tKLZ4lxTUv/YFo9VWAuj27z9RDoZrHJ3P/WE007kjPbt2fQNJDkmaj+bwN0XLxs6SHDJrGqLSrF2SJrRhr8CoJjCkS0InASZxA0naJvXf6uFJaLjOJy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] printk: devkmsg_read() mutex_trylock() mismatches lockless
  devkmsg_poll()
--

commit e028f6c41d127c36ee9573f2c8ac37075d70f31a
Author: Jens Axboe <axboe@kernel.dk>

printk: Convert /dev/kmsg read to read_iter

This commit converts /dev/kmsg reads from ->read to ->read_iter, sets
FMODE_NOWAIT on /dev/kmsg, and uses mutex_trylock() on user->lock for
O_NONBLOCK and IOCB_NOWAIT reads.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 5dbcf8a9909bb..280273d45a78a 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -798,22 +798,30 @@ static ssize_t devkmsg_write(struct kiocb *iocb, st=
ruct iov_iter *from)
>  	return ret;
>  }
> =20
> -static ssize_t devkmsg_read(struct file *file, char __user *buf,
> -			    size_t count, loff_t *ppos)
> +static ssize_t devkmsg_read(struct kiocb *iocb, struct iov_iter *to)
>  {
> +	struct file *file =3D iocb->ki_filp;
>  	struct devkmsg_user *user =3D file->private_data;
>  	char *outbuf =3D &user->pbufs.outbuf[0];
>  	struct printk_message pmsg =3D {
>  		.pbufs =3D &user->pbufs,
>  	};
> +	bool nonblock =3D file->f_flags & O_NONBLOCK ||
> +			iocb->ki_flags & IOCB_NOWAIT;
>  	ssize_t ret;
> =20
> -	ret =3D mutex_lock_interruptible(&user->lock);
> -	if (ret)
> -		return ret;
> +	/* a blocking reader holds the lock while waiting for a record */
> +	if (nonblock) {
> +		if (!mutex_trylock(&user->lock))
> +			return -EAGAIN;
> +	} else {
> +		ret =3D mutex_lock_interruptible(&user->lock);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can returning -EAGAIN on mutex_trylock(&user->lock) cause lost wakeups
when devkmsg_poll() still reports EPOLLIN?

devkmsg_poll() checks prb_read_valid_info() on user->seq without
inspecting user->lock, and mutex_unlock(&user->lock) never wakes
log_wait.  When two readers share an open /dev/kmsg file description and
unread records remain, a concurrent io_uring IORING_OP_READ_MULTISHOT or
O_NONBLOCK EPOLLET reader can stall:

CPU0                              CPU1
devkmsg_read()
  mutex_lock_interruptible(...)
  printk_get_next_message()
  copy_to_iter()
                                  devkmsg_read()
                                    mutex_trylock(&user->lock)
                                    return -EAGAIN
                                  /* parks on log_wait */
  mutex_unlock(&user->lock)
                                  <-- stalls until next printk()

In io_uring, io_read_mshot() turns that -EAGAIN into IOU_RETRY and
io_poll_check_events() leaves the request parked on log_wait, so
buffered records sit unread until an unrelated future printk().

For level-triggered poll or epoll with O_NONBLOCK, devkmsg_poll() keeps
reporting EPOLLIN while devkmsg_read() returns -EAGAIN, busy-looping
until user->lock is released (or until the next printk() if
devkmsg_llseek(SEEK_SET) rewinds user->seq during a blocking read).

For oneshot io_uring IORING_OP_READ, that same mismatch makes
__io_arm_poll_handler() spin through poll add/remove cycles on log_wait
until APOLL_MAX_RETRY is exhausted and the request falls back to io-wq.

Dropping user->lock around wait_event_interruptible() (like
syslog_print() does) or waking log_wait on unlock when unread records
remain would keep devkmsg_read() and devkmsg_poll() in agreement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-pri=
ntk-v1-1-c1a082a7bd98@kernel.dk?part=3D1

