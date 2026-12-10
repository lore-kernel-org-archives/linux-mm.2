Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 934DE606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEO1HTtd
Received: by kanga.kvack.org (Postfix)
	id 9A74F6B0612; Wed,  9 Dec 2026 21:05:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 957FD6B0613; Wed,  9 Dec 2026 21:05:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86D956B0614; Wed,  9 Dec 2026 21:05:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 62B0D6B0612
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:05:03 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CBDECA81BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:05:02 +0000 (UTC)
X-FDA: 85526430444.17.5F639C2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 227532000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:05:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QEO1HTtd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868301;
	b=G7NK5GnivBZS+RIXzoYtm6Okxns/wsGagp9t2jjV6llNyoDDhEp9hNJ32dXPykjjNJ06MC
	mQRjIHXCIFpIakIVN9J2ynjuVme9Y38421ZyvIyFTeO6RrR7eIJQnf8/GP0m19X4Qa/WsX
	+6QfFHxc/df9rLHarp4fo62qne5QQJ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868301;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lygkBXkFANyoIyQfQTWWHVodt8nssMgjtR9EdU7lSj8=;
	b=pqVrd9G6FgPcaTroGy1s8Y+mXv/4sbxFv6e1HMjh0Cq75kORJ0EJW+ghG77NQiwsTAopde
	M/x0+bYnL0119E+qkV75kP/C4CkxR3/ddDgfTY9iDk6XVaAFLsREzHwKT1ZMvPuQgL60zD
	qRrKcDUKSuIs+edkUw8gQ3kxK1vS5Es=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QEO1HTtd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 62D3D44699;
	Thu, 10 Dec 2026 02:04:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C601F0092B;
	Thu, 10 Dec 2026 02:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868299;
	bh=lygkBXkFANyoIyQfQTWWHVodt8nssMgjtR9EdU7lSj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QEO1HTtdR8pzAEYwkdXtwGkJCKDHzYGLVXez1qm7H7jpK2gQZu0c315iTRduuGqBc
	 ZfbP3D/na6Z4zOfydTeyHXYvm6Ea0cLfBqj8O7W/bQcsbqQC5ZXpRxMnfRkgdC0d6+
	 ksYlACegoZG5rdKqyF91Shkmm7Ax6wFxSGYjtFWemqqDU4xfWMf+RoagZG/TcXgbjm
	 Mmt7PR8FpcXl8+MYia8g2pfKNoXwvnUOez+Go3H9B7pTJnL8jwwzRzOHMfoAc1vHCG
	 +FDdkL+jrraS+rrU8r27ArtJZjYKy+W45ueWAF2rqlUa4OpgUuiKroDsx977xadgJZ
	 8IS2GkV+WICow==
Message-ID: <sashiko-outbox-259978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] damon/core: fix 32-bit overflow in age and
 intervals score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261210015604.1486685-2-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
 <20261210015604.1486685-2-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:04:58 +0000
X-Stat-Signature: fdy1zp9pse1xo4h4i3z9n9xhemnawbib
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 227532000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796868300-3673
X-HE-Meta: U2FsdGVkX19MQBBw2TIF/5ZH7PFAYok7XbK3RzXUY6j5jcsAAaEa+zSkrnoKn6mWz8+mnAqc7I4HKkhOuDuKQfLPF8I0Pry77QppLzYk/7YUHCZPExaaxW603WKHMWX+xzbsK1pb/RxjqEufYOJw2Ux0jLGbALw/G82oUJy31uIJQYDKI1CsNKTTiDRKhrEXLDgrchMOGxvlmonkNfiNim8XVppJ86lXeSC1CH9wt6Q2nO8z9lNwiuTLkqdNkhOQ3HHRuPN75d5hy9Edt5yHLg3nNEHeTmKIYGTPEvGknuXTtri0uJqTWhjxMNbTvQl6rSde0w/MQ2us5OxDE03+ULoN7RyrOQw8haofuURMP++nFYvuSeCUzwQ+8ukfo0v0fQLfynbCHtauN4hDv75ap7JFcRqsXs1w/CAy9S3wU3Pof2xH4bZj0HppRRrzCTZuQuclI0rbbX6SmiYnR/gMQZaVS+1afcbjk2ryDmG7+/zt/vaBPEAHTMaT2QSvLp28na6slzwvYoLb/QDRX/3ePWZ9dW+FMkjo61Z9qyUvCj4XynLyjTjF4uPCZAg1G7qLmy+TqXIeZjaGYnO3h2LXnalqt+puTH4z4ZH8Un4w39GVTh/4ZPItkRCzkCH+YSRycXv5+tBerkbxq6STZNItusv1JpRr0A2B3VUHMLoko3D0pQ4jKjc7ypjRuxFSA/+YTZvDZJep6ygnP4wXbP5jDZOteqe9lHaEMuFOgsHahIeJPspqj1Mo65IU89TY1O3OYD5WHvreaq/fIhpObQoGzT58HtjAVqzQpI8WSqzt9+C8gsy0C1aR4r9MaRwmhdxF61GZrZQDBhwsv5L+KqViUQvqCTpmJLj4afoPfVLCwAsLC5ADwDoLJ14xmJ68IFdCc7QqvJvZxFcPXM3WWOagadVUENmoEZpPa82IHW1pbNy0ayJarKqGTKpZ+m4IRgeVxnwtxJzupyIKfouKutB
 zS7mvUjy
 J7nGNpwTu1Xbd/0swQEZamFiUKgUj+fCWCXSAJs0jF7QbXDUGgsz8XE5dKZmrd1qTNG4fVRqpuwqTj2fo3E5B1J8QdkQ74zzvAmsGWCqjuH1a0WzdZa959FVZqvzjnAfBvH1znm1APSnfO5iXWnc/GEtdln/oomR510IJUzhm2uwLaSQAHGVkvkdhAVfo9DcFRhJrV0Ytxq7TeTzBtx6qnXu9tAFZXy5MzcfXu2f43UyjJGzmkNa6mo/4HsXnDT/xPZJ/aDy0eWMaibtjkH7YBInYneG1sZwgqVBxrs+LoIXqHLY6cnbiMyLHFdXgTPw72YkLkJktIDgvpnRoPeSApe/l5Fyc/rGY6PFnhD4UzFsU7q2EcZJmMnDLGiwLcj0b5vtov3llUpkzdfKhlr4qL4ZPmcygd+0Ops5/RVExc4/VJBQ2vncHm3dwmEW9HUaChkG8mjjHMmmpTkVEopwqJsyJsEEV8tiqERQpmBgi+R06br1zifgSHWNJNLWppuCDAcwm3Fxrtx6XBgyFX1HRbfRHew8YjGIrefyxitRV+75ZrLYEGhefnFdOpvIr5ZugKh5T6SbNMqFF/YWKP2dTpRsHCqoMh8yyhTkd0mxPQVgFM4GWYRDAGGU28a96GXhm3TAC4HeRTtsWXMh6umkFB4gzFp/k2i8Xry2JcL0dbqqVcOvVH0sNKpIvWQp5QmCgpM8f1NChWsU0Xm8oGmidpCdIIcoLUy2WFcuY6ValsgJ9+hkFHkB3zcOJ7/XRuGJbNHHjezOFtGyZPws=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/damon: 64-bit division in damon_get_intervals_score() breaks
  32-bit link
--

commit 6b27de2148ceae8890c15d8aa56e4f50eb1d523d
Author: liujinlong <liujinlong@kylinos.cn>

damon/core: fix 32-bit overflow in age and intervals score

This commit widens the intermediate calculations in
damon_age_for_new_attrs() and damon_get_intervals_score() to u64 to
avoid 32-bit unsigned long overflows.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c330..f02b988b0845e 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2379,15 +2380,16 @@ static unsigned long damon_get_intervals_score(st=
ruct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events =3D 0, access_events =3D 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events =3D 0, access_events =3D 0;
> +	u64 target_access_events;
>  	unsigned long goal_bp =3D c->attrs.intervals_goal.access_bp;
> =20
>  	damon_for_each_target(t, c) {
>  		damon_for_each_region(r, t) {
>  			sz_region =3D damon_sz_region(r);
> -			max_access_events +=3D sz_region * c->attrs.aggr_samples;
> -			access_events +=3D sz_region * r->nr_accesses;
> +			max_access_events +=3D (u64)sz_region * c->attrs.aggr_samples;
> +			access_events +=3D (u64)sz_region * r->nr_accesses;
>  		}
>  	}
>  	target_access_events =3D max_access_events * goal_bp / 10000;

[Severity: High]
Does widening these variables to u64 break linking on 32-bit kernels?

The division by 10000 above now operates on a u64 dividend, and just
below this hunk mult_frac(access_events, 10000, target_access_events)
expands to raw 64-bit / and % operators in include/linux/math.h.

On 32-bit builds with CONFIG_DAMON=3Dy, this emits undefined references to
__udivdi3, __umoddi3, or __aeabi_uldivmod and fails the link.  Both
divisions need math64.h helpers such as div_u64() and
mul_u64_u64_div_u64().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210015604.1486=
685-1-liujinlong176@163.com?part=3D1

