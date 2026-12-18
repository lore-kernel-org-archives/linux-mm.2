Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7024D606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjt6Fihd
Received: by kanga.kvack.org (Postfix)
	id 2CF726B0660; Fri, 18 Dec 2026 14:52:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A5F06B066D; Fri, 18 Dec 2026 14:52:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 195956B0670; Fri, 18 Dec 2026 14:52:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E1F736B0660
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:52:09 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4D991C09D0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:52:09 +0000 (UTC)
X-FDA: 85558149978.11.B3DB5BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9A0128000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:52:07 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fjt6Fihd;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623527;
	b=oWWLHg1uCtZ97aeI+KvIFywAZsW1CSg5mo42eXd/DsI8xaGpBI5TsMk/8o1SQ1sp9rrUFQ
	OF6O2UfG5ODvvpEUM5QItUSJwQ2np+YdEwZ1k9E9OoSYMCYVNDX1XvT+uz8AdrjCk1o6Yh
	hZmRYZ1Xe+vfwqOx1RLQftt/JuFmbSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623527;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yjAWRws6yycnCF0vpwAMk/BZel5XomWPXIRsubuLRmI=;
	b=fBxu6ProGysOeIfqUA9rtRI1fGfVcSLmJQP1CNo5niZlKpRsVpKQHuxHI/SVku5NWcT6Bq
	58iI7I4s7FS+TFCHrekX51DHBptj7/gbEqwU5O4M2lvvcvvI1slv+CFDae8JTjWrGrl0xu
	PS5gJ5FoI71USRsX5x2YkeAgtjat8dQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fjt6Fihd;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F971600F9;
	Fri, 18 Dec 2026 19:52:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4A71F000D9;
	Fri, 18 Dec 2026 19:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623527;
	bh=yjAWRws6yycnCF0vpwAMk/BZel5XomWPXIRsubuLRmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fjt6Fihdg8s2NG0M83D4UCBoDw9p3CPwi6XHQjG8YA74gynBRi53C7fMgCqclgF6r
	 D8unJ7wPWMxA1O9CWCv/FNe5tsB7I8fqc0xdCkSOzjymhUDL/G3HuMkREb6Xh8ELgn
	 OvMNzFLs3DP7OvRfxhPXbC4ZMhpOkYG5GYgY8k16yRTzB0zjslhb3X/CZvNBMff22Z
	 XCoLkR60Ygu5cNe/hN0cHxAPCsIKUwHmO7vNJgdOE763pUkQfp6RWiaUroAHfdcUpb
	 wwKSUfBUOT0EWDUaI91X6BpBeswQtdbaL7PMPWRUF+JFqxUDjZ5A3L6UD5NJOEFOI2
	 +a5RpmrnaAv6Q==
Message-ID: <sashiko-outbox-278582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 57/83] pipe: allocate the ring of F_SETPIPE_SZ
 without the pipe lock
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:52:05 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9A0128000C
X-Rspam-User:
X-Stat-Signature: pqzr77e33huu5t3q8xp1ttggo4xxyox1
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623527-443614
X-HE-Meta: U2FsdGVkX1+6c57NZ2LKmgjw/9xkSnzJH5unpRi+ihMrzbw4FnlhqMT3Q0XCI/nqj06FdAzaGSamRwrrU9BkALTRsDtYH69nJX0FRbfS979W3z1o3DVgZ/rdDaifQXCpAHafmYJx4IOIrou1l3wCm5S/o257NSi7dzpHbVrPG6wDL8Syr8uOhnJwcVvMC0V3Z94Tt7LwZeFwnf52bzj0WL+ogTUBSKDWHPjxr9tIjHaYGnys6nWM7p7gcfXCfWFVO260avNsw1xlWPkNP19biOyQbWXHFpXok05GROxGyrIT/Bxcy6dSxfAIqM7vjhAmBLkveH1VopHnKhItJd6lei/pJ/6DN9TlMegThc8CVuO8i84unah3DwPOGhHld/TcvA1M259cfJ6PecZGyDtayliRaFFoiL8NYaWsuwRKCX5ndyNvD+PqbOQoahYVds0XRXF3XQUgyMw85v+2w7daEMAWnkENwUzBlcj35DQfBX5OKbREpuOQ3aLg5gEXXmUXntpn7PB85D+1/hK4iCGKpMlsW5yX4gd+EiRU1GIYIm0OY9l/blr5Zyotw4Y3cSNdQZemAxXJgRgaiSfLHnvCXaXrROCE0oeBV3lSLMpLdqpTbcKmPKJPVHSbFbGTO+e3ZnQIEdZdHvf0c+BGnpO2FK7x1TXmwFxUHNOPxWJiQJSsjba89FUpDuai6s3QQfPvijfEkAFFobAR7s53Z0PcMXZgykSl5MO5VqqvlldtTcfeu1lQiycm0Qjr22WdaUt0fhpPVPbCIKcC0YaL+oOTveRuXPY8k/yDxZVSS4bY/P0qtzoHN88W3PTIr1ubU02PBksZg2+MqTez4+rpgh9puosob9wO6knhcOKQedrmdoBx8S9zlCtck3TWeBEsRWBay+gq4osuRLldpiQUqJhmH2333P9CWAEVwaL6DtN9JR3EcoZP9oJvjndFsXmZbaJ4ExVsDifeY6ILaPEosop
 HdsOS0hs
 mNIwlfFIfpz0GTfO0wzElBiyHZKMJVb3+jcsJ6O3C1ok9/8yczawBsDmu/3/0bIE7KHSsZEIrWxH/+lPBFUd6GhVTfoBlda9lQxE3cLwCoE6Bt+NTpa6zDRHEWNAmgmHwBPETVaPhdRsnY3SDxcGsf6o2K4C4EuuWvMOeU9l66wFUYeGIBbEJcR6F5Shb9FvYs5GqxsaDfMjqRn2OiSAlVzIQJyW6m7PGRzT+0uzQHXod9GWFjq/n7d2qEdjAhrt1CBUOqdYl1mLVyW3/h3zPs/h0bqp/CPeKjXJWM569lnREFAB2UeRWAIZy2z7e/KnkQpsgz2mem5ppwzc5qDv+Vailvpw4NMBWQXXL2bCEZs/J7GPYeAlTadlGGoTXKqwLUTnUrb3Tr2B/90z6ht1x99PRxzUaZqlgDchVfsEplDsuuOk4LXPJLWThjxGZFQ0/yfVvR1bAp2L0QdrqYdXKFk611XS73uN2Oa/+EX7hj/yXEa60vAbUeutKV25dhxPdxMb338OEqJPLH144/ty3AW8Oo6OPJbjD0YkF3rZIRRHiNxZA12MW4ODhZTgOL0YN1LuBedIFBX/+vhU9+hHbdMkLEAY+87PeVDcavL1dTPKJ0LU84Szpr4EDvK1o3vJjnF5BjIwQnGwEeYTL8ZRStVx93v4iRWo/RIaZ7PqDv1vk79uoFR1HQHMRFezWzBTFQoBgZ+yNFYqbO8+YRHNaXb10N62WknJYi/M7EkX0c+GU7wekJFP5d/kiTf2UjqOn9YLLJ2+v0866/R5JzgWW0oni5LNQSLeSV8/4oQwNXioYn8IWHxBoC6YBIPYItX93yaFX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: pipe_resize_ring() skips -EBUSY check on NULL-ring
  probe pass
--

commit 2a74b9220070de954edbb80600b6ce5bdd3588e0
Author: Christian Brauner <brauner@kernel.org>

pipe: allocate the ring of F_SETPIPE_SZ without the pipe lock

This commit changes F_SETPIPE_SZ to check whether a resize is allowed under
the pipe lock, drop the lock to allocate the new pipe_buffer ring, and
re-check before installing it.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 347524ae012a4..b0dc3e2360e6e 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -2363,25 +2363,33 @@ unsigned int round_pipe_size(unsigned int size)

[ ... ]

>  /*
> - * Resize the pipe ring to a number of slots.
> + * Resize the pipe ring to a number of slots, with a ring of that many f=
rom
> + * pipe_alloc_ring() in *@ring. On success *@ring is the old ring, which=
 the
> + * caller frees once the pipe is unlocked. Without a ring it returns 0 i=
f the
> + * size is possible and the caller allocates it without the pipe lock.
>   *
>   * Note the pipe can be reduced in capacity, but only if the current
>   * occupancy and what is reserved don't exceed nr_slots; if they do, EBU=
SY
>   * will be returned instead.
>   */
> -int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
> +int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
> +		     struct pipe_buffer **ring)
>  {
> -	struct pipe_buffer *bufs;
> +	struct pipe_buffer *bufs =3D *ring;
>  	unsigned int head, tail, mask, n;
> =20
>  	/* nr_slots larger than limits of pipe->{head,tail} */
>  	if (unlikely(nr_slots > (pipe_index_t)-1u))
>  		return -EINVAL;
> -
> -	bufs =3D kzalloc_objs(*bufs, nr_slots, GFP_KERNEL_ACCOUNT | __GFP_NOWAR=
N);
> -	if (unlikely(!bufs))
> -		return -ENOMEM;
> +	if (!bufs)
> +		return 0;
> =20
>  	spin_lock_irq(&pipe->rd_wait.lock);
>  	mask =3D pipe->ring_size - 1;
> @@ -2391,7 +2399,6 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, =
unsigned int nr_slots)
>  	n =3D pipe_occupancy(head, tail);
>  	if (nr_slots < n + pipe->reserved) {
>  		spin_unlock_irq(&pipe->rd_wait.lock);
> -		kfree(bufs);
>  		return -EBUSY;
>  	}

[Severity: Medium]
Should the !bufs early return come after the nr_slots < n + pipe->reserved
check?

When F_SETPIPE_SZ tries to shrink a pipe whose occupancy plus reserved slots
already exceeds nr_slots, returning 0 on the NULL-ring probe skips the -EBU=
SY
check.

pipe_fcntl() then drops the pipe lock, allocates and memcg-charges a ring
(which can stall under memory.high or fail with -ENOMEM instead of -EBUSY),
re-locks the pipe, and runs pipe_shrink_wait() and pipe_set_size() again on=
ly
to fail with -EBUSY and free the ring.

Moving the !bufs return after the occupancy check (dropping rd_wait.lock)
would reject already-busy shrinks on the first pass and match the comment
above pipe_resize_ring().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D57

