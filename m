Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BF50606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOy9xPWp
Received: by kanga.kvack.org (Postfix)
	id 10C196B0721; Thu, 17 Dec 2026 19:01:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BC406B0723; Thu, 17 Dec 2026 19:01:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEDD76B0724; Thu, 17 Dec 2026 19:01:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 63FC96B0721
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:01:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DD70C804E6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:01:46 +0000 (UTC)
X-FDA: 85555150212.24.36638A6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 23CBB40018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:01:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GOy9xPWp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552105;
	b=7McVrNq3Uoo9ppmfiwP/UBmZazJth3f13djlhzXruewNpAb1p+F3lURIz2vDKmeil8fsIy
	Lx0Eg+SoKhpugPR27KV5FUp0apa4mSlFFmIDQK1+NWSVpW5aOa0sqX74L+Qe+DUDq1j/3c
	Ye1FUsSAL6OWxsugKWnR+0rPxwQlUkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552105;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AYrWyPQfqxkXo6dK0G8z2rWVTjSXelKzR6QaTPQLOvQ=;
	b=ViaK4EEIlvD86m+MdYOIrrEn3PRAaJhcbeFkOzrM5zGWCc454F80crCBv8zX/uO5J03WrW
	1fZAFHpPoE5eRQ1QCVAplQehk7lq384BwZn7WrzswaQ6AX3BqYCYjS2SYrsSp2AnmFL30J
	nLXyonzinY9rl35sGUbJPnKKV2ia7iQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GOy9xPWp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82A064010F;
	Fri, 18 Dec 2026 00:01:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6958A1F000D9;
	Fri, 18 Dec 2026 00:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552103;
	bh=AYrWyPQfqxkXo6dK0G8z2rWVTjSXelKzR6QaTPQLOvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOy9xPWp2xPlEUZzaW8fvN0d8Gl3nw+1Az68x/JevDnVBy/T3KWdoWv7q1qUijZEl
	 pBTPLZ5lxl0y5oR6MELlgzNHW3iWnDpEtFLgXtgAP5sTn21bmz7pFUI+wuyWzkhUKo
	 YK+g0Tcd4Xvl2V2oQzmbD3qgW5dGod1Hw5G+pIH0Bv5gqoyJi9FjKrUXXzHUfWv/ct
	 Jb2k/ntt2XoQPm/lEowUklmxB81Jwd+9OVoFiMUA/WqAk4ls7WJH7zUKokvcCpuvCR
	 nB279JnYEo0INHpTEJ1ZJ86skDJEDad1JIBJv6cy5aTUkuVE2V9myuwlHg/oK3L97z
	 KFSVpcj/7CnIg==
Message-ID: <sashiko-outbox-276447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 36/36] Documentation/bpf: Document BPF OOM
 handling, kfuncs, and built-in policies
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
In-Reply-To: <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <c6b0cbc390175bbdf64fcb6a56d30824780adf73.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 00:01:41 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ki58x6hj7fukc4jnrsgzcdnznf3zwwdu
X-Rspamd-Queue-Id: 23CBB40018
X-HE-Tag: 1797552104-835610
X-HE-Meta: U2FsdGVkX1/slHTf9jgVfgna4qhIr4kMnhFYwozUifE/RJGRQ7eblwk3oi1aPoHEGieODMGuLvwN8zQkNZyqlId7t1M03KecHnymMfSe6f5NUVScmqxurkfqciEp4ozBGrmLeottWgoUjS2SUUUbuFb3fsTekT9JqVQHTfWDU2QOTkSL9dPpLISvz/t3kfYvJVRVI55YLUUrkcik0Z+qfNQKDKdXrRydceF5d2KZb75DixCdAu36E5laRvzCUq62sLJSinm5jgKM6MVroHQ3L7vYqfHZeh3AyB54aQXWiYyx2C6o+mAi3S7cqXU3J8Z9qrmyKENEfS7Po5g7B9Pbdb8xLuD1Wh+SGAjmV0w6mW36x4SHIr15O7UpM2EdALPzAQMVaTmjbptePAaU0brmjcLs2sNrUoNSVjKeVCPTVPYybMaH4+Cok6+QDJWWqob4kxjwbS7yI9zxvKw275WugSP+a3pzBUlw0178dB/JpvcdQ8xPk54uS+WVOG1O9diIPHwTZdhzrFKfOgYRlUH21W/dtqU+pcmyZkadUeDCu/Wa9ZiHsX1P3OAgHdcE6q84R4Ysas+BdQyW2kCF2iBZQT8CCaYQSWpwmRkAShKWBbfyzZCIFslZymUSx9bweKWfxbrmbBVk5PtMZwCH6ctyDxQG/2dmHAg9hwZuikKOyGLqa68cgoLmI8tiEbWkeDEzGeJFPY568HIHstyLE+SvWoxFvUac6yeINmI1MFv/ntT/VhzUqb980VXcWczX6KLfGNsdTZQmq/soYEF7ymFfOCX9W7ny+fD89WSBf+siqPjLcRPsk3NFFuqNTX0S/qtU9MLNz2QmFq17vjpkzbrNlWW3htqLI/jaFWwsCaVVLWWb3A4hBQDB0x7alDMr52UoSAUQLBeRqqtgPsnH5d7dUwIH3DhMx7UyB8T1oYR8JcJjPju8nR+0XtlHNGJtnoBq2FLAC+kiVOmfYszTaXf
 P92N5R5F
 dnn1veBLqCctM2yZZwDTVGokpxgvVo9EKa/24fzus7YFA4xpRKqnEE8D8w+XiBxUrWzCKXHQjzkAMPDQUMSJeEn/ihnwDXKJF7A7NXP5uu1dmwKwlqL5aMLBzh3xZaAgVV7WJRaIkCcNJ2YSOuMUISyvyuTiNjjCnZk8f3IkOOKY58ovEeDLSP2OiiUram1mEqSpnU0YwhADXZH4TeorBnFNn6uCHtjcqdlsg9Zb6C1huFwQpLzWJpHSHYWNYVrbxhdDY+GI7eD8WrZHpfalLQ0FxyaUKiiN/4ptwC+VFxdGjCy82MeHyOQzVFMciZ4vpPPjy0yf+Rueg95NCwLRZ9q9AxZWjGM+K4BxeFwDjmLYCYqBOreMkxea80UAVbzYiJUE39EVx1MkqN0nzml6njeXv/io9ey7EQ+ZVFRx26y59oFLjPClSVVlMJ55lxyQ1RFQDpTizYR4MGCAtrWrk1rxQoMIoYvYIVHQ0DL7F4CQu+NCaqSut/fkorFpMxb8oTjSme0xrhPDxnvoUDnjbP2Buz6q2XMjNQfcvooVGzrS0LUeJSx0gfQ8myKAX0IOJHijZeFEDxhKsAANS0exXcWJvC9pkRbAt/ejWSbzf6/Xg3sVllRu5WFt2zxPwt+HGgEF4HXT7WSUVilk1UL2eBByQ0g8huGhzWCG/Dts5RLZ+5ceArqr40HBgfj9CkVUz/EoUHIsn+PXvxwOvy74GNNoywTbbitrhqmvBOU3wC7kASouRwE+4azjZBUbe6+R8DXCk18b+pBgMjCDyJGAfXsglrcxZ1GZ9aCWOMOhp5lX9TpFiTd8+GeY+47Eh7SmyrA69A2hlMLNtDdAwiiBOCg/+ZDSuR0XTj0uHbVgElFvZKiOsUKvVFa6FscAaBAcelIqSbK6OK4p4ZFUI1WqkUOnRNThrUfn03hQTWoVuhD1072I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf, oom: CAP_SYS_ADMIN bypass in
  cgroup_bpf_struct_ops_attach() and oom kfunc
- [Low] MAINTAINERS: BPF memory management entry omits oomd_preload.h
- [Low] docs/bpf: bpf_oom.rst omits required Kconfig dependencies
--

commit 1b09530147546a51b6d0965286e6b44511ba7a99
Author: Ben Gardon <bgardon@google.com>

Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in policies

This commit adds Documentation/bpf/bpf_oom.rst covering BPF OOM handling,
kfuncs, and the built-in OOMd policies, links it into the BPF
documentation index, and updates the MAINTAINERS entry.

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> new file mode 100644
> index 0000000000000..e041c88873119
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst
> @@ -0,0 +1,307 @@

[ ... ]

> +A reactive policy defines a ``struct bpf_oom_ops`` map with
> +``SEC(".struct_ops.link")`` and attaches it to a cgroup via
> +``bpf_map__attach_cgroup_opts()``. ``target_fd =3D=3D 0`` requires
> +``CAP_SYS_ADMIN`` and attaches to the caller's cgroup namespace root.

[Severity: High]
Can a process without CAP_SYS_ADMIN bypass this check and attach a
bpf_oom_ops policy to the root cgroup?

In cgroup_bpf_struct_ops_attach(), CAP_SYS_ADMIN is only checked when
target_fd =3D=3D 0:

kernel/bpf/cgroup.c:cgroup_bpf_struct_ops_attach() {
    ...
	if (attr->link_create.target_fd) {
		cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
	} else if (!capable(CAP_SYS_ADMIN)) {
		err =3D -EPERM;
		goto cleanup;
	} else {
		cgrp =3D cgroup_get_from_path("/");
	}
    ...
}

Passing an O_RDONLY fd on /sys/fs/cgroup takes the cgroup_get_from_fd()
branch, resolving the root cgroup without checking CAP_SYS_ADMIN or write
permission.  Similarly, bpf_oom_kfunc_filter() in mm/oom_kill.c omits
capable(CAP_SYS_ADMIN), unlike the proactive OOM and raise_max filters.

A caller with CAP_BPF and CAP_PERFMON (or a delegated BPF token) can
therefore attach a BPF_F_PREORDER bpf_oom_ops policy to the root cgroup
and either suppress global OOM handling by returning 1 or kill arbitrary
processes via bpf_oom_kill_process().

Should CAP_SYS_ADMIN be required unconditionally when attaching
bpf_oom_ops and in bpf_oom_kfunc_filter()?

[ ... ]

> +Reactive Policy (``CONFIG_BPF_PRELOAD_OOMD_REACTIVE``)
> +------------------------------------------------------
> +
> +``kernel/bpf/preload/oomd/oomd_reactive.bpf.c`` (``bool`` under
> +``BPF_PRELOAD``, requires ``CONFIG_BPF_LSM=3Dy``):

[Severity: Low]
Do the Kconfig prerequisites listed for the three built-in BPF OOMd
policies omit required dependencies from kernel/bpf/preload/Kconfig?

All three options (BPF_PRELOAD_OOMD_REACTIVE, BPF_PRELOAD_OOMD_THRESHOLD,
and BPF_PRELOAD_OOMD_PSI) depend on 64BIT, NET, BPF_JIT_DEFAULT_ON, and
BPF_EVENTS.

Here, BPF_PRELOAD_OOMD_REACTIVE omits 64-bit kernels, CONFIG_NET=3Dy,
CONFIG_BPF_JIT_DEFAULT_ON=3Dy, and CONFIG_BPF_EVENTS=3Dy.  The threshold and
PSI sections below also omit CONFIG_NET=3Dy and CONFIG_BPF_JIT_DEFAULT_ON=
=3Dy,
and threshold omits CONFIG_BPF_EVENTS=3Dy (listed only for PSI above).

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 99f94a6b16485..c20e06b822462 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -5178,7 +5178,10 @@ M:	Shakeel Butt <shakeel.butt@linux.dev>
>  L:	bpf@vger.kernel.org
>  L:	linux-mm@kvack.org
>  S:	Maintained
> +F:	Documentation/bpf/bpf_oom.rst
>  F:	include/linux/bpf_oom.h
> +F:	kernel/bpf/preload/bpf_preload_oomd_*.c
> +F:	kernel/bpf/preload/oomd/
>  F:	mm/bpf_memcontrol.c
>  F:	mm/bpf_oom.c

[Severity: Low]
Should this entry also list kernel/bpf/preload/oomd_preload.h?

Neither kernel/bpf/preload/bpf_preload_oomd_*.c nor
kernel/bpf/preload/oomd/ matches oomd_preload.h, which is shared by all
three bpf_preload_oomd_*.c boot loaders, so patches touching it will not
CC these maintainers via scripts/get_maintainer.pl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D36

