Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 436C1606A683
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 19:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOexyg7g
Received: by kanga.kvack.org (Postfix)
	id EDEB46B05B0; Mon, 28 Dec 2026 14:45:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB6376B05B2; Mon, 28 Dec 2026 14:45:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA6A16B05B3; Mon, 28 Dec 2026 14:45:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A5706B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 14:45:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6FE6314016C
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:45:33 +0000 (UTC)
X-FDA: 85594421346.26.3F8CFA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id A7679C0009
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:45:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iOexyg7g;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798487131;
	b=ISNvX3oOLnob73vKt3ROEcGkZdh+dmZy3zSm5mJ3g5CXbNEtbqCbSWSo3q7gK8b8z4D47C
	jE3vskijz202fF2PUfW5gVDI5n5C++kk6DYkxUOm2K0IhhCbm1QeDG3GYzOccxevk+mE7C
	S3PWgebQHLP2DfjU9/NOidLXj8BtT+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798487131;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y2nwGP/qPHzKjaLNoW2AsRMcIS4R1OHZp7cfhrBjqwI=;
	b=XeQZrgT9Kyy3I1nIyJHbPzKjCZuuCdYm324TomMPiQcm77ynqwFJel8PNW8DywtEVDCrm0
	LC3xN7vX44eal5b4JDQw0Jfh2nEOWz2nYGo9kpnhQxodRAkLcfcroRrV7aPFRhFDf+lYJE
	1Y2gTufJ80k8TRTNEzqaWOuCaBy98AA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iOexyg7g;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E71643435;
	Mon, 28 Dec 2026 19:45:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF6B1F000DA;
	Mon, 28 Dec 2026 19:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487130;
	bh=y2nwGP/qPHzKjaLNoW2AsRMcIS4R1OHZp7cfhrBjqwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOexyg7gn354ZBWYzjcloIWOdTCi+YNtKNbhYem3db4hvdBMPfKF+QS8FLMEe8joN
	 sQDunwMPTxAwCkqCxYDUMfkZXUsLo9RsW0eDxw3fkPSbKEMw8JH7SYbIv2s7RlCj7V
	 IwztUItv+3vPqCHpOjV7RTKEPUKl+j7DvzjXVyEdlvdyS/Mi56OyxwnDTyk+NbQx84
	 T+hIwByAduDhfd/d8yC3WN/NQ7B+1Z/Jldk9KXeBD9m0R55NTVyYmiGHrrFvGM82wC
	 92sYGMchZVmVgASt+fW1bxmOHK8buDmpa4XgVNn8G/Y+QZ6pZIt5SAMUwauMQtd74G
	 XX1CD7I8JIs8A==
Message-ID: <sashiko-outbox-290795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selftests/mm: add a C version of
 charge_reserved_hugetlb.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kurt Lin" <lylin1023@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Mina Almasry" <almasrymina@google.com>, linux-mm@kvack.org
In-Reply-To: <20261228162704.1405561-1-lylin1023@gmail.com>
References: <20261228162704.1405561-1-lylin1023@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 19:45:29 +0000
X-Stat-Signature: qwtxi9o4zwempfosny6os9kgsatj3yxa
X-Rspam-User:
X-Rspamd-Queue-Id: A7679C0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798487131-873088
X-HE-Meta: U2FsdGVkX1/f9w5vh5knLdBH0yAW+v+bSt4tTEeJD6WW598tnEtNb/9fBmJTmpPwg7ZELW+FB+DDJwEXNvUvwMtaoweSt4Fqi7Rbv5lQQ70ZdHQ9WjNUFKllYskRJkOohYQEuP6PhKQkdh1lZm12OjRDiYu/x5zxY7W5fZnHx/rke+jw+fb5hxPXSKXyfRStz9+2s+/cU0RSgB173obykHrjfy6bWNah+Fj5sLbGxoSCocNs5aNzgwmOYdK/tf1v5jekR70lO0QI4xqzLfu0QGfpJdeKgH8jPYwsat5u/JKd+pd34/vXk04N+GC8AyRd/wgOyeB8ITXGXvOgpKPcBU31m1xY8Dp3RpQYRpmFZZiWT14gMxjcebsQGomu4tleeM+H1XjKiN2hHxjnTpH9gmFMw+aKvxMz83lK9forAaKhb9gn/rvD+P+NwkJsJ1s9YkZuH8M59wnjESxHgACS5hn4iIxqEX6q802wKOV6IWWcTX/mw9ISwRLuF5j4pekabb6KI2o4mdTHWkxysH+z5Qxkd6XOO706kOHlEr2oqwRkm0nqk1JG6r0KytMGgn9lMpZlZIb3dPq4S+YD87ISCIfPc638yr/61tJft1X83NPKw/2iiIIM3xNf8C+ZC+P7iRob1eX6t7rl3axSog0/untRya4L8bCGCBtSyDb+FKTdbnXrjVCawz1Wx2M6EqbpngvkyeP/15QPOvHJotUSiHDVsxUDM2eN49gMBaIbuY2PJUjDzwNHK/GncgwVLIgSd2QpP2HYKtQzkUTMHI3MbVnth+Cl6w8TIO+wzz57DYNCAPqNltfFElQkypq5g9SVdG0mJHdn8NPhuYVhP5A4/9nmwMDpzUnd2qjQYTPHZ5qh6/RgsvFCynGt0Hhq+QW8R4XISNQUlMVdbFfENNYFGoP7Q7SpcW2Ix8tTfWY8eykCk6JNdfoEsXloqTzRu0hDM3Lh5JHL2yVupWwzxXJ
 MticoVJM
 E4XbEwqjnyybP4ktaEEyo3mhA6whEKfuYqqD7vPzRS92uJmEy1DthnYdTv5tPy5CdLdSiKLvlZWTnMdiUKLhMC7Kj1GoiiCsv0wYryNgeGiPDBukhpPHbut/Y6IzPRL2jnJP6EALIjcHpul080psAh7F3+ijqI4ijnAqacDaVxy2sA+JhI6SLdp/SMqifPIjtkHlhiSQJipH1IQPx10pfKnTa5APKg4xPTc1x6Qgea7qgr9g4f7PObzbL8iUR8geYwaYfheBmb4C26NTtRKI7nBHlchW0+/tgjam8NsTh5C+BygZudhXvJlD05Xb9DZXuuLSKx1nVQBrWrTPj4SDOrFTlN02hulzd6eWH3c7ihkHdUsuLJuG7mc2siavShbDHYhq7Wykf/gnEnJP2dt36p2q21foDSqeEcUxRFko2UhEEE3+ZMonuD3rS5sVPxkDlny62GsPq7NAenPWijBY/U1Rtn9BdiGltiFn1sBa9Tli7iEJZTv7uOJN8U27+wsw0J2b0lj5VnOmjpU1CI9kObp44KWGaAfT0UwK08Z/ZpMgZVBdaXisuJoGjI6yihbIdO7Db9Up1QwToMTlDy3iQ2VWcZaHD3cYt9M4yFyGcQfgbMwc04yaVHinfHnMjAZCzGpr24Bilfc1gk0y7nOpfNuzIC6Y1MnkV4qU4HGekjBEGOw7tc2SvCYnQrG9nrcdT9cK1xdHW/QMvObCV1CEw+Zr13e4hEE1TRmZB+8CnqChaWFBajkz0MrfgPoyK55mEkxfbdIiZ+M+B7SWA7vz92rPL4TrwQX4z6ZlYz4maL0V4edw7B4UkfYeZR7kJuQaTHmjiPvaThrfqmifepBt6K+/ptVyakEryh2C5UHshNvqAPYr1CTxIg1g+xNZl6YCsYq3jYLSkSajtr1MyzXItBPcpMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/mm: unconditional shm_limits_prepare() fails when
  CONFIG_SYSVIPC=3Dn
- [Medium] selftests/mm: async-signal-unsafe exit() risks deadlock in
  cleanup_all()
- [Low] selftests/mm: setup failures use ksft_test_result_fail() instead
  of error
- [Low] selftests/mm: 256-byte buffer truncates cpuset files in
  cg_copy_cpuset_file()
- [Low] selftests/mm: parse_size_arg() accepts negative sizes via
  strtoul()
- [Low] selftests/mm: cg_remove_sub() masks signals across unbounded
  cg_destroy()
- [Low] selftests/mm: cg_find_unified_root() may leave ROOT_MAX buffer
  unterminated
- [Low] selftests/mm: world-traversable mounts in mount_hugetlbfs() and
  cg_setup()
--

commit 852e9c2be74774cf116d2fe6dcfa28b743f3764d
Author: Kurt Lin <lylin1023@gmail.com>

selftests/mm: add a C version of charge_reserved_hugetlb.sh

This commit adds hugetlb_cgroup.c as a C replacement for
charge_reserved_hugetlb.sh and wires it into the mm selftest Makefile and
run_vmtests.sh.

Link: https://lore.kernel.org/all/20261205003359.261a676af447f5e8d90ef790@l=
inux-foundation.org/ [1]
Link: https://lore.kernel.org/all/20261218125532.d90b9d06120efbfc33937988@l=
inux-foundation.org/ [2]

> diff --git a/tools/testing/selftests/mm/hugetlb_cgroup.c b/tools/testing/=
selftests/mm/hugetlb_cgroup.c
> new file mode 100644
> index 0000000000000..9b8eb9ea6b151
> --- /dev/null
> +++ b/tools/testing/selftests/mm/hugetlb_cgroup.c

[ ... ]

> +static bool v2_hugetlb_in_subtree(void)
> +{
> +	char v2_root[ROOT_MAX];
> +
> +	if (cg_find_unified_root(v2_root, sizeof(v2_root), NULL))
> +		return false;
> +	return cg_read_strstr(v2_root, "cgroup.subtree_control",
> +			      "hugetlb") =3D=3D 0;
> +}

[Severity: Low]
Can cg_find_unified_root() leave v2_root (and ctx->root in cg_setup())
without a NUL terminator?

cg_find_root() in tools/testing/selftests/cgroup/lib/cgroup_util.c copies
the mount path with strncpy(root, mount, len) and returns 0 without
checking for truncation.  Because ROOT_MAX is PATH_MAX - 256, a cgroup2
mountpoint of 3840 bytes or more in /proc/self/mounts fills the buffer
with non-NUL bytes and causes cg_read_strstr() or cg_create_limited() to
read past the end of the buffer.

Checking for truncation or rejecting paths >=3D ROOT_MAX (as
find_v1_hugetlb_mount() does) would avoid the out-of-bounds read.

[ ... ]

> +static int cg_copy_cpuset_file(const char *parent_dir, const char *child=
_dir,
> +			       const char *fname)
> +{
> +	char buf[256];
> +	int ret;
> +
> +	ret =3D cg_read(child_dir, fname, buf, sizeof(buf));
> +	if (ret =3D=3D -ENOENT)
> +		return 0;
> +	if (ret)
> +		return ret;
> +	if (buf[0] !=3D '\0' && buf[0] !=3D '\n')
> +		return 0;
> +
> +	/*
> +	 * On pre-existing cgroup v1 hierarchies co-mounted with cpuset, copy
> +	 * parent cpus/mems instead of hardcoding node 0 so multi-node huge
> +	 * page pools remain accessible.
> +	 */
> +	ret =3D cg_read(parent_dir, fname, buf, sizeof(buf));
> +	if (ret)
> +		return ret;
> +	return cg_write(child_dir, fname, buf);
> +}

[Severity: Low]
Will a 256-byte buffer truncate cpuset.cpus on high-CPU-count systems with
non-contiguous online CPUs?

cg_read() stops at sizeof(buf) - 1 bytes and returns 0 without signaling
truncation.  On a large machine with nosmt or isolated CPUs (for example,
0,2,4,...,254), the truncated string can split a CPU number or end on a
comma or hyphen, causing cg_write() to fail with -EINVAL and breaking
every cgroup v1 case.  Sizing buf to BUF_SIZE (from cgroup_util.h) avoids
this.

> +
> +static int cg_remove_sub(char *path)
> +{
> +	sigset_t old;
> +	int ret =3D 0;
> +
> +	block_term_signals(&old);
> +	if (path[0] !=3D '\0') {
> +		if (cg_destroy(path))
> +			ret =3D -errno;
> +		path[0] =3D '\0';
> +	}
> +	sigprocmask(SIG_SETMASK, &old, NULL);
> +	return ret;
> +}
> +
> +static int cg_create_limited(const struct cg_ctx *ctx, int idx,
> +			     const char *size_label, unsigned long usage_lim,
> +			     unsigned long rsvd_lim, char *out, size_t outlen)
> +{
> +	char path[SUB_MAX];
> +	sigset_t old;
> +	int ret;
> +
> +	ret =3D snprintf(path, sizeof(path), "%s/hugetlb_cg_%d_%d",
> +		       ctx->root, parent_pid, idx);
> +	if (ret < 0 || (size_t)ret >=3D sizeof(path) || (size_t)ret >=3D outlen)
> +		return -ENAMETOOLONG;
> +
> +	block_term_signals(&old);
> +	if (cg_create(path) && errno !=3D EEXIST) {

[Severity: Low]
Does masking termination signals across cg_destroy() make cg_remove_sub()
uninterruptible if rmdir() keeps returning EBUSY?

cg_destroy() in cgroup_util.c retries rmdir() on EBUSY forever with no
timeout.  Because cg_create_limited() ignores EEXIST and reuses an
existing directory, a leftover sub-cgroup inside it (or a task stuck in
uninterruptible sleep) leaves cg_destroy() spinning indefinitely with
SIGINT and SIGTERM blocked, forcing SIGKILL and bypassing cleanup_all(),
hugetlb_restore_settings(), and shm_limits_restore().

[ ... ]

> +static void unmount_hugetlbfs(void)
> +{
> +	sigset_t old;
> +
> +	block_term_signals(&old);
> +	if (active_mnt_mounted) {
> +		umount(active_mnt);
> +		active_mnt_mounted =3D false;
> +	}
> +	if (active_mnt[0] !=3D '\0') {
> +		rmdir(active_mnt);
> +		active_mnt[0] =3D '\0';
> +	}
> +	sigprocmask(SIG_SETMASK, &old, NULL);
> +}
> +
> +static int mount_hugetlbfs(unsigned long hsize)
> +{
> +	char opts[64];
> +	sigset_t old;
> +
> +	unmount_hugetlbfs();
> +	snprintf(opts, sizeof(opts), "pagesize=3D%lu", hsize);
> +
> +	block_term_signals(&old);
> +	snprintf(active_mnt, sizeof(active_mnt), "/tmp/hugetlb-mnt-XXXXXX");
> +	if (!mkdtemp(active_mnt)) {
> +		int err =3D -errno;
> +
> +		active_mnt[0] =3D '\0';
> +		sigprocmask(SIG_SETMASK, &old, NULL);
> +		return err;
> +	}
> +	if (mount("none", active_mnt, "hugetlbfs", 0, opts)) {

[Severity: Low]
Are these temporary mounts exposed to unprivileged users once mounted
directly under /tmp?

Mounting replaces mkdtemp()'s 0700 directory with the mounted root:
hugetlbfs defaults to 0755 when mode=3D is omitted, and cgroupfs/kernfs in
cg_setup() creates a 0555 root.  On a multi-user host, an unprivileged
user can open or chdir into the mountpoint and pin it, causing
unmount_hugetlbfs() to ignore EBUSY and leak the mount, and forcing
cg_teardown() onto MNT_DETACH where the v1 hugetlb superblock stays
pinned and blocks rebinding to cgroup v2.

Creating a private 0700 parent directory via mkdtemp() and mounting
beneath it (plus passing mode=3D0700 to hugetlbfs) would keep the mounts
isolated.

[ ... ]

> +	if (cg_create_limited(ctx, 1, si->label, usage_lim, rsvd_lim,
> +			      active_sub1, sizeof(active_sub1))) {
> +		ksft_test_result_fail("%s (setup_cgroup failed)\n", desc);
> +		return;
> +	}

[Severity: Low]
Should setup and environment failures here use ksft_test_result_error()
instead of ksft_test_result_fail()?

Keeping infrastructure errors distinct from failures of the behavior under
test is standard kselftest convention.  The same applies to worker_spawn()
and child setup failures in run_single_case() and run_multi_case(),
cg_create_limited() in run_multi_case(), and mount_hugetlbfs() in
run_all_sizes().  ksft_test_result_error() keeps the TAP plan balanced
while still exiting KSFT_FAIL via ksft_finished().

[ ... ]

> +static unsigned long parse_size_arg(const char *arg)
> +{
> +	unsigned long val;
> +	char *end;
> +
> +	errno =3D 0;
> +	val =3D strtoul(arg, &end, 10);
> +	if (errno || end =3D=3D arg || val =3D=3D 0)
> +		return 0;
> +
> +	if (*end =3D=3D '\0')
> +		return val;

[Severity: Low]
Does parse_size_arg() accept negative values when no unit suffix is given?

strtoul() accepts a leading '-', so "-s -1" wraps to ULONG_MAX instead of
returning 0.  main() then treats it as a valid size and exits KSFT_SKIP
instead of printing "Invalid size" and returning EXIT_FAILURE.  Rejecting
non-digit leading characters before strtoul() (as read_num() in
tools/lib/mm/file_utils.c does) fixes this.

[ ... ]

> +	/*
> +	 * Register hugetlb_save_settings() before cleanup_all() so LIFO
> +	 * atexit() tears down mounts and cgroups before restoring pools.
> +	 */
> +	hugetlb_save_settings();
> +	atexit(cleanup_all);

[Severity: Medium]
Can relying on hugetlb_save_settings()'s signal handler to call exit()
deadlock cleanup_all()?

hugepage_restore_settings_sighandler() in tools/lib/mm/hugepage_settings.c
is installed via signal() for SIGTERM, SIGINT, SIGHUP, and SIGQUIT and
calls exit(EXIT_FAILURE) directly from signal context.  Because
hugetlb_cgroup.c leaves termination signals unblocked during stdio calls
such as ksft_test_result_*() and read_hugetlb_cgroup_info(), a signal can
nest while stdout or a malloc lock is held:

ksft_test_result_pass()
  lock(stdout)
  <SIGTERM>
    hugepage_restore_settings_sighandler()
      exit(EXIT_FAILURE)
        cleanup_all() -> cg_teardown() -> wait_v1_cgrps_drained()
          ksft_print_msg() -> lock(stdout)  <-- deadlocks

Similarly, cleanup_all() does not mask sibling termination signals while
blocking in waitpid() or polling for up to 2 s in wait_v1_cgrps_drained()
and wait_v1_rebound_to_v2(), so a second signal during normal or
signal-driven exit re-enters exit() while glibc holds its exit-handler
lock.  Hanging until SIGKILL leaks active workers, temporary mounts,
cgroup changes, and modified hugepage/shm settings.

Installing a sigaction() handler that sets a volatile sig_atomic_t flag
and running teardown from normal context would avoid both deadlocks.

[ ... ]

> +	shm_limits_prepare(POOL_PAGES * max_hsize);

[Severity: Medium]
Will this abort the entire test with KSFT_FAIL on kernels built with
CONFIG_SYSVIPC=3Dn?

shm_limits_prepare() in vm_util.c calls ksft_exit_fail_msg() if reading
/proc/sys/kernel/shmmax fails, which happens whenever CONFIG_SYSVIPC or
CONFIG_SYSVIPC_SYSCTL is disabled.  That fails the binary before any
hugetlbfs or MAP_HUGETLB test runs, and even without shm_limits_prepare(),
run_or_count_matrix() schedules METHOD_SHM unconditionally while
run_worker_child() reports ENOSYS from shmget() as STAGE_MAP_FAIL instead
of skipping with a reason string.

Probing SysV IPC availability up front and skipping only the METHOD_SHM
cases with a reason string would let the rest of the matrix run on
CONFIG_SYSVIPC=3Dn kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228162704.1405=
561-1-lylin1023@gmail.com?part=3D1

