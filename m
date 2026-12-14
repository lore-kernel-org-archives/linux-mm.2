Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B577606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq52aPa2
Received: by kanga.kvack.org (Postfix)
	id 76B966B05BB; Mon, 14 Dec 2026 15:10:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 742D66B05BC; Mon, 14 Dec 2026 15:10:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6800A6B05BD; Mon, 14 Dec 2026 15:10:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 476AA6B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:10:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 677DB40D30
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:10:27 +0000 (UTC)
X-FDA: 85543680894.03.FE019EA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id A2F524000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:10:25 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lq52aPa2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279025;
	b=dn+y8YpbdIx3CnX7piTGXlScZwfsRe2g/a6J+Qh5lWxyTYbb08MyMNX/tiG50NgD19bs0X
	b3HTaDhpneGYbLaKnoocBJ/c9chx5l/TXAelk7LBGaiJEvRSheA+2D+BOpXone2XKCwRwG
	gFz/cdm7UCZW7m4JK/JyO55dYnEWTm8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279025;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BMCIjJEID50S5Ca9W8hBfgsSWwE6FA+F91HQgBKU8hs=;
	b=LagUQNMiQKi4IZit4/n20j9FS5LIb/bWehSqqwZm3oMJ/8n+Aj5x2+ygfwyLOiPP6XqNph
	42WQD48iqP8E5nQctOIG+bAg5rh7X3VEtBDQx1HKWWeKvrP5oa3G463jJPhX3FfUBpp5sp
	HqIpg83zuNJD2IhV6ormaAwiSvHMBvI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lq52aPa2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1958761F26;
	Mon, 14 Dec 2026 20:10:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562F21F00936;
	Mon, 14 Dec 2026 20:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279024;
	bh=BMCIjJEID50S5Ca9W8hBfgsSWwE6FA+F91HQgBKU8hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lq52aPa2l26WVC037GGiVCdiDzfzWo9ge10mC5olVeIUf0Sjs2c1N2O4l5Z52fEbN
	 6jyJ9mKhvl+l6SKIdiv13uIz/3Ftrx+fRY72BE/tRQsltux8lzni/IZ9BbJDQldlnF
	 1cFrVkcvuSFWWWh239lM68HpR45vGsHwRahYpe1/Qtz38wLOnfzPUON6WI8fPz+YIs
	 ps41ATlP7kDLN3aZrLTc405UQc7ZUn7ANqxvZl1dLll3M6FapURCvsQxGRtSvWD3bH
	 UvRLdrFP6kvm6zKgK8dXqXm0qd1aJxFCF2C0t0vBhoqzPNBiNcWAPjZtizrEsqhQX4
	 GhXVU4//5fvxA==
Message-ID: <sashiko-outbox-269413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp
 marker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>
Cc: linux-mm@kvack.org, "Peter Xu" <peterx@redhat.com>, "David Hildenbrand" <david@kernel.org>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, "Pavel V. Panteleev" <panteleev_p@mcst.ru>, "Jose
 A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.4@linux-foundation.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.4@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:10:23 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6ugowakri9tcusnumeubycb5ucpb7qh1
X-Rspamd-Queue-Id: A2F524000D
X-HE-Tag: 1797279025-966252
X-HE-Meta: U2FsdGVkX18AXIJVCvRVyat08lMKicNGCM9C4MBQv6oGIEvCGoOaVke8Zav2zK/qI3mePbqPWujP8RvGy7xGYda8oYzmHEXktpCh6M+1GGtgwnJqi622akBTEZowTIfPk/1UrQcNCoXadWij1w6UvE61SktP/9P7pekJTItN/AZys6RFFpbeqakVxNLrI1mbwQ6iB7BXbSw2wCyOle48JvFyvyun9g4FO7Bvan3cbbvdwy3ouTRuDveQcRynfGL3O12x2cgrBrwqnVW2F92+AdSdqEzWJjd/xjyQKrotQEVk22JLlfcGm4+2iaZfJv2Q2blfcZ81meIbRKRYG79PfrA/YYcvlbOGm5gX/B5obx7csAK+qhg7rMMdTVbtHj5DGkIFIf1kOXIG63OoMb5tRg8jP8UGk8qbyLGa+DTdZb3zZKZ8e2oCV2fGLAW3MFHrIuey/QsrIi+eT4u/5zqdz97eQeZ5L6XsdS5ztop4V4328BX9LJjr+GDj24eeJt1VHIZJ19729iiQXZhMMNHSW1zC3T34ThDaimuEHJNeoPqBMKKlLhNccbOrWFiX84LjPZz0Z2rxAAmA63m2SWN7a1my7gx08uNlSeub6Xyc9c2HOQCNln5mtrEvBIl5sUO8HFRc1z8h7UiqKrUw7YtjHBJ5FTwuYsZJAyPENwdcc1dcU8/i+SkIk+Q2tf08zLNTWcxB6y97jnYN1Se95NmlOGTPjPnc0EDp0QaO+r0zbfm0Np50PpvhjGMovc3P9QdaNm2upSyWPwNXyoZe2snsdnVD0XmagwgzUUjQgDfTmrqgdQBi40WBfu4HKLlV9rLCAgo/Zv8pNRXXtDs34CGel3rh3rCJKYVc7OaeS62id9U0wFvFXp5rb/r0dTAQ2O5W7WDgChVVJZrqwcJ5jjLCqvCGecIZTyqD/F8g9orrA0gY0F24Vt85ECbE7bN2lpQOee5EQO/OM0opbD7q9kC
 MGmcNXy5
 pGxZjBqX+Hi8REyslWPpj3eGeVeSZt3Pmx86+sdO8WFVgPIkKrHcy0ZFYthUY+yk/bGyeHxKObVshFAF+2UFMMyRUuvo/4uQk50Pd+Mey9/iVrxe1hpDHGgPiU05CFjqnyHKtMR9rQn6qHZv5Lc7KfFrkxG6VNRqzk1zU7fiCL+3rVPyTJ1Fi6qpo3XSBKvIq6+razrTZysYDTjU3+Cz9EX7jfSvK4f/Lvl7jmK351rsMfHqLtG4zRoOsnKNHxtrB51vN3hCSB8kkB7kHfp7pAH6prXj+Ta2/Um1ybnRUpMuNwTShaSFnYduGFOUl7CONt6R3PBPPLMYYFl2/HA2BKSC5S5Gn/T01WejfFpGlpinISihpudJhEY4+JQsV8uxm22uE2b2BZ+VESIXHBKPAKAGSDqz2jiJkIbYpjmq9SY8X3lry9Rr6DWXm3KPVT7fFZwT+f7KeG2s4OsZ0JwSKKWWGF6lBtr6vgi8z3OOmaZuijSH/o9iv4AeV11rPbDQOxHvyPyWihTXyTZv+Bz8WvY+Ftx5dMJHVI2SyJjSwbzb/AnMxJSvR935iDr03aHzMxftAx0CI5OeJB3CpgbrRWQ73KShiOjJR60ieZIDjLKCdYfAZuqUhvM9N7uSqVZZ/bU6is/ur65zyKCeQs9vDgn/wfKwrPKL400Pm+cqKFcDUmqr3zXbp7ulV2Im+WXs/GxFJo4mgIRX4V8bUf21CWAcZoHeJCauvtPJvkEe0/Mk7iALLIiE5iR8qd4Efvvm1UYW8lb0ig6cdxDQKBjntcoZ6Bo4+uKHt3Qo/uiQjN6ydpuNjrx6IUjEE+PzQR5ze8ksEGyqjVEbnSgtoB58C2r36dItpW1MzmMRT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: wp-marker-zeropage added before kernel fix breaks
  bisect
--

commit 3dfcb0fad81ee7d95b9db5c8a3bca0b236c4e1e7
Author: Andrew Morton <akpm@linux-foundation.org>

selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp marker

This commit adds the wp-marker-zeropage test to uffd-unit-tests to check
that UFFDIO_ZEROPAGE succeeds on an unpopulated anonymous page with a
uffd-wp marker and preserves write protection.

> diff --git a/tools/testing/selftests/mm/uffd-unit-tests.c b/tools/testing=
/selftests/mm/uffd-unit-tests.c
> index 0707343b5a9d0..ebd6ff516b907 100644
> --- a/tools/testing/selftests/mm/uffd-unit-tests.c
> +++ b/tools/testing/selftests/mm/uffd-unit-tests.c
> @@ -404,6 +404,51 @@ static void uffd_wp_unpopulated_test(uffd_global_tes=
t_opts_t *gopts, uffd_test_a

[ ... ]

> +static void uffd_wp_marker_zeropage_test(uffd_global_test_opts_t *gopts,
> +					 uffd_test_args_t *args)
> +{

[ ... ]

> +	wp_range(gopts->uffd, ptr_to_u64(gopts->area_dst), gopts->page_size, tr=
ue);
> +	value =3D pagemap_get_entry(pagemap_fd, gopts->area_dst);
> +	pagemap_check_wp(value, true);
> +
> +	zeropage.range.start =3D ptr_to_u64(gopts->area_dst);
> +	zeropage.range.len =3D gopts->page_size;
> +	if (ioctl(gopts->uffd, UFFDIO_ZEROPAGE, &zeropage)) {
> +		uffd_test_fail("UFFDIO_ZEROPAGE on a uffd-wp marker: %"PRId64,
> +			       (int64_t)zeropage.zeropage);
> +		goto out;
> +	}

[Severity: Low]
Does adding wp-marker-zeropage before the kernel fix break git bisect?

At this commit, mfill_atomic_pte_zeropage() in mm/userfaultfd.c still
rejects any non-none PTE with -EEXIST, so uffd-unit-tests fails
wp-marker-zeropage unconditionally.  Ordering commit "userfaultfd: let
UFFDIO_ZEROPAGE fill a uffd-wp marker" before this patch would keep the
series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0fc41fa96449475ba93=
e5606298fa1a9.0@linux-foundation.org?part=3D4

