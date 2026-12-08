Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6392D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQEo73Ra
Received: by kanga.kvack.org (Postfix)
	id 80E686B05B4; Tue,  8 Dec 2026 10:28:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BE696B05B5; Tue,  8 Dec 2026 10:28:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FB6F6B05BC; Tue,  8 Dec 2026 10:28:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EDFAA6B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:28:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EA7A61C47D2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:28:25 +0000 (UTC)
X-FDA: 85521197370.24.2C30217
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id D7B4B180005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:28:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DQEo73Ra;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743704;
	b=vWBqbKNSvRjTs+C7pT3AcasCg5oPVABE0Do6BxDveZ/N/9/JNl8WC5eBuD0bbU1N+x6S7d
	dU4xTY7o3Kg4JWkJzjuXooG2k6DNTx8TifI8gAEsxDQrZ7IRkfZo0Ny148655b8ue8T61D
	OGh35LikjTc5XrEcBV4yDYTGCxFpxx8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743704;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vPszy8OqR84++wihkhVACP4boFX/HxHEGi8zhcch38I=;
	b=dmhbybuHx6kV8PikUMRBbra7br02FAk9H8BvQDXlVUB/CcHviF5bq9hjIR2v/rugPzdi2+
	b+rOEGJ4KiZmqMTt5lgYSYLYhpvCs3MnMVymoEmnG4lBWAMjKL3ZIsjNODh1MH+YBv+CYv
	8KdV5RiM+0rxCBnNGaacdMWByjYkjhY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DQEo73Ra;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10E8C40D59;
	Tue,  8 Dec 2026 15:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362291F0092B;
	Tue,  8 Dec 2026 15:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743702;
	bh=vPszy8OqR84++wihkhVACP4boFX/HxHEGi8zhcch38I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQEo73RaTflpdy2K09CjdeeS6jG5nrVCq8esEf+Zm2r2II+ZIantFC/WgT2MxmMYN
	 fiOd43Z4W5OrCoY5NkzpJrGd8QNBBld6d2GCc9d449wBjrYhVKvwAwhrjCMEjBvSpJ
	 4o0WOOOErRZhCX6FkbRZh9cnTM4nRzuM7JtFf0ty7Aa4JGGXSzKy37lxYsgXslBJao
	 yEoCD/Hg755T3WM4PY6IUpHNPmTyx9Yg/gEYuMZbOm3PK2dl27UD4Fa8h3Nb32ct8h
	 V7qQK04NkFzrDRz3uoLzKPRL4qlmCke15jBuYkEwM2DuY+UesEQwnLlkYkh94pw5ep
	 d9iBqZCaJHTZA==
Message-ID: <sashiko-outbox-256897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 28/30] selftests/runfd: A model-based kselftest
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261208144501.1176622-29-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-29-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:28:19 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D7B4B180005
X-Stat-Signature: hwmaizxmbxxrrcrnu9mpry4h1u8maqqh
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796743703-818585
X-HE-Meta: U2FsdGVkX1+22ol8m/eDwVKzfJh4ZzxZ18K4ooEK/qyySJWBhmvhp7JMDXUnbHOeSI9c20Zkb7YHhiyofG6WmT0/gfTQXs3UNDhJxZsZWfnr1LEJv7PuIdRutxyCfxjcuoWWZCNyUyyJmxJF2A6qy46WwownOSguTXdcxVefpaE5Xa08LuYU2E6z24ITxsfvCCZfYy7C3wca+umVzCA0OGp2/rEy1VfRQ/ykgz3uMA6U4WbnXn3gIjNKFBdSweLCnp5Le2GM+Li8iMmYVzvEdw8lLiTaR1ZWDER0FHRO02NDGPaTKT8OtytMlgMObIjF60bKn5wwEJiPUvmRbkAlpYo4bzvZ4J8dPFW5hmyee1V+hJqUd8elcf2LTWrGSn7/IlD1+MTVSAiwVCAeC8xRy8VSUqe0wqZ8d+ABuEtiXYDFyPizT3sVydCasXoXZcN6KTF9T4zxQ3ewxL7UnxMi+uldIkUeOsb8LPsXsfjjll+q41lSjgzqdsLehlv1ciaBHTjZEl0YX9FnQHTTpiISS5woGavS9ziPEid9zkLrvbQiK/fwmEFF4eWnDk3Cez5lnFViMBlRIfngZxMQeFvZY0cjbJOQOkcmo3PHr7QoOUz9dUWxlTlRBYi8D1ECXTDCqvz4lvwyE9Dn29ExVm4i5jMnaKekuzDKfXVO7ijIgs6GdsGxayp1CzFLwli+YFRlc0K1yz22zjQInlj90z+81lX/oSUNCQJeXBRER1kNwwv/hOg3Zmgg0HVXdN4ujH/Ru7CB49xhS/kXxh9JBV8uMCTrIxSmNMw7ypDZYN2bKsXKGiV8G2czwE7j1wF1KNcRyDO5EpcTLj9xwY84TEybotqG2H3Ayde/abDJ6n/22aTITCIntmFa012jD4vcUhvRfQih1xHRtCaqa8oGVZI4/yE+QelEJPRXsWedCKYWaMNkHooWksKnz5P2WUsPaWTPTZJFL/qyb8Fgxe8hMHS
 juptbMj6
 q/nQfuvUffo93DgLZLDuVfWZspZjpWGu2WafIygVAIfHCwXLtzjzEOxvgvNfJYBsJ8AhFHJywypWy4dcBH2z3BiGudJw7ObcIeYyTozi8hSez4M5yC0a4J9LSw738d/BJinSZa1WOTheUy7JTngzu/fYFn2zabUfgibhJynGiwJ4q2FXp5qjiE7UHillrxzOlND4J4fiuHNEtiDv6r/J2nCLNWri45wt0TwooJ+gLt/RuNLWYb1O1gZtf3yDrQ2YbYvwJN2AbBNcfuZ5cVhCCSEYR2dTs2UZ/Ch7EcAsL3SrXFrM2S7Moy0A3gOa0frTorg6htMgm+o+X05UVnUgcBFzmRbB3Pes8Kz1fsEJ9bjlYmWfMXJ0b0+yHR/MMnHddSRaWLv1ijZMAd+jTZW6/UkqNxp65KYMnxnSrVlMxLRy02Gl/1CskDCdyRTHpoxs4GE1OqDDxuCMpndqegZcyIvVld4+nBNCrz/lDerWri0gHuGHn8rOZRaEV0PD3C0p4Otfy0+qZq9gfSQ9h7f6eInU7CR2QG3/UNLqqpraZOHSfpk5KK4qeKcJDiNdyI2S1VehQLaEcbsJy4rdyAD/L2Zh/FYQsoRZpJPYApJ1QuH/hopkn/ySnLM16WiFtNZXYz1C1af157jh9UKWQFvslRmMygM9dJdtwpNRTUHYFh+BI3fCQWmzYvHBnSxclcUD2lBK9mk6ISxhJR9NKwvrefpAZ57/t3mMwHQfsbJeMaoOxqkDhI0nbFDRPgTeNnpvaGu2gUNDlVnJZ32QAMQByBAy3BlCKQTOizfUTKIKw3aTxqkFXyQM7BqYV6S8a3ggInn4GZ7a+H/Yhgl5cC3Z+WoNVjM5/UzwzMayp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] selftests/runfd: -Wextra warnings in member_main(),
  member_check(), and main()
- [Low] selftests/runfd: missing .gitignore for generated runfd_test
  binary
- [Low] selftests/runfd: bare return KSFT_FAIL and mid-plan break in
  main()
- [Low] selftests/runfd: unstable KTAP test names in main()
- [Low] selftests/runfd: undocumented magic seeds and libc-dependent
  rand_r()
- [Low] selftests/runfd: missing EINTR retry on blocking poll() calls
--

commit f6aa5f5ecc9f1a8f78779df97612f9934166a7e7
Author: Jarkko Sakkinen <jarkko@kernel.org>

selftests/runfd: A model-based kselftest

This commit adds a model-based kselftest under tools/testing/selftests/runfd
that runs seeded container lifecycle state-machine walks and a RUNFD_AUTOKI=
LL
check.

> diff --git a/tools/testing/selftests/runfd/Makefile b/tools/testing/selft=
ests/runfd/Makefile
> new file mode 100644
> index 0000000000000..391811fe5285f
> --- /dev/null
> +++ b/tools/testing/selftests/runfd/Makefile
> @@ -0,0 +1,5 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +CFLAGS +=3D -Wall -Wextra $(KHDR_INCLUDES)
> +TEST_GEN_PROGS :=3D runfd_test

[Severity: Low]
Should this also add a tools/testing/selftests/runfd/.gitignore entry for
runfd_test?  Without one, in-tree selftest builds leave the generated binary
untracked in git status.

> diff --git a/tools/testing/selftests/runfd/runfd_test.c b/tools/testing/s=
elftests/runfd/runfd_test.c
> new file mode 100644
> index 0000000000000..786bfce78408b
> --- /dev/null
> +++ b/tools/testing/selftests/runfd/runfd_test.c

[ ... ]

> +static int member_main(int socket, bool init)
> +{
> +	struct member_view view =3D { .pid =3D getpid(), .uid =3D geteuid(), .g=
id =3D getegid() };
> +	char byte;
> +	ssize_t n;
> +
> +	if (access("/mnt/marker", F_OK) < 0)
> +		view.marker_error =3D errno;
> +	if (send(socket, &view, sizeof(view), MSG_NOSIGNAL) !=3D sizeof(view))

[Severity: Low]
Do these comparisons trigger -Wextra warnings because the Makefile adds
-Wextra to CFLAGS?  Here send() returns signed ssize_t and is compared with
unsigned size_t sizeof(view), triggering -Wsign-compare; member_check() has
the same issue with n !=3D sizeof(view).

In main(), seed > UINT_MAX on an unsigned long also triggers -Wtype-limits =
on
32-bit ILP32 targets where ULONG_MAX =3D=3D UINT_MAX.  These warnings break
builds with USERCFLAGS=3D-Werror.

[ ... ]

> +static int member_check(const struct member *m, bool init, bool mounted)
> +{
> +	struct pollfd pfd =3D { .fd =3D m->socket, .events =3D POLLIN };
> +	struct member_view view;
> +	ssize_t n;
> +	int ret;
> +
> +	ret =3D poll(&pfd, 1, TIMEOUT_MS);
> +	if (ret <=3D 0)
> +		return ret < 0 ? -errno : -ETIMEDOUT;

[Severity: Low]
Can a signal interruption cause member_check() or run_stop() to fail
spuriously with -EINTR?  Unlike member_reap(), the blocking poll() calls in
member_check() and run_stop() do not retry when errno is EINTR, and poll() =
is
not automatically restarted after a stop/continue or tracer signal.

[ ... ]

> +		/* Exercise every self-loop in random order before advancing. */
> +		while (nr_loops) {
> +			i =3D nr_loops > 1 ? rand_r(&loop_seed) % nr_loops : 0;
> +			ret =3D model_step(m, r, loops[i]);
> +			if (ret)
> +				return ret;
> +			loops[i] =3D loops[--nr_loops];
> +		}
> +		if (!nr_next)
> +			break;
> +		ret =3D model_step(m, r, next[rand_r(&m->seed) % nr_next]);

[Severity: Low]
Does relying on rand_r() make seed reproduction non-portable across C
libraries?  Because POSIX does not standardize the rand_r() algorithm, glibc
and musl produce different transition sequences for the same seed, including
the undocumented hardcoded seeds { 0, 4 } in main().

Since lifecycle[] has only 4 distinct phase paths, enumerating them directly
or using a small self-contained PRNG would guarantee full coverage and
consistent seed reproduction.

[ ... ]

> +	ksft_print_header();
> +	if (argc > 2) {
> +		ksft_print_msg("usage: %s [seed]\n", argv[0]);
> +		return KSFT_FAIL;
> +	}
> +
> +	if (argc =3D=3D 2) {
> +		unsigned long seed;
> +		char *end;
> +
> +		errno =3D 0;
> +		seed =3D strtoul(argv[1], &end, 0);
> +		if (errno || end =3D=3D argv[1] || *end || argv[1][0] =3D=3D '-' || se=
ed > UINT_MAX) {
> +			ksft_print_msg("invalid seed: %s\n", argv[1]);
> +			return KSFT_FAIL;
> +		}
> +		seeds[0] =3D seed;
> +		count =3D 1;
> +	} else {
> +		ssize_t bytes =3D sizeof(seeds) - 2 * sizeof(*seeds);
> +
> +		if (getrandom(&seeds[2], bytes, 0) !=3D bytes) {
> +			ksft_print_msg("could not read random seeds\n");
> +			return KSFT_FAIL;
> +		}

[Severity: Low]
Should these early error paths call ksft_exit_fail_msg() instead of returni=
ng
KSFT_FAIL directly after ksft_print_header()?  A bare return omits the KTAP
Bail out! line and totals footer.

Similarly, breaking out of the seed loop when cleanup fails leaves the
emitted ksft_set_plan() count unmatched when ksft_finished() runs; calling
ksft_exit_fail_msg() there would abort the plan cleanly.

[ ... ]

> +		ksft_test_result(!ret && !cleanup, "runfd seed %u\n", seeds[i]);
> +		if (cleanup)
> +			break;
> +	}
> +	if (i =3D=3D count) {
> +		autokill =3D run_check_autokill();
> +		ksft_test_result(!autokill, "RUNFD_AUTOKILL final close: %s\n",
> +				 strerror(-autokill));
> +	}

[Severity: Low]
Will interpolating random seeds and strerror(-autokill) into the
ksft_test_result() descriptions break KTAP regression tracking?  The test
names change on every run and between pass and fail, whereas the seed is
already logged via ksft_print_msg() and model_print_trace().

Using fixed test names (such as a run index and "RUNFD_AUTOKILL final close=
")
and logging any failure string with ksft_print_msg() keeps KTAP names stabl=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D28

