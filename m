Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69BFE606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 04:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSAvYgGX
Received: by kanga.kvack.org (Postfix)
	id 05AD66B05B0; Tue, 29 Dec 2026 23:23:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 031546B05B1; Tue, 29 Dec 2026 23:23:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB02E6B05B2; Tue, 29 Dec 2026 23:23:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 708516B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:23:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C4ECE160A5D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:23:45 +0000 (UTC)
X-FDA: 85599356010.29.D9BBB57
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 00EBD140002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:23:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cSAvYgGX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798604624;
	b=pxBP7nKamCwYcr7isUtbDEY8UxDmrR67p+RddwPucBpgnrvCebrs8gCdWvp24HXqGd/1Lk
	UKE8sMRvIg7yNwSxUTC8AM6s4MvQ261QvHEao3LtJm4nfzjviOL5tq5LQ4QcudEtBK9ZBO
	EV6QsKzVybN2M1/bcalAvDeSDYnuOgY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798604624;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UhmtzT0fUPXPwICoIZ52OXLN0Y9wq78a2QxGjfY6/Wk=;
	b=YKlwF/va+/qI+sqxnfXP9zo2dN59Aj9LiA4SCIWHUm6QWRqG0OEtnP8GAnnaWxiJaVX7Tp
	BeptxJV0U0+cONgetNBt17T9CbCr+fdZpdHfTkUUgUhL/JFxFWRcUAw+mOqN25kCIYH0zN
	abvbkUPSz+AFuIbSRgWI9CBt6VUxlcA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cSAvYgGX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CDF8040507;
	Wed, 30 Dec 2026 04:23:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6181F000D9;
	Wed, 30 Dec 2026 04:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798604622;
	bh=UhmtzT0fUPXPwICoIZ52OXLN0Y9wq78a2QxGjfY6/Wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSAvYgGXnew4Q/tskzSKim70P5U2mT/m66nLIOxeHm9tK9FpnxTk4g1oMRTXl9KdX
	 xDOMhzLbyHJGLdiHdeVnX0VD1hMDCJS7/w/0BF4GUIQhhddnf2T41WpenLrI9KahcK
	 R63XI2APMue3B2cXjR4+x+HmySBBrfvWYfFwPr0eBokeunvv/RaYxQtY0VPYfSDeg2
	 gi3/5EzQey8veaqtJbQSV9XuwF/uhri0wIpBYh2b7i5PiMiDQSZJjbxenlWiZDi5Dv
	 KW8lszml5VdbcK/XKPTw9OrsEcTscdGgvXPgMoDMekRppbPAJppK4KdQc1ug12MqU4
	 EnPMlWiaAm6yQ==
Message-ID: <sashiko-outbox-292290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/memfd: fail run_hugetlbfs_test.sh when a test
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eva Kurchatova" <eva.kurchatova@virtuozzo.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Shuah
 Khan" <shuah@kernel.org>, "Mike Kravetz" <mike.kravetz@oracle.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261229042234.4184020-2-eva.kurchatova@virtuozzo.com>
References: <20261229042234.4184020-2-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 04:23:42 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: g1bci9axozp87aqwam8dqzqaszywgpmn
X-Rspamd-Queue-Id: 00EBD140002
X-HE-Tag: 1798604623-251074
X-HE-Meta: U2FsdGVkX18KY9ZZN8V17u99Y4mZbS4GF1pR/bmqEAXo1DdE3xI/N7VA0COzZP3wFNRitv2cqphRIgatd+KGzxW1ERVK4fDVXYSGS85XM+oBK1VotUAf+TmJGgwI93qch3U3BFU6ZtDHM5jg4Kbk/zY7V6izd4WTXIceQvAkTHFYDxY60vClRDpTT47hXFLa5oVuqNUGDIvtc3SEhQTnVYofbBhfM6Q9Gar7eOS+TmWo8UBKGbg6wvaVfAD72n/T8yvqxlm2n99eBxlUMp5zHvBrh3/794b3VneR2IY3TSnArjMoxDhih4sRSXRMt4aPi3TBdka3pWv2WtK8rfiIcMZuma+F4J4YP1RxRpfHncw8GbkKs9/N5tx9fojr6iRmVsA8AtCeiK+4921Vv3LcsFZUjf8IMBkUoQch182ENoD3oUmIIGUUarxvQhY2LLT3wilczFkQY9ySD+WyPaKz+mvnfc6DLOvSYWQzpC8b17zPoqr1JHk83OQAerzzxVevGG3yam/VzUlLgUOBaih1Yr6Y2mph4wsAlxR1FuEHd01hRNPjf61xxrxcSHJf3xdEz3BsJji5OD0Fw1cbOLMgUv6EGjJhQi1DcjTl58lO6g1GYyB9kqwcufgBHuDQ6A8DeObvMO9qtLJzfp1fw+ob7lxl9K16SZjnGv+L03sc1OMGiZ/eQAXNVnyNhkVPG4VJMYZOn2DW5JlcaXrgJRHtQd3IptA8PMzMYWu0jPqKp9HuhiUe/6zDyWCWd4eCeImP/Iy8rcO5KqnDE8u/5pMu2hhXnqsut39dpk58PfY6aFzS/CQs6uRn1l3VhTPsO8L8r6tC6TBr+YKJZ/EmKsK4j3SCub3P4kG4w8lJ0/fkktigAhColmYNwPB2aQTxo/a8fUgPSfVS8tunb1Dzim4+6o6ty1t0v4PswUG/QZ3ePtaC5qVdkhq+vvkAdTHbC8j2Bi1QbQihYdrcnomeoCx
 W/qgpW4n
 6dydPZwKSI8D4ghXCaNYxDndTbw9ikiBoRzt7e2qQV2JfGbNRqSlSfMLihiQR/fqTEthg3hf097bmUHeVYRdaH2HFJmNMfYyuI7sxMb5ciPBEdxhrWYXk/hjg4aATRyxczoOdhAWUUn6uz1Srrxi7R3KMkoZ0zAaWwr77PfRnhRXnrjRI06RWuorv3by2zMr7z+0BFd7a6y1jTgRS0nKG1UURrUcg11erE5je2pkhVXLpi81zRbLAJgrYeFvfL+yGnsIus6qYPjAqP8uQ1n/5Y8Ih1ywjHk+7H8NOwKlCaER/ph6QYgLDEfbY1Cc7n2E7WX6RfZ48+oOme0oCqUJrNUaihUJpEG99uzdX5t1mLH8sO3+4FcgGOPFSG72ZWXZ84DU2XrE8nXlPQHaY+anZjzcBBvLVp1uE3wQ3c3i/wCW7oXL99Nv3xHmyH5vOZBvZ9YPqF30IxGNz1JGyGNthMMGYFuGkxJyoESsEmE2DPzCTZVjUlPYctn6gsqbmVd8bGxE+IyMX8J7O+L1aCIM7a3Fwu88w0bJ6R0WcYu9/zsoE+MPwgX03Q81tksIj60Zw2BJgf2KbNQRxqZ8yDDWJoCI4mDWRxG8uHnwzW2+mfSeMb2U6pPTBtiSi+7VMbwOKeN90o/0EXpAswXU0PevCOxFKgbwe5OI2RAvjdp5xEomF5dFktN+bose3lUsnl4mRLnplpQXL4NEj1R1SVYU8NmstXMl0hOh5jETZJFsbRBj5zHfIqTc5UppGWU+pDLlz/oS3qqAYTP3LxfUOi8S77Hnf+GjOb2J8nzdr4L7GQqrsopvBIm5GltEfN8IQbesCK/sOeM1n4jYPDQhozM2LpTvDz0NndMcjVrby
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/memfd: empty freepgs bypasses ksft_skip and fails
  without hugetlb
- [Low] selftests/memfd: Fixes tag cites rename commit 8eecdd4d0402
--

commit 9e7187f302d2081515f1d463777c84bd7f3675ab
Author: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

> selftests/memfd: fail run_hugetlbfs_test.sh when a test fails
>
> The script runs memfd_test and the fuse test on hugetlbfs, puts the
> huge page count back and exits with the status of whatever ran last,
> so a test that failed or aborted was reported as passed. Exit with a
> failure when either test did.
>
> Fixes: 8eecdd4d0402 ("selftests: memfd: split regular and hugetlbfs tests=
")
> Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

[Severity: Low]
Commit 8eecdd4d0402 ("selftests: memfd: split regular and hugetlbfs tests")
only renamed run_tests.sh to run_hugetlbfs_test.sh and dropped the
non-hugetlbfs invocations.  Should the Fixes tag point to the commits that
introduced the unchecked hugetlbfs test runs instead?

  Fixes: 1f522a485660 ("selftests/memfd: add memfd_create hugetlbfs selftes=
t")
  Fixes: c5c63835e571 ("memfd-test: run fuse test on hugetlb backend memory=
")

> diff --git a/tools/testing/selftests/memfd/run_hugetlbfs_test.sh b/tools/=
testing/selftests/memfd/run_hugetlbfs_test.sh
> index fb633eeb02901..083bd72d9d414 100755
> --- a/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
> +++ b/tools/testing/selftests/memfd/run_hugetlbfs_test.sh
> @@ -57,8 +57,9 @@ fi
>  #
>  # Run the hugetlbfs test
>  #
> -./memfd_test hugetlbfs
> -./run_fuse_test.sh hugetlbfs
> +ret=3D0
> +./memfd_test hugetlbfs || ret=3D1
> +./run_fuse_test.sh hugetlbfs || ret=3D1
> =20
>  #
>  # Give back any huge pages allocated for the test
> @@ -66,3 +67,5 @@ fi
>  if [ -n "$nr_hugepgs" ]; then
>  	echo $nr_hugepgs > /proc/sys/vm/nr_hugepages
>  fi
> +
> +exit $ret

[Severity: Medium]
Can this turn a missing-hugetlb environment into a hard failure instead of
ksft_skip?

When CONFIG_HUGETLB_PAGE is disabled or hugepages_supported() is false,
/proc/meminfo omits HugePages_Free: and leaves freepgs empty.  The
earlier "if [ $freepgs -lt $hpages_test ]; then" omits the empty check,
so bash evaluates "[ -lt 8 ]" as false and bypasses "exit $ksft_skip".

Execution then falls through to memfd_test and run_fuse_test.sh, which
both abort when default_huge_page_size() returns 0, setting ret=3D1.  With
"exit $ret", the script now reports a failure instead of ksft_skip.
Adding a -z "$freepgs" check before -lt would keep it skipping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229042234.4184=
020-2-eva.kurchatova@virtuozzo.com?part=3D1

