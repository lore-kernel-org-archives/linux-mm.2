Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB889606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HENr3t6b
Received: by kanga.kvack.org (Postfix)
	id BEF9A6B06CA; Fri, 18 Dec 2026 15:05:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA0326B06CC; Fri, 18 Dec 2026 15:05:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADCE96B06CE; Fri, 18 Dec 2026 15:05:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 38C376B06CA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:05:55 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B8138A862A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:05:54 +0000 (UTC)
X-FDA: 85558184628.12.C5A182F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id B857310001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:05:52 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HENr3t6b;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624352;
	b=PY9Se/Q+8rRI1xNDi9BBir+11tSUkm9qqrc+4leKW4sqvX3ktkc6/EztcRcBhiIQouaiMn
	2nUkqBFXiPpHLjEZMb3BBFKy7U5z4KbkHXBI5Q5zyceqgPVzoL6uYh0+Ps2rHOzWEkIgHH
	KHIw1GJhFMguPnB4QIudp7kK+/egYLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624352;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nkhSaz28Q1iNAPsbyA3Y+EZIEUvATmFvUaATSrfarEU=;
	b=npzNrVNV/mKAEYDc6lZSG52yG/gp992AOitYTTp5xaF+hO9u6/pKS6tbP+be2Ert8sC2hy
	WlyAHZGhDJsGZxQQ20OCC2m2LMMOqOfLgLWBrq5YtBKKN4ed4weKPtyGAiF/iUPINvuGss
	i09Q1EB+bGAf0XtUpXA+Bw1pwO2tcx0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HENr3t6b;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0133B432C2;
	Fri, 18 Dec 2026 20:05:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14EDB1F000D9;
	Fri, 18 Dec 2026 20:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624351;
	bh=nkhSaz28Q1iNAPsbyA3Y+EZIEUvATmFvUaATSrfarEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HENr3t6bbnUIxW3a7n2itOP+0KkejhBbqSirMLdKwwZYyrQsLPrrnrQ1CwAEw/C4t
	 wO7y56e0FI3O/f/Mc7Ex/XYKjCi537NhGe4bA3vJrksryQQnEHVvDgX0NLUZKs9Oux
	 gL1ChWjLe96VP1AxulXqBIvcp7OOS08nNSDd0cx4mYumFiK8GMvMpfKgm8osePQEjK
	 5bqgSXCpfOKqG07f/VcR5gCbyN1W0TMv/8fLF83/XsGpV9NNj7C8up1EyAD5zIg8se
	 InWZinRHTVeqk2JzZPi6j1JYCyWphWayV0f59opmfPtTY3qu8ZEIXK4yDDzAU9hoya
	 2DDR8/97tAlDA==
Message-ID: <sashiko-outbox-278611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 82/83] selftests/pipe: test splicing big replies
 into /dev/fuse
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-82-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-82-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:05:50 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B857310001C
X-Rspam-User:
X-Stat-Signature: yesgd346jd3rzi1niynwbu6r93u16gtp
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624352-355758
X-HE-Meta: U2FsdGVkX19WlZ4cal8dfsUeJ0YrVBkiRK32p2klnyuhkGK+NCvsx7dveekKuUiEdOYSds434qPJyV9+XIxqmRnMotH0w/gMQNSQEku/ydosp61Ll0nkHmqTe/GwRxumGLRm/+9HFvfB6L2JapRnjzxZDq3RQ4DZMKn2NTJUi67kO9yOSp8yZrOo9PnTQiIt0HM5AliWb3QOsqGtaTEnrN6KTWLmUIMAFm9AwfBBihyTa6usc2h06wZ/Usyj3rqgWEZFZN9rt5sw+dqh3t6mfIgU6RbQdW+hQeGIQRq0CSC4tktdMrMtsit4eLa/1xzi5uuXnDR9QLAZ2QLRAGpkxVu1Ka5fiuqdms8+bViCHp7t4J2Dnk9rZPRVGL7gbrkc6IhDtXX3oT3zmYqpUn5XFr0PvgjN3laGxnJX6VbZDuQPjeo3wLaZ0zD6VbdcjJUH5BEfmSXU5fe3EWyqINihenH5VD1GgWfDkypqfKzx7g//mw+IAZ33WV1AtLVK6mnKloU5m1Lw6KnN3ZIUfQcR7whKSboINO7ChFd1OUyvYw+CkFB1FbSprnu7jPWEjtsnp3A0RMODTb28N5qgdZ/UYGmy8BDD9XWmjU3ymmIFji6IvsnQWsppR+KCnolDMgOFAiB4vKtYJT2mDMocVdULPe1An7uu88/UjDXoYYQjITWimdAzC/UiU4Fyfq4rb2SfwQu1o+WTeyCE5XPUC5m6/DiIW8nwQ7XaQpwRCHwYJCsB32cBjQoogiqEGtBESDTlbehQy4bKLUWp+PrEwDCMvgTLaDPWwVDVuhfhbSFI69HfkxDZ3Il+lmPyicXuIF5px75cBQ8m626Ah8n0SlpBvGfIzoh2yh3IGbHHmnLQzctTZgVzBH1oU3Fx87kVzMb19BUJLzJfD3a8NXi6HpHD8jcrGW1C6SV1Cwvgv0FCoXfjC81zAQDPRCTGZhRHKTk+uQhNaBaH+5+MS+Co65C
 a3H5+Tyj
 ANzYAI+7djWyi2vF+AFKX1XyXj6gLeNG4JA5iF2/o7QwH5L78xoZpcTDFIpHi0T6SK9ANlDjqlqAKNCjfPVyvq023KODmc1Rl9LXi2Sx8GOMMMvYdNBT+cbhIa2qe2DjZtroq0oelRMm1ZHfIVj2cOuJMidfKrabvPRO/ZnPoqMdTCHF2IFKSb+j8+V9K6tsB3fSuskAoDV+JCN3GBYW5WpE4FzByL8qeD1xAL3h37DorULDYxv9Ev26jUp5TXRqsVZtUb9W5/RgDsJF9iXgRf4hQVq3KoJWnT0E+zABOvC3+G5a5eKMLKge8oTpRAE7KcsXW737wR0RqJivCuN7LRPfU+4OZLasnLfDLhzFP3qp/MoVtjiiyjF3UJxaUbwThRtCPdLC7T87Q1x4eJlvtWNOOTqF3EXl2q2xzAYV3nv1O9lEa3jIFq8WMFaHfSestJ5QeUI4n6sSfptxHZ49zreCFfXklOw7x6tIxY4AWN0ZIoGsbkd7aL9zbPJl9p/kdjVMhA+cdwxltLnG8HGHjHwKRHy0lR8DGBT7OegTmDxr21n2SCrJ7j19nUHk8/XZTIcR7GolskyQtgZimd61vfMeWnMofakUhd7jIJsisL2bF5rdS8mg5is0VQsQw00N11qyNzDg1NCoLIWnBbh7WbgSNplaB9AVELvP2So4+py4e0NVC4eNlyuSStEyS+3GWA99+U+PISKxzewVftQmwcDsGfYE9hjShDO8yzuQ/YtGWo+SoFSJoCVWfhAVtAuC3cTWv/LioMAA7kHGxa+zZUfLzkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/pipe: under-aligned buffers in queue_reply() can
  deadlock test
- [Low] selftests/pipe: /tmp dir leak on SKIP in
  dev_splice_wakes_writer()
- [Low] selftests/pipe: /tmp dir leak on error in mount_fuse_dev()
--

commit 9e437618a05249d1d49e5ecfa5a8260f1e8e639f
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test splicing big replies into /dev/fuse

This commit adds selftests in pipe_fuse.c verifying that splicing a
multi-buffer reply into /dev/fuse consumes the reply as a whole, rejects
short pipes with EINVAL without losing data, wakes waiting writers, and
keeps remaining buffers claimed across rounds when splicing to a file.

> diff --git a/tools/testing/selftests/pipe/pipe_fuse.c b/tools/testing/sel=
ftests/pipe/pipe_fuse.c
> index ce460c40c049b..c3027aea94504 100644
> --- a/tools/testing/selftests/pipe/pipe_fuse.c
> +++ b/tools/testing/selftests/pipe/pipe_fuse.c

[ ... ]

> +static ssize_t queue_reply(int wr, uint64_t unique, int nr)
> +{
> +	static struct fuse_out_header oh;
> +	static uint64_t data[REPLY_BUFS];
> +	struct iovec iov =3D { .iov_base =3D &oh, .iov_len =3D sizeof(oh) };

[Severity: Low]
Can oh or an element of data[] straddle a page boundary and deadlock
dev_splice_wakes_writer() in vmsplice()?

oh is 16 bytes with natural 8-byte alignment (4-byte on 32-bit x86), and
data[] has 4-byte alignment on 32-bit x86.  When an iovec crosses a page
boundary, vmsplice_to_pipe() splits it into two pipe_buffer slots instead
of one.

dev_splice_wakes_writer() sizes nr assuming oh and each data[i] take one
slot on a blocking pipe with no reader until queue_reply() returns, so an
extra slot blocks the final vmsplice() until timeout.  Aligning oh to 16
bytes and data to 8 bytes prevents page straddling.

[ ... ]

> +/* Mount a FUSE device that we serve ourselves, see mount_fuse_dev(). */
> +static int mount_own_fuse_dev(char *dir)
> +{
> +	if (become_mounter())
> +		return -1;
> +	/* Keep the mount to ourselves. */
> +	mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL);
> +	return mount_fuse_dev(dir);
> +}

[Severity: Low]
Does mount_fuse_dev() leak the temporary directory in /tmp when open() or
mount() fails?

mount_fuse_dev() creates dir with mkdtemp() and returns -1 without
calling rmdir(dir) if opening /dev/fuse or mounting FUSE fails.
dev_splice_short() and dev_splice_wakes_writer() then skip without
removing dir, leaving an empty directory behind in /tmp.

[ ... ]

> +TEST(dev_splice_wakes_writer)
> +{
> +	char dir[] =3D "/tmp/pipe-fuse-dev-XXXXXX";
> +	pid_t getter, writer;
> +	uint64_t unique;
> +	int p[2], dev, nr;
> +	ssize_t len;
> +
> +	dev =3D mount_own_fuse_dev(dir);
> +	if (dev < 0)
> +		SKIP(return, "can't mount a FUSE filesystem");
> +	ASSERT_EQ(pipe(p), 0);
> +	/* The header and the words of the reply fill the pipe. */
> +	nr =3D fcntl(p[1], F_GETPIPE_SZ) / CHUNK - 1;
> +	if (nr < 1)
> +		SKIP(return, "pipe too small");

[Severity: Low]
Does this early return leave dir behind in /tmp when the pipe is too
small?

When fs.pipe-max-size is a single page for an unprivileged user, nr is 0
and the test skips after mount_own_fuse_dev() has already created dir
with mkdtemp().  Creating the pipe and checking nr before
mount_own_fuse_dev(), as dev_splice_short() does, avoids leaking dir.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D82

