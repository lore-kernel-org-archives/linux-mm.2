Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0ED6C606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIAYg6sU
Received: by kanga.kvack.org (Postfix)
	id 9F8B76B06D7; Fri, 18 Dec 2026 15:07:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D0536B06D9; Fri, 18 Dec 2026 15:07:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90D6D6B06DA; Fri, 18 Dec 2026 15:07:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6BF866B06D7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:07:58 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4AEEE160930
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:57 +0000 (UTC)
X-FDA: 85558189794.06.037F351
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 99046140014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cIAYg6sU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624475;
	b=28JyUpV1LrgLU1jaPSpS/DXpLb8Gz5RDGmDuCwjQbUjrR80LpTYKcJNVjU2cWLzzqEq7+m
	lb8PpE3Bbsy0hF9t8yd7FuMub00yqpYEQI1a1gBCYR0mUTax6MnKd+jR6BNJ7pZAh3liCm
	mklmDcEv7ropL3ixvmtBAVSf7Sw6q1k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624475;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ScbQ8ydRmSBZwqCe3cSPGAgZRrs7n4Z6kKTeJRUjstU=;
	b=F4hO7xwOUyIhh57dKxnjpUD0FqFatF9oe7BlDaeBMtQ69ch5Dq+RNk+cQV3Rn1x0PM6Ufv
	NXYtHORozTHsO1/J9NObXncjR3p+jzyntj7ZMmW2CZF761HvXeRUdfRDv3mb8eDgTL1Tkt
	c81731/URFHEQPw2/RWD64T/r8QsoZk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cIAYg6sU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DF0B60C9F;
	Fri, 18 Dec 2026 20:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11CA01F000D9;
	Fri, 18 Dec 2026 20:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624474;
	bh=ScbQ8ydRmSBZwqCe3cSPGAgZRrs7n4Z6kKTeJRUjstU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIAYg6sU5mSf9tzR7DPej/Gsp6/dfz021lIYyKrzxDnDY32HKrmy+kP5/xTo15qIH
	 qfy/7/7nsBcr3Fwq3Whr2IZtJFY7l1PP8fnxpCGBNbucfmjzoGVB07VSNkU5IPpQIQ
	 ccnsU34zkiv/4OIb/cn0bDTYHdHxnkZ1USYBIjeG2rd81xhJvWqzefrKwO/mvdfkD+
	 JDknojOLpZuJndyemZfpOa379GRJwuGtyicKQxf8Q3DkWJ3VY89D9YsHXY/NLL1F4g
	 o2TzBdu9UOytYacOl0wJwJ9RVZh6VPwnj05xfvfirD73+1AqgDGh9coAonCe0IlOJj
	 Kh9bNlQZTRiuw==
Message-ID: <sashiko-outbox-278620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 78/83] selftests/pipe: test data integrity with
 concurrent users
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-78-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-78-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:07:53 +0000
X-Rspamd-Queue-Id: 99046140014
X-Stat-Signature: 86z7es1eqt84fmnz7xfjggy8w9z5rmpt
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797624475-584075
X-HE-Meta: U2FsdGVkX1+eYfVMl43Mkb/J6gvWF/MpYCCvhn28BjBxdP0p90+kd9QdbOikYqtJ2VhMBDD+nq76ilrzCdxP0LTygpv4T1lOUwm2EDLpKz9QXSQhpECxuQpXtRNEVPRCTvprEWuX5MnQGbOA+Pz0dBDzZQ1Vo1siGTTaTVGEnalSwzjk48QqljdkuVGqe0En3mY3Q3txBwBdvDwyd0JyvMp9kcrB2bLmAzfXOnegpn55nuAAtNUK2gEkWbcyeqZG35nCm6F3CWn1wva58QxHxZtFxZAkcSEtocJT6GhYKDVSJJzGu+6wfjK95hP07wTEZXImEzNx/uo0gUFtrW9Pzp3KFUimHEvObBz7DYimDaMO0eVpDSr+McOFFsHNtiexXwi2I+1gkCDiDfvPJ01JA38sZrZ+pUt+0xkqQxvg5HOSWcJ6QrW0EhxQeLg7302P16L8YAYWB665zr6vbFnIqhYud/9DPh8zwvWfy/vXjl2XbS99H2mAEJlUCksSjadUZ0Dmjtr6HJ/+NnFvR0by6SiP8/L4Nx66eR1WC45D79WWaa1W82vaBaSmMUCInngboS025eybiRLr2fEnjaVTTMs5I3sMdNGfPBSdzhUcB89sKTZkFtcMHLuLCOQ166TN97ZlGZxwVb/nKydvlbjAUEwGR1vuVkKLOIY3LWFx3f26ga5Dy5wvpFjpdSFzHW5K4S3u0QfGg5JgNMnLRlUb/L2ng9oiFB0SM9gFtsP/VqwKa/wajtYAm1BQOxko8QVLtwtSM156e4F9fPqSwm0/drV44Q0pKm/8wr1JD9tPLX+UIPP0fMSOp3/hRUEmoj76gpe+GhP3kiucw9PbhzorJTl+jCzSnT/mE0JCz78WZNdczg/HRqErNk3NUmykc5T/Wup+xw+kxza7Acct1EI8WgiPw2xR6HfYMAKuheTH0dL66RBD95QSENkHy1AOXxISIyD06LT6pEHV86uTcy5
 M7Jh2r13
 QFmb2nhQHfpdzNrxXtoO3rDjXdaYcy6E6UTlUlOgXYf18b/5DRQNuGHQ2OagDmJLSWTMj0xeCfMkVvObOXCJr70fewRzd0hUt1dVxXWaPbjh1hzZxmiNEmWpg7s6GqpV4ULuEYc1SSaAzUu5+dNjlqmTDscBIqhdJYNqmshpvkzda8XWKjMNPRjTeUSKK69ycKwUhQOx+40Q8pn7FhAnlCV9mufq5P/N5PK0fYLZRobV2izlJDw0lcTEGQ5A2L714SPtpQvNyGaJykiCqy+UFdcsewZWsZf0fKD7q0jclvBRLn08znkLgFMIMUxOI5kr4BvkcRv6oCpKWtBf8B87fT4E16DE1B/p3j+9iOFPJZiTVcCNzUOHaeQswENpeaA0cbrSZoAm/TkF5/y5M1gLh+cbZ4GDXjIWjOPdeulqHu8noM4cNil3F7PHgzcS472p3zt24e+tlKrUCpw61vwc+dOTHZDR4qRU2q9h3WdU7Y6QWzADbCieptQpyW3Sf7oHv61Y7MVs1m3SYZJU9lNYIGPcfVwmvsv/TXm19E76bDuDTtlXTOizswuwsAS8um0F+5+K5/gPp7juIdJqiagsju1WxP80h8VtAFhFO/gkvcAyIElviT3Uqiu1u8lfWFpT0UZyDpWlZMIpecOsqE4uYUlKKRY1ONvZpYeuAajK4It+SMhQF4Gu5kkVsgDpE0FGFOhc7LjIUUhNVkXIrGuErESDhCNpJ+6GPNsEo5lPjHayS1igs1eNdDNo+DZkqkviNqpYdDtpgRB1Yuck=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/pipe: start_resizer() leaks infinite-loop child on
  ASSERT failure
- [Low] selftests/pipe: missing SKIP() for optional config prerequisites
  in pipe_integrity
- [Low] selftests/pipe: start_resizer() leaves fds 1 and 2 open in
  close_range()
- [Low] selftests/pipe: resizer holds write end open causing error-path
  hang
- [Low] selftests/pipe: contended.fill spins forever on early filler
  exit
- [Low] selftests/pipe: resizer holds read end open causing write hang
- [Low] selftests/pipe: splice_chain feeder leaks open socketpair
  descriptors
- [Low] selftests/pipe: missing settings file caps pipe_integrity at 45s
  timeout
- [Low] selftests/pipe: stream setup allocates unused 16 MiB memfd for
  anon tests
--

commit b49edf158452aa12bd97d2680cd75d99b13a6252
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test data integrity with concurrent users

This commit adds the pipe_integrity selftest to verify that data sent
through a pipe arrives once, complete, and in order under concurrent
readers, writers, splice/vmsplice users, page faults, and pipe resizing.

> diff --git a/tools/testing/selftests/pipe/pipe_integrity.c b/tools/testin=
g/selftests/pipe/pipe_integrity.c
> new file mode 100644
> index 0000000000000..ff4715729f371
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_integrity.c

[ ... ]

> +/* Keep changing the size of the pipe until killed. */
> +static pid_t start_resizer(int fd)
> +{
> +	static const int sizes[] =3D { 1 << 16, 1 << 20, 1 << 17, 1 << 18 };
> +	unsigned int i =3D 0;
> +	pid_t pid;
> +
> +	pid =3D fork();
> +	if (pid)
> +		return pid;
> +	/* Hold on to nothing else. Others wait for EOF on what we inherited. */
> +	if (dup2(fd, 0) < 0 || syscall(SYS_close_range, 3, ~0U, 0))
> +		_exit(1);

[Severity: Low]
Should close_range start at fd 1 instead of 3 here?  The resizer only uses
fd 0, and if the test is invoked with stdin and stderr closed, pipe() in
two_readers can assign p[1] to fd 2, leaving the write end pinned open in
the resizer so the readers never see EOF.

> +	for (;;) {
> +		/* Fails if what is in the pipe doesn't fit which is fine. */
> +		fcntl(0, F_SETPIPE_SZ, sizes[i++ % ARRAY_SIZE(sizes)]);
> +		usleep(500);
> +	}
> +}

[Severity: Medium]
Does this leak an infinite-loop child process whenever an ASSERT_* fails
after start_resizer()?

In kselftest_harness.h, __wait_for_test() only kills the process group on
timeout, not when a test child aborts via ASSERT_*.  Since resizer is a
local variable with no teardown cleanup, an assertion failure in
atomic.many_writers, two_readers, or splice_chain orphans it permanently.

The orphaned resizer keeps stdout, stderr, and the pipe open, which can
hang test runners waiting for output EOF.  Setting PR_SET_PDEATHSIG with a
getppid() check (or tracking resizer in fixture teardown) would prevent
this.

[ ... ]

> +	resizer =3D start_resizer(self->wr);
> +	ASSERT_GT(resizer, 0);
> +	close(self->wr);
> +	self->wr =3D -1;
> +
> +	for (i =3D 0; i < NR_WRITERS * NR_RECORDS; i++) {
> +		ret =3D read_full(self->rd, rec, variant->record);
> +		ASSERT_EQ(ret, 1);

[Severity: Low]
Can holding self->wr open in the resizer turn a writer failure or dropped
record into a timeout hang?  If any atomic_writer exits early, read_full()
blocks waiting for more records instead of seeing EOF and letting
wait_all() report the failing writer.  Passing self->rd to start_resizer()
instead, as two_readers and splice_chain do, avoids pinning the write end.

[ ... ]

> +	/* Through the read end so that the readers get to see EOF. */
> +	resizer =3D start_resizer(p[0]);
> +	ASSERT_GT(resizer, 0);
> +	close(p[0]);
> +
> +	for (i =3D 0; i < NR_RECORDS; i++) {
> +		record_fill(rec, PIPE_BUF, 0, i);
> +		ASSERT_EQ(write(p[1], rec, PIPE_BUF), PIPE_BUF);
> +	}

[Severity: Low]
What happens here if both counting_reader children exit early on error?
Because resizer still holds p[0] open, pipe->readers stays non-zero, so
once the pipe fills (the loop writes 8 MiB into at most a 1 MiB pipe)
write() blocks until the harness timeout instead of getting EPIPE/SIGPIPE
and letting wait_all() report the reader exit status.

[ ... ]

> +TEST(splice_chain)
> +{
> +	pid_t feeder, drainer, resizer;
> +	unsigned char *map, buf[65536];
> +	int file, p[2], sv[2];
> +	size_t got =3D 0, i;
> +	ssize_t n;
> +	int status;
> +
> +	file =3D memfd_create("pipe_integrity", 0);
> +	ASSERT_GE(file, 0);
> +	ASSERT_EQ(ftruncate(file, CHAIN_SIZE), 0);
> +	map =3D mmap(NULL, CHAIN_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, file=
, 0);
> +	ASSERT_NE(map, MAP_FAILED);
> +	for (i =3D 0; i < CHAIN_SIZE; i++)
> +		map[i] =3D chain_byte(i);
> +	ASSERT_EQ(pipe(p), 0);
> +	ASSERT_EQ(socketpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);

[Severity: Low]
Should missing optional kernel features call SKIP() with a reason string
instead of failing with ASSERT_*?

On kernels without CONFIG_MEMFD_CREATE or CONFIG_UNIX, memfd_create()
returns ENOSYS and socketpair(AF_UNIX, ...) returns EAFNOSUPPORT or
EPROTONOSUPPORT.  FIXTURE_SETUP(contended) and FIXTURE_SETUP(stream) have
the same missing ENOSYS skip.

In atomic.many_writers, memfd_create() is only called in the forked
writers, so without CONFIG_MEMFD_CREATE all writers exit immediately while
the resizer holds self->wr open and the parent blocks until timeout.

> +
> +	feeder =3D fork();
> +	ASSERT_GE(feeder, 0);
> +	if (!feeder) {
> +		size_t left =3D CHAIN_SIZE;
> +
> +		close(p[0]);
> +		while (left) {
> +			n =3D splice(file, NULL, p[1], NULL, left, 0);
> +			if (n <=3D 0)
> +				_exit(1);
> +			left -=3D n;
> +		}
> +		_exit(0);
> +	}

[Severity: Low]
Does feeder leak sv[0] and sv[1] open after fork()?  If drainer exits early
on a splice() error, resizer keeps p[0] open so feeder blocks once the pipe
fills while still holding sv[0], causing the parent's read(sv[1], ...) to
hang until timeout instead of seeing EOF.  Closing sv[0] and sv[1] in
feeder (or creating the socketpair after forking feeder) avoids this.

[ ... ]

> +			for (;;) {
> +				if (write(self->p[1], out, sizeof(out)) < 0)
> +					_exit(0);
> +			}
> +		}
> +	}
> +	close(self->p[1]);
> +
> +	while (got < FILL_SIZE) {
> +		n =3D read(self->p[0], buf, sizeof(buf));
> +		ASSERT_GT(n, 0);
> +		for (i =3D 0; i < (size_t)n; i++) {
> +			if (buf[i] =3D=3D 'w')
> +				continue;
> +			if (buf[i] !=3D fill_byte(got))
> +				break;
> +			got++;
> +		}
> +		ASSERT_EQ(i, n);
> +	}
> +
> +	ASSERT_EQ(waitpid(filler, &status, 0), filler);

[Severity: Low]
Can this loop spin forever if filler exits early or trailing bytes are
lost?  Because the competing writers keep feeding 'w' bytes into self->p[1]
indefinitely, read() never returns EOF and the parent never reaches
waitpid(filler, ...) until the harness timeout kills the test.

[ ... ]

> +FIXTURE_SETUP(stream)
> +{
> +	unsigned char *map;
> +	size_t i;
> +
> +	self->memfd =3D memfd_create("pipe_stream", 0);
> +	ASSERT_GE(self->memfd, 0);
> +	ASSERT_EQ(ftruncate(self->memfd, STREAM_SIZE), 0);
> +	map =3D mmap(NULL, STREAM_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, sel=
f->memfd, 0);
> +	ASSERT_NE(map, MAP_FAILED);
> +	for (i =3D 0; i < STREAM_SIZE; i++)
> +		map[i] =3D stream_byte(i);
> +	munmap(map, STREAM_SIZE);
> +}
> +
> +FIXTURE_TEARDOWN(stream)
> +{
> +	close(self->memfd);
> +}

[Severity: Low]
Does FIXTURE_SETUP(stream) need to allocate and populate the 16 MiB memfd
when variant->file is false?  For anon_64k_4k and anon_100k_64k,
stream_producer() is passed -1 and self->memfd is never used, so guarding
the setup and teardown with if (variant->file) avoids the wasted memory and
fill loop (and lets the anonymous variants run without CONFIG_MEMFD_CREATE).

[ ... ]

> +TEST_F_TIMEOUT(stream, pipeline, 120)

[Severity: Low]
Does tools/testing/selftests/pipe/ need a settings file with a higher
timeout?  Without one, tools/testing/selftests/kselftest/runner.sh caps the
entire pipe_integrity binary at kselftest_default_timeout (45 seconds),
which defeats the 120-second per-variant timeout requested here on slower
or debug kernels under make run_tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D78

