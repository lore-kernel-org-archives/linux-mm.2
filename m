Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E614606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuY8k4iA
Received: by kanga.kvack.org (Postfix)
	id 2B0036B0628; Fri, 18 Dec 2026 14:55:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 260936B0629; Fri, 18 Dec 2026 14:55:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19EF26B062B; Fri, 18 Dec 2026 14:55:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD5726B0628
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:55:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 44A338098C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:53 +0000 (UTC)
X-FDA: 85558159386.01.EAFED7C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 7EE76A0011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YuY8k4iA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623751;
	b=egnp7ID/yHUDmrb1u3L1ejTxSqFSAg4/jcje7GhwjAsYkR53cUT6nVfZvK+3WTZ+nJNaC6
	6/vtEPKZ1sLWT6cqHl5nZe/182MuC08F+iJyurqT8InvKMAGUKbCMwsOVKta8myT+7jN7q
	DkYtU2LQwQcjwQ7h8FoHaIqsGQtUYI8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623751;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZrVhg7xOErpfd12ghpzcjxWDbFkT7+mNF1JWumeP4Pc=;
	b=l9lNMyEGzKU5OTNJ4K1k1FZalo4b43UK+JFYmkQ84eMXTyumWlqAVkwwxLQAyy+CVTVbyb
	TCk7fBEA+wr83VP4CSuX8+RIEAjAHLNQds2jfLItTjQg0HAiWV8WwonTnC7nD1kHA7DfSx
	KZgJj3GLqJqHca9tUv9O8pSltiFTOJc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YuY8k4iA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C9EE8414F6;
	Fri, 18 Dec 2026 19:55:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16AFB1F000D9;
	Fri, 18 Dec 2026 19:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623750;
	bh=ZrVhg7xOErpfd12ghpzcjxWDbFkT7+mNF1JWumeP4Pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YuY8k4iAEQq4k4LkRqQRPc6swySoNDKcPIddXVsluJsTZyIvZr7nNFS5AMz3p6FGE
	 11chZaNec11rcrCCrRz/kOSdssG7BWOQimLVKbJacrLL4AO1foPGg/QtsruD/B9dL/
	 dYwjpMGn1P/kgfFnmxboHANZUOc8Cxt69ZWVUQ6PUBqT0IniPCez0G3sK/GDa+urHJ
	 mrMW/hwMLMDIgl7rlrJ3Glb5Z9vvCdcDzdLv9NTkz8YzSslyfhrm68oUPKeNtXd4ld
	 u4yNmvpNX5xxwnIOoV7FXt0safKt7hdVhCCcpSVOi/UTTovanQe4Ns2b2uOff5REcz
	 SH9NvYQxcZmLQ==
Message-ID: <sashiko-outbox-278592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 59/83] splice: don't grow iter_file_splice_write()'s
 vector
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:55:47 +0000
X-Stat-Signature: uf981fwzw5a113zpndcr66ftnryu68bz
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7EE76A0011
X-HE-Tag: 1797623751-518599
X-HE-Meta: U2FsdGVkX1+H4Q6qizsvTc+rfjftDiBgU5na7opzytcWWku3GH+sseTZr9dGxgms6E50wcLjy2BhQeSqfReqeJ7mSSlrfSE2mea2bJoeGf2/rJpte5paVdbhj5mpJV+Va9QN+FmaeQVtGIXuGgzc1PwmVnh7pW273Ugy1NbmSRSs0Ko9uh0QyspUv9x9Clw6nQbOXOXISdb/D3nhbNFjnYLhM8LrbcmdxMksrrwwsWVORv1HZMcB5lTzFkQcy1wM5t2zNDL4WPR7rodKt+N2THn59Hk5NahGIz0V5CebzuVu6DMtPfUBWvxDPylkkH04lXttAPDQAUpyNUT7Z3L3w0pW3VyT0tiQMa3uL7VasZFIjds6m6RGXjtxPhvzvbjy5J7vCwuBY9wZe84Rkm4fwpEiP95XfznuhUSBIUCFX96wGMJ9/Y2FFAS1vhwDSl2w9sAzh/gQ/rU4KvK8T+U/xQgCbZImxFrXmTeGoHeuopw1oPlrpBY8N9KMQQGHeGsr0R/CH2HV4kWL6koOpbtev47k7O64oyzpY9RU85j2DxWjCSMqlpCTE/v1o8+c/1oV+p30JAFF6WXpvYEWFFY5JtlpAFsQI4LZlCfpW/m3X3f3hWEWpeCduNWhgsu6GVuITpMrruBSMnFTGHMYGGcZf4WDaE9AAnkz0gMJvf7lQAY3X70Euk6AUh4pNPPcNn7XkmD9rpm22LHqklJ5tt8sqqliz5X0txpl+sMZI9s7N18ZbcLbrXOuXrzIzpwfy9Lc9a8zn2frWZ07F4wCEJNfM5Z8C/z43fW6sw0Mwhq1tuLPbu74TV6K/t+P2JxaFgwjZk2klJw/sGX4CUZfXsL1ozL5VhACJVv8Ce9RMYgHNvqpbuirBhAwMMr/Rs0qT05JxxycFSlWpAi+qgGr9QnX19KKzZDO240ufwJSHXvMfMmJdB+6xH+TXknvlBxx1YogNNJgP9C+wAY/ajNXV1Q
 7NwTkEHN
 kXI+q3wB5BF4sPQSUeYblAcWdiRH9PbKZgqsshn69b9a6i9YCa1oJMuCqzlmHxse7ZtdHVg1wqXKwfZOxpqZ4Y9+sD/lhotUKJTt4NCqGr27nUx6A7XeboHg2WlFeugtLquoxFr/HrvsirSPHCqS+k1M++6pG9aK9uZxOK76FbosuXwYsAe7yId6sefOt+Fj1LZWdyNhH2d4QrKu8oXukna2KKV52HsU/3gdADxdUdMv3SGZGCOdc7rZTlUzDl55goVtMU65mvvDKYrGfWBi54RtqYMni9ZmLb6MUvEM5VhQqT1mxDYBiTIWbzxLq/59UCC/u96ag9oKOLjEalKzAvDH07wP/UElrMSGhcE3fcFYAI5YAoU8yQbyKiu5JX6XcRzpL16Ow6Abee3qEhbn286YMqFImNGZlGU5ZOBoJiFwPoaUeh3yZL1g/ARg/zV8G1yV3zIC6oHHUyHyxqgRV3v3eEnUKSEMyWgM1ojMiyVGZ0ZIeJP2dRoGAEcpmVaeI4GbfPFYL50EYzLvRnqIgn4FYb81Z8NqjgnJmUOew1PD3wuuGDSzjZrQ4VwxovM1vqEQQfYng4oDM9mOImVWDnOd9b9qbeoVHb+JfnDI0QivJJPOmZG2gDaHd29reHTEHWhefa8jzkNqTuMxlcj+TDOsDtBjvaQthVra0Le+y6rCCAomCz+jzY7I05kwSQeZA82zK2b475lJRfTYG69YQENkZo+ETG9xvZwE/epW2Rumoza8quOkmK0eFplUy+XGWaPE62GbgiWRM0jj1jgtKjfpxSNFj6rYzqxUePN5nI1DsdDNDb++nxs4DmPLma3TZqRHz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] splice: capping iter_file_splice_write() breaks O_DIRECT and
  kernfs/sysctl
- [Medium] splice: using pipe->ring_size defeats stack fast path on
  private pipes
- [Medium] splice: capping write batch multiplies O_SYNC flushes and
  serializes O_DIRECT
- [Low] pipe: data race on pipe->ring_size between splice write and
  pipe_resize_ring()
--

commit 554f8c0c1fe9b021a39d46f5bd2e49ab5ef8fdc2
Author: Christian Brauner <brauner@kernel.org>

splice: don't grow iter_file_splice_write()'s vector

This commit sizes iter_file_splice_write()'s bio_vec array once before
locking the pipe, using a stack array for default-sized pipes and capping
the allocation at PIPE_HOLD_BUFS buffers instead of growing it under
pipe_lock().

> diff --git a/fs/splice.c b/fs/splice.c
> index 20ada9fe63104..8f3120d6f9d80 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -734,16 +734,25 @@ iter_file_splice_write(struct pipe_inode_info *pipe=
, struct file *out,
>  		.pos =3D *ppos,
>  		.u.file =3D out,
>  	};
> -	int nbufs =3D READ_ONCE(pipe->max_usage);
> -	struct bio_vec *array;
> +	/* For a pipe of the usual size. The loop below fills it in. */
> +	struct bio_vec stack[PIPE_DEF_BUFFERS] __uninitialized;
> +	struct bio_vec *array =3D stack;
> +	/* If the pipe grows in the meantime it takes more than one write. */
> +	unsigned int nbufs =3D READ_ONCE(pipe->ring_size);
>  	ssize_t ret;

[Severity: Medium]
Does reading pipe->ring_size here defeat the stack fast path for private
pipes?

Once a task runs splice_file_to_pipe() into a pipe larger than 16 buffers,
splice_private_pipe_size() permanently grows current->splice_pipe->ring_size
up to PIPE_HOLD_BUFS (256) while splice_file_to_pipe() restores max_usage to
16.

Every later do_splice_direct() call (sendfile(), copy_file_range()) caps
each read in do_splice_read() to pipe->max_usage (16 buffers), yet
iter_file_splice_write() will allocate and free a 4 KiB bio_vec array on
every 64 KiB chunk instead of using stack[PIPE_DEF_BUFFERS].  Using
pipe->max_usage when pipe_is_private(pipe) is true would keep direct
splicing on the stack fast path.

[Severity: Low]
Can this lockless READ_ONCE(pipe->ring_size) race with pipe_resize_ring()?

CPU0                              CPU1
iter_file_splice_write()          pipe_fcntl()
  READ_ONCE(pipe->ring_size)        pipe_lock(pipe)
                                    pipe_resize_ring()
                                      pipe->ring_size =3D nr_slots
                                        <-- data race

pipe_resize_ring() updates pipe->ring_size with a plain store under
pipe_lock(pipe), which triggers a KCSAN data race against the unlocked
READ_ONCE() here.  Using WRITE_ONCE(pipe->ring_size, nr_slots) in
pipe_resize_ring() would pair the accesses cleanly.

> =20
>  	if (!out->f_op->write_iter)
>  		return -EINVAL;
> =20
> -	array =3D kzalloc_objs(struct bio_vec, nbufs);
> -	if (unlikely(!array))
> -		return -ENOMEM;
> +	if (nbufs > ARRAY_SIZE(stack)) {
> +		/* Only what one lock hold walks. */
> +		nbufs =3D min(nbufs, PIPE_HOLD_BUFS);
> +		array =3D kmalloc_objs(struct bio_vec, nbufs);
> +		if (unlikely(!array))
> +			return -ENOMEM;
> +	} else {
> +		nbufs =3D ARRAY_SIZE(stack);
> +	}

[Severity: Medium]
Won't capping nbufs to PIPE_HOLD_BUFS multiply O_SYNC flushes and serialize
O_DIRECT writes on pipes larger than 1 MiB?

Each 256-buffer batch calls out->f_op->write_iter() synchronously via
init_sync_kiocb().  On O_SYNC or O_DSYNC files, every batch runs
generic_write_sync() -> vfs_fsync_range(), multiplying flushes by
ceil(buffers / 256).

On O_DIRECT files, each 1 MiB chunk blocks until completion before the next
is submitted, serializing large transfers.

[ ... ]

> @@ -757,16 +766,6 @@ iter_file_splice_write(struct pipe_inode_info *pipe,=
 struct file *out,
>  		if (ret <=3D 0)
>  			break;
> =20
> -		if (unlikely(nbufs < pipe->max_usage)) {
> -			kfree(array);
> -			nbufs =3D pipe->max_usage;
> -			array =3D kzalloc_objs(struct bio_vec, nbufs);
> -			if (!array) {
> -				ret =3D -ENOMEM;
> -				break;
> -			}
> -		}
> -

[Severity: Medium]
Can splitting a splice across multiple write_iter() calls regress O_DIRECT
and kernfs/sysctl targets?

When a pipe holds more than PIPE_HOLD_BUFS non-empty buffers, or a default
16-slot pipe is grown via F_SETPIPE_SZ while iter_file_splice_write() waits
in splice_from_pipe_next(), splice_batch_fill() now submits partial batches.

For O_DIRECT block devices (blkdev_dio_invalid()) and iomap filesystems
(iomap_dio_bio_iter()), a split batch whose length is not block-aligned
fails with -EINVAL even when the total splice length is aligned.

For kernfs (kernfs_fop_write_iter()) and /proc/sys
(proc_sys_call_handler()), each write_iter() invokes the write handler
separately, breaking whole-write semantics on split payloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D59

