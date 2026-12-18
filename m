Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94597606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDtxgbFd
Received: by kanga.kvack.org (Postfix)
	id 5E8476B06AD; Fri, 18 Dec 2026 14:57:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C0686B06AE; Fri, 18 Dec 2026 14:57:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FF726B06AF; Fri, 18 Dec 2026 14:57:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2E07A6B06AD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:57:13 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9E6F3160917
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:12 +0000 (UTC)
X-FDA: 85558162704.23.2758F32
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id CF85520013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gDtxgbFd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623831;
	b=0yxUmd5A74Y8hNKZex7K/dlElC+0Uny4TmlRQr9eqm3zrN1hiEjcQylHuwB75V2Z5m2fRM
	TTKH5Z2G134OPxDZxxMlw5i/a1RFblVfm7ZuaPjlxGfxDAmb+bh4l9IWnZ283s/VEEz4lh
	o6DlDSw5GiyCJ/fN7sR+uMCK8gB8hik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623831;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mRQB8TJvylvK+aFZ7nQE9UzX/ss5g/neC3qQj4A26KU=;
	b=FYGt/CPa7HcEqzTXtydhhmSWiZERvzU7zHjokzdXPgtw4IS+ntjxnrYNrS/7iByYXxkdOM
	Ps9bv7tvWS/MPasFmEyCoDwE6EpxLBB1KdJ1CxDgNQo1J2K8Lwem08U0vcR3QpMMu0vTWx
	tmdUxQeAIlIc7iMNg3p/c7Q3sGgrxNw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gDtxgbFd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04A5040B40;
	Fri, 18 Dec 2026 19:57:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE381F008B4;
	Fri, 18 Dec 2026 19:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623829;
	bh=mRQB8TJvylvK+aFZ7nQE9UzX/ss5g/neC3qQj4A26KU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDtxgbFdBxPqE8UfZtth6f1OJX+/UdfaB7IteVZCzCA6zIZX6Ee9MFBgaYlrTCts1
	 qSJQG2vHaW4kBkS9x/Pq4RHRr1Mb0CemKaCsRwWfqJjaDMeBeOIYTxKL4pz6baJQo4
	 eN1MddvFtYHAuz/Co7CGIf2I2lroQZXLtBlIr6luppF39FEEDvEzb3Za03Mdspk/b6
	 COXLZlAA1cE7I+d9u+uDjyO2D544Cr8KpE8EKTy3U5lrXlXM6y0xBzr+5+nEB/rNQy
	 rCcB3lGDfJxsMsJo3usL7xcz0eb+QmWXh6dyUyW7uj17QPEh/9B/BYneO1LoLc6tKx
	 3XEdyQILCI+HA==
Message-ID: <sashiko-outbox-278597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 45/83] pipe: don't take page faults with the pipe
 locked when reading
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:57:08 +0000
X-Rspamd-Queue-Id: CF85520013
X-Stat-Signature: pt6xoac7o1o6gmr335kei5iuimqhm8pb
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797623830-662452
X-HE-Meta: U2FsdGVkX19TTvDTmkkn0ytUTLaoKvvtWMm+p0OVn5Hq8Omxp0lZ1e0mKhWKJzcUh3jjyNkwL5TXiPgPwKhkYrL4V7vXMmoDHkuSV9ygj/2mjv7NqNsZOmKxlIFnYFgJIGIsv7vVShXSrWKcF1NMN3Z5YP68iDF5vzIFVPx+hZwGt3Yc/E8nAzGI/2ipm6v6XtjxwvX8Qhwpzm+LNJcsLkf8kh4/D+qcVjaudE+0sW665/4QsPWIPwk1mEHEFphiRPA+2IU2gvttWBTKNs0iwvSMuyBy8EEeD1IXQy8zTtVPeuGwgR97xi8r5+aaTXWizp+P/5LJLE0RxMq8BKcerB2ouJYIr0illHqbSWnqWVtpQSI2wmLf9SmBWFLxB3BvQTHJp09yipftEfJRvZYENj/4lq4rsvOQ7gLPxTFzgjC2Z5i2Np3XbDnfKjqLPdO+lXLR/5w5S5us+OEAapa5Zup8xEalqiCvCafQEbO3j+KalV6FTd+/7RxqcO8wKKftRKNvzxypLN6w/j2JKd62UhlX/jybrrS8azhVSbFekyTfsRflnyl13FcWQfvg/RJdRutUqGfFFdxjaLhzQRNa5NvVsjOyhiXnT0z34Lv7sz6l9Br9RdUGvoa7SoQqs+DiGOAE+pzoAkFSCeGukqznHC8iIK/fxdIUEaH8JGpshPHKSyuAVNSDfVkSQUh/4SQVERJhBu7+TuJIg7L+VcmJrYYygOOwKt68xSgSJygoLvGhxmOrhnr895NtiqeY3iG79xNGXB797RyhgU2QrDUjJ3/avnxGYHj5+KjnnjuGnXzqxMYKk9nRURWJMaMDG8SGH7/rDavBWDoSoe7FzqRZ00W6vWS7OediESaaV+/mQV+6iWouVXeHPtaOfBkjYMeExpEovgEAjf8UTA+zpkb9XWIsBbDjJKxI5SMRXO+y1OJkiGutpQdliQzBRGUtVq59qFRRkJfu31PalL1uPbM
 ZPlmB1nK
 OoTcKjP+tzlxNzUxT9t4vzJNpBbXLVLlYJT7iWmflttxIt0ZBWk0g0UZqDL8DKVhgoj3Nbloh0pbOl3X3C5hMpEbl+eTADf2fxwuBMy2TzQHPfD72CEX9GwqgvU63NU94FBS7v9O82leVKE3AhMB/MbHf1iKT7fc44gO5YyfEKfBK+2UYp6VDqcviwO/pihMWjU38ggIIzGW0fbgWNFC/kt0ME68Tl1EdzhZ7uWhexwCUkN07hLF78RbpD+GcNCKPXCCnI1YtLmIb0FtmvvFTrr3V8h0CCmhv0RF9UZwEJBdAuxAgZSHb+bPqZJVdwnQOSUOFlxBDGswk1hRriSkjxTl8/KzVhNA/2rM92ENmm2dN9AtK3kr3P9aIJGwxcbyuHXbrycKV9KE8DkwEHx0TdzNCX0A8HSEX//b01WBSi02uuOqFFIXPJIUBAqlxrzcwZv1rtHdGMp5Y49wXyNMR6nKz/m5xurG0qxss/OPZi6vo0cngVPdAzn8cyodTnTqwGYzNMdhlGVpWka9XNcl1BIMyI9pYE4ubJaTd9G0UH/oEUEq6VOMulhsy8jn7+fhfIp4ZtqhvUQSHoNQ/Cmpwn1KGqmy2CUYmRE6mKO3WwPUetljQwIVoLqWg2Ylr5exBfNAI8sfE0F3KsfcbY16Xi52c5k0CNgJ+tYMhSz6e1f48TmAtiDXUGux6HwhYI3DfexJ76B7MNPKK/cvQux3uw3IuEpjh1AqYsbprX8icW9U5ezAohX8zviwnv1BwkHWt8bXyesJsSYA9TzbsqEyBwVR3qQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: anon_pipe_read_unlocked() loops on post-fault merged
  writes
- [Medium] pipe: watch_queue read thrashes pipe lock and wr_wait after
  first fault
--

commit 67ef19f4c77b372aa8ebeee9376c3d649e72da8a
Author: Christian Brauner <brauner@kernel.org>

pipe: don't take page faults with the pipe locked when reading

This commit changes anon_pipe_read() to copy with page faults disabled while
holding the pipe lock, and fall back to claiming tail buffers, dropping the
lock, and copying in batches when a page fault is needed.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index ebbcd47f7ac5c..171f222011272 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -789,14 +876,52 @@ anon_pipe_consume(struct pipe_read_state *rd, struc=
t pipe_buffer *buf,
>  	return tail;
>  }
> =20
> +/* Copy a batch to memory that needs page faults, without the pipe lock.=
 */
> +static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
> +{
> +	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
> +	struct pipe_inode_info *pipe =3D rd->pipe;
> +	unsigned int head, tail, copied, nr, i;
> +
> +	pipe_read_set_end(rd);
> +	head =3D pipe_end(pipe, rd->end);
> +	if (pipe_empty(head, pipe->tail)) {
> +		/* It has all that the pipe held. */
> +		rd->total_len =3D 0;
> +		return 0;
> +	}
> +	nr =3D pipe_claim_tail(pipe, rd->total_len, head, bufs);
> +	pipe_read_unlock(rd);
> +	copied =3D pipe_copy_claimed(bufs, nr, rd->to);
> +	__pipe_lock(pipe);
> +
> +	/* Writers may have added to what may be a new ring. */
> +	head =3D smp_load_acquire(&pipe->head);
> +	tail =3D pipe->tail;
> +	for (i =3D 0; i < copied; i++) {
> +		unsigned int old_tail =3D tail;
> +
> +		tail =3D anon_pipe_consume(rd, pipe_buf(pipe, tail), head, tail,
> +					 bufs[i].len);
> +		/* Only the last buffer of a batch can have data left. */
> +		if (tail =3D=3D old_tail && WARN_ON_ONCE(i + 1 < copied))
> +			break;
> +	}
> +	pipe_unclaim(pipe);
> +	return copied < nr ? -EFAULT : 0;
> +}

[Severity: Medium]
Can anon_pipe_read_unlocked() keep looping and consume bytes written after
the fault when a concurrent writer merges into the last buffer?

While the pipe lock is dropped, anon_pipe_write() can merge new bytes into
pipe_buf(pipe, head - 1) when PIPE_BUF_FLAG_CAN_MERGE is set, growing
buf->len without advancing pipe->head.  Consuming only bufs[i].len then
leaves buf->len non-zero, so pipe->tail stays behind rd->end.

Because rd->total_len is not cleared when tail =3D=3D old_tail on the last
buffer, anon_pipe_read() loops back into anon_pipe_read_unlocked() and
reads the post-fault merged bytes instead of leaving them in the pipe.
Clearing rd->total_len in that case would stop at the pre-fault snapshot.

[ ... ]

> @@ -886,11 +1025,32 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter=
 *to)
>  				break;
>  			}
> =20
> -			written =3D copy_page_to_iter(buf->page, buf->offset, chars, to);
> +			/*
> +			 * We don't take page faults with the pipe locked.
> +			 * Memory that needed one once likely needs more so we
> +			 * don't even try then.
> +			 */
> +			if (likely(!rd.unlocked))
> +				written =3D pipe_buf_copy_nofault(buf, chars, to);
>  			if (unlikely(written < chars)) {
> -				if (!rd.ret)
> -					rd.ret =3D -EFAULT;
> -				break;
> +				/*
> +				 * Copy this buffer and more without the pipe
> +				 * lock.
> +				 */
> +				iov_iter_revert(to, written);
> +				error =3D anon_pipe_read_unlocked(&rd);
> +				if (error) {
> +					if (!rd.ret)
> +						rd.ret =3D error;
> +					break;
> +				}
> +				/* More to do? The pipe may look different now. */
> +				if (!rd.total_len)
> +					break;
> +				/* Read ->head with a barrier vs post_one_notification() */
> +				if (pipe_empty(smp_load_acquire(&pipe->head), pipe->tail))
> +					break;
> +				continue;
>  			}

[Severity: Medium]
Does skipping pipe_buf_copy_nofault() once rd.unlocked is set cause
watch_queue reads to thrash pipe->mutex and pipe->wr_wait.lock on every
notification?

pipe_claim_tail() forces single-buffer claims for watch queues, so after
the first fault brings in a page, every remaining 8 to 128 byte record
in the same read() still goes through anon_pipe_read_unlocked(), turning
one read into up to 512 unlock/relock cycles and smp_mb() barriers.

In addition, watch_queue_set_size() sets pipe->ring_size up to 512 with
pipe->max_usage at most 16, so pipe_full() stays true in
anon_pipe_consume() for up to 496 consecutive notifications.  Each one
makes pipe_read_unlock() take pipe->wr_wait.lock via pipe_wake_writers().

Retrying pipe_buf_copy_nofault() for watch queues would avoid the
per-notification unlock/relock and wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D45

