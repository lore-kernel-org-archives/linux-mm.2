Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55C7E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRS7ykAy
Received: by kanga.kvack.org (Postfix)
	id 4D06B6B06E7; Thu, 17 Dec 2026 18:56:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 487B76B0717; Thu, 17 Dec 2026 18:56:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36F286B0719; Thu, 17 Dec 2026 18:56:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F275B6B06E7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:56:02 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 43AF1120488
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:56:02 +0000 (UTC)
X-FDA: 85555135764.27.7F53E11
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8692CA000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:56:00 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRS7ykAy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551760;
	b=l2MEIg3GgQcnxA7EJ3CcGb7SGWTh1d36WvIn55wNVD533Gvm8FcbbM/5VAX/WE+SMV2odE
	8JR7LwkFK2TFnhCtdTzS8jTqZiow+W7Sk3aaityj/HGH2AlJip6Dpg8AMG38z9GkGLxqJz
	TQBOwIUQ3jwl1iibidHzSIq0Mf6PLt4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551760;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m12SBFWOSmIlp58rfh/PkBlDZL9zDhRQof02kSPGvvA=;
	b=OW3gr88EsNdKE6aCzc9vBBgc8+h/t+UasENYs6P8nDjW8dILayB+QT+gVGQN4QaaLTKe+s
	bDoYLR7UXIQ4WG0NlE3LVOchEjwRJXecF/YftmSXtT3W37QZOwYpa2nAXwpaE6Ond2sLHm
	YsgTJfD49RYW/jj6ghqwJSag7gHHlpU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aRS7ykAy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FA4A600F2;
	Thu, 17 Dec 2026 23:56:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3371F000D9;
	Thu, 17 Dec 2026 23:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551759;
	bh=m12SBFWOSmIlp58rfh/PkBlDZL9zDhRQof02kSPGvvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRS7ykAyKP6/2qLYfhp4pY5dvpnL7+TPtm6b+AMNfciLnuq3ikDOsksaPCpyI2PgU
	 VWmwBiEVTdPbq5+JXWFRtBmixTGLD8cqBkVMMhK989CJfooZZ8rPXIjwUhEeS1McgP
	 dZ/CSHjLga91nx8XOsIH43kKVS1u8opFXcXOiZxXWssl7fGGQVVNWy7Ge9lGJPP0M9
	 FTa9C+y0WzdBbqP4HZRn2LuHH6dSYrSXYqgelWWjB4S28z7pZ9e2YVYMvHDy9Krhms
	 VTNuIQljuI12XLOwvaUQrRa3JWi2nIoojdV0OqiJz9uEa8CGjFgZZoMOdv55P9x4FX
	 PGYthWlfrF/pw==
Message-ID: <sashiko-outbox-276430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 10/36] bpf, preload, oomd: add reactive
 policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:55:57 +0000
X-Stat-Signature: 5u6oecqs96uwo55jyxz3t1x6kinocuno
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8692CA000E
X-HE-Tag: 1797551760-257400
X-HE-Meta: U2FsdGVkX1/VLXFi4I+YGpT4CZ3IH6ZFbqi0hUwQbSgzthhdpiZj9YHYnjM2g9dw1mPyWqwtPLdDEWWFr0pr7vRgIrgLpcp74F8ltH7FiMRc6oOz2picTd1IYnO608o/Ug7rLZTYExsjDQQ7xz8IiKGVuiJN8fzc0vewfUTh29HSZlXHjDOxVV3vwxCWPZ9c51S1jM+Dw+8UL+WeV3cZCoKRup7TIUxk/rf2IUs8GUrmAMGNitwtJytfTU/TcMKIvuHsVvRPHRDLNxpKZth5RLtZxzM4WLGrb4foL5EGS1LbbvOxQrQ51WBA4X9KhzgnRkclPnpcvjACB4xGsCtWCO0UYAZ2g7PU0PQygaUlVYGbMkYsktZlQxdZqyxqfanRhr9/ON5eTTeuMTol1ml8yCdhQW9AD7royq4v50BhJeIw3q+1Aix74pD1tLRYnshTR7GYipDL/7pEfO5DWKDbSZAZ0PXhB8W7mxm/x2MDU03DcvzSk7j1jJCI0DBr7qD7N+23m+ZXePY7+XRsDX90nGV9vBZBbaUrEAhGqZxSREq6dypbqGOYyQsuVoE8HZAGTfwHzh1OAgHQshDUg77PJAgeWIDxjfwAedQywxlrh+TZQ1BO1TLQjTZzhZYvGv9M8ipdenM8qup/onMoOsQrmPw4e2qk+zR2EWRrYVHOnZ2PILclfE/oks18I3PKBO7YNh3bAieAyqbzb8AJKj7o/4mfOH8stwwGe7zlp7hQdjdcVu9yeMSHANE1i6PPd5QhLDoQqEy1XxCu5SUgXZ87oqKypwN3zSRKFoNnOtQZu3ru09xt0W2a0+Btyf5jyqqMjXOwR9KxhJz5iSRH6V3rQ0MrgAyIK+CMCofp+RI1CudEcxlt7S71ntUne5mLvx/jRX2ODgxvQaPFc2FMDirwNBvnWzMOxBfYhjMHFCZmABDN8/DKJ2EpE632g4fcBM6hm80GKi27ZU6FcxnByaL
 DeHMLBwV
 7YHHHyy7uYS6QIAtXU05sMJNR3yYNvBoWVrPIOgYl3V6a1w5ot3fAdTSEFClPdopu4VjOWP58/e7e/7tbIQScj4/QOtsY33zrVY8E26xd4ugVS9YT0TiaAG5B8sNqy7DMX5mgiKQX+0/ZOdvJ2L2OcL/+6nN4hAZ4OKW2AjZ3k6PEuxHaA/jLPbv12t6j1fsOj97vtXOg7H5XBydeCNSwlAOVeRLnf1g4rSGyBX4NOGqP8CH9++wOQufxP/dZXRT9FLRcXLdvpTD1q6YcKBA/WxXY7lDOKVMP71cjJCswY7H1eOCjyb3X3CPfkfrdU5KHkvHF6eeeVVGQmkSeYXSaQ/eF3Qt9fte4cM1Q224uTWfBY4CIg1sdT9vSMEP6ftnDuc+HSFPI/HmFgnKY6ctyVPSnRlBNqInGW+jVcjbei4Il7a88/e9A08Sc7qVKlT2JT27zTM86Mk5pZx/AsU485I3PmNlxsyFBJsYTrrRtzkAuexDPDWKKn94dBeP8Kazidw1VZlXBSvYPRUnjbsBu20JZEfsviQb2tYutkDHBrvSuLSxmgjDebfDaEbvNr7u6L1IeWKy3aASUz3qsurue1JH8hDoMMz+WLnQ5X6sc7l/BpSCDwd2CfImw2jUMS+2sv21vd/lc4uBSfN6w4osd8csCvqAHBzZYVdgWfnnyEqDbHhFJwhse90kGJbj9KALhTlmmPKTvFu1fbMhMnhSZXNpDzPZrGjjKfPZEH4CCXppmGCm1cVNO/eH3G4iO1UdNubslSlOCK00MR3kFLzunG5CQpzrgcUtMd/uB5HMZgCwwcCY3AtPvP99VHIrC/3Z2dSzOIRY9cC9lyN4BnJWwq9DawQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] bpf: oomd_select_victim_memcg() skips subtrees at depth cap
  OOMD_MAX_DFS_DEPTH
- [Medium] bpf: oomd_reactive iterates every thread instead of processes
  under locks
- [Medium] bpf: oomd_terminate_memcg() repeats dump_header() per task
  under oom_lock
- [Medium] bpf: oomd_reactive_oom() misses mm_match_cgroup check and
  skips retry
- [Medium] bpf: full-tree css_task_iter under RCU in
  oomd_mem_cgroup_has_oom_target()
- [Medium] bpf: quadratic rescan and uncached omits in
  oomd_select_best_child()
--

commit 75955c754b235f40ad34c3b21a274c3a4131232f
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add reactive policy

This commit adds a standalone BPF OOMd reactive policy in
kernel/bpf/preload/oomd/ that selects cgroups to terminate on kernel-declar=
ed
OOMs using root-owned user.oomd_omit and user.oomd_avoid xattrs, greedy
top-down DFS with backtracking, and whole-cgroup termination via
bpf_oom_kill_process().

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel=
/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> new file mode 100644
> index 0000000000000..b6f361b88940b
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> @@ -0,0 +1,541 @@

[ ... ]

> +static __always_inline bool
> +oomd_memcg_has_local_eligible_task(struct mem_cgroup *m)
> +{
> +	struct task_struct *task;
> +
> +	bpf_for_each(css_task, task, &m->css, 0) {
> +		if (oomd_task_eligible(task))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Should this css_task loop and the one in oomd_terminate_memcg() iterate
processes with CSS_TASK_ITER_PROCS instead of passing 0?

With flags set to 0, css_task_iter_next() yields every individual thread,
acquiring global css_set_lock and taking a task refcount per thread while
holding oom_lock (and bpf_rcu_read_lock() here).  On cgroups with heavily
multi-threaded processes, such as protected oom_score_adj=3D-1000 daemons or
victims already marked with signal->oom_mm, this amplifies css_set_lock
contention and RCU hold times.

Switching to CSS_TASK_ITER_PROCS would match oomd_mem_cgroup_has_oom_target=
()
and mem_cgroup_scan_tasks(), provided zombie thread-group leaders with a NU=
LL
task->mm are still handled.

[ ... ]

> +		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE))
> +			continue;
> +		child =3D bpf_get_mem_cgroup(pos);
> +		if (!child)
> +			continue;
> +		best->has_child =3D true;
> +
> +		ccgrp =3D pos->cgroup;
> +		ccgid =3D oomd_cgroup_id(ccgrp);
> +		if (!ccgid) {
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}
> +
> +		seen =3D bpf_map_lookup_elem(opts->visited_map, &ccgid);
> +		if (seen && *seen =3D=3D gen) {
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}
> +
> +		if (!ccgrp || !oomd_cgroup_populated(ccgrp)) {
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}
> +
> +		oomd_cgroup_xattr_policy(ccgrp, st->xattr_buf,
> +					 sizeof(st->xattr_buf), &cprio);
> +		if (cprio <=3D OOMD_POLICY_OMIT) {
> +			if (stats)
> +				stats->skipped_omit++;
> +			bpf_put_mem_cgroup(child);
> +			continue;
> +		}

[Severity: Medium]
Can backtracking in oomd_select_victim_memcg() cause quadratic sibling
rescanning and double-counted skipped_omit stats here?

Each backtrack re-runs oomd_select_best_child() over all online children of
cur under bpf_rcu_read_lock() and oom_lock, up to OOMD_MAX_DFS_STEPS times.
Because bpf_get_mem_cgroup() and bpf_put_mem_cgroup() run before checking
opts->visited_map or oomd_cgroup_populated(), every already-visited or empty
sibling incurs refcount traffic on each pass.

In addition, children with user.oomd_omit=3D1 are never recorded in
opts->visited_map, so every backtrack repeats the kernfs ownership and xattr
lookups for omitted siblings and increments stats->skipped_omit again.
Recording omitted children in visited_map and checking visited/populated
status before acquiring a memcg reference would avoid both issues.

[ ... ]

> +		is_oom_group =3D !(depth =3D=3D 0 && opts->skip_base) &&
> +			       BPF_CORE_READ(cur, oom_group);
> +		is_depth_cap =3D depth + 1 >=3D OOMD_MAX_DFS_DEPTH;
> +
> +		/* If oom.group is not set and the depth cap not reached, traverse dow=
n a level. */
> +		if (!is_oom_group && !is_depth_cap)
> +			oomd_select_best_child(cur, cur_prio, gen, st, opts,
> +					       stats, &best);
> +
> +		/* Descend into the highest-ranked unvisited child. */
> +		if (best.found) {
> +			bpf_put_mem_cgroup(cur);
> +			if (depth + 1 < OOMD_MAX_DFS_DEPTH) {
> +				depth++;
> +				st->stack_cgids[depth & (OOMD_MAX_DFS_DEPTH - 1)] =3D best.cgid;
> +				st->stack_prios[depth & (OOMD_MAX_DFS_DEPTH - 1)] =3D best.prio;
> +			} else {
> +				bpf_map_update_elem(opts->visited_map,
> +						    &best.cgid, &gen, BPF_ANY);
> +			}
> +			continue;
> +		}
> +
> +		/* Terminal candidate (oom.group or leaf within depth cap): select if =
eligible. */
> +		if (is_oom_group ||
> +		    (!is_depth_cap && !best.has_child &&
> +		     !(depth =3D=3D 0 && opts->skip_base))) {

[Severity: High]
Does hitting OOMD_MAX_DFS_DEPTH silently skip the cgroup at depth 31 and its
entire subtree?

When depth reaches OOMD_MAX_DFS_DEPTH - 1 and memory.oom.group is 0,
is_depth_cap is true, so oomd_select_best_child() is skipped and the termin=
al
candidate check rejects cur because !is_depth_cap is false.  The DFS then
marks cur visited and backtracks out to sibling subtrees.

Since cgroup v2 defaults cgrp->max_depth to INT_MAX, an unprivileged user in
a delegated subtree can nest 31+ cgroups to make their workload immune to
oomd_reactive and redirect OOM kills onto other users' or system services'
cgroups (including user.oomd_avoid=3D1 cgroups).  Treating a depth-capped
cgroup as a terminal candidate (or falling back to the in-kernel OOM killer)
would close this bypass.

[ ... ]

> +			t =3D bpf_task_acquire(task);
> +			if (!t)
> +				continue;
> +			err =3D bpf_oom_kill_process(oc, t, msg);

[Severity: Medium]
Can calling bpf_oom_kill_process() once per task repeat dump_header() and
full process-list scans under oom_lock?

When the chosen leaf cgroup has default memory.oom.group=3D0 and multiple
processes, mem_cgroup_get_oom_group() returns NULL so each process re-enters
oom_kill_process().  With oom_rs using DEFAULT_RATELIMIT_BURST (10) and
sysctl_oom_dump_tasks enabled by default, a single reactive OOM event can
trigger up to 10 consecutive dump_header()/dump_tasks() dumps and an
O(P * N) series of for_each_process() scans in __oom_kill_process(), stalli=
ng
oom_lock and delaying OOM recovery on hosts with many processes.

> diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/pre=
load/oomd/oomd_reactive.bpf.c
> new file mode 100644
> index 0000000000000..80f14f0d41ce5
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
> @@ -0,0 +1,99 @@

[ ... ]

> +	if (base_memcg)
> +		base_memcg =3D bpf_get_mem_cgroup(&base_memcg->css);
> +	else
> +		base_memcg =3D bpf_get_root_mem_cgroup();
> +
> +	if (!base_memcg)
> +		return 0;
> +
> +	/* Back off without overwriting decision while a prior target exits */
> +	bpf_rcu_read_lock();
> +	if (oomd_mem_cgroup_has_oom_target(base_memcg)) {
> +		bpf_rcu_read_unlock();
> +		ret =3D 1;
> +		goto out_put_base;
> +	}
> +	bpf_rcu_read_unlock();

[Severity: Medium]
Can oomd_mem_cgroup_has_oom_target() cause global css_set_lock contention a=
nd
RCU stalls on global OOMs?

On a global OOM, base_memcg is root_mem_cgroup and no prior OOM target exis=
ts
yet, so oomd_mem_cgroup_has_oom_target() walks every populated cgroup and
opens a css_task iterator for each under a single unbroken
bpf_rcu_read_lock() without cond_resched().  Every iterator start, next, and
end acquires global spin_lock_irqsave(&css_set_lock), stalling fork, exit,
and cgroup migrations across all CPUs while holding oom_lock.

By comparison, mem_cgroup_scan_tasks() forbids root_mem_cgroup and calls
cond_resched() outside RCU; for global OOMs, bpf_iter_task_new() with
BPF_TASK_ITER_ALL_PROCS could scan processes locklessly under RCU without
touching css_set_lock.

> +	chosen =3D oomd_select_victim_memcg(base_memcg, &select_state, &opts,
> +					  &local.target_cgid, &sel_stats);
> +	local.scanned_candidates =3D sel_stats.scanned_candidates;
> +	local.skipped_omit =3D sel_stats.skipped_omit;
> +	local.skipped_ineligible =3D sel_stats.skipped_ineligible;
> +
> +	if (chosen) {
> +		ret =3D oomd_terminate_memcg(oc, chosen, select_state.walk_ids,
> +					   "bpf oomd reactive policy",
> +					   &local.terminated_pid,
> +					   &local.terminate_ret, NULL);
> +		bpf_put_mem_cgroup(chosen);
> +	}

[Severity: Medium]
If oomd_terminate_memcg() fails to kill any task in chosen, won't returning=
 0
bypass user.oomd_omit and user.oomd_avoid policies?

oomd_task_eligible() mirrors most of bpf_oom_kill_process()'s checks, but on
memcg OOMs it omits mm_match_cgroup(task->mm, oc->memcg), so a cgroup whose
tasks have mm->owner outside oc->memcg (for example via clone(CLONE_VM)
without CLONE_THREAD) is selected as chosen and then rejected with -EINVAL =
by
bpf_oom_kill_process().  A concurrent exit, vfork(), or oom_score_adj change
between selection and termination hits the same path.

Because oomd_reactive_oom() calls oomd_select_victim_memcg() only once and
returns 0 when oomd_terminate_memcg() kills nothing, out_of_memory() falls
back to select_bad_process(), which ignores user.oomd_omit and
user.oomd_avoid and can kill protected cgroups even when other eligible
candidates exist.  Marking chosen visited and retrying selection (and
checking mm_match_cgroup on memcg OOMs) would preserve the policy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D10

