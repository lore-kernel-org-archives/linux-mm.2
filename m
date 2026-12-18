Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A2E7606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfwOKkCH
Received: by kanga.kvack.org (Postfix)
	id C2CEA6B0668; Fri, 18 Dec 2026 14:41:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDDE36B066D; Fri, 18 Dec 2026 14:41:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF4406B066E; Fri, 18 Dec 2026 14:41:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 78CAD6B0668
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:41:57 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BA0611C438F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:41:56 +0000 (UTC)
X-FDA: 85558124232.21.588B7D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id EC5B016000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:41:54 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dfwOKkCH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622915;
	b=f38ylbigv3vdy1vg5vUw+otYfE1P04+GLPzG1NcGu+Uze0BKEkX9lb8I7p/V6v35spUMqG
	GJ8wq3//ZPBrSiYIF8r0evBlE0FFRAHC4YtU4nDf+rqFcMhCUr7T3u3jmABRBUvH+NEch4
	A2Nupt9VlTisSsXtHaHkzIA8x+w+HqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622915;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+NRhqZQI/iR7w6C89gGO4We/e+uf50L931hIiz3V8i8=;
	b=dGLuiz3yH+KDnhaSjL9zwAhivVbMI0bE0mm9rULzW/3LJJ5Njhk/WBdhz14t1EJRsoHAZI
	/oJnFfywMVykLS7BA0zpJX5XGv/1xIV3nO8GVp5xe552fvPcWennugAwLQ/yMf+kxpl8p9
	owof4wIznQO5bHky0Uso0fngoBneM20=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dfwOKkCH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 337AD40B55;
	Fri, 18 Dec 2026 19:41:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44AE41F000D9;
	Fri, 18 Dec 2026 19:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622914;
	bh=+NRhqZQI/iR7w6C89gGO4We/e+uf50L931hIiz3V8i8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dfwOKkCH2RZ8Qqac8Mh/i6foeLU+djC9jO16PtsNVXB+vJCy0uXfr0ObybbqCjFhF
	 4221mTjLWKZsWZF2hrj558+apT+w+ZDXYA9KBZ65QFW87nYT+pfm3ECITaC79XpDn/
	 A91Q0yagUH/+7o30ZzshE7WoF4q6KOOiOcPzd5kQA0TGsJejYSZtcwNgdjs8TVISYg
	 PZ5zbDlXlwyvLE/XKSSdUdtAJ0AbVe1Zcc+AN1T7OOXdkgiQCC1v3CTKB4fb7dYDuX
	 v83loHPQ2g3voeH9BSgp9mCQK800V7Yutq0f6ipYFQ3mg523P7jRDYTlAMxwwX9t2f
	 0fFs2PITHnhyA==
Message-ID: <sashiko-outbox-278554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 09/83] virtio_console: don't wait for the host with
 the pipe locked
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:41:52 +0000
X-Stat-Signature: 6i7qje3dsz8kzdajf7t75k3mrxq8k6gk
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EC5B016000B
X-HE-Tag: 1797622914-267306
X-HE-Meta: U2FsdGVkX194GA5oFEOLaa1OvabsfRf7Sm7QJW8QYK/EKBKUrCjle3sPPvre+vh3e2jt4KNMOo7ol4BoxGIRQrwTn1/0JbuE6eC7OBYepZtMkSDWeKcb/f9AF+KHuUJ+0Jq+m386eOx7saVJCHn0R0KD+62jIsrK0ALipr5yqIgr6NEE2dY+qyAN7Bv7tPHKIxzvohlleOGzSh52izYesxgOU9oKbwRoN/euXaTt9joyEXNobhM46Ah0meTwOsXNn3iUmRyQ8cyYWXRiaChJHxSU1FtUlR3/KVHyEGDinH7xa1KjOA7938Lz/7oJ/gJ3m/+qbupWJ379hxmdLqDEDFbxN+t5nuDZe/o2TjZ8Clfcse9SOLwHPWGIr+FB3MjLfe+by1bwJsw4nC/SIhNbLPUPwx89UcKPCHGeTWXRjFTtEqD8YBTXd8hi6psJcSzJ2W52xQVJpBtptiW8PiFXdjLsW5o/8Fpz4ofIRNahkFRp5P4OcAC+JGMoxDXKT6Fa76nlyQBNL82IKuTc2amPli3L/JBWpXFep/1JgQVsySuSLtDwVzS4X4gskJEooOKJ6soNainI3R+vELpRQaTaA+Cd5ft46d/XtumLG0KhlWPhZghcYGFGicBuCLmRtKlcG9tSm7YB11yTh5iP9s16LOd1dxGSI0CEso8Ry/XqgOoDG07q8rgr9mZTTTsZRH146+GC8flqNiueFtzZPNOJSZ3nAeL9oxnL8HuBO4dwIyvd/SWuR/o/oYpB6A00XF7cBIRE5aUSgBNudJ5kOTbHsA4RGgBgZ0bnNtdsCEsqX9TEniqj2pE+MuTGD0M1zMf1NtkWPmc3e8EQTX345Tv4y2ZqoHgrKB4f2jTllH5ee6OLNO4LCeQVsHDCcSctIKIvViRVR4c1TxoIV8w3ydI8qGMaEaBmFPsPWZ01RS3OSs+82P+L8WwfF7/VS1HRokV8mpwpdrfMovIybJULl6S
 y1iZmIJ2
 InxoRa7HqSu2VZwxa3RDaO/x7cUubZ3JFHkWwXItcJVeRSMA0ybh0ryKMZRVM0eU0As4JjM0ukpFqlxcHwQZiSWXMYsIhUl70PhEbnzf3pKZCzK51QKexOce0dAszY064eNLbc3gDdqbOGHrI28yzaDYuy4Wi/S79+wYMfD4WoO48nlda+NhgAIX5n24klmfsUchVckLgS4SBBmfjSKrlorgMDE2LXhJfLmUpoD4AIe4lEvAsH2uWGWNrCciilcnwqcYeNCNKNV8gDdvKfxsra00NdR5L6XcjkhxjKCZ5RNKuf03jSPBkcB1m1f9qIFoMXjPkm8ToRQ3mKlDiAXqqPDriwUDNFeV0X/RaikycfGefMxJrMJ3Go9OP6Ru32ec2+alRwhmWDpYZLRQjrPYO0qeIbTw/TJrDRZKfUcdwN8E9gexI3xRwlxumnwT7mSCtzcY5CwdzknxNuG+RSfTI0j518vEr3sKLjb7YnBADhKO7q2+nkNe3FoX83DTO35y9y3RY6JEaPIfGk43qpiENBl7QiJ9rFbdqFEpGBW6+y3whxHqjgpvEpjSWhujGJl8uTV92VLlQZpv17L1wYw+mVBbIywZ/SXMwcfj+fVgylovWSvN97YPzWVPknb07x1Dmtr/xR5RuEdnkPHMbEfvmRHGYrnhN1v3YS0OQFrPpLN5SUqmHKaOsBSaP4qxQar0WZwn0FAcFuVW2PfBJIahL+c/8jY7XoW5Om5hrOVNcfB7cBsk5dZhFCnYZNTUkqDmNl9PqeMotbrmxg3poZrY6fMVZfGHj48DeOUnD2nsNUzMPNzwvzQJBOXSREafEN1cJkSp3d29CLRIXWIBKumFXCTXbbbiqr5v7DTai
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio_console: hot-unplug NULL deref/UAF in
  port_fops_splice_write()
- [Medium] virtio_console: spurious EOF return in
  port_fops_splice_write()
- [Low] virtio_console: Fixes tag cites eb5e89fc70bb instead of
  2b4fbf029dff
- [Low] virtio_console: lockless empty check races with
  pipe_resize_ring()
--

commit af98b31ce394bea1e01775f0e30539a3b57c432e
Author: Christian Brauner <brauner@kernel.org>

> virtio_console: don't wait for the host with the pipe locked
>
> port_fops_splice_write() takes the pipe lock and then waits for the port
> to become writable. If the host doesn't read from the port that takes
> forever and so does everything else that wants the pipe. Reads, writes,
> opens of a fifo and even close() all sleep on the pipe lock and none of
> them can be killed.
>
> Wait for the port first and only then take the pipe lock. The pipe may
> have been emptied in the meantime so check again. Other writers could
> always fill the port between the wait and the write so nothing changes
> there.
>
> Fixes: eb5e89fc70bb ("virtio/console: Add splice_write support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

[Severity: Low]
Commit eb5e89fc70bb ("virtio/console: Add splice_write support") had
neither wait_port_writable() nor pipe_lock(pipe).  The lock-held wait was
introduced later, so should this be:

  Fixes: 2b4fbf029dff ("virtio/console: Add pipe_lock/unlock for splice_wri=
te")

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba0..36588f8cefd89 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -944,13 +944,21 @@ static ssize_t port_fops_splice_write(struct pipe_i=
node_info *pipe,
>  	if (is_rproc_serial(port->out_vq->vdev))
>  		return -EINVAL;
> =20
> -	pipe_lock(pipe);
> -	ret =3D 0;
> -	if (pipe_is_empty(pipe))
> -		goto error_out;
> +	/* This is speculative and checked again with the pipe locked. */
> +	if (pipe_is_empty_lockless(pipe))
> +		return 0;

[Severity: Low]
Can pipe_is_empty_lockless() race with pipe_resize_ring() and return a
spurious 0 on a non-empty pipe?

pipe_resize_ring() updates pipe->tail and pipe->head with two separate
plain stores.  Because this path returns 0 directly instead of taking
pipe_lock(pipe) to confirm (as ipipe_prep() does), a concurrent resize via
fcntl(F_SETPIPE_SZ) can expose head =3D=3D tail while data is still buffere=
d:

CPU0                              CPU1
pipe_resize_ring()
  pipe->tail =3D 0
                                  port_fops_splice_write()
                                    pipe_is_empty_lockless(pipe)
                                      reads head =3D=3D tail =3D=3D 0
                                    return 0  <-- spurious EOF
  pipe->head =3D n

Later commit "pipe: keep head and tail when the ring is resized" removes
these stores from pipe_resize_ring(), but standalone stable backports of
this patch would still be exposed.

> =20
> +	/*
> +	 * The host may never make space. Don't wait for it with the pipe
> +	 * locked.
> +	 */
>  	ret =3D wait_port_writable(port, filp->f_flags & O_NONBLOCK);
>  	if (ret < 0)
> +		return ret;
> +
> +	pipe_lock(pipe);
> +	ret =3D 0;
> +	if (pipe_is_empty(pipe))
>  		goto error_out;

[Severity: Medium]
Can port_fops_splice_write() now return a spurious 0 (EOF) while pipe
writers are still open?

Because wait_port_writable() now runs without pipe_lock(pipe), another
reader can drain a non-empty pipe while port_fops_splice_write() waits.
Once the port becomes writable, pipe_is_empty(pipe) succeeds and returns 0
instead of checking pipe->writers, returning -EAGAIN for SPLICE_F_NONBLOCK,
or waiting for data like splice_from_pipe_next() does, causing userspace
splice loops to stop early.

Similarly, pipe_is_empty_lockless() above returns 0 immediately during a
concurrent pipe_write() without locking the pipe or checking pipe->writers,
which also contradicts the comment claiming it is checked again with the
pipe locked.

> =20
>  	occupancy =3D pipe_buf_usage(pipe);

[Severity: High]
Can a port hot-unplug while blocked on pipe_lock(pipe) cause a NULL
pointer dereference or use-after-free in alloc_buf()?

Previously pipe_lock(pipe) ran before wait_port_writable(), so an unplug
while waiting on the lock was caught by wait_port_writable() returning
-ENODEV.  With pipe_lock(pipe) moved after wait_port_writable(),
port->guest_connected and port->portdev are not re-checked before
dereferencing port->portdev->vdev in alloc_buf():

CPU0                              CPU1
port_fops_splice_write()
  wait_port_writable() -> 0
  pipe_lock(pipe)  [blocks]
                                  virtcons_remove()
                                    unplug_port()
                                      port->guest_connected =3D false
                                      port->portdev =3D NULL
                                    kfree(portdev)
  [acquires pipe_lock]
  alloc_buf(port->portdev->vdev,
            ...)  <-- NULL deref / use-after-free

Even though alloc_buf() ignores vdev when pages > 0, evaluating
port->portdev->vdev crashes or reads freed memory.  Without re-checking
port->guest_connected after pipe_lock(pipe), __splice_from_pipe() would
also drain the pipe before __send_to_port() sees !portdev, discards the
data, and returns 0 instead of -ENODEV.

Later commit "virtio_console: allocate before the pipe is locked in
splice_write" moves alloc_buf() ahead of pipe_lock(pipe) and commit
"pipe: turn the pipe lock into a spinlock" changes pipe_lock(), but
standalone stable backports keep the blocking window and the unsynchronized
port->portdev->vdev dereference remains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D9

