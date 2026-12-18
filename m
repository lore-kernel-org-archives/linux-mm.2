Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FDA3606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOisf5FW
Received: by kanga.kvack.org (Postfix)
	id EDEE76B06D9; Fri, 18 Dec 2026 15:09:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E90036B06DB; Fri, 18 Dec 2026 15:09:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCCB56B06DC; Fri, 18 Dec 2026 15:09:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B17F46B06D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:09:55 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C74C120950
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:09:55 +0000 (UTC)
X-FDA: 85558194750.17.1D19F50
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5C9741A001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:09:53 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UOisf5FW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624593;
	b=ti38Pv+tYulEhaOl3ETOeflI/2jjUiTSIiVKennCPtVM7B1LvaKCHw5nwESCpm0dTQD3DJ
	u+8jIDW2d19pZeotm8iyCULY0Fo6kzTgBdopiOTmiQgTOWNP1UQ31GTZHnPsjnH+L05yYP
	eUXKhFC8V5TdrB9IYjBesoC9bQZ/Uow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624593;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ixl2DHc1OAusJh2ghKFa/WazPbEMYzUgPqOvzJHM/oQ=;
	b=b2GuqKXc/jieWFWtsg4WLguPut1gKVJ/J/u1aMhWDDc82LuU9YYP2YQzmI/+jCqJwR0cBF
	HVCoeuyns/76Ql8fdi2764PvE/ssURMgGgzzI7ry5YcDPYnpF+syaWMXbQqr2n/C5mI5CF
	t21kTANOpZbIScckccAGtSvpJzL7b+c=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UOisf5FW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8359F4042B;
	Fri, 18 Dec 2026 20:09:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948881F000DA;
	Fri, 18 Dec 2026 20:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624592;
	bh=ixl2DHc1OAusJh2ghKFa/WazPbEMYzUgPqOvzJHM/oQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOisf5FWcv+IzTVCtK6B9XnMddZZF0SaeB9tOZ8l9A4ybs4HJWxdCCTnr+S6SOZPQ
	 A7yf+ulZZPm8gQDj+6+wXeniADF0GpA9I1BayonkI6neN1p57FZadVsvtdQpvU7G3V
	 5TTBJFftfqemsdYG1VP7CgT8Uge0ATrWVCQT8E5QERnVcSrx/BAZCPxzIfCwtXip0v
	 0ibxIEeOvI+bOYcREkrtIIVEKPMLTXlbrdaQT1XRfE0Fuq5XwlaUm/B2luT/cfDapI
	 MUNjI2aPAprwXhJZLSrANVVzydVM4FjfsApLChNDxiQAznwkBjh5HAACuf3ysaoVtT
	 MZgjMsT35IVRQ==
Message-ID: <sashiko-outbox-278621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 83/83] selftests/pipe: test a write() whose page
 allocations fail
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-83-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-83-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:09:51 +0000
X-Stat-Signature: bgims8e9h4c4gftm9gayoi4bxcgotbco
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5C9741A001C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797624593-539318
X-HE-Meta: U2FsdGVkX1/qz6TT7+3t4vRf1KEE8dnC/VibGlg/yCYXvkGc8P4nT10q+PUgli/bb5Xjx154xc7VR7wnDS2Fa1LZTpCZkC4hvsy412UKu4+QD7+Ytdksbod5+mWmvdAle0oCiOxA63DG4WdFoOIHp5K7wm5Pn6V/LV2CmiTa4G3Qgo4xIKs8lsACQmsUBCR1/mH8lHvzieDJxHAmCyoIuckzLuaZ/O+1cmHV88jCaZ59UGap2NOvAe1UJzu2iiKoz1s/cqxqOykACvwGzcV9jwlL/Eqfa2ErQ0m3deM86EUO55QhGtwZbTKvazGTK8vPEQBNp4gFmFHDbhbkxcafGyJeS0pB4nPEcf2tZer0KBmKavQ7AfU5CzuvibopgbTdKiz+0ZGqPpiWWurHR5NJhPrRKux4MdcZc6Cu7n71V3tsi6sXwrAhEHqyBIrKEIw8hQLgp9OiJWA80De3WPe9iiR/2GzMfyAY2H4TGrwoLu/Ylqxy5geZmcPkEgdAzkF+FVK3jNGYJ7WgPb5Zxlm6hYDv4VsZQ2TAmw++rgpSql/FA2uZdctPQ01WpcNZEASh/eR4PG6xbPNwPxz3tORc2S6TmquBokbsPA6lrtsPNCXWS6ngDkkwtajNVfIiVcWGq104JkiUKWUv1sITVSzeFYeEX3McvZIBNEURKKNQYk7Gcx0C6fM+JG/3QAX1T1jn0hMFTAdNSxrkxtGf9dgtvnz+Ww0DwS4ouLxrWJ4IzLlhKF4MZwvWYKqO0x0yKbMAOnjHagVP5qqIWz0tno0Hfgg/NSwQMK0anubms5dyy8gXt4IIoE91I5wmxL10Lq1tfnztzuq0q1j31EdclQI+CSo4Y4g/Pizl5htj3WRTbWib1WxJ242AcV9rGUdcJE+kNmc9lE7uT/Z32nnlKJFtC+H77gQN0rE3DdsE8WWhpvaeWRWTt/ei9k049EmMjaD3Xrr8900PueGrWrpVcD8
 QqFj+3eG
 zIy/gXAX5soEYQkA3tdgN0VBB6uUjRgeHF1CQNVuGGConEpTFKq8LT7RTFbY1mp2uzKzbYKifRRdC/JoYOFLs/q4d6bZ6yGZziliN8HqzAW1arlnTZK30JkvponVnzoAeHVuGyuQAW5y07deC+7LzHdAV7jgxiDuaXEa20nQpGr6UUYuufxb9FPioZ4bTaI5Dy4n+K1A0hGBLCz/yOWSnqMz+P7blwqU0kOJiLsnmTWP1z7oqWBuboKm4oDpxGiD96XJM4M4yW2eHJaP1aqIXEOcVsr+L2QzpM7atoi53kKvrB3/gL2/2+/p6msTg1AXPMlup0bT471tOamY4XQr6HmHEEaCWU0yEZJCQYfPzc4gfsCIhMqQt5sA9ZuHxioU+/5L/4WeW3v7c8mr8l67gGNHibJtGC8c85B9Db7IgjPKeran4A8ggf3CkR9/I2L9QrTZ+592ie5KjuuFNFryPDw6SH20c8sD1NAW+r4ag8E68AqN1tyiZd5mEGQBbHpX2xlv/uS0WP4ljEbT6IrMXPfMNQoXhBgBM44B7f4yL+QVQ5tW6f3nqLPtaEt+sv0Sj8vGVVhyA1afK/6sB+6pW/WE7AmlOu1nN5PfLMWJwmSQvh3alrv/vNXMWnitxsHI8S7CUW3p8+k35kQDu2aFlx43ki1z+ELniIYz9pKal4KnB4lQKLBxB/ly6EHb/1p6j5sOntkZLaBBB+XYzKIePTNLr2aetqIbahkoyxqDT1Qtzxx9oBKeA7YAt1k7krmOzpeOslCg/NLmbdQIQ0oU81hw50g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/pipe: reused pipe deadlock after short write in
  write_whole()
- [Medium] selftests/pipe: probability restored before times/space in
  alloc_fail teardown
- [Medium] selftests/pipe: write deadlock in stream_in_order() if
  stream_reader() exits
- [Low] selftests/pipe: duplicate pipe_util.h and pipe_hold.c helpers
- [Low] selftests/pipe: incomplete fail_page_alloc setup isolation in
  pipe_alloc_fail
- [Low] selftests/pipe: global fail_page_alloc knobs leak on setup fail
  or child crash
- [Low] selftests/pipe: knob_read() probes debugfs read-only before
  write assert
--

commit f2e091a08f10eb82a0690d24c40e8dad0f62003b
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test a write() whose page allocations fail

This commit adds the pipe_alloc_fail selftest, which uses fail_page_alloc
fault injection to fail non-sleeping page allocations during pipe write()
and verify stream ordering, whole-write visibility, and tail-buffer
merging.

> diff --git a/tools/testing/selftests/pipe/pipe_alloc_fail.c b/tools/testi=
ng/selftests/pipe/pipe_alloc_fail.c
> new file mode 100644
> index 0000000000000..0960acb7adca5
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_alloc_fail.c

[ ... ]

> +static int knob_write(const char *name, const char *val)
> +{
> +	char path[128];
> +	ssize_t n;
> +	int fd;
> +
> +	snprintf(path, sizeof(path), KNOBS "%s", name);
> +	fd =3D open(path, O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +	n =3D write(fd, val, strlen(val));
> +	close(fd);
> +	return n =3D=3D (ssize_t)strlen(val) ? 0 : -1;
> +}

[ ... ]

> +static int make_me_fail(int on)
> +{
> +	int fd, ret;
> +
> +	fd =3D open("/proc/thread-self/make-it-fail", O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +	ret =3D write(fd, on ? "1" : "0", 1) =3D=3D 1 ? 0 : -1;
> +	close(fd);
> +	return ret;
> +}

[Severity: Low]
Can knob_write() and make_me_fail() reuse write_file() from pipe_util.h?
pipe_util.h is already included here and implements the same open, write,
close, and length check.

Similarly, write_merges() can use set_nonblock() from pipe_util.h instead
of fcntl(p[1], F_SETFL, O_NONBLOCK).  stream_fill(), struct sampler, and
fionread_sampler() are also copied verbatim from pipe_hold.c, and
write_whole() / write_merges() closely mirror write_past_pool_whole() /
write_past_pool_merges() there; factoring the shared helpers into
pipe_util.h or adding these as variants in pipe_hold.c would avoid the
duplication.

[ ... ]

> +FIXTURE_SETUP(alloc_fail)
> +{
> +	char times[32];
> +	unsigned int i;
> +
> +	/*
> +	 * A write() copies up to 64 KiB with the pipe locked. The pool has
> +	 * enough pages for that, unless they are small.
> +	 */
> +	if (page_size > 4096)
> +		SKIP(return, "the pool has every page that is needed with the pipe loc=
ked");
> +	for (i =3D 0; i < NR_KNOBS; i++) {
> +		if (knob_read(knobs[i], self->old[i], sizeof(self->old[i])))
> +			SKIP(return, "no " KNOBS "%s", knobs[i]);
> +	}
> +	if (make_me_fail(0))
> +		SKIP(return, "no /proc/thread-self/make-it-fail");

[Severity: Low]
Will this fail instead of skipping when /sys/kernel/debug is mounted
read-only or writes are denied by an LSM?

knob_read() opens the debugfs files with O_RDONLY, which succeeds on a
read-only mount, so setup passes the probe and then hits ASSERT_EQ on the
first knob_write() instead of calling SKIP().  Probing the knobs with
O_RDWR (or checking write access before arming) would keep this a skip.

> +	snprintf(times, sizeof(times), "%ld", FAIL_TIMES);
> +	self->armed =3D 1;
> +	/*
> +	 * Only fail allocations of tasks that request it and only allocations
> +	 * that must not sleep. The pages of a pipe are single highmem pages.
> +	 * Both are left alone by default.
> +	 */
> +	ASSERT_EQ(knob_write("task-filter", "Y"), 0);
> +	ASSERT_EQ(knob_write("ignore-gfp-wait", "Y"), 0);
> +	ASSERT_EQ(knob_write("ignore-gfp-highmem", "N"), 0);
> +	ASSERT_EQ(knob_write("min-order", "0"), 0);
> +	ASSERT_EQ(knob_write("interval", "1"), 0);
> +	ASSERT_EQ(knob_write("space", "0"), 0);
> +	ASSERT_EQ(knob_write("verbose", "0"), 0);
> +	ASSERT_EQ(knob_write("times", times), 0);
> +	ASSERT_EQ(knob_write("probability", variant->probability), 0);
> +}

[Severity: Low]
Should setup write probability=3D0 before modifying the other fail_page_all=
oc
knobs?  If fail_page_alloc already had a non-zero probability, updating
ignore-gfp-highmem, min-order, interval, space, and times first transiently
runs with a mixed old-probability and new-parameter configuration.

Also, when CONFIG_FAULT_INJECTION_STACKTRACE_FILTER is enabled,
fail_page_alloc exposes stacktrace-depth, require-start, require-end,
reject-start, and reject-end.  If any pre-existing stacktrace filter is
set, fault injection will be suppressed during the test unless those knobs
are saved, cleared, and restored when present.

> +FIXTURE_TEARDOWN(alloc_fail)
> +{
> +	unsigned int i;
> +
> +	if (!self->armed)
> +		return;

[Severity: Low]
Does setting self->armed =3D 1 before the ASSERT_EQ(knob_write(...), 0) cal=
ls
actually restore modified knobs if setup fails mid-way?

In kselftest_harness.h, __TEST_F_IMPL keeps *_metadata->no_teardown =3D true
until fixture_name##_setup() returns, so an ASSERT_EQ failure during setup
skips alloc_fail_teardown() and leaves earlier knobs modified.  Using
FIXTURE_TEARDOWN_PARENT(alloc_fail) would also restore the global
fail_page_alloc knobs from the parent wrapper if the test child dies from a
signal after setup completes.

> +	make_me_fail(0);
> +	/* The probability first so nothing fails while the rest is put back. */
> +	knob_write("probability", "0");
> +	for (i =3D 0; i < NR_KNOBS; i++)
> +		knob_write(knobs[i], self->old[i]);
> +}

[Severity: Medium]
Can restoring knobs[] in declaration order re-arm system-wide page
allocation failures before times and space are put back?

In knobs[], probability sits after task-filter and ignore-gfp-wait but
before times and space.  If the pre-existing state had probability > 0 with
times =3D=3D 0 or space > 0, restoring probability while times is still near
FAIL_TIMES and space is 0 immediately arms system-wide allocation failures
and can cause knob_write("times", ...) itself to fail.  Restoring
probability last (or moving it to the end of knobs[]) avoids this.

[ ... ]

> +static void *stream_reader(void *arg)
> +{
> +	struct reader *r =3D arg;
> +	uint64_t *buf =3D malloc(PIPE_BYTES);
> +	ssize_t n;
> +	size_t i;
> +
> +	if (!buf) {
> +		r->torn =3D -1;
> +		return NULL;
> +	}
> +	while ((n =3D read(r->fd, buf, PIPE_BYTES)) > 0) {
> +		if (n % sizeof(*buf)) {
> +			r->torn++;
> +			break;
> +		}

[Severity: Medium]
Does exiting stream_reader() on a misaligned read or malloc() failure
deadlock stream_in_order()?

stream_in_order() keeps p[0] open until after pthread_join() while writing
32 MiB to p[1] in blocking mode.  Once stream_reader() exits early without
draining to EOF, the 64 KiB pipe fills and write() hangs until the harness
timeout kills the process group with SIGKILL, which also skips
FIXTURE_TEARDOWN and leaves fail_page_alloc armed.  Continuing to drain
until EOF on misaligned reads (as long_reader() in pipe_hold.c does) avoids
the hang.

[ ... ]

> +TEST_F(alloc_fail, write_whole)
> +{
> +	const size_t sizes[] =3D { 9 * page_size, 16 * page_size };
> +	unsigned int i;
> +	char *buf;
> +	int p[2];
> +
> +	ASSERT_EQ(pipe(p), 0);
> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);
> +	buf =3D malloc(PIPE_BYTES);
> +	ASSERT_NE(buf, NULL);
> +	memset(buf, 'w', PIPE_BYTES);
> +
> +	for (i =3D 0; i < sizeof(sizes) / sizeof(sizes[0]); i++) {
> +		struct sampler s =3D { .fd =3D p[0], .step =3D sizes[i] };
> +		int rounds =3D page_rounds(10000), bad =3D 0;
> +		pthread_t th;
> +		size_t left;
> +		ssize_t n;
> +
> +		ASSERT_EQ(pthread_create(&th, NULL, fionread_sampler, &s), 0);
> +		ASSERT_EQ(make_me_fail(1), 0);
> +		while (rounds-- && !bad) {
> +			__atomic_add_fetch(&s.seq, 1, __ATOMIC_RELEASE);
> +			n =3D write(p[1], buf, sizes[i]);
> +			__atomic_add_fetch(&s.seq, 1, __ATOMIC_RELEASE);
> +			if (n !=3D (ssize_t)sizes[i])
> +				bad =3D 1;
> +			for (left =3D sizes[i]; left && !bad; left -=3D n) {
> +				n =3D read(p[0], buf, left);
> +				if (n <=3D 0)
> +					bad =3D 1;
> +			}
> +		}
> +		ASSERT_EQ(make_me_fail(0), 0);
> +		__atomic_store_n(&s.stop, 1, __ATOMIC_RELAXED);
> +		pthread_join(th, NULL);
> +
> +		EXPECT_EQ(bad, 0);
> +		EXPECT_GT(s.seen, 0);
> +		EXPECT_EQ(s.odd, 0);
> +	}

[Severity: Medium]
Can a short write in the first iteration deadlock the second iteration of
write_whole()?

If the 9-page write returns a short positive count, bad =3D 1 skips the dra=
in
loop and leaves unread bytes in p.  EXPECT_EQ(bad, 0) does not stop the
loop, so the 16-page iteration reuses the non-empty pipe and blocks forever
in write(p[1], buf, PIPE_BYTES) until the harness timeout sends SIGKILL,
skipping FIXTURE_TEARDOWN and leaving fail_page_alloc armed.  Creating and
closing p[2] per iteration or using ASSERT_EQ(bad, 0) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D83

