Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DBCE606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9gI8OYI
Received: by kanga.kvack.org (Postfix)
	id 7ADBA6B06D1; Fri, 18 Dec 2026 15:07:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75D016B06D3; Fri, 18 Dec 2026 15:07:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69A866B06D4; Fri, 18 Dec 2026 15:07:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 459256B06D1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:07:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C1743A8726
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:12 +0000 (UTC)
X-FDA: 85558187904.29.80C7024
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0F9A740017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9gI8OYI;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624431;
	b=yPLkZG9KEt31sygF/FbqxkNPuY0ESZWq3qr7cQ4ZZ8sY0zmT0lhI3CnEj4cIyZgbX6msyP
	ACBPXcOHo6Oz0XCmfDVQBro3CVWp7exgK46EDFQG1iZPteU+iJR7Sa4lIU6nIDUBHNH36a
	1d8iz2mG+TPhrTq3WgMuyv4jnRJeaHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624431;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QEQfxsColNGBOmN2v6F//JTYxEQkzrODStM7YVP1cRk=;
	b=skLzpBsE1IB4f3bWAuLHOn5lw6J7KOauL00p/W5a6/B2dOgg0gVvZSlyIQ0TOgMdHki+dO
	hdV0Yg5ImnYrBnGcYYiQaPmMr1Fcp8Gs5NF/8TmigjADTdZQlC+xESJ4eiUA7klnbl4RiH
	0PqJ9b1wc1P9ExyW4Z4pRxmVJL1UQ4o=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a9gI8OYI;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60F6440507;
	Fri, 18 Dec 2026 20:07:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378C11F000D9;
	Fri, 18 Dec 2026 20:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624430;
	bh=QEQfxsColNGBOmN2v6F//JTYxEQkzrODStM7YVP1cRk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a9gI8OYIvDCzBlXqDaWHpUf2MBuwboDrsVpZwVTg+zl8XekZHevpnyF0ahA88gA5L
	 dndJ/D+KK4wgk+MJWb24kSyr9LuY32KRuDQb7GWr7CndRcxadMuaMd+wJ/Ze8sH8xx
	 ytrkDa7Y4qpDT7i8Yhq9jCmcEHvCmjVMVCbgSUPUqSGvr38u/iNMXhBQp0lzf6XA4/
	 cfgXN34k3NTKj/Kd+Ff/Mi/quG38WAVekKIAo51wYCOI4Kd6SlOdk9Ul8XjgoTa54m
	 FHzgYUGmrqKSfO/I2w+z7VnYkhl6CtDu8NT/ekJFxM3quyiMFjQ7uLOPRgpXr19HsX
	 3nDt2Y36M/Pug==
Message-ID: <sashiko-outbox-278615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 81/83] selftests/pipe: test the bounds of a lock
 hold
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-81-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-81-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:07:08 +0000
X-Stat-Signature: pgopg5pi6t19mu3k7xaek1y3q3z7644d
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0F9A740017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797624430-477397
X-HE-Meta: U2FsdGVkX19w1YZWnkgPp4UlJZTmu8Te2gRHCL0S+mvzXhZJSrRWcPHVBURgZxJSSUkMVsy7Jn6s4ouqdWsCcdZm/8XvX9/oxqMCnGojMX8oasY1GHksrW22Gi4lrrGfuzlfDp9tPS7jmnWM4+4Ui8PSJFZBicrQzarFj19woAPD5qdWFdYIc200jp0OuWv7HtdmRC+5DHIAuvX/rin6UPubrRL3HvCUKkTCVB8kkMYcacvL/ov44DheXRbMvc6EGvHxjnazDpEQ8yMqN9DqFCAsBkM50UqP6w5DDT53f8cdE6gze/KQqn60RH39kj7GqmfkHtspt3j8KRCbJsiVeDXdrXXczT33GH5D4ZxTIlYo/TJ4/+bPFdmFa0JR644GENofcnqsf7R6hfBxmV/ZM3p2116M/crFXyI8tu3oUiGhG2jkJu7Ggfa7w0WgdWfHjVuIELtAasfjcLTAMHtiloxku3QVMP3Q04xMKzL+KNz7l0EjDY+uw8cPeYCAB6HqguKIwpixLbcjwlCBxtbgZX37oedqwGLs6t0JWrS+2jE6Tgu5gj7ALJwcYPlQknR/SeBkXXuydZLa54EJ68cTI1yaX4MF09hMQepkKqAY2Eh+Obbg7r6/Gr8H9+Q7qrTu0t3JSdow8LoKQS4VsRNcA3WmCchCk0JCxnC7eYihMe0gSZLZwwVGiYrEkBGomMQcGqsES5l51UFZxpXPLK+nOseqvM20OYj38aj2KoL4jL5345LNZ151mn6Q/mP2MSDdY4kL8UZbASlvlh4PxNBYmOP8ybZ0+vITzVWTZfW2JigM/GH7dEQDKAeSIxk77YL/rK6voLs1KVAne0fGNZL6JSO3agnv3DhqKsCj0hGiOUL3ownOOLTv7HTSmzJUfcGxItQAjAWLnmP3uac2DII3SbPIbM1RglnAgsyw4q/ImsCXjNpx1OSiNzJmS//7LvoNgIZkVFqIbc0QA4nmBxb
 hLIdh5nU
 kLCU7g4wPHtnqPrYn5WCb9uE7wh7laGptEr0d/x3bPaVkL0OyeUezQdkS/8VUoG7qFoAo64qLAYmAlWeIQ4eyY0b9dfLt3/bjW8cxJIb+W+ZZymwqkPcYnUGT2QbHdROJifEJfIAtpV+cMyU6QGH+Sep7RLaI83oFj7NkTlxyTazrD/xFFFOFhcGr2ncCAeTuSuqJzZ9RjYjiMeoFW/L9vj7A8Oe07rAq2B6bGOv4YvvmimMRJhtjqroK+Y0TTXMDbI5n4NiQWJsYxsRmvqTDHAOTSiSJSwEUwEho4z93pEa2EwZbTRrpa6quLoKCLnS5IjqitK3Gt4diVS6HVmf7bxL3u1sKqIJdKn1qKqv4K18/g8HBqBt9d55u71uyN94tlqGD+1Og+2OyrFsYPWxvnU7/adI71MRQ0+3OHLjW+YySD8UvhAyhNjMn+RZiOt+gG65OfjABTXjakMaMDOp8hdfJD8imeJ/jnW9Rc4obD9xxpMsb0+P0oyYlIEHn42k64xZVPTNS5EUf5HtKJy03h1lXvdJ6+r5zKjoZ11fYVQp482H6p7xUbRmplpjNTeKt8z5jhzQocgd5t1RqaYXjIqX8UGQ8S4DtdGVwnMz6Jvy/hgfa3wkjf7IikGNauSrEtq9nBuGB/IrGOCaeYAAG/Go76J6BPqKJMWL+j8qh5ixOByoJwlTpy2tyEekD25MCWfJZN6zKrtinBIjG/bc4hprPI05YAzksYhMOuHf+a7llypQT+XhUlpLJAS47hcCahYqVNtsqyg9joyxJOzsAICN1Iw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/pipe: write_bigger_in_pieces() misses 256-page
  commit bound check
- [Low] selftests/pipe: read_long_contiguous() unscaled total wraps
  32-bit size_t
- [Low] selftests/pipe: 64 * HOLD_BYTES wraps to 0 in
  splice_takes_what_was_there()
- [Low] selftests/pipe: startup race and busy-spin in fionread_sampler()
- [Low] selftests/pipe: nowait_after_splice() omits splice() into a pipe
  (opipe)
- [Low] selftests/pipe: write_past_pool tests assert F_SETPIPE_SZ
  instead of skipping
--

commit 1715cefa3bbb4534f72ee35bffa8a6e787c27479
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test the bounds of a lock hold

This commit adds the pipe_hold selftest and a page_rounds() helper to
verify user-visible pipe behavior across bounded lock holds, including
multi-hold reads and writes, splice() and tee() bounds, and RWF_NOWAIT
after splice() and vmsplice().

> diff --git a/tools/testing/selftests/pipe/pipe_hold.c b/tools/testing/sel=
ftests/pipe/pipe_hold.c
> new file mode 100644
> index 0000000000000..088493282d14c
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_hold.c
> @@ -0,0 +1,446 @@

[ ... ]

> +TEST(read_long_contiguous)
> +{
> +	const size_t chunk =3D 32 * page_size, total =3D 16384 * page_size;

[Severity: Low]
Should total in read_long_contiguous() scale with page_rounds() like the
other tests in this file?

On 64 KiB page kernels, 16384 * page_size transfers 1 GiB instead of
64 MiB, which risks hitting kselftest's 30-second default timeout.  On
32-bit systems with 256 KiB pages, 16384 * page_size equals 2^32 and wraps
size_t to 0, so the write loop never executes and the test silently passes.
Using page_rounds(512) * chunk keeps total at 64 MiB across page sizes.

[ ... ]

> +static void *fionread_sampler(void *arg)
> +{
> +	struct sampler *s =3D arg;
> +	unsigned int seq;
> +	int count;
> +
> +	while (!__atomic_load_n(&s->stop, __ATOMIC_RELAXED)) {
> +		seq =3D __atomic_load_n(&s->seq, __ATOMIC_ACQUIRE);
> +		if (!(seq & 1) || ioctl(s->fd, FIONREAD, &count))
> +			continue;
> +		if (__atomic_load_n(&s->seq, __ATOMIC_ACQUIRE) !=3D seq)
> +			continue;
> +		s->seen++;
> +		if (count % s->step)
> +			s->odd++;
> +	}
> +	return NULL;
> +}

[Severity: Low]
Can fionread_sampler() miss all odd seq windows and cause spurious
EXPECT_GT(s.seen, 0) failures in write_long_whole(),
write_past_pool_whole(), and write_bigger_in_pieces()?

Those callers start write_and_drain() right after pthread_create() without
waiting for fionread_sampler() to start, and write_and_drain() never
voluntarily blocks when the pipe fits the write.  Meanwhile,
fionread_sampler() busy-spins without yielding while seq is even.

On a 1-vCPU VM or with small page_rounds() counts on large-page kernels,
write_and_drain() can finish and set s.stop before the sampler runs
ioctl(FIONREAD) during an odd seq window, leaving s.seen at 0.  A startup
handshake before write_and_drain() would avoid this race.

[ ... ]

> +TEST(write_past_pool_whole)
> +{
> +	const size_t sizes[] =3D { 9 * page_size, 16 * page_size };
> +	unsigned int i;
> +	char *buf;
> +	int p[2];
> +
> +	ASSERT_EQ(pipe(p), 0);
> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);

[Severity: Low]
Should write_past_pool_whole() and write_past_pool_merges() use
big_pipe(p, PIPE_BYTES) and SKIP() instead of asserting F_SETPIPE_SZ?

Without CAP_SYS_RESOURCE, __alloc_pipe_info() caps initial slots below 16
when 16 * PAGE_SIZE exceeds pipe_max_size (e.g. on 256 KiB page kernels
with the default 1 MiB limit) or over pipe_user_pages_soft.  F_SETPIPE_SZ
then returns -EPERM, failing both tests instead of skipping.

[ ... ]

> +TEST(write_bigger_in_pieces)
> +{
> +	const size_t size =3D 2 * HOLD_BYTES;
> +	struct sampler s =3D { .step =3D HOLD_BYTES };

[ ... ]

> +	EXPECT_GT(s.seen, 0);
> +	EXPECT_EQ(s.odd, 0);

[Severity: Medium]
Does write_bigger_in_pieces() actually verify that the 512-page write
shows up in 256-page pieces?

Both count =3D=3D 0 and count =3D=3D 2 * HOLD_BYTES satisfy count % HOLD_BY=
TES =3D=3D 0
in fionread_sampler().  If the kernel committed all 512 pages in one lock
hold (ignoring PIPE_HOLD_BUFS in __pipe_reserve()), s.seen would still be
non-zero and s.odd would stay 0, letting the test silently pass.

Recording whether an intermediate count of HOLD_BYTES (0 < count < size)
was observed would catch that regression.

[ ... ]

> +TEST(splice_takes_what_was_there)
> +{

[ ... ]

> +		n =3D splice(p[0], NULL, null, NULL, 64 * HOLD_BYTES, 0);
> +		ASSERT_GT(n, 0);

[Severity: Low]
Can 64 * HOLD_BYTES wrap to 0 on 32-bit systems with 256 KiB pages?

HOLD_BYTES is 256UL * page_size, which is 64 MiB (2^26) with 256 KiB pages,
so 64 * HOLD_BYTES equals 2^32 and wraps to 0 in 32-bit size_t.  splice()
then receives len =3D=3D 0, returns 0, and fails ASSERT_GT(n, 0).

[ ... ]

> +TEST(nowait_after_splice)
> +{

[ ... ]

> +	ASSERT_EQ(write(p[1], page, sizeof(page)), sizeof(page));
> +	ASSERT_EQ(splice(p[0], NULL, null, NULL, sizeof(page), 0), sizeof(page)=
);
> +	ASSERT_EQ(vmsplice(p[1], &iov, 1, 0), sizeof(page));
> +	ASSERT_EQ(vmsplice(p[0], &iov, 1, 0), sizeof(page));
> +
> +	EXPECT_EQ(preadv2(p[0], &iov, 1, -1, RWF_NOWAIT), -1);
> +	EXPECT_EQ(errno, EAGAIN);
> +	EXPECT_EQ(pwritev2(p[1], &iov, 1, -1, RWF_NOWAIT), sizeof(page));
> +	EXPECT_EQ(preadv2(p[0], &iov, 1, -1, RWF_NOWAIT), sizeof(page));

[Severity: Low]
Should nowait_after_splice() also exercise splice() into p[1] before
checking RWF_NOWAIT on the write end?

FMODE_NOWAIT is tracked per struct file, and commit "splice: don't clear
FMODE_NOWAIT on pipes" removed separate pipe_clear_nowait() calls for
ipipe and opipe in __do_splice().  Because this test only splices out of
p[0], a regression clearing FMODE_NOWAIT on opipe would not be caught.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D81

