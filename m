Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 868C6606A680
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jM/udv93
Received: by kanga.kvack.org (Postfix)
	id B20096B0697; Fri, 11 Dec 2026 04:09:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF7796B0699; Fri, 11 Dec 2026 04:09:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9985E6B069A; Fri, 11 Dec 2026 04:09:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 759306B0697
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:09:49 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0281540988
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:09:45 +0000 (UTC)
X-FDA: 85531129572.17.486C7AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 459D2180003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:09:44 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jM/udv93";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796980184;
	b=evhTIcPuvqR/qkn60WIBL4d8aEeLRlZLkHeahNL6HyxeyVu7rRx++iOjv5ct8YH56oqbte
	DPMBLhgr1xEFUBkw/z4GoPATfKwd4Y40bcy8MEiy5Rn/ooY0/g69AWckeHmIOd+kr44Fl8
	JvM84zl/yPnE5Nxj6vs/enYz7MGmigQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796980184;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6x0p+Uw+KriNF/Ml2GuSg3XXgQpndN1zqrXrG4GB1wc=;
	b=fNnKF170rBYQn7+g2G0WU9Hmh4QCuLT/bGA5KN0S0KofV+nKXn6eJsv1s9ynyREr79Waap
	LnRQq52gYKvTlr4iufw5F6iAPzP/hfEygcqiNVCuN1CKnqUXChKORMkRSyYdjrHAkTjsFx
	jK2sqXFN8iCjORbpZB6p5gLuLcd0MEc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="jM/udv93";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 33AA744242;
	Fri, 11 Dec 2026 09:09:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7251F0092B;
	Fri, 11 Dec 2026 09:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980183;
	bh=6x0p+Uw+KriNF/Ml2GuSg3XXgQpndN1zqrXrG4GB1wc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jM/udv93+ul2iTvtcRN5rg9Lh+30FzSXiZ1RC9RRh5oIAMh7Ler9823p+0mH/87Af
	 AZtDUBm8c/aQ2kCCUCX3JqMEiWCGHu1ERWH987e9TEEShQq7Liur3JiMFYxMgmc7XT
	 CCFOmd33BjcrJiH1O9sgX5FLJrRpjartcpy/dAaXuww0Z5XBap+/nvor4qaaeM95gV
	 ZTiOMo1+QwIDRd3Y4HetWv+uq0wggcByHGao4pyYgdLBtMi6ePT/DNNG/3NwM3PCCW
	 Gfb14XfvHuPGDPBzzC3MEFxd++yVCnXgfpLZBh0LF4GyygENmipl8BzoCDtsahSsNw
	 +jH1yN3amB7fg==
Message-ID: <sashiko-outbox-262963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] selftests/mm: add a test for populating a page
 that cannot be read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, linux-mm@kvack.org, "Jan
 Kara" <jack@suse.cz>, "Josef Bacik" <josef@toxicpanda.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>
Cc: "David Hildenbrand" <david@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Harrison
 Crosse" <harrison@crosse.dev>
In-Reply-To: <20261210-infinite_mm_populate-v2-4-e895230d07d5@arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-4-e895230d07d5@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:09:41 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x35exkuuhxx69cxks56f4r5yyxfuf557
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 459D2180003
X-HE-Tag: 1796980184-628437
X-HE-Meta: U2FsdGVkX1/kQNJjRgcrOF6q5ngo1VrTan7qbSVZ0muAP+sZnAD2rpitB/hzmMjBja39YcrWUc8xyNOpJtWvESnh+cusUeURgVC6oSzN4Y0YS//aOZfRKCaIxHmBIslCTn0KCDRiPre4Kk0Z8uoRLjaZFwRCQwyIZgrr8reiMPSVQmQO/6ni9vID9T3g1b66wFUHcsGXqSYI2yvQCBD3KUXqB2h16wINcGspzYg76Ufm0rIhJa+eCo+2yP7S3RqkzGp2gjTsVGdJ0F3cOEhkJHClSypKC6qYuNid9rIHuqnz1nFwTncHoZP4NI4zxGKj7Qze7olb/1pRety6s2TK3XCwTQEvZiLquWTc40oJH5eacu1y3JMZpm1djoLMw2eSBR2situsDvJOXSnWiPqsO3/XsdVM931DM6pXu+XF02yb7k+S44UHsCzAmqLelT43F0yWj63BycmFjHtkdaGeVi1BNi8V05UVTtKMmIWBgB12WVOrWVMSdtjsAwPuz+imbR88RbmHvx1KmGYEnZo4+bbhQ/oCLd5NTSKcFcG2Nzvb3q0e90Wd0Y9ls75Eb7Bz/LFoHF4gIv+2WhtJ/xT0/9pglZQf5Yz6fIETUZD9I6v1QFfBw8ph/O6wqZB7zHXCIuYzswYpRUE8ONrvek3F7iyTglES09Sp1oONygVUeCJ9K3nptLAO5CMIpp63DeyUFaYYmcWVPkNPc8Uc4lq7EN7FG7MUHkCTS7Q6N1HWb3AAUxN5sEUGoHZAdFVXx4ErE7Qv6ABup03GF3cUBj1m8fFLD1ZfR+eVeMlU8GKjadz+2AHLC/FJhbUM5EfNyGVNniZlnf4YKnW+mn4KzKjGt5HHRGYX4JHDKTHl6CrYtNjr6dSX+W0SESLJZ0EqehM1ytvl9D2TfveedZV0v3kzMDvoi74hFSmrhrGKcW5vhLhmf07RMiQAObokZPbl7WoglIrCvb0WUUWtWryYFBG
 bpLmG2Z4
 W5MzAZdrFCo5yeau8dt7fnqQHTsYIE4sqQ/UbFKXsbxW3K/SxYpGdZ7MJM9JO+9eFcRncoQ+MtY5bwp1PHiHNmwF6RvjjtNpCE2Y7HX1fOdAa0C1XMWCJPsMnD1JaQn20puv0w19/voKvvvYo5DV8kUfgPl1JofpH67Mpym2PrQs9sWJot9DqrWfsXP8KeCGNAUz8MgK713yK3S4AERGwW3zQmQ9eW463wFNUCNEkm3/S+CXhZIEsEsx+MCH8x51XLliZGWwZQU7uwqQJP+DT+UE3Nbu7qLvLMy/KQe3XbJnOWATXeci2RF9t1Lf0kYhMM8fA95QkIjtPhN58kAsU5TZlZxM1lGsbZJUQOZJbOpRU/KNVDjeB/FDHm5YXsOFdM8mquvZKmbvElPxDCPD1TPtOAUl+XjsWkg/vMLogmJ1abKZgEfi3jY1Wwa1h/UQ12R0QNaQjURY3fCIoNDmHbw+0W0Mhew4TDh6lHEDDmXrQyMxO8wCXVYU9ujd4Q+nD2cAreepQiBUgeVoB92Um7OLQnsE9pwOMv6YsTz9gshH9I1gXHAvlymxC44sZb1poJAruvEtGIHgkG+++TDiMHLDyiX9bNxPR+cwi8Pj03JCXMJLKTK647MzVRV9e4PvERLXdPzR3tz/JgmyBNvDO9tioQwhqHeQHL+ci2/Ex4mSIO+NV2QsGMIrQfkT3sKFd3Q4SD8ByBNMbYFVAzCGFbNcy15hxDGcGwuhmrKRsRyk30iOtaSmj0NoaEctwg3WAIUhrYZBPaXfeLeM1F3finpiBw3Z5PTLU5xlIjJ20cR5hjh3CVd00Q+2ghyDabJlkG6PyR4fQ57u3MWUf/AcAHuKo9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/mm: commit message misattributes retry fix to previous
  patch
- [Low] selftests/mm: check() reports EXIT_SETUP as test failure instead
  of error
--

commit 15299762538ab553714fa5ba54d577794ee25c4d
Author: Harrison Crosse <harrison@crosse.dev>

selftests/mm: add a test for populating a page that cannot be read

This commit adds the populate_eio mm selftest, which runs a minimal
in-process /dev/fuse server whose file fails reads of one page with -EIO
and checks that MADV_POPULATE_READ, mmap(MAP_POPULATE), and mlock()
terminate with the expected results rather than hanging.

> Without the previous patch, the mmap(MAP_POPULATE) and mlock() checks
> fail this way.

[Severity: Low]
Should this reference commit "mm: gup: handle fault retries in
__mm_populate()" instead of "the previous patch"?  The immediately
preceding patch in the series is commit "mm: gup: make mmap_lock
acquisition in __mm_populate() killable", without which the retry fix is
already present and both checks still pass.

> diff --git a/tools/testing/selftests/mm/populate_eio.c b/tools/testing/se=
lftests/mm/populate_eio.c
> new file mode 100644
> index 0000000000000..1099bd7eda9dd
> --- /dev/null
> +++ b/tools/testing/selftests/mm/populate_eio.c

[ ... ]

> +static void check(const char *name, enum call call, int mnt_fd, int expe=
cted)
> +{
> +	int sig =3D 0, ret;
> +
> +	if (!server) {
> +		ksft_test_result_fail("%s: not run, the FUSE server was killed\n", nam=
e);
> +		return;
> +	}
> +	ret =3D run_call(call, mnt_fd, &sig);
> +	if (ret =3D=3D RUN_TIMEOUT)
> +		ksft_print_msg("%s: no return within %d s\n", name, TIMEOUT_S);
> +	else if (ret =3D=3D RUN_SIGNALED)
> +		ksft_print_msg("%s: killed by %s\n", name, strsignal(sig));
> +	else if (ret =3D=3D EXIT_SETUP)
> +		ksft_print_msg("%s: openat() or mmap() failed\n", name);
> +	else if (ret >=3D 0 && ret !=3D expected)
> +		ksft_print_msg("%s: %s\n", name, ret ? strerror(ret) : "the call succe=
eded");
> +	ksft_test_result(ret =3D=3D expected, "%s\n", name);
> +}

[Severity: Low]
Should EXIT_SETUP report an error with ksft_test_result_error() and return
early instead of falling through to ksft_test_result()?

do_call() exits with EXIT_SETUP when pre-test setup fails (openat(),
non-MAP_POPULATE mmap(), or die_with_parent()), so falling through to
ksft_test_result() reports an environment or setup failure as a failure of
the behavior under test.  Note also that die_with_parent() exits with
EXIT_SETUP, not just openat() or mmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-infinite_m=
m_populate-v2-0-e895230d07d5@arm.com?part=3D4

