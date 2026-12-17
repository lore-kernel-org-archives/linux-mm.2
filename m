Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3DF7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFEplcV+
Received: by kanga.kvack.org (Postfix)
	id EA32D6B05CA; Thu, 17 Dec 2026 02:13:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2CE26B05CB; Thu, 17 Dec 2026 02:13:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF4856B05CC; Thu, 17 Dec 2026 02:13:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A72E26B05CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:13:49 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 15994A0214
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:13:49 +0000 (UTC)
X-FDA: 85552610178.19.3A743DC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 707A640011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:13:47 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NFEplcV+;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491627;
	b=BB3gHCNqcygi2IeYTOt8DCWR8h4cnqrGrFKlUi67eECoWj8lSo9Db+bal7lm+FJ6OVISWS
	sACj9rSNW2jOBvr1aao90BlYtyub9Xy2C4TKrDqwFzREYSUQhFEWvVUPyEHEp46Mrac+GJ
	17VRChkH2RLwIAqk/MdknJ2zA27JlmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491627;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SqZOY3iH2y19/R3DRG8LWMm32DNohsn9JztCyGiroqE=;
	b=tT4zqSmRvkafHrExnOkucEYzCj730BgMjQzc12tGnYnlqZBz2wakdKvZzN08T2bJgdKIav
	azqygpINr1Xs4U3bQkfDMZnsVpFqSc9dZOVpMf3jLMPtrAhSyVpDJutRj+7zULgk0zJ7zz
	f7/pRFOiQV2CGLzXQZJisSlzegeX0jE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NFEplcV+;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D500860DD6;
	Thu, 17 Dec 2026 07:13:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F368C1F01564;
	Thu, 17 Dec 2026 07:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491626;
	bh=SqZOY3iH2y19/R3DRG8LWMm32DNohsn9JztCyGiroqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFEplcV+AnmrZNRaHy6/fPjiszrVJ787t4YbXY5CU06zomD79dr25JTEF8xuwE0Bl
	 EC2QA0PJdO9SORilwN+sfpRPxEpJRsiDsSH3BFVUAjBOmjJ83bJPqUHMaQP++NvZwW
	 yEmegoSvBkBQySqPeeLriowfKvbtIrIsDcWIi+XfLolylukZ6/rk59jM92lIHp1Cq3
	 8/kBE2IkxNKqGN1wWg0WvbSwZoSlgucOHNCiEo4l1F6HtnB4GL/vJG3KBEqwLnN7w5
	 pg9OWnf3MWVoh+6yaQ4zAMXTaMyY3IRlzuBkVCkxZXdqiKxXttXsAkWSXKTFn3jK4l
	 l86+4OVczvKBQ==
Message-ID: <sashiko-outbox-274666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 3/6] selftests/bpf: add a cgroupfs
 lock-holder bpf_memcg_ops sample
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, davem@davemloft.net, "Jakub Kicinski" <kuba@kernel.org>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "KP
 Singh" <kpsingh@kernel.org>, "Tao Chen" <chen.dylane@linux.dev>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Leon Hwang" <leon.hwang@linux.dev>, "Anton
 Protopopov" <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>, "Rong
 Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Nathan Chancellor" <nathan@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>, mkoutny@suse.com, "Jan
 Hendrik Farr" <kernel@jfarr.cc>, "Christian Brauner" <brauner@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Brian Gerst" <brgerst@gmail.com>, "Masahiro
 Yamada" <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon" <paul.chaignon@gmail.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>, bpf@vger.kernel.org, linux-mm@kvack.org
Cc: "Yafang Shao" <laoar.shao@gmail.com>
In-Reply-To: <4626fef9b72eba78bccd8bcf091483a4cf3da16e.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <4626fef9b72eba78bccd8bcf091483a4cf3da16e.1797488932.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:13:43 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 707A640011
X-Stat-Signature: x9qnjhb6ec5qsnqrxnjifwzwnfpbap7p
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797491627-800205
X-HE-Meta: U2FsdGVkX19OGriFFpUfJ31zqRI34aKFufmD0hwcz14QxkgK7+QKGwC9C+ymFPXvAXfc/om5trCwdBQZusMVT4nMRG0VH+lPc4WxlX09itNIvjkGYSzqPUmEg65RXuL008SxBm29Jl3XbYudyUyB7xnvuA6lCrdS2gmXC6p7DovkqDyKmXrj6b4AX5S70gkXC2MBguFGlho7ksM0alLfjiRnt/ReWeNOA8GuUVk3ZI+geCaVzXS5ZEVHxI+94bL1vnUNMAnl2kKMxSfVYmm/mnxrlmzInH7Zrw7v71hdj+CHGN6uBkN3X3dI3RgIEoPnVGvem9GXtIaBigOLxLSPDz8yXMjSJb/DidxT3gppULcRLkUsGBIrup5qnN4LB/h9j45zSBHQJssVkoiSPA8oupZxggfRg11ACcNkB5Lav3PgbYWqaZ0bAobM75ipg/cbae9Iiua+DjoeTrHWSgRStfdTgoOQ2TJ/sdKVHsjsLjoSWnh4OFBVMLCQtuhqeKN4obwnsue4QB2PtlRmtp0z4ppnIxJb5rvZClQtjRZAvgkLnFB8OnQE/WZOFXMJCWJMm0enOYL+qy5+K3agaaoAV1FlNd9LLJMxLp4thb0N7B6nsvFh8Z8kdAGCkHRVUsSRs8ppFHnkFRPLNxtnLDR2KmxGOgoYbAKaoWPmO8WXqWj9zODaV/vFreV4EFcMSJ26bH/J+vv4my80n9acVdWC/RgBFKk8YoMIYQQkrEYq7JyKkJfYFxBE6mUDhX6lb9ErQgziv6yPybiM6+JjFoZVeg11QdxWQDH0uaQJ3rACtPMwZPrdNQr+dqxSNl3LD2MXuxHskjSL09glHqCDvLolwe2YTUeV4TM32zq0WWhIFk8BLFbxhUV+c8zbsNcYQd+BKHIHLX8IwKhwyaDL0mjOO4JH59l8GmZ+WJkEp2TvnJAutfpjoLxe1XPzuS0OjELrQWvbUz7YmgGsfwyeLFc
 /sCT5fJe
 kr2udny/8pOVfrf4DC2PrmfgfwnsRTxFOGTicOW+c4u4SDHq4SNG6NQ9PxFUXjrQf7gxJsZwYBm66qXRROwmxnRFt37w7IVt1veQ071jdjCcl4dQAOF8J3KZW+dBxjFBXkaHvQ5xF1IDztkH3/Ddts3zxX87BeOkBLwUpdnem9/Bnx/yXieyqVLfNONWc0SmETipWBqrJaAcg3oqjrCh7jtSrSErSbfSRdIErQknHgbZxi9pUnEmhT+I7ZjcgwcHovODzSF0TtWke8qoQ9WGcXAH5Z5SRtgDt8ptoxX5314k2WtSScO/AVR/7cTg1OVm6Z5PDqqhgVyXIArtFsgwc14NO6UYVfteGKv4NpNozWunWSHGauF+HdYq8Uo6A6ZQsm6TBNTI6lUqtVNEsjEk5FUmjy3xWmoMwxbK123Ezs+8eu5KtNzaP1Zv9NUjS2aWz2+n/t5+2v5wmbmSsjjCD1seoDAPm5Bcn2sMTaOWdQGrtPfPFx9O4WhBr0K3r8MCLkLF74884jRBLOA89fLfWyCvZcVe/AP8/qwlB3wKKze28d9rTI0j3483y41EsFPnNpJqUWUfmP48CpjEalvx6x+hGHH8KHHehhkP+774EMNiIBTkFh1eiBijWGw5Z0r6APj0RKQmeMP6UTEVP1/xjzshFuVL8+fux7Cuih5SIR6ZbCpQOX01vOu3Gukz6zSE+rvztEBh+dtviPDNuJw45ualWpMCFmkdJB33y7WjsJY29cfcMR85nw1ypUdjMNxzBI0+BJoAlSSeIU/euIMxZEwCgU03aSWI6jLg5SA7XqMmMj1h4u8jBMa14eC/QufFs7snqd+ZPARRKiwSLNOBK4z7KVrIffWmK5/S9/xlCzs0pK4w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/bpf: kthread deferral leaks
  memcg_nr_pages_over_high debt
- [Medium] mm: bpf_memcg_high_policy() bypasses policy on dying cgroups
  and subtrees
- [Medium] selftests/bpf: attach-order race in memcg_ops_lockholder
  leaks st->depth
- [Low] selftests/bpf: .bss false sharing between rwsem addresses and
  policy counters
--

commit 328ef3a790f7c57dc7440272f9a0d20068b5c9ab
Author: Shakeel Butt <shakeel.butt@linux.dev>

selftests/bpf: add a cgroupfs lock-holder bpf_memcg_ops sample

This commit adds a sample bpf_memcg_ops program that tracks per-task
holds on cgroupfs kernfs_rwsem and kernfs_supers_rwsem and defers inline
memory.high enforcement while either lock is held.

> diff --git a/tools/testing/selftests/bpf/progs/memcg_ops_lockholder.c b/t=
ools/testing/selftests/bpf/progs/memcg_ops_lockholder.c
> new file mode 100644
> index 0000000000000..09a74f21f3da0
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/memcg_ops_lockholder.c
> @@ -0,0 +1,222 @@

[ ... ]

> +/* Set by resolve_locks() below, before any of the hooks are attached. */
> +__u64 kernfs_rwsem_addr;
> +__u64 kernfs_supers_rwsem_addr;
> +
> +struct lock_state {
> +	__s32 depth;
> +};
> +
> +struct {
> +	__uint(type, BPF_MAP_TYPE_TASK_STORAGE);
> +	__uint(map_flags, BPF_F_NO_PREALLOC);
> +	__type(key, int);
> +	__type(value, struct lock_state);
> +} lock_state SEC(".maps");
> +
> +/* Charges from a task holding one of the locks: each is a stall avoided=
. */
> +__u64 deferrals;
> +/* Charges from everyone else, where we said nothing. */
> +__u64 passthroughs;

[Severity: Low]
Will kernfs_rwsem_addr and kernfs_supers_rwsem_addr share a cacheline
with deferrals and passthroughs in .bss?

All six global __u64 variables total 48 bytes in the same .bss array
map.  Every system-wide rw_semaphore down_*() and up_*() call reads
kernfs_rwsem_addr and kernfs_supers_rwsem_addr, while every
kernfs_high_policy() call dirties that same cacheline with
__sync_fetch_and_add() on passthroughs or deferrals.  Putting the
counters in per-CPU storage (or separating the read-mostly lock
addresses onto their own cacheline) would avoid cross-CPU cacheline
bouncing on rw_semaphore fast paths.

[ ... ]

> +SEC("fexit/down_read")
> +int BPF_PROG(down_read_exit, struct rw_semaphore *sem)
> +{
> +	note_acquire(sem);
> +	return 0;
> +}

[ ... ]

> +SEC("fentry/up_read")
> +int BPF_PROG(up_read_enter, struct rw_semaphore *sem)
> +{
> +	note_release(sem);
> +	return 0;
> +}
> +
> +SEC("fentry/up_write")
> +int BPF_PROG(up_write_enter, struct rw_semaphore *sem)
> +{
> +	note_release(sem);
> +	return 0;
> +}

[Severity: Medium]
Can attaching the acquire hooks before the release hooks permanently
leak st->depth for tasks that acquire and release a kernfs lock during
attachment?

libbpf attaches skeleton programs sequentially in ELF order (and before
struct_ops maps), so several BPF_LINK_CREATE syscalls run between
attaching down_read_exit() and up_read_enter():

CPU0 (loader)                     CPU1 (task)
attach fexit/down_read
                                  down_read(&kernfs_rwsem)
                                    note_acquire() -> st->depth =3D 1
                                  up_read(&kernfs_rwsem)
                                    (not attached yet)  <-- depth leaked
attach fentry/up_read

Unlike an unpaired release (which clamps to 0), an unpaired acquire
leaves st->depth >=3D 1 for the rest of the task's lifetime.
kernfs_high_policy() then permanently defers inline enforcement for that
task, and when the task later returns to userspace via
resume_user_mode_work() -> __mem_cgroup_handle_over_high(),
over_high_enter() sees st->depth > 0 and increments violations.

Similarly, because over_high_enter() is attached before
kernfs_lockholder is active, any lock holder hitting inline enforcement
during that attach window also increments violations.  Attaching
fentry/up_* before fexit/down_* and attaching kernfs_lockholder before
over_high_enter() (detaching in reverse order) would close both windows.

> +/* If a holder gets here, the policy did not work. */
> +SEC("fentry/__mem_cgroup_handle_over_high")
> +int BPF_PROG(over_high_enter)
> +{
> +	struct lock_state *st;
> +
> +	st =3D bpf_task_storage_get(&lock_state, bpf_get_current_task_btf(), NU=
LL, 0);
> +	if (st && st->depth > 0)
> +		__sync_fetch_and_add(&violations, 1);
> +	return 0;
> +}

[Severity: Medium]
Can over_high_enter() record violations when a lock holder charges a
dying cgroup or a cgroup outside the attached subtree?

During cgroup_rmdir() -> cgroup_destroy_locked(), CGROUP_LIFETIME_OFFLINE
kills cgrp->bpf.refcnt synchronously before mem_cgroup_css_offline()
reparents pending charges.  In mm/bpf_memcontrol.c,
bpf_memcg_high_policy() checks the leaf cgroup and bails out without
walking to a live ancestor:

mm/bpf_memcontrol.c:bpf_memcg_high_policy() {
	...
	if (!cgroup_bpf_tryget_live(cgrp))
		goto out;
	...
}

Charges targeting that offlining memcg (for instance from
inotify_handle_inode_event() under kernfs_supers_rwsem during
mkdir+rmdir churn) skip even a root-attached policy, fall through to
inline __mem_cgroup_handle_over_high() in try_charge_memcg(), stall the
lock holder, and increment violations.

Separately, if kernfs_lockholder is attached to a non-root cgroup, the
global down_*/up_* and over_high_enter() hooks still track tasks outside
that subtree, which bypass kernfs_high_policy() and increment
violations.

> +/* BPF_PROG() uses "ctx" for the raw argument array, hence "mctx" here. =
*/
> +SEC("struct_ops")
> +__u32 BPF_PROG(kernfs_high_policy, const struct bpf_memcg_ctx *mctx)
> +{
> +	struct lock_state *st;
> +
> +	/*
> +	 * mctx->task is the charging task.  No F_CREATE, so this is just an
> +	 * RCU read, and the counters are atomics on .bss.  Both are fine here.
> +	 */
> +	st =3D bpf_task_storage_get(&lock_state, mctx->task, NULL, 0);
> +	if (!st || st->depth <=3D 0) {
> +		__sync_fetch_and_add(&passthroughs, 1);
> +		return BPF_MEMCG_HIGH_NO_OPINION;
> +	}
> +
> +	__sync_fetch_and_add(&deferrals, 1);
> +
> +	/* The kernel ORs this with what the other policies return. */
> +	return BPF_MEMCG_HIGH_DEFER_INLINE;
> +}

[Severity: Medium]
Does returning BPF_MEMCG_HIGH_DEFER_INLINE for a kernel thread leak
current->memcg_nr_pages_over_high debt and misattribute it to later work
items?

kernfs_notify_workfn() runs on a system_wq kworker while holding
kernfs_supers_rwsem, and inotify_handle_inode_event() charges
GFP_KERNEL_ACCOUNT allocations to group->memcg via set_active_memcg().
When try_charge_memcg() defers inline enforcement, it leaves the debt in
current->memcg_nr_pages_over_high and sets TIF_NOTIFY_RESUME.

The only non-inline drain is resume_user_mode_work() ->
mem_cgroup_handle_over_high(GFP_KERNEL), which never runs for kernel
threads, and the workqueue core does not clear memcg_nr_pages_over_high
between work items.  When that kworker later runs an unrelated work item
that calls set_active_memcg(other_memcg) without holding a kernfs lock,
__mem_cgroup_handle_over_high() resolves NULL current->mm to
active_memcg() and bills the accumulated reclaim and throttling penalty
to other_memcg; otherwise the debt is never paid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D3

