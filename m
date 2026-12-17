Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E174C606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzq3/tln
Received: by kanga.kvack.org (Postfix)
	id 044CB6B05CC; Thu, 17 Dec 2026 02:45:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F37836B05CD; Thu, 17 Dec 2026 02:44:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD89D6B05CE; Thu, 17 Dec 2026 02:44:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B19656B05CC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:44:59 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 39008140223
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:59 +0000 (UTC)
X-FDA: 85552688718.22.4E1331E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9FDFC4000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:44:57 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="Wzq3/tln";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493497;
	b=LHkgMJUpZf266jSJSnB5n2WZjFuJ66XVy574tnXqo1KnlcFj726D1Vvas3ij75S0nroIxY
	sRmkk6l5wxERaQyx8EKgXF0xLqYKudnCIortGi8eEsKfongNFAVGOySCWTf5KNyxB4uuPe
	5UQex44bENFNIWZTIT8IqHcXVXNo0x4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aY/KT+YkMOazR6PiI36Lfe4loGLS+nqW6td+p3Kw9Ms=;
	b=wwSOAVlPeZ+jA6xfapJAQZim77oNdFlMbLdUV7UdfUlP7aSV2dmMlK0PRqV9QTxiGjQ5sz
	tbPhDpTCZ7kHLJiknOGHMP9OuDt8k02yTCKOl9Zf/48PIG+7vR850A3oR1o/n6fpt42eCW
	yciPGkvz9St0bOGdZnwoR5Vj6MKp9wo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b="Wzq3/tln";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3CD416156C;
	Thu, 17 Dec 2026 07:44:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705E01F01564;
	Thu, 17 Dec 2026 07:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493496;
	bh=aY/KT+YkMOazR6PiI36Lfe4loGLS+nqW6td+p3Kw9Ms=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Wzq3/tlnp2ghzLv2jujZKX8kbEeYDOl1mgopZl8oo0c4y8XGKC9AEKAcR2uPTHNMT
	 ON8P3Nv2PzN1VtxmvArBwcZs1IR4trc2kDjJC4zsyDUPetaowcZ40qUGY3FEBrqno1
	 2B0aLsQu1s/+rc4Tg5BWb9FrQHG9L667UniblNFR0Crksb94zMLwVpwEUYFxx0Z4Ia
	 fgEyPYggJzpcQEqy/p5QCW2IadMB/Xf5O58Uy91QfFQEKv+8wehiS70FzKC1P702tK
	 SFMrEhPJSx4nGi48YkG/Epy5H7ZQ2qmCK4ibSnUGxU9N671lvJm95BSeuWrFE43CCE
	 cXnNagrcM+46Q==
Content-Type: multipart/mixed; boundary="===============4821158179947297034=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <79ab171ee7085c0883d6b59d1fd6dca3a37fa82d042f996aca6e09e1d76c268a@mail.kernel.org>
In-Reply-To: <5ad999babc97492ddb2cf461f569af93ed138e7f.1797488932.git.zhuhui@kylinos.cn>
References: <5ad999babc97492ddb2cf461f569af93ed138e7f.1797488932.git.zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 2/6] memcg_ext: allow BPF to defer memory.high enforcement
From: bot+bpf-ci@kernel.org
To: hui.zhu@linux.dev, ast@kernel.org, daniel@iogearbox.net,
	john.fastabend@gmail.com, andrii@kernel.org, martin.lau@linux.dev,
	eddyz87@gmail.com, memxor@gmail.com, song@kernel.org,
	yonghong.song@linux.dev, jolsa@kernel.org, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
	muchun.song@linux.dev, jp.kobryn@linux.dev,
	akpm@linux-foundation.org, shuah@kernel.org, davem@davemloft.net,
	kuba@kernel.org, hawk@kernel.org, sdf@fomichev.me,
	kpsingh@kernel.org, chen.dylane@linux.dev, yatsenko@meta.com,
	leon.hwang@linux.dev, a.s.protopopov@gmail.com, ameryhung@gmail.com,
	tklauser@distanz.ch, eyal.birger@gmail.com, rongtao@cestc.cn,
	haoluo@google.com, peterz@infradead.org, ojeda@kernel.org,
	nathan@kernel.org, kees@kernel.org, tj@kernel.org,
	jeffxu@chromium.org, mkoutny@suse.com, kernel@jfarr.cc,
	brauner@kernel.org, rdunlap@infradead.org, brgerst@gmail.com,
	masahiroy@kernel.org, willemb@google.com, kerneljasonxing@gmail.com,
	paul.chaignon@gmail.com, lance.yang@linux.dev,
	jiayuan.chen@linux.dev, emil@etsalap.kvack.org, atis.com@kvack.org,
	ihor.solodrai@linux.dev, baohua@kernel.org, geliang@kernel.org,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	cgroups@vger.kernel.org, linux-mm@kvack.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: laoar.shao@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 07:44:50 +0000 (UTC)
X-Rspamd-Queue-Id: 9FDFC4000E
X-Stat-Signature: o39yn5bjee3786euwp1fziki5zit8dnj
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797493497-338899
X-HE-Meta: U2FsdGVkX18583nsWxXT7CtH7S9Avs1UWZ302i0vdoUhwkum4zzCbzaVKGsDNfTUw80oBWGWhQUsNyaIAFPDqa+NHz2FXmpPndY4fZ6b28Hn4rooaszo/FLIseE4TK009WkL9VVC6p1Pd6ijYstwOusa92hKQkNYhYIglqSqxqXOtg28cz/EugmUtLx3cZlukPOJJxoN9zCdFUpstGfj94zdGaEnCf6OanK+z0eqIHvxLg22PfJ/L2CWOZYxVRk6/sURAk+utFVJ3OF1bQtAXksnTiHYfd3OTFA/tOFFcnStVBwkXAPjEE2ftqDLecpFpVIFgmLbDzL6BZcW8GXFmy8YbL+1lt7k145xL1zUJr9prwQnelZoBy/9y2160C34u0FF6frJtQPFrDLFwIfPsQ/DuJMevd3tf7MX/TFdfha8wpdOFw2QqwvjFuXWqR6ao9hufPMvgsflHrVjDyhiUeNdg5KdrwMT0IXbkKhIOTjZaL+j4ip+9EpJRMBIoGnEI7Difjaqrs6QcV41+d3/w2N+ADfbUodvZ16d/kzY5k1OJIOSrEw/DIwC8T/4di/mgosIQIr5CTvPAbXUaXpsnMFE6j5GkJHU7J8jfU5a0brbEF0W9IsPcn7afEBakz8VBG7MvC/LNTWifKO6OE6hJ0UFFdp6HUVBfZqhE78O0pnS5v9gsENhugM3eXrYuV++O5ZiX0m+gd/ZCP4TpU/k3ZI9D3BzPMHvMwyV0xBsGBhavjAE28O0z0FHG8OnpzIUPzOPImstHUbUFFfQ8VGCQny3SjjHnlPE4MXdnUfpdFm4Eb3+IQJ9yjCgEGyOf9tmT+hD67PLdr8KrW3hdzcyzlROs1FIKq6V64kpIr/MbvcZCqxyDN+AZ1e4LtElmZT83Bkov8UAJ9M94vcZCm8z8bx5l3qRJIigubla3YLP6S8m5T1Y5RW76ZqlQwNXrMalYdrPOPbvHJKlgBbEDDp
 5G9Tm/Uv
 d+TjJb0ioC7nBvTt02FxCEZCpjGDbI9T9H/PzRPzUGfmECsbUjYkSkjA38BnJU3+xW0feNtoaF8hE8nTZPvms+9z83jJPyRsY4aRsYMIhpti0xCeEFWwoXVHWawvODPmZUOaNWDFb4Ua4JX2/xce49iY3HrMbxJW8PqEqLPX0IjsmhdxPUulWkBAlIuEcUzTlkyaxmBad0weBjbLgXtp0ltyZ98RcBwxzWNGdDX3ZuZRXiDFuvvkIWfr8/exNTXCUDl1mbxk568qHmQZ2QJha0zepUEVj4exuSGjxutrerxMeJ74NBpj5YKEaaCaQIpxbetEhEMZCkI7faQEiheoXZfAfE2lDRJt5RQiGrfo65B6fysPX6pezVhY91Xko+JViwdvOthCryaTROVbuzBWXuKEY05+mc4B6ecQlIWa5qg1OX9HLSf+0D3R3EtRqoGJt2JALtu70M3H1bw+ZQSqcQRF0nmOGZ8Kw62zeYY+h/i8ikIOsxibYoEpD5pnKL+QSZ1t9Rv1FhGac2Z1fAcfsMu/GIxAQ+wXvpbkeYv+KLKw0XCsj+t9YRijX3IpHtLs7ApnRh2P7OpTNGOdSIZVj2KgckfgYJxkmgjgSiZPNWpW48tvRXh0yXR7klJX/b3aULqr43jpLQhfT9nAr4BKl4f6jXQEUSqOsAtBkO+5GRNRK+AhtyZlmj2aIGGotpLxtwdzTgXKGN5AM7YV7GkZhG+dNrXO47iIJqfpbMYMYRqx0bTc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4821158179947297034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> memcg_ext: allow BPF to defer memory.high enforcement

TL;DR:
- DEFER_INLINE on kthreads (e.g. loop) may disable memory.high enforcement and
  let debt grow
- Link failure with CONFIG_MEMCG=y, BPF_SYSCALL=n: missing stub
- Possible NULL deref on v1 memcg after controller rebind

> diff --git a/include/linux/bpf_memcontrol.h b/include/linux/bpf_memcontrol.h
> --- a/include/linux/bpf_memcontrol.h
> +++ b/include/linux/bpf_memcontrol.h

[ ... ]

> +enum bpf_memcg_high_request {
> +	BPF_MEMCG_HIGH_NO_OPINION	= 0,
> +	/*
> +	 * Skip the inline reclaim and throttle.  The debt is kept and paid on
> +	 * the way back to userspace, where no kernel locks are held.
> +	 */
> +	BPF_MEMCG_HIGH_DEFER_INLINE	= 1U << 0,
> +};

Is it true that the debt is always paid on the way back to userspace?

The debt in current->memcg_nr_pages_over_high is consumed in only two
places: the inline __mem_cgroup_handle_over_high() call in
try_charge_memcg(), which this request suppresses, and
mem_cgroup_handle_over_high() from resume_user_mode_work().

Kernel threads and PF_USER_WORKER tasks never reach
resume_user_mode_work(), so set_notify_resume(current) does nothing for
them.  The loop driver is one example:

loop_process_work()
  loop_handle_cmd()   /* set_active_memcg(mem_cgroup_from_css(cmd_memcg_css)) */
    do_req_filebacked() -> ... filemap_add_folio()
      __mem_cgroup_charge()
        charge_memcg() -> try_charge_memcg()

If a policy returns BPF_MEMCG_HIGH_DEFER_INLINE for such a task, memory.high
stops being enforced for it: no reclaim and no throttle.  Before this commit
a blocking charge handled the debt once it passed MEMCG_CHARGE_BATCH.

Each later over-high charge also adds batch to the unbounded unsigned int
current->memcg_nr_pages_over_high.  When a later charge is not deferred,
__mem_cgroup_handle_over_high() passes the whole accumulated amount to
reclaim_high() as the reclaim target, and calculate_high_delay() scales the
throttle by the same value, possibly against an unrelated cgroup.

Should DEFER_INLINE be ignored for tasks that cannot reach
resume_user_mode_work(), for example (current->flags & (PF_KTHREAD |
PF_USER_WORKER))?  Alternatively, should this comment and the ctx
documentation say that deferring for such tasks disables enforcement?

[ ... ]

> +u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +			  struct mem_cgroup *over_limit, gfp_t gfp_mask);
> +
>  #endif /* _LINUX_BPF_MEMCONTROL_H */

Does this link when CONFIG_MEMCG=y and CONFIG_BPF_SYSCALL=n?

bpf_memcg_high_policy() is declared here with no #if and no static inline
stub, but mm/Makefile only builds its definition under CONFIG_BPF_SYSCALL:

    ifdef CONFIG_BPF_SYSCALL
    obj-$(CONFIG_MEMCG) += bpf_memcontrol.o
    endif

mm/memcontrol.c is built for every CONFIG_MEMCG kernel and calls it
unconditionally:

try_charge_memcg()
  bpf_memcg_high_defer()
    bpf_memcg_high_policy()

CONFIG_MEMCG does not depend on or select BPF_SYSCALL, so vmlinux fails to
link with an undefined reference to bpf_memcg_high_policy in that
configuration, which breaks bisection.

Later in the series, commit 8213e58c0bc9 ("memcg_ext: arbitrate low
protection requests like memory.low") wraps the declarations in
#if IS_ENABLED(CONFIG_BPF_SYSCALL) and adds a stub returning
BPF_MEMCG_HIGH_NO_OPINION.  Should that stub be added in this patch, since
this is where the call from mm/memcontrol.c is introduced?

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +u32 bpf_memcg_high_policy(struct mem_cgroup *memcg,
> +			  struct mem_cgroup *over_limit, gfp_t gfp_mask)
> +{

[ ... ]

> +	/*
> +	 * Only the default hierarchy has a cgroup_bpf, and the static key is
> +	 * global, so one policy anywhere turns this on for v1 memcgs too.  A
> +	 * v1 memcg still cannot get here, because memory.high and swap.high
> +	 * are both v2-only and so it never builds the debt that leads to this
> +	 * call.  A hook on a path v1 can reach needs its own cgroup_on_dfl()
> +	 * test: a v1 cgroup has no effective array and an uninitialised
> +	 * cgrp->bpf.refcnt.
> +	 */
> +	cgrp = memcg->css.cgroup;

[ ... ]

> +	if (!cgroup_bpf_tryget_live(cgrp))
> +		goto out;

Can a v1 memcg really not get here?

The memory.high debt belongs to the task, in
current->memcg_nr_pages_over_high, not to a memcg.  The comment in
try_charge_memcg() says as much: "the debt can be left over from an earlier
charge".  A kernel thread, or a task that stays in the kernel, can keep debt
built by GFP_NOWAIT or PF_MEMALLOC charges against a v2 memcg, and
copy_process() does not clear it.

If the memory controller is then rebound from the default hierarchy to v1
(rebind_subsystems() allows this once there are no non-root memory csses), a
later blocking charge against a non-root v1 memcg still sees
current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH.  It reaches
bpf_memcg_high_policy() with cgrp set to a v1 cgroup, and
cgroup_bpf_enabled(CGROUP_MEMCG_OPS) can be on because a bpf_memcg_ops can
still be attached to any cgroup2 directory.

For a v1 cgroup, cgrp->bpf is never initialised, since
cgroup_bpf_lifetime_notify() returns early when
cgrp->root != &cgrp_dfl_root.  So percpu_count_ptr is 0,
__ref_is_percpu() returns true with a NULL per-cpu pointer, and
cgroup_bpf_tryget_live() -> percpu_ref_tryget_live_rcu() does this_cpu_inc()
at per-cpu offset 0.

bpf_cgroup_struct_ops_foreach() then dereferences
rcu_dereference(cgrp->bpf.effective[CGROUP_MEMCG_OPS])->items on a NULL
array.

The preconditions are unusual, but should this path test cgroup_on_dfl(cgrp)
before the tryget, as the comment itself suggests for other hooks?  Commit
8213e58c0bc9 later adds 'if (!cgroup_on_dfl(cgrp)) return NULL;' in
bpf_memcg_walk_begin(), which also covers high_policy.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c

[ ... ]

> @@ -2916,8 +2934,17 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  	 */
>  	if (current->memcg_nr_pages_over_high > MEMCG_CHARGE_BATCH &&
>  	    !(current->flags & PF_MEMALLOC) &&
> -	    gfpflags_allow_blocking(gfp_mask))
> -		__mem_cgroup_handle_over_high(gfp_mask);
> +	    gfpflags_allow_blocking(gfp_mask)) {

[ ... ]

> +		if (!bpf_memcg_high_defer(leaf_memcg, memcg, gfp_mask))
> +			__mem_cgroup_handle_over_high(gfp_mask);
> +	}
>  	return ret;
>  }

Is anything going to pay the deferred debt for a PF_KTHREAD worker here?
The set_notify_resume(current) call earlier in this function has no effect
for a kernel thread, and the only other consumer of the debt is
resume_user_mode_work().

With the loop driver call chain above, a cgroup (or ancestor) whose policy
returns DEFER_INLINE would get no memory.high enforcement for its loop I/O,
with only memory.max still limiting it.  The debt also stays on the shared
kworker and grows by batch on each over-high charge, so a later non-deferred
charge for an unrelated over-high cgroup passes the whole accumulated
nr_pages to reclaim_high().

Should the policy be skipped, or DEFER_INLINE ignored, when
(current->flags & PF_KTHREAD)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49999737771
--===============4821158179947297034==--

