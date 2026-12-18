Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5A6C606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5VKOFYp
Received: by kanga.kvack.org (Postfix)
	id B99FF6B0608; Fri, 18 Dec 2026 15:02:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B71C56B0621; Fri, 18 Dec 2026 15:02:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAEA66B0625; Fri, 18 Dec 2026 15:02:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7E8F86B0608
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:02:22 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E3C201C43A7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:02:21 +0000 (UTC)
X-FDA: 85558175682.02.4B42267
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 16D1B10001D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:02:19 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X5VKOFYp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624140;
	b=QhNJrptITNcOBAu8YflUnNWTwpR5ieFQ17uAoRJ1BcZsCSq6D3uRSjjtjkJCZRcW6Ke82X
	Lm4NyJDnPXFKwwzi1MHzbsV3SjUnAa1zQGsjWzz1pgZgBH4kYUUu+dR32tLdaGGxJ1oRa0
	SRMkjcwFwmfKTpeqml3IaNy65m0NDRw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624140;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QAN8FNcVtHrUvYzHFFhSg4DAJjD7YDnjY+NNT8/4SPg=;
	b=DBCp5XaNwhYFDHx0047/0/Yxj52WdHWp/WCUAapTKX9h1pxIpeTWRT2/Cw6lpMSUhsCidv
	F3WAgjTLHvUaczv6y9Erdw2pXMWsilufYlE0AqBkFOa6XqcTFOI81pubi7JcpdVeG+KLnh
	N4pvA89O69fSzY1kyiziYoh/fNBs/dc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X5VKOFYp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8BFDA61212;
	Fri, 18 Dec 2026 20:02:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3F41F000DA;
	Fri, 18 Dec 2026 20:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624139;
	bh=QAN8FNcVtHrUvYzHFFhSg4DAJjD7YDnjY+NNT8/4SPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X5VKOFYphEFFMBI5ni7s68Zrx6hYq2yhzSeLPqx8QGyEw0zAfgUMz5Yb0lLOV8/00
	 PcCMPeZmdIpoptvDI9Xnoofzu/YAi1PxbQJGPzdcxQsafinI+SSCe9qs112DL2glEF
	 ut38X9ufJiiM/agY58mHIbrpdQ6wHiAEJ/Hxhnpxh6Fr0DHQQwV5mxAldqD5enmIpY
	 BdIFeiXvJfqd2Gle3ruWcDRsEm7gN+jEOOv5nyj+mbMm2miaR/JyTPow+Iw2bYk8GM
	 ltTKitEMkRLi06R4PWQFvrTvSDHRYBuyO3I2IsSsrRzzlmaUMJuqVHV59rfOqrFahw
	 5kpim18GcpRww==
Message-ID: <sashiko-outbox-278606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 65/83] pipe: bound how many buffers one lock hold
 walks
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-65-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-65-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:02:18 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 16D1B10001D
X-Stat-Signature: hnwqq31iybk4g174rdesyz1ctoopdqnq
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624139-840148
X-HE-Meta: U2FsdGVkX18t2QAb3fK6Yppwmg8P5Poz4qJw75t7J+EiM1x1vZPgTrfDJRHZRN48ECoGKpzZLyE4SPDPWFvSzGlL0Sgax4+8uWWdWjkS7shojG/7NMze/ZymBTz9zzJhvD5LYg2a+GYNfMJ6o2lZCYCAc2DtrZkwFDbqIKw0/tU8pJEETGMp+v9PciDsKatsv05bMFXgGdQFxUjM6GlGjp9gP9WolBxgAlZkyci3+Kw7oTjncmexk+3V3FpPLdL3mLFrmYxpPjoEk37YaZ0O0IjgP+ZM/rc1Shn8kNMOVqAbz2H6h6Wxgv8BSONet8OFgps9ZKJis6SrfUN127MxiiGYXbgwULsCQO8bNc6hjmAe0UW096ii2norXM2BVl/r6YUpo+19ygkJzrdDAQifULCPbCGUgpeiSbFLcAcJmKC5BMlxvHPhkwZ0pnQDrZZBLMUlzhCK5r8B5oMUYO9mB4hvLh+Hg9eIKpX7INbMJ1gwvnaYIfxuH0Q7BH66TM+mTpZAt6T9eB4YvD/j7r1qj+bsVg+NBR0ZYyakZdRs015k+16VcFmwm2tggD4PoieXIzmp6fkhMddFtO/35/dHtrYm82Nsqod9qn4j4RJDlGBbC+zNprtoIo1mUnYia1WYSqY71NWkZ+1HybBR3r8gvvnn5mLdjbyzofxYH5oQhPzuyBwii4wLuBqajPp3gmKccpW6AZVEM/yTK+5OCwJmtTQCXGI4VEa5t34km74VTgzsX7KmWSDsiaV7Jy1KSMed7Q58EqDE52Cs3R5eXXfGz6P9U81dKXPb6Y5g4pCEEV5ZiZvjwDcsUnPa1WRGCwSqdLXfQqeaRJxd8CO/lJoDfmf+EIU7BLZclnG7wfytSLs3uKpL1SMo88m2bPCCDqKtwBQQ8StD3S0UEWIeNBDdW7KJAi0yIrBa7DLxswshGn156W7pB/JzAFJwZu9nnQyN5axdDraSYP6in3NvEsu
 6Wk3bH1f
 ToVmnjh56Yi9Q7Lu5pqiMwWRcAplx2AhJwGap0kLw3+ugvNHaKZ9RuAOxsGayh/ZXpoQOFaaof/Z8e/6JcTOHLyjnKtjLGUeugCaRyX2TZklMqeSTQ6/e1NZCcujCGJzm7hlRSxYijLTeUVvpXkNzh6aCtXW/kB27OEoKRIUHq1EvhA5QV+7wI6I3pbpfTW4bw1pdjLuZEsPPvShfxaJeHbg+BIEBCaMAvLXtBEG0Zt1VKwQYwCnJPou7W+rKo7QcuxEnwD9XBM/dsL1WG7HgzCIywqsYgCZlcivmEm7HwESk337p6Hyljw8fIC+mXbUcNT4uy6C58i0mnbmR5Qh3HuHraVdwGep2T60H9/wSMYrMuTLbRg5lybDhVf+EVodZ15KkyNFtSmD+T0J4HTX/oVzpluEghcDw2s/T1j0V9uuKGC0KiKh31LBh/Faes4xg8jRFzzgFvDNqWHLBjj05xajAvG7vuWmuuCMb1duZh33BGYl2pXw9rOxz0TlEz/GmXVngh9mWPvqtsL0hhPIDVC/eFfjYhJyfhd+SfOCp6YEQ+E7VYfEZ+NGSpv7pWihlxlDPgazPpOFb0UwAIKZ/5SvSMFl/f6+ERxNfWjFbWLaLMqwIc1yfn0wGeohR0FznXm9was60Qd2IagWb2ccPIvH82cJJaKJ/SpXwetrk1Zug3O8CDX9bl8uOZoX3OBMUjzCkyLzMoNTt+1j10x/4/jwZDIflqksMcq6XWLX65fmtydvcC/e2c/FpcavaIQvpqFQcNiW68fwpT2Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] splice: splice_pipe_to_pipe() and link_pipe() cap bytes
  instead of buffers
- [Medium] pipe: anon_pipe_read() and vmsplice_feed_user() lack buffer
  release bounds
- [Medium] splice: wakeup and lock churn every 32 buffers on >128 KiB
  pipes
--

commit 59b52c35774e21f94d1e090d85e5badc3256363a
Author: Christian Brauner <brauner@kernel.org>

pipe: bound how many buffers one lock hold walks

This commit bounds the number of pipe buffers walked or released under a
single pipe lock hold by introducing PIPE_HOLD_RELEASE for splice out of
a pipe and capping tee() and pipe-to-pipe splice() length to
PIPE_HOLD_BUFS pages.

> diff --git a/fs/pipe.h b/fs/pipe.h
> index 5022207025e15..d06313f9399f8 100644
> --- a/fs/pipe.h
> +++ b/fs/pipe.h
> @@ -109,8 +109,10 @@ void pipe_wake_writers(struct pipe_inode_info *pipe);
> =20
>  /* The maximum that is copied under one lock hold, on every page size. */
>  #define PIPE_HOLD_BYTES	SZ_64K
> -
> -/* The maximum number of slots that a reservation takes. */
> +/*
> + * The maximum number of buffers that one lock hold walks and that it re=
leases.
> + */
>  #define PIPE_HOLD_BUFS		256
> +#define PIPE_HOLD_RELEASE	32

[Severity: Medium]
Do anon_pipe_read() and vmsplice_feed_user() also need to bound buffers
walked and released?

Both fast paths only check rd.ret < PIPE_HOLD_BYTES or
sd->num_spliced < PIPE_HOLD_BYTES before switching to the unlocked claim
path.  A pipe populated via vmsplice() with 1-byte non-mergeable buffers
fits up to 65536 slots within 64 KiB, so a single lock hold can still
call pipe_buf_release() on up to 256 buffers for an unprivileged user
and up to 65536 with CAP_SYS_RESOURCE, defeating PIPE_HOLD_RELEASE and
PIPE_HOLD_BUFS.

> diff --git a/fs/splice.c b/fs/splice.c
> index 6bba25a0968d9..279534f9e4d1e 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -400,12 +404,36 @@ static bool __pipe_consume_claimed(struct pipe_inod=
e_info *pipe, size_t bytes)
>  		pipe_buf_release(pipe, buf);
>  		pipe->tail =3D ++tail;
>  		/* The private pipe of a task isn't locked and has no writers. */
> -		if (!pipe_is_private(pipe))
> -			made_space =3D true;
> +		if (pipe_is_private(pipe))
> +			continue;
> +		made_space =3D true;
> +		if (++released =3D=3D PIPE_HOLD_RELEASE && bytes) {
> +			pipe_unlock(pipe);
> +			wakeup_pipe_writers(pipe);
> +			pipe_lock(pipe);
> +			released =3D 0;
> +			made_space =3D false;
> +		}
>  	}
>  	return made_space;
>  }
> =20
> +/*
> + * Returns the end of what one lock hold feeds. That's PIPE_HOLD_RELEASE=
 buffers
> + * from @tail, up to where the splice ends. The private pipe of a task i=
sn't
> + * locked and is fed in one go.
> + */
> +static inline unsigned int splice_feed_end(const struct pipe_inode_info =
*pipe,
> +					   const struct splice_desc *sd,
> +					   unsigned int tail)
> +{
> +	unsigned int nr =3D pipe_occupancy(sd->end, tail);
> +
> +	if (!pipe_is_private(pipe))
> +		nr =3D min(nr, PIPE_HOLD_RELEASE);
> +	return tail + nr;
> +}

[ ... ]

> @@ -475,6 +503,15 @@ static int splice_from_pipe_feed(struct pipe_inode_i=
nfo *pipe, struct splice_des
>  			return 0;
>  	}
> =20
> +	/*
> +	 * The splice takes more than one lock hold feeds. Let other tasks at
> +	 * the pipe before splice_from_pipe_next() looks at it again.
> +	 */
> +	if (unlikely(!pipe_empty(sd->end, head))) {
> +		splice_unlock(pipe, sd);
> +		pipe_lock(pipe);
> +	}
> +
>  	return 1;
>  }

[Severity: Medium]
Can dropping the lock and waking writers every 32 buffers cause
significant lock and wakeup churn on non-private pipes larger than
128 KiB?

For a standard unprivileged 1 MiB (256-slot) pipe drained through
iter_file_splice_write() or __splice_from_pipe(), a single batch now
performs 8 unlock/wakeup/relock cycles instead of 1 (file-to-file
sendfile() avoids this only because it uses a private pipe).  Unlike
anon_pipe_consume(), which gates writer wakeups on was_full &&
pipe_read_made_space(pipe), these paths also call wakeup_pipe_writers()
unconditionally even when the pipe was never full, amplifying
wr_wait.lock traffic, EPOLLOUT/SIGIO notifications, and contention right
before the consumer reacquires the pipe lock for the remaining buffers.

[ ... ]

> @@ -2139,6 +2176,11 @@ static int splice_pipe_to_pipe(struct pipe_inode_i=
nfo *ipipe,
>  	int ret =3D 0;
>  	bool input_wakeup =3D false;
> =20
> +	/*
> +	 * Both pipes stay locked for all of it so we only move this much per
> +	 * call.
> +	 */
> +	len =3D min_t(size_t, len, PIPE_HOLD_BUFS * PAGE_SIZE);
> =20
>  retry:
>  	ret =3D splice_lock_pipes(ipipe, opipe, flags);
> @@ -2252,6 +2294,11 @@ static ssize_t link_pipe(struct pipe_inode_info *i=
pipe,
>  	unsigned int i_tail, o_tail;
>  	ssize_t ret =3D 0;
> =20
> +	/*
> +	 * Both pipes stay locked for all of it so we only move this much per
> +	 * call.
> +	 */
> +	len =3D min_t(size_t, len, PIPE_HOLD_BUFS * PAGE_SIZE);
>  retry:
>  	ret =3D splice_lock_pipes(ipipe, opipe, flags);
>  	if (ret)

[Severity: Medium]
Should splice_pipe_to_pipe() and link_pipe() bound buffer iterations
instead of bytes?

Capping len to PIPE_HOLD_BUFS * PAGE_SIZE still lets both loops walk up
to 65536 sub-page non-mergeable buffers (such as O_DIRECT packet writes
or 1-byte vmsplice() iovecs) under a single pipe_double_lock(), and
link_pipe() does a pipe_buf_get() on every one of them.  On an unaligned
stream like a 1-byte buffer followed by 256 full-page buffers, the byte
cap also makes splice_pipe_to_pipe() split the 257th buffer and clear
PIPE_BUF_FLAG_CAN_MERGE instead of stopping cleanly after PIPE_HOLD_BUFS
whole buffers.  Counting buffers in the loop would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D65

