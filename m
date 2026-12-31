Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1910606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKd1uKkb
Received: by kanga.kvack.org (Postfix)
	id 133E96B05B1; Thu, 31 Dec 2026 05:00:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 103F46B05B2; Thu, 31 Dec 2026 05:00:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 019C66B05B3; Thu, 31 Dec 2026 05:00:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C0F716B05B1
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:00:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B7E81120D2A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:00:11 +0000 (UTC)
X-FDA: 85603832622.30.86A9505
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0586220006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:00:09 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QKd1uKkb;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798711210;
	b=51Imxsmg7R1ADfPaL4yTSN1salS2MbIwQJIS2w5sY9be8PiPSUWo9Zfzbd+iPZWmElYDty
	eQzNNbFfxh9+XKJnw0cWqIEVjaaMQCtgTPKlIjaAV4Ikf8oNqb+NS0fRxwq2pUpWkbXQNQ
	UUs02x0AXggyZYRGkxC7gerJQhGUjUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798711210;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lDYqezmwu7Mbz4lVCgEQeUvH+xiJXC6kO6eWht8uwPI=;
	b=T83oMw6wPZ/KlALKuZZSRbuWegS0QmMPMCOedCRjzFAGZtLKRV6BYIzZvEKjH3m0R1//Pz
	Wxq/f5lsSLTUsU5OxYj3t0l/5z1/UxiXQPokerwn10iwVKgh02sv9nWy2soDAzairiNsCN
	4fklGlLUKqpW9pSjOosEElkHLYYxFMY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QKd1uKkb;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 549F6601B7;
	Thu, 31 Dec 2026 10:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A1F1F000DA;
	Thu, 31 Dec 2026 10:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711206;
	bh=lDYqezmwu7Mbz4lVCgEQeUvH+xiJXC6kO6eWht8uwPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QKd1uKkbiFex8kAJD3ncPgMaWpf7pK0pp2RbjwhdWOqyowJW639KC7EH3XGamdtJK
	 hz0YKhZikvBaWoJRVoAbJtkkG8vN6pvO2XYdtYCKLRXVkLNUcWcqDgnBv8SELPypwB
	 N+mycgNBdyQB4RGsJFJ3S7Ewg2Iy4AhVLrvsac1RIS50HfFo6FpyrhvWWCvj1HYSg3
	 iGpoh6M5agzrcY0CzhHL1kQ2qOFo29Xx3vYLM0cEMIItNy1T1o9WLxisWruYNvTPmG
	 M7fFT2vE1xfRi/V1dw5oUN+J8CdnqTjsCqtJYvtfaJb7lZFqu6A2Xo0F52eeqlFVgO
	 J8ehdwjgSyK2Q==
Message-ID: <sashiko-outbox-293835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] memcg: do not skip draining completely on
 contention
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, linux-mm@kvack.org, "Robert
 Kolchmeyer" <rkolchmeyer@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin" <guroan@gmail.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Michal Hocko" <mhocko@suse.com>
In-Reply-To: <20261230095927.237372-3-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <20261230095927.237372-3-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 10:00:05 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0586220006
X-Rspam-User:
X-Stat-Signature: n8faaqxwfxxccpz1nxwe5ofxue6fz4j3
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798711209-336216
X-HE-Meta: U2FsdGVkX185eonvS/XHAo8/8Ymz5aM315REZnNbWQrXgUV61+XBIXdM6cXxDjf4az//1/JGdk+vW8LJzxNkHDWsCFEDsfekePGeF6mQo5vl3tGiP46Kz8fVf/yV9mJofYQaJbT6kX8Nz8QJ/lRaKOYZnZ93VPNuQBCD6pyWLd2F2Y9V4Har2EyymLbY97zc3vsI1sJHCYhImWy/8UIh8AzhA4i+kJ3lGv/ax/AlGrRI961OJLlX1Kru0U+epWTD/4JJOtMgqeadWje07+vVUUzF3lOqJRgljRCjB8wmo9shHL50oTz3IJ8jnQ3f0JmJDCu3p5LheRlrotFr7zGaCADRt+GjyDCnkOdZbFcxneM5Pk54l6jgXcne+1gbf26xdhNLuA2g5EtSAi2z0XZyrKQWN2avRql8nqoB4uP8bus30xjyTA4+WEPkNwouLpTsr38149Cs9ln72pmRL7IfNne1txrRcRzD7F+J4o02hKRekKVTDyrjKmQk3p8/GbhurTiUmWDnSlZLJVhQC6V6Uf+Ns25AwnaVF2CIG2u0znq7K59b5ahSoMtiCGrF5xFGPKDIWyjQFJm1v0n62U+1PENqZSt3eWC2wrv2DFXUZD000S7e/rABSzf9JKkt+F9b1o4vaRHpvJRycnWesCCpo14U1QYqXvnOFfC+x8LtzJkYUfTVrhcRUBoLpg1S3WhWLciBcDH4qSmVjNmRdlFroKS+eNvb7QzImS4oEBskCN0pDYruiuG6gppoxZNhgznXL7ghlFwTmoUxsU0Q9EmELyxYHEcs8NXq8rRSs27/Q+fIbmaVlmZ57lGyQuVZxf0Xx5kuvVVAGdVgy+B+9jzV5aWIlIfu4LxrTM771zcYcHiHPUQThYYCqSMfdaKjYFBTIHnRgJUx5dDgHkDnjNxaiEp5kECWX/p1ZjXCNLS5NGcJTxbboEi1mndu5Na3+2VUO2+r0jACyORGYzGY3I3
 wS518zXi
 2ab4Pj3f1tiE67SRarI0d9jpTqj7WzRSNNyto2o/O0RdxksyllJSRLRXH0le2n6ogDkp7gDDbFqpLoYLulD973WeqLzbVAk/PH/SBX2obqlygsbXd0xr1HTcHkXqC5dYsZpSjc2xTi4RlzBwK0WQHwXCkOq6sKIfkzyap5VDDbQvaPPNZehwaXhWyjnxeZ4G7+sHbvMigii/qjChpHSKDBVQVSULZ5oXM3SQtu31BBcWljNK3XNs6KEy7x+AbGKVHd6IjGzKUIUcAr7OYfUSZKIhfA/jZM2tCB2J6UqLZaC+7p86HpE8iwtCzZL+ZXr7HddxBrJ9FKDjQXZ3HUTdJZ7zMrMQWVqXwjlIf3WqQTPl+x7yw0zact/lDsa7z2V84FhnO7iL2XJ5KVFVZezLHGFYGM91nstLfJlbuGh6udjGYDJPyUY3ditO2rdqcz9jBpgidWUH8/DAU+hHz39Lur35TdvZrQm1Ku9ofEXS+z8IMT+5zj5lfF55V+3mY3KfpLYJjVS4K4hGXqo3Nzcd2MnO3xA9vcdRr4vqAIdsB8H5ji9Ad4kheF+bcUNQPNbOf+nwDkw2IudrhYXX02t4ApbkvDQKBNdWYb5kgcSgUKF8j5YVaJgU7Axzwl+kSgpkSA79x64XeZkKZbEhaH5OUXkozl3XY/Ig2C9Di0Ct+BTxqOKeQDv6rZ5zAXEkbBKnU44b0GhUzx5U/O/5mX8cQJLGAbqeWTRq2t86KVQ+LWAlLOtvJBgfLxGuc7sUoAtlCgaDXKP/ha6t1VyKZLtK748Wf6VsyDVAlVaxcPvWmd8asSa6RcyYa3++yPCyRBOXHatKm50IpKLtu5gbgo3qSPXSrZnqzgJRMwVu9Swx8UuNxwKOMnPCxNGH4RhF6PyXlBVvj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: mem_cgroup_resize_max() fails immediately with -EBUSY on
  drain contention
- [Medium] mm: drain_all_stock() contention still triggers premature
  reclaim and OOM
- [Medium] mm: try_charge_memcg() skips retry for __GFP_NORETRY on drain
  contention
- [Medium] mm: drain_all_stock() retry defeats same-hierarchy drain
  coalescing
- [Low] mm: Fixes trailer misattributes bug to 6d3d6aa22af3 instead of
  b70a2a21dc9d
--

commit c3d00e8784e38ec4fae0ba63cd97b5d63c6fefa9
Author: Michal Hocko <mhocko@suse.com>

> memcg: do not skip draining completely on contention
>
> since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
> code") drain_all_stock bails out if there is other caller trying to do
> the same. try_charge_memcg and other callers will not try to drain more
> than once. If the initial run bailed early while contending caller
> ran under an unrelated hierarchy we end up reclaiming or even OOMing
> while there are pcp cached charges still lingering.
>
> Fix this by returing early returin from drain_all_stock so that callers
> can decide to retry later on.
>
> Reported-by: Andrew Morton <akpm@linux-foundation.org>
> Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining c=
ode")
> Signed-off-by: Michal Hocko <mhocko@suse.com>

[Severity: Low]
Is 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
the commit that introduced this bug?

That commit only folded the existing drain_all_stock_async() into
drain_all_stock().  The mutex_trylock(&percpu_charge_mutex) bailout came
from 26fe61684449 ("memcg: fix percpu cached charge draining frequency"),
and the one-shot drained guard in try_charge() was introduced by
b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocations under
pressure").

Should the opening sentence and Fixes tag point to:

  Fixes: b70a2a21dc9d ("mm: memcontrol: fix transparent huge page allocatio=
ns under pressure")

> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f2868885071..332b3ea6c99f3 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct mem_cgroup =
*memcg,
>  		if (memcg_is_dying(memcg))
>  			break;
> =20
> -		if (!drained) {
> -			drain_all_stock(memcg);
> +		if (!drained && drain_all_stock(memcg)) {
>  			drained =3D true;
>  			continue;
>  		}

[Severity: Medium]
Can mem_cgroup_resize_max() fail immediately with -EBUSY when
drain_all_stock() contends on percpu_charge_mutex?

Unlike the v2 callers, mem_cgroup_resize_max() has no retry counter:
skipping continue falls straight into try_to_free_mem_cgroup_pages(), which
returns -EBUSY immediately if it reclaims 0 pages.  When the excess usage
is held only in per-CPU stocks with no reclaimable LRU pages, the shrink
fails on the first iteration without ever retrying drain_all_stock().

Even when reclaimable pages exist or the contending drainer already covers
this hierarchy, skipping continue regresses by entering reclaim before
re-checking page_counter_set_max().

[ ... ]

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index eab8c54604d1a..cbcaaf543e0af 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2408,14 +2408,15 @@ static bool schedule_drain_work(int cpu, struct w=
ork_struct *work)
>  /*
>   * Drains all per-CPU charge caches for given root_memcg resp. subtree
>   * of the hierarchy under it.
> + * Returns false if bailed out due to contention.
>   */
> -void drain_all_stock(struct mem_cgroup *root_memcg)
> +bool drain_all_stock(struct mem_cgroup *root_memcg)
>  {
>  	int cpu, curcpu;
> =20
>  	/* If someone's already draining, avoid adding running more workers. */
>  	if (!mutex_trylock(&percpu_charge_mutex))
> -		return;
> +		return false;

[Severity: Medium]
Does returning false unconditionally on percpu_charge_mutex contention
defeat same-hierarchy drain coalescing?

When multiple threads in the same memcg hit memory.max together, threads
that lose mutex_trylock() keep drained false and re-enter drain_all_stock()
on the next retry pass.  Instead of coalescing into one sweep, up to N
threads run serialized for_each_online_cpu() sweeps, bouncing hot
memcg_stock and obj_stock cachelines and re-queuing remote memcg_wq workers
that flush all stock slots, including unrelated co-located cgroups.

Tracking the active drain target so contention against the same or an
ancestor memcg does not trigger a retry would preserve coalescing.

[ ... ]

> @@ -2906,8 +2909,7 @@ static int try_charge_memcg(struct mem_cgroup *memc=
g, gfp_t gfp_mask,
>  	if (mem_cgroup_margin(mem_over_limit) >=3D nr_pages)
>  		goto retry;
> =20
> -	if (!drained) {
> -		drain_all_stock(mem_over_limit);
> +	if (!drained && drain_all_stock(mem_over_limit)) {
>  		drained =3D true;
>  		goto retry;
>  	}

[Severity: Medium]
Can __GFP_NORETRY charges fail prematurely with -ENOMEM when
drain_all_stock() returns false?

Skipping goto retry falls directly into the __GFP_NORETRY check right
below, exiting to nomem without retrying drain_all_stock() when contention
comes from an unrelated hierarchy.  When the contending drainer already
covers the same hierarchy, this also regresses by skipping the retry of
consume_stock() and page_counter_try_charge().

[ ... ]

> @@ -5056,8 +5058,7 @@ static ssize_t memory_high_write(struct kernfs_open=
_file *of,
>  		if (memcg_is_dying(memcg))
>  			break;
> =20
> -		if (!drained) {
> -			drain_all_stock(memcg);
> +		if (!drained && drain_all_stock(memcg)) {
>  			drained =3D true;
>  			continue;
>  		}

[ ... ]

> @@ -5114,8 +5115,7 @@ static ssize_t memory_max_write(struct kernfs_open_=
file *of,
>  		if (memcg_is_dying(memcg))
>  			break;
> =20
> -		if (!drained) {
> -			drain_all_stock(memcg);
> +		if (!drained && drain_all_stock(memcg)) {
>  			drained =3D true;
>  			continue;
>  		}

[Severity: Medium]
Do memory_high_write(), memory_max_write(), and try_charge_memcg() still
trigger premature reclaim or OOM on percpu_charge_mutex contention?

When drain_all_stock() returns false, skipping continue in
memory_high_write() and memory_max_write() immediately invokes
try_to_free_mem_cgroup_pages() while per-CPU cached charges remain
undrained.  If contention persists across nr_reclaims zero-progress
iterations (or nr_retries in try_charge_memcg()), memory_max_write() and
try_charge_memcg() still fall through to OOM while drained is false.

Since all of these callers are in sleepable process context and
FLUSHING_CACHED_CHARGE already prevents duplicate per-CPU work queueing,
waiting on percpu_charge_mutex (or ensuring a drain completes before OOM)
would avoid reclaiming or OOMing with undrained stocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095927.2373=
72-1-mhocko@kernel.org?part=3D3

