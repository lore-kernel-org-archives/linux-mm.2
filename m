Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24EA7606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTbi/b48
Received: by kanga.kvack.org (Postfix)
	id F2BA66B05BC; Sun, 13 Dec 2026 18:13:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F03FA6B05BD; Sun, 13 Dec 2026 18:13:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E47A06B05BE; Sun, 13 Dec 2026 18:13:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C00346B05BC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:13:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5A067A87FB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:13:00 +0000 (UTC)
X-FDA: 85540512120.15.E4745DB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id A1F5B40010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:12:58 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FTbi/b48";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797203578;
	b=rXzhsQm5faeFJULBNAn3Jdiu7raJj+u8MoN27emSCb8bJgNZdV/EZ45Vx8XL5fRfRJjbzy
	jkkCfa7gLHFt3qiC84ba1+9X0iTFYC+GZeQTnqK7rawro6zKKyM62lTr8lrcSM6xPjLee+
	9l2UIFoiijIFRJhi+dJiSEXzWQNNhqs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797203578;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZyMjvZHDzgurm+zpvHKfaUVWhghWRebEyRtF02oEYsw=;
	b=o5jcKNKYx82Z/iIMHhmq5IxxnYo6xVO89UiZToyYChq6qpThxO1aF7W6nRSYSHxW9lmNbv
	U4A3tctA6QzfaIlM+5uwxNUjz5E10qFy9tn9I+D+EKoJBt9d0A7Du2WHp7cbpHRzdaC++J
	lmA8Y6YeIxmU0dJg8bQX/wXJoUCoh1w=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FTbi/b48";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D568160051;
	Sun, 13 Dec 2026 23:12:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A14C1F00936;
	Sun, 13 Dec 2026 23:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203577;
	bh=ZyMjvZHDzgurm+zpvHKfaUVWhghWRebEyRtF02oEYsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FTbi/b48PGE3IIV1Ooq8N7t/V/CNWXLuVXVjOHhk4kvTXj6dcI4YrMVVz28A7quln
	 5xnmPQAWgk87OPua2XRDbaAG6N9YFc7fpsj4oj571Y2tA/qx0ojCsCNPLvcS/8LsVY
	 EDH+VsAmu3Nb1c+5TCMosIDFP530wtADkHkXG6+LqwW2SKpcvlHsdDNSTDB/+zNv3e
	 JZB4R1/DArRbe6eUMkZNlagF4jvs2W33LUOjyf5mbWTmyZ5gA+WHn9XSZcxJpo9yow
	 qiSs17ykzW8pzDGaaEFeXFWZQpdUmeOUpMEJh0nsoapLztDNr6wmQVg/3hVU11f9ql
	 Zgo4RCs3EXy7g==
Message-ID: <sashiko-outbox-267416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] kasan: test shared vmalloc shadow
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
In-Reply-To: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:12:56 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A1F5B40010
X-Stat-Signature: mo5i8wd7x494z97f4ymcqu5ruyg8niee
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797203578-887301
X-HE-Meta: U2FsdGVkX1/RtYttLh1RWw9DimGAcHaOYG8qM2B6R9blctq0IMdw9G28RAParOKIiDNiPOJ8atu471AKtsXfjLOe0CQbqPTTyy5ahVMYNUblBbS0MJ09MNr0rryyqPHtUOPOOiWUhEIw+H5SX6k96SoV0QE+DVtgqIuSMim5JtO4V1768V64ESEcC3rtTaXKElYg+EFTNmKcwT/eO43SFbL0e4cpq0TEjW37e6+txUNkrPtSGtUArhhhVibE7YeCR5Ee4r3yzNfdNLZabBBCr9j70PVB6ajRuSLvE4HSk7HEm6JJ9er6luxcW8aS3FodIEUQSpPPxX2WC8laj6Zhrh/MIs9Slg4GpiFm2EK+36hbgZrkTNuLeXCghOeDZwGj0mDeeIjvZS2AGNm2kdp+p0cfNX+Ap6G55OY5G7SLjmUhwWp3LOQJ9atTpHETKYMYPvsoylki1Yqrm2QPLFF1mfHh9iQ8/k9YpXopK9zfEcR4fHQVNhtnF76RRC2V40vF3csuB4yXJdxqAPAR8k6xq0lOOqZRDxJvhKl0P3Yw64L0UST6w5HfRdPrYC6/2A5kuaptwLp7pgM0JeDJEeL8ZVISvmYSzVB0Y74dgVAmkEvKKgUEwdH1E+4e6jHi9oUaiQchomLV2kpnmC1SedNoQGEhABPdOeMdcIWrUr00UTw7lt0L/CLNAaPkm4SuUUsiVPAvxFJLkq9sQ1VTmdaWUGuwNwgaHOEKdf9iFMpGZGjcvCTHX9i+YEhusTXnQ4+AbS5+KHxyxhuhjfmfFSYg5b7MlFfqJyib6iBA+YIiv90AUOo2q0sjT6zda8x2LuJNWiLjFGOg1XHggjN3C0VfUKrg44zzePnBXZz8/15M7ZuduLnKOiODeKc1cUkcxflOwy45nFri/wwxuJmn3gc05Gf2niVoBRYQkxxep1izYAf3iv98agkwmG4Fh5d7KCpHa9CJmPvE7N2n/R6hbNO
 aUSwVNfD
 8An6pm9wToX/NmLixGzxUj1Jp5Cv1hrTBd7gLO6RB0Y338aYIKaS80NocL6OnYDCVrfG2OW2kMDPJ7NHu3pC50lPKQOxdVHV49b+ttraT+j27ouEuz4CxWkEjRJStm//ZeSaZZhLLaJG+/zqXaa/Wwdx2iFZMy0CnyWbCZAGjWizcIEChY6PQv/POK53+HkprSCpcIO1IVXqAPPXCbyN9s8JFrLYcxOMpwCY7YJsui7/IMqO5wg37q2Yds2zIPV4L2tU3xVK46U35kwGhuQAq8l7SBfpAZRyCdOXRtq4jCX5Gch5+FQEXSqSrZLYpb7trh98z7gbBgz2RijHKB4ecFxsqT8vIm/k4yyWiDIZ/R3c0fIqxKLETxgP5NandKqMgsZgTX7vJtPBhm3sS3ilNyAVbRZim2DRIAkOBL3mNe2adsWu7s42rXcIhvv8DJpVOKbGxHTUnKxiy6oTV+/2Bv9Nbq+T7pJy6w5ZxaLH7yKHDl9ja0GhpjRrqwdBvASJMuPABBuIYQ1CdO4E/2GPguBrAwvLapa3tWsqUJxiuhw8MTZFbNh24L/Bn5jgNH0mGyPMDDlZzWcNegjIB56uUUIAmJM3rpdikpA1l7/8dopWz6cA7bRtMm4KRRXfI5a4JVujI867ffmNgoV0OsPFSACDEVwL84OU+IOMAAxnsutY4X4by+bWWN7mn9jGPZdYWGAdiWq+0eMQPCgqyMhkYmVu7xcLnltrbu0/i4xhIEgf6Vva80/O4Kva+Sa/aDyNi1rUGW4x7IMBwVfdB+OGxQ/nlLp19XM3Wav/DUJ/HUcpAhSFMURiWOU9div2QHWas+rkfkav8GrYuB8IjR44G7ksFSgpOD4UbAg9oYMIjoG/fCJb6TAcg8W4FzuHSujwZgOb9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kasan: direct shadow reads in instrumented kasan_test_c.c
- [Low] kasan: KUNIT_ASSERT exits leak resources in shared shadow tests
- [Low] kasan: unsynchronized remote CPU work in shared shadow test
--

commit ee11e95f5a9a067cc371f60ff06d9a71177dc552
Author: Enzo Venturi <rx@enzoventuri.com>

kasan: test shared vmalloc shadow

This commit adds KUnit tests under Generic KASAN with CONFIG_KASAN_VMALLOC
for shared shadow backing of eligible VM_SPARSE reservations, covering
layout fallbacks, cross-reservation isolation and poisoning, neighbor
survival, and reference release.

> diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
> index 3c9ffee8001b8..71cf59cb4192b 100644
> --- a/mm/kasan/kasan_test_c.c
> +++ b/mm/kasan/kasan_test_c.c

[ ... ]

> @@ -2054,6 +2058,419 @@ static void vmalloc_oob(struct kunit *test)

[ ... ]

> +static void expect_shadow_ro(struct kunit *test, unsigned long addr,
> +			     bool expect_ro, unsigned long *pfn)
> +{
> +	bool is_ro =3D !expect_ro;
> +
> +	KUNIT_ASSERT_TRUE(test, shadow_pte_info(addr, &is_ro, pfn));
> +	KUNIT_ASSERT_EQ(test, is_ro, expect_ro);
> +}

[Severity: Low]
Can an assertion failure here leak live test resources?

KUNIT_ASSERT_TRUE() and KUNIT_ASSERT_EQ() abort the test immediately,
skipping cleanup in the callers.  The same applies to the direct
KUNIT_ASSERT_* calls in the four new tests: if one fails while holding
vm_struct reservations, allocated pages, vmalloc buffers, or get_page()
pins (such as page_a in vmalloc_kasan_shared_shadow_poisoning()), those
resources remain leaked.

Registering cleanup with kunit_add_action_or_reset() would avoid leaking
them on failure.

[ ... ]

> +	KUNIT_EXPECT_GE(test, page_ref_count(pfn_to_page(pfn0)),
> +			(int)(nr_interior + 1));
> +	KUNIT_EXPECT_EQ(test, READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)u_st=
art)), 0);
> +	free_vm_area(area);

[Severity: Medium]
Can this direct shadow read fault or trigger a spurious KASAN report?

kasan_test_c.c is compiled with KASAN instrumentation and READ_ONCE()
does not suppress it, so dereferencing kasan_mem_to_shadow() emits a
shadow-of-shadow check.  The same direct reads appear in
shared_remote_check_work() and vmalloc_kasan_shared_shadow_poisoning().

On architectures that do not map shadow for the shadow region itself
(ARM32, RISC-V 64, and PowerPC Book3S 64), this causes an unhandled
kernel page fault under inline KASAN or a spurious report under outline
KASAN.

Reading shadow bytes through a helper marked __no_sanitize_address would
avoid instrumenting the shadow access.

[ ... ]

> +	/* Remote CPU must observe A poisoned and B live. */
> +	cur_cpu =3D get_cpu();
> +	remote_cpu =3D cpumask_any_but(cpu_online_mask, cur_cpu);
> +	put_cpu();
> +	if (remote_cpu < nr_cpu_ids) {
> +		struct shared_remote_check rc =3D {
> +			.poison_a1 =3D a_first,
> +			.poison_a2 =3D a_last,
> +			.live_b =3D b_first,
> +		};
> +
> +		INIT_WORK_ONSTACK(&rc.work, shared_remote_check_work);
> +		KUNIT_EXPECT_KASAN_FAIL(test,
> +					run_shared_remote_check(remote_cpu, &rc));

[Severity: Low]
Can the remote CPU check end up running on the poisoning CPU itself?

get_cpu() and put_cpu() do not prevent CPU hotplug, and
run_shared_remote_check() calls schedule_work_on() without
cpus_read_lock():

CPU0 (test)                       CPU1 (hotplug)
cur_cpu =3D get_cpu()
remote_cpu =3D 1
put_cpu()
                                  cpu_down(1)
schedule_work_on(1, &rc.work)     <-- CPU1 offline; runs on any CPU

queue_work_on() requires the caller to keep the target CPU online, or
the work executes on a randomly chosen CPU.  In addition, the test task
can migrate between kasan_poison_vmalloc_shared() and get_cpu(), letting
cpumask_any_but() pick the CPU that performed the poisoning.

Holding cpus_read_lock() across CPU selection, schedule_work_on(), and
flush_work(), and recording the poisoning CPU when calling
kasan_poison_vmalloc_shared() would prevent both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D3

