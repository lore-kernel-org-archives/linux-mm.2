Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 304E7606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7hVXuZV
Received: by kanga.kvack.org (Postfix)
	id 7EAC66B0714; Thu, 17 Dec 2026 19:02:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C3206B071C; Thu, 17 Dec 2026 19:02:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68A286B071D; Thu, 17 Dec 2026 19:02:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 40C336B0714
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:02:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C87D1804F6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:02:25 +0000 (UTC)
X-FDA: 85555151850.19.BCDF2D6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 13F39A0012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:02:23 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7hVXuZV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552144;
	b=pwWN+9gJPyYz3s+xgQMhriYqVM7NiNdWFYdRtnH3aOf+X6y/roO7SF3BUdtKvY2GpVGP61
	NwYGvHopItmKaXjnXfXrqbz3FJRovuIdXBwxFPooTh4ONH4VNqi4fwujAY/95xdGIeyBLG
	gWKzU6+7chCeB+LS6XQJmE83s6cvPME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552144;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UqmSZeP2BAGQbQirflEIUFuPZDRgpUrK7Gp9KmLzTAM=;
	b=tHNU3Ko0QFSUopdUdLnhX20jUl/woGDeFtZNU2bSWO3ttNS7joHFphAae+cr0Rluh1YO7P
	FmTCx5txV5ZxMFRHAb2ZL5DGRv5gpilkJ8xnh9eO/PFdgCX/GMHymbyDlwk2kZaJ4Khqgb
	mAzD+fiu5rL9okbUV7/vt41NfQOLIhY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7hVXuZV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89E99602CC;
	Fri, 18 Dec 2026 00:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C7A1F000D9;
	Fri, 18 Dec 2026 00:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552143;
	bh=UqmSZeP2BAGQbQirflEIUFuPZDRgpUrK7Gp9KmLzTAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7hVXuZVjiKxhVn0wb/JqqMDcbnUtbIcyHpRy3RbvlXkAoSr4Zb5uM6PXeR4Zh2d/
	 tDShPq/kNJCh9fVIErMbUHwQP7L/LIlD11njUnZqRz+zaRdmfqEy9wbMCactdCvhLB
	 /vGf7GfXOoXg5YcjaFEmOCOMhUZcpawX17tvVq7/Udqx7uf6rCjTjaFVYyud7pDrdS
	 WrrpEqzC6B0EROKnLbQE9IZOiC6ZwtBVqqM2vUjCdbsAI8Au/FUBOwDLb6bqx2FNa8
	 4MEcsNy+DqIpwfMMEFQQER0euXjhAt26Sfxe7QEWSnQeI4kw+W0bF0LAbRvzXfbpND
	 +9GGtms3RXAjQ==
Message-ID: <sashiko-outbox-276450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 30/36] bpf, preload, oomd: add PSI policy
 source and tests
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
In-Reply-To: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 00:02:20 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: zwqrua88t5993rkpujo9tmutwar3arur
X-Rspamd-Queue-Id: 13F39A0012
X-HE-Tag: 1797552143-507158
X-HE-Meta: U2FsdGVkX1+M2x1tnkZhMh3UMI6rygBYMor+u9PbL8CJ0sgZ75fIg4orZCbbeJETEPNlcoy4kt3Xzgic4pSq2Bq4s1kc6BGg1bJf9/IaR3fTp8Znm8Ew93SWT/JjDulh2Rm9mYGSE3iqdNdhnsqQwZypSFtZRmeoS8bco35MacUzUWe4eRkQbjAWuLXwCDuRGejHooik2fmdEQ30P9HudQj9tq2W/P28X4Gl/N/xmezvomer0fye+ru7yNnUAZsJFYL/2Q+tC2vM2XYQEaPDwdHyAX7k+CnlcAIOUcl3rrW6tXkrLunBeO2hv3UdgRR6ekYixhFzPgmJsNyhlHvTLiE57t5uKYEJBMsWckGlj+2fDPk1tvv6OWeB3yhRxGkgeGAk8o7TnomKIyaW74W08KyqWQwzVzWGnoYmFLbbY5BL2FYO+jc+wMUBvINmbE8TbC/nt2cLjOWqv1bJeb0xf51NV5g9PLzYXQkz+HbpkDlow72uiAWKG7VV2JlAJljzXEcOx3L6Eg1KnALlqPXD1PxVBKnDC1rru0pL1P7Pr1Y0ITZNM2NWKPMaS8ul3o+e/D9vlnmkcqVqFf2VulTVR0aVjhSdD00pD7HAt+Tnq+klsq+rqA6pTijInMYhtY849LhjFEjCVuvGCJjmTss56a4uzIdU8/4CgKxe3336VO5pBixisIVOS6kinpYqCB1gU0jBD49cCM4Et7KK4fdD5BS5Df8QRXhHjhKacmrwjVXk9+I4K4DdfiRhI36NXA59bxEp0m5q96z65v6yLCXacUfzhm4Htfe9iR5JFPF592o1bBVvzsoAZ/WmNSBO35bira95a1oAimcH5b2Ui5XS1eqXI6IL3GIbIwbTj4HGU9TJnOyx83GtC3oMltWQt3ZeI8CSi9EV+d5Hcr8Ku80jiZIif24WIv1/PUJWaqBC6XrB62/mkwyzgsU9/2kNxhhNGLhGbISFz/E73pU1TI3
 B5Bkjt2C
 vT+4REwzd5SX9Zmjc9QOno0O1ho/bFoewg168u9djH4hiczSr4Q3Usq3dsV2MX7Wvi4XMVn8ZkmnRQwtnqKxpWgcOpR2vvVN9Euz6MCY+vVM2ChQArNqpwPlviXZcBQQN67FFCRZll6aLkYQbbhF7qknFbthDnQ4KvH+D7yHRpdb0xD++MowBgBAJpEkVh+ydPpoOhw/s0brP8OFe9bz6/7oDNrl1Dg7h/MjAg9JKHNQ1ybdYRJ2YoCOqXqZthYdSIyaFDicTF9TfURJEZSVdkk8fh8yGwJ1UJX0u90OLg9WZ/03iTC1FAsR5/KjENrQQEXo3ELtd6nj2bcMOM7kEdR04gMzkEScq7X5mHaJJzPYnJwEtOgQNKgZlW00j1nvx2+h3OEa3jgrQL2hlcG1LOluxJ7oH3JmpQqdUFscCJN6qzyVB6fQhDOoKT65yPNbJJR1hqUFtSn9Cq716d0mSHzWAAKjxnT/E8yB0h/iLQNOfuvchCNns4Gl04fhgV5ODCeGj/dsoAtVXnoMhEFc58HPgJSRxNgufeIGlPMdEXS8kP1AeJ+0k7+ajFrzmRVDzqSYNPNTyDbgvQc/rygucK/jupW74pNkNiD6w0JwMMnEIM678PfuoUZOex8RKJPf5GIRIJvltzeAzeRPvo9d+13EVtOJC/iZnhC6I4h6yREh6TWzeTgWlWleshag+F4DYKSKsMVS27h0sROt9d/47P+3TbfCiZ5pbq0LElM0F0uXYZOGdx0/hftaC5xKJJ5Dw7a2lZpEMx9XFkqAcWo0cPDh4TwS3atNH/hkwZ+ts31EG0atEaFuRzoPv39kFXcko1j//2hcfeE/6j691j37khqZ9Pw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: oomd_psi split config maps and psi_oom_wq_cb()
  monitored_cgid TOCTOU
- [Medium] bpf: oomd_psi LRU cooldown_state eviction bypasses
  cooldown_ms and starves wq
- [Medium] bpf: single-slot wq_map in oomd_psi_avgs() drops concurrent
  PSI triggers
--

commit 4afd169135e45eb79c6a35bf843682e3a683230e
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add PSI policy source and tests

This commit adds a proactive PSI-triggered OOM policy in
kernel/bpf/preload/oomd/oomd_psi.bpf.c that attaches to
tp_btf/psi_avgs_work_tp and schedules a bpf_wq callback to call
bpf_out_of_memory() when a cgroup's 10-second full memory pressure
average reaches pressure_threshold_pct, along with a BPF selftest.

> diff --git a/kernel/bpf/preload/oomd/oomd_psi.bpf.c b/kernel/bpf/preload/=
oomd/oomd_psi.bpf.c
> new file mode 100644
> index 0000000000000..e38548201691c
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
> @@ -0,0 +1,290 @@

[ ... ]

> +/*
> + * 10-second full memory pressure threshold in integer percent [1..100]
> + * (0 disables proactive PSI triggering).
> + */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u64);
> +} pressure_threshold_pct SEC(".maps");
> +
> +/* Optional cgroup ID to scope monitoring (0 monitors all cgroups). */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u64);
> +} monitored_cgid SEC(".maps");
> +
> +/* Optional per-cgroup cooldown in ms (0 uses OOMD_PSI_DEFAULT_COOLDOWN_=
MS). */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_ARRAY);
> +	__uint(max_entries, 1);
> +	__type(key, __u32);
> +	__type(value, __u64);
> +} cooldown_ms SEC(".maps");

[Severity: Medium]
Can splitting pressure_threshold_pct, monitored_cgid, and cooldown_ms
across separate unlocked array maps cause unintended global or
out-of-scope OOMs during live reconfiguration?

Because monitored_cgid =3D=3D 0 monitors all cgroups including root, updati=
ng
the threshold and scope from userspace requires two separate map updates.
oomd_psi_avgs() reads both maps independently and can observe a torn pair
such as (new_threshold, 0), triggering bpf_out_of_memory(NULL, 0, 0) on
the whole host.

In addition, psi_oom_wq_cb() re-checks configured_threshold_pct() after
workqueue deferral but never re-checks configured_monitored_cgid()
against elem->pending_cgid, so even disarming the threshold around a
scope change can still fire on a stale cgroup:

CPU0 (oomd_psi_avgs / kworker)        CPU1 (userspace)
oomd_psi_avgs()
  elem->pending_cgid =3D cgid_A
  bpf_wq_start(&elem->wq, 0)
                                      pressure_threshold_pct =3D 0
                                      monitored_cgid =3D cgid_B
                                      pressure_threshold_pct =3D T
psi_oom_wq_cb()
  configured_threshold_pct() -> T
  bpf_out_of_memory(memcg_A, 0, 0)    <-- out-of-scope OOM

Since check_map_prog_compatibility() rejects bpf_spin_lock in tracing
programs, bundling these fields into a single struct in a single-entry
BPF_MAP_TYPE_HASH (atomically replaced via RCU) or guarding it with
bpf_res_spin_lock, and re-validating monitored_cgid in psi_oom_wq_cb(),
would avoid both races.

[ ... ]

> +/* Per-pressured-cgroup last trigger timestamp to prevent cross-cgroup s=
tarvation. */
> +struct {
> +	__uint(type, BPF_MAP_TYPE_LRU_HASH);
> +	__uint(max_entries, 4096);
> +	__type(key, __u64);
> +	__type(value, __u64);
> +} cooldown_state SEC(".maps");

[Severity: Medium]
Can LRU eviction from the 4096-entry cooldown_state map bypass
cooldown_ms rate limiting when monitored_cgid is 0?

in_cooldown() treats a missing lookup as not in cooldown, so once a
cgroup's entry is evicted it can trigger proactive OOMs on every 2-second
PSI_FREQ tick instead of respecting cooldown_ms.

Because cgroup_create() allocates a psi_group even for cgroups without
+memory enabled, those cgroups still fire psi_avgs_work_tp, claim the
global wq_map slot in oomd_psi_avgs(), fail oomd_memcg_from_id() in
psi_oom_wq_cb(), and still call arm_cooldown().  Churning more than 4096
cgroups (including delegated child cgroups without +memory) therefore
evicts legitimate cgroups' cooldown timestamps while contending on
wq_map.

Storing per-cgroup cooldown state in BPF_MAP_TYPE_CGRP_STORAGE and
verifying memcg presence before claiming wq_map would prevent
cross-cgroup eviction and workqueue contention from non-memcg cgroups.

[ ... ]

> +	elem =3D bpf_map_lookup_elem(&wq_map, &key);
> +	if (!elem)
> +		return 0;
> +
> +	if (in_cooldown(cgid))
> +		return 0;
> +
> +	if (!__sync_bool_compare_and_swap(&elem->pending, 0, 1))
> +		return 0;
> +
> +	elem->pending_cgid =3D cgid;
> +	elem->pending_is_root =3D is_root;

[Severity: Medium]
Does the single-entry wq_map silently drop concurrent PSI triggers and
starve pressured cgroups when multiple cgroups fire in the same tick?

psi_group_change() schedules avgs_work at 2-second PSI_FREQ intervals
across all ancestors in the same jiffy, and elem->pending remains set
across kworker scheduling delay and the entire synchronous
bpf_out_of_memory() call in psi_oom_wq_cb().  Any other pressured cgroup
whose callback runs during that window fails the compare-and-swap on
elem->pending and must wait at least another 2-second tick.

With N simultaneously pressured cgroups under monitored_cgid =3D=3D 0, at
most one cgroup is serviced per PSI_FREQ tick.  At the default 5000 ms
cooldown, once more than three cgroups are pressured together, earlier
cgroups exit cooldown while their 10-second avg10 is still above
threshold and can repeatedly reclaim the single slot, starving the
remaining cgroups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D30

