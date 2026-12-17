Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB3FE606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsmedbXA
Received: by kanga.kvack.org (Postfix)
	id 4DA8B6B05E4; Thu, 17 Dec 2026 16:22:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B14F6B0669; Thu, 17 Dec 2026 16:22:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A7EB6B0668; Thu, 17 Dec 2026 16:22:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B6AE76B0669
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:22:24 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 47D141C3A53
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:24 +0000 (UTC)
X-FDA: 85554748608.10.7A29DE7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 95CD918000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bsmedbXA;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542542;
	b=ZOFqzy8zRBmc6i+tFFK0tNwtGgem05P9IDWvb1/XARS6NTk2DaZk+vCgFhr92sWcXwIrOT
	+75qe1FJAB6dO3oElqOqj3b1ZtXwUEBQMPqnWoUCHF6Is6XK0dNKNbUleg4NBcglCGtajw
	qA6tk1FZgvQVD/gmiV0uPr/g6Rk4RcU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542542;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sdW8rIHMRF8sSkWM5QjhMsN8tPhITGD7zIdstkJvwyg=;
	b=Y91heUuCWHhoIgG5L87AhqVArATiIZfIx7zeq2hYHQsU5a1SdfE1ZFiXWkZ5ddR+HiD3ak
	4Xg4rIbT7hYAyww7kqQjX50orh0d+2gE3RxxolD0TS3suRfIJBl5Fzycef3UczK0zmpDwB
	WwYs/Rai8v3Ryl5seeiDCnSOSx8Btus=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bsmedbXA;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B252611D7;
	Thu, 17 Dec 2026 21:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03E0D1F000E7;
	Thu, 17 Dec 2026 21:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542541;
	bh=sdW8rIHMRF8sSkWM5QjhMsN8tPhITGD7zIdstkJvwyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bsmedbXA4hCraAzFFu5hhftKIUqBUpUa92o+wuSYBnK4GQdQNaKJDPmrKkC/f/W2k
	 oDHb5ieWZdusHL4y/EDL78omK+2+aJqJQLrzcq9umlDNnJurly/ewv49yAMkcxAKnv
	 Rdwr/dJuP7jzUAHw6s3w5awWuaJC3eXBOU1+KwR55aFUmVUyANq5qxnfkeewESiz0H
	 vYN/jnI/ChnHbom6Vd29/u20Qlk/Zz6Jy99boB6ljl6SyxI3SiS4u+jJMsTlOuBTS8
	 s6DKrT02ViMc8DDWyiZxH+Bnas0s6fLhGXKsc091QbbgMn3SSWKo8g6etKesqflZVD
	 LNmR8RsLI5OGw==
Message-ID: <sashiko-outbox-276238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 8/9] selftests: prctl: Add test for long thread
 names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-8-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-8-84c6c6e7172c@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:22:20 +0000
X-Stat-Signature: ri6aig78ptea73czwzgfyqmu1icpx8fb
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 95CD918000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797542542-482609
X-HE-Meta: U2FsdGVkX18HoC7y7ZtGazMOtfjD8QsDob6YOo7YFguk+/iJDK+69JpBkL0EhXFPHbRQLSQIiY5/Dwf/Y8/Badd9oGZCuggz1Yj2Svu9n6iCTZc5SCyKYruQ0/WQ/L85Y7p1A9RHBAuB+B6sJdlQVxptmLIwHYo19Y3LY4pq85MzfNe+bZ9OikObizpxX2geWHhEf12zajaYZftuv3xhSwPFH9urYYDrmoHHW5Vwn+9aeGhWLDw3h3REGI9X1ri9DLa5rdxQ8+MpViPfiI4gNctgI+2iHYMYqLf1h+4MkkjZH0aNxIz0t90Z76Zw0iZbMtJMeBCn9xYLgUh1Ss8tl7HdYrcKvrdR5POIzpyGoa4NxZbRJ1QOFGxaJ3k6XtvaCriml1jeIhfRRJuUZpj9gZqDRtkpVWJ1gae+66MaW8O4I/BAdVdWT07XfwtJn957ru22C78T3Ep7thCoXjMbYnjv0BJx5rF8WpYyPh5FCfEhLOdq68KEhNoZ21c141tozGVc5vtNRoqkevLzqHm0h3dEU3St8XK4YtIVj6YbYgUnbZe7G1GQ2wshC89c7NMP36TsViZlfhkCOqhoCEFZoB+eYSgEoQNjcpByOb47E3jmLrG5ExAW63CmGx5UC/Px6tZfkqj83u+RTtzCtViIEvY+YWcEslSwb/pmqB7wCab68yPSEtEfPgj5i/1/JX61pGBxlaoVxX1gFBb8uS8W9Q4hjK2h1ddCvpT4zX/zM9KyQnk3s7gilvZl1WwoeC2dA/PIOySYfx2HO6LBVsz3PDTJN0HKrsUPgmmS6XKjXMNNgx2PeX9QZa2dQhfBidC1uo0MzQ/kXOb23V54de97dsTsbxJMdzmyGZypL/VdZ6sF9QnSGh47QTQ0m5/VFtx1rSTm79EMFHiK7iUo+xghchrk1CdXV7azYiCO75zZ18X4QzTgmO+4OKAD1LjiykcLUHoAgHXkV+WQevk9s3e
 MQnKOshT
 z+p1Pqzrw+a5TMpn2sifUvw1ko2btC6lX3OYwYNTS681Vbv2ptXlJOArAN/QXV8jC4EBkvJo5Iw51LzYnQ8iGgI61MBRpUKhaOJsDdmjtKmTZe9QL3Cr2QKrlM+Y0CMZXwljGHpWyrLA92lcwm6PZMIuk/TVy/ax9fglzUJ8pdbNdTjDdGS5NHIWYprrD/N0RpR061v5/wEE641WkteGrtv48JnIunsrXWGiBXvI5Nl8gY2AAQAVXWCywRFDHSCemka9ounuvnGZmAUj5LR+VBkaDMubNed9TGMGtqK0132cits8RS3D67qAiYpcHMj69sZA6FI2uXysjQPFO/CjkhjCLQA+VGqzDKYg02KwtoSUOpxL7M/heSLXEtDtMrmzvguLq1HtSEyd9Floq+vmqp3nhhhf7bbor2NjU8iN8ZFZhKdA6qoGKNY5x6MHsQ5rJfGTL04oJeunMWB0z1L4kmGin49uo9zgH1g0r8DGZ0sXUViBSe5MTU2mI/5mVDadrhopIQnNNpM86yXlRj+tckJg8s70KNwikqknL0GunNwoLxm6uyjPMpCFOD5zZgGGkODfV+5QTdwBLswVB5kUg7Qp0HuJ2YF0nGesiQoq3f2j3cxpJ7k2luHHBGn+VEiQUr4DGSWEzQEU08XK1MSbAeNMj7SdWUUPN5UKy/JTG/i2eVA4wep0qvzzvkfxnMrZy69CPzTuqEO9wbotcgub45+Z3iv0v2VieHJl81EJKjTybA84DwRUbtUNZvDBlEQ2EkMGFkCRcsHbtR5pdKkURoMfjPl1Kgz/ZKOz3X6+Yz24Um+bePCy9h2CSyd/m7OhSxNDeLxEYi5jnOSyKqng/l+odiAPwgNhTqeYMcCRph/jpkuVzwnKk7btOW1t4pKPgefOm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/prctl: misplaced check_is_name_correct() fix breaks
  bisectability
- [Low] selftests/prctl: ext_process_name() fails to test truncation or
  tail clear
--

commit 8fb908592fdabe4b7817d096afabb6349bfcac1b
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

selftests: prctl: Add test for long thread names

This commit adds the ext_process_name test to set-process-name.c to
exercise the PR_SET_EXT_NAME and PR_GET_EXT_NAME prctl interfaces, and
updates check_is_name_correct() to return 0 on a match.

> diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/tes=
ting/selftests/prctl/set-process-name.c
> index 843500051b13f..e97cbaddde1a7 100644
> --- a/tools/testing/selftests/prctl/set-process-name.c
> +++ b/tools/testing/selftests/prctl/set-process-name.c

[ ... ]

> @@ -35,7 +57,23 @@ int check_is_name_correct(char *check_name)
>  	if (res < 0)
>  		return -errno;
> =20
> -	return !strcmp(name, check_name);
> +	return strcmp(name, check_name);
> +}

[Severity: Medium]
Should this change to check_is_name_correct() be folded into commit
"selftests: prctl: Fix check_is_name_correct() logic"?

That earlier patch switched TEST(rename_process) to EXPECT_FALSE(), but left
check_is_name_correct() returning !strcmp(name, check_name).  That makes
TEST(rename_process) fail unconditionally at that commit, breaking git bise=
ct
and any standalone backport of that fix.

[ ... ]

> +	/* PR_SET_NAME truncates to TASK_COMM_LEN and clears the tail */
> +	EXPECT_GE(set_name(CHANGE_NAME), 0);
> +	EXPECT_FALSE(check_is_ext_name_correct(CHANGE_NAME));

[Severity: Low]
Does this actually test PR_SET_NAME truncation or tail clearing?

CHANGE_NAME is only 10 bytes, which is shorter than TASK_COMM_LEN - 1, so
truncation to TASK_COMM_LEN is never exercised.  In addition,
check_is_ext_name_correct() uses strcmp(), which stops at the first '\0' and
never verifies that the remaining bytes of the buffer are zeroed.

Passing LONG_NAME to set_name(), checking against LONG_NAME_CAP, and
verifying that all bytes after the '\0' terminator are zero would cover bot=
h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D8

