Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6949E606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh29VMfe
Received: by kanga.kvack.org (Postfix)
	id 948CA6B05C3; Thu,  3 Dec 2026 10:37:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FFF46B05C5; Thu,  3 Dec 2026 10:37:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8365D6B05C7; Thu,  3 Dec 2026 10:37:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 601D36B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:37:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F21C2A83D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:37:47 +0000 (UTC)
X-FDA: 85503076974.28.C568BDA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 5D078100006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:37:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hh29VMfe;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312266;
	b=nYZAMBIkPbkabnNcF7LpmIuF2Xbo0WNdpTmqeP1hrh9kt8wJPz5w4aoGDvKTZ1JdUSQxMQ
	jQRmCiv84ex4QInUeePrTUPtUpPxocoRTgq3RQZEQKrriCjNLqmwUMMDFY/OJjsIsBv5J/
	aCaq/2cu19D3D9ZiHv0+VK7zhn6Yjr4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312266;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wsKSENjWKQRm4S7YysAUZVQHXZBu3ud4UHXDdO59RKU=;
	b=G/tsFxCkvPX+ESUeG5o8TKUzl2+ZVj9iHfR19U5uUvsv4WEyiz2tqyTh/OARUHn4peWx5L
	GgMb5hPctpuIr1fXelPVx0a4Hq9fdXDhUeVyM7KgM9RDQLGY2Mqlj3aVDADChtoz0pMaDE
	zr4jOAvbnKjCf1c8vAx7isI2EXRAZV4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hh29VMfe;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C75A43E30;
	Thu,  3 Dec 2026 15:37:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341151F008A0;
	Thu,  3 Dec 2026 15:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312265;
	bh=wsKSENjWKQRm4S7YysAUZVQHXZBu3ud4UHXDdO59RKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hh29VMfekTOGoW8NLgCFlyNizegPPcbsO8QxE1jVBZVPpWvrZMvBFn7ksR7sV1xMO
	 6tS++HpaVsvuGBIdTL9eNvcIAL8PdvKZHSVXIEJTnthV+nBnI1JrgMWVrVqAz6RDyo
	 nmekXc8h4sb9hcz5yH62l0TCOZiJ9o09I72wPMw5wuTXbz19n4Qrf/wfmNj+Ek87k2
	 ky+pJAo4pEhJ6gGqA+TVVcacf7/F1iaZzk8Gzb44TAajCEXGBTxwf1fLMYH08CNlGE
	 dh6s2bWdXXhuJiOZAA7icghg34bPRCXUiGH3gaZeNnksRj6xcpjt7as50GBy5nL/YI
	 JaCDFEzDf3fGg==
Message-ID: <sashiko-outbox-248130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum in
 damon_hot_score()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261203151352.731319-3-sj@kernel.org>
References: <20261203151352.731319-1-sj@kernel.org>
 <20261203151352.731319-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:37:44 +0000
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3oxuspyypis7g714fkgfzu6b4qxtagyx
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5D078100006
X-Rspam-User:
X-HE-Tag: 1796312266-213735
X-HE-Meta: U2FsdGVkX1/RzbHNBE1IkUZNc3ga8eqhaf5FqjrSjsT9XwUhufik7lICuVjNXkTXj9e+Y01RW/jQgk3rLzWeU7msi5D7GcTpv7grj+EFzX9Ko69Q+IUxYWOgRjgjssWLmMaeOuLo5wXjxSz7KsJqfi86AwPneGwDHJf1cmJfiIgvUu8p8s6m3AapH8GItE0ThbGm3xHy/2/3vfDNVefUgP7DLv9nf9YyNLBRZp7B1veCyNXt+uJYtcHSaXid9qPCDQDvSvgOhRDtqJOX0Gfr7JfW2/GbgNkfsa2qKlazlvg5NJ11+IZCL0QY6bDz/yKpPCtTwMqe7TRqsM7UR5fo9066OVpdee6JxzIYuC08Y4HfDL4B0doURDaZ9iM6E/WJdTHEAILtogWm0+ac/nqO5DadH4w+LN3REkBgqMaiopPE1PbyyaEuZEkOR/CP/iNRpDbYWoskQ4t/hnszOEqWN6Pc4Wy5jEc422s7kgM8KAySxK5NnKV50huQ6kfNvqi1RQPVi+O44rK7/BEn66K1+mcG9EvwwyGlHxUkxLvvxFsbx/4QeX3bUrrxiNX3yO9fJ0K0prb4F+xQB7UQEd6FZklpJ4StNoE5q3IS1khc7ydQZ/j6q5xahAEiVbyweD81agxVOCRO/ITsrm8kGTo0nauivwKlp9+TBRF/nvIQFY/2Dona3s3BH6LoDCvmOAwxPlDyim4cRl2LQ+lyl2oLYHATpUIHlmDHkpWrXdLz+kPyQQgFykK+loGxRKRjhqqpzM/A5tnDVCJoRtLG18KEy0irPPl9VfrwhHNyP8apIf5JeZdFS5P+3aRHG6hSSKr81wf5L5ZzYfdKY9KF11eIuxplDPgYwVRv6KTPmSY/pU0wKe8AszbQ/hwT9Cng90gmcPHu2/ig7NLdrPNIGF3QiZN4HK9B10WKp2HfPjBFa98BbIbB3pIiUxTqdVwpyvk8T+FR/Vz1LmGCQOkGT+R
 4oLkM0c9
 DRjEAKVA0PgbZJIhfxqlS8fSqQr+S7lIGbBD4gFjRORcNaGURoo9sD0j5ws570hlSwuGaD1Kkp/jwzfmmRWlzKLn/Ix36MnPhhm0lSJYD1GThr5cZ7tDIMBBjIGvHu8BqruR6z11Zx5PE8W/BPrtyRuzquNOTM0hMwNkgNHJGND4LDoKmz0QGJAihhCF95E8jEp/35F1RkJ6Np4XhxCOOld6Y1tH4aGGOZxz245vt+qQYp6m0YYJ9Af1m5Mc/dwo7v97oMS5/rtouexNc95Lef1uAHLXrF2bSyWnjUDjLA2pJFYKJm6xGUFTi3nGlEgvKRfRvFsOCV0AMBFC0zkK9OjUOyhjpqLGS5zC53ZSBTbhaf5ZpwpgUQC2awp3EE5YrJ7pvJlZxYaGPWCVnx82AQRNTN2nsgAbleht0oqnjqB/N0p5FSnSc5z5T1EakCgCvvuQdMkd+P6PKDst+9PRD4dJsZjbkdL6FmMhHTAtJEtwecIpiEERE8wjTCusDgZ+W3/E2vStlEHX2Mto2fnkA9NsYx4jcU5iOW3qnaUtM2j2RvdswlA1HnA2w+bqDyuUE1+MSOXcZvKbDHMwTS9TxRdXz8wYBK0yjbIqlYflLJm466vTnkGB8V9Z4lFUXyxmwE1JdScGYGwHwbjupvAt0jUUr0GLb9stG9VFCoTI4tgxRUirccdIm0gulsSxzcCi1mlGWiQcGd1KA5IpsiO+CWz99Ner7lmptvFPCt+/1F9J7dblW71+beqjysC5CRreWzZNpazXH5YforXRIEcw+HZmMkn6tH5WQqG+swcLTGywWdQR6TwF/Lnt4pJ7+qczG6g1qR2XcSGtR7SicJ+Shlfch5YHnuyueJNqbTwvkvyissYg=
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
- [Medium] mm/damon: 32-bit overflow in mult_frac() inside
  damon_freq_subscore()
--

commit 3b171ba030ec37fe884a6ae50ff0018c6075df31
Author: SJ Park <sj@kernel.org>

mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()

This commit adds damon_freq_subscore() so damon_hot_score() uses the
weighted sum of probe hits instead of nr_accesses when probe weights are
configured.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index 38720794c9fcf..adbdba6dc6da0 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struc=
t *mm,
>  #define DAMON_MAX_SUBSCORE	(100)
>  #define DAMON_MAX_AGE_IN_LOG	(32)
> =20
> +static int damon_freq_subscore(struct damon_ctx *c,
> +		struct damon_region *r)
> +{
> +	unsigned int num, denom, samples_per_aggr;
> +	struct damon_probe *p;
> +
> +	samples_per_aggr =3D damon_nr_samples_per_aggr(&c->attrs);
> +	if (damon_has_probe_weights(c)) {
> +		num =3D damon_probe_hits_wsum(r, false, true, c);
> +		denom =3D 0;
> +		damon_for_each_probe(p, c)
> +			denom +=3D samples_per_aggr * p->weight;
> +	} else {
> +		num =3D damon_nr_accesses_mvsum(r, c);
> +		denom =3D samples_per_aggr;
> +	}
> +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
> +}

[Severity: Medium]
As reported by Aveline Noir on RFC v3 [1], can mult_frac() overflow 32-bit
arithmetic here?

Because num is an unsigned int, mult_frac() computes (num % denom) * 100
in 32 bits and wraps whenever num % denom exceeds UINT_MAX / 100.
damon_valid_probe_params() allows denom up to UINT_MAX, so with
samples_per_aggr =3D 100 and weight =3D 1,000,000, 43 hits wraps to 0.

When freq_subscore wraps to 0, damon_hot_score() negates age_in_log and
scores hot long-lived regions as coldest, inverting DAMOS quota
prioritization.  Using div_u64((u64)num * DAMON_MAX_SUBSCORE, denom)
avoids the overflow.

[1] https://lore.kernel.org/r/179623279152.18.12629425945716322074.b4-reply=
@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203151352.7313=
19-1-sj@kernel.org?part=3D2

