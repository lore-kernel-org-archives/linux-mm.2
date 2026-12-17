Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05A58606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bi//P/EY
Received: by kanga.kvack.org (Postfix)
	id E56446B05CB; Thu, 17 Dec 2026 02:14:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E070B6B05CC; Thu, 17 Dec 2026 02:14:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF5976B05CD; Thu, 17 Dec 2026 02:14:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A2F2A6B05CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:14:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 208B6140225
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:14:17 +0000 (UTC)
X-FDA: 85552611354.12.DCDAAA2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6D23214000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:14:15 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Bi//P/EY";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491655;
	b=AIavH3iakaxfQISGfaPcyDKwQsJc82g9FwRQ9WJmcwpiDMsXOZvYQyUvsejlAn/bH8mB4Q
	WpZhaKeMeqSzlhCAs2T8VaOFtaGRwcQ6c8G3qHHx7bGZp18MmNP1u6Qqr6SWTFvFBt2Hnk
	Zf4R6lv40rHJqSlo8Tuxh1Vl3ILf9/4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491655;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nYbhEiyJVpZ8yaUbYzE7E1m/rJFqNPdd0k1NuV8w1ds=;
	b=NZrZBVcyshnztznA3vPuDJ/lYXfCULwBbYGiryRkOS8ZCb8pgIONw4aWMPwPtqM2sNKk3Z
	iNLEWCaODLufHUqGnsXNp5z+olxmJN912uy4oIEEAUHYY7PLqH72hyHN1TBIKPitiTAIVe
	3Kds4fySK/gVh+dxqxabhv8TX/5GynA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Bi//P/EY";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F3E00605CE;
	Thu, 17 Dec 2026 07:14:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200DA1F00936;
	Thu, 17 Dec 2026 07:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491654;
	bh=nYbhEiyJVpZ8yaUbYzE7E1m/rJFqNPdd0k1NuV8w1ds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bi//P/EYrsS0IzdWkju2SzK25QlNtvJzds84rL4kLyn8XGJdkdNNR87Th9HBabMGM
	 9acSpmJX+mbJSkHJ6FE5F3AMy65q09Ex4H5VP+e8iTv1INkwenzer17QhYHD/Rg2eD
	 PAuGKUXipedmIOpvPGpmop1ZGVmUibIuN9DeSAi+SbBurMVr9ZWxBWl7W1dw8n+bCA
	 oAQmjf3tDCrz8ozclE5oR34iUVgeRL/yjs30EMXjK00+Lulh4qAhdDyOSSkVsAOaLr
	 JFduymOnIeW4qsqYSvnH8MBxBErxIOLP2N5ydhEvzXk+iwoC0TOlX+7pP7syaEyWQ3
	 0lT6HpMV558Xw==
Message-ID: <sashiko-outbox-274669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 5/6] memcg_ext: arbitrate low protection
 requests like memory.low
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
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <28581019cef03d93d234b5402031891c1738dee1.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <28581019cef03d93d234b5402031891c1738dee1.1797488932.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:14:11 +0000
X-Rspamd-Queue-Id: 6D23214000A
X-Stat-Signature: z7tepogpkc7fzpcbfif6ywud5encbndx
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797491655-355260
X-HE-Meta: U2FsdGVkX196p6nQi0w+hfz2WA8QLxY+LO2apqVXa46PBLKoab3E6Yb0E9Rl9geG8m6xp37ig6GIUmHTm5XWtCkbGCYxFGNahOmXekJ8oAaIxmW+dmeKkJF9fV/85Kb4XAV9om0bDG/wUWjYjtKqkI3GHGkmhL+9DP1+wKA13mqS2haKyz5LmAhaOzVE+hLOY4U3fCcsd6FYTkI+XcpPAfwLdTki0ainGRKoH3Deh1aFOsHsECtWOtR/tJg8nC+5nhNguBjEFDRRnUIoS21Que/Zx6svaziax94Y2eL8DicSSYo9V7/H4LFrO6QlP9ezW8oWLXlzUx+svICmflLKB94FN+mWH3l1Uc47Unl48XfZ99LfV0sVw3cJA6asVSM6t0g2zGReEMahXKQ0Pzd0rF1Az5jiSUtuMySMkmDZUymnrRgoVp1Rg281miiiEBHtHD+CB+yd2ZCW3mM7NIwMhkEVTheoOMPcCQ15KBIr4VM+S3cfmUNWIYXbu67oKpMtHYVIpHmbLc0LzZxJRruXoDaT5CBx2UpP+0hle4iVL2/RxVytR9AVTAFD6U3gM5G4pqGP7YvNgWIbia/QRRYjzoSataprd0713G00FoPm7CQboAmu/GcmMQc+E40DozgZFEEP7yAHSImXfeOMQ2es8YVXR75BqjVt/QpD2mZGd55ttfW0NCsmFEv/91/AYM3EhacAXwhaSzUvOV+qqGgooVsYu2vdTC6aNz584ENerCONlFj941ydUz+RBYTM5tzGBhv8bpXtCwAO0C7T+NuFyHjXCTJH3PbzO+ExzRhnMCYtvDCAT52zqfyzsZ7GxujfYxBM6nYWgUybmrOHK/up+/C/RYjfyjd5jVgsKWLvp8NcRhVSuBmfstFJy9o5pLqcNkXSitTwAvf0g7+6+QWhhJzrjiHghafLHx19mndFMWrjaHM+l/G448qG1yDqLW/KCGlzwAD61kF4ua0ipTW
 AqKlsbON
 efpPpnjo7VN4odU6UhzcoyuKgGtVM7ls2R4DtPeFD113osIdOFdt4LOoNalLFwtA5mOCg8zyDS1bqMnsNlwBa7UV7r4sVdcL9zIJblwd8t0bxBB+6buDzgZ8aGFngHD5wZIBHgxvCWQvvYLwKshYdYdzrjN4rv78GKZr8N6Fb80hfrdzfL7RchPiQh1HrM9Ospvv1sIeIkPaGBvoHJAZie9Z9d9XzpoXgIpechIeHJkA0euh4MJ9GhtzeNz7qWvu629cn4SUCjUEE1ksDiuQJ0FVrsZg3nfX9VehbEJu1GKjM064hcFY8CpKkEgL+TvA1PZqCqc1bnTfEWTSYzAdr3YwsT5I2NKnXBObaI/RrADfa7UzHomGWtuzi1VTbNptKCAOYeTl1eC+Ex/osYnVs47GH5Pl7ot8GdeV8xa7d/z4/k8XYoG1jk+JX9kqCVba1tYO8Yn83L2bJJrhkmIZgR/yuBzmCtZZ8aRwpaM2CtRRF67PgeKQT7FxyuZrBSF+u7X6QvCZSYcMcJzaTYdvP78Sx8ImdIgmaiku7e1y5fByKvyJOTGj1b5Db6MiMHI/vtldTt6MCHqXw8s0F+70lqHDlngNQpc5MNA5bFYAWysT+3qTyRmwBIwAaRzMaiPabMXNN2qAC3MnnG1Cbc/g7amk4oa7hsUwo0yH0XIRuK+M79tEZVngTR/zn+nOp8xNbMX51uE+mAiMjFjQLlBuOBF/CcZ34l0INanNjaXJELchuPyDLzbfU6aAPQEVbnTVCAzn6xpYcmcuAqEYS6gNuLMw5osYOJQhI+ivXNd2Bdz1OPJYcgKgoWzdqSaZVBIodKbPfVaM3LQaATkOQ+XZkwiTUKBbllNFo3BnhYRv+OiaDzZmXb4wLL3KOCKUbxuz3E1dNkDmoi8coaA8ELuFwh5n/wiIbxFYOJKU/Re8/Y/qou5Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] mm: low_request policy on delegated cgroup bypasses parent cap
- [Medium] bpf: struct bpf_memcg_prot_ctx missing from
  BTF_TYPE_SAFE_TRUSTED
- [Medium] mm: bpf_memcg_ops_register() fails at boot when
  CONFIG_CGROUP_BPF=3Dn
- [Medium] mm: low_req causes false sharing in struct page_counter
- [Medium] mm: shared static key and no zero-usage skip add reclaim
  overhead
- [Medium] mm: lazy per-memcg low_req updates skew sibling elow
  arbitration
- [Medium] mm: mem_cgroup_calculate_protection_path() skips ancestor
  low_req
- [Medium] mm: root proactive reclaim gives inconsistent bpf ctx->target
- [Medium] mm: reclaim re-populates low_req on offlined or reset memcgs
- [Medium] mm: lockless page_counter_set_low_req() races break elow cap
- [Medium] mm: page_counter_set_low_req() race leaks parent
  children_low_usage
- [Medium] mm: page_counter_set_low_req() redundantly walks ancestors to
  root
--

commit 1f6bc93621e87c2640f09a90d02820cf7b2d5d7d
Author: Hui Zhu <zhuhui@kylinos.cn>

memcg_ext: arbitrate low protection requests like memory.low

This commit adds a low_request callback to bpf_memcg_ops so BPF policies
can request memory.low protection during reclaim, arbitrating the request
as max(memory.low, low_req) in page_counter_calculate_protection().

> diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
> index 2baf7a2b29b2e..4b03e4cafea95 100644
> --- a/include/linux/page_counter.h
> +++ b/include/linux/page_counter.h
> @@ -38,6 +38,12 @@ struct page_counter {
>  	bool track_failcnt;
>  	unsigned long min;
>  	unsigned long low;
> +	/*
> +	 * Protection requested for this pass by an attached policy, in pages.
> +	 * Arbitrated exactly like @low - see effective_protection() - so a
> +	 * request can redistribute the parent's budget but never exceed it.
> +	 */
> +	unsigned long low_req;
>  	unsigned long high;
>  	unsigned long max;
>  	struct page_counter *parent;

[Severity: Medium]
Does placing low_req after CACHELINE_PADDING(_pad2_) introduce false
sharing with the read-mostly charge path fields?

When a low_request policy returns BPF_MEMCG_PROT_REQUEST_USAGE, live usage
changes on nearly every reclaim pass, so page_counter_set_low_req() dirties
this cacheline continuously.  Every CPU in page_counter_try_charge(),
page_counter_uncharge(), and try_charge_memcg() reads c->max, c->parent,
c->high, and c->protection_support from the same line, defeating the
separation from 408587baee39 ("mm: page_counter: rearrange struct
page_counter fields").

Moving low_req before _pad2_ alongside elow and low_usage would keep the
read-mostly cacheline clean.

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> index cfd0f1d443c9f..50c243cdc7d22 100644
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +static inline struct cgroup *bpf_memcg_walk_begin(const struct mem_cgrou=
p *memcg)
> +{
> +	struct cgroup *cgrp =3D memcg->css.cgroup;
> +
> +	if (!cgroup_bpf_enabled(CGROUP_MEMCG_OPS))
> +		return NULL;
> +
> +	/*
> +	 * Only the default hierarchy has a cgroup_bpf, and the static key is
> +	 * global, so one policy anywhere turns this on for v1 memcgs too.  A
> +	 * v1 cgroup has no effective array and an uninitialised
> +	 * cgrp->bpf.refcnt.
> +	 */
> +	if (!cgroup_on_dfl(cgrp))
> +		return NULL;
> +
> +	/*
> +	 * A program can allocate or reclaim and re-enter a hook.  Skip the
> +	 * nested call.
> +	 */
> +	if (current->in_bpf_memcg)
> +		return NULL;
> +	current->in_bpf_memcg =3D 1;
> +
> +	rcu_read_lock_dont_migrate();
> +
> +	/*
> +	 * A memcg outlives its cgroup while it has charges, and
> +	 * cgroup_bpf_release() frees the arrays when the cgroup goes.
> +	 */
> +	if (!cgroup_bpf_tryget_live(cgrp)) {
> +		rcu_read_unlock_migrate();
> +		current->in_bpf_memcg =3D 0;
> +		return NULL;
> +	}
> +
> +	return cgrp;
> +}

[Severity: Medium]
Does sharing CGROUP_MEMCG_OPS with high_policy and eagerly pinning cgrp add
avoidable reclaim overhead host-wide?

Attaching a single high_policy-only policy anywhere flips
cgroup_bpf_enabled(CGROUP_MEMCG_OPS) globally, so every reclaim pass runs
rcu_read_lock_dont_migrate(), cgroup_bpf_tryget_live(), and fills struct
bpf_memcg_prot_ctx (chasing cgrp->kn, target->css.cgroup->kn, and
memcg->memory.elow) on every visited v2 memcg before checking whether
cgrp->bpf.effective[CGROUP_MEMCG_OPS] is empty or has a low_request
callback.

In addition, mem_cgroup_calculate_protection() and
mem_cgroup_calculate_protection_path() call bpf_memcg_low_request() even
when usage =3D=3D 0, where the return value is always 0 and
page_counter_calculate_protection() returns immediately.

[ ... ]

> +	/*
> +	 * @threshold is the elow the last calculation left behind: the
> +	 * request has to be known before effective_protection() runs, so
> +	 * this pass's value does not exist yet.  The ctx is not const
> +	 * because a program may hand ctx->memcg to the memcg kfuncs.
> +	 */
> +	ctx =3D (struct bpf_memcg_prot_ctx) {
> +		.memcg			=3D memcg,
> +		.target			=3D target,
> +		.task			=3D current,
> +		.cgroup_id		=3D cgroup_id(cgrp),
> +		.target_cgroup_id	=3D target ?
> +					cgroup_id(target->css.cgroup) : 0,
> +		.threshold		=3D READ_ONCE(memcg->memory.elow),
> +		.usage			=3D usage,
> +	};

[Severity: Medium]
Can a low_request program actually pass ctx->memcg to the memcg kfuncs?

struct bpf_memcg_prot_ctx is not listed in BTF_TYPE_SAFE_TRUSTED or
BTF_TYPE_SAFE_TRUSTED_OR_NULL in kernel/bpf/verifier.c:type_is_trusted(),
so check_ptr_to_btf_access() strips PTR_TRUSTED when loading ctx->memcg.
Because bpf_mem_cgroup_usage(), bpf_mem_cgroup_page_state(),
bpf_mem_cgroup_vm_events(), and bpf_mem_cgroup_memory_events() require
PTR_TRUSTED (and lack KF_RCU), check_func_arg() rejects such programs with
-EINVAL at load time.

Adding BTF_TYPE_SAFE_TRUSTED(struct bpf_memcg_prot_ctx) for memcg and task,
and BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct bpf_memcg_prot_ctx) for target,
would allow kfunc calls as intended.

> +	bpf_cgroup_struct_ops_foreach(ops, item, cgrp, CGROUP_MEMCG_OPS) {
> +		u32 (*request)(const struct bpf_memcg_prot_ctx *ctx);
> +
> +		request =3D ops->low_request;
> +		if (request)
> +			acc |=3D request(&ctx) & BPF_MEMCG_PROT_VALID_MASK;
> +	}

[Severity: High]
Can a low_request policy attached to a delegated cgroup bypass its parent's
protection budget?

bpf_cgroup_struct_ops_foreach() walks cgrp->bpf.effective[CGROUP_MEMCG_OPS],
which compute_effective_progs() populates starting at cgrp itself.  A
policy attached directly to a delegated cgroup D therefore runs when
computing D's own low_req, rather than only for D's descendants.

In page_counter_calculate_protection(), whenever parent =3D=3D root (all
level-1 cgroups under global reclaim and all direct children of any
targeted reclaim root), counter->elow is set directly to
low_setting(counter) without a parent cap, letting D shield 100% of its
usage even when D/memory.low is 0.  At depth >=3D 2, D's own low_req inflat=
es
parent->children_low_usage and lets D steal user-declared memory.low
protection from siblings.

[ ... ]

> +	return (acc & BPF_MEMCG_PROT_REQUEST_USAGE) ? usage : 0;
> +}
> +
>  static int __init bpf_memcg_ops_register(void)

[Severity: Medium]
Does bpf_memcg_ops_register() fail at boot when CONFIG_CGROUP_BPF=3Dn with
CONFIG_BPF_SYSCALL=3Dy, CONFIG_BPF_JIT=3Dy, and CONFIG_MEMCG=3Dy?

mm/Makefile builds bpf_memcontrol.o without depending on CONFIG_CGROUP_BPF,
and bpf_memcg_ops_register() unconditionally calls
register_bpf_struct_ops() with .cgroup_atype =3D CGROUP_MEMCG_OPS.  When
CONFIG_CGROUP_BPF is disabled, cgroup_bpf_is_struct_ops_atype() returns
false, so btf_add_struct_ops() returns -EINVAL and bpf_memcontrol_init()
logs a boot warning.

Guarding bpf_memcg_ops_register() with IS_ENABLED(CONFIG_CGROUP_BPF) avoids
this.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index adff2c9719f95..b3db4e9f15d91 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4501,6 +4501,7 @@ static void mem_cgroup_css_offline(struct cgroup_su=
bsys_state *css)
> =20
>  	page_counter_set_min(&memcg->memory, 0);
>  	page_counter_set_low(&memcg->memory, 0);
> +	page_counter_set_low_req(&memcg->memory, 0);

[Severity: Medium]
Can reclaim re-populate low_req after mem_cgroup_css_offline() or
mem_cgroup_css_reset() zeroes it?

When userspace disables the memory controller via -memory in a parent's
cgroup.subtree_control, cgroup_apply_control_disable() offlines or resets
the memory CSS while struct cgroup remains alive, so cgroup_bpf_offline()
never runs and cgroup_bpf_tryget_live(cgrp) stays true.  Because neither
mem_cgroup_calculate_protection*() nor bpf_memcg_walk_begin() checks
mem_cgroup_online(memcg) or CSS visibility, subsequent reclaim passes write
low_req =3D usage back onto dying or reset memcgs, shielding lingering pages
and inflating parent->children_low_usage.

A concurrent reclaimer can also write low_req back after
mem_cgroup_css_offline() during cgroup rmdir.

[ ... ]

> @@ -5353,6 +5355,7 @@ void mem_cgroup_calculate_protection(struct mem_cgr=
oup *root,
>  {
>  	bool recursive_protection =3D
>  		cgrp_dfl_root.flags & CGRP_ROOT_MEMORY_RECURSIVE_PROT;
> +	struct mem_cgroup *target =3D root;

[Severity: Medium]
Does root proactive reclaim report inconsistent ctx->target and
ctx->target_cgroup_id values depending on whether MGLRU is enabled?

Both /sys/fs/cgroup/memory.reclaim and
bpf_proactive_reclaim(bpf_get_root_mem_cgroup(), ...) set
sc->target_mem_cgroup =3D root_mem_cgroup.  Under legacy LRU,
shrink_node_memcgs() passes root_mem_cgroup here, so BPF sees
ctx->target =3D root_mem_cgroup and target_cgroup_id =3D 1.  Under MGLRU,
root_reclaim(sc) routes into lru_gen_shrink_node() -> shrink_one(), which
hardcodes mem_cgroup_calculate_protection_path(NULL, memcg), so BPF sees
ctx->target =3D NULL and target_cgroup_id =3D 0 for the same operation.

> @@ -5360,6 +5363,19 @@ void mem_cgroup_calculate_protection(struct mem_cg=
roup *root,
>  	if (!root)
>  		root =3D root_mem_cgroup;
> =20
> +	/*
> +	 * Collect the request before elow is computed: it is an input to the
> +	 * arbitration.  The reclaim root's own protection is ignored, so
> +	 * there is nothing to ask for there.  @target keeps the caller's
> +	 * NULL, which is how a policy recognises global reclaim.
> +	 */
> +	if (root !=3D memcg) {
> +		unsigned long usage =3D page_counter_read(&memcg->memory);
> +		unsigned long req =3D bpf_memcg_low_request(memcg, target, usage);
> +
> +		page_counter_set_low_req(&memcg->memory, req);
> +	}
> +
>  	page_counter_calculate_protection(&root->memory, &memcg->memory, recurs=
ive_protection);
>  }

[Severity: Medium]
Does updating low_req lazily during a single pre-order traversal skew
sibling elow arbitration?

Both shrink_node_memcgs() and lru_gen_age_node() visit siblings one by one
via mem_cgroup_iter(), so each sibling is arbitrated against fresh low_req
from earlier siblings and stale previous-pass low_req from later siblings.

For example, if parent P has memory.low =3D 100, sibling B (visited first)
has declared memory.low =3D 80, and sibling C (visited second) had
low_req =3D 100 on the previous pass before its policy detached, B sees sta=
le
P->children_low_usage =3D 180 and gets scaled down to elow =3D 44 and recla=
imed
below its declared memory.low (and a partial walk breaking out early leaves
C's low_req stale).  Conversely, if equal siblings B and C both start
requesting under P->elow =3D 100, B sees children_low_usage =3D 100 and gets
elow =3D 100 while C gets 50, over-protecting the pair at 150 > 100.

[ ... ]

> @@ -5390,6 +5408,18 @@ void mem_cgroup_calculate_protection_path(struct m=
em_cgroup *root,
>  	if (memcg =3D=3D root)
>  		return;
> =20
> +	/*
> +	 * Ask for @memcg only: shrink_one() calls this per memcg, so asking
> +	 * per level would multiply the cost by the depth of the tree.  The
> +	 * ancestors keep the request the last top-down traversal left them
> +	 * with; their elow - the cap @memcg is arbitrated against - is no
> +	 * more stale than it already is for a value computed outside the
> +	 * reclaim iteration.
> +	 */
> +	usage =3D page_counter_read(&memcg->memory);
> +	req =3D bpf_memcg_low_request(memcg, target, usage);
> +	page_counter_set_low_req(&memcg->memory, req);

[Severity: Medium]
Does skipping bpf_memcg_low_request() on ancestors leave stale ancestor
low_req active across MGLRU direct-reclaim passes?

Under MGLRU (!current_is_kswapd()), shrink_many() only visits leaf memcgs
on pgdat->memcg_lru, and the loop right below recomputes each intermediate
ancestor's elow from its unrefreshed cur->memory.low_req.  If kswapd
previously set a non-zero low_req on an internal ancestor A and the last
BPF policy is detached, subsequent MGLRU direct-reclaim passes clear the
leaf's low_req but keep recomputing A->elow from the stale A->low_req until
kswapd runs lru_gen_age_node() again.

Conversely, a newly attached policy requesting protection on an internal
ancestor with memory.low =3D=3D 0 remains capped at 0 during MGLRU direct
reclaim.

> diff --git a/mm/page_counter.c b/mm/page_counter.c
> index 5293460831f80..e19e6cd8bebce 100644
> --- a/mm/page_counter.c
> +++ b/mm/page_counter.c

[ ... ]

> +void page_counter_set_low_req(struct page_counter *counter,
> +			      unsigned long nr_pages)
> +{
> +	struct page_counter *c;
> +
> +	if (READ_ONCE(counter->low_req) =3D=3D nr_pages)
> +		return;
> +
> +	WRITE_ONCE(counter->low_req, nr_pages);

[Severity: Medium]
Can lockless races in page_counter_set_low_req() and
propagate_protected_usage() violate the parent->elow cap, lose updates
persistently, or collapse sibling protection to zero?

Because counter->low_req is published before parent->children_low_usage is
updated, a concurrent effective_protection() can observe the new
low_setting(counter) alongside a lagging siblings_protected =3D 0.  Since
effective_protection() does not clamp ep to parent_effective,
siblings_protected > parent_effective (0 > 0) is false and it returns
ep =3D protected > 0 even when parent->elow =3D=3D 0.

Concurrent updates can also desynchronize low_usage from low_req, and the
early return above prevents later passes from repairing it:

CPU0                              CPU1
page_counter_set_low_req(c, U)
  WRITE_ONCE(c->low_req, U)
  propagate_protected_usage(c, U)
    protected =3D U !=3D low_usage (0)
                                  page_counter_set_low_req(c, 0)
                                    WRITE_ONCE(c->low_req, 0)
                                    propagate_protected_usage(c, U)
                                      protected =3D 0 =3D=3D low_usage (0)
                                      return
    atomic_long_xchg(&c->low_usage, U)
    atomic_long_add(+U, &parent->children_low_usage)  <-- stuck at +U

Subsequent passes with req =3D=3D 0 hit READ_ONCE(counter->low_req) =3D=3D =
0 and
return early without fixing low_usage.  There is also no smp_mb() between
WRITE_ONCE(counter->low_req, nr_pages) and atomic_long_read(&c->usage) to
order against concurrent page_counter_cancel().

Finally, if CPU1's atomic_long_add(-U) on parent->children_low_usage lands
before CPU0's atomic_long_add(+U), parent->children_low_usage transiently
goes negative; page_counter_calculate_protection() passes this signed long
as unsigned siblings_protected (~ULONG_MAX), collapsing siblings' elow to
zero.

> +	for (c =3D counter; c; c =3D c->parent)
> +		propagate_protected_usage(c, atomic_long_read(&c->usage));
> +}

[Severity: Medium]
Can a race between page_counter_set_low_req() and final uncharge plus
mem_cgroup_css_offline() permanently leak parent->children_low_usage?

CPU0 (reclaim)                    CPU1 (uncharge + offline)
page_counter_set_low_req(c, U)
  WRITE_ONCE(c->low_req, U)
  usage =3D atomic_long_read(&c->usage) (U)
  propagate_protected_usage(c, U)
    protected =3D U !=3D low_usage (0)
                                  page_counter_cancel(c, U)  /* usage=3D0 */
                                    propagate_protected_usage(c, 0)
                                      /* sees low_usage =3D=3D 0 */
                                  mem_cgroup_css_offline()
                                    page_counter_set_low_req(c, 0)
                                      /* sees low_usage =3D=3D 0 */
    atomic_long_xchg(&c->low_usage, U)
    atomic_long_add(+U, &parent->children_low_usage)  <-- leaked +U
css_put() -> mem_cgroup_css_free()

mem_cgroup_css_free() never subtracts any remaining memcg->memory.low_usage
from parent->memory.children_low_usage before freeing memcg, so the +U bias
persists for the parent's lifetime and dilutes memory.low for all siblings.

[Severity: Medium]
Why does page_counter_set_low_req() walk all ancestors up to the root?

propagate_protected_usage(c, usage) only depends on c's own usage, min,
low, and low_req, so updating counter->low_req never changes any strict
ancestor's setting.  Because BPF_MEMCG_PROT_REQUEST_USAGE tracks live usage
that fluctuates on nearly every reclaim pass, the early return rarely hits,
turning each pass over N protected memcgs at depth D into O(N * D) walks
that dirty-read contended ancestor c->usage cachelines and perform
redundant atomic RMWs.  Calling
propagate_protected_usage(counter, atomic_long_read(&counter->usage)) alone
would avoid the ancestor walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D5

