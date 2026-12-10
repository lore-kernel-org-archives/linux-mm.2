Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7F6B606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3vUxfKy
Received: by kanga.kvack.org (Postfix)
	id F12576B05B9; Wed,  9 Dec 2026 22:07:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC2D46B065B; Wed,  9 Dec 2026 22:07:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD98F6B065D; Wed,  9 Dec 2026 22:07:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C30446B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:07:17 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 436FF160618
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:07:17 +0000 (UTC)
X-FDA: 85526587314.26.4F6E82C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8472AC0015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:07:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L3vUxfKy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796872035;
	b=75+OCyqPyltywptaThJv2XBAKv6tc62STx965ajo1EcJQt2zBvrntyBH4Tc2qZWatMmNYM
	FfjrGGEHjyTfN+HtrKpqkCkU5WG7un9ocrZOoMIdHmPREw69Pau2LFUPeJ45Gen3qdcKQN
	ZJlScOgRJDZLGYmG0S7hKhYdw1cxzz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796872035;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uxuE+1hKIEUzpTg+33+IemfNcCOPNBnf+rj18tZSXcM=;
	b=XKuHmRVP7kK0TyyyXlDIvCMam9J+g3cHKiXN/raw0WrZnyFJVJuSWW0xrN9zi16XNlUWF4
	Lo5RNS5gBTSi8tetqBqkR8b9QWQNYeCkwtrcEslmw9O9MC0FsRKn7UBoDx6B/Qmj6ee6pG
	yw0aXB6qsi6zqAETHTGHVYKssuEVD+8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L3vUxfKy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F563435AB;
	Thu, 10 Dec 2026 03:07:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0519F1F0092B;
	Thu, 10 Dec 2026 03:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872034;
	bh=uxuE+1hKIEUzpTg+33+IemfNcCOPNBnf+rj18tZSXcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L3vUxfKyV4W10siOehIdSvaAmhFlrCkN9pVsUqF0QKhyJRKGxAeAvtD+bXQvbPhwU
	 l45fERigKce+jLfJQB6XWj3OIuNhcn+a9n54xDBCTO95rLJZqeAILcFWCJ4upSbpj0
	 Tmq6kn1/ny2zxW/Vig5Od9MTj9g9v1svR8rtCz7rp+Whetbqe6VJaiCqRSLXNZzfAl
	 eMP/3X24vi3gIAunGnVP6qpm35lCMAYYqRt/d2E3z6V1pKzkEo7sBWTluTDAOTgWAK
	 mfnlz2DRt6c3EyuHjUSJWaj3QVzW9tWFCebu8JxZkJ0WGha0MosV2sB5fiPgHwnAYM
	 cnJAdordI+Xyg==
Message-ID: <sashiko-outbox-260024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] damon/core: fix 32-bit overflow in age and
 intervals score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261210024934.1501204-2-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
 <20261210024934.1501204-2-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:07:13 +0000
X-Stat-Signature: 8tuzcfbku5bdgqu5ay96imc491dmhq3c
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8472AC0015
X-HE-Tag: 1796872035-448208
X-HE-Meta: U2FsdGVkX19xvWqAm5S4Ytk3dOzk5yot2sZFa82Ct3+DAFHGMrsUXiOvnGn4Ceenni/2ETY+r3qp4WwJLasMlFc/wnmPgQGJp9gZ0OzPV9W20tZ2koA6rO83kFEpeps8zmU8GqfJYSPmXClj2MI9aD3mEzjvG+LVkuN2GtV8bltOqkkoZXaAQZYkoIPuQUdBCLWQLrmuInL1tcct8iGsRTvWOQXMhcF0PzpQQKtwBV/shnPqjZLoneJg9sh0Np8E3u8wpcAfVffy73O8hmxNrOorTxkvFvYWVcm03de26VNr8yNeT27LaGEFrVeP2RiDOlDt0Id2a3bMkGVoAFmyiUbFHF5Fh7X/d9ujz7QnYGYQuzNYe2o83QE4k8gFk2Cmru3Qeq23SCXa+RqWBVG+EVRva4NI0rTj7SvmMNFLgS+G5SVS+ObVml2/DO7fiHyzvTFiK50tSw1MYaBKDC9mGvPPDce4WQcw1NCbXoNkbSoW2EwN2X3uXvjWDcro36mYJ73R7CDNdsFn8JnAAvVY76GCn07VKW2vf/aeY0fW07kdh/UznAxg4RwH5eHc+yiVJeX75nz60byqIYzO41/S3rNoScRhUa0h8aYMFDDicPSiSWLHSFldk5bQ4x2YC0TjuT9djU62OgIymJkqdUhwWaEezOTaY+Sijzduz/nOW7lp2+glRxEMVWbN0bPG7ZaCgMFU14Ry7bPXARjpn42Vej7ym/EKOT+gVo1YksYvLQFVT9PKcRgZzcf8Q2YZhnkICTBwXqtrV6pbvuPnXqouuMCmNWRtwArM2EnSyZMMATdwjkGv43av3tExauIg5DMwacFzBcwuxGWOoTJlekWIk28lS2EGCO7u7uCYiF1P4yfdDdK6+1A/jdJ5NQ7xJ55lx1XZnLhrIfIqCM4eLMYgPFA4BqwJOV4FENFFHwRLPKAFFJLD25kZRlvJHPyhTVdG+rIb52DQUQ7eOVVh3oD
 dKgSIq9S
 keuJPgxDz0bnwdr+8qovIp/0cq0Kg93ofewwoZ+bIFTUb+6znuuimA13FvZqnOCGECsB+MKw/WZBMikVDZ2WScjpnIaPvNC5zn+1DGRI+Vz9hVqNOWjFZMX8Ho0tu3iuKeEMXBMsWieiaZpqwIiJpKKbgchoCo6R7lkFXoZtEmOebDEkxTJrU/Oq6ALozTTZjbcvWK/TUulYPzp2aSa216B+sNERJ802QgMfh+O1lRiPjtEEfkXoF688uarg0VMbOl4l/WpZvobDxjzZFAkpwJlYG5e0Ul4IQJWepVC1JmGjjnUWSF1mnVQ/CHduTHyHW12R7VfmODKsZawolaQXYj0cgmLRiuAGajx6DgVP/Fm+njqrvDiB5kZTi3RLn+XUDJOpB7nvB1xq25kSQmGxx2mWJhIPV8zNyotdOVIj1oF0Xcj99uwQ9Y4U0fQOBM7GPia1844ffAdWFDW8OpqjcTAeP6XZs93l9yGSAt4OGU9sOpuh3SlDLo/pY85Fz4arxLFOpf7PX+gPTTZqOqmleW8W4RYWGR0RNoyysQPrugDC+8jeXl11/kDOU2cueZSCD6PEfmeu9/oSVygPJtQZfGf08jidufgd2leZbf3cqYSyPZKcyZY8tr0lnRho913edmR89aN8Q+ApuynWspgZ99qz4KivyDiJbYSiiVd775wGC101xcbNmBcEjYuR48J/6Vm20cHYzJfMn/3OqpXMqp4JHOoigJuXnHnq/L7anUEPdd3gJ25WDwyTmVN4cyDBOz7uXWjJ8QkcXlOo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/damon: x86_64 #DE Oops in damon_get_intervals_score()
--

commit e524a047af777348dfe2975684c8e9ed2a61ed2d
Author: liujinlong <liujinlong@kylinos.cn>

damon/core: fix 32-bit overflow in age and intervals score

This commit uses 64-bit arithmetic with div64_u64(), div_u64(), and
mul_u64_u64_div_u64() in damon_age_for_new_attrs() and
damon_get_intervals_score() to avoid 32-bit unsigned long overflow.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c330..046f9acb13625 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2379,20 +2380,21 @@ static unsigned long damon_get_intervals_score(st=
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
> -	target_access_events =3D max_access_events * goal_bp / 10000;
> +	target_access_events =3D div_u64(max_access_events * goal_bp, 10000);
>  	target_access_events =3D target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	return mul_u64_u64_div_u64(access_events, 10000, target_access_events);

[Severity: High]
Can this mul_u64_u64_div_u64() call trigger a divide error Oops on x86_64?

Unlike mult_frac(), the x86_64 implementation of mul_u64_u64_div_u64() runs
an unguarded divq instruction that traps in kdamond whenever the 64-bit
quotient overflows.

intervals_goal.access_bp defaults to 0 and is accepted by
damon_valid_intervals_goal(), which clamps target_access_events to 1.  With
a 128 TiB monitored address space and nr_accesses >=3D 14,
access_events * 10000 exceeds 2^64 and divq traps.

On 32-bit architectures, returning the u64 result directly as unsigned long
also truncates scores above 32 bits.

Since damon_feed_loop_next_input() saturates any score at or above 20000,
clamping the ratio before calling mul_u64_u64_div_u64() would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210024934.1501=
204-1-liujinlong176@163.com?part=3D1

