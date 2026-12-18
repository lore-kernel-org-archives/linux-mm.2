Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF9E5606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ+rXx3x
Received: by kanga.kvack.org (Postfix)
	id A60B86B0678; Fri, 18 Dec 2026 14:45:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 974FA6B067C; Fri, 18 Dec 2026 14:45:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EF1B6B067E; Fri, 18 Dec 2026 14:45:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2D9286B0678
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:45:40 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 69248A0963
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:45:39 +0000 (UTC)
X-FDA: 85558133598.05.8A8050B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id B7D461C0009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:45:37 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GZ+rXx3x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623137;
	b=UVU1L0fRbf7+cValuiUM/D28Q7ecGBwpeRcMjUOVUavYcKsZBYQgUKmbGSoIYyqlTiQD3I
	fhhYvtIgqyF+DKsV/hw17HPxab0EL4L1CBIvYywGvt4uUdMkMOWeECn2X9j97Yqm44Zdx1
	99Nc9umgfqGbEziZfcGigQG5AliFMZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623137;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s/HOhkdx8DdV5OaEBwmwLoswH0raZPQH8iCHWaGzx+Q=;
	b=1nBXCmZRrUn24jCTUCH2z0dm6VZZeNlizpQ73Ftbwg4Hd0r859UZsltj+gsNRrCSnemNHm
	hWRti+/GgdtMMdE5/MmQLrGAxOzYh6Scbpggdw2TWRfPU4jZ5t536MV4jCHJtDr6YvjMPN
	T7W7RaXXOQ2LXmaQU5n+F7DUzbL3gEg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GZ+rXx3x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 467A160DFE;
	Fri, 18 Dec 2026 19:45:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182601F000DA;
	Fri, 18 Dec 2026 19:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623137;
	bh=s/HOhkdx8DdV5OaEBwmwLoswH0raZPQH8iCHWaGzx+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZ+rXx3xZiP2bLaX2nk0uWxvFdnmGQH66Jmxetm5HSy2trLXf8vKs5nVH8f8Mr6hU
	 CIRtSEE7tOZtjtkmwrPwpk69duEL/nDurz8UW6M2cRNRbBwE0AXNtEBpnj6Ker98iE
	 F9daQi6OAH9CjVjRP3G3U74p4XJpOAXRkCy/oxF1Tuhj3weG3KAasyYeO+H6LbRTIR
	 HS9aTdUqNVRX1Xbrl+P/guyAS0h1/6UKCZi8D28MivcQWFWvZCxpg3/4h9e40x3puP
	 PV80o34oqqnwVMbi+/uTW1Rmku8a08IAnEg+xMc9RknpboW+XgLEXSxJMGM7CKPNce
	 7WNJ05+pgjfTA==
Message-ID: <sashiko-outbox-278570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 10/83] net/smc: don't take the socket lock when a
 pipe buffer is released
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:45:35 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: bxhsrmjcu8k9i5z5onmhak8dsjbxiqpa
X-Rspamd-Queue-Id: B7D461C0009
X-HE-Tag: 1797623137-662548
X-HE-Meta: U2FsdGVkX18IqzRe2/QjROUJgmlPzdFR6D0alW62NbkW9eumlEr5rihd5a+eI6L8djKbJLCpr/f0Mlr8CuCPcLM9x3KsX95psKoyPhPz7bE1a+ymOXzdk/kC4bxJSRJg34f5e/p7BQ0g6nSJpABPJndpTD6X81od8GkWcph2jvMjA2cleCuER9jPrMTUgzYCXMSiqIZuIEulqV4J+sETCyAbmeoiS9/ujbW1wa1mLn4D63+MOzglBdLcJZUxC9tAPUKg0IwvN7V20+2/bhnhgtPCKAVkBnxKd04oZ3e8ag31NPOeiPNCOYM8nVv960DGgImUhtAo1FTbll6PHA07bxNAG89mDjN/Q4XGvp72dE2XPabkjOtYJwB11YZv1rVdgpekqm/6VgqoDIFV21WusxwAU2owMlx1LscaVwSx+yvF2Vbefq7dJQXSGv3yhHALrD9215FNnsQ6QAv3G1paAxWrYampBasOkslha8nXov3f6/027TvMkL+pZQR/XAW6uSgURHmN0YTAesvyCV43rk4EFdgRcWevKrnT8IhTVL9jEuk6ukh+DTj3KtKN/E/vvmBHDnviwV3X5bG3xcEACW8Hqtzqi+jc5Z/QD33aguirSSBNJAtF3+N7gJ8AXOZj1celGpiJsdWDWG0GZWRhqX2z+L1xRA6n57Rrny/yhXKMj8tqlFFb1vtyeknzp1pvMKuF8col9vc5w58r8rBgngZWEw8CsQr1dO0uesJJsfm86rMHo4E0G0PEKjkBZdhbtYqLPXC0UfnHodzLC/Vr44xSfsEuK2GNBf6iIjd8SpXWXJDFRyrt/jTBcnWGS8mn05zFbbC+3H/G/fQeQgOfmfAaKpRiO6pOlHxeIWxI6uya5mVY6KaYHucrAH9b4DA3hCO72iRv2KUQ9L4nFiVHjPcyeelF46Y9ah404Dxs8q8+bGL/NAnz4mDB36zfslTFXje+ayXyS+M1WbXpucf
 s4FKlMc5
 /qOXIwHzruWrcJSA1FZyTAGdKdRSo9K6g3ZgwT/OF6kQth0qO6SqF71C9yMMA1TDEh4k2xP63iEEP73ueLL9PchKbDfsg3xd3tTWogYUXIRhbX68QVsoGaTcSG7IhwFtXxhQdPeTP5zjOUARPxZBZBK8CgSzEwRQ7cejQ9JVeoJbHfiesU1p5nbAa8ftYiNwnFd7Q/az1YMxgN0qls/11FK2NilwwueQn2RUAVGJtZHJGVdmb9WOMmqu/9ENhL//9N9XvKDr7UX3ILh9VrjPXR+dkplYxowvQDj/xIiKhAh6aqQU6Eq3x80EpFWZigjAKE+BrFjwI3DxR68fVsnI9PUfligF96VFsdydGFfkjjpUh06ACwvqzSIUgsgKJSkPQCPF4oolTo5yss+KuWX4RgQf49yxyxyr57aCxXap8jusTfBNHIIovsm+B6agv6c1HqjTfZxCCEm752S8RQR09FO2MAO5VwsUfM54OW5VArXUYgSayXSDJp+R3SO2EZwLwPSwmjTuAT/MyoDVoxOpYEcfclpYobnTqaOuiK26WWp3JCf3uWdfqUlSM/Pu8YR05kpyPMi8bJmxHkb5JoKJ/XXVxhGHRIxJ+e/01k8bePKP8GTD1TK7lWk6jOEkbmSEX/Dw9Rj7Tn9wzDHzdDecAwrwngV6aquWpa2km0xAwnHgTCPoa5uzuWzPoxu8jB4dEEou6rzkYUoBtYKxCMKTMFgv+hMX4jXJpNhEDnJdXXuPkc0KLBU/95fYCwn1FvY5e4faLaGLTZ/PRg5Roa5o2VBUI2MP/vLWqgQXgZuiVUEp+VRY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net/smc: deferred splice_work breaks SIOCATMARK and OOB skip
  after splice()
- [Medium] net/smc: smc_rx_splice_work() can block smc_close_wq workers
  on lock_sock()
- [Medium] net/smc: deferred splice_pending decrement defeats RMB reuse
  on close
- [Medium] net/smc: undrained splice_bufs in smc_rx_recvmsg() causes
  poll spin and stalls
- [Low] net/smc: smc_rx_consume_spliced() sends redundant CDC updates
  per buffer
--

commit a5a523c1fb4d90ee4e2c7e8f0f3d3c6adf2c0a6c
Author: Christian Brauner <brauner@kernel.org>

net/smc: don't take the socket lock when a pipe buffer is released

This commit removes lock_sock() from smc_rx_pipe_buf_release() by queuing
released pipe buffers onto a lockless list in struct smc_connection and
scheduling smc_rx_splice_work() on smc_close_wq to update the consumer
cursor and conn->splice_pending.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 788535872fb2a..113240df96dcd 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c

[ ... ]

> @@ -143,8 +144,9 @@ static bool smc_rx_consume_spliced(struct smc_sock *s=
mc)
>  }
> =20
>  /* The connection is freed and nothing is given back to the peer anymore=
. What
> - * the pipes have released is freed here, the rest when they release it.=
 A
> - * connection that has spliced anything is freed with the socket lock he=
ld.
> + * smc_rx_splice_work() has seen released is freed here, the rest when i=
t gets
> + * to it. A connection that has spliced anything is freed with the socke=
t lock
> + * held.
>   */
>  void smc_rx_forget_spliced(struct smc_connection *conn)

[Severity: Medium]
Can deferring the conn->splice_pending decrement to smc_rx_splice_work()
defeat RMB reuse on close?

When an application reads the pipe and immediately calls close() on the SMC
socket, smc_close_wq (a normal-priority WQ_PERCPU workqueue) has usually not
run smc_rx_splice_work() yet.  smc_conn_free() calls smc_rx_forget_spliced()
under lock_sock(sk), which does not drain conn->splice_bufs or update
conn->splice_pending.

Right afterward, smc_buf_unuse() checks !atomic_read(&conn->splice_pending),
sees it non-zero even though all pipe page references are already dropped,
and takes smc_buf_discard() instead of returning the RMB to the reuse pool.

That acquires down_write(&lgr->rmbs_lock) across the link group and
unregisters and frees the RMB.  Draining conn->splice_bufs in
smc_rx_forget_spliced() would preserve reuse.

[ ... ]

> @@ -162,31 +164,66 @@ void smc_rx_forget_spliced(struct smc_connection *c=
onn)
>  	}
>  }
> =20
> -static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
> -				    struct pipe_buffer *buf)
> +/*
> + * The pipe is done with the spliced data on conn->splice_bufs. Update t=
he
> + * consumer cursor so that the peer can reuse the space. That needs the =
socket
> + * lock which smc_rx_pipe_buf_release() can't take.
> + */
> +static void smc_rx_splice_work(struct work_struct *work)
>  {
> -	struct smc_spd_priv *priv =3D (struct smc_spd_priv *)buf->private;
> -	struct smc_connection *conn =3D &priv->smc->conn;
> -	struct smc_sock *smc =3D priv->smc;
> +	struct smc_connection *conn =3D container_of(work, struct smc_connectio=
n,
> +						   splice_work);
> +	struct smc_sock *smc =3D container_of(conn, struct smc_sock, conn);
> +	struct smc_spd_priv *priv, *next;
>  	struct sock *sk =3D &smc->sk;
> -	bool wake;
> +	struct llist_node *bufs;
> +	unsigned int nr =3D 0;
> +	bool wake =3D false;
> =20
> -	lock_sock(sk);
> -	if (conn->freed) {
> -		/* Nothing goes back to the peer anymore so drop the entry. */
> -		list_del_init(&priv->list);
> -		release_sock(sk);
> -		kfree(priv);
> +	bufs =3D llist_del_all(&conn->splice_bufs);
> +	if (!bufs)
>  		goto out;
> +
> +	lock_sock(sk);

[Severity: Medium]
Can an unprivileged user starve smc_close_wq on a CPU by blocking
smc_rx_splice_work() on lock_sock(sk)?

smc_close_wq is a single global WQ_PERCPU workqueue with WQ_DFL_ACTIVE
(1024) workers per CPU shared across all users and network namespaces.  A
user can hold lock_sock(sk) across a blocking page fault in
smc_tx_sendmsg() (via memcpy_from_msg(), e.g. with FUSE or userfaultfd) on
1024 spliced sockets and release their pipe buffers on the same CPU.

That pins all 1024 kworkers in smc_rx_splice_work() and stalls splice_work,
close_work, and abort_work for every other SMC user on that CPU.

> +	llist_for_each_entry_safe(priv, next, bufs, node) {
> +		nr++;
> +		if (conn->freed) {
> +			/* Nothing goes back anymore so drop the entry. */
> +			list_del_init(&priv->list);
> +			kfree(priv);
> +		} else {
> +			priv->released =3D true;
> +		}
>  	}
> -	priv->released =3D true;
> -	wake =3D smc_rx_consume_spliced(smc);
> +	if (!conn->freed)
> +		wake =3D smc_rx_consume_spliced(smc);

[Severity: Low]
Does smc_rx_consume_spliced() still send a CDC update per buffer instead of
coalescing the batch?

smc_rx_consume_spliced() calls smc_rx_update_cons() ->
smc_tx_consumer_update() on every entry in conn->splice_list.  Draining a
multi-buffer batch can cross conn->rmbe_update_limit repeatedly and post
multiple RDMA/ISM CDC messages under one lock_sock(sk) hold.

This also contradicts the commit message's claim that the cursor is updated
for all released buffers at once.  Advancing the cursor across the batch
and calling smc_tx_consumer_update() once after the loop would coalesce it.

[ ... ]

> +static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
> +				    struct pipe_buffer *buf)
> +{
> +	struct smc_spd_priv *priv =3D (struct smc_spd_priv *)buf->private;
> +	struct smc_connection *conn =3D &priv->smc->conn;
> +	struct sock *sk =3D &priv->smc->sk;
> +
>  	put_page(buf->page);
> -	sock_put(sk);
> +	sock_hold(sk); /* sock_put in splice_work */
> +	llist_add(&priv->node, &conn->splice_bufs);
> +	if (!queue_work(smc_close_wq, &conn->splice_work))
> +		sock_put(sk);
>  }

[Severity: Medium]
Does deferring conn->local_tx_ctrl.cons updates to smc_rx_splice_work()
break OOB skipping and SIOCATMARK after splice()?

In non-inline OOB mode, if splice(N) -> read(pipe, N) -> splice(M) runs
before smc_rx_splice_work() executes, smc_rx_recvmsg() computes the next
offset as local_tx_ctrl.cons + splice_pending without skipping the urgent
byte at offset N.

The urgent byte is then spliced into the regular stream, and when
smc_rx_splice_work() later skips it and advances by M, the trailing regular
byte at N + M is silently dropped.

In SO_OOBINLINE mode, smc_ioctl() for SIOCATMARK likewise reads the stale
conn->local_tx_ctrl.cons under lock_sock(sk) and returns 0 instead of 1
after the pipe is drained.  Draining conn->splice_bufs under lock_sock(sk)
in smc_rx_recvmsg() and smc_ioctl() would prevent both regressions.

[Severity: Medium]
Can leaving conn->splice_bufs undrained in smc_rx_recvmsg() cause
poll()/recv() busy-spins and extra scheduling stalls?

smc_poll() reports EPOLLIN whenever conn->bytes_to_rcv is non-zero,
regardless of conn->splice_pending.  After draining a pipe, a task using
poll() and non-blocking recv() spins in EPOLLIN -> -EAGAIN on the same CPU
until the normal-priority WQ_PERCPU smc_close_wq worker preempts it.

Blocking recv() also sleeps in smc_rx_wait_splice() instead of consuming
released buffers in place, and single-threaded splice() loops delay peer
cursor updates until preemption.  Draining conn->splice_bufs under
lock_sock(sk) in smc_rx_recvmsg() avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D10

