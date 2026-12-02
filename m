Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFB9B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDvsIEyV
Received: by kanga.kvack.org (Postfix)
	id A03C16B05C3; Wed,  2 Dec 2026 16:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B4166B05C4; Wed,  2 Dec 2026 16:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A2C06B05C5; Wed,  2 Dec 2026 16:59:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5989B6B05C3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:59:14 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D33FA804D6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:59:13 +0000 (UTC)
X-FDA: 85500409386.18.E1DEC5E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4FD8D1C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:59:12 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gDvsIEyV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248752;
	b=uJ5r9CGUzYe8jdjVS3PWOsLdna3sENDjJMPHnpzrdGCHpiV/7TLjGxFi++7ZND439aXX6p
	rqJn+tOEgYMajh9QTOGlEc/ZKeJ5LqVlArH1o5vZjVEdn2UKul/G0uyDbwt5+c3aCkeOkd
	Q+VbYMkKZSNNGgjAvEJMQ+XI6uTi34U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aVgg9g9GTO+TWkUoW4p7mW1upvVutS+5Ykjwos2Vys0=;
	b=FZsd1msKmTN8TR5ZBti7IaCQydWf3RyUMVns8AHE+6yG+4DYiGEg1ql4SuZc/Dn7gnfkVt
	zqnJQOcnEPRWKkcif1Ehrdvg+qeQQA7tj7qCK5tnfk3GBepZ47XmqQIYdY4nC6+AzmaPiO
	0HWfN0N+FzL1KzqfM79Z+qioVzmAE9E=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gDvsIEyV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAEBA6012A;
	Wed,  2 Dec 2026 21:59:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7BE1F00893;
	Wed,  2 Dec 2026 21:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248751;
	bh=aVgg9g9GTO+TWkUoW4p7mW1upvVutS+5Ykjwos2Vys0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gDvsIEyVzIn3/WlE/7XCxHzI4tGTRyxRYqVYNOmW8Sh2uQP65OtWROde9v4uOPYhR
	 4n1vmCgWc09AOnbvt3G22lP7NnBiljko76u37kQ6fZtFpaW5GlsmoEwOg+DB4S4bT1
	 C34OvcEddxd89sm46tQN9YTW1yayDI8ZxHTCmAzqhekkk4j+/tmzyY+aHt8X8AKCKm
	 RWZHn7lYHY/LkWI6s5u2Lijuq4kD3U+sqhsIXRA2KHfsXwqOO9RTpsSdlblpFO8LpS
	 TFuUFNMydv0O53NXz0PN4TZypkjXMJI386vqf2tDAeyvIciRbLN6MAGiL8KNVVZ6DQ
	 I9zFh1gkDRPTQ==
Content-Type: multipart/mixed; boundary="===============6742239364527120735=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <eb3f5dd031c7dd7578071fb58d9384a1e9047ed555d8b4eeada77f7fd4188df3@mail.kernel.org>
In-Reply-To: <20261202210415.517651-5-bgardon@google.com>
References: <20261202210415.517651-5-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 04/17] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,mhocko@suse.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:59:07 +0000 (UTC)
X-Stat-Signature: fttfwixk8q3itqnp88gokrwp54rzcutm
X-Rspamd-Queue-Id: 4FD8D1C0008
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796248752-809489
X-HE-Meta: U2FsdGVkX1/qbjW5PqSZI1c7os6O+SsEuVH7CEWtHxR/CtzfyleHnTCDB/kUNJZ+/yU086jRCpgKf5FZlQCi0ZmwdomaCcZgDWHkChWVSgaBsOEXw57YMAF8WqUp5ol06/arQUgDYEu70OytEiHq41mp0xch0s/skAh7JgpWuN1isW0iDablt6MZnVhcs+Bf2hg/C1iJaFyLaiKDrnY0qTnxSM218xwlphYyEmGndI6IsLafNR9GaQQy2wZfYvgoDZztdNuKlv3hI1ZQLpO9NLWKSgGHU0bSBH+ufbFWf4B/iAn8PM7YcAXiJb/o8REwVqJbs5vZ4k5HJVDDjZTKfLdJ38YmkIyplvTiFubsBJRt+OYo+PUcKb2Lx6AxkEv307a5y+WJjPCt5JXq6mzUEHQDg6dO1eyEA8YJv3PrH0x4Bx07CjgEopMBmu+ttrM3A0nfhrQlLkni179lsdQdb075o4i48XHv2+EYk3n2wjsmOvWrHYwBTi0zxkoyC7FCPWJt0U8Vj4Xmzwn0geKTApfwDgg0Ghhq0HRTNmslT6U0557RxuL2n7vUXwFi2+kpvwtoF8/+3X+zNnOid3wHitcNqiK18nk0prnx23E3tdr0hskkR5joVhjLGGgf7YzPEmeIy2LptUi4pUfWgfcLFihWqpqbQCsdaAKFRf4sVhbkZXykZJXUCr+PC20JnJvvtBcPhnezZYJqLP/Q6IEMRoFp9q1uO4OKk/9csk0NIZ9hM12Eb5QrhUvAX+kCTW0K7BB4P2aHjZJpp7SmO3+njI/TTjEw3K+j0esI1h+qD4ssVaVKMoUneAUJo0gcrxSVtzITnHsu/wNaxwc9WvbmzEBvfMJwzcYoqM33PUQfjfG0N8zouCl1yBchGz/5LYu6rsFbb4yYVBHJKNDe/XMF2QYbPrAx5I0No1ICAP2+brD2m3k7CdNYvVacrGDpzXzy0K0a9F8VL3peuXZEnY/
 ulN9fjm3
 vwEsFhI7ijoI9Q+Lj4tnLi+/e+sECdQzJL1M6ZKNI1X6hrw/92YzFyO0XCyqUkGatTkZVXZFRKh07HjCt6XaqffkW2Xzy+gj5udTVgoMXbAMEhRVDRl7ikk9q+jwBZAnq4EjSIh4y4Ebi9tqAb4Eb89TLpxpNiZSiXwXBPBzntamHUI7pNvtnQZ8bYGwzS9m0btOA6ssJr+UZhrE0FmrrNA7E5F1vrqLqGUszI9xL57X+pfciRPIZpUFVvmYxYctVz9RQJ0NxZVAzVs79NntTd3VsMB8ZMK2q615F4MP0FJ5YIQ0cQ+0+pcB6gtZOs7RcSK4pq9xkLvMNTDj8Mckc6kgW8tLhEzXSZ2x/a0KNfA9yT/ZfLEBJCeD7ZkJk3oxDhvDrZh2XhJvCmxOCxXYZORedOP14lKgw8JVthSGt7Y0qyzxg+AhoZOIItbOdSzdOAEVXmoQ2iYNMwy16qvQfEQAmVCYu9LUUMWuB8LTR/9ipfi+VTBLF6ZoVi5ByQlRWF9NB2kYn1ap20N0aV66RaQnpuNYUoBjXR+sL9aOfJMOF85g8zP+Hwh56hPHmXxZv+wRAQR8AOUBNn9jkQa0achDyVNBdxmuk51hdaj0upcHohLZ0wzrJKL8bua7gvliiVpTLGa7Lq+D0rjDB9KS+1pgaM5yTgUL5zmpLzxSjJK5tJfN06CWnIhqcrXXXr/Q4tD6qncz1554/BZX0oQ4EXDkYoD2y53n7zk65qaeB6G7i2aPGr4vVgHS18nlpjiV/UbN2w91JdjhgQ8U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6742239364527120735==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_out_of_memory() BPF kfunc

TL;DR:
- bpf_out_of_memory() needs only CAP_BPF, so a SYSCALL program may SIGKILL the
  largest host process; KF_PERFMON gate?
- May ignore cgroup v1 oom_kill_disable
- Questions about the retained WAIT_ON_OOM_LOCK flag

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c

[ ... ]

> +__bpf_kfunc int bpf_out_of_memory(struct mem_cgroup *memcg__nullable,
> +				  int order, u64 flags)
> +{

[ ... ]

> +	oc.memcg = memcg__nullable;
> +
> +	if (flags & BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK) {
> +		ret = mutex_lock_killable(&oom_lock);
> +		if (ret)
> +			return ret;
> +	} else if (!mutex_trylock(&oom_lock)) {
> +		return -EBUSY;
> +	}

Michal Hocko suggested in an earlier version that oom_lock be taken based
on oc->memcg, so the behavior is transparent to BPF handlers, instead of
adding the BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK flag:

  "this OOM invocation is no different from the global one from the
  locking perspective. Adding an external flag to control the behavior
  might be slightly more flexible but it adds a new element. Unless there
  is a very strong reason for that I would go with the existing locking
  model."

The flag is still present here.  Is there a reason to keep it rather than
using the existing locking model?

Matt Bobrowski also commented on this path:

  "If contended and we end up waiting here, some forward progress could
  have been made in the interim. Enough such that this pending OOM event
  initiated by the call into bpf_out_of_memory() may no longer even be
  warranted. What do you think about adding an escape hatch here, which
  could simply be in the form of a user-defined function callback?"

After mutex_lock_killable() returns, out_of_memory() is invoked
unconditionally.  Was this suggestion considered?

> +
> +	if (oc.memcg)
> +		memcg_memory_event(oc.memcg, MEMCG_OOM);
> +
> +	ret = out_of_memory(&oc);

For a memcg-scoped declaration this calls out_of_memory() directly and
skips memcg1_oom_prepare().  The in-kernel memcg OOM path goes through
mem_cgroup_oom() -> memcg1_oom_prepare() -> mem_cgroup_out_of_memory(), and
that is where cgroup v1 handles memory.oom_control:

    if (READ_ONCE(memcg->oom_kill_disable)) {
        ...
        return false;   /* no in-kernel OOM kill */
    }
    mem_cgroup_mark_under_oom(memcg);
    *locked = mem_cgroup_oom_trylock(memcg);
    if (*locked)
        mem_cgroup_oom_notify(memcg);

Consider a v1 memcg with 1 written to memory.oom_control, with OOM handling
left to userspace via the eventfd notification.  A SYSCALL program can get
that memcg with bpf_task_get_cgroup1() and bpf_get_mem_cgroup(&cgrp->self)
and call bpf_out_of_memory(memcg, 0, 0).  Would select_bad_process() ->
mem_cgroup_scan_tasks() -> oom_kill_process() then SIGKILL a task in that
memcg despite oom_kill_disable, without setting under_oom or calling
mem_cgroup_oom_notify()?

The only other caller that skips memcg1_oom_prepare() is memory_max_write(),
which exists only on cgroup v2, and the series handles v1 elsewhere
(bpf_oom_cgroup() has a v1 fallback, bpf_mem_cgroup_raise_max() handles v1).
Should bpf_out_of_memory() honor oom_kill_disable, or reject v1 memcgs?  No
later commit in the series appears to address this.

[ ... ]

> +BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
> +BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
> +BTF_KFUNCS_END(bpf_declare_oom_kfuncs)

Should bpf_out_of_memory() carry KF_PERFMON or a stronger gate?

It is registered for BPF_PROG_TYPE_SYSCALL with only KF_SLEEPABLE and its
body has no capability check.  Loading a SYSCALL program needs only CAP_BPF
(or a BPF token delegating the type).  In bpf_prog_load(),
BPF_PROG_TYPE_SYSCALL is in neither is_perfmon_prog_type() nor
is_net_admin_prog_type(), and bpf_prog_test_run() adds no further check.
With that alone a task can call bpf_out_of_memory(NULL, 0, 0):

    bpf_prog_test_run_syscall() -> bpf_out_of_memory()
      -> mutex_trylock(&oom_lock) -> out_of_memory(&oc)
      -> select_bad_process()  /* for_each_process, highest badness */
      -> oom_kill_process() -> __oom_kill_process()
      -> do_send_sig_info(SIGKILL, SEND_SIG_PRIV, victim, PIDTYPE_TGID)

That sends SIGKILL to the largest killable process on the host regardless
of owner.  Repeated calls kill one process after another, the kill path
ignores panic_on_oom, and no real memory pressure is needed.

Commit 3e03955a6518 ("bpf: Require CAP_PERFMON for kfuncs that leak
pointers or touch tasks") says that "Syscall, tc, XDP and cgroup programs
load without CAP_PERFMON and can call kfuncs that give more than CAP_BPF
stands for: ... bpf_send_signal_task() and the kfuncs of task work act on
any task", and marked bpf_send_signal_task() with KF_PERFMON.
bpf_out_of_memory() acts on arbitrary tasks in the same way.  The
struct_ops path that kills through bpf_oom_kill_process() is stricter,
since BPF_PROG_TYPE_STRUCT_OPS is a perfmon program type.  The commit
message explains the SYSCALL-only registration as deadlock avoidance and
says nothing about privilege.

No later commit in the series adds a gate.  bpf_oom_proactive_kill(), added
in 3beb2d6e2e66 in the same set, has the same exposure.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============6742239364527120735==--

