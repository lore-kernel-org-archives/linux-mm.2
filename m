Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22CC7606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liQllOWN
Received: by kanga.kvack.org (Postfix)
	id F25736B061C; Fri, 18 Dec 2026 14:49:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED6216B0621; Fri, 18 Dec 2026 14:49:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC4D86B0622; Fri, 18 Dec 2026 14:49:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B626E6B061C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:49:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 37E901C438B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:49:57 +0000 (UTC)
X-FDA: 85558144434.02.E6E4FF1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 712DD80012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:49:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=liQllOWN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623395;
	b=M/KbsQDqOebUkrgo5b1svdCsUlYY1MIOszlRWsGHjzAp/YtZ79vLzfBiwfzlLK+fHZg9K9
	QWRKtoRidv8MGJor7LrusEoDlTmXkCkjDCR9NocIuyGCqExcihf+4hOZ0onsF+aI1j9mwD
	Qhl995AE90BMEf5ZtG+HTibwYogmrC0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623395;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CjTAhQ9WOFWXRMnGdzPUxZO0Zzwqsr6UiEH83d2w8jI=;
	b=xncETEwFu6QOlmIAB1hiCAaSYdYlm7D+zkv83k7AY+ALCC4srE3SStQBVtQJ0sdbjMAhVE
	6dY4tmmlSMEALdiC0caPuBQsS5SOOzkaIn76IcF9D+EA4ue/aKxMdYHT8IY9oZ/Id71/MV
	gEQi8rIPS2AAVe0jYd11TkALTa4Y/lg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=liQllOWN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DDBD418A6;
	Fri, 18 Dec 2026 19:49:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A5B1F000D9;
	Fri, 18 Dec 2026 19:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623394;
	bh=CjTAhQ9WOFWXRMnGdzPUxZO0Zzwqsr6UiEH83d2w8jI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=liQllOWN+4VUX1czU7UtdGtOrCLGnxvC6f+5ppdHgkjNiMibXRhpBB/WEnQ/w6hYg
	 F4lqTA8432IQxoVSPjhjMYlbg5J75A7+ysfJ2m3INeFlBglLfy1tl0FWvFIRnkg65Q
	 UhkuA+/CklvAv1l4kaZZstMZVOZeYS5VtvMjVSdN/x5CFf1owmXLpL2EnPHzOCXh4C
	 wfHcvTf4QcP+DbuXkn4o2/fbX/XkbRcBmVd/wpJ36ShoOoupaqVAjXfrRoZI+wyV1J
	 ltEudqhYKRX0XxPM+svqfcqV89fGRpUAZpjS002B5hRCU3geLhdvBjzDA42udGk5Dj
	 Tntg/o5KtwLLA==
Message-ID: <sashiko-outbox-278577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 33/83] splice: read into the private pipe when
 filling a pipe from a file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, =?utf-8?b?QWhlbGVuaWEgWmllbWlhxYRza2E=?= <nabijaczleweli@nabijaczleweli.xyz>, "Kir
 Kolyshkin" <kolyshkin@gmail.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:49:53 +0000
X-Rspamd-Queue-Id: 712DD80012
X-Stat-Signature: pn7gx9ptb89s4juqxw4j8fackbw155u1
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797623395-852013
X-HE-Meta: U2FsdGVkX1/wubcIjjunDvHOGtFA3ESlqieMxTFv1YtzLMIxSaPsPShhZPMCMVnaVwamJ05/yyWsge+AHHpmIgHGJs4+jEvCp5e1gQD3+INAlAZE9+4tvJSRLkT7QKBiZIB0UFD81OauxVSjnmgnYjY2P28eI5ykCMTzAGD3PAia+raIFIMAWrXhcZk5OK3divpS07Q/niKbiebAdYuS7FK5ogaf8NMobUSgBgPMmRTai9t8s/G96OX0GJjyZbtqcrjZyPpcao+1QGdhY4v2nh3D0aqGaw3gVe9gu27gdw/ogBqKlVOer5h5PXnomcZjI9uci+H4egZ9aRYNZjFaPKYKgDVF86QUEl8d0Mbz4YmRBYGA39ZyKMX965clPM5nbeq4mxlJtcHpBHLLvCuWsn65d9ANGQ6mB0SYcmuXmauDUvhtoM84l6VEFcWCzvuu9670ZDbnjslEpp6RvryC8Wqp3omd2UpYmAM2sJ3lb3r89C7I0UWZ1hS02QB6aoveUREFWRcMWdXTS9iPKEWxJSl046C74FlrKODalx6q643K1JxCcrkIVTOqOs3mzR1J/bIv5zBY/vXnDnovZNvPmmjHWKtNV8RIVdOYRKntGBeT51kPRVxBw0TqciNGhCbtVeg/XG4kmJyBpCcE/+eLxLqeoIIY+zMfwfMQ45LlBy4NeLIL3zDrOBDFrkuazB9SEZ7WCTYE0scBMMel11IvYiYZKv4Y9T8ATc1I6hQl4MHnGJvEatHPRDaMQMakVmGx7OXg1ZyzoiIQFdFSk1Lf3SwsHmZRWxVOraHqxzkzzMs0sdDKK5vA7gSU0TpZIE/56OqAcUmnyEDA3uA9yp/H17LSj1xiVwfAfjMfzB/0KaCrAIxdmsS2aDyJ3IP0R6dRgtryXo0u5Gq6QWBrUMM6XOG4VZ/x3LnDATnE27oWKj6bYoGeMQl3sD6FGqe8HZ5a+aVoS2n7pyCMn+Ir5E+
 f7PdWFYT
 bZrwYClTaV8Rbx6eocq7sS41yN+iiye4/TiqiRSsUxmseAcNIWQMoCVaJimrs0jxY8j2ydcMWppaeVBmt4Kxzw1XqmXigc5kX3tSGffJt8hf6HwGx+l7qC2mh7Gv0tLWI++LlpaLuay2Hl4Z+Lg5tBcIMTAv6NP9BtDypbfU0OE5Bcoo0TzM+ELdcPFV/5VDkWVPT1XQ9AJWGzTP6oFTuHMhi19XPC5AYo8O5TT5+4UCnSbx4iJM/kkyanYcUvII68AX75h0oGsRAkykYdw1ptRgwmkfxwYKofcOH/77ZVwNiue1ZJZqta6Og2TL/x1Ul5swrdK1NZaUtGj3exMo3W27USBWquAJXFROUdvyYC19XKi2cDVL4lcCDK+JIzAPhxivFlxcOyl7FNUF8+XFgcGs/WY4mVYjRd84lXGm79NL1Utv6ho48S1DbtCgL0KkfXmkbhiOunqPAosw9NUePrOxHjGFKXVNYgyR/VCkMLY5WwtKACEOdoZQw3Uii89TWmklgsFkJvWg9SUuGaGl4FzqpUaUnfpIE/xG26t635LxLDqAqJzzqQGpbVD8NfG+ceTQeVIZaNEcKXRAvnV+tM8V18AAnbUb4pl7sOAzzQcha/90kaTZPSy93mMUiTG14D70ZSU9aaQqYf3cFBx3n1V0cQLgPq2Oviz2ooSDaGM7C3tRA18ya9rl++vDl7fuP4DsADMBNhtWHjfZjes3bZJSKVVPyRkPVqzAcX2eHc1DfRG5Pb84sjsCVN12qkI67UTs0CGWLX0pQBEX2sp0d3HEVm5NEToP2l7x1F+Cnlr2jrnA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] splice: PIPE_HOLD_BUFS cap in splice_file_to_pipe() breaks
  /dev/fuse splice
- [High] splice: splice_read_slots() under-reserves /dev/fuse
  scatter-gather write slots
- [Medium] splice: self-triggered PIPE_NOSPACE forces wr_wait spinlock
  on short splices
--

commit ccb501efdcf7557fa0cde20876ea7a650ab2a1c5
Author: Christian Brauner <brauner@kernel.org>

splice: read into the private pipe when filling a pipe from a file

This commit changes splice_file_to_pipe() to reserve pipe slots, drop
the pipe lock while reading into the task's private pipe, and then
reacquire the lock to move the buffers into the destination pipe.

> diff --git a/fs/splice.c b/fs/splice.c
> index e8889b998ea79..41a69cd02ae0b 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -1231,19 +1231,142 @@ static int splice_pipe_to_pipe(struct pipe_inode=
_info *ipipe,

[ ... ]

> +static unsigned int splice_read_slots(struct file *in, size_t len)
>  {
> +	if (splice_reads_fragments(in))
> +		return UINT_MAX;
> +
> +	/* do_splice_read() doesn't read more than this at a time. */
> +	len =3D min_t(size_t, len, MAX_RW_COUNT);
> +	return DIV_ROUND_UP(len + PAGE_SIZE - 1, PAGE_SIZE) + 1;
> +}

[Severity: High]
Does splice_read_slots() under-reserve slots for /dev/fuse scatter-gather
direct I/O writes?

On an O_DIRECT or FOPEN_DIRECT_IO writev() with sub-page iovecs in
distinct user pages (for example, 8 x 512-byte iovecs with max_write of
4096), fuse_get_user_pages() adds one ap->folios[] entry per user page.
fuse_copy_folio() then consumes one pipe buffer per entry plus the header.

With len =3D FUSE_MIN_READ_BUFFER, splice_read_slots() caps pipe->max_usage
to 4 slots even when opipe has 16 free slots.  fuse_copy_fill() then hits
cs->nr_segs >=3D cs->pipe->max_usage and aborts the already-dequeued write
request with -EIO.

[ ... ]

> +	reserved =3D pipe_reserve(opipe, splice_read_slots(in, len));
> +	pipe_unlock(opipe);
> +
> +	max_usage =3D pipe->max_usage;
> +	ret =3D splice_private_pipe_size(pipe, reserved);
>  	if (!ret)
> -		ret =3D do_splice_read(in, offset, opipe, len, flags);
> +		ret =3D do_splice_read(in, offset, pipe, len, flags);
> +	pipe->max_usage =3D max_usage;

[Severity: High]
Can the PIPE_HOLD_BUFS (256-slot) cap in __pipe_reserve() break splice()
from /dev/fuse on pipes enlarged via F_SETPIPE_SZ?

do_splice_read() clamps len to pipe->max_usage << PAGE_SHIFT, at most
256 * PAGE_SIZE (1 MiB on 4 KiB pages) regardless of opipe's size.
fuse_dev_do_read() requires nbytes >=3D headers + max_write, so any daemon
with max_write >=3D 256 * PAGE_SIZE - 80 (e.g. 1 MiB) fails with -EINVAL.

For max_write between 254 * PAGE_SIZE and 256 * PAGE_SIZE - 80, the
nbytes check passes and dequeues a 256-page write request, but 1 header
plus 256 data buffers exceed the 256-slot cap in fuse_copy_fill() or
fuse_ref_folio(), aborting the client request with -EIO.

[ ... ]

> +	if (nr =3D=3D reserved && ret > 0 && (size_t)ret < len)
> +		pipe_set_nospace(opipe);
> +	pipe_end_reserve(opipe);
>  	pipe_unlock(opipe);

[Severity: Medium]
Will setting PIPE_NOSPACE right before pipe_end_reserve() unconditionally
take wr_wait.lock on every short splice when opipe is not full?

On intermediate chunks of a large splice into a pipe larger than
PIPE_HOLD_BUFS, or when a reader drains a slot during do_splice_read(),
pipe_end_reserve() sees !pipe_is_full(opipe), immediately clears the
PIPE_NOSPACE bit just set, and sets PIPE_WAKE_SPACE.

pipe_unlock() then enters __pipe_unlock_wake(), which calls
wake_up_interruptible_poll(&pipe->wr_wait, ...) without a
wq_has_sleeper() check.  That adds two atomic bitops, an smp_mb(), and
spin_lock_irqsave(&opipe->wr_wait.lock) even with zero waiters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D33

