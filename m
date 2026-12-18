Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA30A606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSw6aShQ
Received: by kanga.kvack.org (Postfix)
	id 9B4F46B0629; Fri, 18 Dec 2026 14:55:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 966316B0640; Fri, 18 Dec 2026 14:55:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 881206B0629; Fri, 18 Dec 2026 14:55:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1B0FA6B0629
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:55:55 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 88615160905
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:54 +0000 (UTC)
X-FDA: 85558159428.29.59DD8B8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id C1F44180004
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oSw6aShQ;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623752;
	b=wqtv70j7NMtTUmm08dhNyDVyGYJnsimrdDX/pSche53YKff+88XE9d9v3F1m5IAGhybIEt
	2pCbLjOXX1blYgGRx/4LjBW++DhzM981io7BT1/1D/4UWlV2MHjlIcgCH1cd9mOhHOdajB
	xZjDF0Y1oAb5Ju4eOqm8PUEayHm9EQM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623752;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ig/DziZNb9CFUQgb7wxASxHZrEuxphJo9kqSYuJ6jbQ=;
	b=2V2QvsCmwPTncDISOxXokixpFxyLLpg+n3nHq8dxLLWZfewoClo/1It28os39gfGmRupom
	UmQ6CTuEZoy12iMrxi1uEQuWLO003gO7ZoRuo0MZDEkYR7ZRtbC3QHxU2bPppLTaNHvZg7
	KMx1V4eYv9hBfuoAxbyqXM0aTugw3r8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oSw6aShQ;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 165C8418FE;
	Fri, 18 Dec 2026 19:55:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C27D1F000DC;
	Fri, 18 Dec 2026 19:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623752;
	bh=Ig/DziZNb9CFUQgb7wxASxHZrEuxphJo9kqSYuJ6jbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSw6aShQUbWNWat3KTFqC3DSg1/QmA2+Ixk4UY4WpBiJGrdWCIOjV4gWBxNsEGScK
	 mRAJQ0BfzRz+CmafAOK+r743jrpJRNGr4hJkhBlYo/ijCXNreIJnbC1agiGZMrYmlG
	 L8JpqH5nARsGB36RCBj8aT5hQ3VApAl6S/1MjmxEHleH90CExzXnAJl8ATDk+n9wA1
	 bdGIe4Mf2k8IcmOO1xq2JBWK+JazKGn77MHDwT+KYCncb025gcUnhpMbNDHU/loJ3d
	 9HJuxaO7wsrk3wFrba5EiyKLPEDx0NjOxUKM3rSwgua5OPQCPPad//KqbybQmU2LqQ
	 0nBocdfLwGjjQ==
Message-ID: <sashiko-outbox-278593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 61/83] virtio_console: allocate before the pipe is
 locked in splice_write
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:55:50 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C1F44180004
X-Rspam-User:
X-Stat-Signature: b5wewqqsbo44b6kpm94ce3y51i96uh4e
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623752-905788
X-HE-Meta: U2FsdGVkX19sMCQZBBut+Z4inOCHKi7qOGHdOfVfFJ/5As7noeNt8xmef1Kn7byNFVDqLJG2njAcQ/MWJ6525jET795j/oE2Bg3aSJ1LUAB/AEVDf0sXjiRPnFwlW27uhRgW3kk6nDgmMDCbCIuCe70l5RRdKv+zJO5x0uEmYUwfLKDYxLH4mTWTHlIo9WE/GTWto8vK+mvw2FJdjGAUXaJUMwnpAHOF7+I4kdiTIlohyfpvj/l92KVfkAo8uHkxwtQPIfDQAneahYCBM1ozaJoWCLegvOeObBiOtpYOfKy+YkIrwto7pMY23KmtxsiygH7RB4VB3WUjevgkRxVu+/SJom5Jkh18gmgO1SGZLWP4vWmyODQRQviKXr3c9Toe5jLc1B1cflFcCc22oshpfBBE+e3raAozri9+bvADQs14V3bSfpxqvdO4AZSyAiUu2vk58mrluvlWn52SniwwPEGatC8yt01j3FzOiKnUXWPPLhxArl+FcMMqURS6s5dKXU8UVOEnBE+cloT2DosnimsASjNWkVuSdZR6S0I/9ILacYWJ8ugojYsYjGCWxwvIvtL+wx2zAB9a4vJsKMSgb0d4N3tUH7m0uAYxk+WnIqrYdpQEfquH/+wkHgU4xQDuVnHkWn5NwofOfoFh7zjv1vLJfxzTRlhseMJyNNWractE9Ucy1Mpsz2x1NyenGQOs6ExeA72C5MRshoQXDUD3hgzhO3ZatsTwEr95DAPd/Bz2QVzAttBSTko0DqJIdbAgFmCdrj4+K8+kwp4dGQTUXIow+4nb8DVacRdaOZ6nfIedvQPo0888irQACsqkdmqnQhvDDMHKlSyawqdTuvos3OeOwsS0G8ongko2PAlWYI9sRnwmY3oEd5iTFC+QjbB9zqZoyXSIr5ab6xUojaS1xOB+PuGxn3/r7HjYqO2xnFO659jA1PxcY6xQjjPZVYSofte2WaYe6oRbIAaRTB4
 v3fnNwAQ
 xQikR6SMB1UcgDO3bH5H6QQXJSQZwMnaqCVgxCLN50TJI9TVFpFkTTfd5PfWdqbY0E7Cb541DEg8k+UBcTYRgrhRa2cIC+UHv9afpa+CgDFaZyLkYtifPe+MI5kA89EmJwCFbu8lCrQNwaAxTBwi8JHf3ctgl4Sgwg0WebF4Lhmng9UlvFx2+1/beJSl2quXNHEWL63MhZupqt6z2kWPG/CXPGRJIGWONY1hEAwXEdRjb9kXX7EnOduKXasJDsVempA91BDj0Egkz5nVNDTNSm2VeT1//8/pmDFZg9P3/E1PxbUAZgKnCh7syWmBMi2ptbtouY8LRxAYV9ykl3Y8JVw9R0B9QXtc+bSzgO2AjKc/h6YFk+aoHWHmufU74sFHn3n3Bbsu47DCOFFpPoPRJOsvTNv7Sr6oGJYmPfOZbfP8wE/cE43xmDX/r1A3DCE3JZM8N8Vg2XfSR5n+41QfYR3/Vxdainl5E0azi8ZdwHdZp7Q1Dib3Gi4S3tPLJcGANOvQh3Awx/9XasQeOaOu4sVK6T8lit7QRy7YyEjPbQEWpI2pLoWnBJZmqRZI1TE+MjZ0vP04Fsm+iWdBfRmqNjNrq56poiOncjNvWaYl9k0RO8lSCNmA9yvLTFZ6Lr69M5mqR0qXMuXqZlPlJpCfxnk1x7t/XHVo4Xc9gIHwsK3d/OM3Yz4/CpPRwu+V/QFnyemveaZI0FxKR1lIrsL6SY67A0iVe0JVctI+iPZlYmn6NBR3pugVHtWsEoi3LFT9LBd1F2Ajtc9y5ArqviQczXMIaQpgRrpXAekI+ZCVeQExANv1C8/8vmxxbLqnhaHAS6g/6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] virtio_console: missing sg_mark_end() in
  port_fops_splice_write()
- [Medium] virtio_console: unbounded eager page pre-allocation in
  port_fops_splice_write()
--

commit ae1cc17dd503f486b90e6f7e1c5ffd4571f41f4f
Author: Christian Brauner <brauner@kernel.org>

virtio_console: allocate before the pipe is locked in splice_write

This commit moves the port_buffer and page allocations in
port_fops_splice_write() ahead of pipe_lock(), pre-allocating a page for
each pipe buffer currently in the pipe and freeing unused pages after
pipe_unlock().

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 36588f8cefd89..20a5d309d8972 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c

[ ... ]

> @@ -956,36 +955,49 @@ static ssize_t port_fops_splice_write(struct pipe_i=
node_info *pipe,
>  	if (ret < 0)
>  		return ret;
> =20
> -	pipe_lock(pipe);
> -	ret =3D 0;
> -	if (pipe_is_empty(pipe))
> -		goto error_out;
> -
> -	occupancy =3D pipe_buf_usage(pipe);
> +	/*
> +	 * Allocate a page for each buffer that is in the pipe now, without the
> +	 * pipe lock.
> +	 */
> +	occupancy =3D pipe_buf_usage_lockless(pipe);
> +	if (!occupancy)
> +		return 0;
>  	buf =3D alloc_buf(port->portdev->vdev, 0, occupancy, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +	sg_init_table(buf->sg, occupancy);
> +	for (n =3D 0; n < occupancy; n++) {
> +		struct page *page =3D alloc_page(GFP_KERNEL);
> =20
> -	if (!buf) {
> +		if (!page)
> +			break;
> +		sg_set_page(&buf->sg[n], page, 0, 0);
> +	}

[Severity: Medium]
Can pre-allocating occupancy pages without bounding by len cause quadratic
allocation churn?

Draining a 256-page pipe in 4 KiB splice() calls now allocates and
immediately frees tens of thousands of unused pages instead of allocating
pages lazily in pipe_to_sg().

Using plain GFP_KERNEL after the first page can also stall in direct
reclaim or invoke OOM instead of falling back to a partial splice.

Concurrent callers on the same pipe can also each allocate occupancy
uncharged pages outside pipe_lock() while waiting on the lock.

Bounding the pre-allocation by len (and a batch cap) and using
__GFP_NORETRY | __GFP_NOWARN for n > 0 would avoid these regressions.

>  	if (!n) {
>  		ret =3D -ENOMEM;
> -		goto error_out;
> +		goto out_free;
>  	}
> =20
>  	sgl.n =3D 0;
>  	sgl.len =3D 0;
> -	sgl.size =3D occupancy;
> +	sgl.size =3D n;
>  	sgl.sg =3D buf->sg;
> -	sg_init_table(sgl.sg, sgl.size);
> -	ret =3D __splice_from_pipe(pipe, &sd, pipe_to_sg);
> -	pipe_unlock(pipe);
> =20
> -	if (likely(ret > 0))
> -		ret =3D __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);
> -	else
> -		free_buf(buf, true);
> +	pipe_lock(pipe);
> +	if (!pipe_is_empty(pipe))
> +		ret =3D __splice_from_pipe(pipe, &sd, pipe_to_sg);
> +	pipe_unlock(pipe);
> =20
> -	return ret;
> +	/* The pages it didn't need. */
> +	for (n =3D sgl.n; n < sgl.size; n++) {
> +		put_page(sg_page(&buf->sg[n]));
> +		sg_assign_page(&buf->sg[n], NULL);
> +	}
> =20
> -error_out:
> -	pipe_unlock(pipe);
> +	if (likely(ret > 0))
> +		return __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);

[Severity: High]
Does buf->sg need sg_mark_end(&buf->sg[sgl.n - 1]) before __send_to_port()?

sg_init_table(buf->sg, occupancy) places SG_END at occupancy - 1, and
sg_assign_page() preserves that marker.  If alloc_page() fails partway or a
concurrent reader drains the pipe before pipe_lock(), sgl.n is smaller than
occupancy and the trailing entries hold NULL pages before SG_END.

__send_to_port() passes buf->sg and sgl.n to virtqueue_add_outbuf().
virtqueue_add_split() and virtqueue_add_packed() size indirect descriptors
and num_free checks from sgl.n, but walk with sg_next() until SG_END,
mapping NULL pages in vring_map_one_sg() and overflowing the descriptors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D61

