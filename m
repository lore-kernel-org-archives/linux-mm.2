Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F25B606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 19:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsIk+ONw
Received: by kanga.kvack.org (Postfix)
	id E7AD96B00EF; Fri,  1 Jan 2027 14:40:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2BBF6B05B1; Fri,  1 Jan 2027 14:40:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1A316B05B2; Fri,  1 Jan 2027 14:40:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A64396B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 14:40:01 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 22DA71A050C
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 19:40:01 +0000 (UTC)
X-FDA: 85608922602.04.AA9D3DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 70EDB1A000A
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 19:39:59 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JsIk+ONw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798832399;
	b=W/7A7gUWJEh7aClAnZGApVH7kr61GvaYDu0YV2dMCjMAkRztaX6hcDP+Cn1E4UoZ++eQ5u
	hAE2kNtPxJQIBcNgcsvXotoSjjPFoIx+esltr9wfkWbgRAIv3aqOS1hFHP6K0HgWbvHNbd
	HHaeriuh9ntAXrTdmP41pmoT8SjUtyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798832399;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SY+I460wjyoCGIxtmO1e4swQnESrAkuWDHMbzFpBoAo=;
	b=6NN+B+ics7FDuTvVowcB3tHLi0qDAEnNA9G4Gzf+8eX6qX8+IEjaxU2VdqEca2y/aHzjrm
	xmmmPEgQ+D19Lcs2QbslOQ/LJfrj5OKiobCG2836UhAI3lFPXDwF9/zFsUb3SkPNThe3xL
	dVl8Yl3ayZReuOpEdDCV0wMgyafIRrA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JsIk+ONw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8B9460DA5;
	Fri,  1 Jan 2027 19:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39FD61F000C4;
	Fri,  1 Jan 2027 19:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832398;
	bh=SY+I460wjyoCGIxtmO1e4swQnESrAkuWDHMbzFpBoAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JsIk+ONwN096pk6aAnxaBv2ChWmzSrT6dSFRFJ9VLgomTbaYHeVPioPw+JjfXAchN
	 p5IHoK2ycacZwtsrvRFlTQLfpNh4bYyfXzfydb5sUg4t89WG/Fe8sxsUuMOnxXpKzw
	 hd/ovFvyojAO9gFzCW8IEr4qf9sLB/RlTdGh4c2JsbPCzT9ElkZRJpCJodhy3VedIO
	 JEZgzVe33KZnchK+Mp4H+UJFypAbhVvOEjRokWonl0qspuvVMdQgxTCbLuFGvuw6Ii
	 FRYQmnW3TzbqbHSXiPKb/9AQbNhDi6sxA3yUM1FTb2mzeGNvD+klCG0O4QS1ocvPi+
	 8NHNAjSUxSzSw==
Message-ID: <sashiko-outbox-294980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/ops-common: score pgidle_set hits as cold
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <aveline.noir@linux.dev>, "SJ Park" <sj@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20270102-mm-damon-pgidle-set-score-v1-1-f4fdd2ef3bf3@linux.dev>
References: <20270102-mm-damon-pgidle-set-score-v1-1-f4fdd2ef3bf3@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 19:39:57 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8io7f5adxbfgig8itrambbpfntsd7kuf
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 70EDB1A000A
X-HE-Tag: 1798832399-814279
X-HE-Meta: U2FsdGVkX18lByxlsLmhNpvPOAz+ZP70dWtp207PbcMbd5N7/Hf5nHac7wJMzZt3P1uFx2WAMB/3FDfkmJYmU3fI3ZaX1XwSAnyOggs3dlNHRS99vDxxeZDvuy+eF9fgbwg6gUwpneNflXECt5OJPc+XMpSXlmRhpIRFNv+nlfDXgK60olLeUkE6eVoNyGSkIqFXetAvvpp+VSH6k0stRFkoMnIrT81ZoJ+QhqAZFC4OZo42TybbmTxS3dSgmpzwxmmX0pLJCj/5MZNUA79pNl4GdGr00n+uyPXGooOvKQJMn2Epp0aPgecSJRv5p0jn55RgyYL9xyFNx5HOZF6+cr7QboL1UjBWzHDzn8RFH+5mz+bvOhIeCXeqFbyvDfOz1SKtI1bDbu+m/63ed92zIanqLBKpCbjTSSIUFmbqgIIgt3Fn9Von7Li1YtCybqv3mfVP93hTH4bTNip2LNr0RpgbsoZEwFEUZ7yM/B+BsTQgCfGzytuzrIuSwLzsBwq69Z0uhnlBtx21pBgdXKGde7ytH+ITK/FA50JXuNadUSM2W85a5NrEZfsBNIzpwaqJ8vEhrAuEqDTSUWoWRZEgaN58VIT500UQ/8t6gTwRYxMhX2YzFQSE3KnFAICKQudCDwqjONcUA/B8NoB8hNn64hZKQl+9HoS7rreW2ZYi6h038mXKtEFC/9KhnSZTXlN5KmZAvVZjpSpgm8Jfrg7/Ce6GuPB0J06JdSlekI4IytDHgKn13gid+tqB4yA+s/Oy9nzH6sJ/q0auguSWN8Js2OAHD4ZbVnFSYgnP/gkw/pOD2QMRPM9YMbxcPK3ss4556FNdOYL3ODz4TEjDngxxZyGjugNeVfQhhJZPSicjkPCe3Sk7pRjvpm3toNRv0eAwLBJlloCjJpc1LBQN/s13Fa9QGZ8BGwa23C+D1JYrP6tQcrFKAgcFWqKDffTnO3BUDVvI8jHc1CbZMzn4T15
 Rny552ui
 2z2WYmPYPDwteLkK3IhVZDntiWKQ3ZlJLvGQQ8BEP2YITanR97bQiraAB8psCkGouYc15ThOq8ARVGQuSVmkb+WgjqM57iE8WM/+wWcxpKnuTHjdfx+zV1uCL3MwbKMGQ85ucC45SF4MPaj6jJ+z3DHoks5MxktafgAYZU+6jUsy7uaZ70PFiZ42+IWNiAYv2ONf47dXJN2/XV+XfvcWL2Opn+Npz0DdQGT/MnHIDdV2A7WhkJZnv60IQLQrgVJX67roPC6zGjfCo+06wYmS0sqHx3UGK1hmUe+vxt4p2P3rn0JQGKeoPRf+201w9zPWDO8jzwwAgoLBEgZE/b0lDCpoMnxEUFgyTKTbd1/Xa51Vcmbi4I5u6d6chmGgOSG4zJFnqtqu2R/5ONbwwNt+0uegD7nQtCBID7XADf22w2zC127om1sppwNRC/EUjz/ruJrBYQuHYc9G2Ak0rLNzIQKlUD2LIDeaxj5YyxQ0vcerxTpOuJmJtw8KUbswsIbczYXgifo3sx1whfRoTbonnKv2qDAUNCjmDnToGvMFhA7nAgjh5HIpXmVK9njPa/jDSoUwQWEFAfYTO7Cc5byEFyIWGDOk07WHpdxUlnhQbEuvYO7+3GPUtiMFblhnAK1TbB1Ch/kY9G+jSFdzDYCUqhkgEmog2jh/AScZCAGRvmmzVTXhe9ZcbTjeN6bbfSZ+Sc8t8LIHk5dBlM+q/zkx0Go+NDzVd431/FwAQQvMboYRKeN1EVlyODj+qI+N4ZX7W5ojDZK54FOt7HCTAemcoRI33LcxhL4y1tVn0bswGUz/X6snHYY5KibQns6TWNY7mHognqK3KEBp/FQPr1Dig7D8ef/sZbYgSzE8z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/damon: damon_probe_finds_idle() misses pgidle_unset and
  multi-filters
- [Medium] mm/damon: damon_probe_finds_idle() misclassifies multi-filter
  probes
- [Medium] mm/damon: pgidle_set inversion desyncs hot score age flip and
  age reset
--

commit 940cbc27e9dc8ba9461ed61f33062c80dcc4e4d5
Author: Aveline Noir <aveline.noir@linux.dev>

mm/damon/ops-common: score pgidle_set hits as cold

This commit adds damon_probe_finds_idle() and updates damon_freq_subscore()
to invert weighted probe hits for probes with a pgidle_set filter so idle
hits are scored as cold rather than hot.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da0..6875f2f0bab23 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -165,18 +165,38 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_stru=
ct *mm,
>  #define DAMON_MAX_SUBSCORE	(100)
>  #define DAMON_MAX_AGE_IN_LOG	(32)
> =20
> +/* Return whether hits of the given probe mean the memory is idle. */
> +static bool damon_probe_finds_idle(struct damon_probe *p)
> +{
> +	struct damon_filter *f;
> +
> +	damon_for_each_filter(f, p) {
> +		if (f->type =3D=3D DAMON_FILTER_TYPE_PGIDLE_SET)
> +			return f->matching =3D=3D f->allow;
> +	}
> +	return false;
> +}

[Severity: Medium]
Should damon_probe_finds_idle() also handle DAMON_FILTER_TYPE_PGIDLE_UNSET
and DAMON_FILTER_TYPE_ACTIVE probes with matching !=3D allow?

In damon_pa_filter_match() and damon_va_filter_match(),
DAMON_FILTER_TYPE_PGIDLE_UNSET matches young folios, so matching !=3D allow
passes idle folios and rejects young ones.  DAMON_FILTER_TYPE_ACTIVE with
matching !=3D allow likewise passes inactive folios in damon_ops_filter_mat=
ch().

Because damon_probe_finds_idle() only inspects DAMON_FILTER_TYPE_PGIDLE_SET,
weighted probes built with those filters are not inverted in
damon_freq_subscore(), leaving DAMOS quota prioritization inverted.

> +
>  static int damon_freq_subscore(struct damon_ctx *c,
>  		struct damon_region *r)
>  {
> -	unsigned int num, denom, samples_per_aggr;
> +	unsigned int num, denom, samples_per_aggr, hits;
>  	struct damon_probe *p;
> +	int i =3D 0;
> =20
>  	samples_per_aggr =3D damon_nr_samples_per_aggr(&c->attrs);
>  	if (damon_has_probe_weights(c)) {
> -		num =3D damon_probe_hits_wsum(r, false, true, c);
> +		num =3D 0;
>  		denom =3D 0;
> -		damon_for_each_probe(p, c)
> +		damon_for_each_probe(p, c) {
> +			hits =3D damon_probe_hits_mvsum(i++, r, c);
> +			/* More idle hits mean colder, but this is for hotness */
> +			if (damon_probe_finds_idle(p))
> +				hits =3D samples_per_aggr -
> +					min(hits, samples_per_aggr);

[Severity: Medium]
Can unconditionally inverting hits mis-score multi-filter probes that combi=
ne
DAMON_FILTER_TYPE_PGIDLE_SET with other filters?

damon_pa_filter_pass() and damon_va_filter_pass() evaluate p->filters in or=
der
with first-match short-circuiting, while damon_probe_finds_idle() returns on
the first DAMON_FILTER_TYPE_PGIDLE_SET entry and ignores surrounding filter=
s.

For a probe scoped to idle anonymous pages (filter 0 rejects non-anon; filt=
er
1 allows pgidle_set), cold file-backed pages fail filter 0 with hits =3D=3D=
 0 and
get inverted to samples_per_aggr, scoring them as maximally hot.

An earlier allow=3Dtrue filter has the opposite problem: active pages that
short-circuit and pass the probe get inverted into cold scores.

[Severity: Medium]
Does inverting pgidle_set hits only in damon_freq_subscore() desync the
age-sign flip in damon_hot_score() from the age reset in
damon_merge_regions_of()?

damon_hot_score() negates age_in_log when freq_subscore =3D=3D 0, relying on
damon_merge_regions_of() to reset r->age across that boundary.  Because
damon_merge_regions_of() still checks (score =3D=3D 0) !=3D (last_score =3D=
=3D 0) on
un-inverted probe hits, the freq_subscore =3D=3D 0 boundary is no longer gu=
arded.

With default intervals (samples_per_aggr =3D 20, threshold =3D 2), a lightly
active region (score =3D 19) that sees one idle interval (score =3D 20) kee=
ps its
accumulated r->age and flips age_in_log negative, making it look long-idle =
to
pageout or migrate_cold.

The reverse transition from 20 to 19 makes a long-idle region look long-hot,
and hot regions oscillating between 0 and 1 idle hits spuriously reset r->a=
ge
to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-mm-damon-p=
gidle-set-score-v1-1-f4fdd2ef3bf3@linux.dev?part=3D1

