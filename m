Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9190606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=api4TKwW
Received: by kanga.kvack.org (Postfix)
	id 0EDD26B05BF; Wed,  2 Dec 2026 16:15:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C5D66B05C6; Wed,  2 Dec 2026 16:15:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1DFE6B05D5; Wed,  2 Dec 2026 16:15:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CBFF46B05BF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:15:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6719E404AB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:43 +0000 (UTC)
X-FDA: 85500299766.29.DE9A0E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id C3ADA100004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:15:41 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=api4TKwW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246141;
	b=gHCxf0jwwq/Zt2XHQQ0VtcFef/rmXVaMuWqmkzIxdRofu8HOS3jlW4XOqMIXHX1XL5lxgq
	fom7mb/Mx2K0pCXW1mVqK96/v7x8e0H+EfqKo7kWjpWtYKIiVP9Avr3iFIE5FH+Qq17AwB
	vGZxvlFEKjrzVCSVuYEuSZrH8KkCWC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246141;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BRrQGUyHHM0uKri22c/kDCbOR+SeHtmK7Y+HDXPfK30=;
	b=K4IbHZBkGRcV6IzW+HE99Y6ly2I5D4qkSfpqVtTj50erERv++tScVy21MCe5sfTencJ+at
	lGXOZPVw2hADohpUTWh/VVY6Ic+oC3mSu4mD0Z+3jKQhp1O3fvvcwlRctCr6x/X9tkw7P0
	24xmopt08ID1DuMHMrxCdSK5F4yXs88=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=api4TKwW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E79761925;
	Wed,  2 Dec 2026 21:15:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AF61F00893;
	Wed,  2 Dec 2026 21:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246141;
	bh=BRrQGUyHHM0uKri22c/kDCbOR+SeHtmK7Y+HDXPfK30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=api4TKwW6lIY+C8sEjXHyyZsK5sIDbksHLvuygmFnmP8V8NeWyxIkhii21ZWlVVhw
	 Lpu2SVUn9fvgBLP289xLHiWoujmwyl9+Xwc6F+V0cktNZMkPKhr79iSJukN6u/HulW
	 iR7UGTg4eRKf3obwaXWYvAx+2KaUI/iYVSh2jJA7ZG3Ly+e2nAeHivAUTVUVw4DD0R
	 k/D4CZCUW9Ohp8XYpnwNTgLjiD2MwyL01Rnz+rGAT0udEAiDAmbVuSNTDALizk5xwF
	 461g+4A2rTg5mHvAEzQ0lnjFuGCK0J8umc6PlTABWr0FX450S+voKg/d/VBBTP+Acm
	 LH5QfOBXqBKQg==
Message-ID: <sashiko-outbox-246634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 06/17] sched/psi: add a tracepoint to
 psi_avgs_work()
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
 Shao" <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, "Peter
 Zijlstra" <peterz@infradead.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, linux-trace-kernel@vger.kernel.org, mkoutny@suse.com
In-Reply-To: <20261202210415.517651-7-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
 <20261202210415.517651-7-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:15:38 +0000
X-Stat-Signature: 49jd93knsnyag7cd6smg4ap4jrhtw6ty
X-Rspamd-Queue-Id: C3ADA100004
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796246141-626401
X-HE-Meta: U2FsdGVkX19ePqOVdY6KdyQCnfPeK6LnqVrk/RD+X1zGyH2NhoX8xKUAxM7WpT9ZJCE8j5xsGkTSyyUM/gRiiciRKk+nHopfEO5nq/zLJPs3ZdWim1XAmjC+9TAXButJpdMDcnO4CzRDjNi4WgPdscsIfbVTDUCn0OqbVKQEN3JMzJK60higy6iIKLnsURHgfhhjW0IGggvoyfKRbGnjPP7KFukPe7u5jSYaFEm2Bn1mc2WSUq5MR7//UGvkM96drFu+XAEwjukiqmTqPF+/teRW1gPkkbQrjUDYiswIiZvCa4bu2nUx5artqbOzsQTxZTs3U7RDs/TcRnFcqsIPEQJwsV35V3LZRyccGHcJCnJFxLfvCGqovkv9qMDYiCJ0kORrLDYcYPWuNs0sHv004oqhqdSJQt5DOJ+YyXSY4ZF4YXkMzWma66SwiiKzi0eo1JnuXkYkdGG8g73U+HpARZR1oFnUj493qVPp5F/XDdAhOzCgfw0Pzr7wBANV+03z7eeAx4cgz8JKewnZc1KBqty6IHK/wCJQjhDfNz/qU8S9/4oQB5dkT58CbsG2wcHrGbkWZ2TxryOKjn/7pNAnLSqD79JIP2PwvWgStbtwBJn7kLtjgefhUTHNau9E0qHuEYMHSPyWl3faDNHtZHFKhhxkbffzBRETNUr6dfc7vFrczVVi3OQog/MdNM6Lc8bMqAHx+WTyT9bngq+GsdA+OLL0xVR2jgiXKHl+xhGgYG+WmqV49xoAS0SGLKRp+bzbOzaTY17GdqUGrfv7nQ6vfMuLdd8mF2FE8tRuIrTvhPFhUg221maipw+U+SavwHlHPmM3+GptU+kygMqZmXMJtizIODstsTmbN2LZfBmjw9D/11Ot4sLmpfpT7hBSM+UVozVzcR4xEYc3nXpA4CSfIGdhEqJ3pRbngr2XfK2J7AuK4IZB3gS7yx7PZYMJZE1tfS8akHcpJScNcLuM9Qz
 tA/e0axM
 gq1+V5F0TQaQy4uNto2uvhywtPllN46xbwHNQbxZT9LigGeuPnvcVBYa0uLnEK1sxX9JY9sDz9yOUK9ydaviVRkJ1TXNYeokjE/5QkBIywaCMCDkTFiHueCeCb2iA3YxC59OVrF3ls9TYYE87e+rxCreVAgLizU2H5SxQBUCEcyFVlHO1hHD5iQyOkzF4pSH6G2LLaDozzX0gemX53c77WVM9NRsJ9rJIDNk+WXweLH7Yh66ZeXhFdYWyQ6oQomnsDKY9dRzI/UclRghCnsiackKY6f2l5CeSf+rnI1qwhvW7fUBcBOyZC2Z5gHr5WMdiTu1DhQSkXiXQU+RizghqJebvO4N8zocqI27nGt4LOdUAgVr3CFGsZ4PBXyiCmX4gudKVPigy0itdYx3JMSy3e47ogkepwo5RDDHCwlmTRzgdd3JUFfXhmV0YAWHeSB8Z9aCwoE0sDr87QviWxD+8l5lfWmf0ibCz039OGFKD5mj4vvDKqo8zAIIFeUaRMtjHB4O+C3nbSqcaV4UlwkFKo2xuKWwCvVBtjuCppkTPRzoSE3M9DwhpXvqn7E+Hoq/iD/Rr+wk/wdQzkVgnPO5OFquNxwcwHTnsJyVYeqaZKSAeFKz1zkpwfwXN6TNS9YKdQA8bY531o6B0vGJfOKj3P6dGrY5ONuYlI57bmzz31E/OUriVX3BzPnEBw0d41h1wd1xE28X5/gerWFuhBrjeT9Ecy5DCjheuJnZqhFPBj/e8yne53MqJZg0YnYd8dtvSw9LzJkbnD+jJ2GTR5yrYSsyob9xFaqMkb5BKPPNF78tjOryFAUcNCviBFJArtC0PFeaA2N026PV5QuWBY5BWqAzWU+xfSGIjEmMYfN4RYuMbqVV9spCoOmQYMXSoZjoNuGdWXqudRbuwmyWacj57B8i8I54nREOF8dcTEAWcFCIaO4lQX+tLVfa2jw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/psi: unused str__psi__trace_system_name under W=3D1 in psi.h
--

commit ccf7af309445d6294253ead38a2646c48459fef4
Author: Roman Gushchin <roman.gushchin@linux.dev>

sched/psi: add a tracepoint to psi_avgs_work()

This commit adds a bare tracepoint to psi_avgs_work() so BPF programs can
monitor pressure stall information updates.

> diff --git a/include/trace/events/psi.h b/include/trace/events/psi.h
> new file mode 100644
> index 0000000000000..838dc95c34012
> --- /dev/null
> +++ b/include/trace/events/psi.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM psi
> +
> +#if !defined(_TRACE_PSI_H) || defined(TRACE_HEADER_MULTI_READ)
> +#define _TRACE_PSI_H
> +
> +#include <linux/tracepoint.h>
> +
> +struct psi_group;
> +
> +DECLARE_TRACE(psi_avgs_work,
> +	TP_PROTO(struct psi_group *group),
> +	TP_ARGS(group));
> +
> +#endif /* _TRACE_PSI_H */
> +
> +/* This part must be outside protection */
> +#include <trace/define_trace.h>

[Severity: Low]
Does building with W=3D1 emit a -Wunused-const-variable warning (and fail u=
nder
CONFIG_WERROR=3Dy) for str__psi__trace_system_name[] when kernel/sched/psi.c
defines CREATE_TRACE_POINTS?

When CONFIG_TRACEPOINTS=3Dy, include/trace/define_trace.h pulls in
include/trace/trace_events.h and include/trace/stages/init.h, which defines
static const char str__psi__trace_system_name[] via TRACE_MAKE_SYSTEM_STR()
without __maybe_unused.  That string is only referenced by
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM() and TRACE_DEFINE_SIZEOF(), so a
header with only DECLARE_TRACE() leaves it unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210415.5176=
51-1-bgardon@google.com?part=3D6

