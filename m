Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0C47606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXwFCXsG
Received: by kanga.kvack.org (Postfix)
	id 7BD9C6B06BD; Fri, 18 Dec 2026 00:26:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 794496B06BE; Fri, 18 Dec 2026 00:26:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AB176B06BF; Fri, 18 Dec 2026 00:26:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3CD046B06BD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:26:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A279C160596
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:26:34 +0000 (UTC)
X-FDA: 85555968708.20.9942CBF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id F00754000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:26:32 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bXwFCXsG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797571593;
	b=nDt/oovZUEqVSvLSi+dKjdqQb09QKdXSpPKPKzepen6AXzDqofTyB62LmNvjTl5iUFyBAK
	kMH2LFNv+MZZs5jG4xgPR2TI9dWhlLO+tH+0YZckBo9ZtL2V5ZBd1eIN82WAt4pYj7pQmf
	Zz0qBO16EhOY9QX5CKXaW/iqXEJBfZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797571593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lUgJRAYVRFzz89FKjFQ224JtRYdwERg6Oc2k6XoJbKo=;
	b=buofWY9Zcl0D2CA7s0wuZEmSLCKV1rG6SQ5nLU4HgLP+s92Att1xNd57bkMyqu1mDZYJlg
	BPTU9xTFvQAwehHfemIP/mvgVVMkWA6B35w/myBBF60kvxzM/Iwn7WYK2LiUfr2YnIQd1m
	yYe6dYh38f6YKbXJ9EZr78CEm/y+m4U=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bXwFCXsG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F209C40620;
	Fri, 18 Dec 2026 05:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928751F000DA;
	Fri, 18 Dec 2026 05:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571591;
	bh=lUgJRAYVRFzz89FKjFQ224JtRYdwERg6Oc2k6XoJbKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bXwFCXsGMEVEMW1qLO+cAjnyumI5eFbintg1vqEmueZknIh9zLsnRImY0rF73jWkt
	 haN2cBhtKOvDerOmrITsUNzaOSK20Np8UCcOc9Tn7SvjTk1xUDke18+RYqkitSWfMx
	 ynzfOdICpnNR4oT77OlHbVs0pHz0P+vUtJFFBcpBIUF+E9drLrmaFFXcsMgdf0k9xX
	 lJbKiNMpWiIogoKYujYDjY8rrm0VMen7l0DYFvD5l9Np/RSyecqvaNdw9jFASo2sZs
	 fj3QMykQGSMirKrCsNH/yWboaRqpIkcUnE4dR0SpV32LnmOaT0gI4Wz79I3Eb8hbFy
	 wHh1R+WLZO1Eg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 21:26:24 -0800
Message-ID: <20261218052624.184380-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: F00754000F
X-Stat-Signature: duhztigq5psoik8uutc3iithms17ub3x
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797571592-588060
X-HE-Meta: U2FsdGVkX1/a3mgDhVL4cED/txZzZ0ZE/ImImzq9fazO0N1ck2fT07n8J0WOpnAnEHrf0p67X79E7Y41SR4kwDEBU4pOcupaoyooPzn5Gi2Y+hX8UteS9c0CPnMcwcz8SoHTcyQ1VByIO0fiRScN1+NyO27U7C3eiXfI40SgIneWSfubF51sz7P5RiRCdwL9XcpskY5EyZv+p3sOsZk5On/gDIzzLqtR0blgFilGCiE3JBZYAYAN5z/HIr+Yx2BaIow7S+7n9RJXR8jw9Tm8EyGIsqd/qs/yicyVpx7jxqGC1ZcvZyCYFQ6EgdYttOCetuzLrAj7zpZMT+c02jUKdAwKMrZ2x5NY4dxxBDnqlNIsgDrUxyqO5TgvCs3OjlXh7B/InfsSQIE9RJqVY2O3o5qfpxbcINhTYjGNaZOmgG9B09pOW8N9qUGTOq7ujkFXvOVXQElyMCVjzG0EZa132Mb0KXrq94BK25Ewz/0Lryq2Bhrxk4hq6g8iQ35d0AzqylcgphE8mic+62BGKnd210W38BMajYrK+zsfGimSG2xg6QO5C6upC6YMN0FO0ec2WCXqy6ffqQe96ZcdvPAJAzZy8/w0Wquhv7urc1FlMn8J9QvK+dNc4OS1VvuMxlVXOCZS5WX5PkxGv1O0q/dSKVLxM4JdVOtFaqhQndrCJrNIL1ekZViUNkG2wmTss7IBzdn7fkhz7Y0VWMSY80x1U4CNF524mm2G5lK5XzybIYj0jQ14WkVubqkak6qJZje9gwoLxCH2Sl1zk49ukjw2wJ6M3BFwj35qz4YRfoKL7eBf5p4vGEjSoqxYpgXOHtWupsAg0mvHfJajNaaOno5pfJYRQQ9MYh8kiO21poBjcKvXDDfDc/Ys4lphi63uO5YAuOxFMY+HUfZPRZuQk9iux9m/VOBvbpzdPdJlKITAt+xbxQ8Dmy8QFdqAGP3PiWq/fP+n1ZovjapBJ33zCJH
 IrTNZty2
 RpIoZGrJQMOsnzQoqjlu8SnrDpyGvRXOGSrzqkERkyd4gzlMbyaCsYhHr2BhxllZnkx3ARUXUgf4RDtJwf3VJUvjvWql2Ic9caQQJ2j9G0GmBh9uAOm8DIIxMJfJnoMEZYkq8411AV6DeVZv44b+0YbyPPrm2TVV7UKfUrPgxT4HbuUPLM9LzI0D7ewUt1o8vUfPvhrCWHprjQNiOoSA0GlBuwGnMOcXPTK4r7F7HSpQnXoi54QeJItLlhXHxMJtCzN8WUbJGHhGoe1H7nedEQYvwCOy6+q4GUSQhr7q5sJQWx7ub9xqIdtAVvD3aqtrCfmKOV9tT2tXF53ccIGvhNVPJYB8SLKxsN7u42Hen518dXVfatRDuejie8YvBE/Rfj1aGLQAm1BLW3IYzwFpaR/QZARb/hxDfv5mhs17EsWXwP8ZY0wzWnuQOCgupA4lJmjF8i1s5JusnKRUK+vSBGyd7QJroMYkAgR2cox0zULtlRbNxOpU2rDP7bXJyJxVemsFhXKWrKIYYhl8TmOlT1bDyTZAgs/kHj4nYg8g0U0wybPXwlp0ilkUuCKUiud4o2JT3alUfiVCCEWCJDskyIwKj4mb9o8ZxkZh4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,

On Thu, 17 Dec 2026 12:58:38 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and the
> current value of a DAMON-measured metric such as node_eligible_mem_bp is
> not exposed by any other interface.

The problem description makes sense to me.

> 
> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), the goal's
> metric, target_value and current_value, the node id for node metrics,
> and the memcg id for memcg metrics.

But, do we really need to provide metric, target value, node id, and memcg id?
The user already knows those except memcg id since they set those values on
their own.  They can know those for the given trace, based on the traced
context/scheme/goal indices.

They ain't know memcg id, but they know for what memcg the goal is, since they
set it via the memcg path.  So, I think that is also not really needed to be
traced.

So, can we drop the unnecessary trace values?  I guess that will make the
tracing slightly lighter, and more stable.  I believe it makes it more stable
because we don't need to worry about future extension of goal structure for
additional fields.

> The current value is the one used
> for the score, after complement handling.  The node id is NUMA_NO_NODE
> and the memcg id is zero for metrics that do not use them.  context_idx
> is zero, as for the other DAMOS tracepoints.
> 
> Suggested-by: SeongJae Park <sj@kernel.org>

The name should be updated.

[...]
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,43 @@ TRACE_EVENT(damos_esz,
>  			__entry->esz)
>  );
>  
> +/* Per quota-goal evaluation. */

Do we really need the above comment?  If not, let's drop.

[...]
> +	    TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u metric=%u nid=%d memcg_id=%llu target_value=%lu current_value=%lu",

Please wrap the string for 80 characters limit.  I know it is fine to exceed
80 characters for strings.  But because we already did such wrapping for
damos_stat_after_apply_interval, let's make it consistent.

[...]
> +	trace_damos_quota_goal(cidx, sidx, goal_idx, goal->metric, nid,
> +			       memcg_id, goal->target_value,
> +			       goal->current_value);

As Steven suggested, let's use trace_call__damos_quota_goal().


Thanks,
SJ

[...]

