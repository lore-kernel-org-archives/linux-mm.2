Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE3A8606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRrWj0oB
Received: by kanga.kvack.org (Postfix)
	id DE90F6B05B4; Sun,  6 Dec 2026 20:40:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4B676B05B5; Sun,  6 Dec 2026 20:40:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C88076B05B7; Sun,  6 Dec 2026 20:40:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 889A46B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:40:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E25CB160873
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:36 +0000 (UTC)
X-FDA: 85515482472.09.E5A8B26
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4E73F40007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:40:35 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hRrWj0oB;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796607635;
	b=hWZ35sPKGSYiK0DMbbvo9TU3sLt7/VcMeIYNJmT6mZX4uKOEhjEWkJ+xzBno0cajkCc1lW
	KPTbQTTs9LIqRBDEbfxAb91FYOh1/w/7oHmkH40gZa6QPnTrVgavc2AtjnGUx6etwExV2E
	CgFOWl3hCVpRG5F0jGnBuLUCt+aSDbE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796607635;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3REQtsb2DR5c7y//hbLeNmiBX/a40+sJ/wVBcfFhuzo=;
	b=JVIsCXzb91zXdfQ+FnxOYnsgR7Vhsqy/mdozfezdmaf1mNrUyXnQujJ6G8S+AaTwNZSxze
	M0WvX/DD+gmvXRy3oQi+qVTAkXiaW4lid864yO7FP/gYEGIPZHrIrEqzyHAaPgHZpucAXZ
	636eB691FWkDvGMAtmpdd73mp+GjB/Y=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hRrWj0oB;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E16CD6117C;
	Mon,  7 Dec 2026 01:40:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDEB1F00936;
	Mon,  7 Dec 2026 01:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607634;
	bh=3REQtsb2DR5c7y//hbLeNmiBX/a40+sJ/wVBcfFhuzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hRrWj0oBU/tHr0j0wXSk5O4rsU5Kmteks+P/5waUHd6vwDzS4emAhbu19FFnjbKni
	 p756fEoT8WQ9l3cNVDCii24pL1J/bott2Mlb1gnqmMNJWXiOAnXGNTO0rwJiOK2EJN
	 3mvXSQ+NqVyWOJy4YY0Ae93iitt9aJyPOAkQNsluiBM8n5vfKbLZIa27j0BTFJGWCN
	 eyCoGhCUpbHjDSt+nH6yHKJ1GNfbouzeqJjKrijG7TeN/PtLC+8toDt/Omd7Z3qMmG
	 jm4ESi52qaV98Ud+XnSgN52Kuu6cXLELBeEnI4hgNvETT6blFZW0idTRVEJbEhtuW9
	 Nuoc6mArKgBIQ==
Message-ID: <sashiko-outbox-253097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 7/7] selftests: prctl: Add test for long thread names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-7-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-7-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:33 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E73F40007
X-Rspam-User:
X-Stat-Signature: iqg7j8zpdchaq47dnptm6tcftgwpaiic
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796607635-427456
X-HE-Meta: U2FsdGVkX19ey0aMUw0Cdq7ucmpU5E6W8t7LJ9qb8XZbHS5DQfvAZLpiCjuNLk6IG3ruefNgJklIsIq2Dl/cdudu3uP+QK27XPJfkK4i8PASypFGJOxH795iQAtwHhAEgvvW6GhsccL/4I5tpRokRtgOxSV+QiKRtMOpTnmEGATuzzP0uXkErajM3ysVQfzQu2Oc2Icv/grkBKJZqmWU6uQudT7aIqbRLKWVETn1APfKI3DO1k9bgAGnYBbY5QWbWL5sd9c5ABYKd7BDP29byGauVAPrl72kMFhWJRbMjli6kH8EAbn3sKDj5Gf9Jdw8bc66bROvjLdzOguXIwut73ysLmr61XYfX8N2qlk6F6mBJYlxRUa/0MQtGo/Df6z03yxGcd2Bn6UZAax0xiuICeSgvYCTB95TQq/hYCX0f7Leh01ghGauzsMF2OxodBIpBZSgC/nEFOmldR9eDnj421f4uWfWxaHIj6RlIlTKGWQzn7V75fOoT2aBgJIJCBSYWSaFhs+XT4dYHJSuNKl/+xQMMk7dfdp/GY1NvasZCKRzR1x0/rg+W1ZZSjPMHLSWhHRLIhYJ6yyZByaXmseFEZfV8YbFg2WsUJJTU/dOYbIs73/xGduTEVpk3z+MpYJA7H63mDqQZfXD+7WvGcaB7Fs1oKavdXX2PRnYfOUAOLUEeSZBk/gQ3lN+t9oiiKzrjT+2QmjU55qxrLjYx4w4oOZbBAwEY0/1OT5sAmRj5JaioKcN8b5Is3xhQfIbnrzCBGrFDJf8aJ969FBw8DqT1oighY1i/KCYQsK3JeDrJEjqQO/HB03G7KhgVVSER2IsHSB+gkdkWJeaQJin+SZ7VfeXtW4TNhxbcOU/JylWwBLSJfBWhBaf838hm1HSuuuWoPcStLfE3EP+OnFmMYB2gNJT4X8TwM6quGyBtoG3Jyu07AsqDGcMfI62msfgnR6megzpxtnlfzaRU7VZKKI
 kuGFQONO
 dwJaIC7HtUlWDBJi2kcBVmAL+Rn3MubRSkuuHjAZmIzzraZoxrVp1YjcwUrHi4pQUZGlXmWwd9q3RFQMZWLI/z9rrLsI9Bd3D9RfbpBfghXZcDafD21ZZxrZebvReox2jZEGc5lddIklFuT6sfkdFQsf22/K6rb7dpoiNquobQUoNj0z8QMuRWrEWsj3I9h+E8N31kL4iJk6vA8B7HoJye+B+zN9J9Bb3/0ml2nqWpnogURHvntFgAdwuQemL8YKUo3RqyLw0KueoS7XBwaaCDHDpyu8LVe4Qz0K8lwVbRrtlAcTS0j6LcQTz1bW6ng2AZQXesK6uv8L8UpZ7H3tKH43yTfonuMRxMc2Ck5Sbc63MzXuxobXjQQ9kJkBjdmtDWZSK+srAivGo6r2wnYuSPrsAv/nBLBmfSN+3KcTsvHRiSDYJMz+by74IkXS4WScs7WcYGB+iIypLzgDlAECzwmomL4JgnOePcvVJ0+N8lZ0r9NwmswaBsXVi2VrjlqzFziSXncnYeIlbwWZAnQ1x/T+sFOiCerkMjf6wIDxcwSmFjs2nZ9equ5vf9YX4Ym5c9v3ErKUJ/V4bJFlLruX8at4BLjFBm/34YCbxMxG9cEiH0THmjg6A95X9sgXdMnKnabMifIEucyu5qNDisYiTBL9ESSzqaJMORHgk5xy0IfOAbb5BTMNf78AdcTOUtsvlEk7UaNndjRxgMYEcTowPuUTL/Y2PyPYi8UZLC2Z+V/Yo0d9LQevq1fOEjqNw8DenLAy1Q8bJ0HqHTGw/50TCm7hLxCDrcWRciV4Ms3F+iJJgu3Ys7f4TmVf7FQkttd2QSXUtG6ajyNuFVECbrxDerMRHjKqLaJS1pzLJVLN4Q7g4zubBTX1mWTpLQs5nwM05DB8RKcUADcCkPRYW/WY5HObYyss/nA2g/cD1fSKDVWvps/M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/prctl: missing feature probing and SKIP for
  PR_SET_EXT_NAME
- [Low] selftests/prctl: incomplete UAPI edge-case coverage for
  PR_SET_EXT_NAME
- [Low] selftests/prctl: incomplete changelog and missing Fixes tags for
  return fix
--

commit 1963f3e7e81aecb11464107535b00458fb480db6
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

> selftests: prctl: Add test for long thread names
>
> Add tests for the new interface to set and get long thread names. The
> kernel should accept the LONG_NAME and returning it accordingly. For the
> old PR_GET_NAME interface, the kernel should truncate the name up to 16
> chars. /proc/<task>/comm should return the same string ad PR_GET_NAME.
>
> While here, fix the check_is_name_correct() logic. It currently returns 1
> for success, or a negative number for error. EXPECT_TRUE() evaluates any
> non-zero value as true, so the error will be evaluated as a success. Make
> the logic more robust and straightforward by returning the results of
> strcmp() and expecting zero as success.
>
> Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

[Severity: Low]
The return-value fix also applies to check_name(), which had the same
error-masking bug as check_is_name_correct(), though the commit message
only mentions check_is_name_correct().

Would it make sense to split the return-logic fix for both functions
into a separate preceding patch with Fixes tags so it can be backported
independently of PR_SET_EXT_NAME?

  Fixes: e0606daeaab4 ("selftests: prctl: Add new prctl test for PR_SET_NAM=
E")
  Fixes: d837813ff42e ("selftests: prctl: Add prctl test for PR_GET_NAME")

> diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/tes=
ting/selftests/prctl/set-process-name.c
> index 3f7b146d36dfe..f05053aaba853 100644
> --- a/tools/testing/selftests/prctl/set-process-name.c
> +++ b/tools/testing/selftests/prctl/set-process-name.c

[ ... ]

> @@ -74,21 +112,26 @@ int check_name(void)
>  	if (res < 0)
>  		return -errno;
> =20
> -	return !strcmp(output, name);
> +	return strcmp(output, name);
>  }
> =20
>  TEST(rename_process) {
> =20
>  	EXPECT_GE(set_name(CHANGE_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(CHANGE_NAME));
> +	EXPECT_FALSE(check_is_name_correct(CHANGE_NAME));
> +
> +	EXPECT_GE(set_ext_name(LONG_NAME), 0);
> +	EXPECT_FALSE(check_is_ext_name_correct(LONG_NAME));
> +	EXPECT_FALSE(check_is_name_correct(LONG_NAME_CAP));
> +	EXPECT_FALSE(check_name());

[Severity: Low]
Will this fail the existing rename_process test on kernels without
PR_SET_EXT_NAME support?

Because set_ext_name() passes NULL for arg3..arg5, an unsupported kernel
returns -EINVAL.  Moving the extended-name checks into a separate
TEST() case that calls SKIP(return, ...) with a reason string on -EINVAL
would preserve baseline PR_SET_NAME coverage and follow kselftest policy.

> =20
>  	EXPECT_GE(set_name(EMPTY_NAME), 0);
> -	EXPECT_TRUE(check_is_name_correct(EMPTY_NAME));
> +	EXPECT_FALSE(check_is_name_correct(EMPTY_NAME));

[Severity: Low]
Should this also cover the edge cases and error paths of
PR_SET_EXT_NAME and PR_GET_EXT_NAME?

LONG_NAME is 33 bytes, so truncation at TASK_COMM_EXT_LEN (64 bytes) is
never exercised.  Non-zero arg3..arg5 (-EINVAL) and NULL pointer
(-EFAULT) checks are also untested for both new prctl options.

In addition, check_is_ext_name_correct() is not called after set_name()
to verify that PR_SET_NAME clears the trailing extended bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D7

