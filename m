Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2ABCB606A331
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E24m3Yj4
Received: by kanga.kvack.org (Postfix)
	id C578B6B05BF; Wed,  9 Dec 2026 14:01:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C07186B05C0; Wed,  9 Dec 2026 14:01:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF6256B05C1; Wed,  9 Dec 2026 14:01:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7E6DC6B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:01:01 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 03C93140322
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:01:00 +0000 (UTC)
X-FDA: 85525361922.25.754BCBA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id ECCEE40019
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:00:58 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E24m3Yj4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842859;
	b=VU8hCvs2Lvhhh2QBAGaVOoEaIN5nq2YggQvLkZGkC4uwjsuL0V8LJtz1rA29HvrYkcYUZB
	jk/T4SQGrxWZB0Mdk3wSViyOspjSfWx0nyMBwk1sYyxljzQJypUUhaSOZyrvMuCjJHBGFv
	3LTU12B1O54VEy8IVJqS+RoGXDWIxyM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842859;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EZVWNdoy66U/OUux+O4Zxnzl9UyvfWx+xBToxMRdLjY=;
	b=B5Nr3wUDALGZiY73oHrf9MI1/NvEFXpKHUNia2v8NN4gXsJIyx8jWWFbUPoOuweM2ICsdB
	KiHTY3AR5JjR/NAjqnb/gt5aAqzAKn64/iuVi+MRYZVO0w5sOf5QmMwOicwDe+QJWPsxgR
	eFZbuUAraxt8wooW6Ca8O+sI7+6sGmM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E24m3Yj4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 658A360E5C;
	Wed,  9 Dec 2026 19:00:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07711F00A12;
	Wed,  9 Dec 2026 19:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842858;
	bh=EZVWNdoy66U/OUux+O4Zxnzl9UyvfWx+xBToxMRdLjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E24m3Yj4qjXELEe/APFoU8DJo5nrCAaE0Cpz27Hrr+/ODF6p8OUqLt0u2mqlF862l
	 RG9P6QSozkFs3iMQCttJ13D4BU873fEYsSaKgJoeow56vHSu/BDREc0sMgg1lgs7AR
	 BZxV3jgOu7uqGoSpVN8j+4pippBjRR3JcYo2yJjYNg3Djz6bbZUYq6WqOHePHNORxr
	 JCsPGM0wsVGUUY6QZQmF1jHt2uq+7nxlQy/miQBoPW86V97xj6bPhRvLvPLNuYs1sM
	 Fgm6GIELO3CNbVErru/auRhY3ZNjuln1Tku3QEOiMOJZNoViZHjF/k1tWL/tUJE6m7
	 kwaNH8lUwvlGA==
Message-ID: <sashiko-outbox-259413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-10-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:00:56 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: ECCEE40019
X-Stat-Signature: 396yyb9699zykqic9se99kp88m9bn54y
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796842858-270689
X-HE-Meta: U2FsdGVkX1/VG3DcU8oPgygD8iet8MV7ka1QxWWKSomF2tnBDTHYzze24KX1E/XgYZwtkNdd0tCVpgth7oC/Jiaq9bn8NMZ0VkYxlKEMsWfj1Muxcbm4T/d94Im46Bgw/kaslS/eB+kuGwI9I9/ABVp3AWv6DfeEnwUORkHiFYBSrSHOQLD3dV83SIe6Nj3xPhVU89BaNvCtGo2y5GCwYEyRUH8HThNcZkBkJvG1WadGzi0nWwfsI653n4QSFYq0eP5nY8ZBnu+tKO/7v5AtQ1mkgs/A2QzoO/fg0cys89nh8Fmf0goo1PbwPMfF4qksyOoLpBeCH0izX/a3HCGB7mKX6oUDn3Uaw8Qw2YZgy2CUshd4mOxHxFa5iyc/amV3LXZsKq+os/BYSOXawVxpSEOwuLKC6MHq233g0jeWPTLE+DoHMfVmnqf1UmjDkCMoRrdxW9WyTRx8W17GlsWH/TH4EH4rhixNgYKThiv9RIoDqWMVt4XOccOHZzpMuz9XImiZcw7VtGYh11mIeIhDAK9V8SDyTwZzBUxhiCSuayOpo0bR635cKvrH3vZPJ0ZZawyUk9oBVD/4uHTkl5W+OMcaIuB4lqWW7KadAGwUzOoFKcm9me4hwYvcC0sATS3G/mLDvbljgwErnVyPXA1K28sqje0bfRouNli45fof7uU1TeByJqYiH3UcHbqPUe5xv0WWhAATSJBypylZ2jOewE6dq/kBFUDDaseIjPozYxYab0cehFO+XjlvMXsW98So55gq9lRHVlESIZ78f9rd3wnAZfQt68QP1vVxXQzwQSHj5hyZ3aNgEDFQgxJ2jd/osY/F0SRxzyCRjfH1yihipN2p8UzAQx/gNXuvoFgdZ0ScV/gsak51Pce77SmXvfkZ77JCdKGAKtZTZA3J3D6PTOZNN2PHKpkK7Nx0gFKQu2tUerekyS6hsf8F/omdi2LpgHEAdUSXpUnGSIhmCUQ
 I1kGlgyE
 1NwsYR7sRL/LpBZxqCL1J9nMQWT7YqxGdBKDLldqJhh1SieBDUiqIYa8rUdifyntcBjfegFNhFr+PIP3XBa9uaaPomU1Md2D19uxQBmm24sRXy/OQFlXEUX5a/n4azxX2m0B2Z+/SYBjzj8p79yogG2xWEXoFE6SrXa95QHKemN7D8DQuetIwDG22/nmX7Q5BO8AtcaVOHL+HwOlpmUNrXcDXINQJwsZohk0JkFqpKk78ftCCWhy2lJeLPdZGWQadzxA8hROdLOGS3w0sL857sA7nTxvqzbLd/1Iny2SFbaWXynAbhINiSQjumBztVCwa0qOKclNO5NUzZe4+GYw1+2QEx1YWouqgFjVyf8GN1Ow4LRtPqXdSkNrwQpa87Zj5xig/ZMMc5ZfclHCBNL5G0dFnoZH80n6OVY3wviPbgHANle4n//Zydz9YdyF/opi56MBja8Y5/sl7wdAy7Dt5eorHI+zXVhz5PmTiOlDwJR2V3tbFWLUDHfo4CT49m8+0/eVrD+0DRBAjn8rFMv6GlFF6Dmd2NGLebRfZLewIyLx+pl6f9bd64miP8pqIAgSim4hJAUF9SJJbfc0E/xrsh753GnTKq8T7BX1eR+52pJVd7/aqpCrCtdOgCFBE6f2OmGEzPX0xq3Q7yIfGwQ/6KkS7v2FUUMAI3FdWFgM8tZeh+1Ww2om73qEUVjQvJw2/u+yFyM4zKgg5CU2SeUrZpx5xUVSZLwgBc/XBnj8o+EbfhBlyA/kAJbULs/XZ/rBZBzYo5V+HGW7EdYzhc7IgYH3zRcI8fATn9E1GJH6sy2hEsqy5sqklot4HRQSi1fYRtovs77YpEn9pn2WQ4GwcLxpoCg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] bpf: oomd_out_of_memory() checks cgrp->nr_descendants instead
  of css_pos
- [High] bpf: oomd_out_of_memory() ignores NUMA and cpuset OOM
  constraints
- [High] bpf: task_eligible() skips multithreaded processes with exited
  leaders
- [High] bpf: mem_cgroup_has_oom_target() misses exiting OOM victims
  during exit_mm()
- [Medium] bpf: oom_mm_is_active() ignores BPF_CORE_READ_INTO() errors
  and fails open
- [Medium] bpf: memory.oom.group candidates ignore descendant
  OOMD_PREFERENCE_OMIT
- [Medium] bpf: in-place oomd_decisions writes race readers and leave
  stale terminate_ret
- [Medium] bpf: oomd_pgscan_delta() inflates scores after 4096-entry LRU
  eviction
- [Medium] bpf: quadratic subtree rescans in oomd_out_of_memory() under
  oom_lock
- [Medium] bpf: unfiltered dying and empty memcg walks cause
  css_set_lock storms
- [Low] bpf: oomd_effective_preference() drops policies deeper than 16
  levels
--

commit 6ea7f5e089c63f08d3d5885957bf4d8f95422b68
Author: Ben Gardon <bgardon@google.com>

bpf, preload: add systemd-oomd style BPF OOM policy source

This commit adds a standalone systemd-oomd style BPF OOM policy under
kernel/bpf/preload/oom/reactive-systemd-oomd/ that ranks leaf and
memory.oom.group cgroups by pgscan delta with memory.current as a
tie-breaker, honoring optional per-cgroup OMIT and AVOID preferences.

> diff --git a/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c b/ke=
rnel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
> new file mode 100644
> index 0000000000000..c89d7560886d2
> --- /dev/null
> +++ b/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
> @@ -0,0 +1,555 @@

[ ... ]

> +static bool oom_mm_is_active(struct mm_struct *mm)
> +{
> +	unsigned long flags =3D 0;
> +
> +	if (!mm)
> +		return false;
> +
> +	BPF_CORE_READ_INTO(&flags, mm, flags.__mm_flags[0]);
> +	return !(flags & (1UL << MMF_OOM_SKIP));
> +}

[Severity: Medium]
Can oom_mm_is_active() fail open when BPF_CORE_READ_INTO() returns an error?

task_eligible() reads task->mm without holding task_lock(), and mm_cachep
does not use SLAB_TYPESAFE_BY_RCU, so an exiting task can concurrently free
its mm_struct via exit_mm() -> __mmdrop() while oom_mm_is_active() probes
it.  If bpf_probe_read_kernel() faults, flags stays 0 and the negated
MMF_OOM_SKIP check returns true, treating a dying task as eligible or
causing oomd_out_of_memory() to back off without killing a victim.
Returning false when BPF_CORE_READ_INTO() fails avoids failing open.

> +
> +static __u8 oomd_effective_preference(struct cgroup_subsys_state *css,
> +				      struct cgroup_subsys_state *root_css)
> +{
> +	__u8 pref =3D OOMD_PREFERENCE_NONE;
> +	struct cgroup_subsys_state *cur =3D css;
> +	int i;
> +
> +	for (i =3D 0; i < OOMD_MAX_ANCESTOR_DEPTH && cur; i++) {

[Severity: Low]
Does capping the ancestor walk at OOMD_MAX_ANCESTOR_DEPTH silently drop
inherited OMIT and AVOID policies in deeper cgroup hierarchies?

Default cgroup v2 nesting depth is unbounded (INT_MAX), so cgroups nested 16
or more levels below an ancestor with an oomd_policies entry are treated as
OOMD_PREFERENCE_NONE and can be OOM-killed.  Using bpf_for_each(css, ...)
with BPF_CGROUP_ITER_ANCESTORS_UP handles arbitrary cgroup depths.

[ ... ]

> +	/* Skip tasks without a live address space or already reaped (MMF_OOM_S=
KIP). */
> +	mm =3D BPF_CORE_READ(task, mm);
> +	if (!oom_mm_is_active(mm))
> +		return false;

[Severity: High]
Does checking only task->mm on tasks yielded by CSS_TASK_ITER_PROCS skip
multithreaded processes whose thread-group leader has exited?

Both mem_cgroup_has_eligible_task() and oomd_terminate_memcg() iterate with
CSS_TASK_ITER_PROCS, which skips non-leader threads and keeps yielding a
zombie leader while worker threads remain alive.  Once the leader calls
exit_mm(), its task->mm is NULL even though sibling threads still hold an
active mm, so task_eligible() rejects it and the cgroup is skipped as
ineligible.

An unprivileged process can trigger this with pthread_create() followed by
pthread_exit() from main, forcing unrelated cgroups to be OOM-killed
instead.  Iterating live threads with flags 0 (relying on the existing tgid
deduplication in oomd_terminate_memcg()) avoids missing these processes.

[ ... ]

> +/* Return true if any task in memcg (or its descendants) is already exit=
ing via OOM. */
> +static bool mem_cgroup_has_oom_target(struct mem_cgroup *memcg)
> +{
> +	struct cgroup_subsys_state *pos;
> +	struct task_struct *task;
> +	bool has_target =3D false;
> +
> +	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
> +		struct mem_cgroup *m =3D bpf_get_mem_cgroup(pos);
> +
> +		if (!m)
> +			continue;
> +		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
> +			if (oom_mm_is_active(BPF_CORE_READ(task, signal, oom_mm))) {
> +				has_target =3D true;
> +				break;
> +			}
> +		}

[Severity: High]
Will mem_cgroup_has_oom_target() miss an exiting OOM victim while it is
tearing down its address space in exit_mm()?

In do_exit(), exit_signals() sets PF_EXITING and drops signal->live to zero
well before exit_mm() frees pages and sets MMF_OOM_SKIP.  Without
CSS_TASK_ITER_WITH_DEAD, css_task_iter_advance() skips tasks with
PF_EXITING and signal->live =3D=3D 0, so concurrent OOM invocations fail to=
 back
off, overwrite oomd_decisions, and prematurely kill additional cgroups.

mem_cgroup_scan_tasks() passes CSS_TASK_ITER_PROCS |
CSS_TASK_ITER_WITH_DEAD for this reason; bpf_iter_css_task_new() currently
rejects CSS_TASK_ITER_WITH_DEAD with -EINVAL and would also need to allow
it.

[ ... ]

> +static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
> +{
> +	__u64 *last =3D bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
> +	__u64 delta =3D pgscan;
> +
> +	if (last) {
> +		if (pgscan >=3D *last)
> +			delta =3D pgscan - *last;
> +		*last =3D pgscan;
> +	} else {
> +		bpf_map_update_elem(&oomd_pgscan_state, &cgid, &pgscan, BPF_ANY);
> +	}
> +
> +	return delta;
> +}

[Severity: Medium]
Can eviction from the 4096-entry oomd_pgscan_state LRU map inflate pgscan
deltas for long-lived cgroups?

When more than 4096 candidate cgroups exist (or an unprivileged delegated
subtree creates them), evicting an older cgroup causes its next lookup to
miss and fall back to its entire cumulative lifetime pgscan as delta.  That
biases OOM selection toward innocent long-lived cgroups ahead of newly
created memory hogs whose incremental delta is smaller.

[ ... ]

> +	if (root_memcg)
> +		root_memcg =3D bpf_get_mem_cgroup(&root_memcg->css);
> +	else
> +		root_memcg =3D bpf_get_root_mem_cgroup();

[Severity: High]
Shouldn't oomd_out_of_memory() check oc->constraint before selecting victims
on global OOMs?

out_of_memory() invokes bpf_handle_oom() for global OOMs constrained by
CONSTRAINT_CPUSET or CONSTRAINT_MEMORY_POLICY, where the in-kernel selector
filters tasks with oom_cpuset_eligible().  Neither oomd_out_of_memory() nor
bpf_oom_kill_process() checks node eligibility, so a constrained OOM on one
NUMA node (for instance via MPOL_BIND) can repeatedly kill unrelated cgroups
on healthy nodes while freeing no memory on the constrained node.

Returning 0 when oc->constraint is CONSTRAINT_CPUSET or
CONSTRAINT_MEMORY_POLICY falls back safely to the kernel OOM selector.

[ ... ]

> +	decision =3D bpf_map_lookup_elem(&oomd_decisions, &zero);
> +	if (decision)
> +		__builtin_memset(decision, 0, sizeof(*decision));
> +
> +	bpf_mem_cgroup_flush_stats(root_memcg);

[Severity: Medium]
Can updating oomd_decisions in place expose transient or inconsistent state
to userspace readers?

Zeroing the live array element before sleeping in
bpf_mem_cgroup_flush_stats() and overwriting target_cgid on every
intermediate candidate lets concurrent BPF_MAP_LOOKUP_ELEM readers observe
all-zero, partial, or non-winning records.  Separately, in
oomd_terminate_memcg(), if an earlier retry writes a negative errno to
decision->terminate_ret and a later retry backs off on an active
signal->oom_mm, terminated_pid is set without resetting terminate_ret to 0.

Building the decision in a local struct on the stack (resetting
terminate_ret to 0 on retry backoff) and writing it to the map once at
completion avoids both issues.

> +
> +	bpf_rcu_read_lock();
> +	bpf_for_each(css, css_pos, &root_memcg->css,
> +		     BPF_CGROUP_ITER_DESCENDANTS_POST) {
> +		struct cgroup *cgrp =3D BPF_CORE_READ(css_pos, cgroup);
> +		bool is_leaf, is_oom_group;
> +
> +		/* A cgroup is a live leaf when it has no live descendants. */
> +		is_leaf =3D BPF_CORE_READ(cgrp, nr_descendants) =3D=3D 0;

[Severity: High]
Should leaf detection check css_pos->nr_descendants instead of
cgrp->nr_descendants?

struct cgroup::nr_descendants counts every child cgroup regardless of
enabled controllers, whereas this loop only visits memory-controller CSSes.
A memory leaf cgroup with memory.oom.group disabled and any threaded or
non-memory child (such as a cpu/pids-only child or an unprivileged mkdir()
in a delegated subtree) has cgrp->nr_descendants > 0, so it is skipped while
its children have no memory CSS to visit.  All tasks in that memcg become
invisible to the policy, forcing unrelated cgroups to be OOM-killed instead.

> +
> +		memcg =3D bpf_get_mem_cgroup(css_pos);
> +		if (!memcg)
> +			continue;

[Severity: Medium]
Can unfiltered walks over dying and empty memcgs cause css_set_lock
contention storms on OOM?

Dying memcgs pinned by lingering page cache or slab stay on parent->children
until their final reference drops, and bpf_get_mem_cgroup() uses
css_tryget() rather than css_tryget_online(), so it returns non-NULL for
them.  Both mem_cgroup_has_oom_target() and oomd_out_of_memory() then open
css_task iterators (allocating from bpf_global_ma and taking the global
IRQ-disabling css_set_lock) on every dying, empty, and non-leaf memcg inside
unbroken bpf_rcu_read_lock() sections under oom_lock, while also inflating
skipped_ineligible and skipped_omit.

Filtering on CSS_ONLINE and css->nr_populated_csets / nr_populated_children
avoids touching css_set_lock for these cgroups.

> +
> +		is_oom_group =3D BPF_CORE_READ(memcg, oom_group);
> +		if (!is_leaf && !is_oom_group) {
> +			bpf_put_mem_cgroup(memcg);
> +			continue;
> +		}
> +
> +		cgid =3D cgroup_id(cgrp);
> +		preference =3D oomd_effective_preference(css_pos, &root_memcg->css);

[Severity: Medium]
Can a non-leaf memory.oom.group candidate bypass OOMD_PREFERENCE_OMIT on one
of its descendants?

oomd_effective_preference() only walks upward toward root_css, and neither
mem_cgroup_has_eligible_task() nor oomd_terminate_memcg() checks
oomd_policies when descending into children.  If a parent has
memory.oom.group enabled and a child is marked OOMD_PREFERENCE_OMIT, the
parent can still be scored using the child's hierarchical usage and
selected, causing oom_kill_process() to recursively kill every task in the
subtree including the protected child.

[ ... ]

> +		if (!mem_cgroup_has_eligible_task(memcg)) {
> +			if (decision)
> +				decision->skipped_ineligible++;
> +			bpf_put_mem_cgroup(memcg);
> +			continue;
> +		}

[Severity: Medium]
Does calling mem_cgroup_has_eligible_task() inside the post-order walk cause
quadratic subtree rescans under oom_lock?

For every leaf and memory.oom.group candidate,
mem_cgroup_has_eligible_task() launches a fresh pre-order walk over the
entire subtree and opens a css_task iterator on each descendant, repeatedly
allocating from bpf_global_ma and taking global css_set_lock inside a single
bpf_rcu_read_lock() section.  In hierarchies with nested memory.oom.group
cgroups, this scales quadratically, stalling oom_lock and extending RCU
critical sections.

Because the outer walk is already post-order, descendant eligibility could
be propagated bottom-up in a single pass instead of re-walking subtrees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D9

