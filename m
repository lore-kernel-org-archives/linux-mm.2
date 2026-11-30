Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7B70606A692
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqFNtxO6
Received: by kanga.kvack.org (Postfix)
	id B82DB6B05B8; Mon, 30 Nov 2026 10:32:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5A726B05B9; Mon, 30 Nov 2026 10:32:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A71606B05BA; Mon, 30 Nov 2026 10:32:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8CBBD6B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:32:53 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 28444C0AF9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:32:53 +0000 (UTC)
X-FDA: 85492178226.11.4197ADE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7BEA240008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:32:51 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aqFNtxO6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052771;
	b=WmaSULrBrQSQtNRw7dpNFf4Z9khd4Myk/LxbeKNu3w/+jnlXBpOXNxLpKVN948jBF9tBRv
	xolv9ktqw4DPDVaJkPtET/xmfWzWNiC6W3WPpJE9hsv41ZyoFWN9DQhf+7OfyLs7WIIFE6
	mVP+sepK8diwj9NwA6wXlKu9qmPQ+SE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052771;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lt+LgT283Xz+6cP+Vx/30utpPjlEYcNqoGnUcEvY5Z8=;
	b=Yd7nJb7iMcGm/Qe3eugQJuV+T5mFVdF4bcI1+nZxez2zdE/K8aeD2Pc0O7DztpEF/xszjR
	pzJyIfpLRx6v4X3ad0PBHdyAMxQcCcSY0aoiIdL7fG1oxjloNa5nP8O9UMUYUXuntLCh9X
	NaCgwWG2Tua6WAIIZ7lFFZMUEGMApe4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aqFNtxO6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0877D613EF;
	Mon, 30 Nov 2026 15:32:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7D71F00897;
	Mon, 30 Nov 2026 15:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052770;
	bh=Lt+LgT283Xz+6cP+Vx/30utpPjlEYcNqoGnUcEvY5Z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aqFNtxO62Go1ndsFctUR3aGMlxqXg5vHQ8bfR7nWpt05usU7pF9xFwUwtw5ZGvnAl
	 Ct8hd1VbwKLHKu6h6x9qhYvA4WqVAcjb/H575fDcjdEpmIbIWRfew4SdtBFw8YCckq
	 0JxU+n+GZMHGxgN/yicWnhWwbbtEe7/MgvqbUYPtRIm3sG9DDDtAHRvrOh4IxvW8/X
	 8ylF6Cv7ArM6U6HTmk0D/OzBCVWUvgXDSxgBRi7nxczrrVDlK/caStJCHj+xNimjbd
	 cxS5otXxBjuwp3+3A/pBeTrJEbAJGPqfD/f9Vo3Z2EJ+8RUY8MYtZl9h4dEpTl4kAK
	 UuE/5xqtpLwXA==
Message-ID: <sashiko-outbox-241501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] Revert "mm/damon/tests/core-kunit: test the
 size charged for a filter-trimmed region"
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Brendan Higgins" <brendan.higgins@linux.dev>, "David
 Gow" <davidgow@davidgow.net>, damon@lists.linux.dev, kunit-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261130152242.90137-2-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
 <20261130152242.90137-2-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:32:49 +0000
X-Stat-Signature: uzokqdfd3dp5qwd7tge18s5kbrwi5kyr
X-Rspamd-Queue-Id: 7BEA240008
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796052771-497643
X-HE-Meta: U2FsdGVkX18l9fiQ8Cy+4eh2LuEcAVS2GV0ZbfmoWiLpL0hc/Zs9OfCuw1wC1CclZEHTydzA7Jnb4R+CqQs3eJLmTfoP0Uxji1w82tNdNPOx8xPz6w6qDo0/0dRsP7FkrTbJDGk7LEJulgl8RIaBLfuGO+7mWGh5ffSW/yDkeWkRZ6pZ9EZR3z30sgvxjIyHP+CxneYgJ9sXB0IZSMIJlVuXsg7OxhNUe9tXhbi9x7WUkZweTk/43Hf25Dolocxa4rNvnRbK/hgSgtsn9ii/h4xTBKSg0/NU/Sv5SbsXCIz26LZCeh1wl6Jfgqy+Y83l0KMwbE/EYeGi/3/QwPjo94AVhN2AiwQn4xdZR2pPMQ62O1AXj7K34XTcIJdlueCNAGoM0rD9ISmTriPROnwmV+Qk3jLUTsujkLi/UbMtMpUVIUFdoWlzeWxarEGPdeD5rL4zB/xojuVtOWG/rvsZBfMkLlOnX1oO2wsORiKUzHGU/EefBVvK0sxJNCCEijQkWBzUgPp05XYxJuP+7Mzw/01WvNMrqhRbrIq1P6b2S3TFNwipMaWUV7YCvnCkg/9KvElj7TV042scq37SLAtszz+OVEwUUhyrw9uUeODatJKI2BTeTpGXU2n4Uhfxw4c2UF0yW7XRk9xzpKamvg4yt90qO6e+/fBQRQibZTTpBzvGVMOI7qlPA0NI0TCHOS2R25QgtN+a0LMXLsHlOtmJXxLy1xHkbViaAkAQP+CCoihcjfx8ilyR8R3ghtEX4T3XWQnQXa2OteZ4TMh9ckGFPrP+UlXdnKX9BApJ0zuF/MzNddUqKi4465Q28YkFJA+7Z7e0cwR8Mrd8Gy6IACQS5jpPxONSQXbeLKQM/43f1nVzM6fRt3xPiCX9uEGru5x7eJJ2WOboC600ctoT5gQhMH5L57iC9yTq451+YwYOdvNcy9ouFlHwe7qYMkS/jfoROXC+9KmuVQyeHgAEIOJ
 4RZfEPTu
 THfTiaWiEaqcE47hKiIchNl4dwEFacNTLI5Z8MN5mfW2Fa61t0ygmSbK2USUDSZz5EwkKas6qswL1XT3tY36OF8myCxry5WcMd9dnH8TV/qSH6rutv2mCVQwvhu5cT+fsjfO8UsTQpfdqQuOjIi/gpxFQaLlQZliTnwCZpDO/XGpWRcQHGRQ7LUIDhigNHfNn3fAWFGWTkPI0Na7VKmy8j0+LLIKqdQutUS3/NDBztllWPw5oOzOj6WEO0NiKRoaj3MeH1n1lpE+nkXA2JADmhRcPCafZpwNGGRfk8Weijq1d1wG4tnJsqyO+XNemrXp8qISreJz+p/QsJH2XFd9XUNke9JAsUnHbgexb/F1mt8pDXRi++uLEjOvfZEKBlrVJPVEkiU9Xa1spu75YW0FlAwcGYOWQ/SuTv6ojRtW1Ffa2cl3u8VBubLVefEbsCKn8ql7a3HNKnKE5c2qQbda7EhCbRjYVvsigEAPRBPc2Gl6GXncwUgJiY+2jAP0fCGryrnfIB67NnpqO0qfwqUBAjroG9vzjyChenAv/3cSdO7L+V8jS0aoos8fmYrFGJQ5kINuaagznV36luErtAZkNVEEH34+Ovksgde4oWZ8jnL/Huzfegc9jzGbfL35TZHqVtRu8N1i0AEiEQwJR/3JVhKmeVUY3sks2cLbIwVobohtAIbRl/DA0oD/TCP6pFJKjpwotycMa6Dr5C9k2hWccNcpopK3GfxKpNijNVOEVKFhcuZAnSuI0ZeaJZY3RO2lV+nZQfP5gYERW/mQS8MwnBxd8nEYSGxqpliYoHeRtB7qn7PWTCAvrc3/+hQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: revert removes quota KUnit test
  damos_test_apply_scheme_quota_sz()
--

commit 4862262ff70f1be1e1a5ee23327f2295ebc0c57d
Author: SJ Park <sj@kernel.org>

Revert "mm/damon/tests/core-kunit: test the size charged for a filter-trimm=
ed region"

This commit reverts 1c3352282063 ("mm/damon/tests/core-kunit: test the size
charged for a filter-trimmed region"), removing its KUnit test cases from
mm/damon/tests/core-kunit.h.

> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index 73c3bd6a96125..5244ac0ffc285 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h

[ ... ]

> @@ -2780,9 +2467,6 @@ static struct kunit_case damon_test_cases[] =3D {
>  	KUNIT_CASE(damos_test_age_ms_filter_is_core),
>  	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
>  	KUNIT_CASE(damos_test_filter_out),
> -	KUNIT_CASE(damos_test_apply_scheme_filtered_sz),
> -	KUNIT_CASE(damos_test_apply_scheme_filter_sz_unchanged),
> -	KUNIT_CASE(damos_test_apply_scheme_quota_sz),

[Severity: Low]
Does reverting 1c3352282063 ("mm/damon/tests/core-kunit: test the size
charged for a filter-trimmed region") in full also drop
damos_test_apply_scheme_quota_sz(), which does not test core filters?

The commit message says 1c3352282063 ("mm/damon/tests/core-kunit: test
the size charged for a filter-trimmed region") added two tests that
duplicate damos_test_filter_out(), but it added three.  The third test,
damos_test_apply_scheme_quota_sz(), uses no filters and instead tests
damos_apply_scheme() when c->ops.apply_scheme is NULL, when quota.esz
splits a region, and when the remaining quota is smaller than a region,
none of which damos_test_filter_out() covers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130152242.9013=
7-1-sj@kernel.org?part=3D1

