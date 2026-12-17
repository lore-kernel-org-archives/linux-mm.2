Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9373E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfNFhGws
Received: by kanga.kvack.org (Postfix)
	id 22A276B061A; Thu, 17 Dec 2026 18:49:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 200F26B061B; Thu, 17 Dec 2026 18:49:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13F546B061D; Thu, 17 Dec 2026 18:49:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DFCBB6B061A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:49:29 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 51FA8C04B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:29 +0000 (UTC)
X-FDA: 85555119258.12.A1750B9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 944BC40003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:49:27 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QfNFhGws;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551367;
	b=yPyo11YxzjezIj7FLwpMTKGAwQPozHbWPUDBaD8dheBMA/PrfbgpSbQneCLWcw7soi7E1k
	TYBPDlvRBB42vnS7Dkoh1u0PQVvRT2dMQF0oyZoNl9y6ac6H1ZP9cwD46yTzKGv/BE6UYo
	ePVAsjr2BcFfLjZRFTfRqjjv1jsToj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551367;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OTsKHPS4t5WkexpUbal+bp+sNjjGOyn7yHyKa2dKQuw=;
	b=KQnTkJ5x5BgptVOUmFUxoG39jZXJ1TRjZBTONqWO5KFgQk4aD7dTJgBoN8f2iK7wu2pzlD
	yl5SDzFStNQL9RlLOjv6GSRhy1q2/skj+NrmTAUuNxQN+jXll1m//5uEkvNWw3qu+9QcsC
	Aeq0WERKfhIZX3haASNt9J2l5sGtq9A=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QfNFhGws;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2A26404CB;
	Thu, 17 Dec 2026 23:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9E91F000D9;
	Thu, 17 Dec 2026 23:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551366;
	bh=OTsKHPS4t5WkexpUbal+bp+sNjjGOyn7yHyKa2dKQuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QfNFhGwsDYuScQ3kWRZMmjfLK6JA33c7zc403dxYS7Q2PUxHbf9sCAOkRI1fEBWyu
	 WK9nU1NdnIAwOduLokzHnnMOTE/CoIsCy3nVv2D5W87aW41t5dJshJpDtA4ozRXK0x
	 ftTHlc+g3QfVnTHjtZCH6iwiR6SNBtq7l6J0EM1Ip4L19mU9Hx+udg8rJQ2qKqPB9y
	 LP7v9mZRbgnzIkSmIa1z7itMhORcjjUWOaUm0pTCIxXPrHtzZTPQfUeDWRS7RQXHVT
	 I3dao/chYegPHjBjItSPCNA/ZqZLp1aSjOPW7vnuyKtIKnMBAlkJHXpZkU/vvO0ChQ
	 uacKt3Vk0I9CA==
Message-ID: <sashiko-outbox-276409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 03/36] bpf: add is_kfunc_allowed() hook to
 struct bpf_verifier_ops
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
In-Reply-To: <237811ec7c4d4f119919a522e4485725987a93c9.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <237811ec7c4d4f119919a522e4485725987a93c9.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:49:20 +0000
X-Stat-Signature: y3zckoho677e46u1wps5he1kwx3pfj1i
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 944BC40003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797551367-681312
X-HE-Meta: U2FsdGVkX18pTnGDih3ZLmzuKtfmur6uB+J/TiyGswqH+KV7ZSpaibAw7mBOWyUNk12x6G7ZCbs09+IbH3bcuKBeXhkdBQd9kh5fL5CU6x1IpeNFbQJshTBF31oYgyLfTvNYF33Mx9+VqFAAY3WsjqAbTnQw48NZ+cfesGWL4gMjjt5joJwprKnJjdA18CTgjNiIFABYHdt8VemPyr8RITL9HYgTmwQGIq7/ITc4v5csqGmnyb5LJoe0Bolm73pKPmq/HzGrFwCqYokTrofcniXyGk7nUGEpakWzyVvGCBJ+IjSmwVjnC5FLpDpU+cmsFAz4QyQ7kuUzaQkJUX4o9vT+e7mBVE+URoyRGo02GDtS+Z+USI/W7uFJp/KYyiyHs3N5TMZYImFT72ZLyZCARyOLwSdfFQODxa3TNket9P9tOY3lv2vN6fG1Yg7YInTFxEby+huizuVfHK6GghH7qArHKCWwhcrp9Ia5yMqTSkf0Ow62UdZjOZoNc1vpAdqpK1bhigfUzfAVHisPsh3wWFpi5vUegogQAk3VGJdwT8AMJ6kFPqYAozIbF3pUMZudR0U4rBjIx6oSVRbGa/QgjU6hxGh5AJJq0LII7TGkLHIO7ElUyxuiZcdkBih4QcgyDLKe7sf/C7WdmjrK1kCywnl6aBRBtu0wyUI5GYBzuW2yUYiGSVD5pDIcBjxdGpCA40l0KaaHlJ4WDk8kJY5YMTCCD+cnkQREMZt8jFfG5kUcv8u7Ky02qSaFIbXt+MGMzTTReGK7D8aZCEhpA8du9gV1Om/98yB/BNBmHD7VMCQ2oksU40s2AiHEoD7/JvydwYRO9k5JvNizDrC1rzJbw5hM/muaBIxCEJngp8mBgyNxgH/B6BPj/5gIxnzsXiyij88jIMsimaBr0653GpxeoLjEWC/YWLvbLfAvkkV8kBBM8HDqhtw6+zcLjhGmH7LmX1mw4N7+7KxFSY9oDBQ
 BIFuT4W/
 NII9JsEoOEoLRzvSf6nAdxTlMnEnOpx/LBdaXzGBQgxEgQTcmKB5DSWNW8A/3RlBC05ynWa6w79rNaFFQrbYU8OntcEBnIOxk9UACPXc8vShF69lKOoZSS/xEUlYGJG6q9qgt5C66TVhfD81lusaTOYC822uu5oHhZPVWoMBtqLJYZeDfXSpchS1+hD4wW1rb7ocXHTuUoChqJCo1mgVlFLe98hYE/CUSmp0HET8005D88lP/chc/CNCRjdKxz8WjHv9QsSf8IP2fBmSTOjCaBr8w2q+NtDhs/TwAehpD8UlBqfr0i1jPHVWo7RtplggIovzRlWe7stHviOmv5Aw8iI9yJ77l4XuOpjysjTnIpFE6oW+EF5TkRDxE9/we3DrIYAt6XnM+oT2DfmjtFV1P8fsnIwI/267iG1AF6cnnp/N+ffwZbK1dgZvz+DIOx0B/wU/sut6a625OMe2OPLNDQNeJr2niEvO6r+H6iAj4J5NNcfyWviuYfcoeUOZ7sMYH7PLdCZ9vMHBnu6DZvE7Q029RS39r16HTRkzZ55qrzPavi5diICh0akbC2xwi3Nq55K2jaMtXdKcnBD1JvixQTkBoRdlDWTLMf3HLse6MGjbRIlNHcCxtDghbRK+SuSLk7ThX1eK4nJlO/M/FDbhcaom3EosrsYSUtOj/DmDLGQ5gz39sFtl+QYfZJ7lvucHqNYSOya5CvdJnx5+nGAvb5Y/Mbbz3R51ru8Fb/fy8wdlvZt5rBEhMV1ZjCro4RAnd7KjfGmh3Z9ahDSFFZmMP4C+Rg/sNlpf9vReecgRLwtxZ/g24K63tHDUWN59iFD0T0lQCoxKa9GS0wVzsKMKxL4kXp5djEP+cHZ1h5NuvkP4W61i22W2ks1ja/z3lhEQg9N7/pTTl7DiCw88=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: landing pads bypass is_kfunc_allowed() in multi-entry
  programs
--

commit 0c65b370d3cbf830e9842e61ab0ef10a8033c0c4
Author: Ben Gardon <bgardon@google.com>

bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops

This commit adds an is_kfunc_allowed() callback to struct bpf_verifier_ops
so struct_ops programs can enforce a kfunc allowlist, and tags dual-mode
sleepable kfuncs with KF_SLEEPABLE in sleepable contexts.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 81ad79307b777..76a2328469b5d 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -16100,7 +16129,9 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_=
env *env,
> =20
>  	/* The analyses of the code are for all main progs. check_kfunc_call() =
asks for each. */
>  	if (!kfunc.flags ||
> -	    (env->main_cnt =3D=3D 1 && !btf_kfunc_is_allowed(kfunc.btf, kfunc.i=
d, env->prog)))
> +	    (env->main_cnt =3D=3D 1 &&
> +	     (!btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog) ||
> +	      !ops_kfunc_is_allowed(env, kfunc.btf, kfunc.id, *kfunc.flags))))
>  		return -EACCES;
> =20
>  	meta->kfunc_flags =3D *kfunc.flags;

[Severity: Medium]
Can unwinding landing pads in multi-entry programs bypass
ops_kfunc_is_allowed()?

Multi-entry struct_ops programs share subprograms with env->main_cnt > 1
via can_share_subprogs().  When env->main_cnt > 1, bpf_fetch_kfunc_arg_meta=
()
skips both btf_kfunc_is_allowed() and ops_kfunc_is_allowed(), relying on
check_kfunc_call() and valid_for_main() to enforce per-entry allowlists.

However, unwinding landing pads synthesize release and critical-section
kfunc calls and check permission solely through get_release() in
kernel/bpf/pads.c, which calls bpf_add_kfunc_call() and
bpf_fetch_kfunc_arg_meta().

Neither bpf_add_kfunc_call() nor btf_find_release_kfunc() checks
ops->is_kfunc_allowed(), and the settled calls are emitted after
verification by bpf_insert_sites() -> collect_pads() -> emit_pad() without
passing through check_kfunc_call() or valid_for_main().

A multi-entry struct_ops program with an unwind or cancellation site can
therefore emit and execute release or critical-section kfuncs rejected by
ops->is_kfunc_allowed(), violating restrictive locking or sleepability
invariants.

Since check_pass() settles landing pads after do_check_main() has restored
enter_main(env, 0), get_release() would need to validate synthesized kfuncs
against all main entries that can reach the pad rather than only env->prog.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D3

