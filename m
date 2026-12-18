Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5B3B606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g31oUHep
Received: by kanga.kvack.org (Postfix)
	id 424806B0742; Thu, 17 Dec 2026 19:24:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AD716B0744; Thu, 17 Dec 2026 19:24:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29E676B0745; Thu, 17 Dec 2026 19:24:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2D3C6B0742
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 842A7A80BE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:28 +0000 (UTC)
X-FDA: 85555207416.03.E84789F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id EF48740002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:26 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g31oUHep;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553467;
	b=WRJe0m8N0myRRt2+U5RfxAXXIQAgxu88K3co2BhSVBJ/U6eGc4+L8IJCflJdJEjO7S+5PW
	alKd6xs0D2FQFyw7YM0c1MxWS0iixe5yi+6D1b2YkzSQjL8fVjcJQx5K8PYE6CKocQjLKy
	m++YdCPXc9VuTJ0oz+keYheCLc2OfRk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yyXMNZ3eEUaUwSdWCe4ad8BMqghbvFQ+dcFrL8EamE4=;
	b=SHd3ywBQ3MGycVsPCb2k47rh93rKjL+IXuSuCl8nq87np8mT6nAcL5XgRCMy8VGKkXgSMs
	cnNcR6H+RA5MPjrFFQXGVk8WRS1UyTEtag2SDyZoWghaUS/XWOf+NQW2+YkHN3on0v5ZH/
	v3L2g9AUNVvqB/mYUmu1rjdLPJ746GE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g31oUHep;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 509D64191D;
	Fri, 18 Dec 2026 00:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4235C1F000D9;
	Fri, 18 Dec 2026 00:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553466;
	bh=yyXMNZ3eEUaUwSdWCe4ad8BMqghbvFQ+dcFrL8EamE4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=g31oUHepxRQELnbHoyv1ZJfrWXSqATb6VE8xhXuJzBEDJmAKoVBupEfe1z3Hy+IGQ
	 BeX5WzFTQYo5t091Exprswjp+udMspabyiOb8QCW987dw2JCZTBFhwsjncn1EbsnU6
	 mZWqsAhQMqEfgtjO1imhjaFFYz3MuUxwMVkpigSknwiGiUGno59CS4wrM0GEhPDQva
	 8Qpc9c9eTHmyNnK2koiwYGvECBfw2G0BZ2OYnRS5V/xUApBG0vhMUaTJ9Q1+22lXhN
	 FhGdkErFAWew0ohLIMHUbDxw2KMu475aanKX+AElLIImJhDOM+gOxp/6kCbCeF3dCF
	 DXmT3VDuh7IWg==
Content-Type: multipart/mixed; boundary="===============7781944009884672212=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <475d39a982dda048ab0cff5aad9dcbe2a53a61d388660bbcc891ff0c58535bcc@mail.kernel.org>
In-Reply-To: <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
References: <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 21/36] bpf, preload, oomd: add free memory threshold policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:22 +0000 (UTC)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: fdqtt6mc6h1bs3rhbhr39rfsckaw14hz
X-Rspamd-Queue-Id: EF48740002
X-HE-Tag: 1797553466-684511
X-HE-Meta: U2FsdGVkX187wTHstda0h7FHhlBlcXK9HwdnmKwGBx+6+k25VVHmBGsZQlTQxImAGmn7kEnC1MkZZm5vaf/rU0kjdgxAg+33rnuLPwItBhGbrO8PPD7HO0iWWo5yuOR9RsVcwYssIbzx6AoO8xvDG0ONgt8++YdBu/FURsCoADQVywBva8XmB9rllKIJZySt+sCwiN42yLBGPEintvl6FUXkX3484EgmQ70aHsJGjakP5ghdJlRRQytcl/xQG9j8LighSK0ERKgQ4rz9DvQspbxCn5+6B1wUGxxgdA9qpPWEoxKt+sn4IO3O7w7U01dcCvYQEXNjoe/oJ/x3LwiaranovUP2OK3AHRME2Kg37Flaq773SGR5vIn7rCngnr6qcpjvbVn3kSDkY2x6zfDNm7NT2whaUWXk8VvHSq64QsbShBik1f7JcX+MkoiWUTIXYVfYa8vxXYk4T0HAmhDZQ+onFPdqMZ32ZVR1CG/nYEtSO02b9PdB4L3xDssZA6dxirirTKQuS0QfDHtVOWzdEeGCmX1B+FSJ27+b6TqPN8zhxcJaucmRZiEvrjk8iZUthPetpVE5McAF2PaJire/2VuwKP6wP4eA7+R7WqSGIKuVoKYUiFAVp6CcE4UCaYdvVOoBML/e/e9eQVt76QubvoeTp2bsEiz0X9Y0ZAYwSs3DitNwZsLmiONEnIVnt3TcexbZayxXDcfBvjxUfOQ7HTp9RfyxUU3WapXfR3wyAy3j1+7HkFDjCa5Z2LdikKxPu2Z8OwMFPPK+0oLpZLhqJHGW8cDlX2eA8nuWOqTOYtVqyZRrR1CLr4BaDNrY+8+H+veS4RTp9Mut+6mBqOn2AdUd77o5Yvkm+VaEfbQXagy5Hfot6qfoPHVSOa0YHuiXX4h9/aSx3PzGj4RqlNo8T88dHoq27S5n38GpseY4QKXXqDZL8LhI0wC6fzZOm2U5+hR9C6CUq7MKhA9IeLA
 mdeTkYTC
 jYVzi6YkyRLEaAkh9tveJVLhdzqsNBe+ludgQQjchoH7ZvlG7B91OdeJAe5a33hxl8R7fpoYBiyE8uOhcFLB22Hg3gh0vAgARWykWU1RC1fRgVfKGMu50dAyy2XgKS8IzdEeCkl+UDJeOi2GUfmbAKgkPp68yA44sE083ATV0YXjcUPF6rBw2E2gtHXncGLjCU4iUPhgn418T0ItWTAj2LjMCUSn+8jq57ExGtEp6D2G279croq87njMGfbgFJUQHi2cj/J9qcTrDGz1iyRuq7CNl9Nn1VtipWzdFWje8cloWfCmjk/CdGrFJZc/RjqyvqUAScUbjbzpNXqMrC6R5aTda37X6s+Yvh8oS44XroxKpbgC372H6SiwiFedFeEgTvs1Crm/xwjV++4cny+nf6sffrSDZPILMW4fKT3Z2ZkjGIfMcVAHlJjYiKauSa3qSyA2PxaDlPKbO+T8E/heU6S5xoaBi3rKg3uj0iB4Ur3xYWFjX3eXGcrRpib3ETOt1a+u48dwSyiT/AVWZRnNTFm0+5jZLgDBYeyGSfsairVSDqxXQHYiYUp26Zo/Hdw0hnzb1el5D0pWv4qIeadTKriiw3Mo9XVgiEiUy94dJoBz1QkPP0QuChfDB2LcU9QKvqxDHZSpASQGwrPFcbFcsGVqI1JmEXGbvy9DPhd0aUJ20vIHjqd6tlAOmA0BSr/OkAQbJHzxyn9Y0kW2lfvwG63FXbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7781944009884672212==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: add free memory threshold policy

TL;DR: Nits only, no bugs found: redundant RECLAIM_RUNS counter with a
misleading "reclaim" name, repeated timer rearm code in timer_cb(), and an
unused start_pgscan parameter in the selftest.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> new file mode 100644

[ ... ]

> +	bump_stat(OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS);
> +	bump_stat(OOM_THRESHOLD_STAT_RECLAIM_RUNS);

This isn't a bug, but is a separate RECLAIM_RUNS counter needed when it is
always bumped together with BELOW_THRESHOLD_EVENTS and so always holds the
same value?

Would a name that says the callback declares an OOM read better than
"reclaim" (RECLAIM_RUNS, reclaim_timer, reclaim_wq_cb), given that nothing
here reclaims and the path ends in bpf_out_of_memory()?

[ ... ]

> +static int timer_cb(void *map, int *key, struct timer_elem *elem)
> +{

[ ... ]

> +	read_config(&target, &base_id);
> +	if (!target) {
> +		if (current_gen() == gen)
> +			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +		return 0;
> +	}
> +
> +	base = resolve_base_memcg(base_id);
> +	if (base_id && !base) {
> +		if (current_gen() == gen)
> +			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +		return 0;
> +	}

[ ... ]

> +	if (err || free_bytes >= target) {
> +		if (current_gen() == gen)
> +			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
> +		return 0;
> +	}

This isn't a bug, but could timer_cb() use one rearm label, as
reclaim_wq_cb() does, instead of repeating the gen check and
bpf_timer_start() at each of these exits?

[ ... ]

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.h b/kernel/bpf/preload/oomd/oomd_threshold.h
> new file mode 100644

[ ... ]

> +enum oom_threshold_stat {
> +	OOM_THRESHOLD_STAT_TIMER_TICKS,
> +	OOM_THRESHOLD_STAT_RECLAIM_RUNS,
> +	OOM_THRESHOLD_STAT_OOM_DECLARED,
> +	OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS,
> +	OOM_THRESHOLD_STAT_COUNT,
> +};

This isn't a bug, but OOM_THRESHOLD_STAT_RECLAIM_RUNS and
OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS are only ever incremented
together in reclaim_wq_cb(), and the selftest asserts both are 0 in the
same place.

Is a separate counter planned, or could one be dropped?  The "RECLAIM"
name is also misleading, since the policy calls bpf_out_of_memory() and
never reclaims.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> new file mode 100644

[ ... ]

> +static int ctx_setup(struct threshold_ctx *ctx, bool start_pgscan)

[ ... ]

> +	if (start_pgscan &&
> +	    !ASSERT_OK(run_syscall_prog(ctx->react_skel->progs.start),
> +		       "start_pgscan"))
> +		goto err;

This isn't a bug, but every ctx_setup() caller passes start_pgscan as false,
and test_pgscan_delta_ranking() starts the sampler itself with
run_syscall_prog(ctx.react_skel->progs.start).

Could this parameter and its branch be dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============7781944009884672212==--

