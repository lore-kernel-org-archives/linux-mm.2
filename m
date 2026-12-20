Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13DE6606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 17:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de8kvPgz
Received: by kanga.kvack.org (Postfix)
	id DE4446B00EF; Sun, 20 Dec 2026 12:23:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D94446B05B0; Sun, 20 Dec 2026 12:23:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C84DB6B05B1; Sun, 20 Dec 2026 12:23:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9F8966B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 12:23:52 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F39EFC1264
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:23:51 +0000 (UTC)
X-FDA: 85565033904.29.C284E13
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4B9BA1A0017
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:23:50 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=de8kvPgz;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797787430;
	b=cUz9sw8as2YPieNZAfwRCJUZCoB4lvLgnCY1nUXXd7EHlLi7MpLZDCu2GFcuPvKQ4p5kcQ
	bg/BCG4/Y8H8KrmU8uAV7E9xHWWzJoTf+2MlT22VYdLxZ/AIjYyA9BjmDifSsqFsQ5VDho
	Mn7dBkUZcnqomK/q+MI8ZqZeLT0K7bg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797787430;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SnM5WKvND8kP8Q11/DqXZZDki2DkkNZcNU6zaNGlHZg=;
	b=Hgwx4NMXtBWKSX0N6VvLumuJn6xydYUbM9V0e2TlCC/+VVmL9prqQ8C/XJB43dhcDK24Xa
	qK4z6llPnYRoeJUuoooTyPRpr2DWXCAwU1ZCCWjd4n5eactpO6WT9PL7PYsk4fumCltb+t
	NKmYNlF56Pb+IBzV60yYKHfBwypCPrA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=de8kvPgz;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 552F2602BE;
	Sun, 20 Dec 2026 17:23:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A241F000D9;
	Sun, 20 Dec 2026 17:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787429;
	bh=SnM5WKvND8kP8Q11/DqXZZDki2DkkNZcNU6zaNGlHZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=de8kvPgzdPFm9j9q5Haqch7YwJhwt/q5iqliNt/2p47ioPrmiH1h68UOaCx5RnvuM
	 1VUGdYiTJdyqkP7vudF2iDxrZxOJHtaQ7y+uQTjm4QEaRCqSD8Ewcq/DXVStbLmu8P
	 XsIPI0hRpRI8wraSQuUlOp37daW2yMa/ugL3iRmGqzvmJVKfxCS6B5LHu4/KUJt0pr
	 AOJBZ03hHhXXrGCcuALv/TPk4cXA2nzMv5efsttNNQiO1FeaXfLGnrO7ZBQi83yXX+
	 86MFxVqJmZl3SmjOR23YFBgnBJHqdy0m9Nt2BB0/hWqHsIzzS4g7azJWh+cyiOxZm+
	 SHrV5RhyM+EPA==
Message-ID: <sashiko-outbox-280548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of
 charge_reserved_hugetlb.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kurt Lin" <lylin1023@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Mina Almasry" <almasrymina@google.com>, linux-mm@kvack.org
In-Reply-To: <20261219172300.1922581-1-lylin1023@gmail.com>
References: <20261219172300.1922581-1-lylin1023@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 17:23:48 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4B9BA1A0017
X-Rspam-User:
X-Stat-Signature: p36z7k87pz8kd75t67tfh1f6u5wujzie
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797787430-97347
X-HE-Meta: U2FsdGVkX18+uFEmNeYoWPe2PeqYT3kcr51LX1H9lG9PJA9AWweCynjfOn04xYRgh92MARfUvyPEhDmfPefYZ1Yp7lxEjtu8Y3RlEePGkPD2ArzWIp/Ev6dC3aDkB4+QMPsAQwEKMJnfffYVUCWWpae0Qq3CBq79U/8x14jyJyHfg29C9VPTIOhA8c5FNmLCXzt+DRsIxo+Sz9bHUd6/oSfOVFQF53TiQqjaja1babV4z8Ug74HTVRs54Bg+KdR/MWWIUcaaQaHh5fs32AHgYh9oLNd1fcgqIkl9OCyEh0LZzM5xU03n1mwN7lAZhRAW0FfiUpz/RGOIQ/aOCiJ/XzQk7GN+e+JUBZbUDvLAuWxEBkOHptcI8zK0dRz/Ivbm8T0MOYvFoMf65xTM81+gkf9nWip3nq0SdpCdPlxU3rxQ1yFr6i19aEULj8EYczmNqUREdLq8YYVg4v7hJbecoEsEduRKIVxDPR4FWkM8nz732mKBI/nz6aO6VEOaaargiDLKHQ8ZwoZsLShhikEx1grlqSKsxW71UqE9LXembV34lrEAl8XwDnV2cebpRmL3A5f9XIMF6OarMFRggcukN46Xhzmujhcs6ate7sPyu9nxQA51DiXAjkw2sQ0hRl0D51H6045QxMZUSB2zChwVtiG5qR+UifP0gxliZNwvbBdmX4BH8yQ9raTpCgR6p5vUlii4lU+0H/Gc7LrC8k7ElahxAiMFUuhSYZUyIfWekSNYCObguhTVH+dMNnEQ0I5+TuuXg/0iCDDt5nA86Yep+i4RiRkxN07RtQBNdOSVIqrN4kp/CJhW2MA4D52esy2DcSURyjVKBp9OF7Efw4PFsEOGwop+UKp/1kX9fsMA3wG+YgtsMbUKZAdOh5IxblfqJDxu6fQUJupv+oSCgEPeOrJ95l9YisY7t1O2bxyRdNIQ/XxkhSMM/akZMu7Htu5kdJemGFub03b5xnG0Cut
 0IgBXTae
 ernpj9/A/K7VmixAuq9XV+bGZH8SVXbZNQNWXRT+pj0pkMv8bEau3IpX7g7ly3cWMbbyPDXoHuThSY5j4iYrthYCGt65brEtG222oPY9YhCeA29x9BpmdfKG/uo69K+RppZJCj4tsnFyfBcGsvUNmmKjMIfYH0mRxKATMtXx+oZ3dXa32VmtRWXmC01JwY1AupMJs5k/hpSj8TBq0wsxlmJl7m/acMzVcj8MUi81kEjCy/uIZvyTqXN1iGe+ANRepHHfdAjya3oW4HsJAuKXZQyYmbZns7krIiS6/Ft8yd8rwMCQEUqDK3xkzO+yiqB0IdYomrikgvxw83qyD0wurE/WAjfGulXKqaPXo/wOdB5gWWofMhmfHMyfzJWrFA+HcNSIY3xagvRBTXveEd4rbeeXw4IsyoFNuJ4KBcyJrbZzxgDcpHcWb4jcxGLCUATJptV6ieJVqf1VXCeWpHKxro14xeXw/P+yTJxT1QfJ0jn1nfJALriZIHo1Zp5x8DNvS2dKNtbsIctPycN1x2ZifdyBw3migYya+nBobuU8dj1RPCsyBQnCaR2VE5nMkVhQmvrP72Oxkpocpc5WA/pjYC0zRTBMfhBW2cW2mvqUe9OUj9QnE3Cw/nWih/QIVB+Ko8of0+4VLRkjpine3EQCLMhOIyCFEioTG6iAjAyb5JmO9VEekMtmTQtgv3JJaulxD3LXAlKHE0j4zD1bkmmV1SDVrIPtWapmS6rhT5PzqhxbWkiqS+3KTcc8mCTdRZWArzK44a0zyW5MFwJatrdoro4/3Z6TKW8BpDMPrQyq70NnofzkZyyAnbdpo7wcp1rCnraTs8RXenx64ZYOLnnsrK3dbh07NxaoOt6geG+iKCT0HKGQ3va2g9CCqPjCQ6uIy13CDqPPD/iZUCXc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] selftests/mm: METHOD_SHM lacks CONFIG_SYSVIPC skip and
  shm_limits_prepare()
- [Medium] selftests/mm: run_multi_case() unlinks uninitialized fpath1
  and fpath2
- [Medium] selftests/mm: async-signal-unsafe exit() risks deadlock in
  cleanup_all()
- [Medium] selftests/mm: signal race in cg_create_limited() and
  cg_remove_sub()
- [Low] selftests/mm: setup failures use ksft_test_result_fail() instead
  of error
- [Low] selftests/mm: main() calls ksft_print_header() after early skip
  exits
- [Low] selftests/mm: run_single_case() omits exact-limit boundary
  coverage
- [Low] selftests/mm: shared hugetlbfs persistence after exit not
  verified
- [Low] selftests/mm: run_multi_case() short-circuit OR skips
  active_sub1 cleanup
- [Low] selftests/mm: run_worker_child() clobbers shmat() errno with
  shmctl()
- [Low] selftests/mm: world-traversable mounts in mount_hugetlbfs() and
  cg_setup()
--

commit 6fc7b36fdee7de45e2564da5b139508c5b179793
Author: Kurt Lin <lylin1023@gmail.com>

selftests/mm: add a C version of charge_reserved_hugetlb.sh

This commit adds hugetlb_cgroup.c under tools/testing/selftests/mm/ as a C
implementation of charge_reserved_hugetlb.sh, wired into Makefile and
run_vmtests.sh.  It tests HugeTLB cgroup reservation and fault accounting
across cgroup v1/v2, hugetlbfs/MAP_HUGETLB/SysV shm, and supported huge
page sizes.

Link: https://lore.kernel.org/all/20261205003359.261a676af447f5e8d90ef790@l=
inux-foundation.org/ [1]
Link: https://lore.kernel.org/all/20261218125532.d90b9d06120efbfc33937988@l=
inux-foundation.org/ [2]

> diff --git a/tools/testing/selftests/mm/hugetlb_cgroup.c b/tools/testing/=
selftests/mm/hugetlb_cgroup.c
> new file mode 100644
> index 0000000000000..b11dbeb70ebaa
> --- /dev/null
> +++ b/tools/testing/selftests/mm/hugetlb_cgroup.c

[ ... ]

> +static int cg_create_limited(const struct cg_ctx *ctx, int idx,
> +			     const char *size_label, unsigned long usage_lim,
> +			     unsigned long rsvd_lim, char *out, size_t outlen)
> +{
> +	int ret;
> +
> +	ret =3D snprintf(out, outlen, "%s/hugetlb_cg_%d_%d",
> +		       ctx->root, parent_pid, idx);
> +	if (ret < 0 || (size_t)ret >=3D outlen) {
> +		out[0] =3D '\0';
> +		return -ENAMETOOLONG;
> +	}
> +
> +	if (cg_create(out) && errno !=3D EEXIST) {
> +		out[0] =3D '\0';
> +		return -errno;
> +	}

[ ... ]

> +static int cg_remove_sub(char *path)
> +{
> +	int ret =3D 0;
> +
> +	if (path[0] =3D=3D '\0')
> +		return 0;
> +	if (cg_destroy(path))
> +		ret =3D -errno;
> +	path[0] =3D '\0';
> +	return ret;
> +}

[Severity: Medium]
Can a termination signal during cg_create_limited() cause cleanup_all()
to run cg_killall() on the cgroup root?

hugetlb_save_settings() installs hugepage_restore_settings_sighandler()
for SIGTERM/SIGINT/SIGHUP/SIGQUIT, which calls exit() and runs
cleanup_all() -> cg_teardown() -> cg_remove_sub(active_sub1).  Unlike
the mount and worker helpers, cg_create_limited() writes directly into
active_sub1/active_sub2 without calling block_term_signals():

cg_create_limited()
  snprintf(active_sub1, ..., "%s/hugetlb_cg_%d_%d", ctx->root, ...)
  <SIGTERM>
    hugepage_restore_settings_sighandler()
      exit() -> cleanup_all() -> cg_teardown()
        cg_remove_sub(active_sub1)
          cg_destroy(ctx->root)  <-- rmdir() EBUSY, loops cg_killall()

If the signal arrives after ctx->root is copied into the zero-filled
buffer (or before out[0] is cleared on truncation), cg_destroy() gets
the cgroup root mountpoint, hits EBUSY on rmdir(), and loops calling
cg_killall() on the root cgroup.  Similarly, cg_remove_sub() calls
cg_destroy() and clears path[0] without masking termination signals, so
a signal during teardown can re-enter cg_destroy() on the same path.

Formatting into a local buffer and updating or clearing active_sub1/2
under block_term_signals() would close this window.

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
Can an unprivileged local user pin these temporary mounts and block
cleanup?

mount_hugetlbfs() and cg_setup() call mkdtemp() directly under /tmp and
mount hugetlbfs (default mode 0755 without mode=3D0700) or cgroup/cgroup2
(kernfs root mode 0555) onto it, replacing the 0700 directory mode.  An
unprivileged user can open or chdir into the mountpoint, causing umount()
in unmount_hugetlbfs() to fail with EBUSY (leaking the mount) and keeping
a temporary v1 hugetlb superblock alive past MNT_DETACH so hugetlb cannot
rebind to cgroup v2.

Mounting on subdirectories inside a private 0700 parent directory
created with mkdtemp() prevents unprivileged users from traversing to
the mountpoints.

[ ... ]

> +/*
> + * Registered AFTER hugetlb_save_settings() so LIFO atexit() order tears=
 down
> + * workers, hugetlbfs mounts, and cgroups before restoring nr_hugepages.
> + */
> +static void cleanup_all(void)
> +{
> +	if (getpid() !=3D parent_pid)
> +		return;
> +	/* Reap child2 before child1 in reverse spawn order. */
> +	reap_active_child(&active_pid2, &active_fd2);
> +	reap_active_child(&active_pid1, &active_fd1);
> +	unmount_hugetlbfs();
> +	cg_teardown(&active_cg);
> +}

[Severity: Medium]
Can relying on hugepage_restore_settings_sighandler() calling exit()
deadlock cleanup_all() on SIGTERM or SIGINT?

Calling exit() from a signal handler is not async-signal-safe.  Most of
main() and the test helpers run with termination signals unmasked while
calling stdio and heap routines (ksft_test_result_*(), setmntent(),
fopen()).  A signal arriving inside one of those calls will self-deadlock
when exit() flushes stdio or cleanup_all() -> cg_teardown() ->
wait_v1_cgrps_drained() calls fopen() and ksft_print_msg():

ksft_test_result_pass()
  lock(stdout)
  <SIGINT>
    hugepage_restore_settings_sighandler()
      exit()
        fflush(stdout)  <-- self-deadlock on stdout lock

cleanup_all() also leaves termination signals unmasked across waitpid(),
cg_destroy(), and up to two seconds of polling in cg_teardown(), so a
second termination signal re-enters exit() while glibc holds its exit
handler lock.  Installing a sigaction() handler that only sets a
volatile sig_atomic_t flag and performing teardown synchronously in the
main control flow would avoid both deadlocks.

[ ... ]

> +	case METHOD_SHM: {
> +		int flags =3D SHM_HUGETLB |
> +			    (int)(shift << HUGETLB_FLAG_ENCODE_SHIFT) |
> +			    IPC_CREAT | 0600;
> +
> +		shmid =3D shmget(IPC_PRIVATE, size, flags);
> +		if (shmid < 0) {
> +			write_status(c2p_w, STAGE_MAP_FAIL, errno);
> +			_exit(0);
> +		}

[Severity: Medium]
Should METHOD_SHM skip when CONFIG_SYSVIPC is disabled and prepare SysV
shm limits via shm_limits_prepare()?

When CONFIG_SYSVIPC=3Dn, shmget() fails with ENOSYS and both
run_single_case() and run_multi_case() report ksft_test_result_fail()
instead of skipping METHOD_SHM with a reason string.  On hosts with
SysV IPC enabled but smaller /proc/sys/kernel/shmmax or shmall limits
(run_multi_case() allocates up to 3 * hsize concurrently), shmget()
fails with EINVAL or ENOSPC; hugetlb-shm.c and thuge-gen.c reuse
shm_limits_prepare() and SHM_LIMITS_RESTORE() from vm_util.h for this.

> +		addr =3D shmat(shmid, NULL, 0);
> +		/* Destroy automatically once detached or killed by SIGBUS. */
> +		shmctl(shmid, IPC_RMID, NULL);
> +		if (addr =3D=3D (void *)-1) {
> +			write_status(c2p_w, STAGE_SHMAT_FAIL, errno);
> +			_exit(0);
> +		}

[Severity: Low]
Can shmctl() overwrite errno before write_status() reports a shmat()
failure?  Saving errno immediately after shmat() would preserve the
actual error code.

[ ... ]

> +static void run_single_case(const struct cg_ctx *ctx,
> +			    const struct size_info *si, enum single_kind kind,
> +			    enum alloc_method method, bool priv, bool populate,
> +			    bool noreserve)
> +{
> +	static const char * const kname[] =3D {
> +		"reserve", "write", "exceed_rsvd", "exceed_fault"
> +	};
> +	const unsigned long nr =3D 2, size =3D nr * si->hsize;
> +	unsigned long usage_lim =3D (kind =3D=3D CASE_EXCEED_FAULT ? 1 : POOL_P=
AGES) *
> +				  si->hsize;
> +	unsigned long rsvd_lim =3D (kind =3D=3D CASE_EXCEED_RSVD ? 1 : POOL_PAG=
ES) *
> +				 si->hsize;

[Severity: Low]
Does setting usage_lim and rsvd_lim to POOL_PAGES * si->hsize leave the
exact-limit boundary untested?

charge_reserved_hugetlb.sh tested size =3D=3D cgroup_limit =3D=3D
reservation_limit (5 pages), whereas here nr is 2 and POOL_PAGES is 3,
so no case charges up to the exact limit.  Setting usage_lim and
rsvd_lim to nr * si->hsize for CASE_WRITE would restore that coverage
without extra runtime cost.

[ ... ]

> +	if (cg_create_limited(ctx, 1, si->label, usage_lim, rsvd_lim,
> +			      active_sub1, sizeof(active_sub1))) {
> +		ksft_test_result_fail("%s (setup_cgroup failed)\n", desc);
> +		return;
> +	}

[Severity: Low]
Should harness and environment setup failures report
ksft_test_result_error() instead of ksft_test_result_fail()?

That keeps infrastructure failures distinct from failures of the kernel
behavior under test.  The same applies to worker_spawn() and child setup
failures (STAGE_ENTER_FAIL, STAGE_OPEN_FAIL, STAGE_SHMAT_FAIL) in
run_single_case() and run_multi_case(), as well as mount_hugetlbfs()
failures in run_all_sizes().

[ ... ]

> +cleanup:
> +	worker_finish(&wp);
> +	if (method =3D=3D METHOD_HUGETLBFS)
> +		unlink(fpath);
> +	if (pass)
> +		pass =3D verify_zero(ctx, active_sub1, si->label, desc);

[Severity: Low]
Does unlinking fpath right after worker_finish() miss verifying that
shared hugetlbfs charges persist after process exit?

Documentation/admin-guide/cgroup-v1/hugetlb.rst specifies that shared
hugetlbfs memory stays charged until unreserved or deallocated (file
removal), which charge_reserved_hugetlb.sh verified by letting
write_to_hugetlbfs exit before reading the counters.  Checking the
counters between worker_finish() and unlink() for shared hugetlbfs
mappings would preserve that coverage.

[ ... ]

> +static void run_multi_case(const struct cg_ctx *ctx, const struct size_i=
nfo *si,
> +			   enum alloc_method method, bool priv, bool populate,
> +			   bool noreserve, bool do_write)
> +{
> +	const unsigned long lim =3D POOL_PAGES * si->hsize;
> +	unsigned long exp_u1, exp_r1, exp_u2, exp_r2;
> +	unsigned long u1 =3D 0, r1 =3D 0, u1_after =3D 0, r1_after =3D 0;
> +	unsigned long u2 =3D 0, r2 =3D 0;
> +	char desc[128], fpath1[PATH_MAX], fpath2[PATH_MAX];

[ ... ]

> +	if (cg_create_limited(ctx, 1, si->label, lim, lim,
> +			      active_sub1, sizeof(active_sub1)) ||
> +	    cg_create_limited(ctx, 2, si->label, lim, lim,
> +			      active_sub2, sizeof(active_sub2))) {
> +		ksft_print_msg("%s: setup_cgroup failed\n", desc);
> +		goto cleanup;
> +	}
> +
> +	snprintf(fpath1, sizeof(fpath1), "%s/cg1", active_mnt);
> +	snprintf(fpath2, sizeof(fpath2), "%s/cg2", active_mnt);

[ ... ]

> +	if (method =3D=3D METHOD_HUGETLBFS) {
> +		unlink(fpath2);
> +		unlink(fpath1);
> +	}

[Severity: Medium]
Can cleanup pass uninitialized fpath1 and fpath2 buffers to unlink()?

If either cg_create_limited() call fails, goto cleanup skips the
snprintf() calls that initialize fpath1 and fpath2, and for
METHOD_HUGETLBFS cleanup passes both uninitialized stack arrays to
unlink().

[ ... ]

> +	if ((cg_remove_sub(active_sub2) || cg_remove_sub(active_sub1)) && pass)=
 {
> +		ksft_print_msg("%s: rmdir cgroup failed\n", desc);
> +		pass =3D false;
> +	}

[Severity: Low]
Will short-circuit evaluation of || skip removing active_sub1 if
cg_remove_sub(active_sub2) fails?

Leaving active_sub1 behind lets stale cgroup state persist into later
cases because cg_create_limited() reuses the same directory name and
ignores EEXIST.

[ ... ]

> +	if (geteuid() !=3D 0)
> +		ksft_exit_skip("This test must be run as root\n");

[ ... ]

> +	ksft_print_header();
> +	ksft_set_plan(plan);

[Severity: Low]
Should ksft_print_header() be called before the early ksft_exit_skip()
checks?

All six early skip paths and the ksft_print_msg() loop run before
ksft_print_header(), so early skips omit the TAP version 13 header and
line buffering on stdout.  Calling ksft_print_header() right after
argument parsing fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219172300.1922=
581-1-lylin1023@gmail.com?part=3D1

