Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 805EC606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvYMfrIG
Received: by kanga.kvack.org (Postfix)
	id A7A0A6B0662; Wed,  2 Dec 2026 11:31:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2AEA6B0667; Wed,  2 Dec 2026 11:31:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 966926B0668; Wed,  2 Dec 2026 11:31:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F2046B0662
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:05 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AAC171603B0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:04 +0000 (UTC)
X-FDA: 85499582448.26.6F6FEA0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id C9EBD1C001C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:31:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dvYMfrIG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796229063;
	b=3e2rGsjq5N1qbmiTBrFhcfx8Ur9BQ3XzaqDZRAVVTGLzAYH3moO3zMX3yJcqc0z1FemJJ7
	5lj6At8zMfMLMiaYxcnfZ83or/Oac6nT4vgE3ApSZU6djgW8mly2mMDCakpny6NP5FlP5s
	Cn8fWilUasdANZx+3p+LQiO3bDe5BNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796229063;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4LCiOM9u4YrEW8Kr1FO4zUo1+yJOjDkbnpgQ1dp+/2w=;
	b=cMO0CEDukyruBPKSVa1XtPpnLaE+5fzlqRMKkcTW+lKbxfnhlyk8eXbtajjyh4NR603j1T
	8Eds4PtsSsGrhxoBg0FqWRAj/ZJ50qp5y0QQjIyUxnuI8s6tsAjklGWKQzciuu1NMoPsd0
	Bi/Jpv1DazEhHuz/KVdPjw+qfooIFss=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dvYMfrIG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1593641991;
	Wed,  2 Dec 2026 16:31:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16BC1F00923;
	Wed,  2 Dec 2026 16:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229062;
	bh=4LCiOM9u4YrEW8Kr1FO4zUo1+yJOjDkbnpgQ1dp+/2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dvYMfrIGcvPJmCokry5Q631UfjbgcbDAhdmxAqbyTmuT4lUo/oMm64luactDLYRAG
	 OiUjVk/Vse1E2YBPS2CQHXOGQM6M7ewu1HfpjY9M/UHSNxGjVn62QjIGEQQQL1K0Oo
	 IuEiX8xLk9zTmFoa3FYsCQCajWGZSBbVmJIxq9E++ITUayIH0Q8WzfKlvYAzNLVKnM
	 KAZ6UIax1ZkhHLdlIFgyIGiGz6l77iYLrMjMxp/vWdW+VZKNY7v+8xz/Sg8Gi/QFyY
	 Nqdz8VVpJDnz7eHgKOvw9XCxNODcY2zoMtpx7eMaTadlOQQ3r+1oe6IZyhl+2MICvm
	 tSDFoC/wdmxQQ==
Message-ID: <sashiko-outbox-246217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before
 retrying reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>
Cc: "David Rientjes" <rientjes@google.com>, "Ben Gardon" <bgardon@google.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, mhocko@suse.com, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261202095450.296675-8-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-8-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:31:01 +0000
X-Stat-Signature: dw874jgxg71r5616ixupfxqsc4umw1hp
X-Rspam-User:
X-Rspamd-Queue-Id: C9EBD1C001C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796229062-445974
X-HE-Meta: U2FsdGVkX1/5ZUlPBSBWQsp97EuxE1kbS5x9bdtirI5k4W5DWcAtiW5nyTcs1TG/DQob7qpXHHz28ABvCVpP6PIFlasnBYKkc8KbmLJrjkpjnRfIKwqhfL2rPSz28yGxbm6C5vcM9pJInVTf+AX3hZAQnEAKCW9HYTOZHFZUULP/m8FjIVSQmdW8X6sS32kFlgCph5lQ6mnNb2F/yrQc0Y5fPXBjSJL9wIruacy7fdoMXZJ3J0ixi93z2BxEskbhfu1ycXCfucmK8lCozHd8Z1EfCv07Oemp5otgyskY3Dq7AbxS8bLNj/tGBKYDkVxNSKIktyohKUqrevo1RGB5JMcP/lC43xjAcbz1ZTT/Eduk4tzYiEBQh0NhWnAM48sJg+17VqybGhbB9fQaiD/I10qYGp8AhTZpC1cHj9BIIlht8KkWT2HMI8BzotTv9vyyTMhVD8xEtRU6DEQ+Jpde0tE95AKRR4CHioc+6UI/Zx3kL8f3wx2iD8bnrLkGwnfvBscJSWFEkXGXz7On2zWYJrrN9cEWdU1QG0SBKD4TvScl8GHLldOywZcfsmUz/OXZsBp9syWiNIcUu4UzB8/2MeE2tGwaqasAOlt6RweOKduvB1xevl8xoFKtbF9RPSW+j4dIe7w4CSE0RrNZR6F6MTjWj95hoz2E2zembbv0hcopnxLw8OsF1zaQPfaIuStoTvWF8wWxUzOcXFXkvapnlUoC29N45BHyUeJlBnhp2pAuFKUJQkteZnovJmgkiBG4AlGfRqwtxqyeSbWM90zYRQOMCgFlR+fWvZip9AEEp6kz06IMGl98bprQLnrd9wASmeTQ4nGKjYQ29fne8Xd4/U6liPMcO1osvldmD30MsXJMbN5JnGXe5r90zvAUBekagIm77dzIJZlObNyYjoVtyz2Kr4Smf5Mk7tTjRiG05a92SB43m3jKgYNYJKRUQHMF/RWV8Y6jCdWIWTefEO4
 IZGOB9cN
 oynrjyZ8kVsa4OUkzlyrPx65jjTBM+cy19k8pPUduKG9FwedOFTMyy656Ju+PbkcCszrbgbeq/NMnxmMCJdCb4Og5+N/p93TETclbgKH2F4yQm0T9ZqYnIUesTLtQLO7cT2Kiajjw0dI4RThQ3NVjUf4WOdKXQqnYRq3D4WkrPaxPsJ0Lgw28zuLiv1zSceAj62ZKFcEqpTQXy8bpGeJfKvqsPUnRZpxSuDKX2i0wWZlfXZmlssoi0kEVIEQUxzKmWaAXUCpEA23aA3yKJo1Dhnfd4XMg+J0Icl2y7q/JOeKDTHoqD3MHS1R+tZZSEV4sSeKuDw8XF4fXdwOxIYP+Dcf6zOiRI56lZQiaWpI940VXAwdOPLqbaq8XzYVot2O+98giuVZ1HzcqEsSkIEbrFYCGtxDPYcGq0pw2KX1Kv4K7CMjXB78xr4LjPF6uABc8JKk/6PQUru2QqIa+dU0viqOW4h+lMyxXabFnUtsMrL9/9cPj/Ap3LbT0AR721dvnbA8CqbATDhwrWloamAk3S0kSiW41q1PXJ/3WcCJlG6xCJOMNfScCHWePYPsmqiWgQhaxm6z8TeIhvtYFtki84wXL0ILzLEj49eXkjmsMRTshGEYb2H16fgLDamIQPtWvTzVS8Jr+QXrnFKAbyJ/Y1pOsjQRnrVBwpDZZVrbkSKKCj7w1ghSIl242AKfU1VItbfueO2jbENHnvRRpNt2RlmAAaOaFp2Ck/XvZ/yMHmZopy+pbBipvEwt5FTSpIll1JIP5b8A8VLNCookdladdHZifBX5QDPt/HnamiNjBM9xZ+1a22rEllf+mXg0bXS45yurZGrmgbbe1f9uCQzfu4cyJq7wJD06hac8Ueyfjc7PuMAfAQpGpxQiR1dHXooLKwppBRpmnICp9uk38PZEAWy2e70bEXImFA1u+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] memcg: repeated rcu_barrier() on every retry loop in
  try_charge_memcg()
- [Medium] memcg: per-CPU stocks not drained after rcu_barrier() in
  try_charge_memcg()
--

commit cdd0f5947203961fb686dca72c1e12849c882b50
Author: Michal Hocko <mhocko@suse.com>

memcg, oom: wait for rcu_call callbacks before retrying reclaim

This commit calls rcu_barrier() in try_charge_memcg() before retrying the
charge after unsuccessful reclaim, so pending call_rcu() memory frees compl=
ete
before invoking the memcg OOM killer.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index b75a61ddeded5..33d1e18abeda1 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2921,8 +2921,11 @@ static int try_charge_memcg(struct mem_cgroup *mem=
cg, gfp_t gfp_mask,
>  	if (nr_reclaimed && nr_pages <=3D (1 << PAGE_ALLOC_COSTLY_ORDER))
>  		goto retry;
> =20
> -	if (nr_retries--)
> +	if (nr_retries--) {
> +		/* Wait for any potential call_rcu memory freers */
> +		rcu_barrier();
>  		goto retry;
> +	}
> =20
>  	if (gfp_mask & __GFP_RETRY_MAYFAIL)
>  		goto nomem;

[Severity: High]
Should rcu_barrier() be limited to run at most once per charge rather than =
on
every nr_retries iteration?

nr_retries starts at MAX_RECLAIM_RETRIES (16) and is reset to 16 after
mem_cgroup_oom(), while each rcu_barrier() serializes on the global
rcu_state.barrier_mutex, sends cross-CPU IPIs, and waits for a full RCU
callback drain.  In addition to running 16 times before each OOM attempt,
costly high-order charges (nr_pages > 1 << PAGE_ALLOC_COSTLY_ORDER), such as
THP faults with GFP_TRANSHUGE on MADV_HUGEPAGE mappings near memory.max, fa=
ll
through the nr_reclaimed check above and block for 16 consecutive
rcu_barrier() calls before falling back to order-0 pages.

[Severity: Medium]
Can the charges freed by RCU callbacks during rcu_barrier() remain trapped =
in
per-CPU stocks without drain_all_stock() running again?

On the first failed reclaim pass, drain_all_stock(mem_over_limit) runs and
sets drained =3D true before jumping to retry, so rcu_barrier() is only rea=
ched
on a later pass after drained is already set:

mm/memcontrol.c:try_charge_memcg() {
	...
	if (!drained) {
		drain_all_stock(mem_over_limit);
		drained =3D true;
		goto retry;
	}
	...
	if (nr_retries--) {
		/* Wait for any potential call_rcu memory freers */
		rcu_barrier();
		goto retry;
	}
}

When RCU callbacks such as delayed_put_task_struct() or tlb_remove_table_rc=
u()
free slab objects and page tables during rcu_barrier(), they uncharge via
obj_cgroup_uncharge_pages() -> refill_stock(), which caches up to
MEMCG_STOCK_HIGH (64 pages) in the callback CPU's memcg_stock (plus up to a
page in obj_stock).  Because drained is never reset after rcu_barrier(),
consume_stock() on retry only sees the charging CPU's local stock, leaving
charges freed on other CPUs cached in remote stocks and still triggering
mem_cgroup_oom() in small cgroups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202095450.2966=
75-1-mhocko@kernel.org?part=3D7

