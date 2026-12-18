Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0444606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7SMHV+4
Received: by kanga.kvack.org (Postfix)
	id 710F26B06CF; Fri, 18 Dec 2026 15:07:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7866B06D1; Fri, 18 Dec 2026 15:07:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 625776B06D2; Fri, 18 Dec 2026 15:07:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ED6F26B06CF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:07:01 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6637F1A099B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:01 +0000 (UTC)
X-FDA: 85558187442.02.73C95D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9DBEC4001F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:06:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f7SMHV+4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624419;
	b=feHwTNvmoG05PbhW/Xva0hYrP36seifRSmJgLhQtCo7l3lrv0y1RIzYAVwA6xuxLd0E91q
	NX/j7MjKtwj39KWt3H0yKdrNonojt5EKNbVtNzJ0OZpoP3fgOTEny8rR1UJWlZkcZ1aYD8
	Z/c23CrMvS4cuGcUb/h21yZUuHdkT0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624419;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jdIJoMLQtgkabw5nUiEeJme53kw2Z8vFZT1xQqmS+ho=;
	b=MfG11MMYI4LHmFaETMK81TUzpnlrtRJXWIjcQwt3ICPVJqUrjD+NrLeVqhsaxibw8hVCY3
	NUVyiHce3L9t1WkYxA26rr8JqXxCAdvwYwDsliWtjYxvc6wTQkwr4jWBo94IkpbsKZeShF
	QFhuH/yE8Ye27eImV9spvozSFgCkc/U=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f7SMHV+4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC35E4300F;
	Fri, 18 Dec 2026 20:06:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D761F000D9;
	Fri, 18 Dec 2026 20:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624418;
	bh=jdIJoMLQtgkabw5nUiEeJme53kw2Z8vFZT1xQqmS+ho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f7SMHV+4KTlPhf2JypIK+LXLsgm2tXPlF3HuaIUCtjqZml7UjWBtY2v/M/sXWtoiu
	 l854OAKa2zvQK/yZR7am79L/SQwlcw0jVSwc6Eq7eQYVHtSKbOFb8AnitludURt4z7
	 s24AspjGxnAfhry2qEqypBoDEp5pU7xz5BnTck+B0LUhNsg2Nkogy3Cc18OuEJCIWU
	 CKze7z3FL9wN5cLOokqxG3x+1IrePBJAbPBtFncK0tZ1ieRMbdFiBh3keliKVjyvoN
	 AE0s5yHWpK8o2ovf4K4HiPan5uF1QEUHaDD6VLTsh0MsQusNHGC7MWkQwCX4dEW0SH
	 91b9j35E/9vjg==
Message-ID: <sashiko-outbox-278614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 79/83] selftests/pipe: test with a FUSE server that
 doesn't answer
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-79-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-79-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:06:57 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9DBEC4001F
X-Stat-Signature: ckuncasui7q3prfmsaz1ki63aauecdyj
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624419-676536
X-HE-Meta: U2FsdGVkX1/l2CAt5ylqU1aWNAVg6GsQcaYUflAS3XFKg6jnbpv6/ypAcIEnP0aJaxDYlo2BjVkqU/a+5u1O+CbMRWh+N4n9JT5zuWDy7akICpWoizahI5CwIafCPTczKr+eJn7BDeKnoZIWheM1hzDH58QZ5bCAkHTcAKrIW5VGZ317ZKgQCJVW9Nidz+rRlUKh4vLR97aWS5uyf3uRidR7ylzJd8wkINrWAReOByPGDDiMRVe1uFuGu9GmFJiXZQznTVxDlUqlPXn1MyjkkwZLW+oN0XXXwOmnWsWRJoIGiom5Pof1Xa0WCrbJVTvGk5XCeA5FROKQogf9Lax+7onryOi3GQuwAzo1Zudtit4SHOEl8zOa675ETHI/11v6GAKdXGebww5sAkH5Ycn73/fkTp67nq1w21jSFrQYZ5FuT+MZxcqWK7uAbDfmKvKk1pykpiAGcb0rR63BEPRqi2OvLvWTnolIXiw8HSZsHGOSPdU5inEk+pTsYYylTHdnNl7s51yCpBLED4ZOS62yLBUfWb4k0gsqnZSRcZSfh5bhhcuOeupBty+bKpETHX4Lpth9FyDGyGGOOfX/0DctHg1zG47EL8tPulfBhOBrqm3yIwIuaJop733DNYRUm83emldeZYrIpEV3B6AQcX5QF+ZZt5PruUrClxXj86KgIbXPchgI1mndSaX30SraE5uMS3MisoNnamlbHPQaTDga1wtCtqojVeKcIrH6rh9SWtDZdpn0Jg2HBb88bp/XGRAukKcgYEjLPVbTeam831eRT1dtEAnDlU5DMAuSL6reKKUIWvANP3Qw/vzw3O9FPxuTboR2iBNCbDU98lvipsveFxmL4E2NvMlF0dIstu85qbiNyoQrivPvkcWlShV5rK/oYnnhulNuxxSY+bJAvSng60t482JnBVFMxqqZArhDcfhIgSNam+M48OzGynWy1poDFWHH3luKm2djsUXF+mA
 nMrTwqhC
 pNaSjf+E2E08z/Glf6Ljdx6PX2OI8H+49qDrIzJa59oCZvH4BAvsJfAGouBWo4Zl1haTnWOEy3rS+BZkzEi1sntyjQo1wwUwnOu+I09+z+wSQZ1aK/Uh1fvPPQFQ5Agg/WLSsg9308g7tGgtAoQqX6GTdlG4enyVJMUa+ydUknlYYyMW3YsqTi8CdLID83jPDohs3FKaEgYFVuUsB5piqsEPG19eUpTQsDotRuKap2yiESCKMytpGbd575JfDcg6EyrkeQQWtLqSG52MfDm4D3A1jKbVy+9LeM/4FPKZYxYGQfZX6poePzdwFDtGHYoekbptCs4Nds/G31ThUF04LZSmAMexA7Ltrfon1NyirUZqq2T1wuxAMU3vpDEbWANB2B3/RVG/BtaqEl6QQY+gmzzPdF8y4cO4HkQC/a6BvIXe/uSsUARn6/PwCn5o/xeFH+XnyGjVVcWSpqxP6rRzKQMNfacV0UnijjGwdOIUYF5eZwYAcfL32qbTYF6oa6N2sr2hc4erYcKPD7mpZkolooXpLVahvNjk4LqemfcddcLyilU1xge2n+zlFtfR50JguRpbpuSLtvwyFfGLHTPkRIikBYMgef7y4PjS6Uehv0uffQoJYKw4Yves8dL88/wbn1H5cMcOsGH43NtH1o1ZjWdlVp4Hm9wQezoXl2AnAU7om4bFlWMrgfYg30iSzzMOYY+Yzt9Yb6chDVHf2oZoYsuuD3O5DGuhvNoNXgFHW3UJVJlUNugXox1zpykAoLjBEgdcOLHdxZKQ/3OI4bt4xyovwdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] selftests/pipe: F_SETPIPE_SZ assertions fail unprivileged on
  64K pages
- [Medium] selftests/pipe: one-shot fuse_stall_release() races with
  FUSE_READ arrival
- [Low] selftests/pipe: incomplete error-path cleanup in
  fuse_stall_mount()
- [Low] selftests/pipe: temporary directory leak on error in
  mount_fuse_dev()
- [Low] selftests/pipe: FIXTURE_TEARDOWN(fuse) kills already-reaped
  self->holder
- [Low] selftests/pipe: signed %d uid/gid formatting and real vs
  effective IDs
- [Low] selftests/pipe: mount_fuse_dev() and dev_splice tests leak /tmp
  dirs
- [Low] selftests/pipe: FIXTURE_SETUP(fuse) assertion failures leak /tmp
  mount dir
- [Low] selftests/pipe: forked children inherit fs.ctl and defeat
  POLLHUP cleanup
- [Low] selftests/pipe: non-atomic shared-memory race on *got in
  stalled_write_wakes()
- [Low] selftests/pipe: unchecked MS_PRIVATE and allow_other can expose
  FUSE mount
- [Low] selftests/pipe: single-variant tests on FIXTURE(fuse) waste 66
  mount cycles
--

commit 1dee3115b153dad07c40b03a58f1b7a9149ce0d7
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test with a FUSE server that doesn't answer

This commit adds a minimal stalling FUSE server helper (fuse_stall.h) and
a pipe_fuse selftest that checks pipe operations, page faults, resizing,
and splice behavior while a FUSE server holds back read or write replies.

> diff --git a/tools/testing/selftests/pipe/fuse_stall.h b/tools/testing/se=
lftests/pipe/fuse_stall.h
> new file mode 100644
> index 0000000000000..b3223446c7204
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/fuse_stall.h

[ ... ]

> +/* Mount it. Needs CAP_SYS_ADMIN over the mount namespace. Returns 0 or =
-errno. */
> +static int fuse_stall_mount(struct fuse_stall *fs, unsigned int stall)
> +{
> +	char opts[128];
> +	int fd, ctl[2];
> +
> +	snprintf(fs->mnt, sizeof(fs->mnt), "/tmp/fuse-stall-%d-XXXXXX", getpid(=
));
> +	if (!mkdtemp(fs->mnt))
> +		return -errno;
> +	snprintf(fs->file, sizeof(fs->file), "%s/f", fs->mnt);
> +	snprintf(fs->stream, sizeof(fs->stream), "%s/s", fs->mnt);
> +
> +	fd =3D open("/dev/fuse", O_RDWR | O_CLOEXEC);
> +	if (fd < 0)
> +		return -errno;
> +	if (pipe2(ctl, O_CLOEXEC)) {
> +		close(fd);
> +		return -errno;
> +	}

[ ... ]

> +	/* The device can only be polled once it belongs to a mount. */
> +	fs->server =3D fork();
> +	if (fs->server < 0)
> +		return -errno;

[Severity: Low]
Can these error paths in fuse_stall_mount() leak the temporary directory
created by mkdtemp(), or the mount and file descriptors?

When open("/dev/fuse") or pipe2() fails, fs->mnt is left behind in /tmp; if
FUSE is unavailable, each skipped test variant leaves an empty
/tmp/fuse-stall-* directory.  On pipe2() failure, close(fd) can also clobber
errno before returning -errno.  If fork() fails after mount() succeeds,
fs->mnt stays mounted and fd, ctl[0], ctl[1], and fs->mnt are all leaked.

> diff --git a/tools/testing/selftests/pipe/pipe_fuse.c b/tools/testing/sel=
ftests/pipe/pipe_fuse.c
> new file mode 100644
> index 0000000000000..ce460c40c049b
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_fuse.c

[ ... ]

> +/* Become able to mount. Without privileges that takes a user namespace.=
 */
> +static int become_mounter(void)
> +{
> +	uid_t uid =3D getuid();
> +	gid_t gid =3D getgid();
> +	char map[64];
> +
> +	if (!geteuid())
> +		return unshare(CLONE_NEWNS);
> +
> +	if (unshare(CLONE_NEWUSER | CLONE_NEWNS))
> +		return -1;
> +	snprintf(map, sizeof(map), "0 %d 1", uid);
> +	if (write_file("/proc/self/uid_map", map))
> +		return -1;
> +	write_file("/proc/self/setgroups", "deny");
> +	snprintf(map, sizeof(map), "0 %d 1", gid);
> +	return write_file("/proc/self/gid_map", map);
> +}

[Severity: Low]
Should become_mounter() use geteuid()/getegid() and format uid_t/gid_t with
%u?

new_idmap_permitted() validates unprivileged single-entry idmaps against
cred->euid and cred->egid, so using getuid()/getgid() fails with EPERM when
real and effective IDs differ.  Formatting unsigned 32-bit IDs with signed =
%d
also produces negative numbers for IDs >=3D 2^31 and fails with EINVAL here=
 as
well as in the FUSE mount options in fuse_stall_mount() and mount_fuse_dev(=
).

[ ... ]

> +	if (become_mounter())
> +		SKIP(return, "can't get a mount namespace");
> +	/* Keep the mount to ourselves. */
> +	mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL);

[Severity: Low]
Should the return value of the MS_REC | MS_PRIVATE remount on / be checked?

When run as root inside a chroot where / is not a mountpoint,
do_change_type() fails with EINVAL, leaving /tmp with shared propagation.
The stalling FUSE mount then propagates into the host mount namespace, and
because fuse_stall_mount() passes allow_other with 0755/0666 modes in
fuse_stall_attr(), other local users can access it.  Dropping allow_other
(all test processes share the mounter's UID/GID) and checking the remount
avoids exposing the mount.

> +	if (fuse_stall_mount(&self->fs, variant->stall))
> +		SKIP(return, "can't mount a FUSE filesystem");
> +	self->mounted =3D true;
> +	self->file =3D open(self->fs.file, O_RDONLY);
> +	ASSERT_GE(self->file, 0);

[Severity: Low]
Does an ASSERT failure in FIXTURE_SETUP(fuse) after fuse_stall_mount() leak
the /tmp/fuse-stall-* directory?

In __TEST_F_IMPL() (kselftest_harness.h), no_teardown remains true until
fixture setup succeeds, so an assertion failure on open(), pipe2(), write(),
fork(), or wait_parked() exits without running FIXTURE_TEARDOWN(fuse) or
fuse_stall_umount().

[ ... ]

> +	self->holder =3D fork();
> +	ASSERT_GE(self->holder, 0);
> +	if (!self->holder) {
> +		int in, out, file;
> +		ssize_t n =3D -1;
> +		char *map;
> +
> +		/* Open our own blocking files for the pipe. */
> +		in =3D open(self->rd_path, O_RDONLY);
> +		out =3D open(self->wr_path, O_WRONLY);
> +		file =3D open(self->fs.file, O_RDWR);
> +		if (in < 0 || out < 0 || file < 0)
> +			_exit(1);
> +		close(self->rd);
> +		close(self->wr);
> +		close(ready[0]);

[Severity: Low]
Does leaving self->fs.ctl open in self->holder defeat fuse_stall_serve()'s
POLLHUP exit path?

ctl is created with O_CLOEXEC, which does not close across fork(), and
neither self->holder nor the other FUSE-blocking helper children close
self->fs.ctl.  If setup aborts on an assertion (for example in wait_parked(=
))
or the test exits without teardown, the blocked child holds the ctl write e=
nd
open, so fuse_stall_serve() never sees POLLHUP and both orphaned processes
deadlock indefinitely.

[ ... ]

> +FIXTURE_TEARDOWN(fuse)
> +{
> +	if (!self->mounted)
> +		return;
> +	/* The holder can't be killed before the server has answered. */
> +	fuse_stall_release(&self->fs, 1);
> +	kill(self->holder, SIGKILL);
> +	waitpid(self->holder, NULL, 0);
> +	close(self->file);
> +	fuse_stall_umount(&self->fs);
> +	close(self->rd);
> +	close(self->wr);
> +}

[Severity: Low]
Can FIXTURE_TEARDOWN(fuse) send SIGKILL to a recycled PID?

The completes, dev_splice_waits, dev_splice_nonblock, and dev_splice_uring
tests already reap self->holder with waitpid() without clearing self->holde=
r,
so teardown unconditionally calls kill(self->holder, SIGKILL) on an
already-reaped PID.  Clearing self->holder after waitpid() and guarding
kill()/waitpid() with self->holder > 0 prevents signaling an unrelated
process.

[ ... ]

> +TEST_F(fuse, write_fault_one_piece)
> +{
> +	struct pollfd pfd =3D { .events =3D POLLIN };
> +	unsigned char in[4 * CHUNK];
> +	int p[2], avail =3D -1, status;
> +	pid_t pid;
> +
> +	if (!self->mounted)
> +		SKIP(return, "no FUSE mount");
> +	if (variant->kind !=3D HOLDER_WRITE_FROM_MAPPING)
> +		SKIP(return, "only with a server that sits on reads");

[Severity: Low]
Is attaching the single-variant tests to the four-variant FIXTURE(fuse) wor=
th
the extra mount and teardown overhead?

Of the 27 TEST_F(fuse, ...) tests, 22 immediately SKIP() on 3 of the 4
variants, but the harness still runs full FIXTURE_SETUP(fuse) and
FIXTURE_TEARDOWN(fuse) for all 66 skipped runs: mount namespace setup, FUSE
mount/umount with synchronize_rcu_expedited(), server and holder forks, and
the 20 ms wait_parked() sleep.  Nineteen of those tests also never use
self->holder on their active variant.  Splitting them into non-variant
fixtures would keep runtime well under the 45-second default kselftest
timeout on slower or debug kernels.

[ ... ]

> +		done +=3D n;
> +		*got =3D done;

[ ... ]

> +	while (*got < (size_t)filled * CHUNK && now_ms() < end)
> +		usleep(1000);
> +	ASSERT_EQ(*got, (size_t)filled * CHUNK);

[Severity: Low]
Is there a data race on *got between start_consumer() and
stalled_write_wakes()?

got points to MAP_SHARED memory written by the child with a plain store and
polled by the parent with plain loads under -O2.  Using __atomic_store_n()
and __atomic_load_n(), as ring_submit() and ring_reap() already do, avoids
undefined behavior and compiler hoisting.

[ ... ]

> +	/* Space for both of them and one wakeup which the first one gets. */
> +	ASSERT_EQ(read(p[0], in, sizeof(in)), sizeof(in));
> +
> +	b =3D wait_exit(second);
> +	still =3D waitpid(first, &status, WNOHANG);
> +	fuse_stall_release(&self->fs, 0);
> +	a =3D wait_exit(first);

[Severity: Medium]
Can the one-shot fuse_stall_release(&self->fs, 0) race with first's FUSE_RE=
AD
and cause a lost wakeup?

Because the pipe is full when start_stalled_writer() runs, wait_asleep(firs=
t)
returns while first is blocked on the full pipe rather than in FUSE.  Once
the parent drains 3 pages, anon_pipe_write_unlocked() reserves 2 slots, wak=
es
second in pipe_write_unlock(), and calls cond_resched() before faulting user
memory in anon_pipe_write_copy():

first (writer)       second (writer)      parent / fuse_stall_serve()
                                          read(p[0], ...)
anon_pipe_write_unlocked()
  reserve 2 slots
  pipe_write_unlock()
                     write(p[1], ...)
                     _exit(0)
  cond_resched()
                                          wait_exit(second) -> 0
                                          fuse_stall_release(..., 0)
                                          server handles 'r' (nparked=3D0)
  anon_pipe_write_copy()
    fault -> FUSE_READ
                                          server parks FUSE_READ
                                            <-- no release arrives

wait_exit(first) then times out and fails the test.

Independently, fuse_stall_serve() handles ctl (pfd[1]) before draining
/dev/fuse (pfd[0]).  If both are ready when poll() returns, a one-shot 'r'
release is consumed before an already-queued FUSE_READ is read and parked,
which can hang any test calling fuse_stall_release(&self->fs, 0).

[ ... ]

> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, 2 * size), 2 * size);

[ ... ]

> +	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, 32 * CHUNK), 32 * CHUNK);

[Severity: Medium]
Will these F_SETPIPE_SZ assertions fail with EPERM when run unprivileged on
64 KiB page kernels?

pipe_set_size() rejects growing a pipe above pipe_max_size (default 1 MiB)
unless capable(CAP_SYS_RESOURCE) succeeds in init_user_ns, which
become_mounter()'s user namespace does not grant.  On 64 KiB page
architectures the default 16-page pipe is already 1 MiB, so growing to
2 * size or 32 * CHUNK (2 MiB) fails with EPERM.  Shrinking before growing =
in
read_fault_batch_resize(), or calling SKIP() on EPERM as in pipe_fault.c,
would avoid false failures.

[ ... ]

> +static int mount_fuse_dev(char *dir)
> +{
> +	char opts[128];
> +	int dev;
> +
> +	if (!mkdtemp(dir))
> +		return -1;
> +	dev =3D open("/dev/fuse", O_RDWR | O_CLOEXEC);
> +	if (dev < 0)
> +		return -1;
> +	snprintf(opts, sizeof(opts), "fd=3D%d,rootmode=3D40000,user_id=3D%d,gro=
up_id=3D%d",
> +		 dev, getuid(), getgid());
> +	if (mount("pipe_fuse", dir, "fuse.pipe_fuse", MS_NOSUID | MS_NODEV, opt=
s)) {
> +		close(dev);
> +		return -1;
> +	}
> +	return dev;
> +}

[Severity: Low]
Does mount_fuse_dev() leak the temporary directory created by mkdtemp(dir)
when open("/dev/fuse") or mount() fails?

Both error returns omit rmdir(dir), leaving empty /tmp/pipe-fuse-dev-*
directories behind.

[ ... ]

> +	dev =3D mount_fuse_dev(dir);
> +	ASSERT_GE(dev, 0);

[ ... ]

> +	umount2(dir, MNT_DETACH);
> +	close(dev);
> +	rmdir(dir);

[Severity: Low]
Can assertion failures in dev_splice_waits(), dev_splice_nonblock(), and
dev_splice_uring() leak the /tmp/pipe-fuse-dev-* directory?

Because umount2(), close(), and rmdir(dir) run only at the end of each test
body rather than in FIXTURE_TEARDOWN(fuse), any failing ASSERT after
mount_fuse_dev() exits early without removing dir.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D79

