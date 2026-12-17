Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30CC0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Ryd7lFhk
Received: by kanga.kvack.org (Postfix)
	id B40836B0653; Thu, 17 Dec 2026 16:03:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B17DF6B0655; Thu, 17 Dec 2026 16:03:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2D9E6B0656; Thu, 17 Dec 2026 16:03:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 824AD6B0653
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:03:50 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D80A7A7FFB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:03:49 +0000 (UTC)
X-FDA: 85554701778.27.4935D30
Received: from relay.hostedemail.com (unirelay10 [10.200.18.73])
	by imf13.hostedemail.com (Postfix) with ESMTP id 17FDB20018
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:03:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541428;
	b=HW3NGhatGHpceFD5wYunhccp5YEhL7uScOSeNl3cJV0y1lJ08aS/rsqdgTJGToXaTcLOnm
	HOVWl3F/3pkNjg7HhKP7zdOqN0kcQjctuc/lkeuF2xYsogDniX7d5ChY1FZghNR5jxYlYY
	mhFJr2mRk4bwXLEQq6kuKJmKQjq1ci4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541428;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z9bFnyteJmJ8CeikCcn9OCIkjvTAYWtwE9wlOqt44sI=;
	b=T58NKG/fMR6Pjeb8JUfrYoCs2//B2Kd0fmfCqQOLAx7uJxfk3fc2QUV3Di/VomvQyLkKL3
	o7zrjCtUf2SKL9JyiLK32tlZZtWrgwYLvD4hnCYeukZSLmV5GfJD1txhXCGMm/+VZ+CaXI
	Lj78di/GL45fvoPGrSYMGBey6wpdonM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	none
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 248B8C04B8;
	Thu, 17 Dec 2026 21:03:47 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 0998E20010;
	Thu, 17 Dec 2026 21:03:44 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:03:43 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
 linux-mm@kvack.org, kunwu.chan@gmail.com,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Message-ID: <20261217160343.4e3ffc35@gandalf.local.home>
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/VTW7T66CPq+EibCzkC4buLY2aHGRJlxE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=z9bFnyteJmJ8CeikCcn9OCIkjvTAYWtwE9wlOqt44sI=; b=Ryd7lFhkXc9Acnb1/2PIrOuyuFfbfDUBDPCxVEfr0wCGDY/7PWGaotwLFVR41JZwU3TsuEp6cHeBkmKj7AbFnagyXCATSzzipzBRQIVIf8VlTF2jczan86R2Xh7+yeveQV1L+11khajJ7Loa+p0Pys1HSb0KBMzFD3oU7SXZjtI=
X-HE-Meta: U2FsdGVkX1/tKj2TxGtgJelXilsdUULVuM2GMmJ+hBEqpgI2FXwnjDWJxw9ZNjKIE79V2lpMEpOQWGgWOJoUOyCn0fX+abpKDrP44v0iMtmiIxoSr0ejtLvbRkLudcb+J9hnXNo24QpdIAiB5od8ydPD+NiMrdMteX5GBTRfSbSKRv+G58R/WYRVCM321ntlSn43JRFPtxtL/7PPXl7QuHuaJn6ej9lmWAlM1mITvmga/RFqXwRd9nRkHiuLY+C8c5oWTzpWXGQqXME1hRF4W7tc8sTk5Q3QaRhbKeJYWlWvonEQMuJmocfyllPwWi+25KgaFfBrtLfyuzJ/2Qlm4J02G843uE7R
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 17FDB20018
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 63bitr9zho5tif44qfon8ej6e3u8jkgx
X-HE-Tag-Orig: 1797541424-488352
X-HE-Tag: 1797541427-844985
X-HE-Meta: U2FsdGVkX199TawYE2lxOMJBi2edriyot6Nx9/OjZnSKmJQjRhi080h21qhf+SLTJeFeCJWh/dSxJVV5RIdpiJrAO3cQyrmtHN6GgiN7GtAovcdBanYl+a1qfKRJ0OQukjqSRL4+L0wuCLQygHXgNeBSgigf4vdWnb6dRPKJXwjvawl3xryw3baVaouq++ExQ0Vi7llEapvDaNPlhMd0IygX9BGKYezBUD5xnleZX8FzebfgUozOtgfFPJSSVKd8Ps2ODhDe5kZZ9iNs6hPfhN/QSdbrUzwVxbjpPaSywxO58c3RkXpWFZ5Jf8b22C2GwPjIjsQvmUEoUzyZ/lujx81BfyWbfOK19a1G8vT07mU8jIvdMaJ2pe2GGlenM5Px7TxASLi+Dw2NtWWSOxeV8fMClujb3OwOqYo8uM0g2JznJENBtbdqjjFfK/Eg3kkQHqWINkqzqynVJUoCRVi1Zjw+Dxxb7tZ9fGqC7h1k6OF0cyjZR8JMQuKAc2m3V0nPuyrI3ij4f6ljNi6CwEjxW/BQC2/j+UMyYp1ORWjjSG9t7Mq/JElZ7MVDg90+8CfRgwv6DmAgq/k8aIwFR2VfilqlEzxZ0Ib4d5WxFBZtbE9OyOwW9Lr201n0JGmRF9H6/d4HHYuKzInc83wULztaAIDFKpER+KWwkKg8uLqag2QLJGk1luTFmoSugqyoEmP17YkixLq9RWbPQrp/zzaCn5hSQSVbxgCU6CA28Vtgg2EFi4LnKnLp0Fh4Pw2I8kK5HOzL1mKGog+linVJ6vbO/xASuj/or3yBziZ1FTLkq2N+2PSjACcpS5+0BF9St8pAA6kjOzU/lSSchJpIQt+/TIRynhyIgjWTNFopTAImAw6rX2NOAEvVW7gxUquKr01AjYW0g3E7JOoo62J+XOuXzKCSqQXEwkfGrFck2QhLT3tpfDjFMg4L6hb+huYx8qOFnEQ2I0w6RKJj6rmaJsY
 eE3IwhH1
 nQeBVAzbiHN7DQSmPmtihqO6kORUS5se3hC+yoWOBFu0JT7TXhuMK5gaceoZ9UP0PAFFfryuqWkFH8w0Q9A1/heZBrm7/DapuVo5KSRFecrKyKhADHmDb6AZfbjlSo85nvQONBVYbjxHNrrp2S9B/vxjQV8Rw3/DjUDo+rbswWigG67KWVWJkwYjaxPnua3snZ9JAdaVWpMluz4yCMY+BD4qSHa9UQ2Xab5sX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 12:58:38 -0800
Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 9995df4d9a61..c0fe26e18af8 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -3424,18 +3424,54 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
>  		goal->current_value = 0;
>  }
>  
> +static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
> +				   unsigned int goal_idx,
> +				   struct damos_quota_goal *goal)
> +{
> +	unsigned int cidx = 0, sidx = 0;
> +	struct damos *siter;
> +	int nid = NUMA_NO_NODE;
> +	u64 memcg_id = 0;
> +
> +	damon_for_each_scheme(siter, c) {
> +		if (siter == s)
> +			break;
> +		sidx++;
> +	}
> +	switch (goal->metric) {
> +	case DAMOS_QUOTA_NODE_MEMCG_USED_BP:
> +	case DAMOS_QUOTA_NODE_MEMCG_FREE_BP:
> +		memcg_id = goal->memcg_id;
> +		fallthrough;
> +	case DAMOS_QUOTA_NODE_MEM_USED_BP:
> +	case DAMOS_QUOTA_NODE_MEM_FREE_BP:
> +	case DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:
> +		nid = goal->nid;
> +		break;
> +	default:
> +		break;
> +	}
> +	trace_damos_quota_goal(cidx, sidx, goal_idx, goal->metric, nid,
> +			       memcg_id, goal->target_value,
> +			       goal->current_value);

As this tracepoint only gets called within a branch of

   if (trace_damos_quota_goal_enabled()

It should use trace_call__damos_quota_goal() instead as there's no need to
have two static_branches for that tracepoint, when one will do.

-- Steve


> +}
> +
>  /* Return the highest score since it makes schemes least aggressive */
>  static unsigned long damos_quota_score(struct damon_ctx *c, struct damos *s)
>  {
>  	struct damos_quota_goal *goal;
>  	struct damos_quota *quota = &s->quota;
>  	unsigned long highest_score = 0;
> +	unsigned int goal_idx = 0;
>  
>  	damos_for_each_quota_goal(goal, quota) {
>  		damos_set_quota_goal_current_value(c, s, goal);
> +		if (trace_damos_quota_goal_enabled())
> +			damos_trace_quota_goal(c, s, goal_idx, goal);
>  		highest_score = max(highest_score,
>  				mult_frac(goal->current_value, 10000,
>  					goal->target_value));
> +		goal_idx++;
>  	}
>  
>  	return highest_score;
> 
> base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8


