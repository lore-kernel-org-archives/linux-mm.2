Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC9D760A2614
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtmQ6iao
Received: by kanga.kvack.org (Postfix)
	id 1C6B16B05B5; Mon,  7 Dec 2026 06:40:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ABBF6B05B7; Mon,  7 Dec 2026 06:40:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B3CE6B05B8; Mon,  7 Dec 2026 06:40:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 93D6E6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:40:49 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2F1A9A8648
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:49 +0000 (UTC)
X-FDA: 85516995018.28.741644D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 96CDDC0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:40:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EtmQ6iao;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643647;
	b=w4O8ubA68e47pKWj852SXOKclhc/jZIF2dJ0PvdEA3S9lp06oxaHDNjIP2plrw+QGGjwFq
	95k/f+WeGqqX8Bw9aZzzf0JG1KDLN5u++66cYUSaqaiRrK4EYyuDixRLIIC52/mbhKazKv
	M5DlhXLH8hG3JAoWHnnfw8sCZfHnLNk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643647;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgbn+gUvFGutoHRZ8lwmY2knPgMqFbyUZv1F3ivs0zo=;
	b=B85nL+XB+uldQi2ucppd3z1F5rj9XJvTyVbXuvP/nXDJr/bYHdBuxTsHGso/d45gB+JIRV
	G/ZqCHKSjaYU/On9ZlKIsZrkldbUv2WOBSqrpn/rL0glWczGlkUewWdydxHlNW/58tagQt
	LcVIMVrsP6oQtEae09pYW9fSf+aBBTI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EtmQ6iao;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3A4EB61FD0;
	Mon,  7 Dec 2026 11:40:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37BD71F00A17;
	Mon,  7 Dec 2026 11:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643646;
	bh=rgbn+gUvFGutoHRZ8lwmY2knPgMqFbyUZv1F3ivs0zo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EtmQ6iaob/0Ckvp0jWJTUQGHMyVj5hwyY5RVJwmU1kSoehIjKV/lu9TrIS2opY/Ku
	 G5eQiqiLXkuzX792TWP4DE4aImgydOD+Utt3mZ0DDinVkMr7Fn1LZadLd7gjcE7CCb
	 vrZbuG9MLX7NzEDUR62QDnchKS0qyDEo5wxo7QPoCAmZiXbXSiy6soVmh8JXRb3sPH
	 3FLL88XLUeHU7kPeFlxeyzHf8pHBuiS5I8MnIPNgeokeAO0tzELvm++8NAxTwOh9zB
	 FjlxI5ek6xLORAvnsXsux5jfIvyeWa/4kqRGtEYW97aXdc6IWyoYgSqAsJXHteSNLE
	 MbVkIXQ4nN0jg==
Message-ID: <sashiko-outbox-253925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] sched/numa: Track whether the memory of a task can
 follow it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Mel Gorman" <mgorman@suse.de>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Valentin Schneider" <vschneid@redhat.com>, "Zi
 Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Kefeng
 Wang" <wangkefeng.wang@huawei.com>, linux-mm@kvack.org
In-Reply-To: <20261206-feat-numab-series-v1-5-2af21ad24718@linux.dev>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <20261206-feat-numab-series-v1-5-2af21ad24718@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:45 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 96CDDC0009
X-Stat-Signature: qb9z16xofhaqf5pku17g3fydj3mi6kes
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643647-171651
X-HE-Meta: U2FsdGVkX1/FiHQgMb8fbWUXZdm+33ScvLRA5viRuAXvWn/trQUJVl9MF1CZTV8tSr3RSJaQWPx0TmwC2dDOOql4vnib6MGGErChC5WWZ0LFQFNZZGla/D/y81NgA2eiZV4W/AE+2NW3VFObOej1WjcPch5gEM/FXnzOQop0LmXSHRbUX5lrDVoytbrcTS5FhA+j6dgWj6d6QbIT4Rofi+i0wp2pdRb0TOEPBatOc5dgyooqNPHXDKU+iz3fcZPOBGnF9v5hicKheWgX1QIUkhZZR7uPGAGZYUQoUusM6B9XLfGxa5r79E6XAC+JGKhnY2tr4XFl2b1O2GyTSQoPNdQwYwUfEJR3WO6CUABUrRvcnXU6KdTr13PPE/ydfWwzXH06TuWg5ppkV+Vo8X3WuyYnox+4Fre3fxt4bw0L88mQUaZOsa+XlpRAWIyqR7oGM82nGvWyd6X26g/tYvDJO7n0eUoX4UaS29VYSG5FR9OwFpgHa5/ouv4NaFdMV+/r/CRL8DbGeHg+a8QyNivrVl8M+yQpMkaSM033wOPCiz05l6buvb6rvY2S7iOqWkKI0AcW3jP0Q6y2XSw4YiDPCJXN1mkWHFnHKCByqLRWw4abuz/X6yQWul8NGcz6rqmx8sL5iBTE5JG0m7UItaWh3c5qkJu4umtfnWCMmn06MC7tq5ZmKqDmPVMnou/tZTWHBcnDmwkJtyaA8y0wOZpzi6sioaQR+Maf7EFZKskYpvPFOYM5U8Ggy1moW0WwpFF5atJkYa+tiO5fOvVgE0nLaM2S4kKyUUIZuBqedCJzQngPe3grQ94edGQFv6eJYBPPRzl8NR9hb50S88RONfXse6BuIWL5+8VCjOD4sgVPZN+TDIVJiEZKiQDHjkGkBXGZP/6BSpR2GCO0dsATrmdDDhz1C7vrBNIDYI7Xl/wpXWTSbs/DV2GYyXMLUKjflhlHHV6uxLAAybSjv5AT77N
 XWrn2DIJ
 35MbrCJy0BEzk9JA9x4lDkzeou1DBqvMlhz7xA5Kkn3WPrqbeoZl2aGZJwoeakO/aZIxoLh2JTsfiutlrZ3HPbXBXxxgELakjqHgY7Jj8Okc/0TQy0VACQdxLp0dwUO9kLuL481fmnaORhBR20PoFFRLzzcsXFUCC+9hl7VONuGIA1V2O46DiOKuvgSZcxGNrrp0Thiyg/T+FXA7vML9S0B4GApO2PJRAiItcBvsLhInRHfh/ydQdpSXuhnS0R/KiJuzYav2uiRHmmCagk52oLZkE5Q1I3LNwEdGjGV8Ui1rP0kB4vFP8Hc/9NurDvPrUht9O94MzvGhEPnXB/yQg/3BhmvXfNWG9W5HyEeIKW+wVzNNfi3vCOk2TjdT8RjHMtw2sY9wvrgexxRTtIwAsa7CBTYbWG86MOGOJkQHrGdEnuhMdUnaoUplbJTepDNe6LH9TWwOcKEU/JD8b/A2ke1/8x57ike134pEMQGa1TqyuUm4kCxWtyoRQv7f3anjJzpp3naujVK00QGqMzBaXKO/9k+UPZ2XW39UpJrHOyl0MK6Joblpp1PdwbShGBXG0cimYta5oO+3pE1SAWqFoPxq0XIsDwAZtF156691fR9oDsOV6qjhMxZLNmX9OV5aSlDU/Bs5mutuPT1QIBxP+GHGUoKhXKK/dWM9eagglgYWT1viYGUgLPG4JwNN5fk6IkshJZc/lrDM1L6vJDLxujlAxK0RsUOcD/56CYJQ+5JZQMoZFv8Gmlm04VYeo0LbNIdNh7XSIgfPjSsnZ9kX2cRDFfEsEW7P4F1na
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] sched/numa: stale numa_mem_stuck state persists across
  execve() in task_numa_free()
- [Medium] sched/numa: stale numa_mem_stuck kept across CLONE_VM and
  execve()
- [Medium] sched/numa: update_task_scan_period() clears stuck state on
  local faults
- [Medium] sched/numa: task_numa_fault() drops TNF_UNMOVABLE samples on
  non-toptier nodes
- [Low] sched/numa: stale single-period comment on numa_mem_stuck in
  task_struct
--

commit 9d6db90d3fe5db4debd42cc5eb9729cdd2f93f88
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

sched/numa: Track whether the memory of a task can follow it

This commit adds a TNF_UNMOVABLE fault flag and per-task counters to
track whether a majority of a task's decayed NUMA faults hit memory
that cannot migrate.

> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index e4f6323d78555..6b10159dc34de 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -1434,6 +1434,13 @@ struct task_struct {
>  	 * weights depending on whether they were shared or private faults
>  	 */
>  	unsigned long			numa_faults_locality[3];
> +	/* Faults on memory that cannot migrate, reset with numa_faults_localit=
y */
> +	unsigned long			numa_faults_stuck;
> +	/* Decayed counts of unmovable and of all faults over scan periods */
> +	unsigned long			numa_stuck_avg;
> +	unsigned long			numa_total_avg;
> +	/* Most faults of the last scan period hit memory that cannot move */
> +	bool				numa_mem_stuck;
> =20
>  	unsigned long			numa_pages_migrated;
>  #endif /* CONFIG_NUMA_BALANCING */

[Severity: Low]
Does this comment match how numa_mem_stuck is computed?
update_task_scan_period() derives it from the multi-period decayed
averages (numa_stuck_avg * 2 > numa_total_avg) rather than from the last
scan period alone.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 520728ada00fb..ea483c8dabcf9 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -3710,8 +3710,15 @@ static void update_task_scan_period(struct task_st=
ruct *p,
>  			task_scan_min(p), task_scan_max(p));
> =20
>  out:
> +	/* Decay like numa_faults so that one quiet period cannot flip it */
> +	p->numa_stuck_avg =3D p->numa_stuck_avg / 2 + p->numa_faults_stuck;
> +	p->numa_total_avg =3D p->numa_total_avg / 2 +
> +			    p->numa_faults_locality[0] +
> +			    p->numa_faults_locality[1];
> +	p->numa_mem_stuck =3D p->numa_stuck_avg * 2 > p->numa_total_avg;
>  	memset(p->numa_faults_locality, 0,
>  	       sizeof(p->numa_faults_locality));
> +	p->numa_faults_stuck =3D 0;
>  }

[Severity: Medium]
Can numa_mem_stuck flip back to false after a single local scan period
for memory that fails migration?

do_numa_page() and do_huge_pmd_numa_page() only attempt migration and
set TNF_MIGRATE_FAIL when mpol_misplaced() returns a target node other
than NUMA_NO_NODE.  Once the task moves to its preferred node, local
hinting faults skip migration and add to numa_faults_locality[1] while
adding zero to numa_faults_stuck.

Because numa_total_avg includes local faults, one local period of N
faults halves numa_stuck_avg while adding N to numa_total_avg, making
numa_stuck_avg * 2 > numa_total_avg false and allowing load balancing to
pull the task off its preferred node again.

[ ... ]

> @@ -4175,6 +4182,10 @@ void task_numa_fault(int last_cpupid, int mem_node=
, int pages, int flags)
> =20
>  		p->total_numa_faults =3D 0;
>  		memset(p->numa_faults_locality, 0, sizeof(p->numa_faults_locality));
> +		p->numa_faults_stuck =3D 0;
> +		p->numa_stuck_avg =3D 0;
> +		p->numa_total_avg =3D 0;
> +		p->numa_mem_stuck =3D false;
>  	}

[Severity: Medium]
Does stale numa_mem_stuck state survive execve() when p->numa_faults is
already allocated?

bprm_execve() calls task_numa_free(current, false), which keeps
p->numa_faults non-NULL and zeroes only total_numa_faults and
numa_faults[] in place.  Because p->numa_faults stays non-NULL, this
initialization block never runs for the new program.

The old numa_mem_stuck, numa_stuck_avg, numa_total_avg, and
numa_faults_stuck therefore persist across execve(), causing placement
and load balancing to treat the new program as stuck to the old
executable's node.  Resetting the four fields in task_numa_free() when
!final would clear them on execve().

[Severity: Medium]
Can stale numa_mem_stuck state leak across CLONE_VM in
init_numa_balancing()?

arch_dup_task_struct() copies numa_preferred_nid, numa_mem_stuck, and
the stuck-fault counters from the parent, and init_numa_balancing()
neither resets numa_preferred_nid under CLONE_VM nor clears the four new
fields.

When a child created via vfork() or posix_spawn() calls execve(),
task_numa_free(current, false) returns early because p->numa_faults is
NULL, leaving the new program running with stale numa_mem_stuck =3D=3D true
and the parent's preferred node until its first hinting fault.

Conversely, a pthread_create() thread initially inherits
numa_mem_stuck =3D=3D true and then has this !p->numa_faults block abruptly
reset it to false on its first fault.

[ ... ]

> @@ -4553,8 +4566,8 @@ static void task_numa_work(struct callback_head *wo=
rk)
>  			if (!node_pages[nid])
>  				continue;
>  			task_numa_fault(-1 & LAST_CPUPID_MASK, nid,
> -					node_pages[nid],
> -					nid =3D=3D task_node(p) ? TNF_FAULT_LOCAL : 0);
> +					node_pages[nid], TNF_UNMOVABLE |
> +					(nid =3D=3D task_node(p) ? TNF_FAULT_LOCAL : 0));
>  		}
>  		kfree(node_pages);
>  	}

[Severity: Medium]
Does task_numa_fault() drop these TNF_UNMOVABLE samples when nid is a
non-toptier node?

Near the top of task_numa_fault():

kernel/sched/fair.c:task_numa_fault() {
    ...
	if (!node_is_toptier(mem_node) &&
	    (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING ||
	     !cpupid_valid(last_cpupid)))
		return;
    ...
}

Passing -1 & LAST_CPUPID_MASK makes cpupid_valid() false whenever
nr_cpu_ids <=3D LAST__CPU_MASK, so non-toptier (for example CXL or PMEM)
samples return early in both NUMA_BALANCING_NORMAL and
NUMA_BALANCING_MEMORY_TIERING modes before updating numa_faults or
numa_faults_stuck.

Unlike movable pages that tiering can promote, TNF_UNMOVABLE pages stay
on the slow-tier node, so dropping them prevents placement and
numa_mem_stuck from tracking those accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-feat-numab=
-series-v1-0-2af21ad24718@linux.dev?part=3D5

