Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EF67606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coSbkR2Y
Received: by kanga.kvack.org (Postfix)
	id 384446B05B7; Thu,  3 Dec 2026 10:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 335A86B05B9; Thu,  3 Dec 2026 10:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24B0D6B05BB; Thu,  3 Dec 2026 10:41:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F2DA86B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:41:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8BCD1140725
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:41:10 +0000 (UTC)
X-FDA: 85503085500.19.FE26527
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id C2DF540006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:41:08 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=coSbkR2Y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312469;
	b=MjFWW0Uxo2ulcK0kJ7Wpu5/BbwBisU3HWEcwBoHWIJPPsS8ng+HDR5vvMy1HONI0MtHo/W
	jKz/PHe8Z47sluR1Mm0kYaKoLYiOtG+NGYoT0bLxv4CKnK02HgoPXeUIIGOkLUGYYMPnMd
	HnG+FcDJ1ib4Qd+CYNMrGWC/rW4D1aI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nsTmuKBiywIL9BEa5PlWcphDgTvx17ZkA6BfmuP1l/M=;
	b=08pLFsISErhcOnH2mXDckB3yqdWgRncew5uxoE436AlAJDzGqzkCaL6vGE696Nrh01nd/w
	D5szO4H0QuXVAc6d2EVFmOxbZlG7orL+/EKOBpgKx2aI8LWHSDkyyAiGSknPTM0TecZ0Cl
	gdcochCydWLIeM73Fu1ttjUB4KuUDXQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=coSbkR2Y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A06B44312;
	Thu,  3 Dec 2026 15:41:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1861F000C1;
	Thu,  3 Dec 2026 15:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312468;
	bh=nsTmuKBiywIL9BEa5PlWcphDgTvx17ZkA6BfmuP1l/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=coSbkR2YcAAM6L2RBAlefqwWrHnCpivQyc0lq2yNlWxD4g2NB6ZKds6X8Yg9gIvc1
	 9db5H7oYLmqEJFNbVwEhy49qaK0PAYdMejNNMTSkZihkvbJpadLvDnHPtES7Wj7fzX
	 8zizMUlnQtZIDkPWxPayNdSvYTqEpwp3DeVfVFcGlF9xyJ0XDkmhHUVl2YgOYWzwyz
	 D3nFKmrFZJVsZl3r/H5fnGZ6LoXPSQ/zZ55ur6LhRT+pNtSLmaNk0Zv7D6uyU23ifW
	 x0t4Ux9dpNVW9n0PEuEFHnGsdJbLxbXw9WuZO9R7u/AwyN0a093a7O63VP27hH0saf
	 fVIExiUj37WPg==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/3] mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Thu,  3 Dec 2026 07:40:44 -0800
Message-ID: <20261203154045.733625-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248105@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: C2DF540006
X-Stat-Signature: dizzkrm1crjhptfwwtihpi1fecgihadf
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796312468-871398
X-HE-Meta: U2FsdGVkX18TIjIu2OiOaJqFSD2/69IiSDqXnPmpnTOXp+Cp+UL9TP6QVdvqxJudLZ48S+eaT4BOMLU1EZU098Gl5bVvWkdeaWizBPZ5a2YICo4QPdQro8MQK3Yns+Y3vx5eLUOQCwdmvoznYBViXSgenFFQbQ/RihmpyU3OPHEYgccHIhAt72V5RrMkE0FsO5eI8nbo+EXh0IxtUJBHwuJX0pKQK47T8anUvcVYjg3rRMVtSO+wB44leabCIqOQL5m7fik/b3Z2G09n5gN4aMuU81ZY8fkpUEhUGr+0sMOkvWmOH4BOeYTARFm2OPjD5TRwIDpAjoiDipr7yydJQc18Z49JYstMVIkZCS5rV4Y3Zewo3zipHENlayKJKmIyrk9o4OutRVaYtAxyijJB9GcUXU/GZdM3OihwaZfmbNsr3mlAJB4L2OCfIOrarFwqp1AjCY+YYTC/ApOcMmRolZxXNAVio+KHjjLa6uffvKF2qFqRXvLkhNnxar6m3+SCjoCyZo4jdTWhtWNUC5ytgIG/W1z2vAFvVSs7BzgHonxHbqIPWDfZGnhIt0C2RY2Zv1N2uHADEqhvILApywlc80H5L3XSWBbxzrR9bIwu62MMPyW5sdedLiDFYqD7qngQr3rXEfHBrWzHJe8buZug1F8UWJElxm7ve+n3JmC43ShhQUAF3bPMllCqgGT601FXm+lhlQlwLGwxbJluqr7XxQocgfLWsrk7c2V3zecuFRFh5EvOyd5aG4OT/LZR86c3nSAbsfHMRdTjOsBh28z1AA5/yo1YH66rnLzTOlVv7Ue8cumKhSoAEIdR5AATbfmGi4wLhQCd1Chygb7rpOQTCrSINAO30jJop5vEuXxL6AFP1b2elc1paAZ79VmmrmQu9RVzOAPtlNixW95n7eZW0/yI662DtOq1/nPNCELf7ig8mjTVUY4I338cmwgfOnp/rvbyAOUsK83JIk5YfQe
 tq7QGntx
 NUwJPWUnGnJmXFj33RtQD4IWKLApc+WmQ5FzbdY9v8fYyeyuuLDffvbCyanND8U+KEQRjpbfZCuRYjb25s35GHenbd5T927vDTnW4/3Yanteg33QEKEgSlDoA+XUhSgcOPzc5vUhgH1WuvHO3YF8bGi/g1g3tL9dq1TrRecT8SfZ2y6ynlIOryXd1xgUM7f5gCFo9CG/zzGIFrFOWN+Q4yGhgYU9NsmSI4HB/3xRm+zSVjLISKVlHCFNtS/isjfSAMyRJQGqC6hzub3rE1fEgecRdvtjBnSQEwK+ab7CKUdbvKEvk/VXKYW9zERwPu1SWpK/YVC77gLBzRiosHHz1+0KTnNu9GPiCCdhDy9bLy2KC8uiD9OMiupnAxBnPJk72afExk2tZ+eOPAiW/dQex+XfOo1PocHPCgeU6RRpdFCPvnZuc7ZQkv+OK0E5wUQS85bIHBiwHBhYdo3ch72dzIh7FpjB4gbWazNhK3XoUZct2tRAqdd6qmpr9SWyFy46mWJ6fXBtUreLbIHYFeX1gIum/Io5QrfS8RVUuTmZoJZFBJiooehcWrrtA3P7dzhaPUDoTPKXsm/qcjWxTN732VrPR9aI8Nay6RFiQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 15:26:47 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] mm/damon: core filter runs before access pattern in
>   __damos_valid_target()
> - [Low] mm/damon: commit message misstates parameter added to
>   __damos_valid_target()
> - [Low] mm/damon: redundant damon_sz_region() assignment in
>   damos_apply_scheme()
> --
> 
> commit 65ff401f1d42c531dc70b0b39a702a59a8905c6f
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/core: apply damos core filter in __damos_valid_target()
> 
> This commit moves DAMOS core filter evaluation into __damos_valid_target()
> and splits out damos_access_pattern_eligible() for callers that only check
> the access pattern.
> 
> > Treat DAMOS core filter as the primary method.  Handle core filters and
> > damos_access_pattern together in the central region selection function,
> > __damos_valid_target().  Update __damos_valid_target() to receive
> > damon_ctx, to allow it access to core filters.
> 
> [Severity: Low]
> __damos_valid_target() already received struct damon_ctx *c; this commit
> adds struct damon_target *t so it can be passed to damos_core_filter_out().

Good check.  I will fix the commit message.

> 
> > diff --git a/mm/damon/core.c b/mm/damon/core.c
> > index 2766ebec01501..b0e9325e032b6 100644
> > --- a/mm/damon/core.c
> > +++ b/mm/damon/core.c
> 
> [ ... ]
> 
> > @@ -2550,6 +2554,15 @@ static bool __damos_valid_target(struct damon_region *r, struct damos *s,
> >  		r->age <= s->pattern.max_age_region;
> >  }
> >  
> > +static bool __damos_valid_target(struct damon_region *r, struct damos *s,
> > +		struct damon_ctx *c, struct damon_target *t)
> > +{
> > +	if (damos_core_filter_out(c, t, r, s))
> > +		return false;
> > +
> > +	return damos_access_pattern_eligible(r, s, c);
> > +}
> 
> [Severity: Medium]
> Can running damos_core_filter_out() before damos_access_pattern_eligible()
> cause DAMOS_FILTER_TYPE_ADDR splits to break region size checks?
> 
> For a partially overlapping DAMOS_FILTER_TYPE_ADDR filter,
> damos_filter_match() calls damon_split_region_at() and shrinks r in place.
> damos_access_pattern_eligible() then checks min_sz_region and max_sz_region
> against the post-split slice instead of the original region.
> 
> A region larger than max_sz_region can then be split into a smaller slice
> and erroneously receive the scheme action, while an eligible region with a
> narrower filter overlap is falsely rejected under min_sz_region.  Regions
> failing nr_accesses or age are also split before later schemes evaluate them.
> 
> Checking damos_access_pattern_eligible() before damos_core_filter_out()
> would preserve the previous semantics.

Good point.  I will update this code to check damos_access_pattern before core
filters.

> 
> [ ... ]
> 
> > @@ -2896,8 +2909,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
> >  	}
> >  
> >  	if (c->ops.apply_scheme) {
> > -		if (damos_core_filter_out(c, t, r, s))
> > -			return;
> >  		sz = damon_sz_region(r);
> >  		if (damos_quota_is_set(quota) &&
> >  				quota->charged_sz + sz > quota->esz) {
> 
> [Severity: Low]
> Is this sz = damon_sz_region(r) assignment now redundant?  sz is already
> initialized to damon_sz_region(r) at the start of damos_apply_scheme(), and
> nothing modifies r in between now that damos_core_filter_out() has been
> removed here.

Correct.  I will remove the redundant assignment.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203150821.730276-1-sj@kernel.org?part=2
> 


Thanks,
SJ

