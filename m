Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D415606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkVkNoS6
Received: by kanga.kvack.org (Postfix)
	id E614A6B079C; Thu, 10 Dec 2026 09:45:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E12756B07AF; Thu, 10 Dec 2026 09:45:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D28226B07BA; Thu, 10 Dec 2026 09:45:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 650986B079C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:45:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B0BD2A0799
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:45:51 +0000 (UTC)
X-FDA: 85528347702.08.75431A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id F1ED540010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:45:49 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DkVkNoS6;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913950;
	b=KPMIxaVVwabRmHayaTA8xkVW+iVBHh00NRD+rjrppYFHaA61hEsbUj9SZVjsLEWbpmTO4e
	pBL3Srvo0Un0SFEiwdb2YmqAcYQxmlDpV2b4vXGM2E5Pu3xseGyjSNsBRMiS7hr6KLhwB5
	mrtWc6MDZoVlgVNjxsW7IyD7+fpW+1U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=09Q4Fb8drzQsqxVhQbj+Cm+RpA2Bwp8HpQ6yADWduus=;
	b=qS8zmoxuLmDNWhy+aNPwniy2646P9pBsqO3UZyowLD0ytmyb5yx2PlRiMp8WOBbXCNJU7X
	zbFUP2Dk4JD2LXaOl9rLFC0APsMYwBQ/Ndihzp+7951lxtNT0OCp4bJmZLR6rJ5DxgeGpO
	fB6XmCHSIRBJca1cLNSbWzPOhKnFx0w=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DkVkNoS6;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F923442CF;
	Thu, 10 Dec 2026 14:45:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3011F00A07;
	Thu, 10 Dec 2026 14:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913949;
	bh=09Q4Fb8drzQsqxVhQbj+Cm+RpA2Bwp8HpQ6yADWduus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkVkNoS6ICtwKNTwVesffWEviACGI2piAFfyqdAQuCaeVJny+JK5DeMudmqOajVaW
	 rocxPk8o74t9/GGD1nycKHv1CR7yOUxBUc9hBmE9XgiplDwbcfNB4nzABHXhVLwGyR
	 WcHWtJJdPac7ZMGtS9OlYO//Cij7ceqVT0524bhRlieKWN1hW0e/rf8yI7SkhfJVdz
	 JgmAl1SYIr48sDrfmlx0BgzxsA2pZFtFJ7C+invlI6CFHwMAN03qQ66t6rpqdiUlXG
	 FjvVzD+a4irIpFYks9qI8mKMBA0qkEovUaK++MdEcmlix+RDoZRBgbpiCzIjzAJB6j
	 x7IOTzRfkdymA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v2 1/2] damon/core: fix 32-bit overflow in age and intervals score
Date: Thu, 10 Dec 2026 06:45:40 -0800
Message-ID: <20261210144541.28436-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210024934.1501204-2-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: F1ED540010
X-Rspam-User:
X-Stat-Signature: 61ictntqxgeg4b3sn9xkemjsmz991jkp
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796913949-838324
X-HE-Meta: U2FsdGVkX1/sPKmZ6/p5aIonHBeF5nHZkLaUmDvtzaw/ms6089Mj6+DS5RTyh2FfNgIg0K2mxFTQCJSqybngOlaTHpyrUZKeZF62dIKYZ3sEtFyZfOxCsv9sHWfuqtH/nc3W/klyVUpzgTC9fip9pg6HyFPEiHsbY+9XxJN/N4KTQK9NntL33Ayf7J+5d47ZRXCeNzNR5AwEbjxTVPesclv0ePoGJh22GfQUDtTbmTXhc5M7Kluo2zvmOILTwqHMVW3HYNcu225L0YLWbiTsztkYGGSArL/enHui5+zk3EGyuHb2aawfLx2ARCA2o850vNhPlO594gHLf9HFLu5JAM7+hMPGf3JOJ6B0NJcRqVJVVTPou8V4eqZCVp/IEefzCvn/wNBfGERtZIvtpx+gq5XRskJBzGS9fDUJCbwX/zyG+17XJBoWVVnuUulTk2H6YhnIMgo8OrVyYac7/LJUqTVtDvZUYJw9Sqe1Y5MFnjEctbfyOkUv0vUQsN2lbr/s5XG/6aSYy0b/c/74Jxqb0iSV4d45N19Z/mRNLP6DLh9uWsZpNmg2SYVKXkxcsZebx7lLvNDxE5Cc1haBFBhNkYvignv/RxwuuwYvi1k35YzHlPszGG3NQxiXDXAWdGfp2Qfdch3QvLrY9PYn/q6irB22R/lhQf01GE84/ngAE29mfZueKMSFXWfy4DY8Zv+gXfeso6dZ9PGejo5bRd79xVLIutr7awPpb/7klPyouzsoozRd2+rNkHikrQo+eepdk/YmvDIz37/4pyc9Y/gcEGgsS8n3DPkVjwoq1EmOs9NsfWfr11ULUGJLdQC3XE73w5wmvJoO7G+7eAXtFLGbM7qT0F9CBGwt+un5QPnCXVQpeJrE0qA0OOy1FY2AeJ0BHhZTGKoxhTMV4JB2wg7f+M5nTftljLhOkdyzfWhka7vD30K5gvPb51E4EyBLKy/Cf18IdN78sty8RCAi7tT
 Ve7qP4mr
 VdINKOmljTXMdcqg6Aiu1uPVEKKOH/uQH2f+ZwGSYqz4VLKgJYg7WrMbVXzllqdiCeMtN4jl1VKlV3YLvDOaprsh7UBeUKJQnxmTitVwjeS5+01l58uFpvs6QhyTTjoNHx2ZRaA1+MifwJBywnFbVu8gvvTzwkwY2FhBix7fg1CPT+YxsTQR71DEqYgBaHsMmJnZN5Bmvb9AmjvIOuD4nK4kBEP17JC/GX5F7G/g9jZvBYNcI8Fz4mfIhLslBc2qlBepnmepgoS+0w2MG7bWRHzeYzln1qvP3pnkB+xkUTuGKdaeAR0HYzwubXMnF/J3woC7kUMSDFPy7cNTSYYiAwBbFJuuT0C/gb6Ycx+ccL0xZVD/z/pCuKbFdHG67IRA0m8B9+9kA6L3h2tdB8XcrceSH2qVmnrlSFEbkBQwoX80PsaeOnvFEpwXPyiISzB8UUlEu2ricAMEewrQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 10:49:33 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> On 32-bit, damon_age_for_new_attrs() multiplies age by aggr_interval
> in unsigned long, which overflows after about 72 minutes of monitoring
> with default intervals, producing incorrect age values when monitoring
> attributes change.  damon_get_intervals_score() multiplies sz_region
> by aggr_samples in the same way, overflowing with regions larger than
> about 200 MB under default intervals, producing incorrect scores for
> interval auto-tuning.
> 
> Use div64_u64 for the age conversion and u64 intermediates with
> div_u64 and mul_u64_u64_div_u64 for the intervals score calculation
> to avoid both the overflow and 32-bit linking errors from raw 64-bit
> division.
> 
> Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")

Seems this patch is fixing two bugs.  Could you please split this patch for
each bug?

> Signed-off-by: liujinlong <liujinlong@kylinos.cn>
> ---
>  mm/damon/core.c | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
> 
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c33..046f9acb1362 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -991,7 +991,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
>  static unsigned int damon_age_for_new_attrs(unsigned int age,
>  		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
>  {
> -	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
> +	return div64_u64((u64)age * old_attrs->aggr_interval,
> +			new_attrs->aggr_interval);
>  }
>  
>  /* convert sample ratio in bp (per 10,000) to count */
> @@ -2379,20 +2380,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events = 0, access_events = 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events = 0, access_events = 0;
> +	u64 target_access_events;
>  	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
>  
>  	damon_for_each_target(t, c) {
>  		damon_for_each_region(r, t) {
>  			sz_region = damon_sz_region(r);
> -			max_access_events += sz_region * c->attrs.aggr_samples;
> -			access_events += sz_region * r->nr_accesses;
> +			max_access_events += (u64)sz_region * c->attrs.aggr_samples;
> +			access_events += (u64)sz_region * r->nr_accesses;
>  		}
>  	}
> -	target_access_events = max_access_events * goal_bp / 10000;
> +	target_access_events = div_u64(max_access_events * goal_bp, 10000);
>  	target_access_events = target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	return mul_u64_u64_div_u64(access_events, 10000, target_access_events);

Sashiko raised a concern here.  Could you please address it?


Thanks,
SJ

[...]

