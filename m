Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5952D606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 22:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9IdD8MW
Received: by kanga.kvack.org (Postfix)
	id BBDE36B00EF; Sat,  5 Dec 2026 17:27:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6DE56B05B1; Sat,  5 Dec 2026 17:27:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A839A6B05B2; Sat,  5 Dec 2026 17:27:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7342B6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:27:02 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CA3F540691
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:27:01 +0000 (UTC)
X-FDA: 85511365842.12.0F94CC3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3D96080005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:27:00 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9IdD8MW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796509620;
	b=WrxyILKq5iM0DjY4ZUBWDlijauRqCgUsvfzI4GI4N6xZSQPj0tO+ens4M6Nq3Ahh/1Nx+d
	4IoZjvLIro31iIrYa67N0bb49rR2TU1nDp0n7TR/KdEq11rPQeIjieQ9QD7aBZerCyv791
	/gXcIZjy6rCJwTaBe+eq6dMDaP1sW4U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796509620;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PwRcun55eObHifbOHqkTYtsCT6+bhZlwp2/nK0iZWE4=;
	b=b1JLcEAwv6dRzGA1eR1GGuR0uOC8YgN03Q7PA/jBogy7vgHguZaL54PDnj+DXPCtmyjaPD
	ZodbJg4xarRn7ZGR/XY8VVhBcNS3cDh0PQDy8BUQrf7JOcHK2XrdcO02MKrwQlNQjeZSHV
	sExk+6rBfU3d4SDLf1XzJX4kmtsq1Y8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9IdD8MW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88FDF61186;
	Sat,  5 Dec 2026 22:26:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 110CD1F00A11;
	Sat,  5 Dec 2026 22:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509619;
	bh=PwRcun55eObHifbOHqkTYtsCT6+bhZlwp2/nK0iZWE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9IdD8MWtCj+/CawIlCjs1wRNtZEPsvsvVvQosl7Q9rVVUzLqeeW/8MWzvMg4dUiR
	 C1Tea5qJwFTdKvc7qMrLvSlHxvKcwV4F7Ubg2gfh8h9gB0Ko59+f7DsJCqMcyjtxoz
	 fVI6eCLaFd90nmLFqvr+DzKNLrC9NcxRED2giBWrdqEtNyR/oh4PWNH9CwCRBM59x+
	 LuTmd3cPlMp74f2jqNBbFKKm0ub1zLTqTrtZiRFMtiyV+q49xBL59gR/fmfclvWV0s
	 6bZUXGn1SwiXoJGa2WCATrmD7xDT2FSMH98lQHa7uvReafwxxOUMLQZ4qRuxb5mTJ2
	 oL8/mOTlx8q2A==
Message-ID: <sashiko-outbox-251961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length
 ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Preetam Sundar Das" <daspreetam4@gmail.com>, nphamcs@gmail.com
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261204222623.50735-1-daspreetam4@gmail.com>
References: <20261204222623.50735-1-daspreetam4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 22:26:58 +0000
X-Rspamd-Queue-Id: 3D96080005
X-Stat-Signature: xsrrm8c7s3woncp91nk6wrc3bqi96f84
X-Rspam-User:
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796509620-224087
X-HE-Meta: U2FsdGVkX18lq2ZZ8FtD0OWXZT9sq/H+jDRf23oAtI6Unmq+6jwKdHtwCKLnZczLYhBwNxt5vxPz9/nZUjbpaGYsFUs32Z8Z2VHF+GStiqk4Zb0JOuqbapa1wT6P8ah+eitNJG2pNWjvTYavhqBF/2Ua5Lr/mIVTsaEUBUmiRKB2EQ2a+hThSXmbOtdvHVlVYCZ6lyYC2Hn6Bit3gO4IbsNTAlkeFt+j0warQvReKaT9ZFOJPZM9lD9yfV5ZVFAIXSNSaLJFhZ8bblenZCs+KpCDCw+ds7QORLRkDz2Joq+igKLXBUqUraOrvd/cMk5bZ9eFZefpMfhFK2iRQDoHGIWzC3ZQ1R/cHlmMlw8v0EuWwaQ8ebuZU85tA7jUOs+0GefcQ/Jw6NnbpyxMX04JrxnYP6TC3vy2FcDVfVd5jAHbJUp1eeQy5XgQA+/RaB8Bhlvlb6n9o/Kel4SbkR0UhcukKKKosmkDmtDg/f5MXUoRyb8viBnE8hB51kNgxz5UmR0FKbzcPSuWiVeihIU5GvEn73aDWORRQRTzjDdZV0FncsxAEZhOK5N+BKocymfwp3Ga3P0GYWKpHS9Q5XwKy0t/dogUa3ruw2fvNuzHS+DcejDMYz3+hamPWYNDhRgZbSB5Dny4FLK92kUJca6sBnovgUqir/cybBEi9X+GS9dfczY+I3T3vHZq6QKDTvZg9decoCJ98xOg0epEtwxe0zNJeuF7kxvzT793BolTxgRA9XUJhgtZCbz3TMZgV2KUluJcTto05j0jdAeGWrOQ0QO4aCzsdRLMe9V+Ohi8aC1a2C91Zpqz52KM4Q0k/lvKPNSVjZRNPTX6AmtZAIFcXqrazij3205/ZTKVKvljt4FAQSxwqkWKvptQKttI3nU2eiuZWmkSebFxrBj+Afdbpbw9HNYwj3VdLjFN76WvAaCI3AqR2UKX3fN5ZZtZgRvHf0Owt4bEgL+qVjORB3h
 mGAVmQ0X
 2PaDUxXXuV6spvnpTJZQFLAWzQF0LyTuDmIb1FxIq6B5tyu2N1nN0EGeQH+z3+nzjJoNygFVQy+EDi+mYJrf9q3Uz9VBPQOEkWmuXj2HKmIIXUK0lwwHc4ZtS/J9Wf6dCCdECk1bgdxt6KIZwXLCXhje3qSXjPrpTnGRowH5u59sulZ6W7iHQqanBArQriukufVYDIFMbcBWDmv5RY4FxlTLkmghqghrenC7S4M/6Aw9XK69NhzXTax2vNAn1j6nO4oGkbVB74VmmaEwLWM1QsYPwcEAdNdH5vZJ8QK6FzPhc/kvXnNf1u3mVntYAYe1VZgu/+68X6X6/KysoBbB02sFthEh97vbXnnLT9WEyxUzutTIBebCysgr7CAxEY/TTitbeZg6OTZXUZCdfJRnQPgTfyrAPmMqlUaMU4Ra01MyYVNTD47W6xHidDSFvYI0HYHpVcBXNPMPU9O2sfq9P5E1sKarDWrV7Xt1u/gZKlr03LCrtRO0PJct1gT/t3qRMLiavrzL4xkeNtvVShQkqV59Kh4tdRhekbEdKpwtj3tfrLgNpO4hBU6DXIj4626MmLjUYWjlr0vMaSQkW0JzR5X2MPiokN3FL9AKrTeDEZePeeOIRZpriwHvIqO7DoZGVBL3WKLhC6bfg2W8cmtUI5BP6QYrpyZqqIOWPi1wwJrkGKa+1s8FQi36ZCiXMRDTg3kMpXlMesU/X5QZjoAvcKJyy8REGwXNGif8Rd+JdBJiWM/uaZsdldohBhVyWT1xxkOAPEg6gzYmgeqsNYXy+dIwN6LF0Js2/ryXmT2yDbSM+Yb568OHvsGbWgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/cachestat: allow_eperm masks regressions and
  hardcodes index
- [Low] selftests/cachestat: read of clobbered errno after
  ksft_print_msg()
- [Low] selftests/cachestat: setup errors reported as test failures in
  ranges
- [Low] selftests/cachestat: empty commit message bundles unrelated
  fixes
--

commit 53d9d32356be8f076423856bd41d85c09de99078
Author: Preetam Sundar Das <daspreetam4@gmail.com>

> selftests/cachestat: test unaligned and zero-length ranges
>
> Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>

[Severity: Low]
This commit message has no body explaining the new range tests, and the
patch bundles two unrelated changes not mentioned in the subject:

- adding allow_eperm for /proc/version and /proc after commit
  5f537664e705 ("cachestat: fix page cache statistics permission
  checking"), and
- bumping NR_TESTS by 3 instead of 2 to fix the count mismatch from
  commit d6a511dea45c ("selftests: cachestat: add tests for mmap,
  refactor and enhance mmap test for cachestat validation").

Should those two fixes be split into separate patches, with a brief
changelog added here?

> diff --git a/tools/testing/selftests/cachestat/test_cachestat.c b/tools/t=
esting/selftests/cachestat/test_cachestat.c
> index 542cd09cb4434..c7aa58bdcf7af 100644
> --- a/tools/testing/selftests/cachestat/test_cachestat.c
> +++ b/tools/testing/selftests/cachestat/test_cachestat.c

[ ... ]

> @@ -154,10 +154,14 @@ static int test_cachestat(const char *filename, boo=
l write_random, bool create,
>  	ksft_print_msg("Cachestat call returned %ld\n", syscall_ret);
> =20
>  	if (syscall_ret) {
> -		ksft_print_msg("Cachestat returned non-zero.\n");
> -		ret =3D KSFT_FAIL;
> -		goto out1;
> -
> +		if (allow_eperm && errno =3D=3D EPERM) {
> +			ksft_print_msg("Cachestat denied by permission check.\n");
> +		} else {
> +			ksft_print_msg("Cachestat returned non-zero: %s.\n",
> +				       strerror(errno));
> +			ret =3D KSFT_FAIL;
> +			goto out1;
> +		}
>  	} else {

[Severity: Low]
Can ksft_print_msg() clobber errno before it is checked here?

ksft_print_msg() in tools/testing/selftests/kselftest.h restores errno
before calling vprintf(), but not after vprintf() returns.  If vprintf()
modifies errno, test_cachestat() can misclassify a valid EPERM as a
failure or print the wrong strerror() message.

Saving errno immediately after syscall(__NR_cachestat, ...) avoids this.

[ ... ]

> +static int test_cachestat_ranges(void)
> +{
> +	size_t ps =3D sysconf(_SC_PAGESIZE);
> +	int fd, ret =3D 0;
> +
> +	fd =3D open("tmpfilecachestat-range",
> +		  O_CREAT | O_RDWR | O_TRUNC, 0600);
> +	if (fd < 0) {
> +		ksft_print_msg("Unable to create range test file.\n");
> +		return 0;
> +	}
> +
> +	if (!write_exactly(fd, 4 * ps)) {
> +		ksft_print_msg("Unable to populate range test file.\n");
> +		goto out;
> +	}

[Severity: Low]
Should setup failures in open() or write_exactly() be reported with
ksft_test_result_error() instead of ksft_test_result_fail()?

Returning 0 on those paths produces the same bitmask as both
check_cachestat_range() calls failing, so main() reports both range
tests as kernel failures even though cachestat() was never called.

Reporting results directly in test_cachestat_ranges() or returning a
distinct error status would keep setup errors separate.

[ ... ]

> @@ -317,9 +375,9 @@ int main(void)
>  	for (int i =3D 0; i < 5; i++) {
>  		const char *dev_filename =3D dev_files[i];
> =20
> -		if (test_cachestat(dev_filename, false, false, false,
> -			4, O_RDONLY, 0400) =3D=3D KSFT_PASS)
> -			ksft_test_result_pass("cachestat works with %s\n", dev_filename);
> +		if (test_cachestat(dev_filename, false, false, false, i >=3D 3,
> +				   4, O_RDONLY, 0400) =3D=3D KSFT_PASS)
> +			ksft_test_result_pass("cachestat handles %s\n", dev_filename);
>  		else {
>  			ksft_test_result_fail("cachestat fails with %s\n", dev_filename);
>  			ret =3D 1;

[Severity: Medium]
Does accepting both 0 and EPERM as KSFT_PASS mask permission regressions
in can_do_cachestat()?

With allow_eperm set unconditionally for /proc/version and /proc, a
privileged run that wrongly returns EPERM passes silently, and an
unprivileged run that wrongly succeeds on those root-owned read-only
files also passes.

Validating the expected result based on caller permissions, or reporting
KSFT_SKIP with a reason when unprivileged, would preserve coverage.

In addition, passing i >=3D 3 with a hardcoded loop bound of 5 couples
allow_eperm to dev_files[] ordering; pairing each path with its expected
behavior in a table using ARRAY_SIZE() avoids silent breakage on edits.

Also, the allow_eperm branch in test_cachestat() does not jump to out1,
so it would fall through into the test_fsync block if those flags were
ever combined.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204222623.5073=
5-1-daspreetam4@gmail.com?part=3D1

