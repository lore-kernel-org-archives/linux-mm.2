Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B6F9606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUnXC5/y
Received: by kanga.kvack.org (Postfix)
	id 3DF606B05B9; Sun, 13 Dec 2026 18:11:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B69C6B05BA; Sun, 13 Dec 2026 18:11:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F2DB6B05BB; Sun, 13 Dec 2026 18:11:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0AA5E6B05B9
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:11:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 76C1CC01A8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:11:35 +0000 (UTC)
X-FDA: 85540508550.18.95A58F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id A652E12000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:11:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YUnXC5/y";
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797203493;
	b=70w6bb2tVb0aTWGzxL3WQws/AcIYYFh6Yr5+96SVmTB9CUuYq0MJIIGMMdDZ5gszTma3Tn
	8+p0PO4Juab+PjqToYCdxRcUjOYWx8vDjlQR+oN3RB0/96dzQE7XnqOChMXJu7VbRE4I3Q
	UbqrKZ31RBUVjkbCt+1wiv1VSFZI/hY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797203493;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0senv43UGxk9fyOPA4lGENBs3X9YKGG3c40nxrRkwVY=;
	b=1KBd/fAzXRZa2Kd9KoRxVcV01PgElX/cK1R7QHe0GmR3t2lu9mqtS8J3+0yNOFIXNw8ehW
	oXsu/xIwlct5r4JMPXBmYFb/Kjk2iZiCX8cfjq1yb+jiTqcUZMFVmTh9qCcHElpkfqYvFJ
	1hBxed6f0Ali1wL1tN4EArp9KjnDh1Y=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YUnXC5/y";
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E861B416DD;
	Sun, 13 Dec 2026 23:11:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3CFF1F00936;
	Sun, 13 Dec 2026 23:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203492;
	bh=0senv43UGxk9fyOPA4lGENBs3X9YKGG3c40nxrRkwVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUnXC5/yqq/cb73auQ2o5Ai90JegEutBvGI6ozEcpSJbU4GqhjhV6+YnOLZ6nflJ6
	 LsfC4TCVq1O5ppE4kjUz2LP42uj65v7rpHON7Kl07dCSHztJpnjw1DnhNuIh8sLQCz
	 M/Y0ChcOId6q4Rq24lD59pRw7FA+0XxLQ6LnqrNcz5zCZvVdSTd2ilyVFHZSEXKjjh
	 IVfUvezk4SHzxNaAvESLz/ArAb6tWv6RnILejpoHxW0BWMzPc8d4C31SR/5CM3hPe9
	 /+WcomjjXZ63sxrt9oELq1Xld1rkozjidUnJcAYTexohg7wkEqbF8HAUgQQcXnjBN3
	 XsBWR3tIruPHw==
Message-ID: <sashiko-outbox-267413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] selftests/bpf: test arenas with shared KASAN shadow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enzo Venturi" <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander
 Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Vincenzo Frascino" <vincenzo.frascino@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261213-kasan-sparse-shadow-v1-4-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-4-9d0de5194925@enzoventuri.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:11:31 +0000
X-Stat-Signature: 7ca86h8wf8jxsmk44q9zkunjpf75qzp3
X-Rspam-User:
X-Rspamd-Queue-Id: A652E12000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797203493-578829
X-HE-Meta: U2FsdGVkX1/h/xMsvQBNry/HPvXEu8qMyRyy/r1Nw98Hwa6O+xLDhr6t7rUzGmB+t81vbhP3Fd6FISNQA8uT/NhJwJ1/2aOAXG+AbQ8YUmhK+ZA49fvSgrxxlHy0dc5uSXB+DKONJxko1uJJNFjy7kCLwCJANzdxb8oMIXTXdiEQRi1/UcMyhhuWlH/l5nOPBHRrAV3rxJL/b3mKTjToKP6m4nah0lwpVTohZhXjkFiI/lqqpwB2ZyPjXflaHrcMX9EbZ0g0K0wD0XRj/dHiOW7Fb/w679WtRwpIU9TPbvE75lyeyePaqlidntTqY/WyaadlLAcWKGGM9Psm4e4okwwmvWQLg/GVJ0Bnsb2CD9i0fCdrDLnoV5Yvir0hlyhWX4TSurw4CRquw/jTZzUml6fpW/+KZhzqqLzJ3oSCy7F5ah5OGbBZfUTIv07xfTW7sTH5zSznnkcA/SMvDYMtkIiyZrO/I0kmPRoK7vqDZTnwy2hXCM6ysoJDzl3CH0vAe/pAw4cQF/HNzL1mduzJ2nbKMQN9dXzoF7FNVgofJgqfVunCLFtk3I5kna3uwwUv37d/AptNxrxlwROyy3p7YuFj9TP8xD19M/20J0DfMFqjfDYRgy8pgwHdydofNRDYuSv5SuR/LjwssR191zUqQ/uU5gY3YrTHDIP1cOOXRNhZUzsKrX9ojiyXZ/b9Kd3iR48lTE2uLZdt6ZK1bR7oG3c9e/PledPRAX2gyK6v47zGA6RzIoEe7nMzE96T4o1keQ6fvaabwappQl/KBbE5Rn9tYbkcGc/9AZGvemBZ6iF3Vws5FVV56Lg1umKqV5blABpOcsDPDvr3pmO9J2G6J8dj8Rody4qvc02NSPlzDdbBB7gmL0+iS7VmkGV41qCSRkvzXsE2QFLXvh94ws8BelXHO/USUL10vZWKl+SHvk2cSrEE71elQ0Lc2dQdPdnLHcHNs2JQG09RDyOY0eA
 eCvfprPR
 ICDGSa6kECntdrjJQdS/zr/7tgSwkblqn9tUqZ3ti5rNu6aGYJxZUWXlpx/xufGxe03iYbldKyG0tI13UbjCG8i/h5mdytQfHKOtV9tPJR2oSHxK+ndlctpBRp4yXNXPt3VZMYpuXrMVHWSO/1zzIeYgXzEqTI+T4QuXOF7EMXzVo1Ogrr4EGX6BXVcvni8pe4o3J6EsWu9ioJSzFLt1s+LKAaafwPjW2ui3pEBlNcigJmIJl1Ihcloc47mlFlkO0mvzTZLgtoKKVtpKGAsO0ANUKD3Fn4AHhfsadAxMrD2MUaT1OSv5xm10rpBkRR4eonHGsOeFzDjP/6h+EzdbWvo4JAj5FoXVUrcEBTTLjIUzrnaecuIuWvg5odExm9whtMBbUPPj6O18JP5MatX64bX9jsBfhhabxBgNCkSKlyCD7DEFrIGi+VV4o8zYbXiv6HD97rsZREQYVl8o3MCFgS3mjiOeUd0rDD+1SqH63zygJOT0qwyeNushbBad2Zheiq88PIxVMOJ/ySDzcKrh92GsjFpwksuNky0Ed25GJ8nWtrVUtQU1OpPOtfTLwidBdeswEDpsu+i4eH/nGjRVlJYmg3Jl2oyWJ/woNI0ndo0HkstWXmwSucsLP8ukqUevKkNwghsYcxJarG7Oq5VSxpCxI//xs9vvx0t9NBlNEdScWAu+HiQiXh5sXkbrRpUb1IjO3x11KMEvEd8QF4xxQ0JtXJV2RdHYH7RnE2POk7M3QzeWg/jk4gxns6UAuESfgvbKqHuBR1EPGK11pnQeoDDvvNdYLOwV6orhCb95wEoKIr+MZI3DydAFR0Y9rtTtmT7oB4bFW46SDLhs0GzQ0JZ5aDW4fSA1kCGwvdJ1Fmi8BKilSJVGkcUZWjA1BchrDbOSH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: test_basic_lifecycle() does not cover KASAN
  boundary shadow
- [Low] selftests/bpf: ad hoc arch #if skip in
  test_kfunc_shared_shadow()
- [Low] selftests/bpf: silent test__skip() calls in arena_shadow.c
  without reasons
--

commit 9bf76eb2e01473ff4457c9d6ce5b20bf330ce1bb
Author: Enzo Venturi <rx@enzoventuri.com>

selftests/bpf: test arenas with shared KASAN shadow

This commit adds a serial BPF selftest exercising concurrent BPF arenas
and kfunc accesses on arena pages under shared KASAN shadow backing.

> diff --git a/tools/testing/selftests/bpf/prog_tests/arena_shadow.c b/tool=
s/testing/selftests/bpf/prog_tests/arena_shadow.c
> new file mode 100644
> index 0000000000000..0f526ebf4b06f
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/arena_shadow.c

[ ... ]

> +/*
> + * Verify two concurrent BPF arenas with user mmap and page accesses spa=
nning
> + * both boundary pages and multiple shared-shadow interior buckets.
> + */
> +static void test_basic_lifecycle(void)

[ ... ]

> +		maps[i] =3D mmap(NULL, map_sz, PROT_READ | PROT_WRITE,
> +			       MAP_SHARED, fds[i], 0);
> +		if (!ASSERT_NEQ(maps[i], MAP_FAILED, "arena_mmap"))
> +			goto cleanup;
> +
> +		for (j =3D 0; j < ARRAY_SIZE(offsets); j++) {
> +			__u64 *p =3D (__u64 *)((char *)maps[i] +
> +					     offsets[j] * PAGE_SIZE);
> +			__u64 val =3D 0x1000ULL + ((__u64)i << 16) + offsets[j];
> +
> +			WRITE_ONCE(*p, val);
> +			ASSERT_EQ(READ_ONCE(*p), val, "arena_rw");
> +		}
> +	}

[Severity: Medium]
Does test_basic_lifecycle() actually exercise KASAN boundary shadow pages
or shared-shadow interior buckets as the comment and commit message claim?

The loop only reads and writes userspace pointers in maps[i].  KASAN does
not instrument userspace addresses, and arena_vm_fault() only installs
PTEs without dereferencing kaddr, so these accesses never trigger KASAN
shadow checks on arena->kern_vm.

In addition, bpf_arena_get_kern_vm_start() offsets the usable 4 GiB range
by GUARD_SZ / 2 (32 KiB on 4 KiB-page kernels), placing all mappable pages
inside the shared-shadow interior.  With map_extra unset and mmap(NULL,
...), the 128 pages also land at an arbitrary offset, not at boundaries.

Separately, maps[0] is never re-read after writing maps[1], so cross-arena
isolation is not checked.  Either extend the subtest or update the comment
and commit message to match what is tested.

[ ... ]

> +static void test_kfunc_shared_shadow(void)
> +{
> +	struct bpf_test_run_opts opts =3D { .sz =3D sizeof(opts) };
> +	struct arena_shadow *skel;
> +	int err;
> +
> +#if !defined(__x86_64__) && !defined(__aarch64__)
> +	test__skip();
> +	return;
> +#endif

[ ... ]

> +	err =3D arena_shadow__load(skel);
> +	if (err =3D=3D -EOPNOTSUPP) {
> +		test__skip();
> +		goto out;
> +	}

[Severity: Low]
Can test_kfunc_shared_shadow() drop the hardcoded architecture #if guard
and probe JIT support at runtime or use DENYLIST.<arch> instead?

check_kfunc_args() in kernel/bpf/verifier.c already returns -ENOTSUPP when
!bpf_jit_supports_arena_args(), whereas this load check only handles
-EOPNOTSUPP.  With the compile-time allowlist, the subtest stays skipped
on other architectures even after their JITs add support.

[ ... ]

> +	if (skel->bss->skip)
> +		test__skip();

[Severity: Low]
Should each test__skip() call in arena_shadow.c print a reason first?

test__skip() only marks the subtest skipped without logging anything, so
silent skips in test_basic_lifecycle() and across the four skip paths in
test_kfunc_shared_shadow() hide which prerequisite was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D4

