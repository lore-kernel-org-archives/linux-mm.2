Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D912606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2AMldeq
Received: by kanga.kvack.org (Postfix)
	id 4521F6B06D5; Fri, 18 Dec 2026 15:07:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4030B6B06D7; Fri, 18 Dec 2026 15:07:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 319D46B06D8; Fri, 18 Dec 2026 15:07:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0A1EC6B06D5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:07:38 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F0218A0981
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:36 +0000 (UTC)
X-FDA: 85558188912.27.1BDD278
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4A5E6C0004
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N2AMldeq;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624455;
	b=cHhKwv0pLdw8sh9phX89CfwbYf/fvA0juOqX8PsVrd53j4zLObS5AuyaaLpYYNAD0D+a6p
	AotK/PAbrLeTFocA5SaUGYf9cn6xNhEtgszw+Q0fevbUxHu8CIAsbK5SSoVbmY0VYn5buN
	7XuLdqL9Br4OQT2jY1bQHEh9W6vWnx8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624455;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8Pf+U1qr9bhl/C1hEvZdvuH0zyFfVTLWFY7xZ0CfXGI=;
	b=NuIzR7JGmIfpAate6yCGuvfd4V2vioTTzCugrd96oHtxEKNk2nPtVBABYAbZ3aHWngscih
	LG+WRtVi3S9utH8SfcjCWa/+HhX3s81MWk4/02lEpLcpgLot3P2Zm1iNGlfqN1g6rgJ3oJ
	9Da6/vDfUpwNwYGJ5ocLRX88lI2U5ac=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N2AMldeq;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2E5F613FC;
	Fri, 18 Dec 2026 20:07:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07461F000DB;
	Fri, 18 Dec 2026 20:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624454;
	bh=8Pf+U1qr9bhl/C1hEvZdvuH0zyFfVTLWFY7xZ0CfXGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N2AMldeqGsfJAWh2VFIPRF04jo/8HVBrpR3Agdsc2O4yrVG9y3Fhnp3ukpImTg42Q
	 I3ZrycO1oEItcjpeDZS+gB8VIhDuaIvsfbWmkc0jSU98j6gQpDyvBQ2gqHjlTpnmN0
	 g9VM4lpeo7pbVPGLrOWw8w5d9A6uGgzXe/rxIa1TBGVmAVKwcbFFNUOS6bgUMjOLw6
	 +quK7hqicvuNBoPkXoJ9jZxq5STu+sBII9osMbFjq9nS1yesHOHMcKsqXY632o1Lde
	 aoSvTCw8uWViyBpzOO8K2AxvuAt+IDrejYXkY0d1d4TIMyM8oU859nCb1teNEniWbr
	 KQVP3wU0W6UcA==
Message-ID: <sashiko-outbox-278619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 77/83] selftests/pipe: test page faults on the
 memory used for pipe I/O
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-77-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-77-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:07:33 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4A5E6C0004
X-Rspam-User:
X-Stat-Signature: y3egxb7okad1kkxpqpwekrm6eacgj3pa
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DIET_1,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797624455-347083
X-HE-Meta: U2FsdGVkX1+bsj4k9V9h+Vyvn3aeehmU83Xq46Jkcsd7F7UctD9SF/HtV3vVpbAxXgqtMonRHamQCt7rlLeNmZDB8DvFkUsiksUDqEZDtsENFGz9Ep0GK5cd97L+thLXcSmfxX/AHksyBEDWd9gKzzqY8M06RqzZjGS+7CZCJkW5hyiLiQvWeR297cYBzwViAfjvXv0xTfvd4cRiD0jkGANuW+tNq2T2/v/Sfp3UfAWLoDFAQBRISU3x9OEhkQiL0oVecDTML+B/80ymuNGNK5pAWWgDOvWxZQA8RVmEH+O+Ol0L0wJ+fcgQQVbKgMZ/5/4LydSpCQGtrsBfgjvP+n4sqmxiO4AHK0mTeHUmA4XlgUfsgceBlI0BdpyOL2wodbxILV2MpNVuESiW08PluSSGayUE2cOaYnJc9I9uhM5ls0gyHEkmZoaua/KvEOxfGp0Z3SAe/ygklVaQHS0EmooBH4XpPnzcOW83hks6lZLXj3NNbsJQvTiQR8uGBCp/whPA8pa1z33gkzC2bY/AdY/k6RJ4ob+jkDtA/9ToIbIzWIPxm5Fqc1lmPsvFMHzQdnJa0v7+k3p72yBWP29KIf02kZ5NAaA+PbZDUxEZ/mtq+33vKq+h1iwfCVM+2sUrXm7IXA/EjRYnS/Mdng9FPS4SDKWtS+okL1x/drfk1nKB0SGaf6zcsCZJ2v1cXTGZUr3EOHD7Dyr3jafcOLMv9InAHdP+gX7UaR1mTlqb+6sqhJNVIMDbUOgzr6a4LTIoEjrEo4rTttbjkCGRCwhcRjhBiBhQ7fBjuRVKUdVqBuFE1yyU2nqy0JGXcbub/I3sK2TEqf8+RK/ojoj5Dj7DvZiRMM0lldop3TLvxu+7rCkyOA0i3U/isDXeQ0Wi00PTgqThNcQCgeQxCyINOIqwg7JMTh5JoUK/gr5eXMyVpRExrvyx1LrVSHNvRYIh7yL9HV5LQUT3YgxmTKLu5/q
 8E3+K0w+
 xkf4EZqfHGWp0XqvKJ1afN6bRzUvVWHjui9u5dznI+yRaVEC88+RHEJiyQYrKOvvoVuac/VVTRnfTHcPTJYrMiDaLRPmBLjCLrhyn6vtma5gQ4TmgtEVJAbysT3qcQcOldiJgs4QmNJsi2lkhd2phFH44ezkvKa8GBL0+z+hdumWWX/mInpTHf+NTYEw5hnu6DWIonfaemeHnCaj3jyXKYDtfwZq8zcYZAthe5xcq1lLtQmc02BlLV3O0vx4zkRLE08RNQNji3uFXgMoqwemhlimQaQw7jC24avAz4bJs66rW8XOgScnVrtePNW41lUIIGHgj5fFVw3Ag0CNb/ZriPwbi+fX8XsqVMoAlrtJrnlN+KrOadD5OqNg6Rotu+Wxn5GCoJbLY059VmVxAWJdrQGHY+YFfiP0dRrb33cPvHTkYtGsQrogsOzpqxB9z3YuBfoe4lflt7IOPf0C7rTpgKfvzMVSqTF84kfzZkzLDoNZAgpMZryj/7NdEkoTsck9qQmvVsKQOACDsx2ePrme+RalDyP5klpojDxbU+o4qlKuWr9G5PzhHkiQ6g/Ygdj3Sfp6SjsJmgtWIC3iLajbGLG+wM7ipqJ0SCCtzarJjC54Bx9eDYUT6Ar1t9j846OVl6N6dE25Pshs4CauB0+hnZA+mON9y+7SBY+IPF9dBlJJm2AAvZERJNHynM/6c39/EIwRz/SJDfAqc8Nte1BVjZo9cqkl/ZUpX3jqg6dw6ftfhUskjk6s654vwEKzTiXHTC2SoA+AE7DyKgCr90JMjIpiciA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/pipe: hardcoded NR_UPDATES fails watch_queue_loss()
  on >4K pages
- [Medium] selftests/pipe: unguarded F_SETPIPE_SZ fails unprivileged on
  64 KiB pages
- [Medium] selftests/pipe: SKIP() masks failure in
  read_waiter_loses_tail_once()
- [Medium] selftests/pipe: uffd race in write_faults_wake_reader() &
  write_merge_whole()
- [Low] selftests/pipe: watch_queue_loss() fails without
  CONFIG_KEY_NOTIFICATIONS
- [Low] selftests/pipe: duplicate wait_sigio() as got_sigio() in
  pipe_fault.c
- [Low] selftests/pipe: blocking userfaultfd defeats poll() timeout in
  pipe_fault.c
- [Low] selftests/pipe: stack test fails on STACK_GROWSUP and narrow
  stack gaps
- [Low] selftests/pipe: forked children can deadlock as orphans on
  ASSERT failure
--

commit 8569f1bdb0f7a0d7df7cc2affce8e744dad1b2a0
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test page faults on the memory used for pipe I/O

Add a new pipe_fault selftest covering read(), write(), and vmsplice()
on pipes with unfaulted, unmapped, read-only, or userfaultfd-stalled
user memory, along with packet pipes and watch queues.

> diff --git a/tools/testing/selftests/pipe/pipe_fault.c b/tools/testing/se=
lftests/pipe/pipe_fault.c
> new file mode 100644
> index 0000000000000..22d02e73327c6
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_fault.c

[ ... ]

> +	for (i =3D 0; i < 4; i++) {
> +		size =3D i < 2 ? def : 4 * def;
> +		ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, size), size);

[Severity: Medium]
Can this F_SETPIPE_SZ call fail with EPERM when run unprivileged on
kernels with 64 KiB pages?

On 64 KiB page systems the default pipe size is 1 MiB, which equals the
default fs.pipe-max-size limit in pipe_set_size(), so growing the pipe
to 4 * def (4 MiB) requires CAP_SYS_RESOURCE.  write_fresh_big() has the
same unguarded F_SETPIPE_SZ of 64 * page_size.  Skipping on failure, as
read_batches_let_waiters_sleep() already does, would avoid breaking
unprivileged test runs on 64 KiB page targets.

[ ... ]

> +	ASSERT_EQ(wait_asleep(pid), 0);
> +
> +	ASSERT_EQ(kill(pid, SIGKILL), 0);

[Severity: Low]
If wait_asleep(pid) fails here, does the forked child remain alive and
blocked forever on its own unresolved userfaultfd?

A failed ASSERT_* aborts the test process with SIGABRT, and
__wait_for_test() in kselftest_harness.h only kills the process group on
timeout, so kill(pid, SIGKILL) is never reached.  The forked children in
read_full_pipe() and read_signal_behind_fault() can similarly deadlock
as orphans on parent assertion failures because they keep self->rd and
self->wr open respectively.

[ ... ]

> +	uffd =3D syscall(SYS_userfaultfd, O_CLOEXEC);
> +	if (uffd < 0 || ioctl(uffd, UFFDIO_API, &api))
> +		SKIP(return, "no userfaultfd");

[ ... ]

> +	ASSERT_EQ(pthread_create(&writer, NULL, vmsplice_thread, &call), 0);
> +	pfd.fd =3D uffd;
> +	ASSERT_EQ(poll(&pfd, 1, 10000), 1);
> +	ASSERT_EQ(read(uffd, &msg, sizeof(msg)), sizeof(msg));

[Severity: Low]
Does opening uffd without O_NONBLOCK defeat the 10-second poll() timeout
here?

userfaultfd_poll() returns EPOLLERR immediately whenever O_NONBLOCK is
not set, and pfd.revents is not checked for POLLIN, so poll() returns 1
right away and falls into an unbounded blocking read().  stall_range()
and release_fault() have the same issue across their callers; adding
O_NONBLOCK to stall_range() would also require read_signal_behind_fault()
to poll before calling read(uffd, ...).

[ ... ]

> +	ASSERT_EQ(pthread_create(&writer, NULL, write_thread, &call), 0);
> +
> +	/*
> +	 * The reader empties the pipe and sleeps. A kernel that takes the
> +	 * fault with the pipe locked keeps it out until the write is done.
> +	 */
> +	drain.want =3D (slots + 1) * page_size;
> +	ASSERT_EQ(pthread_create(&reader, NULL, drain_thread, &drain), 0);

[Severity: Medium]
Can reader drain the pipe before writer enters anon_pipe_write(),
allowing this test to pass without exercising the two-iteration wakeup
path?

Nothing waits for writer to hit its first userfaultfd fault before
spawning reader:

writer                            reader
                                  drain_thread()
                                    read() empties slots - 1 pages
anon_pipe_write()
  anon_pipe_write_reserve()
    pipe_free_slots() >=3D 2        <-- reserves both pages in one batch

Both pages are then faulted and committed together and reader is woken
once, so regressions in multi-iteration write wakeups go undetected.
write_merge_whole() has a similar race with its fixed 100 ms usleep():
if reader drains the pipe first, anon_pipe_write() sees an empty pipe
and skips the merge-with-fault path while still passing.  Polling uffd
for POLLIN before starting reader, as write_room_kept() does, avoids
both races.

[ ... ]

> +static bool got_sigio(int ms)
> +{
> +	struct timespec ts =3D {
> +		.tv_sec =3D ms / 1000,
> +		.tv_nsec =3D (ms % 1000) * 1000000L,
> +	};
> +	sigset_t set;
> +
> +	sigemptyset(&set);
> +	sigaddset(&set, SIGIO);
> +	return sigtimedwait(&set, NULL, &ts) =3D=3D SIGIO;
> +}

[Severity: Low]
Can this reuse wait_sigio() from pipe_util.h instead of duplicating the
sigtimedwait() logic?

[ ... ]

> +	EXPECT_EQ(row[0].buf[0], 'a');
> +	if (row[1].buf[0] !=3D 'b')
> +		SKIP(return, "the waiter got to the tail first");

[Severity: Medium]
Can SKIP() here mask a real failure from EXPECT_EQ(row[0].buf[0], 'a')?

If waiter erroneously consumes page 'a' so row[0] gets 'b' and row[1]
gets 'c', EXPECT_EQ() records KSFT_FAIL and continues, and SKIP() then
unconditionally overwrites _metadata->exit_code with KSFT_SKIP.  Using
ASSERT_EQ(row[0].buf[0], 'a') would preserve the failure.

[ ... ]

> +static char *below_stack(void)
> +{
> +	unsigned long start, below, gap =3D 256UL << 10;
> +	struct rlimit rl;
> +
> +	if (stack_bounds(&start, &below) || getrlimit(RLIMIT_STACK, &rl))
> +		return NULL;
> +	/* Stay clear of the limit and of whatever is mapped below. */
> +	if (rl.rlim_cur !=3D RLIM_INFINITY && rl.rlim_cur < (8UL << 20))
> +		return NULL;
> +	if (start - below < (64UL << 20))
> +		return NULL;
> +	return (char *)(start - gap);
> +}

[ ... ]

> +	p =3D below_stack();
> +	ASSERT_NE(p, NULL);

[Severity: Low]
Does below_stack() fail with EFAULT on CONFIG_STACK_GROWSUP
architectures like PA-RISC?

It unconditionally returns start - gap below the [stack] VMA, where
vma_expand_down() always returns -EFAULT when the stack grows upward.

In addition, TEST_F(fault, stack) calls below_stack() three times while
growing the stack downward by 256 KiB each time, but only skips on NULL
for the first call.  If the initial gap is just over 64 MiB, the second
or third call returns NULL and fails ASSERT_NE(p, NULL) instead of
skipping.

[ ... ]

> +#define NR_UPDATES	40

[ ... ]

> +	/* Space for less than what is going to happen. */
> +	ASSERT_EQ(ioctl(p[0], IOC_WATCH_QUEUE_SET_SIZE, 8), 0);

[Severity: Medium]
Does hardcoding NR_UPDATES to 40 cause watch_queue_loss() to fail on
kernels with PAGE_SIZE > 4096?

watch_queue_set_size() rounds nr_notes up to a full page of
PAGE_SIZE / 128 notes (64 on 8 KiB pages, 128 on 16 KiB, 512 on 64 KiB).
All 40 updates then fit without overflowing, so seen equals NR_UPDATES,
lost stays 0, and the final assertions fail.  Scaling the update count
with page_size / 128 (for example, page_size / 128 + 8) would trigger
overflow on any page size.

> +	key =3D syscall(SYS_add_key, "user", "pipe_fault", "x", 1,
> +		      KEY_SPEC_PROCESS_KEYRING);
> +	if (key < 0)
> +		SKIP(return, "no keys");
> +	ASSERT_EQ(syscall(SYS_keyctl, KEYCTL_WATCH_KEY, key, p[0], 1), 0);

[Severity: Low]
Should this skip when KEYCTL_WATCH_KEY fails with EOPNOTSUPP instead of
asserting?

When CONFIG_WATCH_QUEUE and CONFIG_KEYS are enabled but
CONFIG_KEY_NOTIFICATIONS is disabled, pipe2() and add_key() succeed
while keyctl_watch_key() returns -EOPNOTSUPP, causing the test to fail
instead of skipping with a reason string.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D77

