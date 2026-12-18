Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51E55606A323
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKeEESCU
Received: by kanga.kvack.org (Postfix)
	id A3F376B074A; Thu, 17 Dec 2026 19:24:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CFCE6B074C; Thu, 17 Dec 2026 19:24:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 891516B074D; Thu, 17 Dec 2026 19:24:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D6456B074A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D92F01A050D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:51 +0000 (UTC)
X-FDA: 85555208382.25.2B903FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 499198000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:50 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IKeEESCU;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553490;
	b=oW+tudMzYtSXp74JBIK9OxYKUn/kHOW50ay/k5jNLpSyJOdEjCvshBbgNRx070x3Xie+6M
	hJCM+OrwZNt936WgUMbDosTLLYMYE63EymxYsOxtyOO+7Pk94Ry0gcd4SsXBtCQqxHTRJb
	u4TegjYZ4MscBimpcHfs86Uwqb22byM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553490;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=svsgYQ0uC1fIFx7Ex+7ZpKts3m7HuiKkkRlzIt/3wWs=;
	b=h8sLNK3yPbRdUURAgx/o8JSg+QJAfmwjCZNxCwnZPHhJJZTNA1PqRYKjwJSuGKj3M0sbz1
	dJGrZKVW8j1cmHJkkC94n9EO9Hv0BxKkM7kFl8R6JYbVPD0fWbWt3/0Qs4q1MgiQdhUb1M
	szjx6s0dP8f6uppnr3l9mIAdcO9C/qs=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IKeEESCU;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CF7A41E52;
	Fri, 18 Dec 2026 00:24:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6411D1F000D9;
	Fri, 18 Dec 2026 00:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553489;
	bh=svsgYQ0uC1fIFx7Ex+7ZpKts3m7HuiKkkRlzIt/3wWs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IKeEESCUrm1OByF92vfkpQl70XhR1uY5OgBBpI2D63HkNlkLDr3dTGc9osRw78wOU
	 /8iY1zeRIiDef44InNX74H1oebNffJU9A8+LAVngSN31chx/FZegXwB/JhnA0xwWHV
	 geGqMgkTCN6VTUD4kgvr+pbMXCvWUxN+Y1vzGCg9k/XNsoPkwA1fd0fD8339pVnlf8
	 Ny796703OiVafRsuAS1rs3Z+Wivj3P8wLvddds3Lxn0URF+MnqVJ3mt97+yWVwuoeQ
	 H+6Zf6osZfyNoIg84kxh9j3+QVajkOXYVg9KclY/I2TjAQG10/kZyCPZyE6VBXquxA
	 qDb/ckGRAiamw==
Content-Type: multipart/mixed; boundary="===============3650192886177165314=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <fdf486fc2079db3e567a4519b3d7d959173c7a1c76ca6a70fb6fd675c74cb641@mail.kernel.org>
In-Reply-To: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
References: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 10/36] bpf, preload, oomd: add reactive policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:45 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 499198000F
X-Rspam-User:
X-Stat-Signature: t9cetdyxafwofu3m16zsbq3rqe9fbep4
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797553490-47540
X-HE-Meta: U2FsdGVkX19mz+8NPOBdYdzXA5lDpyHWjLbTe2BRNRK25I2F4b5DOtBEc7MGPIZCdePBcSqbjRZWasWdIkUkqk+tzcRBwH2G7JraKn5xYxt6DHAk75K6bSKjzlVUNsxy65ZoxlvXYXKmXC8AHscpOax6z1htHwMJ1DhxLhYiPsYPYZHr+4Gxh8DtQvU3dpj4ZAvvQIsEckcyNXjNXGP+Qe6a15mWWfKwTUV6cTaCVQTOWC5Et1O5eggL+ZbApLZYB3i7g3yrXNZZEjIkINH4w6MIFkmrIvKhvWILxXcQmHy4jKyV7/UNAPHR5D3MMHKmEchnvSCvCmFmgyKu26IIbPWwio5SdIBPW8q163dhxV7YdvQGo71Hxo62JJ8aXlMEFiJypjBCFuBbxZNjwUAkmiZv7XDbGNjkeYHtUmaKgmsoOGOCtQgGKaP4t8CMgj4hfzUKaTx+aS1N8eCSj4J78uXdp25Q3hMJfXNdgGB8aJeWm+vmxUulvaHVqIeX730pwYNEi7uvVPvuLPKBbAJgdMV1b4xGBo+yY7bDXIm8Hhjn3KTdrB3SzcE9FiwFsvoPwCQC8aY4uN/iNDAwyUKGOJ4xz3wcwG7Xy7J4YLiX5hXs5LQ14NpeJbOAx8J6KTfVjs+GDiH8Q9X33cT8EtQT8vb8+8Ii9GJzx2NlyKyrAzj0g/0jsEkauic1HL9R/qxh898FZR2iNfAQA1XrVzA9U258L0RuHLI6Hx1XA7YfRlOmYmaQtpM+dpov87GnCfJNNHaVuDC4jQ3zS0QRO0V/T5bMGUgd8eAwSdm0JmbZSqsxz4UAFmnO1dtHLCSqVR2MAJoWOEYrqdCznktM5U6eG9BZF47bW1XE9emascpPe+LTNFEwb6Zf+jDFAcUEsCLZ2pqG+3cBmqUE/nX7GnXjN8ZGUgldKDc8bp891IEDbisOwI1wRtgAL7kagTyQxODzNnxrVotR1r0uZAi1zy5
 mGl/dd5A
 u7MULN4W7aUeHlT39lupNNZXdeeX208sAi7qgL1ER4VJzBw/4WP+Sj74rBhA0iteFlDUxFgl194l/yKHb9P6NsUACDMdtmUNDSWVHaa26iHv6FV5y2kG2O4JuGodkak33fg9+/rtgB5bBtWLjPbh6Y9lbQO6MR0HoNhX7Le0Vcu2xlmoTvOaMr0CNgHap1UfUAwZURte2BOGiVEgMiompCDol3VTnwAxsmYV9vxTPR4FQvO30yA2vsgGWsBMSGsxRIU+ugIE+7c1RSVQcN5phTLmNxOyEbx7N5xfsdlnHJIMG3ZvOiYQLaTiDrq5tO41ATSXGFa8mSYJwZH1uN2qaFJgtZhaTRAlo4fKVZiLrolpmYp7SPK4Q0b1HWZQzOj9/+X69lyASeEvyB0Y03EHxgkhPCQcm4QjEsqjYFD6ged/IDouzkGO/95l5O4YtfvHOsXsUL+0XBTfY13SU3eNJmxHp7NDBLGI3hXMVzNSGbDUvaqrmNo3NREI8qcOE3m2T1UTwc6XfhZ41IUZveLj8M9VR3sNdsvVzXJr7LQGvIt9Huj3TJAypjFM2yZWHC3W3Ox9wqFsQjDWtJs3nwnHJqbkxqw5AQ6f2p+yDGf51Nzb9kTWSaLEprnOWr9qzDFyyJ29nRc/pcBmjkRPu3mSYgvSOVsJqAizb8yk4dYK8RFHJy8w5TKz4yJpM2JwpuQsD02UFaJw24kAkPfcZ/61SadiJNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3650192886177165314==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add reactive policy

TL;DR:
- Greedy descent may pick an oomd_avoid cgroup while unmarked sibling subtrees
  exist, contradicting the header comment
- Killing each task in a leaf cgroup may emit up to ten full OOM reports per
  event

> diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> new file mode 100644
> index 000000000000..b6f361b88940
> --- /dev/null
> +++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
> @@ -0,0 +1,541 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * BPF OOMd cgroup candidate selection and whole-cgroup termination.
> + *
> + * Candidate selection follows a systemd-oomd-style model:
> + *  - Special xattrs user.oomd_omit and user.oomd_avoid can be set on cgroups owned by root
> + *  - In case of an OOM, a search will be performed to select a cgroup to terminate
> + *  - Cgroups with user.oomd_omit and their children are exempt
> + *  - Cgroups with user.oomd_avoid will only be chosen if no unmarked candidates can be found

Does oomd_select_best_child() actually enforce this across the hierarchy?

It ranks only the immediate children of the current cgroup, and each
child's priority comes from its own xattr or the inherited cur_prio:

    int cprio = cur_prio;
    ...
    oomd_cgroup_xattr_policy(ccgrp, st->xattr_buf, sizeof(st->xattr_buf), &cprio);
    ...
    if (!best->found || cprio > best->prio ||
        (cprio == best->prio && usage > best->usage) || ...

oomd_select_victim_memcg() then descends greedily into that child and does
not compare against other subtrees unless it backtracks, which only happens
when the subtree has no eligible task.

For example, during a global OOM take root -> A (unmarked, 10G) whose only
child A1 has user.oomd_avoid=1 and eligible tasks, and root -> B (unmarked,
1G) -> B1 (unmarked, eligible).  The first step picks A (prio 0, usage 10G
> 1G).  At the next depth the only candidate is A1, so best.found is set
and the code descends.  A1 is a leaf with eligible tasks, so
oomd_mem_cgroup_has_eligible_task() returns true and A1 is chosen, and B1
is never considered.

An avoided service can then be terminated while unmarked workloads in a
sibling subtree are still available.  Should the comment be narrowed to
"among siblings at each level", or should the ranking account for avoided
descendants?

This was later addressed in part by dc8c434e969d ("bpf, preload, oomd:
generalize oomd xattrs to OOM_SCORE_ADJ scale"), which rewrites this header
comment and drops the claim, but the greedy algorithm is unchanged, so at
this commit the stated contract does not hold.

[ ... ]

> +static __always_inline int
> +oomd_terminate_memcg(struct oom_control *oc, struct mem_cgroup *chosen,
> +		     __u64 *walk_ids, const char *msg, __u64 *out_pid,
> +		     __s32 *out_ret, __u32 *out_terminated)
> +{
[ ... ]
> +		bpf_for_each(css_task, task, &m->css, 0) {
> +			struct task_struct *t;
> +			int err;
> +
> +			if (!oomd_task_eligible(task))
> +				continue;
> +			if (oomd_mm_is_active(BPF_CORE_READ(task, signal, oom_mm))) {
[ ... ]
> +			}
> +
> +			t = bpf_task_acquire(task);
> +			if (!t)
> +				continue;
> +			err = bpf_oom_kill_process(oc, t, msg);

Can a single OOM event produce up to ten full OOM reports here?

For a chosen leaf cgroup without memory.oom.group, this calls
bpf_oom_kill_process() once for every eligible process in the cgroup.  Each
call goes through oom_kill_process(), which runs the whole report path for
each victim:

    if (__ratelimit(&oom_rs)) {
        dump_header(oc);
        dump_oom_victim(oc, victim);
    }

dump_header() runs dump_stack() and __show_mem() (or
mem_cgroup_print_oom_meminfo() for a memcg OOM).  With sysctl_oom_dump_tasks
set, which is the default, it also runs dump_tasks(), which for a global OOM
walks for_each_process() and prints every task in the system.

oom_rs is a static DEFINE_RATELIMIT_STATE(DEFAULT_RATELIMIT_INTERVAL,
DEFAULT_RATELIMIT_BURST), so a leaf cgroup with ten or more processes uses
the whole 10-per-5s budget in one invocation, and the header is then
suppressed for any further OOM event in the next five seconds.  All of this
runs with oom_lock held.

The kernel's own multi-kill path behaves differently.  With
memory.oom.group, oom_kill_process() prints the header once and kills the
other members through mem_cgroup_scan_tasks(oom_group,
oom_kill_memcg_member, ...), printing one 'Killed process' line per member.
The comment above this function says the oom_mm skip exists "so a
memory.oom.group pass does not trigger duplicate reports", but the non-
oom.group leaf case still produces one complete report per process.

Call chain:

out_of_memory() -> bpf_handle_oom() -> bpf_ops_handle_oom() ->
oomd_reactive_oom() -> oomd_terminate_memcg() -> bpf_oom_kill_process() ->
oom_kill_process() -> dump_header()

No later commit in the series changes this; oomd_terminate_memcg() is the
same at the end of the series.

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============3650192886177165314==--

