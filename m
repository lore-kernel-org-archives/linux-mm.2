Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A669606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJRE8Wnu
Received: by kanga.kvack.org (Postfix)
	id 35F1C6B06BC; Fri, 18 Dec 2026 15:03:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30F7C6B06C0; Fri, 18 Dec 2026 15:03:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2261E6B06C2; Fri, 18 Dec 2026 15:03:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F2DBB6B06BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:03:47 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 660B28099A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:03:47 +0000 (UTC)
X-FDA: 85558179294.28.15B4647
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9F64EC0007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:03:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cJRE8Wnu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624225;
	b=sZyf+vvsJNcpA47RBaanraDsyJcMUmsDM+14EeD5RbroRMDHHphB2rghYdClwIJLBk/CEx
	yBg+Ohpp4+R0UOdLsxOifEaw9g+z3H6CdYVVxjXWjxc9rkoBzIZXQbjVqNQKEJQH1lSUZG
	x7N3mX5IyQz1955cXD5OTr1GLi+U0io=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624225;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=janeWLwTmzZSKkIJYLQ+4hSWErxJYAIu0KW8KWwR7Rs=;
	b=FSX53NLkGg9be6WnF3REnGGjvR5PljupZCsSwZ5MroovlAj7Q27K59HYZe83+XQzveoMI7
	1etIjaV9zrymL8HxXPlQqyHfhnznaQ4xhlysKwoYdbBgmwR8c+tt+PEGyD1THwf2ock0Xb
	525j9YAmWwa1TYOMzXLBrW8U9BxpdsI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cJRE8Wnu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D52CC42DF8;
	Fri, 18 Dec 2026 20:03:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4776A1F000D9;
	Fri, 18 Dec 2026 20:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624224;
	bh=janeWLwTmzZSKkIJYLQ+4hSWErxJYAIu0KW8KWwR7Rs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cJRE8WnueUEYwwuiofv1tpZAVYBni/GLxcMSsRxpKXPXdB6KdQph6OqX7gEaBkArl
	 gp4LvwHKaSWi/MDaEbBNvJulbyjO9rvpswYSnR5a10Fb4PLl2oExBIlVHrCCVZzru2
	 Xu5lnY38jomI8OAUITKOgUtOBMUFWtuubFMApktP2Rpmh/wKdqphOxpkTWSSTnICba
	 bvs2rT0SrBSgHrHNPOh8sJcxfkoiMLpNDEPn6hFy7jfzWiLRm02CpesN+eLtgUGUCj
	 t+51tlFst8qNQCn4HL6It7X6avWmN4xnLTHZAoHLstW4MwOtw4Fek4L/Iz7LlOc57d
	 DHA1I8N6hE0Gg==
Message-ID: <sashiko-outbox-278608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 75/83] selftests/splice: test splice() out of a
 pipe, tee() and vmsplice()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-75-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-75-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:03:42 +0000
X-Stat-Signature: t6cjxnx5fxcqypaaofkeo9aruxwkwo9r
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9F64EC0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797624225-584684
X-HE-Meta: U2FsdGVkX19z03Z3pY57usgCsieVlwGyfiXYwcbYQ9ZPIYoZO9c3vtsHiiqiDcmx1HaqyOI+ho6H3qtpCletLjiPhW+5k8iwyhhv6VSOB1xFjvXbSM405TB2zxqpE2VW0qi5+eSkQ0MFiUWoVknxs8sNARc+bRobgISyPbcsGPMkM/EIMmd48ZTYr/Ea1Nv6s2GJ9OZkIU9RzuAOiFh0IHnPlSic1xL47XX7EY6gzXZR7hSrKcDhJXtxRaLz01VozFlLlH1t7w+Mqp0FVmjn6+vsN/8v1fVQ5St4z7H8XTd2XTjAG3dMq8XYpeObGj7kxBBe1wwdjlnp8S8GrMEui7p8PjTheSvkMLnYUeQ536Uovm5F16jrV5rAlRdUU+IWj/R9tU3aIlE4h38uQyR9JVCmAfa7JD6ATCqxAEJZS6S/gmZQ5uVFwsQhE/auEQSFUuaFV31nlSa+oFLTI0+oiS5YaeIJVQPg9QrKj5snKDnGV+RN9z+4kkXxx7xCG2TlRursWF72XreHkAMaG9a5RBTT/9PDS2ishWJtA54oCnGFPKg17lBxeL9l9rve4BEO0RjkOvr6Q4wZOTwkElDiCx8n6uj2ZlhUNphtrd8zNtCITU7aGVyGsvgHEFhpWYIQRbqtajlK4k//Vx2n0McmNo6Pqg+SFoCcRaAfVCLLFyTg/j1X59e85yQHHaItSH1PEkXaRa7EAAXzwDoUUAGc8D4VRb0Rjxui/bYaj57bqdTxkl8RFzjy9xJBKJFODHTAcijoE0u7f0OQykOG3Nbnf6bRkcpX1rrc/NKYvqrMcP9nW9A/r2n8GdayuvhHWcWpuJxp2K2nwRiG2PdAc0bMst7sJwz2nMILu8Rr96yXsr9f51FjFuiWyYrFkdSzsWCwKgn8BTCrE1u4BIpr5228ur2EUPmgnCYWLm8dpExL/pPUKTJMdtYVnuvWz4OQP1RSmuRc15apa89EOGoSGh5
 /HX/T5Ic
 sKa/5ks5Kr654npbNkhOe8BgbZThMBbqf5ofHSCn5Kf7nFVvuKcgaIYA4lwSTaolZRbl7+ciK8ykZSHf3aUu0C/hD2lmRV1qKxOmnV6stFeGG3wSeRMU7yG2FA5XpWlGqvPB6e+lcAVWLtcxf03RsPyHO7cXcE4qpWrli81ev7GyTFXQ3vuT+D7WIafAYJSO7SxP/BLltG9tNwKv1RhsY9TpoD79IdqRgUDUxdwLmL3IUn6YmZajBiejY1uS3/fctSkfy5CNtCUlM6f75rudlrQaiUyCIo/yWeyusR49jMfzYKVEsZzzU04XV3BtoAMAxYBgM0r1xyvavX6fHkTDxR5RjzscADMbeu0t1URrMo5C19Vu9sc8OYZiTTibLIBzuBkR58eqCTWLoPCVe7BeK/JSHwFbRZQYmvPiWr9/s1DLw1LWFXHaVErLAB9Jai2RZL2Pdt+HGhYB9qABorYbcf8shceVDG0bVOvTiF2gha2xNXmAcMDt2zIu9wW+G3pCgTre9KleIepQECHcYlVT9HGLZjopTOQvwHeUw6guYcW5NMPVfrotE/lBCugbc/omBAjpOrP4NCWEzSZbF99glELK8B8Yx7gaCHT22aVqEpbDlD1u0ed76oubEjBygFt4bVEQ6ag+8n/I6RojRUdtm0XG8fGC3mNWG/ivW08MzTQXPn9mTMaqD0TX+3cuWiU6qR5ZK7Vqd2rUqHFL8EFcqqyIgHyHllQXKjf74+jlqTjaHWkPE5nCvlqSMQflgzw/8OQys9bu16cv8LIVokcqb66ww0g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/splice: build failure from missing pipe_util.h
  helpers
- [Low] selftests/splice: FIXTURE_SETUP() fails instead of skipping
  missing features
- [Low] selftests/splice: orphan child processes leaked on ASSERT
  failure or timeout
- [Low] selftests/splice: temp file leaked in /tmp on setup failure or
  test timeout
- [Low] selftests/splice: predictable /tmp path without O_EXCL or
  O_NOFOLLOW
--

commit 06a1b41715dc5e2b769fa1b1e55932a3a54e976f
Author: Christian Brauner <brauner@kernel.org>

selftests/splice: test splice() out of a pipe, tee() and vmsplice()

This commit adds the splice_sink selftest to exercise splice() from a pipe
into files, sockets and terminals, along with tee(), pipe-to-pipe splice()
and vmsplice(), and adds a fill_fd() helper to pipe_util.h.

> diff --git a/tools/testing/selftests/splice/Makefile b/tools/testing/self=
tests/splice/Makefile
> index 5012a33030b25..8c2ee7345e4d0 100644
> --- a/tools/testing/selftests/splice/Makefile
> +++ b/tools/testing/selftests/splice/Makefile
> @@ -2,7 +2,7 @@
>  CFLAGS +=3D -O2 -Wall -pthread $(KHDR_INCLUDES)
> =20
>  TEST_PROGS :=3D default_file_splice_read.sh short_splice_read.sh
> -TEST_GEN_PROGS :=3D splice_file splice_socket
> +TEST_GEN_PROGS :=3D splice_file splice_sink splice_socket
>  TEST_GEN_PROGS_EXTENDED :=3D default_file_splice_read splice_read
>  LOCAL_HDRS +=3D ../pipe/pipe_util.h

[Severity: Medium]
Does adding splice_sink here break compilation of the splice selftests at
this commit?

between_retries() calls wait_exit(), and tee_signal_behind_splice() uses
nr_signals, count_signal and wait_exit(), none of which are defined in
pipe_util.h yet.  They are only introduced later in the series by commit
"selftests/pipe: test using a pipe while a splice() waits", which breaks
git bisectability.

> diff --git a/tools/testing/selftests/splice/splice_sink.c b/tools/testing=
/selftests/splice/splice_sink.c
> new file mode 100644
> index 0000000000000..76be893e983d1
> --- /dev/null
> +++ b/tools/testing/selftests/splice/splice_sink.c

[ ... ]

> +FIXTURE_SETUP(sink)
> +{
> +	int sv[2];
> +
> +	signal(SIGPIPE, SIG_IGN);
> +	ASSERT_EQ(pipe(self->pipe), 0);
> +	self->path[0] =3D 0;
> +	switch (variant->kind) {
> +	case SINK_FILE:
> +		snprintf(self->path, sizeof(self->path), "/tmp/splice_sink.%d", getpid=
());
> +		self->out =3D open(self->path, O_RDWR | O_CREAT | O_TRUNC, 0600);
> +		ASSERT_GE(self->out, 0);

[Severity: Low]
Can opening a predictable path under /tmp without O_EXCL or O_NOFOLLOW
truncate an unintended target?

With the default kernel sysctls (fs.protected_symlinks=3D0 and
fs.protected_regular=3D0), a pre-created symlink at /tmp/splice_sink.<pid>
causes O_TRUNC and splice() to overwrite the symlink target when the test
runs as root on a multi-user system.  Using mkstemp() or O_TMPFILE reopened
via /proc/self/fd avoids predictable names and symlink races.

> +		self->back =3D open(self->path, O_RDONLY);
> +		ASSERT_GE(self->back, 0);
> +		break;

[Severity: Low]
Does this leak /tmp/splice_sink.<pid> on disk if the second open() fails or
if a sink.file test times out?

kselftest_harness suppresses FIXTURE_TEARDOWN(sink) when an assertion fails
inside FIXTURE_SETUP(sink), and a test timeout kills the test process with
SIGKILL before teardown runs.  Unlinking self->path right after opening
self->back (and on error before asserting) or using O_TMPFILE avoids
leaving the file behind.

> +	case SINK_UNIX:
> +		ASSERT_EQ(socketpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);
> +		self->out =3D sv[0];
> +		self->back =3D sv[1];
> +		break;
> +	case SINK_TCP:
> +		ASSERT_EQ(tcp_pair(sv), 0);
> +		self->out =3D sv[0];
> +		self->back =3D sv[1];
> +		break;
> +	case SINK_TTY: {
> +		struct termios tio;
> +
> +		ASSERT_EQ(openpty(&self->back, &self->out, NULL, NULL, NULL), 0);
> +		ASSERT_EQ(tcgetattr(self->out, &tio), 0);
> +		cfmakeraw(&tio);
> +		ASSERT_EQ(tcsetattr(self->out, TCSANOW, &tio), 0);
> +		break;
> +	}
> +	}

[Severity: Low]
Should missing AF_UNIX, AF_INET/loopback or PTY support skip instead of
failing with ASSERT_EQ()?

On kernels built without CONFIG_UNIX, CONFIG_INET or CONFIG_UNIX98_PTYS, or
in minimal environments without loopback or /dev/ptmx, these assertions
report hard test failures instead of calling SKIP() with a reason as
splice_socket.c does in FIXTURE_SETUP(sock).  Having tcp_pair() return
-errno instead of -1 would let setup distinguish missing support from
unexpected errors.

[ ... ]

> +		if (taker_first) {
> +			taker =3D start_idle_taker(rd, out, len, use_tee, &one);
> +			ASSERT_EQ(wait_asleep(taker), 0);
> +		} else {
> +			ASSERT_EQ(write(wr, out, len), len);
> +		}
> +		/* It waits for the socket with the data in hand or for data. */
> +		splicer =3D start_retrier(rd, sock, len, &one);
> +		ASSERT_EQ(wait_asleep(splicer), 0);
> +		if (taker_first) {
> +			ASSERT_EQ(write(wr, out, len), len);
> +		} else {
> +			taker =3D start_idle_taker(rd, out, len, use_tee, &one);
> +			ASSERT_GE(taker, 0);
> +		}

[Severity: Low]
Can an assertion failure here leave the forked splicer or taker child
running after the test aborts?

kselftest_harness only kills the test process group on a poll timeout, not
on SIGABRT from ASSERT_* failures, and the children inherit the fixture
pipe and socket descriptors without setting PR_SET_PDEATHSIG.  Because an
orphaned splicer still holds self->back open, closing it in
FIXTURE_TEARDOWN(sink) never triggers EPIPE and splicer loops on
SO_SNDTIMEO indefinitely.

tee_signal_behind_splice() has the same issue on its assertions and when
wait_exit(teer) times out and returns -1 before killing teer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D75

