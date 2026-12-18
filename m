Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78535606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwCseBPd
Received: by kanga.kvack.org (Postfix)
	id 4E4786B06BB; Fri, 18 Dec 2026 15:02:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BB776B06BC; Fri, 18 Dec 2026 15:02:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D2D06B06BD; Fri, 18 Dec 2026 15:02:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 06CA16B06BB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:02:48 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7466E8099E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:02:48 +0000 (UTC)
X-FDA: 85558176816.08.869CC20
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8FF04A0019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:02:46 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kwCseBPd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624166;
	b=IZhm4iuE2hv9M38x4qu9nYcMXnKhLnHF6N3ysN+YbFVgShEmfsMJ7Ddy75kcQT9x9pGCs2
	uugKQCgg4vEPsS1cDxcIRornPrwh1v4aoQCuTpwhlWPorckc39sa/MG3JWPJYfEYE7S7a0
	UMQB2YE1TZvISx7NeKjhK463HPYjmNw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624166;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=shEBAkZu2ztaVcMu5XSNv5tPiyJC0u+fiVW7cRp3v8U=;
	b=yOB/amBcUr27DHLFyylUndXueQVmUd3EHpn/tSrY4ppbHmNU7R5gYJiX3TUTfk10rdndLq
	oLv+RNgEWgYrmB2G6mT0+6yApTjmG4n+xozdulCyKvhpCwIq0LQ6WDq2WB0pImoqoy1rIF
	r4Xr00Wq9k/nCZt2Jdc0wLxblujze1M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kwCseBPd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D03DC4234E;
	Fri, 18 Dec 2026 20:02:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF741F000D9;
	Fri, 18 Dec 2026 20:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624165;
	bh=shEBAkZu2ztaVcMu5XSNv5tPiyJC0u+fiVW7cRp3v8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kwCseBPdXspDZcuwkHbiC9B3UBzZscdgxRJt7UqweLgxUG3uN9dQH4E++MxYOOepx
	 SEFUC31RbfqT/i6vD2IcnN3hA1VQ3PXDTQvcu1y+4pGbUe2OS19fAjmhQ+T1Md8xqJ
	 GH8mWRfrnvVb5q5O9NrN2ulEze1WlabYcjEJLKVPzxdxYhZ7/PYZNvdcxzwrpjPLLG
	 leslkTzTI1Cgbq1ifmlvNLsA2xBR8jZyfalzqnYM1OUrKISPIp9bCDi/4h/bDS1dIv
	 Q4KDvlYEe6ySkcNcMQ7cndsIzfjrnFE6kkBFUDS8uZgl0hZWDCsJCaeg3brJjgFYMM
	 N8YGlwFDgNwOw==
Message-ID: <sashiko-outbox-278607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 74/83] selftests/splice: test splice() from a file
 into a pipe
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:02:44 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1rsu889fu73ib54aazamiob9jng7x833
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8FF04A0019
X-HE-Tag: 1797624166-869934
X-HE-Meta: U2FsdGVkX19k64wkMEP2XxdRstC17/6TUF+oYV53CIdTRKWFdVvE0xBxd7rJ74tNW0M7OaJGGAzr2FCs3BBquyVshw/3+BUGa7sZO+gg3Gfn/AWTYI1upTKrGO2kKbYA8ioVCmcgt2A4PXwJrM+x6pQZ9Q5S1M/U7WF6k3OhM3aUrBzwChQ6Tyxb4n+aM0HNowFgW0w9qnbtkCdfaZ2slRywA4KmgXVNXTrSFt2bgCWku8FQLaVQHNLnmqhmTDML7gZqFLXe3zFNnZtjPC9Aoo49n+2wG026MrPfTFlwCDx3UcwxdfRQFN/uqpxEqRamUKXOQkEouLGTN1OtxzBWonlNLTeVRX9L75kzTYx/PrSC/cpzkDSlH6atgmEQeK2HOlTpFFtwHKuChbUN2Z1ccivgBO9BM0zTEci/KejPhAd2pg8+7gSSHYvL0gKpk7YaTuPhY9hIdC2h0lqZs1TjJWkwC37ESygStGF+k0HmX8oMdYVyJdOs5FzwICM1tTFbhM6TSPbXCJ1k2fPytwGbll4zeceARHdyRgzC9dbcNyaBvvl5M1nP2HK+sM0GcrcXC2VG2G05I3Wrobo+qONu8X7A900HeL5ZsOylN/innuy3XFIJV0uo4ae+XeFab7uXa5rFiMkWbfAg/4W2xnJPX+NIaSNFGYbaxk003mTvVcsNOP6ZSSEeFKiExAjtMGR3jyIqLzApJADvdWjefCNDDC3Fa1qKttWD86JZ3AWiqVG817G6J57vLxb3t5fofl7Xlwq2bGqtrYQwkrUu9EAhDszRHxYgnipuS0scvgoL2+SwoKsBMp1qM3nc7AApGp+ZzNzYU/5amAIIJ2LVyW/Xq8hGkz7c+qup8JdEsIrtCS2Dbbx6M0Txq165TIN8VZsS+hWQ9bM2k75K8kE1OesJz/NRDjjt/K6VKLJSiuggZVnxT0Zd3/lt7wExvyBKUbFDyXva6xgXvR54bC2u5J9
 1f7r+hn7
 WFPr+FM5dZX33v4CPLVZgOoQ6T517FklNC7iv37vAWcZ1Bj/Vge7AWgK0DGwByL0sEgmi1wnqpSwZD9wk6uAHq/e1tGSQLMg7nEfyZC23GG7xyy1j8Bk5fkoaFjG3Fj00dFW0gG7Tvw/EeY9uYFQxchBVIas7kQq/rgkhp+x0zpwLXgUvjpNLFMs4P3hGrm2YG307vcEjE00vPrmXinhNLGrABuBrNxRJsN6Lzr2r3PElgtupDLEKeQmasPTIJOcMbwFnZ9GIYqyfN743quGle4cQWMjLk8BZHKvLrLLbpzp1E1RbCAtVTtIFFY9jBfS4A71grMenZSHdEPV92G9yS0vlKc74lD+OrXo3h3G2zbN+HEE5tk/rJsdhrSfLalgAt8s5T2Iicu6QQRPmKsTNH9YeGjIXashPC7225XuOOSzpf7y0sgkzkGGrDloQ1Kw2axoXwrGBDBMJ1jdeTEGU2n0aS9JfnRv2UuNGU/shh7zIO31y1qEmezzeyCEoxDnAE5o6eOyMRpC9hUF0jcumnWqKT51eRSozQ4ezyjHsr9P77ZBZUSe9zLbQfhBUxdOwUqLwEP5NVNO4zhLh6jnyRhUvJmxB9Sh5yYv1/tJJl5pf3gDMIVN5ApVlzCvDNyiojBm+YkshbyY23AS3lz/EVVxjB0KS1QDXie7imwo524rSN5xaLqPkWB71uAsHNF0en+vhyRC4SexiP9eqaIy4Jvepfb4kX1xszjZjo9We4QgxLyBnZ+vT68l8wft//A9JcV4B8cGaZySb/2xGd3TcM27G5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] selftests/splice: predictable /tmp paths allow symlink
  clobbering as root
- [Low] selftests/splice: missing -lutil in Makefile for openpty() in
  splice_file
- [Low] selftests/splice: missing SKIP for optional PTY, inotify, and
  pipe resize
- [Low] selftests/splice: fixed 4 MiB FILE_SIZE breaks on 256 KiB page
  kernels
- [Low] selftests/splice: open-coded O_NONBLOCK fcntl instead of
  set_nonblock()
- [Low] selftests/splice: unaligned char buffer cast to struct
  inotify_event *
- [Low] selftests/splice: blocking FIFO O_WRONLY open before checking rd
  in fsnotify
- [Low] selftests/splice: leak global failslab ignore-gfp-wait on ASSERT
  in no_memory
- [Low] selftests/splice: leak /tmp FIFO file on ASSERT failure in
  fsnotify
- [Low] selftests/splice: leak /tmp backing file when FIXTURE_SETUP()
  fails
- [Low] selftests/splice: one-shot setitimer() race hangs tty_signal()
- [Low] selftests/splice: leak and race on global failslab knob in
  no_memory()
--

commit 5abb2f22b9c244dc01d4ffd1bbb2e31d071a123a
Author: Christian Brauner <brauner@kernel.org>

selftests/splice: test splice() from a file into a pipe

This patch adds a new splice_file kselftest covering splice() and sendfile()
from regular files, /dev/zero, and ptys into pipes, including offsets, pipe
capacity limits, fsnotify events, and slab allocation fault injection.

> diff --git a/tools/testing/selftests/splice/Makefile b/tools/testing/self=
tests/splice/Makefile
> index b835c92879229..5012a33030b25 100644
> --- a/tools/testing/selftests/splice/Makefile
> +++ b/tools/testing/selftests/splice/Makefile
> @@ -2,7 +2,7 @@
>  CFLAGS +=3D -O2 -Wall -pthread $(KHDR_INCLUDES)
> =20
>  TEST_PROGS :=3D default_file_splice_read.sh short_splice_read.sh
> -TEST_GEN_PROGS :=3D splice_socket
> +TEST_GEN_PROGS :=3D splice_file splice_socket

[Severity: Low]
Should LDLIBS include -lutil for splice_file?

splice_file.c calls openpty() in TEST_F(file, tty) and TEST_F(file,
tty_signal), which lives in libutil on glibc < 2.34 and fails to link
without -lutil on those toolchains.

> diff --git a/tools/testing/selftests/splice/splice_file.c b/tools/testing=
/selftests/splice/splice_file.c
> new file mode 100644
> index 0000000000000..d20e6c15ee225
> --- /dev/null
> +++ b/tools/testing/selftests/splice/splice_file.c

[ ... ]

> +#define FILE_SIZE	(4 << 20)

[Severity: Low]
Does hardcoding FILE_SIZE to 4 MiB break on 256 KiB page kernels?

A default 16-page pipe is 4 MiB under CONFIG_PAGE_SIZE_256KB, which trips
ASSERT_LT(self->pipe_size, FILE_SIZE) in FIXTURE_SETUP(file) for every test
case.  TEST_F(file, fill) and TEST_F(file, no_memory) also compute target
pipe sizes (4 * self->pipe_size and 32 * page) that exceed 4 MiB; sizing the
backing file dynamically from self->pipe_size and self->page_size would
avoid this.

[ ... ]

> +	snprintf(self->path, sizeof(self->path), "/tmp/splice_file.%d", getpid(=
));
> +	self->fd =3D open(self->path, O_RDWR | O_CREAT | O_TRUNC, 0600);
> +	ASSERT_GE(self->fd, 0);
> +	ASSERT_EQ(write(self->fd, self->buf, FILE_SIZE), FILE_SIZE);

[Severity: Medium]
Can a local user pre-create /tmp/splice_file.<pid> as a symlink to clobber
an arbitrary file when this test runs as root?

open() uses O_CREAT | O_TRUNC without O_EXCL or O_NOFOLLOW on a predictable
PID-based path in world-writable /tmp, and upstream kernels default
fs.protected_symlinks to 0.  TEST_F(file, fsnotify) also creates a
predictable /tmp/splice_file.fifo.<pid>; creating temporary files inside a
private 0700 mkdtemp() directory or with mkstemp() avoids both.

> +	ASSERT_EQ(lseek(self->fd, 0, SEEK_SET), 0);
> +	ASSERT_EQ(pipe(self->pipe), 0);
> +	self->pipe_size =3D fcntl(self->pipe[1], F_GETPIPE_SZ);
> +	ASSERT_GT(self->pipe_size, 0);
> +	ASSERT_LT(self->pipe_size, FILE_SIZE);
> +	self->page_size =3D sysconf(_SC_PAGESIZE);
> +	self->junk =3D calloc(1, self->page_size);
> +	ASSERT_NE(self->junk, NULL);

[Severity: Low]
Does an assertion failure here leak /tmp/splice_file.<pid> on disk?

kselftest_harness.h keeps *_metadata->no_teardown set until
FIXTURE_SETUP(file) returns normally, so if write() or any later ASSERT_*
in setup fails, FIXTURE_TEARDOWN(file) does not run and self->path is never
unlinked.

[ ... ]

> +	fcntl(self->pipe[1], F_SETFL, fcntl(self->pipe[1], F_GETFL) | O_NONBLOC=
K);

[Severity: Low]
Can this use set_nonblock() from ../pipe/pipe_util.h, which splice_file.c
already includes?  The same open-coded fcntl() call also appears in
TEST_F(file, tty).

[ ... ]

> +TEST_F(file, fsnotify)
> +{
> +	char fifo[PATH_MAX], ev[4096];
> +	struct inotify_event *event;
> +	int ino, rd, wr, mask =3D 0;
> +	ssize_t n, pos;
> +
> +	snprintf(fifo, sizeof(fifo), "/tmp/splice_file.fifo.%d", getpid());
> +	ASSERT_EQ(mkfifo(fifo, 0600), 0);

[Severity: Low]
Does an assertion failure in TEST_F(file, fsnotify) leak
/tmp/splice_file.fifo.<pid>?

Because fifo is a stack-local path unknown to FIXTURE_TEARDOWN(file), any
failing ASSERT_* before unlink(fifo) aborts via __bail() and leaves the
FIFO behind in /tmp.

> +	rd =3D open(fifo, O_RDONLY | O_NONBLOCK);
> +	wr =3D open(fifo, O_WRONLY);
> +	ASSERT_GE(rd, 0);
> +	ASSERT_GE(wr, 0);

[Severity: Low]
Can open(fifo, O_WRONLY) hang indefinitely if opening rd fails?

Without O_NONBLOCK and with no open reader, fifo_open() blocks in
wait_for_partner() until the harness timeout kills the test.  Moving
ASSERT_GE(rd, 0) before opening wr avoids the hang.

[ ... ]

> +	for (pos =3D 0; pos < n; pos +=3D sizeof(*event) + event->len) {
> +		event =3D (void *)(ev + pos);
> +		mask |=3D event->mask;
> +	}

[Severity: Low]
Is casting the char array ev to struct inotify_event * safe on
strict-alignment architectures or under UBSan?

ev only has 1-byte alignment, whereas struct inotify_event contains 32-bit
fields.  Aligning ev to __alignof__(struct inotify_event) matches the
inotify(7) requirement.

[ ... ]

> +TEST_F(file, tty)
> +{
> +	int master, slave;
> +	char in[16];
> +
> +	ASSERT_EQ(openpty(&master, &slave, NULL, NULL, NULL), 0);

[Severity: Low]
Should this call SKIP() with a reason instead of ASSERT_EQ() when openpty()
fails due to missing CONFIG_UNIX98_PTYS or /dev/pts?

The same applies to openpty() in TEST_F(file, tty_signal).  Similarly,
TEST_F(file, fsnotify) asserts on inotify_init1() instead of skipping on
ENOSYS (and tools/testing/selftests/splice/config omits
CONFIG_INOTIFY_USER=3Dy), and TEST_F(file, no_memory) asserts on F_SETPIPE_=
SZ
instead of restoring FAILSLAB_GFP_WAIT and skipping as TEST_F(file, fill)
does (which triggers on 64 KiB page kernels where 32 * page exceeds the
default 1 MiB pipe_max_size without CAP_SYS_RESOURCE).

[ ... ]

> +TEST_F(file, tty_signal)
> +{
> +	struct itimerval it =3D { .it_value.tv_usec =3D 100000 };
> +	struct sigaction sa =3D { .sa_handler =3D sigalrm };
> +	int master, slave;
> +
> +	ASSERT_EQ(openpty(&master, &slave, NULL, NULL, NULL), 0);
> +	ASSERT_EQ(sigaction(SIGALRM, &sa, NULL), 0);
> +	ASSERT_EQ(setitimer(ITIMER_REAL, &it, NULL), 0);
> +	ASSERT_EQ(splice(slave, NULL, self->pipe[1], NULL, 4096, 0), -1);

[Severity: Low]
Can a scheduling delay between setitimer() and splice() lose the one-shot
SIGALRM and hang TEST_F(file, tty_signal)?

TEST_F(file, tty_signal)
  setitimer(ITIMER_REAL, ...)
  <preempted for >=3D 100 ms>
  <SIGALRM>
    sigalrm()
  splice(slave, ...)              <-- blocks indefinitely

Because it_interval is zero and sigalrm() is a no-op, an early timer
expiration leaves splice() waiting forever until the harness timeout kills
the test.  Setting a repeating it_interval and disarming the timer after
splice() returns would avoid this race.

[ ... ]

> +	/* Fault injection ignores allocations that may sleep by default. */
> +	if (knob(FAILSLAB_GFP_WAIT, &old, "N"))
> +		SKIP(return, "no fault injection for allocations");

[Severity: Low]
Can concurrent fault-injection tests race on the global
/sys/kernel/debug/failslab/ignore-gfp-wait knob?

Task A                            Task B
knob(FAILSLAB_GFP_WAIT, &old, "N")
  reads old =3D 'Y', writes 'N'
                                        knob(FAILSLAB_GFP_WAIT, &old, "N")
                                          reads old =3D 'N', writes 'N'
knob(FAILSLAB_GFP_WAIT, NULL, &old)
  restores 'Y' mid-test
                                        knob(FAILSLAB_GFP_WAIT, NULL, &old)
                                          writes 'N'  <-- stuck disabled

failslab.ignore_gfp_reclaim is a single system-wide boolean in
mm/failslab.c, so unsynchronized read-modify-write across parallel runs can
restore it mid-test or leave it stuck at N afterward.

[ ... ]

> +	/* The task has spliced before, into a pipe of the usual size. */
> +	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, page, 0), page);
> +	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, page), 0);
> +	ASSERT_EQ(fcntl(self->pipe[1], F_SETPIPE_SZ, big), big);
> +
> +	/* The next allocation of this task fails. */
> +	ASSERT_EQ(pwrite(nth, "1", 1, 0), 1);

[Severity: Low]
Does a failure in any of these ASSERT_EQ() calls leave global
failslab/ignore-gfp-wait set to N?

On failure, __bail() runs FIXTURE_TEARDOWN(file) and aborts without
reaching knob(FAILSLAB_GFP_WAIT, NULL, &old), permanently mutating global
failslab state for later tests.  Performing the splice and F_SETPIPE_SZ
setup before toggling FAILSLAB_GFP_WAIT and restoring the knob on failure
avoids leaking it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D74

