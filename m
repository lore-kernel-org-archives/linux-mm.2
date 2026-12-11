Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FA2C606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEBpYCrd
Received: by kanga.kvack.org (Postfix)
	id 708FE6B05C5; Thu, 10 Dec 2026 22:32:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B9F76B05C6; Thu, 10 Dec 2026 22:32:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 585306B05C7; Thu, 10 Dec 2026 22:32:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2BF4F6B05C5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:32:23 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 80A941608DF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:32:22 +0000 (UTC)
X-FDA: 85530279324.21.D05743E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id D684618000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:32:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dEBpYCrd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959941;
	b=WqOjLW86Ys2cVBL5yYszp1R2oInSWgGWAhle0QaaedFLTowPTi7uIWHSzRnIK2e25ThbEq
	55sJqu62hOrzddxxt0z6pzAL2HYEPd0FgDmeVAQI4uojOm1n14ePgzG36cN+rX7CmZ4CUc
	2Bddnq7hqQL2hxXDIVkyQ2h7NYqyQVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959941;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6lvR/qSMIsP5yfzfWpv0Gms8XcN3MF6lFPwjjXu4SmY=;
	b=SeE8c0lqKK14Kqq3R2RrpUTESuamNJ1trPYy8P4pPN7WIFQBMilXG35xUBsW4Hk46T3PbA
	gV4/76cWsl7PtU9KYK7pnNDLVNU1hkPrIZi57LV4fshPtxh+qPMlaJwX1V3ddFc/wXRrY1
	A+X01J2m59U+qbGErRavxt0NZpX6RLw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dEBpYCrd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BC3B60D0F;
	Fri, 11 Dec 2026 03:32:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1611F0093B;
	Fri, 11 Dec 2026 03:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959940;
	bh=6lvR/qSMIsP5yfzfWpv0Gms8XcN3MF6lFPwjjXu4SmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dEBpYCrdE8+JzxcdJQWa6gKnuZUH2JZD4KC3p1sTf4edFPd5GwiAho8vtOd46gNGE
	 Mm4TF5X6GBtZfYfcFLoXTZLhJdpN8QOpoibVtMHS/nUDPBTh7NyaJY1AdQlJpfQ1Zd
	 0Izp7ztsWS1iF6lD73VDvAaiizm8W+AZB42kFdIGBNAU5HmMd54onu3BfVD2rGc0uP
	 W5vxgvlxlgF/jtNUQMvSWsV7aOooNz+n6NUSK6zgQmZZTfVSLUPZaiUHU9Jk4Mdx7Y
	 49odggcSqxP3A5uSyUppE7pEMsqUFVkdtkANh0srLeeqDGETR5PlqE5cZNtidedXjk
	 wINu/D7ZXgg+A==
Message-ID: <sashiko-outbox-262520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, "SeongJae Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, "Enze
 Li" <enze.li@linux.dev>, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261211030914.2026084-3-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-3-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:32:19 +0000
X-Stat-Signature: kpu6o4zxhc69jtz56dohwx67cfp7j7in
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D684618000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1796959940-186321
X-HE-Meta: U2FsdGVkX19TwWGDgaJPzm5Yjizs6N5bTq7q/pOhrXZO0riRrtBrN9FEz/vPLedMMDOEaufiJ0184ZUSAbOop6eL214UkAOFc0z4LEzGRwg5HI/yyLthSs1ThnjK8wztJfSWBvrjANFyBCFMXD/vxZHr7+BDSJkEO8mIlbrrq8T8RxdjlxMw6qBH7hJAN6wcp9Shcx2yG7f+oXWmfRfDxa91Qk8mEFdI1mn3RweFwERXUym33+wzRoLcrmyByHL2/M0nymg1W/ghm2a/PQDj4Wjvbvxd9cGs1sAFl2nShGQzQ1ULIz0BeEmirBSnhbejWJRLpq7rKvHKIX5NRv3vnCQ2Khui/TFpo19ULL7Bptzl2Hf3LLpzdYNYSf6BkMu6Jq/3T2LXP+60X+2SvufJabmX+oOKvp9Cm1tQ+c0RKuJLOY7EBoNfe5IsKtkMcEB0935TNCH8sv7JO0hJYz+k6aez0hLwqsrYX3MwQ+KIVUjqXcd0lWodxjJvWi3k9o/vMEqPBhUlb+ZP4J3Bq1nYM2T35Enyih9GhDo0L/fhhAwrcH48BMxKKc+EqvYlA2QShjqllvnYTZPOLGuG67hLq/m5ZdjK3TozYbDkfTcp2B9WhKoMNBN4NlogWH88s6MiTYv3DFdDcF75lyQEafwiFgTASGesWUGeO8hlCfxRO1mvgGGesiXC96SoiEwmTkkFMuTljEQ+68+qtOFaTEmoaQTeRb2yQdVyc8tjBL0pRjj7T4A9YYy9yST/MqCwy85CE7WgWUwdWRVchmVTeBXLd8evePzQ+rKA+QvYklAJw9lbg3Il6wTO1QqE8NHcoGYac8DpMYM+LUGq8vLRYXxYvVWtdxJSVu+4ra/TI02Q/O2yyD/6YoLsPHN7reCVoF+LHUAqh9iziHRjKySFIZ+8fSqZi3Ix1Jone/2InRPR/suXvGsZx6KW+ZfbBpi6QZKPDSf4RzM2xPDITObTK9I
 KKQIH7kO
 WQb6oBo5jsZe5Apwjpc8xEDa5vH8uAE2hsb+qP17E4jDPEePxfw49qjAv89mmX4uSuuK/L3Ufts+uTN2wW7cm0qb7R0qRL8aX4oUq7BXTXqk6XLmItHxhNWgRD3gOB9HQLTY+B2pKlhLTNcnhqFJvnhmG/tyelOBSXJYFARiaaBdx0W9fNe83N6Hl2ESotXWXU2bt51g85JFiNZjBCAMtCCTQwUPWeG5LCKOQ1uaOqqsUqCYaO4mZbqDF7lg9Cai8QyMGeWZU1RQWiX7X6A/c9GNRtsflP/y+/ePIrOTXum968ZNY0jA4boqNn2dgRfhyXpCGFFOghEQ5To+SInPXmrt+rUmcbnkp6WGinB4KLxum0TFRKcruEicc2aNcfuHcD4bQ1aT4dSTvVHmhQgUx4pYEm5tsDQc88gfTnBi0YpQqmT5qaLyRzZxfeIvhuChXKjOgmzNui07e88CGOBhDcptkEGA1hGTwppRLYFWJlPYV9Q+nIIy7ck92qxIgI3Kltwkz98JFSGT5ApaIalUFha2cWvgrE5cGU7z1iJKm2P8lxMg5oCoo4fe29XYEdI4wWpOZZvWvQ4urDMyhP2OY9pe3UeYi/f5CD69OEYx6yrcRQN1EnHotFGrAsdQNoseihsG/RVWDR6MxUNkR0csNw6qaiTiu61nVQr3BGJOEzrBCtYchGlMDJA5m/rmUM9pI1hQZjJojGvfvo0a9KHR3hvhDJirBkV/+J/vYzzdZe044Z7KbxGeELlL4rB+boY10JypEczGWZDHs2wE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: 64-bit overflow regression in
  damon_get_intervals_score()
--

commit b2f0d6d09c9dfafabb0122caf19930c35d1f82f2
Author: liujinlong <liujinlong@kylinos.cn>

mm/damon/core: fix 32-bit overflow in intervals score

This commit changes damon_get_intervals_score() to accumulate region access
events in u64 and replaces mult_frac() with div_u64() and div64_u64() to
avoid 32-bit overflow.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 301ab15268016..2006d872fe6a6 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2804,20 +2804,21 @@ static unsigned long damon_get_intervals_score(st=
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
> +	return div64_u64(access_events * 10000, target_access_events);

[Severity: Medium]
Can access_events * 10000 overflow u64 on 64-bit systems, regressing the
overflow protection from 5d6a520aff23 ("mm/damon/core: use mult_frac()")?

When monitoring 4 TiB with aggr_samples =3D 1000 and goal_bp =3D 400 (as in
damon_stat), max_access_events * goal_bp fits in u64, while access_events
exceeds U64_MAX / 10000 once about 43% of memory is accessed.

Wrapping access_events * 10000 returns a score below 10000 instead of a
high one, so damon_get_intervals_adaptation_bp() increases the monitoring
intervals during heavy activity instead of shortening them.

Splitting quotient and remainder with div64_u64_rem(), as
damon_estimated_bw() already does in this file, avoids both the 64-bit
overflow and the x86_64 #DE trap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030914.2026=
084-1-liujinlong176@163.com?part=3D2

