Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBE43606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHUeq0zh
Received: by kanga.kvack.org (Postfix)
	id B174C6B05B0; Thu, 31 Dec 2026 05:00:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEEB76B05B1; Thu, 31 Dec 2026 05:00:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A03E96B05B2; Thu, 31 Dec 2026 05:00:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 31C236B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:00:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 24487160C13
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:00:07 +0000 (UTC)
X-FDA: 85603832454.18.E57B6FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 33C6740013
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:00:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nHUeq0zh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798711205;
	b=n3wYF/0B4yTqKXeWl/I6qAgwDhi9yCG3WfiYsBW3awHc6x01CfL7f3Rji9J1EkNf8ZRP4I
	wFH/LcRoh93lmMnKQorRW2c/0pm/PPuWaTfTurefBmiRmhrVUQ1tCCe/crT/a/0XwBidLp
	TlHAzZQMAOfyFU8a5toTr6pZQ7QDPwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798711205;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ckJ2JAynRbZbIWHMN/hIGQZKM7+4Fk0Xlds/I5icR7Q=;
	b=FhdPWAQ2N+8IRmzvs9Kn+xUYRqZs3Y9hTWXf8Fkt79bCHAjh4G7pWiF5cvOr6XBfnssw8s
	krojQ5VcDppeePwhgCPvfxJ4VTq93E49pXzHqiQRwnpHIDK4yXJ9+w7vY5fCxUvn26SB0g
	eLHGWgA3HE99E3ZiJJ3vEKHac+032vU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nHUeq0zh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A986C4153F;
	Thu, 31 Dec 2026 10:00:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365481F000DC;
	Thu, 31 Dec 2026 10:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711203;
	bh=ckJ2JAynRbZbIWHMN/hIGQZKM7+4Fk0Xlds/I5icR7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nHUeq0zhmpOWO/S7QOsKXjvS5e2MOzMU6bMRtMAyQxlBDLoaQ37HbTIDF00cRFk8f
	 8caSvjAQBBzctBEpAsrSSK38PF27L8I83tafF4Ojc/2NWi8AC8Apq+J9lZn3OVQ1eo
	 4npRsRDHP3HGC0V6heqEj4TVebAiK/tJoEP2HweyvimBXSrk88D3O+Hv9HN4M/xWrD
	 6iSTJD/D5wITILLFYlyfhrXKUgyuHEcPOsg+XVQo8+hdvi/zCYXW6zdVfwilB6tjGX
	 RYh5GQj/FbU3pxPOeAfH+cxsubKOZ3wvHJLpElawnWJerG+2Q1dTsT0NxsDOWBrTEZ
	 qykK5cIuljg3Q==
Message-ID: <sashiko-outbox-293833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Hocko" <mhocko@kernel.org>, linux-mm@kvack.org, "Robert
 Kolchmeyer" <rkolchmeyer@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin" <guroan@gmail.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Michal Hocko" <mhocko@suse.com>
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 10:00:02 +0000
X-Rspamd-Queue-Id: 33C6740013
X-Stat-Signature: wf4ena4qozj9r7odp17sm36tohhjfh6q
X-Rspam-User:
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798711205-195947
X-HE-Meta: U2FsdGVkX1+rFZ+gCilPUwVY8VuD0IpN0ToMF0dLWhBycov7xVi3LRa4iotqJdq+4UpvaF4T0yhasEw7Um9iSITHlTN7ypOtahKHsJXsex971IynRnZavuwzVBFrCDuJetsZ7lHsttTaNlzZNQUBRhzVjQnsx9+qHxQbtq+qLKtRWnMPGYYPglnUDE75WoNSTbEurEKPanjSDM08Iq45oRxRPrAFk5qEocGVwt3Wyi9ayTpiaZmMR7OVJnGgoDp6GAoOXk2S+5pfPMrODLk2oTFmdRm7BEQN5ASqqLHEtZAYa/YeCwUlndTT9OACViT6Tyxb/vBHG/TOR41N5dH4wA678dx/xA932lOwxIM4ZHCh7STa9Ck4VJws7q6N1dqIqgBXZWpxU3sg37YD73c1WTb9ei3ob1m3oiububgWaoVGIjSVAyy+weSt43IrpkgXOqht/PsLzinCRxAa5xeZ/0h8Sqrircw+wQtiS5plSgKQ61LF/4RgdofWc28jsL0FblOdNexFefyXKTdK5ruQ+KzTzkqETTAFNmq2zRIsEe4Q91maG8GrZ+vkAfXt7mFiBjLk3brNWI9Snyq1Jpzm2xgOg9UeQM+yHW08Qlp0og1NrkLHphWg4TMER3/AQ7Xf/M/chTVZQNSf7tzsMeOa5xcweuIxjd6BCq6KdHcce1LhPZasuT5yuEN+1ap0v4crlyrX21MBlLWBQllWhEc3SHHCAqsKtJejXgWnDM0mFElvdw4aQ9wA/h/qLDj6R5nfSMRSyfibL6ljwoUxP4fvTJKstWF5LyvikLZgPI1wk7qeFnGageP6LfOnWGrgdYlzRGiebfMbB8iFzrDht0aZ5OxMBoqfzHK1wiIcIF4EtCJNayriMnib24/q77b60qjJ/FEUH2cNhQAYmlbWOhrABHSTy4GSX29SUmT39+9ZcccCTnMIkLWA9MOxArjKpU8hRIP/jKFaa96QY9ft+av
 BExX1DUL
 h5jr4nv14V935jQ6t8Zy205wMSilegq3pHhx5vYAHFrchDvZ6iASq7DLwLyP4y7aHQfVtK+93OLtT8CwLbiYXVnMYeRufyvBCwrm1Qwr6phrDZ5KZ71MEW/zkovycVreuGoTGumhwmYZ2asPBDwMXCbx8BNRc1zH3KSI8hO43AtCSZLMJ7JdS9RapzLaJKIPcSmsYP7jqj3N6nafA9pwr0gMMLLH2ZopRuyV+EVxHSp+oPzyiCR8tdlczcSjJilO+AwjV7CcJieJ3dDIlnOSqGV8ZDLfAKeVEgUIjZpp8an7NR3JdFgYM8IX6hcqhIt0XHFkLmRO7A++XWUluw/P4+PH0zK4Ag89vcqRtJ08Tj4b2AIKAYVMslC52v+02PE2EIsFXHhyZ9ShEyUOMwzh+RSF/645S8tU9Kc1RAN4xPU0tEcCQ/JeQfG9CkQty2dn4UQBg5m29QBXjM34uQJQu3DLDzFXyj0cjNi9SHqcJK6rmiFLdlnblsJa65Myxh9IW773Ph2/o+eGWDY1DiOpPkV0saYhLNWrw7VDQy3thW01dzd9fXIdElRvCNnJVM0tea3prlPF/aHJAbR1z0K8XzmSnm7TTVS1mWoyuD+jHXXAT3zsMu8OxSZ/2aLX4Ewzz7W+pM8j9Q7pk4Y3Q+Q8lPq8F/9+9yBRoGKFsS1gwXyrb5LczwEZUyEkRhALc+P76F0hZwur5r7hc6Vak5jj80G+NY7excgtGEV0d0WSr2Fx/iNdx3nBKFjOf/3ViTzkv5vMeanl6ky/3/cykaPtqTWRlW3WfD1lE4e83t7M9DHcGLoLh932K8rjOSkmXIycABQBh0xLFkGieZlXOPy7Ibk4ARATp5T3ssve0pClHPirIz1GEjhbOCcgVTVz14Nzxws+HzvmOQmiU4Xs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: memcg: refill_stock() pins dead memcg CSS ref on 256KB
  page kernels
- [Medium] mm: memcg: smaller MEMCG_CHARGE_BATCH regresses charge
  atomics and stock
- [Medium] mm: memcg: shrinking MEMCG_CHARGE_BATCH amplifies rstat
  atomics and flushes
- [Low] mm: memcg: bare Cc: stable tag lacks email address in commit
  message
- [Low] selftests/cgroup: MEMCG_CHARGE_BATCH mirror out of sync with
  kernel
--

commit 5026534778544d14f04efdcd48044117be79ed57
Author: Michal Hocko <mhocko@suse.com>

> memcg: make MEMCG_CHARGE_BATCH page size aware
>
> Robert has noticed that their arm64 systems with many cpus cache
> excessively and this is especially noticeable with smaller memcgs. This
> causes a bigger discrepancies between memory.current and memory.stat as
> well as cause early OOMs.
>
> There is no specific reason to cache 64 pages. This turned out to work
> quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> which is a lot even for systems with moderate number of CPUs.
>
> Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> current 256kB size so there is no difference on 4kB page size systems.
> Long term we likely want to make this more dynamic.
>
> Cc: stable
> Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>

[Severity: Low]
The "Cc: stable" trailer is missing an email address, which
scripts/checkpatch.pl rejects and automated stable pickup can miss.
Should this be "Cc: stable@vger.kernel.org"?

> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 886ca2fe62106..a2703af7b71e8 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -360,7 +360,7 @@ struct mem_cgroup {
>   * TODO: maybe necessary to use big numbers in big irons or dynamic base=
d of the
>   * workload.
>   */
> -#define MEMCG_CHARGE_BATCH 64U
> +#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
> =20
>  extern struct mem_cgroup *root_mem_cgroup;

[Severity: Medium]
Can this leak offlined memcgs on CONFIG_PAGE_SIZE_256KB kernels?

With PAGE_SHIFT =3D=3D 18, MEMCG_CHARGE_BATCH becomes 1 and MEMCG_STOCK_LOW
(MEMCG_CHARGE_BATCH / 2) truncates to 0.  On a second 1-page uncharge for
the same non-root memcg on the same CPU, refill_stock() sees
stock_pages > MEMCG_STOCK_HIGH and writes 0 to stock->nr_pages[i].

It then uncharges the pages without clearing stock->cached[i] or calling
css_put(&memcg->css).  When that memcg is offlined,
mem_cgroup_css_offline() -> drain_all_stock() checks
is_memcg_drain_needed(), which skips slots with stock->nr_pages[i] =3D=3D 0.

The dead memcg CSS reference then stays pinned indefinitely until other
memcgs evict the slot or the CPU goes offline.

[Severity: Medium]
Will reducing MEMCG_CHARGE_BATCH to 4 pages on 64KB kernels cause an
atomic contention regression on many-CPU systems?

On 64KB kernels, per-page workloads such as socket accounting
(mem_cgroup_sk_charge() via sk_mem_pages(), which rounds small buffers to
1 page) hit hierarchical page_counter_try_charge() atomics up to 16x more
often and trim refill_stock() down to 2 every 3 uncharges.

Commit 1813e51eece0 ("memcg: increase MEMCG_CHARGE_BATCH to 64") already
measured a 38.5% netperf throughput drop on 72 CPUs just going from 64 to
32.

Folios larger than 256KB on 64KB pages also bypass consume_stock() and
refill_stock() unconditionally, and on 256KB kernels (batch of 1)
try_charge_memcg() never prefetches stock at all.

[Severity: Medium]
Should the rstat update-count thresholds in memcg_rstat_updated() and
memcg_vmstats_needs_flush() be decoupled from MEMCG_CHARGE_BATCH?

Those paths also count non-page-size-scaled events from
count_memcg_events() (like PGFAULT) and sub-page stat updates rounded up
to 1 by memcg_state_val_in_pages().

Shrinking MEMCG_CHARGE_BATCH to 4 on 64KB pages lowers the synchronous
css_rstat_flush() threshold by 16x, amplifying ss_rstat_lock contention
and cross-CPU atomic_long_add() traffic on vmstats->stats_updates.

On 256KB kernels, MEMCG_CHARGE_BATCH =3D=3D 1 disables per-CPU rstat batchi=
ng
in memcg_rstat_updated() completely.

[Severity: Low]
Should the userspace MEMCG_CHARGE_BATCH mirror in
tools/testing/selftests/cgroup/lib/include/cgroup_util.h be updated to
match?

Leaving it hardcoded to 64 keeps MAX_VMSTAT_ERROR in test_kmem.c 16x
looser than the new 256KB bound on 64KB kernels, so
test_kmem_dead_cgroups() and test_percpu_basic() will not catch
regressions against the tightened limit.

It also leaves MEMCG_FLUSH_BYTES in test_memcontrol.c 16x larger than
needed for test_memcg_sock(), and leaves stale 64-page / 4 MiB comments
in test_kmem.c and
tools/testing/selftests/bpf/prog_tests/memcg_proactive_reclaim.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095927.2373=
72-1-mhocko@kernel.org?part=3D1

