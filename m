Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E611606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brmF4zk/
Received: by kanga.kvack.org (Postfix)
	id 57AB56B0700; Fri, 11 Dec 2026 07:57:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52BBF6B0701; Fri, 11 Dec 2026 07:57:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41B316B0702; Fri, 11 Dec 2026 07:57:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CA3976B0700
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:57:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3CD5340A10
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:57:26 +0000 (UTC)
X-FDA: 85531703292.08.03F5058
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8266F80007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:57:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="brmF4zk/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796993844;
	b=gqPLu1/eGOhHqEUOuV+FMMHVSklHS+4YnllYSGF/DEeZ/wBxfMf7QcnvfrBkwvKeBtAiQb
	BNXi/NDeCpr6dcQArFiwHLjgPgXO71RKsp9SYOr8s7Ht6pCOPvQDZIJxRiV+WHUKtsng5q
	ElRhSreS8uO8ivbrP9brcLYU+ixYdSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796993844;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PYNcZNNH6tRa6EcKc4iwJdB/MmZXEXJt+/6VnxZhIFo=;
	b=A8Zxi/J0oQ/3Zx/mGO120YeATwJfFReHSfMt9YuGq0jBaLoiTiaA6PyHZRP3AagwZtG7Es
	Jcij7obJFZ2huOuVasi8S0CUZ+9g5jIaLHXK9aJFNY6QqwyY9EK8BLeWr2WxZpG/uyYpuW
	EYmGfzZUnzPbmi23Pp4NGmzvTK+nlX4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="brmF4zk/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C49543F1E;
	Fri, 11 Dec 2026 12:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73D71F0092B;
	Fri, 11 Dec 2026 12:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993843;
	bh=PYNcZNNH6tRa6EcKc4iwJdB/MmZXEXJt+/6VnxZhIFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brmF4zk/iisuC7xHjfKxa0kQjX0GTPeSCQ1XEBcQCO24Y8reesVhbXiZKTxQkDaXv
	 6znR0CRVacF6wYAAV/ANgnZry62aiZSmherv6D/vAINRADTpVzX3ICWYH2uhWiAcbI
	 ry9tuq5iuHKbKtwT6VssiX8RMpFkm6lZgh3emX131T4PhZqTzX3ZOUQE83Y2DRVHNg
	 k+PMyECXlgPNeJusnJ3ezz1Fgifdv4Xh3ANH2IxLWuSy/TjwCfEkpaDRQ87gPtzo/l
	 a2nbR9XvX3pqggZhJs+/uEwqJJtoFsJsv3HFfc2gPF5ATC+GQkSlyPGIseMtSzS8wB
	 +7U5qj4WQeCOQ==
Message-ID: <sashiko-outbox-263444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 32/65] cgroup/cpuset: inherit common memory when a
 nodemask is private only
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-32-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-32-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:57:17 +0000
X-Stat-Signature: 69hwgijhwf96jq7pybr935f6kyd89oqm
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8266F80007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796993844-92899
X-HE-Meta: U2FsdGVkX1/R2gIn2OkmzYqAUMR5Lk3KYyiJZt4Xx0O3ut3GdmJhYNv246H8EiUCWtebbcH7J9PJVL3FSZ0uDVyga3+CPXXjZyMU3s8eyC0/JjPUu5cyPQ0LS2wHyuzRcWNpDS5qXlT0MC0/LPUdjQXMw245PuACoYmbqtSytv/3jGGZVlrYrpMWSFkCsKzOP3IYzPbBuNFFvkwLl63LT3WbMJ+2Mukj/lGJsKWyA1p+03HGIypfDLwYwgC8qVWc/W34pcuQy78tNbvMVCP8go6pvpJzlYEdUfeJqbsDJ2XuyTmXtrP574gjrDu2H0ve8St6q2/xonAXN/GUa9s2lMB+o05e3ogv/nEMt5wyhOx6uVYUWYmuFM5hKplU1Pu3VLHKTOR7YlgQEi6tMGSgPHZrxTftdC86FqvNCWX97w3xeGy7AIxH1Q17oX11QMXTWCMWR+A5Ot6WVnVusIlku5IvWKXIuWUQd1HSu2fPqRlas2u+j4r0SYbbbevqS/+DoySvlzNuo8nTsqzGjh6l3zGBmso5SR6OD+Vdl54b9iUxV62DqRxDJ0TQsUbpJZwC2LqMzlupAFGR131UuteUDzI7tq5gAwXzyjVXN8fawriVheW5nbO7GamMPwgXGjauCmIN/I7YuYVC1r4M74849bPXnRdqBQ6pqL8sjGIIOXn/1NSpej3+ISXDM1BbyzndBadA6tWYJVUNkAf/4dxqc+xZ20TvD8ES2H/SzIUxprQIwSVrhfi54d2JmSE9frEkaH75R4YBZGwi+EEWjOBtemPVLgyJIGzX7I6AF37UXawc+icCQQiIhPd+88ZFBIZMwK+RP1BJWKcuV04ZqUL6BUvm5Q/MLDH6rjUcu13/jH/6nvdNo7M+tdPTfsbMHH+b9Tko9zc5qgkhs1E6zptV9aIR8SUc9dJkB974MkgG3RkIVQz/4mIshbSMJJ6Wk8pQMP2XlyvEeBMXn92KlAX
 E0EdvNMB
 5MU7Cw5jr+2kXG4IeyKjvbv88Q53hJ98ohVfO4R55Pk9J0DDmvVVU9wa9cXe/CTxbrvIGkCZpEqqDz/I1Z8zCyXT1jKWBE/X4W+nJxad7gsKYsGDX2zus37h5fxbb70mt+NxR7pimxAbLTT/2nkHq+U7R/ep92BPM5qm4pfluvMQZF5BpzPDE+ganU79zL5fWuHop5viGyHS7bmNawyj2YD47f962g8qNfn0xZj9F/V+wlXbW0xJLgH+jnDZuM69NSSTBDJliiQRkkjxKP3ZpL+k4i40/TiC3cIAaWJVRNAqKjkZ76UgSIvv9QRH0fHPVg4yktn9dEJeV+lNJvuFTps5sZuB61dP3o4zO8Qk6iJtISkzS6DRpTwExMz37MOtp58xLJRg1YawKUZXzImOaJPdWmEyGB5FZLDl5sIajX/8HWITaa1VmAOjKW831bZkV75P/1xB5H2drrpCL0G/a7nBVyRo61kVyW2B58qsOZCEiTKuyjMVLoO1KmY4Eo8doytAel6NYcwN3wbyXbjeCAtBt3XnsycA8GKKIWwvAoVDFNINTEpHDcB7eOn4xKA4yKwj40vu1vdj4A4+zjFpSfRNBed4aAhBQqheRRH1CcbSiNu67eGjzebu7yT29iIBkVowdRq+3bcdA68lE+OgrWpfY83SJk8sVi64TBccGd0Sfc4Sc72vJioOVRsf9yOZN4BxPQhE5+FhkyXPWeyfoXzxNU3wONiqkDDb+nIFks1tnXJHKUTlcngHGgqDMke6Im6aQmM5WwA3IcocmJvB4+hgyUBa5b9ZQCA5dfAkcZfXcw+AebrrgCad/Iy7e1mQVyFBRXLJdz/WnuyBjKaG9wMKy7+BFrL6/TmdJoWRi6H2lSQE8dJfoP2RGT8Lgaa+Y0Lo/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cgroup/cpuset: cpuset_migrate_mm() fails to strip offlined
  private nodes
- [Medium] cgroup/cpuset: v1 update_nodemask() returns -ENOSPC before
  -EBUSY/-EACCES
- [Medium] cgroup/cpuset: remove_tasks_in_empty_cpuset() ignores
  mems_private_only()
--

commit 9d0e0285bc06759492e7fc68db15efed9a9fe608
Author: Gregory Price (Meta) <gourry@gourry.net>

cgroup/cpuset: inherit common memory when a nodemask is private only

This commit updates cpuset nodemask calculation, validation, hotplug
handling, and memory migration so that cpusets with only private memory
nodes inherit common memory from their parent in v2 and reject or
evacuate tasks in v1.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 089f22e4a71a8..fd4ed5395359b 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -2688,15 +2714,27 @@ static void cpuset_migrate_mm(struct mm_struct *m=
m, const nodemask_t *from,
>  	}
> =20
>  	mwork =3D kzalloc_obj(*mwork);
> -	if (mwork) {
> -		mwork->mm =3D mm;
> -		mwork->from =3D *from;
> -		mwork->to =3D *to;
> -		INIT_WORK(&mwork->work, cpuset_migrate_mm_workfn);
> -		queue_work(cpuset_migrate_mm_wq, &mwork->work);
> -	} else {
> +	if (!mwork) {
>  		mmput(mm);
> +		return;
>  	}
> +
> +	/*
> +	 * Private nodes are never migration destinations, and migration
> +	 * leaves pages on them alone. Remap only common nodes, so a private
> +	 * node in one mask cannot shift the positional remap of the others.
> +	 */
> +	nodes_andnot(mwork->from, *from, node_states[N_MEMORY_PRIVATE]);
> +	nodes_andnot(mwork->to, *to, node_states[N_MEMORY_PRIVATE]);
> +	if (nodes_equal(mwork->from, mwork->to)) {
> +		kfree(mwork);
> +		mmput(mm);
> +		return;
> +	}
> +
> +	mwork->mm =3D mm;
> +	INIT_WORK(&mwork->work, cpuset_migrate_mm_workfn);
> +	queue_work(cpuset_migrate_mm_wq, &mwork->work);
>  }

[Severity: Medium]
Can an offlined private node remain in mwork->from here?

offline_pages() clears N_MEMORY_PRIVATE in node_clear_memory_state()
before node_notify(NODE_REMOVED_LAST_MEMORY) reaches cpuset_migrate_mm().
cs->old_mems_allowed still holds the offlined private node while the new
mask does not, so nodes_andnot() leaves it in mwork->from.

As a result, every private-node hot-unplug needlessly queues
do_migrate_pages() scans.  If update_nodemask() or cpuset_attach() races
in that window, the leftover node can also equalize nodes_weight() in
do_migrate_pages() and remap pages off a still-allowed common node.

Intersecting both masks with node_states[N_MEMORY_COMMON] instead of
subtracting N_MEMORY_PRIVATE would strip both online private nodes and
already-offlined nodes.

> @@ -2904,6 +2942,14 @@ static int update_nodemask(struct cpuset *cs, stru=
ct cpuset *trialcs,
>  			  top_cpuset.mems_allowed))
>  		return -EINVAL;
> =20
> +	/*
> +	 * In v1, if a mask has no common memory nodes, it's treated as empty
> +	 * because there is no effective-mems inherited fallback. As a result,
> +	 * we treat this state the same as-if there was no memory at all.
> +	 */
> +	if (!is_in_v2_mode() && mems_private_only(&trialcs->mems_allowed))
> +		return -ENOSPC;
> +
>  	/* No change? nothing to do */
>  	if (nodes_equal(cs->mems_allowed, trialcs->mems_allowed))
>  		return 0;

[Severity: Medium]
Does returning -ENOSPC before validate_change() break v1 error
precedence?

cpuset1_validate_change() checks child-subset (-EBUSY) and parent-subset
(-EACCES) before -ENOSPC.  Writing a private node outside the parent's
mems_allowed now returns -ENOSPC instead of -EACCES, and shrinking a
parent below a child's mask returns -ENOSPC instead of -EBUSY.

Moving this check into cpuset1_validate_change() alongside its existing
-ENOSPC check would preserve the expected error order.

> @@ -3094,7 +3140,7 @@ static int update_prstate(struct cpuset *cs, int ne=
w_prs)
> =20
>  /*
>   * Check to see if a cpuset can accept a new task
> - * For v1, cpus_allowed and mems_allowed can't be empty.
> + * For v1, cpus_allowed can't be empty and mems_allowed must have common=
 memory.
>   * For v2, effective_cpus can't be empty.
>   * Note that in v1, effective_cpus =3D cpus_allowed.
>   *
> @@ -3107,7 +3153,8 @@ static int cpuset_can_attach_check(struct cpuset *c=
s, struct cpuset *oldcs,
>  	bool cpus_updated, mems_updated;
> =20
>  	if (cpumask_empty(cs->effective_cpus) ||
> -	   (!is_in_v2_mode() && nodes_empty(cs->mems_allowed)))
> +	   (!is_in_v2_mode() && (nodes_empty(cs->mems_allowed) ||
> +				 mems_private_only(&cs->mems_allowed))))
>  		return -ENOSPC;

[Severity: Medium]
Can this cause remove_tasks_in_empty_cpuset() to fail and strand tasks in
an empty v1 cpuset during back-to-back memory offlines?

remove_tasks_in_empty_cpuset() only checks nodes_empty(parent->mems_allowed)
when picking a target ancestor and does not retry on -ENOSPC.  If C0 is
offlined from child {C0, P3} under parent {C0, C1, P3} and C1 starts
offlining before the evacuation worker runs:

CPU0 (offline C1)               kworker (evacuate child)
offline_pages(C1)
  node_clear_memory_state(C1)
  kcompactd_stop()
                                remove_tasks_in_empty_cpuset(child)
                                  !nodes_empty(parent->mems_allowed)
                                  cgroup_transfer_tasks(parent, child)
                                    cpuset_can_attach_check(parent, ...)
                                      mems_private_only()  <-- -ENOSPC
  node_notify(...)
    cpuset_handle_hotplug()
      parent cleared to empty
      child skipped (already empty)

Because cpuset_can_attach_check() checks mems_private_only() against live
node_states, it rejects parent with -ENOSPC and aborts evacuation.  When
cpuset_handle_hotplug() later runs for C1, child is already empty so
evacuation is never rescheduled, leaving its tasks stranded.

Checking mems_private_only(&parent->mems_allowed) in
remove_tasks_in_empty_cpuset()'s ancestor loop (or retrying the next
ancestor on -ENOSPC) would prevent stranding the tasks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D32

