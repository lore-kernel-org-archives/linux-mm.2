Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44E08606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NurSdTEK
Received: by kanga.kvack.org (Postfix)
	id A7B766B0667; Thu, 17 Dec 2026 16:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96CEF6B0668; Thu, 17 Dec 2026 16:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8AA8D6B0669; Thu, 17 Dec 2026 16:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 58FF76B0667
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:23 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E64F6160439
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:17 +0000 (UTC)
X-FDA: 85554748314.15.E8A508C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 548CC1A0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:16 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NurSdTEK;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542536;
	b=2ZAfzGseKFuqsNswe1SJf2XTeetaCfnBGWwfsX/Wryk5FKj0abzw6tbdz5kl7htCkec0TN
	YvBfdN9MkhCLG+1FkStdB46BGAm2i3E38wxww6RyQfO4fv2UVAxweixL+gFLQpsIaW+u0n
	zi7/3X/aG1u72v9ZHlkJ4UTOF6mm370=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542536;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r7RupVjknlhsjTuMzV3+DuLn1D929a8pQm0ii/b2NPE=;
	b=3X8XklIP/92D15h6GbzWGlSEXluPddv0ecdVO3IhwGU91baoo+RX/DsP74ZHkIA5jYqZOW
	AtiBcjHF9k604Kkx+IrUIXAXJpKolVx+LWP0wapGz3hEtMHQBsHMzlOxYnvpVl7DjaZDx8
	00AzOuCGxSVjVsv8lEkS2yq+PtHJXKY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NurSdTEK;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51F8B42307;
	Thu, 17 Dec 2026 21:22:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BFF1F000D9;
	Thu, 17 Dec 2026 21:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542535;
	bh=r7RupVjknlhsjTuMzV3+DuLn1D929a8pQm0ii/b2NPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NurSdTEKCALJT42MhsB5SZ2lKXiaXu1SK1bY7BU3uKmR2CHy70r9bc6cotJpd9OR6
	 a0kWPhA0aPJ5W0Luw2yrwEKvKnQ8YkLZ85EJFvfJF1RhdUGoFGShfj4/JQmOblZuUA
	 On7Slel4FIlRfeWjcP4sV5R4jkT+6Rsdh7agAcWw91ymMT6lAvNOgQxoz5Rj+jCvv9
	 LdxVdLbYX+lMplY8hX6Y3g2F5fADGEjCVFHg7QLJ5ZPu6t6ct7FE18nH4N0ARf1AJy
	 aLIr42h9iDGyTO10A7ZvtdYnzNWui5s4VNmo/nY8+Z0bIAPwfBBhIP0R5QvO+S2qgs
	 sGMtULKumyDLw==
Message-ID: <sashiko-outbox-276234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/9] lib/string_kunit: Add test for copy_task_comm()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-4-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-4-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:14 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 548CC1A0007
X-Stat-Signature: 9r1dpqwf3cpqgbdatah5jjwso9g8o6wx
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797542536-604860
X-HE-Meta: U2FsdGVkX1/ylcRm1HxWSpSTfqrx4vrR8YjOjqer63ovyEN3xZ9RRgryAJhiJT5Uz2vZGKM4rfV7fcreGydnN/Q3TTbTvcfCovWhHcK+36E4cz6l3Xi6exk/9204ceCeqrhHG9ob/F9yUGu7Z0DxHurWnTiwbYpp6lp7fsy7tm0+1J+JtcUodKb6NkjiWwdaN2qjzo1PoYXk6PgCjr8b2kO1zwClw0IpvDB2XrTOWOuzzfF0p06DPGizHWYhwviwxlAOR6bQKNlVUUT3Y7X3Wv//69qCp95Jk9YltECgFbkUkIlJXKbtR0ogVIiXO81gvab/m8jxkroki2QeTmm67VtFxRbjJzv73pD2ZoXiGdangcxjS6s3vQv2ityFVRAJ2nGJCzZV9CSzqUknKmB/9gFg4uSDyrsmzc+SkArTNG9DfZj7RaanG6vzsmHALC+nDObCZ2HY/erxtH79yWr1yKgf22kFW5zEJQEH16k6cdfrusHjvnZQW+UmChV+f5HX4mamT255bKxq7V0RckJytu91if/31ey9YrEQgIWxNSgPwm6T3tWgDPOxgE5gpYsoDzYZyLlKzGx1/y/b79SUZAKmSWwzHFDPEPU3BPDhccVqvkqEzp41R3TfVOthgWqrmmhPfMkSnSGO3P3lj47V5yaYoSPMnKAUSAZWZcxQwn+zf7JI16GbYoXUNAop/o7DjN0R/019TaI2/G+7Mod0oBr+n5K7TWyayHYBM1NGAui4VquPreDpCkW41kyZi9BJbYsPfRM12++x3ODjhH/2S9OF/W8Sn104YgbPkvVYtHwC11UP2wdD3E4TZR9+3KYXKQbNQu1j2mcEMmLNigGDmsdB7DLyMBqND0WgEiUr3aHAC1gvhNGY8TWAuTEbxKlcXK2z7LU58HiGwlWcSROAW5A5Ffd9/bwc7V6JyrQ+BBdHKo7BfGdbTbWHWpOXJjxCqlEkldM6Wgvrt46MeSe
 RIC8MnRJ
 L12WPQ+70RsdUT93D04echIv7aMB9D0PTcZN+MEi28FpQ5cI7qiaBBW2y82uLRBRQf7nfVbC2esjMSSSkNZ97FTXNlRgN1uPUA09MTO5do53j7HeZEy6rrwCAcw+ZT1B6sEHeCc2VhiFWNjsYQe7PGJJP7dv3sPnmc+C1Mu4XDvAWVzjSzw6PksCPT15MhfHSKRPS0CAjJcBFIS+2d5gWKwwxGfGVVeF38F+CaUeNQ9HV7T3S8Nh3G0+0DvKl+uD89PI7clzd7oaZSrtmtCdBCjoFVSCVrpBAPSRY7O437YM8G4zeSCX7HetvXThuLLIDfCDUad4Z+jNz91Oo1I7LNqrZE0GEjNUMzUavYfC96C7mCR5fULrOUI5conmRnzhAcGhF5n2+7GS8Rn5DFIxnQY52lG1wgch6poCa7ILcQ9QlhiO9/m8nf0vTCXubbQ55q1lkNminzKFZi13OyNM3JtXQayx+ShRtuAIhROZc/5od9Lh0ujVkcrKmEnZ0UTt1rVQDquEnFdRIdyUlWwADqqK3qbTPQyu3T+OQB+XEl9r4jC11i1+wR2MaMaGvujKrQt4R8vbleEj9rwxQ38ChXpO9D0ixxwEttzr6MWTFNPng90kmV34+l1Lx6V9yud0q8aEoTtq5BpQm4roBaxDcJGfn8Wi7COO/sKayf4H/tTGiDz4n0+CzIZhIz18uFITRRt9u99yoKlwgrMZoQsS7O1geNEf83FzGhdlaw8Gge58L0lQw0p8WNQiV1EtF0Ty4MyH4vCAxg9jMu4RnW8Te4hr80v7dzj7HUC4GvhYvDWVcroQclOsituvFeKVVck2qUGKzhsE4eRJuh4pqcMPSHHYfqftn/GhypmE4B0oGeX5ZNFQVXxAa3PeneypDYJ2Dev9QDUpT4pY7ev6M/pwaRVg5Zd/lXHgcqg/8gBh3t7m45aQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib/string_kunit: static task_struct in
  string_test_copy_task_comm()
--

commit ddbb13bfaeea27931c56d7e1a50e784632d86b4b
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

lib/string_kunit: Add test for copy_task_comm()

This commit adds a KUnit test for copy_task_comm() covering equal,
smaller, and larger destination buffer sizes.

> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index 0819ace5b0275..caa407b360736 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -881,6 +881,51 @@ static void string_bench_strrchr(struct kunit *test)
>  	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
>  }
> =20
> +#define TASK_NAME "task_name"
> +#define TASK_NAME_LEN 9
> +#define TASK_MAX_LEN TASK_COMM_LEN
> +#define SMALLER_LEN (TASK_NAME_LEN - 3)
> +#define BIGGER_LEN (TASK_MAX_LEN + 3)
> +
> +static void string_test_copy_task_comm(struct kunit *test)
> +{
> +	char str[TASK_MAX_LEN] =3D TASK_NAME, copy[TASK_MAX_LEN],
> +	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN];
> +	static struct task_struct task, *tsk =3D &task;

[Severity: Low]
Should tsk be allocated with kunit_kzalloc() instead of declaring a
static struct task_struct?

Declaring task and tsk as static keeps a full struct task_struct
(several kilobytes) in .bss and a pointer in .data for the lifetime of
the kernel when CONFIG_STRING_KUNIT_TEST=3Dy.  Allocating it with
kunit_kzalloc() lets KUnit free the memory when the test finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D4

