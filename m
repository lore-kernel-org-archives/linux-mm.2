Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1414606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lurafdLm
Received: by kanga.kvack.org (Postfix)
	id 319A86B06D3; Fri, 18 Dec 2026 15:07:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F1A96B06D5; Fri, 18 Dec 2026 15:07:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B8D36B06D6; Fri, 18 Dec 2026 15:07:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5E506B06D3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:07:15 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 78FE0A86A3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:14 +0000 (UTC)
X-FDA: 85558187988.01.8585EDD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id AB38E1C0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lurafdLm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624432;
	b=ihWqRgb/P34tS+vH8dZGE7DRVqCiluk2/89TE8rJWHpyaEGgsepaOKxbC0D9k6ZJnZqVEI
	5jE3kzA1eDRooHq8NgrH/UUFOtuHqplR+MxpSjCVpUn1Hzh7alWJTcF2CHkiv8AR/dj+pW
	Whf1z7+h+odaZ6En6+kY+Ka44M6JJzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624432;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+IQkJbxJKVeiehYG2io9qLHwNWBgNDV216jk0VufML8=;
	b=eXNM2k9nK9LmoLMBuLTFxgKkMBj/am54VO4avdGsFarY4I0NZsse2yTDkMeUtuIIqF0QKU
	2vvma8dmNqiIR/H9MZ8P1lKx6qdKqiwVV5Rju4wGSM5aMWTL+TkgZ/GjyBay+56caT65S2
	Hx7VcWitIGD4VwbULRnM1Y1cAL+QV5U=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lurafdLm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 248B360F67;
	Fri, 18 Dec 2026 20:07:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A5E1F000D9;
	Fri, 18 Dec 2026 20:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624431;
	bh=+IQkJbxJKVeiehYG2io9qLHwNWBgNDV216jk0VufML8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lurafdLmossnZbv0y7nQA+agTCisYjYd0wLqxcVeR3FL758ll35pjJVZ0R7Ka8weA
	 b1k3GUko9awBpbyN5jmRyCK8mKpNYaDsLi/3GIn99enQP27VTu8yeNKyL/brzk084R
	 1cYx5ZqF34sbikT3IkAXu0VVmiGW0GM/kL+wBpQX7fDMD0+PwRfYXXqnSUZ3wwzl+z
	 tdpB7TiGNjFDPyncMk6oBNnZbq9fJqI11CC2o9x8e5iFyTJr6KOobhB8bKkSZdcFS1
	 9NaCaDeslYQo4OsC0n72aOAKFrg3XNJRfyYVClG2+hIPe6ISXiC04dslX9b9wEc7eu
	 v8DF/Pq9HY2DA==
Message-ID: <sashiko-outbox-278616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 80/83] selftests/pipe: test the limits on the pipes
 of a user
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-80-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-80-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:07:10 +0000
X-Rspamd-Queue-Id: AB38E1C0017
X-Stat-Signature: drrjqmdqsmhrdiefu3jrgu7rfteersm7
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797624432-866595
X-HE-Meta: U2FsdGVkX1+pH9Xw0z/fRD7Lj7h/XOg6Pw8UOVujPPSammSVeHCUQVSEF0KKk99YwS1zZzWazHtaowsdnSAqOyxXicUQpQSnFok8mF+9V+uNuz52/Myqyqa+Q0h24+/eOsOP9x1GtHCJbyuFWB0xC9Thi0TODRKW7MBON1/46iiwUJNfA85QT4oRFUpz9YvNOCQstCVrGDzMQ/auR4e0Iu8O4NXlgr4RLA7mxXLfqDJILT5R1R2Fcc5MWX6kYv/GYlxJvpOOCiQo74dcymEzQMjyde09wUVhvq5c0TGNQpnEsf8z3tjsGm7rp4ErG7kJ1O0J7JI1+kulKtNEeUbGz2X8eWXISu4Hdc8o9LCSeyeqD3dMhnGEUV2EaqeXnr1D24qr0ygldLaUf5436XN4lzuIx4+nDQGFkAuo+49yEOcyw5XTWDpA4qK+aXLvZr+vNcBmbyiq39bSF8LE1wj6guyd6vrX4ynzBz1jW5JqbMQO+4qMSG7z+L+G5LSyTx+aNLIpHbkep50QY+j0Zj2s+SQUyvPuVIAoEiOqm/wQ/GV+IVasGUfediDQdiDkLRskoYIbxkuIWUFbC6sb0pjcZRfrl9nE7NQdrXRl0AirZq5ntOkt9L1UxvTgUVxg6zgVvGODBPkzR8mtK/qBVJHQeiiuo31TYi4Bc1C4hNiwxw1tSqzAQLTECUha3mxqlt5572Ugy6LlvXQdP65AtZomg2jLFMXKErgh1zptIaueWsBStWZmdPwPCkhY2Gbv5GHNfUcqHCaO8n8q7wKCJou5ZseQKyc3nDcIxWGh+Zech6lWZ2H+aT2Eb2o9wE1DxiojSWEdU8z4hm9HaWYIZPn9yRtc/YoJ4/Gv060DsFim9M5zvDDpX8mfaz5aNoDEZ450rkUglczGJlSjt+hXghxGJRqnb5Rmh8lk7vsIY5CtnwSyq9+GSnBzDtX3J3ZDH4VG/GVf3gk4gJfO1YPdzlC
 BSMZZptc
 sQGAJHmFdkm8rxRvdidt9w4qmRtR4vKwMPHQNvd+3RfbgXW6i1ZUhQZCNeUnt04tfve90HaJ+d+hFc0eRpkUcf76l4Oi3z+kYs+RzQd7GwqMDWspRGlr2YRIVbzj/XqzL1wpI//Q7HKhK7OKaGWlzFmcUC6Rdfd8WLogAjiqjGSrGPtW+hPFKyKT/cbwRuvw0GkvGJw0M6ECzJMglSwJLnWIdwdwbUQsqZ4sxFZgIoQzMh07UPkGswokI7w3C5vufmnV554pJWfqBPStpVkix/C3j2OYbrRcAHcCwB87cPC4ljbveNIrX8O1AWwrjgHV09Fm34Dmw31DS8DgLKRSk8puQiWjonIFK53FKmg+ik+DlS0rqYfDq2Th0IOutDn4ou1Cpt3BLUlg2HRBGqTbtaAGAYOeQiYQSp7V2ursGhCaNcLtMKhXg0lAHgqgGgdQ50EyBY0Mpam/MXyTMZybuIzsBIl5mZUAx7gAgbvlfWLIB60W7SqveUipMv0ynsbU+fW5ab657vSuHQJfaT69jcZBjtVeQwryomM9uNgJh/Mmn4N1Ai/HSduQdXwuWDY1uSxsK+VOBAjiFUj1wURZ4Nv5AFlNpx5FZ8nZ9wPUky9CYv2KAC5m+V/LnW4c03xg/hQkxObut+qI8TEuNRQaGq1550CuAehNmzUP84GWOWGORvzwnoN/tnWsAzEf5tuWvEsI+Ei8krFberWJ0rfjKDIh7SH3NcXeSDET/lJ+WfF7nk5glj9f8EJc0UxyuVc6N1hfnTwuyCrxaZHVfMdXXnnt6hDeOC4ssyzP91ApenssJkCY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/pipe: hardcoded PIPE_PAGES ignores fs.pipe-max-size
  clamping
- [Medium] selftests/pipe: child-side FIXTURE_TEARDOWN leaves global
  sysctls altered
- [Medium] selftests/pipe: predictable /tmp opens as root allow
  symlink/fchmod clobber
- [Low] selftests/pipe: hardcoded TEST_UID 54321 assumes zero existing
  host pipes
- [Low] selftests/pipe: missing fchmod() on self->in fails under
  restrictive umask
- [Low] selftests/pipe: FIXTURE_SETUP(limits) misses sysctl write and
  UID checks
- [Low] selftests/pipe: write_limit() and getpagesize() duplicate
  pipe_util.h
- [Low] selftests/pipe: FIXTURE_SETUP(limits) leaks /tmp files on
  assertion failure
--

commit f0c3786d38f93d6c1a1600f31b1216a0780c1f73
Author: Christian Brauner <brauner@kernel.org>

selftests/pipe: test the limits on the pipes of a user

This commit adds the pipe_user_limits selftest to verify that a task's
internal splice pipe is not charged against fs.pipe-user-pages-hard or
fs.pipe-user-pages-soft when splicing or calling sendfile() as an
unprivileged user.

> diff --git a/tools/testing/selftests/pipe/pipe_user_limits.c b/tools/test=
ing/selftests/pipe/pipe_user_limits.c
> new file mode 100644
> index 0000000000000..a05763e24f9b6
> --- /dev/null
> +++ b/tools/testing/selftests/pipe/pipe_user_limits.c
> @@ -0,0 +1,257 @@

[ ... ]

> +/* A user that has no pipes. */
> +#define TEST_UID	54321

[Severity: Low]
Can this fail spuriously if UID 54321 already holds open pipes on the host?

All three tests assume user->pipe_bufs starts at zero for TEST_UID, so any
existing pipe owned by UID 54321 causes pipe() to fail with ENFILE in the
hard-limit tests or breaks the F_GETPIPE_SZ assertions in soft_budget().
Selecting an unused UID at runtime or checking for a zero baseline would
avoid depending on an undocumented hardcoded UID.

> +#define FILE_SIZE	100
> +/* A pipe has 16 buffers, or 2 once its user is above the soft limit. */
> +#define PIPE_PAGES	16
> +#define PIPE_MIN_PAGES	2

[Severity: Medium]
Does hardcoding PIPE_PAGES to 16 break when fs.pipe-max-size clamps
unprivileged pipes below 16 pages?

In fs/pipe.c:__alloc_pipe_info(), unprivileged pipes are clamped to
pipe_max_size >> PAGE_SHIFT.  Because pipe_max_size defaults to 1 MiB
regardless of page size, a CONFIG_PAGE_SIZE_256KB kernel clamps default
pipes to 4 pages even with default sysctls (and the same happens on any
architecture if fs.pipe-max-size is lowered).

When pipes get fewer than 16 pages, hard_into_pipe() and soft_budget()
fail, while hard_into_pipe_twice() and hard_between_files() leave headroom
under the 16-page limit and can pass silently.  Deriving the effective
default pipe page count from fs.pipe-max-size (or an initial unprivileged
pipe's F_GETPIPE_SZ) and skipping if it cannot be distinguished from
PIPE_MIN_PAGES would avoid this.

[ ... ]

> +static int write_limit(const char *path, const char *val)
> +{
> +	ssize_t n;
> +	int fd;
> +
> +	fd =3D open(path, O_WRONLY);
> +	if (fd < 0)
> +		return -1;
> +	n =3D write(fd, val, strlen(val));
> +	close(fd);
> +	return n =3D=3D (ssize_t)strlen(val) ? 0 : -1;
> +}

[Severity: Low]
Could this test include pipe_util.h and reuse write_file() instead of
duplicating it as write_limit()?  The same header also provides page_size
initialized via sysconf(_SC_PAGESIZE), which soft_budget() could use in
place of getpagesize().

[ ... ]

> +FIXTURE_SETUP(limits)
> +{
> +	char data[FILE_SIZE];
> +	int fd;
> +
> +	if (geteuid())
> +		SKIP(return, "needs root");
> +	if (read_limit(HARD_LIMIT, self->hard, sizeof(self->hard)) ||
> +	    read_limit(SOFT_LIMIT, self->soft, sizeof(self->soft)))
> +		SKIP(return, "no pipe-user-pages limits");
> +	self->saved =3D true;

[Severity: Low]
Should FIXTURE_SETUP(limits) also check write access to the sysctls and
whether switching to TEST_UID works?

Both pipe-user-pages sysctls are mode 0644, so inside a container with
read-only /proc/sys or an unprivileged user namespace where geteuid() is 0,
read_limit() succeeds and the tests later fail on write_limit() with EACCES
or EROFS instead of skipping.  Similarly, if TEST_UID is unmapped or
setgroups is denied in a user namespace, as_user() exits with 100 and fails
the test instead of skipping.

> +
> +	snprintf(self->in, sizeof(self->in), "/tmp/pipe_user_limits.in.%d", get=
pid());
> +	snprintf(self->out, sizeof(self->out), "/tmp/pipe_user_limits.out.%d", =
getpid());
> +	memset(data, 'l', sizeof(data));
> +	fd =3D open(self->in, O_WRONLY | O_CREAT | O_TRUNC, 0644);
> +	ASSERT_GE(fd, 0);
> +	ASSERT_EQ(write(fd, data, sizeof(data)), sizeof(data));
> +	close(fd);
> +	fd =3D open(self->out, O_WRONLY | O_CREAT | O_TRUNC, 0666);
> +	ASSERT_GE(fd, 0);
> +	ASSERT_EQ(fchmod(fd, 0666), 0);
> +	close(fd);

[Severity: Medium]
Are these predictable /tmp opens as root safe against symlink attacks?

With upstream's default fs.protected_symlinks =3D 0, a local user can
pre-create /tmp/pipe_user_limits.out.<pid> as a symlink to a root-owned
file, causing root to truncate it and make it world-writable via
fchmod(fd, 0666).  Creating a private directory with mkdtemp() (as the
sibling pipe selftests do) and avoiding mode 0666, for example by
fchown()ing self->out to TEST_UID with mode 0600, would close this.

[Severity: Low]
Does self->in also need fchmod(fd, 0644) to work under a restrictive umask?

Under a umask like 0027 or 0077, open(self->in, ..., 0644) creates a
root-owned 0640 or 0600 file, so open(in, O_RDONLY) as TEST_UID fails with
EACCES in all three tests.

[Severity: Low]
Will the /tmp files leak if one of the ASSERT_* checks in
FIXTURE_SETUP(limits) fails?

kselftest_harness.h keeps no_teardown set until FIXTURE_SETUP returns, so a
failure on write(), the second open(), or fchmod() aborts without running
FIXTURE_TEARDOWN(limits), leaving self->in or self->out behind on disk.

> +}
> +
> +FIXTURE_TEARDOWN(limits)
> +{
> +	if (!self->saved)
> +		return;
> +	write_limit(HARD_LIMIT, self->hard);
> +	write_limit(SOFT_LIMIT, self->soft);
> +	unlink(self->in);
> +	unlink(self->out);
> +}

[Severity: Medium]
Should this use FIXTURE_TEARDOWN_PARENT(limits) so host-wide sysctls are
still restored if the test child dies from a signal?

With FIXTURE_TEARDOWN, teardown runs only inside the test child.  If the
child is killed by a signal after modifying the sysctls, the parent skips
teardown and leaves fs.pipe-user-pages-hard at 16 pages (causing host-wide
ENFILE for unprivileged users) or at 0 (disabling the limit), along with
the /tmp files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D80

