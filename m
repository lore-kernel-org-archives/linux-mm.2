Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF74F606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7si5yXZ
Received: by kanga.kvack.org (Postfix)
	id 6D99C6B05B4; Mon, 30 Nov 2026 22:35:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 689B06B05CF; Mon, 30 Nov 2026 22:35:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57C626B05D1; Mon, 30 Nov 2026 22:35:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 33C506B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:35:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B74D01A0C28
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:35:42 +0000 (UTC)
X-FDA: 85493999724.27.D297DCF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2590F40005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:35:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q7si5yXZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796096141;
	b=EUncYes+aCKOKLdXbGQR+PVUAPLIkJ4YTkGC+F2Er1ceaj7QfhzCk3NHpmyj98Np/PP/u0
	+KhdwOU31XA4n6vtoCT8WsgIai9jJoXPXNR6yt04zHhZY64eMMhWPIVAm9QguCBVT3Hy1n
	gs8LMkX/XTB42dhxxvmzefCRUFdznDQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796096141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TjtCd60MTbVxtIn0jnOBvnD//iQqK2Ccj1oIX6Iyo8E=;
	b=AcfU45LLHO6NPFIpYUDAKSaBohEevNZkuc0JrxLml4PsLuiRri2XsP1y+FGIUR/pm6pSng
	vHIAYIKga0GkFOs/S5BMeFtSYEg+T+dCf1KoKOFFkJgvbET4wak9/CB3sud7gq6L155ciC
	T6wThWgOVt3g9k3G2ERDjpDJQjCU9ig=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q7si5yXZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F9FC611CF;
	Tue,  1 Dec 2026 03:35:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305611F000C1;
	Tue,  1 Dec 2026 03:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096140;
	bh=TjtCd60MTbVxtIn0jnOBvnD//iQqK2Ccj1oIX6Iyo8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q7si5yXZf0l3Xrw4N65fiyXgDEOX6CvcU/9KH/xrwmG/bM3v0URvKIJY90v+potdK
	 PjnlNRs9/pGG5WlB0a6gP35GwTsKuhP9D6gm+3YOjarQmoK1gntWr8ckBgye4x1Yp4
	 uIj7ASGWx5gG/g9Q5oHAHKdiGtCIwaGtNTA2tP+tw1O6+k4EEvEObCGJo9k6oVC09I
	 Ph8w8r6B3ex45jrFc7eos8lOjsVGit6wdfKgxcuS1affEGExa052DnM7kf08PQgte0
	 kKItSFa5fODiZY4sJcAN5V3NQkHiRKO/lKhGj2rh91atTrkuLv/Y2qhOvlids9pfye
	 1qqbPdqoX8QIQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 2/2] mm/damon/ops-common: use probe hits weighted sum for hotness
Date: Mon, 30 Nov 2026 19:35:32 -0800
Message-ID: <20261201033533.124395-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-242446@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: c8eo19a96of8sq4wzyerbiwtye3ntg65
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2590F40005
X-HE-Tag: 1796096140-471
X-HE-Meta: U2FsdGVkX1+rj0ydvDSo+mMyyL4Cbgjz93Dir8WxanRHR95D2BHnD7IM3PQhaDCA6hfWnMYxTwoBr6nMtixdTobnN7snrQWHp7GthH2s8t55uSOZXPb2YpkQK6EgKc84yY7oAtglLWbjk+WEu3i0NWg2JuD+/kFAwdWHITs1AI2Zr/cnUVh08y34KXe5Pm878jOdcMUxdVWzWLmgWrtJ4oj+Rw6c12gtuuc4qtoC4CsPAo38VW/WCGgme7zi17TwkU/n1+1i+SEyo2gXH0BFb1reFix556nXOG2Rggtkc1QCzkFV4/v1xV1IbyZZrUDF71QX82/y3jjkq4DoyudYgE+7JT3pJblu5eQUlwe68LXxp98uI4RXD0Fe9B9A6E5ZTFR6FbKnyAd+l+3G1GGyZOb/9WzrtUhfieXYwS2Xd91LjfcNmN55cWtL7ckXqwUdEiTpytBmxw0q22OHDWXpTqFD8DfFBZZhwZVjK9KVCBYAgMhqwnYMYvutz3eByD/fzG8SMYVeAX4404gyuqRN1kde1Uf4Gv57rS7ijMq3Zc0L/Ez+m3EbcPbodsqO24xwSKvhXhRKKAjU1051AKLxt+JlC+xaZ3A/hxaT8Y2ysSaRRBPw0Sqkm7rmUJqhyxocmsRoj3qgM/JK2P+uMHKIdtg+2fpPptC9OKqRDNFAeI5QkURNuPLNPiS2gmiW16NpoadRXBTyuJij6nn16ivf4Yo3aCM9T/1LYk6KcvENtawZ0R5gmbLQorNPvmogNT68TC1++Ml1LF8bO4pcSJhTgx593mFtfhy3KIJC4PLnE8sjPC8jowGWM5fyQ9Dnma2bUt3I7I8IEcIxRBe7te3eFZV+3K7OgFeXk0kgOUJYlmc+vYfC6p9cTMkjMop/2u8PVw8bUyD3C2Ho6cXbSYfJ/yBPWbtGgk5b5kLlk+AZlqc5cVQE4gd7CWcrBuQnSUpPf6PCOn6wGief+uhUTOw
 7A8DsCRi
 YbcH4nEZJu0OcGE5RpEtDZUO4kHpidGkJnaDrHu1wvABjVG56PiYTm1HYpnzwYHrIbBM2hHkZ01mCEd5kcJlwMU04O7X21KhLwJIVCXPqKYrWeM0GPFK072GBIAcqS/LXoAlZ/bXb9rGwJTw4jc2NzREu1N+bAS5oY1z4twiMnprh+Dgs6e2qvozUcAXt+xDCFm8Azh9/Pi4OTZR6LJoHObARoUnqz9LAGwZ/zcVQcDsL8dLZn5TaUYtrGLD6ajBhQ8mcmaZODfbr7/k4lur/AG+Kt8pe6NAKB2Q4QnMo6V6qIAjR5okMGXLtFley2glwVvqA159PzrPGzLE2mwQcKmZj6ciesaoECLGZ4nP98bYMuexER5bqf5fe2SU2c1+nsIX6lSBcNt2YW1aQZemd9eNDYLlMWhyzIXIav7dfQsJQpYEd+NcJqI7xE3UWiXnAcXCLdmi/xxVwqUTTZnqADzyxLgnjALZnaOxDe4veZL8ScDtpY+Dx26OL4fWyTpL6XgqhNb07pTDqBQxfpiH7x3kq1d5NoDyuFlhprC0f61eNDU4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 03:34:02 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm/damon: inverted damon_has_probe_weights() check in
>   damon_freq_subscore()
> --
> 
> commit b35ce43fc4795559b8ec097cb748e7d0f3b23b29
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/ops-common: use probe hits weighted sum for hotness
> 
> This commit introduces damon_freq_subscore() to compute the frequency
> subscore in damon_hot_score() from the probe hits weighted sum when
> DAMON runs in attributes-only monitoring mode.
> 
> > diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> > index 38720794c9fcf..f7fd35867505c 100644
> > --- a/mm/damon/ops-common.c
> > +++ b/mm/damon/ops-common.c
> > @@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
> >  #define DAMON_MAX_SUBSCORE	(100)
> >  #define DAMON_MAX_AGE_IN_LOG	(32)
> >  
> > +static int damon_freq_subscore(struct damon_ctx *c,
> > +		struct damon_region *r)
> > +{
> > +	unsigned int num, denom, samples_per_aggr;
> > +	struct damon_probe *p;
> > +
> > +	samples_per_aggr = damon_nr_samples_per_aggr(&c->attrs);
> > +	if (!damon_has_probe_weights(c)) {
> > +		num = damon_probe_hits_wsum(r, false, true, c);
> > +		denom = 0;
> > +		damon_for_each_probe(p, c)
> > +			denom += samples_per_aggr * p->weight;
> > +	} else {
> > +		num = damon_nr_accesses_mvsum(r, c);
> > +		denom = samples_per_aggr;
> > +	}
> > +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
> > +}
> 
> [Severity: High]
> Is the damon_has_probe_weights(c) check inverted here?  When no probe has
> a non-zero weight, damon_has_probe_weights(c) returns false, so denom
> stays 0 and mult_frac() divides by zero; when probe weights are configured,
> this takes the else branch and uses damon_nr_accesses_mvsum() instead of
> damon_probe_hits_wsum().

Correct.  I will fix this in the next spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201032655.123822-1-sj@kernel.org?part=2
> 


Thanks,
SJ

