Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6CDA606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chttcT0n
Received: by kanga.kvack.org (Postfix)
	id 108AC6B05B1; Mon, 30 Nov 2026 22:34:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B98F6B05B2; Mon, 30 Nov 2026 22:34:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F11946B05B4; Mon, 30 Nov 2026 22:34:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D51196B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:34:05 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6CAB4A0D1B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:34:05 +0000 (UTC)
X-FDA: 85493995650.21.869E6EF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id CA3DD16000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:34:03 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=chttcT0n;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796096043;
	b=K92uK1xAmm9rkIdAmimT6yiHLf0dmNzEr7F/My3MjW0WJb1HTQKrr3rbYxuAHt5rwjuN8q
	N3fuOtm+Tca/RccNUnCF/8AbTNTxp0UNH7w+Ju3zyx/RJxL2QWFheqb6NBkDXa3g8ecWmD
	h/Y7D9E24GL3OI6/RFf0/BSW/Qj+U0c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796096043;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/b1uQcjSvQEuTE2RmVYkF3hD9NScPidR0VX0GQwspMk=;
	b=fjE3PCc/H7erWp2qiOH6ri1mNmxde7XQjXsVOQjmSnF8sC+068Abte6bZokjPbQQUA+dpN
	/QRZGDfbIf8hzEaTcicuJeP6/tQKfIhvKN06f6bu3QGbF9tra7/yqRuWIFDObBgHKoT0aJ
	oCTGOuONchbryd4UxmHgg4LIRToC27E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=chttcT0n;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C9EB60E62;
	Tue,  1 Dec 2026 03:34:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD42F1F00893;
	Tue,  1 Dec 2026 03:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096043;
	bh=/b1uQcjSvQEuTE2RmVYkF3hD9NScPidR0VX0GQwspMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chttcT0niY/focnz4T+5JySHbcJUpsd/xqSX55ZC/nw8IbH83qvUoBo0DSLF9/oBC
	 +AdEj+ARX7IlZ5rdELcmvSGeOliWif3B4YdzRiUo98jaR5WIEENkzKrpNmYUBINWPA
	 8W84jNDeAETehD4TbjqL4EnQfUv7xiPUqTchKkn7/6M5ET1gPjxhC89Nzr2fZyGtyj
	 mFRdFem39upipRUbsuDY8u6XXnGeV//wXuyxLMGXqaJWXHtrDpUJL4NWxyuTLTpPaD
	 LN2lpRwaH/C1b9AmWxPGEeSY3IVUFJ2qin3tVL5uNqc47WKjSWMABWh99M7wOJUT4g
	 bJhTmkdGvJCRw==
Message-ID: <sashiko-outbox-242446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/2] mm/damon/ops-common: use probe hits weighted
 sum for hotness
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261201032655.123822-3-sj@kernel.org>
References: <20261201032655.123822-1-sj@kernel.org>
 <20261201032655.123822-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:34:02 +0000
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: CA3DD16000A
X-Rspam-User:
X-Stat-Signature: 6ycsefsgyofh5ep6ffanx41xckdf6hj4
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796096043-244265
X-HE-Meta: U2FsdGVkX188XdLSh5/fefDi47gwaWcbSDyFPTIac7bhK+NLvFo3tEr1joJPMxoaSfrHVsbEEHNHdx23dBi3d1nIsPF06wQ7w2p6my/QmzkikIv28gr8zTiHybZCmH9NCNg14PDlUPo0foNbHk5ojkjkLXY0h6nbxU75XEeYbrHyzdYYtgPlRkFT79XwQWfNqpHSOATwkjheGhbn8Eo5nQ8co4KAAv26wQO8abx+7dyDL2zpJV7HGUavb38nq6WO5yh/T9lMu3YNjCkZFcz5rSIo1LXwC5C+uHGbzgzSiOSaoyrCAElcJDW9mFoLFNOdvfGt19fkFBJzwj6A9FNcNP3QxpyEbHnTpbgZSFGonPR9gGYsrX5ZKXqCbsNasbTiUwW78s7oPCCJmOVeJJfzdEWfjJ3eKp2vY7PT7cbk5qf4boj/HqPELIoW/NgwgOuukFTsoIZCtwUevctq758xW2gMs/MfUxM4ueHA1mFNJHkbvI7L24+ES3ICLPhIp2uiDSRPZ4cyW3CwpZJFOm3lb/G3Qew2I66DqHkYIBMOIoeBhXgHwwfLBOFntDmDEGuhcIP507wo41ceqei5RYJ/msIOzV5FLhrXU3C2yp7Q6FAL0rk+eKPyiobe50d3ttcGgPzEqTHogy2JRsZeihiyxjTDpUSoLJl/gaXBmzO0eXUH8YhzT/Xao3XMvobLEm7Qgq9AOtwKuSVQE1qAZKyDT+ge2OsHU9kjCTQOYNwODsvCRnsBj97acyKZ3Pnfd1cCd62cDvuCrX8i7h/5mHBEXC7Yij+c79bQw1IyHYP6hMU09K39PXBk7EgtBXuUnN2SsMuCt5GH1VkbrzaEbw4dBcx8Aymgrz7FiLBQBOLEn0KfT7Lkgle0mf+R7KuP7y9q3ffUIyunbLF7CsNmdghBD1HXrZY2TLyRq/CfbqYlg4m2vgqJk0Q5DkzsgGugn12kWjsLsEeayY3JEITpEPF
 Bj7lZ+cZ
 Gzs48m77vLADO7V8+Ig7+1GzJVe4cOUDa00udmBlE/RY+KDl7LkDXrX3kQ6J+aGWfhJ1mD5V+nZ3W1SHVE0pNgrGI3NHpBCHnLEKKLXriGBsYCYQT1PxpgjjgdkxcVe6nBi+m0ZTG+W+83gNDc4s+OtVacD39+y5WgG44rJ/Lza7dNFXiyMdZKEpCCFFbVQlDUl1uG0SOAe9DbcPAnX59ItBgoBBRnugIHfpNVYi6vd+4xP87O4aCN5zWR9hnFDkTnCDZnb1m2sKa36w504BqHg6VYQsojixERQ102ecU13R6GoqmLWMU4KsSNBnDToYeePzMvQAsD7MN7tzA4JQDY54ttT7UF5cxPduKm7uqy5pWEecHbpgDKjXxxtZYGB0uyYaW6tgEIfNJXAwoZ6eXcbpxx0U6Fd4h5VLDbqpcwEsexXm5a6gidCwyyo+S/YigTv77Ndwf1dKm0OAK+yNJixXAr2NPlT2vrJY2k0qbsD1LZLQC57rO2H2XbElKwyPIDPcCcI3imqUBYat4f38lnNShS597YhpgCnWH3lNV+uWYrSK4bODhEo4owmOb/CpWp58iLgnapZcYaJBtIzM8ga96T4SR3MInWRn/biLDmZ19MW4RbaRIvl2ZdzKKllWE3p4WKMRoaZBbzmpNMV7ggu7C+pdfbhnfgwXCEBCl1Hg7/swLmPrSQ2/ONv9KsdvCqFqK5zaQJIkOnhXoSdV8PPOLtTdcilMBJiFVltmjEo63lmhKZjDGPpZpl2vDgfoLDeP7Gc74VVvV8WeSmEwuxc0AyhFOk2FSmsMV9SC7EEhSSNUFMcBBI3MZ/g==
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
- [High] mm/damon: inverted damon_has_probe_weights() check in
  damon_freq_subscore()
--

commit b35ce43fc4795559b8ec097cb748e7d0f3b23b29
Author: SJ Park <sj@kernel.org>

mm/damon/ops-common: use probe hits weighted sum for hotness

This commit introduces damon_freq_subscore() to compute the frequency
subscore in damon_hot_score() from the probe hits weighted sum when
DAMON runs in attributes-only monitoring mode.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index 38720794c9fcf..f7fd35867505c 100644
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
> +	if (!damon_has_probe_weights(c)) {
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

[Severity: High]
Is the damon_has_probe_weights(c) check inverted here?  When no probe has
a non-zero weight, damon_has_probe_weights(c) returns false, so denom
stays 0 and mult_frac() divides by zero; when probe weights are configured,
this takes the else branch and uses damon_nr_accesses_mvsum() instead of
damon_probe_hits_wsum().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201032655.1238=
22-1-sj@kernel.org?part=3D2

