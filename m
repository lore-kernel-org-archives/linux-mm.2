Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C6F5606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 00:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqyAi7In
Received: by kanga.kvack.org (Postfix)
	id 8F1B76B05B0; Sun, 29 Nov 2026 19:47:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A2F66B05B1; Sun, 29 Nov 2026 19:47:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B8586B05B2; Sun, 29 Nov 2026 19:47:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F3A26B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:47:16 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 369A116080B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:47:14 +0000 (UTC)
X-FDA: 85489946388.26.0D03857
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7C65240009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 00:47:12 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OqyAi7In;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795999632;
	b=eH6OVxJ2b6IIeWpn7y2lwiVWbWfVJIVyIVgQjQVd4lvtmA0MN2uyniKPNEJjITexojrYSi
	KzBeOxPiztFokROSwdaDokp43Hx6GAxWfKpMkgxy8g9P8GesP7HnAm5hvTYe2u7AzT9JCC
	U7ROp75mEmbCALyejBVrYpBy6O7AZOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795999632;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AggtNCrwYPk7MwpOHndEvBZDNgHnkvejwMoHE0d54rA=;
	b=zp/GGFOd0i0K4iaMzMnVRAQoKcDHxdP6eznMtVWG7zP6wVbJpwybRY5DMQ7+ilh+6lB7qI
	RVUOwuYuGfSjnR+ysBytcdFBZVeUOT9hDGEVk5A8FHgix1CsBzy3MteuAVsx3bmVMuiTmz
	iEDqncOclK/ynYJl2471MeZG/DqLOvE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OqyAi7In;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58070446E8;
	Mon, 30 Nov 2026 00:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CD41F00896;
	Mon, 30 Nov 2026 00:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795999630;
	bh=AggtNCrwYPk7MwpOHndEvBZDNgHnkvejwMoHE0d54rA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OqyAi7In9FcxtloNvMa/ttySu5jGNyiyiM0cvsgUXJ64Sh4c/plAsnVThmW/MW2yE
	 wGVtuIY2WuTKO6FYsb0ktEhNk9USpcDi5K2X1WF3l9XSaB3ecKBkEKLgi6uqzmQhOT
	 s7uQSKa2SAxWF2LzJJCxPIcTJA3JjG1mW8048lNmyXoiKe0fXXrwlhkXsQ1VO54rW0
	 5nyLTehcmLWnR7q39hVZrh0LLdtrjEDv3oQU86eneHDeyUsgfyT33ATl75sR4nMWw7
	 Xqol5e0/GIA+3THxGuo1FZFGs+Q7fKfZwsZTQXFAut/9KVZKAu2v9lloydS1qk66OZ
	 O65feWWoCh6oQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum for hotness
Date: Sun, 29 Nov 2026 16:47:02 -0800
Message-ID: <20261130004703.83847-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-240158@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7C65240009
X-Stat-Signature: mx9uc6f5ms1wqedfdony7dcko1grcn9o
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795999632-764168
X-HE-Meta: U2FsdGVkX19ST9FPdf/V1nGr2BWhDhU8io5u+IwDkWbniciP26i+fFzvav0l6iq25/K7XYKKrHAWD2koeWH6jlmX+UfFiGUwwWTDJOTWLkCt7iT9niYQYifw6V8NZbikkAPdD8yDmK/JEERi4O9DX7ldG5YrE7qR0MDJNGi0ijj9Ozu9OpzzgstVzTxa99W+7QGJDfN71Q32+o1n5Rqy1+b2lKqW6MJAYXOZcAb1bDBjZX5LOo3nuu7spN427IDsufvBVTgWFTp1s5/V1pSZDapuHwhF1fUDyg/UTjCkJ/xFBxYkanpirNHH5/lEzSPikOvqfYo7To5ZlwDVT6ta2qwXO6A9P8Q4nQ1+3Jnic15nMWL+lV0DzGLgRbGVmm76BYAwhdJVMPtihLuCwG80tFmKt2U9zsJT6Lrpap9Nr3bD6mZeIiSyUrZ6pNXT6yGxtTrpOGZJ2is/n1jezYDI+to6eoPWh7RusP64MWxFH/zqr9d33Xy9c0g7Sxh0QsDc4skPsXmo+I85uPQ+EyXaqEK67uNdqrGpvzj2GbC0yGy6seV6zU+B1qVWKmlcCQlN4Qov1zlSrxvsHOau5Z/bVI9R9c6pV5d5HrnLykooU4lKjcwfoE43F6JlN9fRSfPqbnzaz60dPkwKECHQtmD09u4NhTFWEz3GlyWvXUw3hsU/rY4/zO2sNxNXkiC/TuiKnkL4Snb9s0yURqdcx3/iRNI+TDRlCFHy5u1xU+tbrHNT7xWcdJJargdRfpn1Him+5h2oNga+PWsv2sPzaBRiN/OAx4VL6Kz0X3w0GdKG9+/obfduTMRF0+SW7D9QOCd6eP5tZB/F30gz3Ryi5CM0kcV/WfXqA49gCZPisig3DwgY4GHIzse0QMM9gZNfSpm/+nKF4WtN0cViOM3ftM5y/Py3uPuCq/amiBa00sN6SaXz5wHMLGPVoumk1LE/glMpg5WIB6S7gfuGWBXKE7/
 NDFGiOEY
 7+dJDyGSpwSb0r1MofSrxHNn5mDWF6YS323O6rEAZCrRJ/yl+ZY10I4LOkQFg+yRjYoV5lyuMQeqxt3z4H1tUpuYSBUgRa++SAY++VXQ/ZiF1Ct50eLBS+qzjm/5T1QOmDXwdoD4ctnUtMNeER0hKDii0T53jY3yrmhRY0QJHoJPnR5SsGKoTjRCh4KGFOQP5Os1M3dkhAVgoEchBw7PW0la262Vlv/qh5oC9MsNggKsKjqmT62KCPuGBz51Mf1W5lRLUOw2w1k7VWwuzEZf+ZUA7ah8SHSC2wFUltFEx8ng7tkfmjXkzY/KoZEJdW0UUdGWTd6yfXdX/VjrK3QOWoZ3pwgZWifjFuwLfBzOyZovGnEV3Oo+jBod+J8+6Uv6fg3rta2s1wetHyDFWPvuets9Er4VZpyVks5eshGj8s4JP2cBx1QH5QEAMIoRaXpmsRlxlQt9bNFk5SZKKdYty2zwUFN5NhflfrqaAyShZuo+TpdMZsR+Ozmg2hEByUX4DRgTRobBEMyRHsHQMsXP4ixZcHo8G6xRBvz86EHx22plvSdk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 00:27:31 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon: unnormalized probe weight sum in damon_hot_score()
> --
> 
> commit a023b890f9f2134b02ad0d5476f73b5146e1e76b
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/ops-common: use probe hits weighted sum for hotness
> 
> This commit uses the moving weighted sum of probe hits instead of the
> access frequency counter in damon_hot_score() when DAMON runs with probe
> weights configured.
> 
> > diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> > index 2216a0023154f..9197ead1c96b0 100644
> > --- a/mm/damon/ops-common.c
> > +++ b/mm/damon/ops-common.c
> > @@ -168,6 +168,7 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
> >  int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
> >  			struct damos *s)
> >  {
> > +	unsigned int nr_events;
> >  	int freq_subscore;
> >  	u64 age_in_sec;
> >  	int age_in_log, age_subscore;
> > @@ -175,8 +176,12 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
> >  	unsigned int age_weight = s->quota.weight_age;
> >  	int hotness;
> >  
> > -	freq_subscore = mult_frac(damon_nr_accesses_mvsum(r, c),
> > -			DAMON_MAX_SUBSCORE,
> > +	if (damon_has_probe_weights(c))
> > +		nr_events = damon_probe_hits_wsum(r, false, true, c);
> > +	else
> > +		nr_events = damon_nr_accesses_mvsum(r, c);
> > +
> > +	freq_subscore = mult_frac(nr_events, DAMON_MAX_SUBSCORE,
> >  			damon_nr_samples_per_aggr(&c->attrs));
> 
> [Severity: Medium]
> Does freq_subscore also need to be divided by the sum of probe->weight
> when damon_has_probe_weights(c) is true?
> 
> damon_probe_hits_wsum() multiplies each probe's hit count by
> probe->weight, so its maximum value per aggregation interval is
> damon_nr_samples_per_aggr(&c->attrs) * sum(probe->weight) rather than
> damon_nr_samples_per_aggr(&c->attrs).  Dividing only by
> damon_nr_samples_per_aggr(&c->attrs) scales freq_subscore up to
> DAMON_MAX_SUBSCORE * sum(probe->weight), which overpowers age_subscore
> (in [0, DAMON_MAX_SUBSCORE]) and saturates hotness at DAMOS_MAX_SCORE
> even at low hit rates whenever the total probe weight exceeds 1.  For
> large probe weights allowed by damon_valid_probe_params(), the subsequent
> 32-bit signed arithmetic on freq_subscore and hotness can also overflow
> and clamp hotness to 0.

Makes sense, good catch.  I will change so in the next spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130001530.173703-1-sj@kernel.org?part=2
> 


Thanks,
SJ

