Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B725E606A33A
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eywfMykr
Received: by kanga.kvack.org (Postfix)
	id 487886B05B1; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43AC86B05BD; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DF436B05BE; Tue, 15 Dec 2026 05:43:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A29476B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:43:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 31387C0E7C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:43:33 +0000 (UTC)
X-FDA: 85545881106.03.9F47038
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 84D978000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:43:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eywfMykr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331411;
	b=qTF8KRPWSU1wMU+l/eWfevhU1XKtinEKdeE2Spe/GuRAnneqbQ9/ASZfUfh5QEYW03oSDw
	3ndWW/8hL6WOSCc5OHVJL4DjmXg1PH97nE/kHmpKvo6lwk2jpdoEI3XnCL7bLWp4RTdXS1
	uPTznBUSeSBwjnYmXbT28a6xoFV5lCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331411;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HtPlaeal6IwP7ixQCHMmdw9/lpRQsD63tHif8Ttjlww=;
	b=siyJZ6Y9AzEaLVM1yLBnuvW4ViiAaJ7EWRUXTXjR+6DL9kukJtyglTnqHbf/XLIo7jgtJk
	DHBfFpX1KUqZwr54JRwkkmR6tfbaqB7BxIznbzyPNtz9dqRviO6wnRzdMbsTdCNrnQsZh+
	f1U7YHLT9xW9xZuCC91giGMmJI3N70c=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eywfMykr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D329C41255;
	Tue, 15 Dec 2026 10:43:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6721F01565;
	Tue, 15 Dec 2026 10:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331410;
	bh=HtPlaeal6IwP7ixQCHMmdw9/lpRQsD63tHif8Ttjlww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eywfMykr+XFQPVKx9uOd2lgZrnkvzT5Hz4VrlXL5o1S/T0T5263I8cdv6EzeKn64j
	 zlIHSsj5ma/wy/5NbvfFO1QfCgwMUf/B2SClBtMnLXGPI8GZQ/0D4hR9LdBWjZUarf
	 Hx4HdDNkJbz3G6vRvMlqbE+mryUGagsMMpuNwYLsKQBPKKqUYzaG4ploNI7cgiwxW+
	 d9PtAtFlggs1gSD1JDMRZH5HkKoabmObwQ6XJylDnL71jG7psucNJ1Zug7RtjXPzd3
	 9bZSmjhLeL9Xg1wWd/qstX/hWm8x7wnjhkXz/pO25kiuKwyfcrlJFOJ8Gg/FaippxV
	 GjgVqP8FswE6g==
Message-ID: <sashiko-outbox-270412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] selftests/ksm: consolidate ksm_stat readers into
 ksm_get_self_stat()
Reply-To: sashiko-reviews@lists.linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev, david@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261214104249.403873-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
 <20261214104249.403873-1-xu.xin@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:43:30 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 84D978000F
X-Stat-Signature: 8uo9eynkhpodxw7g3mtfk8xy5w7j6hyz
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797331411-413565
X-HE-Meta: U2FsdGVkX19WsSqxah5PzYpyGn3kkVFeJWDFPzn5/Mc9KSwguD2tn8xuFa8epK0UskVuigDD6nkk6OPNMRYmIcmqF1owG8G+vaFQOnPIn7wvXu/PLZm0ENgVEP/T7b5p2+UfGvx4fnvb8OX8+5b5WN42cfC+kVlEQZ1w05e31gXMdE10igZgxT6wDki1QWX+WqufWLbldW6VG/cKWaaB7fytdRCU3jcl4j5/MM8rVh0CqkkrW/xRt+rIkz63AwXF/Vn+ncxv4uEp19h/Inhz3faNtRP4e5DqPt/gBDvulliOjEwon6BSzj5tVJoKXP+U30LB2CSGQD1fUXkDDob6EUPabgBwsYV0TFaFfHn6pcl+yb8BFhKVg/InZN5GXPO7pS4p7+mgg6F9guCd7es6ZXiuCoa/ewaPmHgNaIAiH2pAoiqLY+Vn9m9o3JGoxdUs9rEskHA/5r8OO+jQ5OoPaGCZGR1smR7cVMDSuB/0HYtx3VtBLZr6egcG7+hq9QFOXEsDDgyfN0Rcm2P59VRqLyTCSoDwfQ6rC9aDpszDRXiC6uBVMw8ruDFZDkXx00PIP9PIvPhiiieZ6FQnTvt7vnmd3QAY58vK1prf2OAIXZd6XY1/Jrkv50kM0fzcNMWTprqlREBRtZ1xGNromNxDCHoEv/mhJcu7TonxWfIXOD2A0EsmS3QCkDQukoKXPQaSiRaVybW+zhGcsCB2aOz+oGdF/wW1ytF6VP8pYGlrgcGbUgT871x5agLXA9wEvsUbHB7wEyxrVLT12krNx2cxkVWmDULuulZPy1A90dh5VB0HHo1i4JsXGP5qedzD6qXC8Cx6KlKb1ekPE3tBa8ROUf090KW/12g/BBOyDVtgMi5/MBjytLnMVElwrkoa7gYCuynVI/Irej1qjE8rLkWXFNRxo9Y+bL3PhvQn7GY19sPL1p6u0vb+yknKBfannhvTARUjr+VWOkQ4IqwYY/f
 m5dWD1VH
 pmlY5bs72Rl8VF8b9GFwQc5eDyrUiih9bWDub2YNvmqk6Zqhwyh7NgwfAfzdAs99GunZV63BiOFq+Y69SlQg0oiqqhLuQrQIbDGKjdGWeaI+/2bdz7gUL2rHpI0B82jiA19CPT2bSMJ7ANzYRu4HjRBY5jU6Lg6k/fUYlLa56j/zVrTI5bijQPbhzk3iHfZjfPHGQZ2AuDDvGgAA1vZNc9vZ4VzA/XrkG7Q1+cWtWxECGiLLJ8ps6uimvkptOtbdqv6FPyEGDALjcKiIe+/D1Xm84qxb+BZFIfVYX4ikRE71paC5VgJR95zs34WcynpKoBRl+D92pKWzVbrlN9jMCmYRVaKx3Fpluy6N5OFuBdFKwmoieX5bA7SEzRucv5ffRXVf+5GHSTzgD36go6ZJ4d5vz8cpO5EM4H/nu8KNUYuq4hwLhxP9R3pxuBDct2kK9qq5kFOjzZ8D+GcLRo44JbV+j5tnErFOh2uZOmB7f63uxbWd6Ys0TGY+c0VcwJHMqLP6ZGq2nja4Uy7rX6hJ8sDpPh+IjAVbQPwPCLfkRoG8UtUeAj09SLMjEOT2wQcDa7wlunU3toAs3WAM2fAcd25IchZzY8BwDxMH4icIsxDVvsCJp9MNRiA8fscQjKC/UNeMi156qdPNGj6F5Zq3e9YF9HbzGQ1g86HsLSVrSLTf250jkATKDb6ByabRLzxVIDCaN40bzCHwqHYKMa//RT9zlM2tsMjr1RtjrTnAxeyvcUGfdonknBastUZpZgFeuKLqjMzVN8456dt8UQK7tqpUU9zOzt4/plN7T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/mm: ksm_get_self_stat() returns 0 instead of error
  on missing key
--

commit 8dd9fa2a054638e3e2c2edb0f15d0ceef88a41a9
Author: Xu Xin (vivo) <xu.xin@linux.dev>

selftests/ksm: consolidate ksm_stat readers into ksm_get_self_stat()

This commit consolidates ksm_get_self_zero_pages() and
ksm_get_self_merging_pages() into a single ksm_get_self_stat() helper that
parses /proc/self/ksm_stat, and updates ksm_functional_tests.c to use it.

> diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftes=
ts/mm/vm_util.c
> index 8b245fb657805..daf831e3b75fa 100644
> --- a/tools/testing/selftests/mm/vm_util.c
> +++ b/tools/testing/selftests/mm/vm_util.c

[ ... ]

> @@ -982,34 +996,12 @@ long ksm_get_self_zero_pages(void)
> =20
>  	buf[read_size] =3D 0;
> =20
> -	substr_ksm_zero =3D strstr(buf, "ksm_zero_pages");
> -	if (!substr_ksm_zero)
> +	substr =3D strstr(buf, key);
> +	if (!substr)
>  		return 0;

[Severity: Medium]
Should ksm_get_self_stat() return -ENOENT instead of 0 when key is absent
from /proc/self/ksm_stat?

On v6.1-v6.3 kernels, /proc/self/ksm_stat only prints ksm_rmap_items
(ksm_merging_pages was added in v6.4 and ksm_zero_pages in v6.5).  Since
ksm_get_self_stat() returns 0 for a missing key, callers checking < 0 like
init_global_file_handles() do not skip and the tests fail instead.

proc_pid_ksm_stat() prints every supported counter even when its value is
0, so a missing key is never a valid zero count.  Also, v5.19-v6.0 kernels
lack /proc/self/ksm_stat, so the suite now skips there instead of running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103817.4023=
52-1-xu.xin@linux.dev?part=3D5

