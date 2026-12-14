Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E58EB606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8ih0Ne8
Received: by kanga.kvack.org (Postfix)
	id BF61A6B05B7; Mon, 14 Dec 2026 03:30:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA61D6B05B8; Mon, 14 Dec 2026 03:30:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABE956B05B9; Mon, 14 Dec 2026 03:30:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8CAFD6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:30:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2FAF4A8805
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:30:24 +0000 (UTC)
X-FDA: 85541916768.17.1EE29D2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 86C80100016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:30:22 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E8ih0Ne8;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237022;
	b=4fM2bm/KkLnQt+JoObVpWqrm2UxJsyS1dD6Jx2tG8U926cEMDNPV2f1j4DAKsyz/DItxkO
	nv5i/n6GBPV4AYfPI5C3uNxy/UoMhVqxDzDOlNXV8VaRyqjgA0KtsbkF1ZpNC5h8X5GlM/
	0ZeVJgAyUTr2OQIXcHKxN4MJ6IDsfdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237022;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vnfIRmMCms1kgkIXoud0oobpIUvlNZ/PDGYeTWiDA0o=;
	b=mx1h2zPVngK3rbWO9LrcjVg3s06xrWRpEQnPe92LkCkiPbPL0v2leUqcXlhJGhBaEYRqcg
	/ckp6H1z3ZkyqrAEtxxXuohqICMNvpMVzxymrv8aYs9Bi0GGCUTtmHKxO91F/a9y4X/nPJ
	vtYDxRKRKreht4trIc+nTiaTT+OApao=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E8ih0Ne8;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3B9B61EE2;
	Mon, 14 Dec 2026 08:30:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456AA1F00936;
	Mon, 14 Dec 2026 08:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237021;
	bh=vnfIRmMCms1kgkIXoud0oobpIUvlNZ/PDGYeTWiDA0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8ih0Ne8LeoUljTQ8sKpiRqWWTVGw+2g5SZsRIPCSL+2baABKxaXRvBiQ88Ceyhr2
	 WEgJ1WrLoAaQOH958Jsog1kUIJBo3zpPWkWnym6H99SNPl5JxeNPwi2+KBcVuX4gau
	 Ci4txHmFCtZF2jPuLdCJtz4btnedYmw4oL+qphRbpxOSSp/KvqtS2ihdQAqxSJu7uz
	 C7hv8+I2mzM1mN9Joaog1F26M2JaaLZAO76637XBlLYC11Nj9DkhADv4HPol2B4wSv
	 HjiMbuUcVzJ8NiomxZAWAOitXAvtkNKwYuQ+SSiyTgNqKK9snG3ylei1rW272G+O/K
	 nt106mtevopwQ==
Message-ID: <sashiko-outbox-268106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, "SeongJae Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, "Enze
 Li" <enze.li@linux.dev>, "Aveline Noir" <jm5905938@gmail.com>, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261214081643.3788770-3-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-3-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:30:20 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 86C80100016
X-Rspamd-Server: rspam03
X-Stat-Signature: ghre39d3cwk6s38wgz81afsknju1hrgm
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797237022-411541
X-HE-Meta: U2FsdGVkX1+sqMOz1cMgdXWJvcGS0zjkA4lV/Gk5GWFtbfAIMNpPYuouGHU2d0zRAi+I5waDq3It4Er/FjHK4taHVd4vMHSFlgK0Ey2e36CT8e6LZVenzD4z2gMcfayDnEdc+F3od6qZBBXfKFIPJZPM81EDe23wBV7c+mq3u0v3bPvEYfRQOKj/Q4fU0HK7mYbO9EEbC2cZPQkvKZlX2pVa4y64WRbh0robxcIFkCrxk6hwar9NTXiJq9lb8xCSorTl6PU00qYRtQZJUFgTUgyTLt/BwPTMB19znPuQs+zPhuFCViwgn3DxTdawrIAEFunRfByAeBgVPYE3druBssAwJpCdjyokL6S0rrwxFnU1NB95oZkPQr0BkHNUa5nZl/SnfLbJFgZqrFW3U1w4Gy3xj4ybymP4F1Suv07CCF5LuvcayN9Vi15Xg3KUJlEAVVBAx+HeuBeIuBYZiIEhootLuEu/bPphRG8hRnxeVoB+FE6t1wdtOpy1vJpe//F+zUeB3iZiBZPFTT3J+4dOeRiYud/0LRYROvrgV5LppnewQMLBGuQ6vHl34c3NPGwtkCuZRHsAT3Yhtt2EApilzsX9vBNJClgTDOQRusY24UWJ9NeneEcaK0nYo0R4HTPt5Bm9FESgcJuwogJyg2OKseLtNuyAUSPZ6lJjhjl3jGi+6IBBq3SeaSkt48ILeck9yy9Mqv53rCZIAu2nwJzEtHnbKHhuw8ZGdoIergWVWCcfxLq7jwJ1WTW8mpBXUU3MTp2+sJfUel0UU4cojblqRLw6T7AQC5Eg6b/Cee7j8sZ2BZ4lB6PHq11iNQpe5ycSphQimm5YKZZQQ8JpQUNV6Fwt7sJy+0boYKxofzAqvCyYo846i+ClblFWJwLOETS1kAESz0q9Pm/275qodnC4VhlQCkulaY4MC5icvTTKoi23JxczavrRnoViWKyZS26AtXE82BomjYPtHlJi0OP
 +Bvu2Kn0
 Mm+zkuhs6DqK8jbOHn/JvFwQarWWB7vGME7qWaCTPe4HJ0Z3VFBOyTfMtNoVuNUryLLF0hQkYoCIbSLfmODVbJ5KCwyeyUkvtVFi+cFbotpP22bwpoiHNvZ876+0euZis4acMBtdbFaD0BP9GYMYzPJ74RtCy6NAsQOLQwECfSa8TtcQOqiU4yajFdE0XaTYaoAEGJcaCfv+Wbs5SdrhwENWtjMwYTCUIxIMcJOqtZidLqlQzAOG5OFoYem0V3ZHjg+/Z/5kKPVHdQfHVYQdQxeVG4tOTY0QcJgNmycOH+HcGKwVDSDtLQ9Hs8QXiiSFMrZhOH/l3X8r+1JxyPo/RiIM2GhYnevO3DF0XTQNX62QrTC/K+ewC17Jjbq6lrngfHbEk9LBXf04KEm4mK8AIpRTlLnWJ5dTHTYgQB7h2L0HGobEoUCFmHcDFitaS6N2aJBTlyDtE982cR8CfBrpoO6JVs4ubQgLu1/48BIK+hIK8mZR8W2RzhVW9SwZK5icjYBUmzS0fZRKvtSHrE8gSqMTyPyzrRM48MD+hawROP4RTOf3lumGC754HtTmEREatTCcGrkmZiGXcLRLuepWxjtL4HSvYtqHS7CRXl7P4UgUlMDtilVebFCnVsJ5IF66l5DAY6YOrNRKOyXnMPTAf+EOkho918PBeX773uShgScNxwg6wXNygQSj9JBxY6Jr+gZHyvqKABXHOQt7Sggze85/nXSIOj2G7lNpzE7lIg4TP72/kR/3VBG1QNXDfSwKgWClCog3OFjm5AKY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: score overflow and 32-bit truncation in
  damon_get_intervals_score()
--

commit 7132fc4a565b450e68efb81283fc00139a132444
Author: liujinlong <liujinlong@kylinos.cn>

mm/damon/core: fix 32-bit overflow in intervals score

This commit changes damon_get_intervals_score() to accumulate region
access events in u64 and compute target_access_events and the returned
score using div64_u64_rem() and div64_u64().

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index dc0d62ee7c05d..b476b56bd49de 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2815,20 +2815,29 @@ static unsigned long damon_get_intervals_score(st=
ruct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events =3D 0, access_events =3D 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events =3D 0, access_events =3D 0;
> +	u64 target_access_events, score, quotient, remainder;
>  	unsigned long goal_bp =3D c->attrs.intervals_goal.access_bp;

[ ... ]

>  	target_access_events =3D target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	score =3D div64_u64_rem(access_events, target_access_events,
> +			      &remainder);
> +	quotient =3D div64_u64_rem(remainder * 100, target_access_events,
> +				 &remainder);
> +	return score * 10000 + quotient * 100 +
> +		div64_u64(remainder * 100, target_access_events);
>  }

[Severity: Medium]
Can the return expression overflow u64 in score * 10000 or truncate when
narrowed to 32-bit unsigned long?

When intervals_goal.access_bp is 0 (the sysfs default, accepted by
damon_valid_intervals_goal()), target_access_events is clamped to 1 and
score equals access_events.  On 32-bit systems, a 256 MiB region accessed
once makes score * 10000 wrap to 0 when narrowed to unsigned long.

damon_get_intervals_adaptation_bp() passes this score to
damon_feed_loop_next_input(), which saturates at score >=3D 20000 to halve
sample_interval.  When truncation wraps the score below 20000, the loop
increases sample_interval instead of decreasing it.

On 64-bit systems, score * 10000 also overflows u64 when
target_access_events is 1 and access_events exceeds U64_MAX / 10000.

Returning 20000 early once score >=3D 2 avoids both the 32-bit truncation
and the 64-bit overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081643.3788=
770-1-liujinlong176@163.com?part=3D2

