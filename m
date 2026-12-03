Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2B0F606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RybzO/4h
Received: by kanga.kvack.org (Postfix)
	id 7FADD6B05B6; Thu,  3 Dec 2026 10:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AB576B05BB; Thu,  3 Dec 2026 10:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E7EB6B05BC; Thu,  3 Dec 2026 10:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4CCAA6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:45:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D3D72C07D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:45:18 +0000 (UTC)
X-FDA: 85503095916.10.E1FBE99
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 411FF120014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:45:17 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RybzO/4h";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312717;
	b=y0B5a2Ozf9P3PhL/0hTIaUayljrNnllJmIMNamRqUzM2NwrB4kwF8FtFxK4PajTE3i7vRo
	+BeOcepePcSV+KGg0HmUI6jcy0geND2eSiKpmOalITu55wQwwVAi6I8MA7pwVtlAMsEQX1
	4Nt5R9+Qi6jGT3V2bN7HBLGN5KddqQU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kbs//+v8qWHweUz+40gi/HNUH+PfXK3PJNze1ejc3Yw=;
	b=MUjBoxBXhIu6fKzCrCrQOXKSyeDi3vBLYPS2QxRSjVL1CfEbNNVBmL3465+VA8a6shQLs2
	uSumew8Fw7/pa3u2n7dBwS8YrJ4USjapvGojSz+9eV+oEYt6bSsmPgaVWYJGCFKmKDqQu0
	IWuBmsmUUXO2trcC6da0todSa9nUUNs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RybzO/4h";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79FBB4011E;
	Thu,  3 Dec 2026 15:45:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338661F000C1;
	Thu,  3 Dec 2026 15:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312716;
	bh=Kbs//+v8qWHweUz+40gi/HNUH+PfXK3PJNze1ejc3Yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RybzO/4h9hQikXKWXTve6r3VITFLPp8DMK5N0FhwvjzyzB/Sz0001cYehcLj7VDRB
	 r6R28k15ycF3+ua3hoaZ0jtGSnj22qBcoSoSP9n1QbX4oi1Q6GNkUqIJhMkGdPzJsx
	 4UYA7TGBoX1U3+jza0FWDqF542vG+iQD0jwkMhJ3hevYDiqAC3yaNeZDz037bEXnFd
	 dkvKTxA0v8Z0zddHv5+sOY4t0ne0ffez+hA0dXkReC6XDpLEuGv3HFfnlqgvWII7FE
	 f716hq02kLsphQwdBPGzBBENiVa7BMHp8goQfVQ4tkhfy5jKS9npDXxqrlo9cFo+gt
	 /6qumh3T47mFg==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Thu,  3 Dec 2026 07:45:08 -0800
Message-ID: <20261203154509.733967-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248130@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xofsfw7g8nsynyeb4x1s9eyh9trg53e3
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 411FF120014
X-HE-Tag: 1796312717-787183
X-HE-Meta: U2FsdGVkX1/WSFngoodLrxX0/8OpAe990N35Y5juAGRX88UTFb+CDz07zHJOxwUCttCekvE3JCGEYywN+vV3l4dGuwZEek2x2EdQDgloHnL1ypcPaoR9SXxHbxl3XPKy1BbpFNWhsMfOrLhbbMKkT5bhYBxyJOGCKCA8UVTWOy8FAN7sjUfQLrtM+Lx6qU4Vh4aHhuJaxkhQV+N3XjA82Kw8jneQL7qcR4gG36PYMsF6YXOCi4VogzCqQizibNFZQp0l+GpWh9e0EKE7wWxcDFHk926+F3SGSYFrZYpAGBVHC9p1gkO6YyHDzRFOqFtNGph5DEzhQ2OHBXkEH6IpwAmzTuSDSFMwVlpcPHEDKqMDBhEgluy0SBoILtwNMo1cIKtk2f5IZ9UaHEQ/ckD2vVasgBRSzdKShMr6ohQ97ErItuHh418D5s5njLXSbyoqX/FG7Bc1Uo37Zb/trScrokK7OFVOiqnzbUB2rYca9upDe4O9ti+StwgXKppzWUccWUoa0zf6acuZ6oIbBpBpi/1y7WdpPIgWn2FUSZk2UokkwyikhjvoGB6arIDpVkMAy3CCPySHrj674949lFIdZp7F1sjmN22slOpkD4HtD7TfwyiCSY+6tbI8gsRYls0RxRatnT67OhG/yNGTDe2XpgXFdZNH/wReZ6eKS8xwneQ1QsKPyeEKF/BF6jOzdy0JFwQNYEChtjd1NOQg5g4j8lpt6uhMvwg/jBjy+ipMsLCtRTA/txs9nUGvwb06EnheAcK4/u15jxRldL9Fch8QFrjJSCkUXQ3UcLOJIa2MOjvGO8RSPSfPBfkE6TH101pYuVJtE9XyCSxDY0h4ar8F3c+e+Zn3SoWJ3Rh7IGB/utMA6a70sk+E924ODyudgl2m40LvljYJFbuiu4QyqmGtzBv6384f+n0RG7OuSex7dwSuDf3apC8Y/WUnog9yeJamIB2LUV6FNeTBC9l3SQ+
 D1m96FJC
 f38DaUzV7FlfdPhmks4iVDDVlONfQKGVbqCWiEh4wsoqywdVr2sP+WpmdERNwCbUJi9Qb9ZD+Ka3jTG0IYudDqqCOx0Q/cxUaRIt0GmSzOIQOBEx45xwUSW1MwhYihi0/INhPMzMmMm6khVPLhZpjMEPtOAP0K9xIk7jVVjHeSIzvDSOdH0iXNSQ4sXvnskkWvv48YvCgH58wFewD3UiIIkkhDyJrk3kq2QataRusqSYJDMSnhreVtVP4XN8rEvobMVmTFas3Wp5NCdlPlyZOUCKRBdCBw/oAzt7QUTXGBxVYlkP8zUK7P6UxpjL/ZFUw8X8moa0SdWTR7AEuQfDb3kSc5PnZ70BCUB/1i0MZB0IIiSYwIfdI7sZUtoKqgIrhHQ2mVgwSQdKKJe1c+LhXcwQn6E31TgLQgaFJ3osIJIRUJGxhT7yV5kQIMEjd6FIsFXAGs+zbOT+dPHAgclN5byVtzM/X8NT8Oo0KbEEau2W17yNX6wKL12xMpG+tt0002jib
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 15:37:44 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon: 32-bit overflow in mult_frac() inside
>   damon_freq_subscore()
> --
> 
> commit 3b171ba030ec37fe884a6ae50ff0018c6075df31
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
> 
> This commit adds damon_freq_subscore() so damon_hot_score() uses the
> weighted sum of probe hits instead of nr_accesses when probe weights are
> configured.
> 
> > diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> > index 38720794c9fcf..adbdba6dc6da0 100644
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
> > +	if (damon_has_probe_weights(c)) {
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
> [Severity: Medium]
> As reported by Aveline Noir on RFC v3 [1], can mult_frac() overflow 32-bit
> arithmetic here?

As we discussed on the thread, it is difficult to think this as a real issue.

No blocker in my opinion.


Thanks,
SJ

[...]

