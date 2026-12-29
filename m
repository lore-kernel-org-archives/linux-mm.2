Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F5F3606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 20:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JulvOeR2
Received: by kanga.kvack.org (Postfix)
	id E90ED6B05B6; Tue, 29 Dec 2026 15:54:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E68D76B05B7; Tue, 29 Dec 2026 15:54:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7E6C6B05B8; Tue, 29 Dec 2026 15:54:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9ADA76B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:54:27 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 431DD40A70
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:54:26 +0000 (UTC)
X-FDA: 85598223732.25.1D2D2E0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 992CEC0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 20:54:24 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JulvOeR2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798577664;
	b=m2JgIzB0IFVNOTtlxWCuxYA+zSrg92ETUFp59eivroKFO2BCvCU8pYx/AvX7NluhkItiwq
	zw9PE1e1PoDWFHqSUMvUINbERhtW+ITtjv5eUAD5atehNjQ4rKeqPAsuvpJW3UBhk4hXft
	xoHDq0apfKGAGj8zGc5HE86GtT7Q9ck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798577664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SHS2HAjBOvMjn245xtqe/2ElqDd8DEWG3jz7+TWPLKA=;
	b=sL0cp19DO7KqTXCwA+4wk7/e2nEnTJRMfiXrM+VjVn1qKP5JJE6rueM0jbsdol6vN9FsR3
	5qzBypsF4r5i85YIsKCmh2Gex8zn18bb1L+7JA0okc6F2Cv/MCuHWfbD7zYmMXc2CqcOYL
	Re48UcDCJESWJMPELSjyo7Y/iNYlops=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JulvOeR2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B998460245;
	Tue, 29 Dec 2026 20:54:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534CF1F000DA;
	Tue, 29 Dec 2026 20:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798577663;
	bh=SHS2HAjBOvMjn245xtqe/2ElqDd8DEWG3jz7+TWPLKA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JulvOeR23u6KyDfKtT6MUpFSQr5Ko7qerKtcSbWXGlqG8QAFQqSBmi+AmCX8lbSam
	 dLVXnl32JB970gx9cfUERfCYdE8kNZa8ySE3S5ePq8K23EdaA8qWtJsL1XnVoeLXRi
	 rFu4h7M38cR/4bpZkNTqNO2HIX9slmzCm7g5qVb0gdCxHbhjUH3FdQ3IslPIcrlBmv
	 /u3mHwzYBCejqqbCHHkqCX8vr3IHKVZFeWKVhY0yz13GSvHmoNCcLm26r2Dnnh1lX8
	 pHAzj1iNrnTCmPfPpRESW0IeI59/lAGcHR6XKHBK7mYf02PkdxqPBp8PJILgXsY8JP
	 UFRVdjqVdfd1w==
From: Roman Gushchin <roman@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Michal Hocko <mhocko@suse.com>,  linux-mm@kvack.org,
  cgroups@vger.kernel.org,  Shakeel Butt <shakeel.butt@linux.dev>,  Andrew
 Morton <akpm@linux-foundation.org>,  Johannes Weiner <hannes@cmpxchg.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Muchun Song
 <muchun.song@linux.dev>,  regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on
 64K kernels after f735eebe55f8
In-Reply-To: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
	(Robert Kolchmeyer's message of "Tue, 29 Dec 2026 15:10:42 -0500")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<azOARAprF9M7BUnp@tiehlicka>
	<CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Tue, 29 Dec 2026 20:54:23 +0000
Message-ID: <7ia4qzezreo0.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: dm1buuuozh7g7bh75oafoj8hj9yknoya
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 992CEC0005
X-Rspamd-Server: rspam07
X-HE-Tag: 1798577664-965176
X-HE-Meta: U2FsdGVkX1/iUVHQ2mHvZXYwjHlm54j+2/p/yR2PAdrWc25NODiKeHbvatPKNftAQrpt0RriKslAn3JEyP7NGho4O4TAaxh6wCMP6qYrb3s5/XuxSFeyK1ykOep7RBYjST/+VW4tvO2iq/YVYLBxGQg0Hx0MZ82ur5vwkSkyQSrrA3q5+6Y+YQ6MsFQDrgkUjNKHgmcrg7hlo9TQdNuASLa4Fax4T59W/X6kodTrD7GfAWdK7Qh1eK5jJnSLIlYiA3w7LYs1aMBfwh0UwAReIqRZCa6pL233trquyAFMC1NMqig1IqWbwA3jE9jKpXd0hvw8r+Li1qoFjFIE1Pbn60P7UDomkk022s/8EVbIWv1wMK3qW6YmjWi7AbILZ/agbubD2GUfdwCV4mdcmImHtfLI1FCFP9OBS3xtg1lrFs7Np9Yeg/E9BLYaAg152uxTKC+Q1ACSJHWmYw4doMK87/AOzx4ubpKM3IRB7RxxXY9w/RFkOdPVqTXp6SAnDUuSquOxmCQsHl7udSTRZzXlMJF+Ix21MdvLtJ3j8o6vitx9d3JeD7p26//VBKgCYEvlySc5/XmJBkvtgUwxDRw2cxZzFURvKW5EH7ndX3xKEPADIkvolBHVeF73KZaKgibwG6pnMMk0pE+wqHtNYUmaI4VpGQLwCddlrHaXERjFNVFs40be1wp190WDCHnoXPtxKNzqndhvtmNKBv/o3QNjtPUUbwzE5f6WgZMQ7b3IteZCboH3Yi/9BEHLfdrxqWFZtN/hNI0okAKIPels/Cp31UtGyHhDSl8Ucm5zp7r/Y4KIICGJh8nZd8AotUks7lpwiGVMC4YMxU55ujAxH7wZO5eds3yyNELDbKqZc8m/RMjcEA/PQyt7q963hVhnsjeA8eLmeczbMNCDZT60YfphRv6a9HYd7olxt28sPaIPTc1VBncJvy7pqcUdTT0BFRcQoDeDG17jzHhMBCif3Kt
 BuG7i67l
 hPFi3UhHtf1VHtBdfG1Kex+5S0ObAyaC+Yx0Fw5oUqC/6SgdIdh+b4LdDluEbfE8W/mbTLvFPRlTXS4wjEK7fyxXx/Fq8GQP3VEgSNbOqZp24Hm5YHAN9AMwbSH+nsCN/G0V0ZLQHZEi2UxwzdpOvbWf3KnI0Qqbodxjx+wz8nhkV3T+3wE6msGwHcIAm9L3OjhPGdatcmO6XPCXtRnIYexgulO2riEHjuu9ELHbSqQf53AHIOhssVvuGIuVtvUzoBOTuuBMvxTbCh3GT0KNpqhqQpE2gGwCdfFOXab2O9Z7laLGTBJBXQc1RJW8tQePKt9rJO2zwid1rGrP1SxGjQAK1e0K4+6c0PVH3eubQsKfhUHwZYfc6/3xN9S3KglOlP8riRSaTNMjuMbg0NezDnj5DSt/cGyHPkUASSbecknJst+oPiUIvWmfmi9ZwxMPAyJD3Yfat3QHiEiIrqkPX6pnb8ifxEy/RKEeF7KDi9exHdkY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Robert Kolchmeyer <rkolchmeyer@google.com> writes:

> On Tue, Dec 29, 2026 at 4:41=E2=80=AFAM Michal Hocko <mhocko@suse.com> wr=
ote:
>>
>> On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
>> > Hi all,
>> >
>> > We hit a regression after upgrading high-CPU 64K page systems from 6.1=
2 to
>> > 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
>> > multi-memcg percpu charge cache").
>> >
>> > Environment & workload
>> > ----------------------
>> > - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
>> > - Standard Kubernetes containers under cgroup v2 with small memory lim=
its
>> >
>> > Before / after observations (6.12 vs. 6.18)
>> > -------------------------------------------
>> > 1. Higher memory.current without a matching change in memory.stat:
>> >    On identical hardware and workloads, system containers reported a m=
ean
>> >    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>> >    memory.stat remained unchanged.
>> >
>> > 2. OOM kills on small-limit containers:
>> >    - In production, a container with memory.max=3D50M was OOM-killed o=
n ~96% of
>> >      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>> >    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18,=
 a
>> >      container with memory.max=3D50M was OOM-killed while actual memor=
y usage
>> >      was ~29 MiB.
>> >
>> > Reproducer
>> > ----------
>> > On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wi=
th
>> > memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPU=
s on a
>> > lightly loaded system. memory.current climbs to 50 MiB and triggers OO=
M while
>> > memory.stat stays near actual usage.
>> >
>> > Workaround
>> > ----------
>> > Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.=
16
>> > behavior) eliminated the production OOM kills and brought memory.curre=
nt
>> > reporting back in line with 6.12. We're currently carrying this change=
 in our
>> > kernels to avoid this regression.
>>
>> This is an interesting side effect of the change. Pcp charges live
>> longer because multiple cgroups can cache at the same time which is
>> obviously good for performance but more caching also means more
>> consumption. As Roman said in his reply we do call async drain_all_stock
>> when we see a memcg over the limit. I believe the right thing to do here
>> is to wait for those flushes to finish before we are getting too close
>> to OOM.
>>
>> Something like the following should help. We need to think deeper when
>> exactly to wait for those syncs. I have chosen to do that before retry
>> logic. But we can certainly conclude making it sooner. Or maybe even do
>> that synchronously for the try_charge path. Waiting for all cpus might
>> take quite some time so I would prefer to do this in a real slow path.
>> ---
>>
>> From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
>> From: Michal Hocko <mhocko@suse.com>
>> Date: Tue, 29 Dec 2026 10:16:53 +0100
>> Subject: [PATCH] memcg: wait for stock draining before retrying the recl=
aim
>>  loop
>>
>> Robert has noticed that their workload with many small memcgs (~50MB
>> limit) on a large CPU machines and 64kB pages has regressed after
>> f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
>> way more memcg OOMs.
>> : Environment & workload
>> : ----------------------
>> : - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
>> : - Standard Kubernetes containers under cgroup v2 with small memory lim=
its
>> :
>> : Before / after observations (6.12 vs. 6.18)
>> : -------------------------------------------
>> : 1. Higher memory.current without a matching change in memory.stat:
>> :    On identical hardware and workloads, system containers reported a m=
ean
>> :    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>> :    memory.stat remained unchanged.
>> :
>> : 2. OOM kills on small-limit containers:
>> :    - In production, a container with memory.max=3D50M was OOM-killed o=
n ~96% of
>> :      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>> :    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18,=
 a
>> :      container with memory.max=3D50M was OOM-killed while actual memor=
y usage
>> :      was ~29 MiB.
>> :
>> : Reproducer
>> : ----------
>> : On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wi=
th
>> : memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPU=
s on a
>> : lightly loaded system. memory.current climbs to 50 MiB and triggers OO=
M while
>> : memory.stat stays near actual usage.
>>
>> Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
>> reason is that we cache more as more independent memcgs are allowed to
>> cache at the same time. Even though we drain pcp charges, this is an
>> async operation and it might take some time and the oom might hit much
>> faster. Together with the page size and the cpu count this is clearly
>> visible with the above setup.
>>
>> Fix this by waiting for draining if the reclaim path hasn't made a
>> sufficient progress.
>>
>> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
>> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
>> Signed-off-by: Michal Hocko <mhocko@suse.com>
>> ---
>>  mm/memcontrol.c | 26 ++++++++++++++++++++++++++
>>  1 file changed, 26 insertions(+)
>>
>> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
>> index 7e6406805f3b..2ae0c2508d5e 100644
>> --- a/mm/memcontrol.c
>> +++ b/mm/memcontrol.c
>> @@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memc=
g)
>>         mutex_unlock(&percpu_charge_mutex);
>>  }
>>
>> +static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
>> +{
>> +       bool ret =3D false;
>> +       int cpu;
>> +
>> +       for_each_online_cpu(cpu) {
>> +               struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stoc=
k, cpu);
>> +               struct obj_stock_pcp *obj_st =3D &per_cpu(obj_stock, cpu=
);
>> +
>> +               if (is_memcg_drain_needed(memcg_st, root_memcg) && flush=
_work(&memcg_st->work))
>> +                       ret =3D true;
>> +               if (obj_stock_flush_required(obj_st, root_memcg) && flus=
h_work(&obj_st->work))
>> +                       ret =3D true;
>> +       }
>> +
>> +       return ret;
>> +}
>> +
>>  static int memcg_hotplug_cpu_dead(unsigned int cpu)
>>  {
>>         struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock, cpu);
>> @@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *me=
mcg, gfp_t gfp_mask,
>>         if (nr_reclaimed && nr_pages <=3D (1 << PAGE_ALLOC_COSTLY_ORDER))
>>                 goto retry;
>>
>> +       /*
>> +        * pcp stock draining is async. We are failing to make a suffici=
ent
>> +        * progress through memory reclaim so wait for those workers to
>> +        * flush their cached charges and retry.
>> +        */
>> +       if (wait_for_stock_drain(mem_over_limit))
>> +               goto retry;
>> +
>>         if (nr_retries--)
>>                 goto retry;
>>
>> --
>> 2.98.0
>>
>> --
>> Michal Hocko
>> SUSE Labs
>
> Thank you for looking into it! This patch helps a lot (reduced
> OOM-kills by ~80% in my local testing), but the significant disparity
> between memory.current and memory.stat remains (this can have impact
> on Kubernetes pod eviction).
>
> Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
> resolved the OOM-kills in my local testing and also pretty much
> resolved the disparity between memory.current and memory.stat.

Thanks for the confirmation!

Michal, wdyt about redefining MEMCG_CHARGE_BATCH in bytes rather than
pages?

