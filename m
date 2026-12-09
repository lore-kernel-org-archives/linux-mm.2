Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB95D606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rac7UhCJ
Received: by kanga.kvack.org (Postfix)
	id 780806B05B1; Wed,  9 Dec 2026 01:04:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7302F6B05B8; Wed,  9 Dec 2026 01:04:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61FA96B05B9; Wed,  9 Dec 2026 01:04:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE0236B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:04:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CAFA4A7BC1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:04:37 +0000 (UTC)
X-FDA: 85523405394.25.26AA710
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2E0B6A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:04:35 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rac7UhCJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796796276;
	b=y4zklgG3qspi6UlEdECKiIjKbmMGaNRTX+UdAnGZwFDLEKZd5IZiKdf1EkxC1nAFEKRW0X
	y0tYFXoTOSZddKyXSR1jDHAFeFuyCTQyBLAf7yHSIXxWauYdIf2guRbd2+bhv9JNdOpuTz
	mf0mznrJ4pRuSohTy2jVlSdZ5KHzcCA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796796276;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c6HPrAGZGvwu8ykMY1G3q0JI63irvIZz5rAKYdh5Bqg=;
	b=c+GGGQnW5J0jpIYawLwacN9pGWBfEzjR98hmHVikcLmZ4MCTRdYYo8Dgqq3zeiKYJ8dUGv
	suAarUnAX22UthYrZ4FjLeYrjSOo6YFYvkxgQi3HCIpAxxFc99OpNDK8rfCktXjJP3CHb7
	n0WW8YgGzE1Huroe2jnW2dObWLdmLk0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rac7UhCJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 68300600BC;
	Wed,  9 Dec 2026 06:04:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7F81F0092B;
	Wed,  9 Dec 2026 06:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796275;
	bh=c6HPrAGZGvwu8ykMY1G3q0JI63irvIZz5rAKYdh5Bqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rac7UhCJziT++eSMKwxQrVsCqawEruXSs08Ijy1zJPmyFeJS9/BGmNfzVgiIpTT7j
	 EChsDbXbIZdMiaTchRF05B+UHgG7gHStCN1DqEbQ12gzeUXTJCbx/aXyilQTGqn03c
	 XScp/maLjvb4a7cNciV0u7KPBqARj9nuwDM/S/YNKMCIK8dJ8eCXGFeXzMloWQ/LKE
	 W8vo7DHTiYtYtb02XC2ikISHm+CW+ydbeFcfSaHLoaJTr6TIwxcGfscoxB4kw2UYHi
	 nDZtKx/3hdE+fXEPyhnPcBAJMcrm3r1TjbkCzhWLFTeoEkxatnLTy1PJfNFsfq55LN
	 kIeJArXXrGssw==
Message-ID: <sashiko-outbox-258087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] selftests/exec: add an address randomization
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Witte" <brianwitte@mailfence.com>, "Kees Cook" <kees@kernel.org>
Cc: "Rik van Riel" <riel@surriel.com>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Lorenzo Stoakes" <ljs@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Helge Deller" <deller@gmx.de>, "Justin Stitt" <justinstitt@google.com>, "Daniel
 Micay" <danielmicay@gmail.com>, "Shuah Khan" <shuah@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261208060257.644536-2-brianwitte@mailfence.com>
References: <20261208060257.644536-1-brianwitte@mailfence.com>
 <20261208060257.644536-2-brianwitte@mailfence.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:04:34 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DIET_1,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: j4peppdzhkpprgms1e3edqywd64qbpnt
X-Rspamd-Queue-Id: 2E0B6A000B
X-HE-Tag: 1796796275-429971
X-HE-Meta: U2FsdGVkX1+PZc/ZonCv9d9xJYLuWRjBypmREEoS/Q8dEkA/JEaANvz7KpRoe/tDqjvN1/Z1eyuaHs7PTJkitFmRiN5RU5VChTG3FKcLm2c+8vY84VLwsQrWLliLsrjhSm9InpCJmWjMrzu5UWvCqLzB89wTtOWJuh0RyODZ6doPFBJJKZiP8QcYENB19wi+oI2jKQkTWpSbC/G0YhSazU22nxukpbEkUu2+N5PHI1/oEsWCiJSI9OEStF3cRCT/xc1Pz4J4mx4R8E364CMQ/FmOw7+O+u/m9RmTnxrkxHcFDpMejDmjPe0ESoJySw4as5OcWOnL0TDXaNm/23YJjScMNBMtq2cEsEQ9Tjv3XZMDqKgHXsDy8py+nyR6a5++qsjfKLd95VjG8sBi6Q79d1pa96lix0b6fbxgXSmVidIum7MyZQen1HETng0pupGAB01C4IfWw2+hMeZEZPsQ96ZfT+rq9eh901nsNq9XFKbgXlpLtxqsZm3TBrNhlARESTVnomr7oB6BGKxWxh4EucrSS/kNLIXXov4FmigOQfcbM9QAXZEtdxGmTMvSH02DPY7PdPg/303FQhjN/DVOSO3rs8OmwqyqmWZp5v7bMXl4NrHb+9NT7lCMkRhNtktGAaQWKMSen/uzlKtVLGTEXCXglQyz3EfxZK9SvumqVc25KqJM/QVDmCAuTvRvJKY08+R7EGJbxZVsicviqHrGriJKTB3mScZsySJm0v/+mIo+21eLoA/nDejqCnW7UhMu27yqetLvtPHTqu89Y51kgzJn5ecP/9WoYC047SVoqLxLxonHbH70CM/vlNTYDBSUrUIJwGAuxC9vDca4hLwG2UULsrjCXcKlIKRiFSx4lK/rlcAA2Khswb5pPEUavBRWgd6Xb1ERADmBL1sjydMMRfCfkyBK058uCpQgAm12Rht/J7+Zcp2VzZJwMF+LTYQ6WBnDIjGvvSzrPu02GM9
 tgxN+Wg6
 evfqQ5YrwCBniGggo/i2aJJHzVguyofnwoHYmLZ2AgTirziv/h/xAZd2Axg8ujTjQsTH6mG1To67XwThQg7h3Qni6Hh7cci7ry5u2OmKceeEAAzn+MV9TQONd4WB8yqu8+XuiWLi2Z7Zgod1UVB2PQ73StVtbKYYHCOVy2K1waaea1mKXtDeYBc5njfHfgLtdKo2823PqaliX7Q79ahK6rbmmEWugwcLrQ6n8llrmIZPxetqsvXWm9+3q3vyEb81/K7gHXJug7gq9dYjPXdkikakf/U4ZUgLCraZKVxg1qMh0yeHo6vnel9wyE70jGl/NncxhIuxC0YP0qlRQ6reCQ6NJpEY7xXd1Iy0DafqxsxjlF8laOxThbJkWst12U+FOgkga1/RGraSiWO5k0Y/AtmA0IAShAYEocRNxfESWKjurRhzzDsMXXAlEGWKHVbB4qmnnR7SnBmjpWFP9jMyyyZhDPP3BfrWyZkTE0ObH4wXgIsIaHVd9b4XPlay+jAwWlpnqgFtks0m5Pe5tlV3e+nAHueqkWrS+DdKsRW5t56pMunZdSaDJKm2wOwUFRJHcgsQDttME9DKv9v9KjNvw+m7lU3LFJIx8SI1DQ3OXBVI3ltq0ZjUPTKgVq3CufJSmwu8tVN2OFv+HzYtzqkv/q0E8JGw1Aa3mJQCmJ7dG7UgYNTNOJfoHluv4t1pcYczOmPDa8trWS94A25064lPRa56w1SirgfbUfGSpNdsmyHRi+D4eOjyXqHhGENdq+XFkUdoVU9zvjzcFeLS1Bwy3OnhT+n/wtOL4+hSBh++ynwc6zugaQQahsl1Meg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/exec: RANDOM_MIN ignores ELF p_align masking in
  aslr
- [Medium] selftests/exec: negative ASLR tests silently pass on nosuid
  or disabled ASLR
- [Medium] selftests/exec: compile-time ELF_RANDOMIZE check
  misclassifies ARCH=3Dum
- [Low] selftests/exec: setid_ignores_addr_no_randomize() misses
  no_new_privs skip
- [Low] selftests/exec: unchecked waitpid() reads uninitialized status
  in sample()
- [Low] selftests/exec: misleading skip reason when arch lacks
  ARCH_HAS_ELF_RANDOMIZE
- [Low] selftests/exec: redundant fork+execve fan-out in aslr.c risks
  45s timeout
--

commit 10f71a3145517eba8fda583ea3d4c3747e592ad9
Author: Brian Witte <brianwitte@mailfence.com>

selftests/exec: add an address randomization test

This commit adds an exec selftest and PIE helper that repeatedly exec the
helper to verify ASLR placement of the executable, ld.so, heap, and argv
page by default, under ADDR_NO_RANDOMIZE, and with set-user-ID copies.

> diff --git a/tools/testing/selftests/exec/aslr.c b/tools/testing/selftest=
s/exec/aslr.c
> new file mode 100644
> index 0000000000000..8fa5929dc6123
> --- /dev/null
> +++ b/tools/testing/selftests/exec/aslr.c

[ ... ]

> +#define SAMPLES		64
> +#define RANDOM_MIN	16

[Severity: Medium]
Does RANDOM_MIN account for PT_LOAD alignment masking on 32-bit ARM and
MIPS?

In load_elf_binary(), load_bias has arch_mmap_rnd() added and is then
masked with ~(alignment - 1).  On default 32-bit ARM and MIPS kernels,
arch_mmap_rnd() provides 8 bits with 4KB pages, while GNU ld links
aslr-report with a 64KB default max page size.  That masks off 4 bits
and leaves only 16 possible AT_ENTRY placements.

Requiring all 16 distinct placements in 64 samples fails about 23% of
the time per test case.  Lowering RANDOM_MIN or linking aslr-report
with a 4KB max page size would avoid these spurious failures.

[ ... ]

> +#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
> +	defined(__arm__) || defined(__s390__) || defined(__hppa__) || \
> +	defined(__powerpc__) || defined(__riscv) || defined(__mips__) || \
> +	defined(__loongarch__) || defined(__csky__)
> +#define ELF_RANDOMIZE	true
> +#else
> +#define ELF_RANDOMIZE	false
> +#endif

[Severity: Medium]
Can this compile-time check distinguish native x86 from User Mode Linux
(ARCH=3Dum)?

UML runs standard x86_64 or i386 userspace binaries so ELF_RANDOMIZE
evaluates to true, yet ARCH=3Dum does not implement ARCH_HAS_ELF_RANDOMIZE
or randomized mmap layouts: arch_mmap_rnd() returns 0, mmap_base stays
at TASK_UNMAPPED_BASE, and arch_randomize_brk() is a no-op.  As a
result, the executable, ldso, and heap randomization tests fail under
ARCH=3Dum instead of skipping.  Checking for UML at runtime (for example
via /proc/cpuinfo) would allow those cases to skip.

[ ... ]

> +static int sample(const char *path, int how, struct sample *s)
> +{
> +	int pfd[2], status;

[ ... ]

> +	waitpid(pid, &status, 0);
> +	if (n <=3D 0 || !WIFEXITED(status) || WEXITSTATUS(status))
> +		return -1;

[Severity: Low]
Can waitpid() fail here and leave status uninitialized?

If waitpid() returns -1 (for example on EINTR), WIFEXITED(status) and
WEXITSTATUS(status) read an uninitialized stack variable, sample() can
falsely succeed if read() already returned data, and the child is left
unreaped.  Checking waitpid(pid, &status, 0) =3D=3D pid as have_userns()
does (or retrying on EINTR) avoids this.

[ ... ]

> +	for (i =3D 0; i < SAMPLES; i++) {
> +		ASSERT_EQ(sample(path, how, &s), 0)
> +			TH_LOG("exec of %s failed", path);
> +		seen[i] =3D placement(&s, variant->region);
> +		for (j =3D 0; j < i && seen[j] !=3D seen[i]; j++)
> +			;
> +		distinct +=3D j =3D=3D i;
> +	}

[Severity: Low]
Could this fork+execve fan-out hit runner.sh's 45-second timeout on
slower targets?

aslr-report already prints all four placements and sample() parses them,
but running SAMPLES execs per variant discards the other fields, causing
1,536 dynamic PIE execs across the suite (1,920 after commit
"selftests/exec: test the argument block's in-page offset"), alongside
unconditional copy_file() and chmod() calls in FIXTURE_SETUP even for
tests that never use self->setid.

Because tools/testing/selftests/exec/ has no settings file to override
kselftest_default_timeout=3D45, slower targets such as QEMU TCG or
KASAN/lockdep kernels can time out before FIXTURE_TEARDOWN runs,
leaving aslr-tmp.XXXXXX and its set-user-ID helper behind.  Collecting
each of the 6 sample batches once and checking all regions from the
shared samples would cut the exec count by 4x-5x.

[ ... ]

> +TEST_F(aslr, random_by_default)
> +{
> +	if (!is_randomized(variant, self->randomize_va_space))
> +		SKIP(return, "not randomized with randomize_va_space=3D%d",
> +		     self->randomize_va_space);
> +	check(_metadata, variant, self->report, 0, true);
> +}

[Severity: Low]
Will this skip message blame randomize_va_space when the architecture
lacks ARCH_HAS_ELF_RANDOMIZE?

is_randomized() also returns false when !ELF_RANDOMIZE &&
variant->elf_randomize, so on architectures without
ARCH_HAS_ELF_RANDOMIZE running with default randomize_va_space=3D2, both
random_by_default and setid_ignores_addr_no_randomize report "not
randomized with randomize_va_space=3D2" instead of naming the missing
architecture support.

[ ... ]

> +TEST_F(aslr, setid_ignores_addr_no_randomize)
> +{
> +	if (!is_randomized(variant, self->randomize_va_space))
> +		SKIP(return, "not randomized with randomize_va_space=3D%d",
> +		     self->randomize_va_space);
> +	if (!self->have_setid)
> +		SKIP(return, "cannot create a set-user-ID copy");
> +	if (self->dir_nosuid)
> +		SKIP(return, "set-user-ID copy is on a nosuid mount");
> +	check(_metadata, variant, self->setid, NO_RAND, true);
> +}

[Severity: Low]
Should setid_ignores_addr_no_randomize also skip when no_new_privs is
already set in the test environment?

Because no_new_privs is irreversible, running the selftest inside a
container or systemd service with NoNewPrivileges=3Dyes causes
bprm_fill_uid() to return early before clearing ADDR_NO_RANDOMIZE,
making all variants of this test fail instead of skipping.  Checking
prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0) =3D=3D 1 would catch this
prerequisite.

[ ... ]

> +TEST_F(aslr, setid_under_no_new_privs_stays_fixed)
> +{
> +	if (!self->have_setid)
> +		SKIP(return, "cannot create a set-user-ID copy");
> +	check(_metadata, variant, self->setid, NO_RAND | NNP, false);
> +}
> +
> +/* The copy's owner has no mapping there, so the set-id bit is ignored. =
*/
> +TEST_F(aslr, setid_in_user_namespace_stays_fixed)
> +{
> +	if (!self->have_setid)
> +		SKIP(return, "cannot create a set-user-ID copy");
> +	if (!have_userns())
> +		SKIP(return, "cannot create a user namespace");
> +	check(_metadata, variant, self->setid, NO_RAND | USERNS, false);
> +}

[Severity: Medium]
Can these two tests silently pass on a nosuid mount without exercising
no_new_privs or user-namespace mapping checks?

In bprm_fill_uid(), !mnt_may_suid() returns early before
task_no_new_privs() or vfsuid_has_mapping() is checked.  When
self->dir_nosuid is true, setid_ignores_addr_no_randomize skips, but
both tests above still execute self->setid on the nosuid mount and
report pass even if those kernel checks regressed.

Similarly, when is_randomized(variant, self->randomize_va_space) is
false (such as randomize_va_space=3D1 for the heap variant), the region
is already fixed by default, so all four fixed-placement tests pass
without verifying that ADDR_NO_RANDOMIZE or the set-id restrictions had
any effect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208060257.6445=
36-1-brianwitte@mailfence.com?part=3D1

