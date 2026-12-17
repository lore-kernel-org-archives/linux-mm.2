Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C116606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBfWZEf8
Received: by kanga.kvack.org (Postfix)
	id ED4D26B061B; Thu, 17 Dec 2026 18:49:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAC206B061D; Thu, 17 Dec 2026 18:49:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE9A16B0638; Thu, 17 Dec 2026 18:49:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AF1C86B061B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:49:42 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 801BA1C3C10
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:41 +0000 (UTC)
X-FDA: 85555119762.20.BD7042B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id B9B07100010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:39 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBfWZEf8;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551379;
	b=tmkA46asngvtrUTsHYcTlekaY1LqgSYPX6vJaGO+EgZ3FIhnMm1VQZB/abp4vv9kHlak3Z
	w2veRozKhWzSvH2NGT0cGHKO2Aa2qkUk0JxGa+UX0ddzG+iwxs5i6FAUz7FcGlMvt5d7jw
	hc6JpRCRzH8pZy7saEADzr0O9kg9xY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551379;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BcLsCUYmYT0khfHUgrxkcf6eAABkTWT8j3Bes1njEHQ=;
	b=OuGCRnaIxmGLrLA2qMCB6N/2gofOO1sG9DKMKjb0SQinWUwdU9W2EM+46J73Fs3ZkQJaah
	38hWF2HrashYTer1K8QlV4iWzYtatjX3kFXABec8sn7g1EziXZCd+6OYpr3gNiOd0QAGqf
	zGM5c4abA0njGSH9Sck8IAOg84o5Vc8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBfWZEf8;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2E0044D8A;
	Thu, 17 Dec 2026 23:49:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4985F1F000D9;
	Thu, 17 Dec 2026 23:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551378;
	bh=BcLsCUYmYT0khfHUgrxkcf6eAABkTWT8j3Bes1njEHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QBfWZEf8IXIu7Jw8Sv7Q8JMFWSQsENENJA1Fh97qKQa0NKoIgxmXTBXE9an4rjG7T
	 rUx9cUMPxo67fVkp1DjMwJo1yUiOPg2mGsKMTJmHKILaZxR17RUx/FDTqpfqxSC0bH
	 w47AYf5VmMl6LVOyE/wbrrwwSkrgZI6jGSTM7y/6XJVdu7nznMCZPj6LH1KQO6dIe8
	 eTKBtNJhpAtVxIBe7sQqjSfB4i8efsCkMAulZPOoxx64I5JymAjYWnDyH7ZgW0xJEe
	 PDNU1GdwbDSnbQK29K06MM6FoyDGCiIiFaBwClIlo5tlGp+ZaXwTphCAtQ1W5hgXXH
	 syKIltYKHMnnA==
Message-ID: <sashiko-outbox-276410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 21/36] bpf, preload, oomd: add free memory
 threshold policy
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
In-Reply-To: <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:49:36 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B9B07100010
X-Rspam-User:
X-Stat-Signature: eor44zsnbjba5uyi6opsa89ecwss7ti3
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797551379-870510
X-HE-Meta: U2FsdGVkX1/uq7YNvnVoSz0wsTRdJwzb2QbELz7yXdL0Mkli8uGks3jJAdac1X5/TSEXGau3ZVUuL5VIiyU/8CGiFfcFN5hGf5ibTBKX5eLd8W2ZkSXyAof+CZDj3VjxSInEDtQHmN3SA0Jb+CMHl41Up3Cgsz3a/dSu9yFiXdXVcaqt9Za3JshcDpcNLnJ/KiipixwF6dCkOtTxHneaaWfGnkRbC1LZfTp1kc7qBgRgGwrLaYvz3wfc9iv8m3kuORWq5bM0KVFBYZQn0WXR8w86TCplsesPGXNtvn/V4j0FcuXsFh20DsRMWmI3LIYJG8wa7kQaF19N5+1/R/dD1Sc/q2JL/uhAvjnQdSKaHqwzsJ6/U9exF35+6qzm/UCMVx2g9pJxMHbXaHl5XqTlFvcbOOf8qTkXYvUJRvZ8DVeCYw+0zOO6lAyOBVdpqkBcskah+JoFRZwEe1V0M0RUDaszkau4uTzecImzyC14lld0UkSNP4BP6GWNRfAaBv1/Nkb08SxjqXiROvRDNOlcjjajW4tz71iV+QpCZngeP5rd20hGSV3BLpATC78iXgGi76TGfoo3YmtU2rnEmJ7/cc4dq4mcvQ4cUeVeU2ZYzTzQsbWMEgPZxieo8+Cy8y7QgaSYyzWbeoeJVoAVr6PyUfjwFsxQQ0EP8uY1exlbXf2NbXBqeg/KUE8hAbtvtrUmYd+7uPjzylPQHloZLiEy74odzF1T4ABX7FOstX7mNqlBUgyYYqgPkmYBDPjg5ax/zKm86edLgbYuXXECcHONeUU4/aOTG+ywhCqLKf44xUdKheFBU9RgRDUKaRKuuTTcjsBjEcZhARNE+0kcmwXc+tOSk6LtGL/i4f9ujoYkjKhUx4U3MhJQa7uYG0UsRpY73QxNiMkKaihgO2gKKukRJ/l3WSP1j5PIdhFFcSXCIg1utTThKjO5fO+0xtACpnXTCqvsZlNmtmLrMW9cReS
 8mvG5TSC
 BeKwovpeXiRGhOt+1ukOEaeYcFiUyMUfWNUewmKE0U23aqocoGs29HeOPiTMvR0nQ0OD6+oWBJph1Vo85vd5eRGstNUEyAS+usaBbozdLgYLmnfm1glUa7XkEFzm6B1SRLAdVBQzHp+V7yhZAmM7AZytTMcbqnoxWlf1etk67mi3hTFCN+pvtkKBzpTMJmXyCCGbBYgOWRRv5Yd5ivhfOwMFEKXG2KFPyzhzZfifOhpd9IMV7J3qMeUBxpUjLjc0//a4c+k0PfeS8yG3GJuJXuWIPAGSPIT++mykQMJsnSk52+wtLffIApUjJcCcnAoaU6AuRe20eg65Z58aVgqeiwIoI9Sf3GLQH8hRAJHMq1+tp3uOb+p0OLh6a0vR++mP6oa4YIe188O+jJfiqIkQkepYcFz3ob73T9RGOONL8V3c98XGG9Xei7ZZSCwfkDQpy7JR3BtyPdEUgQd0TrkAIcVp2zUWpp0cxOoXDHzl3FGnIZORkGPDdp/Gj4ynS3Dn+q4xOvPlTmfYWn7bc155j9PNgl52uv/Ieh5uucDqfOTr+CKkmpVRWNoeEvv5ccwAcQL2qFF85XqdyTCpP89QB4wn2Gp8FXList1Ce5H9RJL9uMGk7UFbd/mjICvTl1HdJ23daBmi3Pu7gedOViyClJ/Pjhj5sPSnEFRk2JvEAQ8ELxR2H1qgGRX0cnWmQ2LNKitxyW5gsn7O1N3LgEew/wzlnVod9uhETC2t5LiKsa+xWqoX2YGdfLjNJuXDGwZRF6h2X3ZbGKKpr5m6B5YIXidHF3u7RINNZ6fGaG+mqVXo/rkUrbcgM3lZf8UvN3xwsMs1Xf7Kk1PlYf96eLRqfgkADJSBcMLs7S7EB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] bpf: typed const char ksym for vm_zone_stat breaks host
  free-memory polling
- [Medium] bpf: oomd_threshold: stop() does not drain in-flight
  reclaim_wq_cb()
- [Medium] bpf: oomd_threshold: 32-bit wrap in bpf_mem_cgroup_usage()
  breaks headroom
- [Low] bpf: oomd_threshold: unconsumed queued_gen allows duplicate OOM
  triggers
- [Low] bpf: oomd_threshold: TOCTOU on timer rearm in reclaim_wq_cb()
  across restarts
- [Low] bpf: oomd_threshold: unserialized start() and stop() can wedge
  polling
- [Low] selftests/bpf: hardcoded sample count race in
  test_pgscan_delta_ranking()
--

commit 8fce7c836394c911d1df8e0f69c5c9a3d7a166a5
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add free memory threshold policy

This commit adds the oomd_threshold BPF policy, which polls free memory on
a 1-second timer and invokes bpf_out_of_memory() from a sleepable workqueue
callback when free memory drops below a configured threshold, along with
selftests in test_oomd_threshold.c.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/pr=
eload/oomd/oomd_threshold.bpf.c
> new file mode 100644
> index 0000000000000..ca9ceddaffe87
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> @@ -0,0 +1,344 @@

[ ... ]

> +extern const char vm_zone_stat __ksym __weak;

[Severity: High]
Should vm_zone_stat be declared as extern const void rather than extern
const char?

In libbpf's bpf_object__collect_externs(), a non-void extern gets a
non-zero ext->ksym.type_id, which makes both libbpf and light-skeleton
gen_loader resolve it via vmlinux BTF_KIND_VAR lookup instead of kallsyms.
Default kernel BTF builds in scripts/Makefile.btf omit global_var, so
vm_zone_stat is absent from vmlinux BTF and __weak leaves it unresolved (0);
bpf_ksym_exists(&vm_zone_stat) in base_free_bytes() then always returns
false and -ENOENT, disabling host-wide (base_cgid =3D=3D 0) and
unlimited-memcg monitoring.

Conversely, on kernels built with global_var BTF enabled,
bpf_object__resolve_ksym_var_btf_id() rejects the type mismatch between
char and atomic_long_t[] with -EINVAL, causing program load to fail even
for memcg-scoped configurations.  Declaring extern const void vm_zone_stat
__ksym __weak and casting (const char *)&vm_zone_stat for offset
arithmetic avoids both failures.

[ ... ]

> +			if (!oomd_read_memcg_max(m, long_sz, &max) &&
> +			    max < pc_max) {
> +				__u64 usage =3D bpf_mem_cgroup_usage(m);
> +				__u64 limit =3D max * page_size;
> +				__u64 avail =3D limit > usage ? limit - usage : 0;

[Severity: Medium]
Can bpf_mem_cgroup_usage() wrap modulo 4 GiB here on 32-bit kernels?

base_free_bytes() explicitly supports long_sz =3D=3D 4 and computes limit in
64-bit __u64, but bpf_mem_cgroup_usage() in mm/bpf_memcontrol.c multiplies
page_counter_read(&memcg->memory) * PAGE_SIZE in unsigned long and returns
unsigned long.  On 32-bit PAE/LPAE kernels, a cgroup with memory.max and
usage at or above 4 GiB wraps usage modulo 4 GiB, inflating avail by
multiples of 4 GiB and causing base_free_bytes() to miss proactive OOM
triggers.

[ ... ]

> +static int reclaim_wq_cb(void *map, int *key, void *value)
> +{
> +	struct timer_elem *elem =3D value;
> +	struct mem_cgroup *base;
> +	__u64 gen =3D *(volatile __u64 *)&elem->queued_gen;

[Severity: Low]
Can reading elem->queued_gen without clearing it allow a duplicate
immediate bpf_out_of_memory() call across a stop()/start() restart?

kworker                           CPU1
reclaim_wq_cb() (gen 1)
  <preempted before queued_gen>
                                  stop() -> active_gen =3D 0
                                  start() -> active_gen =3D 2
                                  timer_cb() (gen 2)
                                    queued_gen =3D 2
                                    bpf_wq_start()  (queues 2nd run)
  gen =3D elem->queued_gen (=3D=3D 2)
  bpf_out_of_memory()
  rearm timer
reclaim_wq_cb() (2nd run)
  gen =3D elem->queued_gen (=3D=3D 2)
  bpf_out_of_memory()  <-- duplicate immediate trigger

Because WORK_STRUCT_PENDING is cleared when the first worker dequeues the
work item, generation 2's bpf_wq_start() queues a second run.  Since
reclaim_wq_cb() does not atomically consume elem->queued_gen (for example
via __sync_lock_test_and_set(&elem->queued_gen, 0)), both runs observe
gen =3D=3D 2 and invoke bpf_out_of_memory() back to back without waiting for
the 1-second poll interval.

[ ... ]

> +rearm:
> +	if (current_gen() =3D=3D gen)
> +		bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +	return 0;

[Severity: Low]
Is there a TOCTOU race between current_gen() =3D=3D gen and bpf_timer_start=
()
when polling is restarted via stop() and start()?

kworker                           CPU1
reclaim_wq_cb() (gen 1)
  if (current_gen() =3D=3D 1)  (true)
  <preempted>
                                  stop() -> bpf_timer_cancel()
                                  start() -> bpf_timer_set_callback()
                                    active_gen =3D 2, start timer
                                  timer_cb() (gen 2)
                                    bpf_wq_start()  (timer disarmed)
  bpf_timer_start()  <-- rearms timer while gen 2 work is pending

Because start() restores the timer callback on the same timer object, the
stale worker's bpf_timer_start() succeeds and leaves elem->timer armed
while generation 2's reclaim_wq_cb() is pending (or resets generation 2's
deadline), breaking the single-in-flight alternation between timer and
workqueue.

[ ... ]

> +	gen =3D __sync_add_and_fetch(&next_gen, 1);
> +	if (!gen)
> +		gen =3D __sync_add_and_fetch(&next_gen, 1);
> +	__sync_lock_test_and_set(&active_gen, gen);
> +	err =3D bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0=
);
> +	if (err) {
> +		__sync_bool_compare_and_swap(&active_gen, gen, 0);
> +		return err;
> +	}
> +	return 0;
> +}

[Severity: Low]
Can concurrent start() and stop() calls wedge periodic polling while both
return 0?

CPU0                              CPU1
                                  stop()
                                    active_gen =3D 0
start()
  bpf_timer_set_callback()
  active_gen =3D gen
  bpf_timer_start()
  return 0
                                    bpf_timer_cancel()  <-- disarms timer
                                    return 0

active_gen remains non-zero while elem->timer is cancelled with a NULL
callback, silently stopping polling.  Two concurrent start() calls can also
interleave between incrementing next_gen and writing active_gen,
overwriting active_gen with a lower generation.

> +
> +/* Cancel the periodic polling timer and prevent pending callbacks from =
rearming. */
> +SEC("syscall")
> +int stop(void *ctx)
> +{
> +	struct timer_elem *elem;
> +	__u32 key =3D 0;
> +
> +	__sync_lock_test_and_set(&active_gen, 0);
> +	elem =3D bpf_map_lookup_elem(&reclaim_timer, &key);
> +	if (!elem)
> +		return 0;
> +	bpf_timer_cancel(&elem->timer);
> +	return 0;
> +}

[Severity: Medium]
Does stop() fail to drain an in-flight reclaim_wq_cb(), allowing a late
proactive OOM after oomd_reactive is detached?

kworker                           CPU1
reclaim_wq_cb()
  if (current_gen() !=3D gen) (false)
                                  stop()
                                    active_gen =3D 0
                                    bpf_timer_cancel()
                                    return 0
                                  test_oomd_threshold__destroy()
                                  bpf_link__destroy(react_link)
  bpf_out_of_memory()  <-- falls through to select_bad_process()

bpf_timer_cancel() only synchronizes with timer_cb(), and destroying the
map runs bpf_async_process_op() -> cancel_work(), which does not wait for
an already-running work item.  If the caller immediately detaches the
bpf_oom_ops link (as ctx_cleanup() does in test_oomd_threshold.c), the
in-flight bpf_out_of_memory() falls through to select_bad_process() and
kills an arbitrary process without honoring user.oomd_omit,
user.oomd_avoid, or proactive_min_priority.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c=
 b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> new file mode 100644
> index 0000000000000..af88394cb0ad6
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> @@ -0,0 +1,642 @@

[ ... ]

> +	if (!ASSERT_OK(run_syscall_prog(ctx.react_skel->progs.start),
> +		       "resume_pgscan"))
> +		goto out;
> +	for (i =3D 0; i < 100 &&
> +	     __atomic_load_n(&ctx.react_skel->bss->pgscan_samples,
> +			     __ATOMIC_ACQUIRE) < 2; i++)
> +		usleep(20000);
> +	if (!ASSERT_GE(__atomic_load_n(&ctx.react_skel->bss->pgscan_samples,
> +				       __ATOMIC_ACQUIRE), 2,
> +		       "post_trigger_sample"))
> +		goto out;
> +	/* Freeze the recorded delta so a quiet next tick cannot clear it befor=
e the 1s poll. */
> +	if (!ASSERT_OK(run_syscall_prog(ctx.react_skel->progs.stop),
> +		       "stop_pgscan"))
> +		goto out;

[Severity: Low]
Can waiting for the hardcoded count 2 here make test_pgscan_delta_ranking()
flaky under load?

Because oomd_reactive's pgscan_wq_cb() rearms every 1 second until stop()
runs, pgscan_samples can already reach 2 before pause_pgscan cancels the
timer.  The loop after resume_pgscan then exits immediately and stop_pgscan
cancels the sampler before the post-trigger delta is recorded, causing
oomd_reactive to break ties by memory usage and kill idle_big instead of
thrash_small.  Capturing the sample count after pause_pgscan and waiting
for baseline + 1 avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D21

