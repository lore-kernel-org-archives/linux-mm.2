Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A362606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6p0S/sV
Received: by kanga.kvack.org (Postfix)
	id 0452F6B05B2; Wed, 23 Dec 2026 11:33:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F381A6B05B3; Wed, 23 Dec 2026 11:33:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E27CF6B05B4; Wed, 23 Dec 2026 11:33:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C44616B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:33:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D2E36A0225
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:33:42 +0000 (UTC)
X-FDA: 85575793884.29.40161F7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id A78F610005A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:31:10 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i6p0S/sV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798043470;
	b=t3fbRRs5i7qGGB+UK0E1ogTLziI0gq9n/n4tVGBo9/HitgvEuiJbf02LE+fz4uhCPlqNbJ
	m70CNxOy5gT043YIsCFP4BG8vUsFMEaO33nUIGcJNquuB/UJemqhzAsv02OdBqC9oEjItE
	JFzw0lnFcAwfCHLeYmvPxlv9SHs4Pd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798043470;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ac3IjRrSvtZ32G4cseImATxJCuZyafopKEJ2anh74r0=;
	b=mbYIKmNxTD1ZPq98sU9Mh9LnVkepWpx5tIXbAwMaiIQ9VqVj0XQEtWlgPcZehSJbJI+VXg
	03XvMygJ5Lx28pCULtuqjlNvvG8MOxBlnEeT2ccSTcfhCKKZ79gpniw9ftaaWlS/YwQRsc
	ARvGR/x5RRPtF1HhZQKW3Py8RNeviMA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i6p0S/sV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD82260AB0;
	Wed, 23 Dec 2026 16:31:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C7211F000DD;
	Wed, 23 Dec 2026 16:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043469;
	bh=Ac3IjRrSvtZ32G4cseImATxJCuZyafopKEJ2anh74r0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i6p0S/sVk9R5W1QZb6g8UPx2xlcIrR6ffVuUzhDal12+JbdYYCVT2O2wvIbZmeMaq
	 Vul/iK3CFmyyYB04oUteScy2igxKRcVXzJN4V4+T7fJfA+fd4czVJj9gjR9fyZJeOJ
	 eMJzh76IDLKE+Oh3ABwbYtdngmMQYwJpK3RNOETpV5/NAW6CCgunCFXAZRGvR8fpbN
	 TBzJKp6UmYdnCrjbLuq5/NqtX1/ibwTeE+NJ3hc3hQs1ECAGA5BesrG31Tdw8L68Z+
	 ciKqyF3Fw12p716lA+HeRtw4xSh6cI1//xfU238c7BTogIJE6tXLk+cAWZ4OnulFm+
	 SIWzkGP6Gnssw==
Message-ID: <sashiko-outbox-286407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix
 memory leaks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenz Barta" <lorenz.b.barta@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Shuah Khan" <shuah@kernel.org>
Cc: "Liam R . Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org
In-Reply-To: <20261222163041.67416-1-lorenz.b.barta@gmail.com>
References: <20261222163041.67416-1-lorenz.b.barta@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:31:08 +0000
X-Stat-Signature: 5bdgzhuqabzmsqrzaqj6xqd6estxynag
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A78F610005A
X-Rspamd-Server: rspam07
X-HE-Tag: 1798043470-420870
X-HE-Meta: U2FsdGVkX18s7CpBMd5XbABCcx2rMZlXPJrC4lOIAu53asvdp1AxXqSe96udHTuFJkb8kM931kC973bG5tBBZnbtc1NEGak0Y3mOhsDRvYJCteymy2yd0UZmUcjHlflkfz7lFqmSmJpXZeb435IHR8iGxnyBTSFco/T6HE5jOjqvYUBd5JwtTbHdpfePDgQ3qquAchyKDxnmWu33T4qSZ6/gDa+QqHC/h3yVFIt8VaZORvwxAELT8rhAtCLMSlL05qu++TigdUOBfcRi9W034XlasptW9Aq3UJYPSxk/qiHLqIRDx3DRTgCkChXyCQ0DQk3H8b3js0mAYbLZDCFJ4zF3hvtuUNfPnex7Sz4aqyB8nsZn5KUhx9pOsFXYf+IUD7eOkOpFolBCNmuqKQWP4fTrP7Wt53MGm/rOsi8iONrIOu9od5kP0oDgYd5SmsipDqwbrsnKbi50HXlN4ZPK87sCTedboOjwl6GFLq2uau5B5dlmgW0RE2+Vbl0yZJYxx/FcibAvTz5nlI3NF/0QZ4n4yRwActSUezb4VJc1vY5snzWZ2liN4nDAt099iqqzDmMgFVb3aoee9Y9Zv/ASrJSLsHaCmdd4O/jCpqx8RPAl5frq5uIEu5ltfInctDVkBZPOc6xGS5CtiwGdDUwnFIw60owLvyLMQ2eCcdaVfeV2TilWIQgxReo11O3+DU9oWAGGtea0u/GhtziYBr4pnGy8ndkEDvDImgqsnsBlBBunK4pvmHBtimIU9NGIqaZzSDdd/TCJWmR2gKqeOxUWP3/bCisO2y0vKJnUOq+e5cvMRq5laPB7BmZc5TdH6BYv28So9MC0WeMBrd1BPe8lfIoLMQKT1KHfyA0ksrAP2dU44/QdIRnVED/4Mp0RJC/m/uug9l1W2huVrGH61NzEIUbkubRFi4imZG1Vv6/Eebnjy52jCRaS/LEXn8oxjM6alTLBf3ttRWvTvLrVlfn
 XnwZnGuy
 rB9KR7ZccGEMNOCmyZ2YDGn09Gy3Q3m/EFhy4gntnAnNrx5QSa8ptogsDF92CeBW6slKBhrHt5h3QyRSNqfyCqe8pGy+NtxC/a3/2shlgfTpq4T/aAgPBnxefBR3LKxTb3nNfoa9Kjp6pxDm9Hbct3CqU+y7/lhx4Ynhsf3xyok5M7k0xtJggx+1GyiQ7U02Mlwc1CSPK/uLB7UBUeGf5zhuU2W/3tn6Ji7V29/EJSSF/X8W2yra5AdX/JN+cgnr4Htv/ewFl0LYkWCgmPOrIbn+n0bMK4V9nGfmzNQldPRRl4qfYzLrBkesggm2gOC2cSOQcQBZPLXrR8+ZIeclhNu/ve+fVHXKCuIJ8W7tybOewv0M1GKq3skvsbE/fGMygzM85I4nm4g7G9A1IYQ6Njy/UQv7Rtb3czt2zb3wy1xn7isFJ7iTdWM5BvfAokhC0FBnL5lQVeALtBmU9fPPaMlmaLToNVfakVsfH3Ol//+xkzGlbFi4+7mAn7puBQQibmv0TYX0/3Twb4W9YwqquYTevMmMm2zLsL90Bun5p/DiWVS9T2fAD/4bmzV4//94VjrKVm3TmKrk0hEjv397FCyMuhaYSBnLq4IU6IMO3KTDGkAgMTSWjrsQ8ZffMiiT6+1NE/6LZ4Ztbe9BAHu6hPy4dclqwOIvfDZN9iLqVUs6z4d+3o40lsHSGtF+lkLmIIl070RXX1dRznzbQVhrH0juJ3ftV1EZFOGKQo17PhU9AnYRnlAxcB35xUBH+U3x/GgR0+AV1xotAxdJRDoFU6tR6ypQzsqa/0+zb/Se0ZE4FdVSgjUuTeP5nRIDsMDVzxqa8um3JWxIIjnz0qB2Vwy7Bdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/mm: early child error returns in cow.c deadlock
  parent
- [Low] selftests/mm: missing Fixes trailers for cow.c bug fixes
- [Low] selftests/mm: back-to-back malloc() in cow.c may clobber errno
--

commit 1819f0806795fa2706a1ceb69902b1c98faf524c
Author: Lorenz Barta <lorenz.b.barta@gmail.com>

> selftests/mm: cow: check malloc() return values and fix memory leaks
>
> Check for NULL return values from malloc() in child_memcmp_fn(),
>
> child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and
>
> test_cow(), and free allocated buffers on all exit paths.
>
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>

[Severity: Low]
This fixes unchecked malloc() calls and missing cleanup originally
introduced in two commits.  Should the commit message include these
Fixes tags?

  Fixes: 69c66add5663 ("selftests/vm: anon_cow: test COW handling of anonym=
ous memory")
  Fixes: f8664f3c4a08 ("selftests/vm: cow: basic COW tests for non-anonymou=
s pages")

> diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/m=
m/cow.c
> index c8c26b26ff629..98a040eca578c 100644
> --- a/tools/testing/selftests/mm/cow.c
> +++ b/tools/testing/selftests/mm/cow.c
> @@ -120,7 +120,10 @@ static int child_memcmp_fn(char *mem, size_t size,
>  {
>  	char *old =3D malloc(size);
>  	char buf;
> +	int ret;
> =20
> +	if (!old)
> +		return -ENOMEM;

[Severity: Medium]
Can this early return deadlock the parent process?

Both do_test_cow_in_parent() and do_test_anon_thp_collapse() keep
comm_pipes.child_ready[1] open and wait in read(child_ready[0], ...).
When child_memcmp_fn() exits before writing to child_ready[1], read()
never sees data or end-of-file and blocks forever.

The same happens on the malloc() and pipe()/vmsplice()/munmap() error
paths in child_vmsplice_memcmp_fn().  Closing unused pipe ends and
handling read() <=3D 0 in the parent (or writing a status byte before
exiting) would let the parent reap the child cleanly.

[ ... ]

> @@ -298,6 +326,12 @@ static void do_test_vmsplice_in_parent(char *mem, si=
ze_t size,
>  	old =3D malloc(size);
>  	new =3D malloc(size);
> =20
> +	if (!old || !new) {
> +		ksft_perror("malloc() failed");
> +		log_test_result(KSFT_FAIL);
> +		goto free;
> +	}

[Severity: Low]
Could the second malloc() clobber errno before ksft_perror() reads it?

If the first malloc() fails and the second succeeds, errno may be
overwritten before ksft_perror("malloc() failed") prints it, in addition
to making an unnecessary allocation.  Checking old before allocating new
avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222163041.6741=
6-1-lorenz.b.barta@gmail.com?part=3D1

