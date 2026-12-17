Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 584CC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxzx0l6v
Received: by kanga.kvack.org (Postfix)
	id 168A16B0641; Thu, 17 Dec 2026 18:50:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13EED6B0644; Thu, 17 Dec 2026 18:50:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 054C46B0645; Thu, 17 Dec 2026 18:50:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B59A26B0641
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:50:10 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2FD8FC0504
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:50:10 +0000 (UTC)
X-FDA: 85555120980.26.E983AA4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 6AAB640002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:50:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mxzx0l6v;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551408;
	b=DoE5z6diFaLmfZoffESXs5VkabLOrCfIbkxk6O1CfcI6nEQQJiRi3QvLJmAkxzVIrmNkGJ
	WqdxFGP3BeNcIMQTDGufu/JQnNrD5ah+/i0iw5YvHNJAAtbWmVzigH0G5NeF12ZzOUl4o3
	ndcYJovSDZagnX7i7FDuVQegH519ceY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551408;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SX6OUAggODMqZMq2zMZZwq8JdMeOoZN4zd/+bWziw+k=;
	b=rTNW4xfqkT1nm7mwNtqkgPTOEb+e8aZ33qScAwW3E9Sqc435YNunzIS1Jjqmc02hZagzvj
	Qb7Hy7Y4LToV22RPnW5rt8fEEgAgsl+utdxAMzS4OiC//Dem/4m1KgXHfbOAyDhWJsSp8h
	Z2WATzvsSxis+K2g3Sbpch1lORzIDQo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mxzx0l6v;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1F8641FCB;
	Thu, 17 Dec 2026 23:50:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD381F000DB;
	Thu, 17 Dec 2026 23:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551407;
	bh=SX6OUAggODMqZMq2zMZZwq8JdMeOoZN4zd/+bWziw+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mxzx0l6vR4exAXGMWJtN/R/QYn5+mte+0dfdR6v0G5IGiS0KQWtqpwl8Z3tphgOEN
	 9mUsrJVPJzpZo9Ps7rNLqVeKGQx3NGjEkVELWdwn/KLDd8RYn506oJ8NhzDZLstDBZ
	 jaLSsZUDpG4vOrAHN8NHAiAo7NYlOlu+jWntL9WXiNqNq71LkWEtgEphatBYgYz9JW
	 26kIywB1VB9awmmJ5wQTdxD/verpJ5xDvb+sM6iGfwBJxWBlLZSVD3N8NuvtEjQW7g
	 KaeykQkdATv31JVFc6RDxNgYxZ8UNWGX4bn8+Sw0mYZ18XO3EQawnfSEUCie08UB3k
	 SBhm9rg7Sf7EA==
Message-ID: <sashiko-outbox-276419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 15/36] bpf, preload, oomd: add
 bpf_preload_oomd_reactive boot loader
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
In-Reply-To: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:50:05 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6AAB640002
X-Rspam-User:
X-Stat-Signature: hr6qiok3gku8icgq73asxc8zkigtaqgy
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797551408-459753
X-HE-Meta: U2FsdGVkX18RKH8ACwXix53R19XFDRvJhDeAtUq4EnJYHLTUHlP4gz4dQ2O3mvgOnaLM60DPLM3KZdR2CyDXsK+e208sKCZt056qVHw4xcO8anu8P1XM18BRlV+8/J1x3Xchc8YFVNq2jFIqyGYAyvm65szLrCmDMGa90jOXXOspTZxRTfIyzAveJJVvdSn2PUikVUldsW57NkletrsCXQfP7sHLaZjohOW3p2Kgab1t6/QWE/Iz3uNlChiq7qT/xQuhzwop7GSEbVDLuj8ZLrXUqKPp5gCtLuJdkWGX33JJUGoTSNa0onH0kQ6A12Jc2VQn0WVEojqkzj4ZZzYyYnqkRt/kUk6emgYTrVfFOEUeclupAymkSkw6TW7osYfKntzCyVARSkJBQ/dmt+qvCDeeFJeOQWlu2ir9gYnt1M338ySalf8YiuvmIQbl52UiNx9NIMjXPqWEftd9sGh0zJSmjk9JBxU8x6UVdlhoLu0HPdWVM2VAE/Cytnrm0Tj785DBE3elTembaEqDSuwnlJuWsg8l2NlUQnse3tlBduUolKoKf54VpmVqRaGQscgXey2ZqKlQrQEIIH6L0hRQdLfHgkHb6NfEZY3URgQcXq7RF2kgDplpzZRJbY2pPLQpYysCFC3JrpmHJ0SCgpdbPwUjid59PQJ6nMPFdBfDn1lKqnXifF71Gk01Ja3S9S0slw9GyBviB45i8C4kmaGLyyFw5j2mp4zoFfrsQTqT0W9Wma5Z9Dy3C/NSH8Qa+CQECN9JA2z6N3aXOcKD26zfgZDKQbM+PO6ZWMZnXi37/8tFQMP7sYKAIROnZfF/dtujH0Yz02cK0vmzIv0W0gU2LUhh4zv3E1/YjlQxE75GnJypZkwnH5EM524ZnEp1yzW35HakzTG1q9Y+u3iGJSXdakwvxyK49ueutA5ZgKVC8LFt9aGMm5L+HBtvFAQk9KpeCkb6u76QzUwfjskqm5H
 MsN+lTOS
 n3s2bTKEw6fDz5NgNE3nIgx9cSW1yp8Mfav22TujymgwRgs5GIuthh7MIzgS0oVF3ne1Vxqs0ag8O19BAszm2IuBguJlnlBg8UNcAPtmFN9cA4NeCig2iYByOwNprQDfvQaJ8jI7pU+So1QVfvnl5H4DRjG21F7t/o/BGXOruWRCAHeO4HFoAZTEO4Ak6I00n2kZS01ytdTCq9uid5tMLMoT8gflRoPUIZBWjXbvb8e6vkojxmazHgwIp3rcl7cpVXPbuYYY1iEGUC3Eox3kL3B6/W/OArLUAnBJFGsvUHB9FVaUg3iZS8qCZgpZGwrJ2WwM1taY8NBY/vmnMltJV7V+F1h4D1Fual2wGukUQdp3XrPoA5lCsdXwq/HVNC/Tbg66YUM/lB/1B5TYufjPTjOC21RAsPEmQtV+V8SOSYyUMZ+lt6YVTL2aD4H44aV8ByccrUIjxdfxMigLK4Y5s7D5oU0t7KTX3yFmKVjoPsdYhclNK9xNWbnujwp3gkUQCoFLyfEFirmC2gy3805pK3UzkcaNrKybQGkNbFpBxGOb2u8T7ZOl3/TcmVAhlJQ63Hq32E9z7IjlqSQ3ZOr4J/atnspYjp1lm+7OxjlPI+/MzcO95FVgu+WMtwDf2EKuL7g5G6q4pipOqtwWmTASKTcwx7vAGtIVIBJmSXzHQEjo5uPBZFzMDq799ZlKfm/Cr6GnpOfTF7ZoGsxd+dejJwIqjXdi528wSZGeQiRWgAHquCvKeSx90bwuVppfjGYoRZNgCoIIXG0I1TCi+kU64G8pZwaSZzf2e5Ja0j0qPTwk9AqxRRGlmHIBOwab5fj3SlVXXIBEzJzkZ0WHCq4olS7/STwy0/9TGfAupUOzRp7dadzLd+mQjacdIECszf2v+cTkkZoYrQF8+1Vw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: boot reactive OOM policy allows depth-cap OOM evasion via
  nested cgroups
- [Medium] bpf: BPF_LINK_UPDATE leaves boot pgscan_timer_map uref and
  sampler running
- [Medium] bpf: unconditional 1 Hz memcg tree walk and hrtimer wakeup
  from boot
--

commit 34d514ac97324bc5e94e1c9f140f9cb9a12cf29e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader

This commit adds a built-in boot loader (CONFIG_BPF_PRELOAD_OOMD_REACTIVE)
that loads and attaches the precompiled reactive BPF OOMd policy to the root
cgroup during late_initcall_sync and starts its pgscan sampling timer.  It
also enables the option in the BPF selftest config and adds a corresponding
selftest subtest.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/=
preload/bpf_preload_oomd_reactive.c
> new file mode 100644
> index 0000000000000..cf4bb3b0876ee
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c

[ ... ]

> +static int __init bpf_preload_oomd_reactive_init(void)
> +{
> +	struct oomd_reactive_bpf *skel;
> +	struct bpf_prog *start_prog;
> +	struct bpf_link *link =3D NULL;
> +	int err;

[ ... ]

> +	/*
> +	 * Keep usercnt >=3D 1 on pgscan_timer so the periodic pgscan sampler's
> +	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
> +	 */
> +	pgscan_timer_map =3D bpf_map_get_with_uref(skel->maps.pgscan_timer.map_=
fd);
> +	if (IS_ERR(pgscan_timer_map)) {
> +		err =3D PTR_ERR(pgscan_timer_map);
> +		pgscan_timer_map =3D NULL;
> +		goto out_close;
> +	}

[Severity: Medium]
When userspace replaces the boot policy via BPF_LINK_UPDATE or detaches it
via BPF_LINK_DETACH, what drops this pgscan_timer_map uref?

cgroup_struct_ops_link_update() only puts old_map, leaving
pgscan_timer_map->usercnt >=3D 1.  Because array_map_free_internal_structs()
only cancels bpf_timer and bpf_wq when usercnt reaches zero, the replaced
policy's 1 Hz sampler keeps running and pinning its maps indefinitely.

Even with commit "bpf, preload, oomd: support runtime disable via enabled
parameter", writing 0 to enabled also detaches policy_link, so it cannot st=
op
the orphaned sampler without detaching the replacement policy.

> +
> +	/* bpftool generates it with target_fd =3D=3D 0 (root of cgroup ns) */
> +	err =3D oomd_reactive_bpf__attach(skel);
> +	if (err)
> +		goto out_close;

[Severity: High]
Does attaching oomd_reactive_oom() to the root cgroup at boot let an
unprivileged user in a delegated cgroup2 subtree evade OOM termination by
nesting 31 or more cgroups?

cgroup.max.depth defaults to INT_MAX.  In oomd_select_victim_memcg(), once
the walk reaches depth 31 (OOMD_MAX_DFS_DEPTH - 1) on a cgroup with
memory.oom.group=3D0, is_depth_cap prevents both descending further and
selecting that cgroup as a terminal candidate:

kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h:oomd_select_victim_memc=
g() {
	...
		if (!is_oom_group && !is_depth_cap)
			oomd_select_best_child(cur, cur_prio, gen, st, opts,
					       stats, &best);
	...
		if ((is_oom_group ||
		     (!is_depth_cap && !best.has_child &&
		      !(depth =3D=3D 0 && opts->skip_base))) &&
		    cur_prio >=3D opts->min_priority) {
	...
}

The walk then marks the depth-31 cgroup visited and backtracks to root
because oomd_select_best_child() sets best->has_child before checking
visited_map.  From root, it SIGKILLs an unrelated sibling cgroup belonging =
to
another user or service and returns 1, bypassing select_bad_process().

Should a depth-capped subtree be treated as a selectable candidate, or retu=
rn
0 to fall back to the kernel OOM killer?

[ ... ]

> +	start_prog =3D bpf_prog_get_type(skel->progs.start.prog_fd,
> +				       BPF_PROG_TYPE_SYSCALL);
> +	if (IS_ERR(start_prog)) {
> +		err =3D PTR_ERR(start_prog);
> +		goto out_close;
> +	}
> +	err =3D oomd_preload_run_syscall_prog(start_prog);
> +	bpf_prog_put(start_prog);

[Severity: Medium]
Can starting the 1 Hz pgscan sampler unconditionally at boot cause continuo=
us
overhead on large hosts and prevent deep idle on tickless systems?

start_prog arms a non-deferrable CLOCK_MONOTONIC hrtimer
(HRTIMER_MODE_REL_SOFT) whose system_wq callback runs
oomd_pgscan_sample_tree() on root_memcg every second even with no memory
pressure.

Each tick calls bpf_mem_cgroup_flush_stats() (twice the 2-second cadence of
deferrable stats_flush_dwork in mm/memcontrol.c) and walks all populated
cgroups with css refcounts, cgroup local storage allocations, and per-cgroup
spinlocks.

On hosts with thousands of cgroups this adds steady O(N) kworker work and
global rstat_lock contention, while on NO_HZ_IDLE systems the non-deferrable
timer wakes idle CPUs every second.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D15

