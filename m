Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7310606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0cdpUKs
Received: by kanga.kvack.org (Postfix)
	id E5DD26B05B0; Sun,  6 Dec 2026 20:40:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E359E6B05B1; Sun,  6 Dec 2026 20:40:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D24056B05B2; Sun,  6 Dec 2026 20:40:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E4EF6B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:40:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 132B88088F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:33 +0000 (UTC)
X-FDA: 85515482346.07.1C2B59B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7EE9D4000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:31 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0cdpUKs;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796607631;
	b=XLKd7lj7PjH9hrfsx7Rn8EBzt0i5bk7baUWA8EEgHf4LJT2wsRdFKr7KV4YaewEJpK8aZE
	pE2LkpmNolqO9UKOxxHw/W8NqG/XBampOFHcYt0LjZRCiNGaFx3HhQC6diajwE8PQOaF/O
	Y7mI/CAh/k6oXuFhlhhcevoNOJfTZbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796607631;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kzPuEmNFgYAtdUgaey9L7CsbUYUbrmiYF1q7oRs9W0g=;
	b=Q0jdvFEtKWIbLOhZw72ipzi7vxtSTy3DrPE2HyrjasnOpVzfZ0xta5lRM814zIKWAY4NAh
	3neTaobFeAZnOgHh1IAP1KrLqhqtAenoQ5N1eYmCXQhC/eWm/MFNBj9yQCcm7prpmDSb7/
	8Csi0Ls3cPQfwa1WIvULvtd9BZ9cNIg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0cdpUKs;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 216F46148E;
	Mon,  7 Dec 2026 01:40:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5CC1F00936;
	Mon,  7 Dec 2026 01:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607630;
	bh=kzPuEmNFgYAtdUgaey9L7CsbUYUbrmiYF1q7oRs9W0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C0cdpUKskasxYdgxlN+UtxLsknSGsySGO+QWZP5hfUp4Vqv8+41lga4f4hz+zUwye
	 prz1X8xgObwPmfTklQRWzV0GKqP+kca6ejSq9wKejGnhmUAC9cTC49A8V2A+ME/WDt
	 HfR+TJPDx7GKfHqMIHrlq9kd0oDvB4x1l+h+8t3sU/1/4owUI+68N8C9QCaqW+YZVB
	 rchX74pHkHQC+fVu+pfmhDue6zJfznnrIF5l8ipg55QGJTKYCIfc6RGIQDpFFqjFQ5
	 M8eZFz1rrDxcmuySD2QeCn1DBELLh1lZyF5FRam7DjXqyypM99Z7FGpOs+7oVjU2st
	 9k52NGS45/IGw==
Message-ID: <sashiko-outbox-253094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/7] lib/string_kunit: Add test for copy_task_comm()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-4-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-4-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:29 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 7EE9D4000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 7fi5wubb83qg37txe5xxo6k4tgz8rxgz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796607631-230488
X-HE-Meta: U2FsdGVkX1/K42AyBVFVdS8GWtY/6+5ZpUEKBcFSU0wd+xnjxlZMD/5sNwsDZjfdFgN6iikNrQo+/sl2TrooBcFCK1h874dJsO3ysvz2TMY4i3blYeT5DZXgSrlwPKm+O031sym2B9aVchXP0tfZEpIuSHO10KAa9g2Y8k9UHAPZrIQYp8cOCy/vRepGp9TmobX0TVaBn2uHUcQc+W17jqJNcKv/tr32fACLPGAJig+PGzwO1xUUyqW5XnZIpInjxr/exZ1beLwQVT/mvHNSV4Jr1kY/LTgvgCCloQugiC0x44AcC1elW1IZXlmXsHaVvcUNh9Gnko0pJRhJ0GLk6duw6cS/roPAfm0372DYJ2g1VAztdt0KWpIvw8FgLnaDdDV0DWxcs4kW7tb6QoBtkh21LT+P8Y5KkrD121yRz26ukBNVoafXE0Bj1hQcC4KiHVZ8QTq2cQLQ1HH1uYI7QdVSLwPNKQEpLs4VE8NAAownOhAUCLcxD9SG6GM5NXZseC1b5CNpkh5tQ3+KebjZoS5TwxPatGARb1gIIlA5lw0QzLrpQPiwE1hahLe9O8du3xe1NDmswJ1ZX3+lSXmlr/yK038VcfdZiQpLbP7i+5SDVkPryxzo2yVQ2vMKQPEv/4GBtQ3LBs1njZePajAVGXMngyO3AaOq6aBsf3VuvC+X3pxY0yZqg/U+3kMhwANPd0//E0IzznTemnbOAImADBN4Kf7agseDwdM0OrTUSV5VeiyQyMYHAcz8QGY8BnNyfPAR/p2u6lxEdDIlVZa8jC48GfEFfI6RKKs2VirUGItI2FHLgms1379yuPZtIs1GbzCjcFhA/tQwZpAITH2cxG52wtCFKNdIP9bhTQyIia0WMzZkclhUpPlU0mPog3GWLBFAtOFfOhiO+9J+eCy/4eIA/sSi9xMsrg7pbd/ZAIKXsRGfjgBTpTEbA/fwQXIAsG+AILOq1NGP6NtNnr3
 BwIsO73d
 ktwtsGNGb4bGofkQ4uAjhhKY+OI/v2zYgDhnIvwL5e3feZ5Nt3c0uYjV3BiYeCzgqPNVIjcDEO03V592Kbm9DrpOBzITdmGS1p8abIn8f7meBpyQv20Pc61sycv9q+1etpuCOQ08sqg6p+LfqxGEdt0kD+JWu4Zkau70ks4hpIAXNjlmxLxeMMhy1xqeJZ3kKDO+HYZ1H2pGos3xH/ELIqB7F+evB4ruw/CbeFF0lYhry7ImlIsk8cRXOyHuCF08iE7PkDuQLPn1QxCmSYZ/3qXHAygabnygImYdlJKHT6XlQ2wYeDW3/fJD2vvX7h9NNz/AI78ESpzV6/nqP5xC2NLJOTDEoNZDJs512KWVk1IloYzli67WkGPJPXvoqDDQ/vj2mOuPRsdbEjFwmI2GNfl1tLmhMHQmdeYMpp/PQyPzIFHuHF+xeNPlJKdWJkCFt8RpkBfPhaza362tzeRH76L9WWUCWXqvFBS/sHMMRrl8FH2WtAGGLD2ONvhaZxIOj3gj/1QRZpraLVbR3GvxJIyH+vUkJBmE/hK8TXCnjtY7ZFAuukkHZeefPAU1TTH07mkFHVHejHtF0DlAq12XvCe09kf8HHGMkR1nI/xh+yvLp3x7+Oxtht3ccbNkrCT45rpwtg0gjE32REansegURPbnrXlScMmsg4TL+bo4jnPGpMZAYOw0rpmqNKFwYOzVLZzo7BboSWSZCU3zNi7vS5qJFwInSGLZ9+ZZWPWA6L3u8PHmjnYZkagISEV6vZO2spe+eh+yt1n5X3jG5XpjerYneiIM8AToTllnwTAkpXrg9JfB7BeT+ZSQAwMo0yzSmPHN+/snnFR1h4LFQuc/VEvzyGkrt7TnQGxVxg/QOZyjVXO/W/uIsp8Y0m7wmE+KcD395m2TFsoaqyBRKSRDLAZiPsuUyqsJYPrOltDKNeCHTbjXhiMNbefpAunrvhABCpZ1CYYV876Yh1KHBAiLlJJDujg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] lib/string_kunit: pre-zeroed bigger_buf makes
  string_copy_task_comm() vacuous
- [Low] lib/string_kunit: string_copy_task_comm() breaks string_test_*
  convention
--

commit eb77bd007ac0ce885744628ed7b0a7dbd7e2f50c
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

lib/string_kunit: Add test for copy_task_comm()

This commit adds a KUnit test for copy_task_comm() in string_kunit.c,
covering equal, smaller, and larger destination buffers.

> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index 0819ace5b0275..30867eef1dc2a 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -881,6 +881,43 @@ static void string_bench_strrchr(struct kunit *test)
>  	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
>  }
> =20
> +#define TASK_NAME "task_name"
> +#define TASK_NAME_LEN 9
> +#define TASK_MAX_LEN TASK_COMM_LEN
> +#define SMALLER_LEN (TASK_NAME_LEN - 3)
> +#define BIGGER_LEN (TASK_MAX_LEN + 3)
> +
> +static void string_copy_task_comm(struct kunit *test)
> +{
> +	char str[TASK_MAX_LEN] =3D TASK_NAME, copy[TASK_MAX_LEN],
> +	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN] =3D {0};
> +	static struct task_struct task, *tsk =3D &task;
> +	int len1, len2, i;
> +
> +	/* set and get task name */
> +	strscpy_pad(tsk->comm, str);
> +	copy_task_comm(copy, tsk, TASK_COMM_LEN);
> +
> +	len1 =3D strlen(str);
> +	len2 =3D strlen(copy);
> +
> +	KUNIT_ASSERT_EQ(test, len1, len2);
> +	KUNIT_ASSERT_EQ(test, len2, TASK_NAME_LEN);
> +	KUNIT_ASSERT_EQ(test, copy[len2], '\0');
> +	KUNIT_ASSERT_TRUE(test, !strcmp(str, copy));
> +
> +	/* copy to a smaller dst buffer */
> +	copy_task_comm(smaller_buf, tsk, sizeof(smaller_buf));
> +	KUNIT_ASSERT_TRUE(test, !strncmp(str, smaller_buf, SMALLER_LEN - 1));
> +	KUNIT_ASSERT_EQ(test, smaller_buf[SMALLER_LEN - 1], '\0');
> +
> +	/* copy to a bigger dst buffer */
> +	copy_task_comm(bigger_buf, tsk, sizeof(bigger_buf));
> +	KUNIT_ASSERT_TRUE(test, !strncmp(str, bigger_buf, TASK_NAME_LEN));
> +	for (i =3D TASK_NAME_LEN; i < BIGGER_LEN; i++)
> +		KUNIT_ASSERT_EQ(test, bigger_buf[i], '\0');
> +}

[Severity: Medium]
Does pre-zeroing bigger_buf make the larger-buffer test pass vacuously?

copy_task_comm() clamps the copy to min(len, TASK_COMM_LEN) and leaves
bytes past TASK_COMM_LEN untouched.  Because bigger_buf and the static
task_struct are zero-initialized, asserting bigger_buf[i] =3D=3D '\0' up to
BIGGER_LEN passes even if the copy skips trailing zeroes or overreads.

Pre-filling copy, smaller_buf, and bigger_buf with a non-zero poison byte
(as string_test_strtomem() does) would catch missing termination under
CONFIG_INIT_STACK_ALL_ZERO=3Dy and verify that bigger_buf is zeroed only up
to TASK_COMM_LEN while trailing bytes keep the poison value.

Also, checking copy[len2] =3D=3D '\0' right after len2 =3D strlen(copy) is
tautological, and the boundary cases len =3D=3D 0, len =3D=3D 1, and a full
TASK_COMM_LEN comm without an early '\0' are not covered.

[ ... ]

> @@ -910,6 +947,7 @@ static struct kunit_case string_test_cases[] =3D {
>  	KUNIT_CASE(string_bench_strnlen),
>  	KUNIT_CASE(string_bench_strchr),
>  	KUNIT_CASE(string_bench_strrchr),
> +	KUNIT_CASE(string_copy_task_comm),
>  	{}
>  };

[Severity: Low]
Should this test be named string_test_copy_task_comm and placed before
the string_bench_* entries?

Commit dde915c5cba1 ("string: Convert KUnit test names to standard
convention") standardized functional tests here to string_test_*, so
KUnit filters like string.string_test_* will skip it.  If this test for a
linux/sched.h helper stays in string_kunit.c, it should follow that rule.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D4

