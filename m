Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38FEE606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1YruK6Y
Received: by kanga.kvack.org (Postfix)
	id 14B316B05C1; Thu, 17 Dec 2026 02:06:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FC856B05C2; Thu, 17 Dec 2026 02:06:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 012536B05C3; Thu, 17 Dec 2026 02:06:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 81FA46B05C1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:06:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0D94B120213
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:06:32 +0000 (UTC)
X-FDA: 85552591824.28.4D36971
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 64734A0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:06:30 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n1YruK6Y;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491190;
	b=ukikwaqv6bBQtN3RZxHcmsEquJo552crQ+ndNRase/beNeh5I2FmXCBHXFXZumyMuOSYXB
	CtM8NsHYly1Y+lkin4InEFvgLGyaToi8UI9YFA1PFnQGG+zXaMMUNdGUy0yWsl0WPrKEqF
	eubt19iui+7MGTanBhC2H2WCGdbWQK4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491190;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/WxpPCTR/FyMMSk/CODWLF5gaA7YDGfa2OrOvwxUAA0=;
	b=SegeeqjsYupuLsDUWCm1Cj9uYhaJd876V7H0+fxyJt+7yXM3zjsS/+REd8tZUrlR1ajmB3
	+zRY/dYmYfM0ylqYvggLRze74lkpZ4o1Bk6qCNh8sLn3/gs/qWl0j6h541nxsHkAiucDY9
	ARud2VjT48Zan9GQSJgV3eDQEQ+yLkA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n1YruK6Y;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B1D86017D;
	Thu, 17 Dec 2026 07:06:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4E91F00936;
	Thu, 17 Dec 2026 07:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491189;
	bh=/WxpPCTR/FyMMSk/CODWLF5gaA7YDGfa2OrOvwxUAA0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1YruK6YHFdgcYosCkpX9xoah8oJBvM1g3BrEpq2PJvFojp68RUK0TLTPcN/PKKuh
	 4+GV3bli8Oil1vIW41p3dPDHowFTclcg2mX0vdeQQvTNHLCH+wJWZrGVYIXV4aHzFO
	 Azw19+aaucs12QNmbivdO4qP2HhF4zaC96YGzQcqCscSYB6fx3u80LT3R7vrNvDWvD
	 f+rjRA/gzc/V6rFXGrE768dT/UPnhiCNJLh9GMEThzlO51PoN4dC65ZJ4FR1Xlqlhc
	 PiivJQW8IsZe3pYOl2TeBOnKWvq7u3ozDtQhw5CrXsMfS2MaeaLPqoUAPANwye13fn
	 C+2Hug4fErxlg==
Message-ID: <sashiko-outbox-274658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v3 1/6] memcg_ext: add cgroup-attached
 bpf_memcg_ops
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
In-Reply-To: <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <4f6c05ba14665ee6acb542aae7e3c4a395ac0434.1797488932.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:06:24 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 64734A0007
X-Rspamd-Server: rspam03
X-Stat-Signature: cf4585ptm7xhxh1b9rji5huauwyfgm8t
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797491190-584280
X-HE-Meta: U2FsdGVkX18wIm6/zjEAs2CxUrM04TbeOIPA3Az+GyadfHVZC7Ir9ARxMpWC8x03tVMuRIT98XoJEq3vdKcZUbUYYN0D9Xf8uC7SDfql9ZUJE6vjTi9QdPSHqG898VpcaR4TLbtHC8qVoUc2SkE1Jbubknq1RPHs8A8jTPP/DQ05El0dZATI4XhNNk3ekvsextLGzolEVIWsodcalX/xGT1foCS2ezb0rmsAKsBCZs1BlRG7aKBFgI+TqW6fRIOYKawccjMFPvUndFRR2xrvf1jQ+0t2fq/Q2g5dfCpRHjh9MnQsR3gHDnyi2EUyncHgMQ9poMTfCfzThFmCj93Q6aQ6ksjSUIQA/EFpu0RzD2slLonR2qgEYY3QOZoVr0LQThM7RrbBA9FbqVuVlEbgnCLFY18he3u1YI3Ky1yFxAWbTZIYVAAYSeXnsbXamTqDgA2LHpSPpDvbVXA8qPUndnquSBnAX+p+LvSsQ0VCuGIzIf4pVjXc7LaG8i/nxqNfpx26Vy/CNQalJZzKrriOQ/IJTas+rzxmZkp6rbS45tfWfNLxVut5FfpTEMGX2al73rrrTx160IuH22eX7hi3oAF2xHJA6s9eVG7GrW2m0BCoOlpgznPu+5MflxlKzCkQB1Nd+EVeAa3Mum3yZY47NKDtFL884sT2CffKPDYH3pqXbPB222hmBCTLTMz/6bjJbowPqORlKBaKAqI2OV0wODdjJldV1pLgatnHSBznLYWtOeHK747Ax+MfCKc6e9/Pe1JXSXpMMIpRKyIYThoimSv6OCmvPFAsFPKZkSnBUoznMnYuZGHxRXRKgY8NxdEr9lOxOjrdOnZBaZc6dRmG0NNV7k6AGrc3xlbtdiEcEUyM97NR5XHTGmFFHUMPs4grofflV7MnxpXJkJDxx/GDVlP6V/0mxH6BHmhPiW8TRhYWfn4mzKnMNfWojSwgc5nvuxysuUsBE1u46NoA/bB
 lxx4DgiA
 eoVJVVOp7q0mRdH4exvdzlyxODpQhDHJnRYcsWVEs2FKfkv84eJAjgUifw/g7bX+YUCdmiKivzeWATDTFS1JzJhy6EJIBBQQutfFD3kwjHlGXPTaU4pIj9T4z1FZKEKigPbIix9aqgEurJAXvlmuqui0d2gQdupgMurygApxKEdV2IbPK4VPj34ont0t5X+XiHJD18j6/xACthBiqS/eLJzHUyI22jDRxAbfgWa+GcY3kav3Nl7Lb9HmmandBM9slPT22r1l4aYEIGkcX2MPZ/Az/k9af8TPddb9uf8zsOwJqBfbTxi8zdU0lj4NWCYmAuOjPbgXZiAS3++6r32FzEaGdxJDEuldRENUTi4AMdL3h574DNm9FnVEYpKhqm26ZxT7kfzIaIZv3yOUfLlUOf/7z6XjgDXENv1IQqhedGk6WPeWieOG7c/fgSzzrKY6kD5MNAyis5uhVZ3PteMY8U6ZNzdtziRDuh6dxqLVJ/p1KHyCOE9jpNnuM8Mbf+LtfR+dMxS4/OtOMR6LpY5bLFrr6N+TZOlQ+XivbVDI+cuk9U8g2NuNKjJ7Cpo197o8ulhstAzUavPkXtQHpoiFFjlRHcK9xiM/4DeVTYHm15D+1E/oNJf7nMwZjJ5FWrUXLtNwPqpp3be5xp9AAKkXIT7vl5YIFfA102E1sRXvhI6T7EK1EHGhFd86ccCw0MQlmro6HUf9onZEK8iGG5vKVAO8NnPCBg3x7kCnUo6xjc9r3GDjIY3zGlRoerYVClI1/9Orcl+9T8Kbi4xdlbS2ynAhi0JCN/J4LpU3HvMwAMikVo2SAV6p9bheu18DoyhaPykwNNjesiwYGFnSR9kTp4PzyvYCwybNzJqBKV548Nufd1kM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: bpf_memcg_ops_register() fails at boot when
  CONFIG_CGROUP_BPF is disabled
- [Low] mm: missing trailing newline in pr_warn() in
  bpf_memcontrol_init()
--

commit 45e5237b019a4d31add37455540c076205903590
Author: Shakeel Butt <shakeel.butt@linux.dev>

memcg_ext: add cgroup-attached bpf_memcg_ops

This commit adds an empty bpf_memcg_ops struct_ops type attached via a new
CGROUP_MEMCG_OPS cgroup BPF attach type and registers it during
bpf_memcontrol_init().  It also moves enum cgroup_bpf_attach_type outside
CONFIG_CGROUP_BPF and fixes the register_bpf_struct_ops() stub.

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> index d8f579c285600..fd6dff150f017 100644
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> +static int __init bpf_memcg_ops_register(void)
> +{
> +	/*
> +	 * register_bpf_struct_ops() is a no-op without struct_ops support, so
> +	 * this needs no guard of its own.
> +	 */
> +	return register_bpf_struct_ops(&bpf_memcg_ops_desc, bpf_memcg_ops);
> +}

[Severity: Medium]
Does bpf_memcg_ops_register() fail with -EINVAL at boot when
CONFIG_CGROUP_BPF is disabled?

mm/bpf_memcontrol.o is built whenever CONFIG_MEMCG and CONFIG_BPF_SYSCALL
are enabled, and register_bpf_struct_ops() is active whenever
CONFIG_BPF_JIT and CONFIG_BPF_SYSCALL are enabled, regardless of
CONFIG_CGROUP_BPF.

In bpf_memcontrol_init() -> bpf_memcg_ops_register() ->
btf_add_struct_ops(), cgroup_bpf_is_struct_ops_atype(CGROUP_MEMCG_OPS) hits
the !CONFIG_CGROUP_BPF stub that returns false, so btf_add_struct_ops()
returns -EINVAL and bpf_memcontrol_init() logs a warning and fails at boot.

Guarding the registration with IS_ENABLED(CONFIG_CGROUP_BPF) would avoid
this failure.

[ ... ]

> +	err =3D bpf_memcg_ops_register();
> +	if (err)
> +		pr_warn("error while registering bpf_memcg_ops: %d", err);

[Severity: Low]
This pr_warn() format string is missing a trailing newline, leaving the
printk record unterminated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797488932.gi=
t.zhuhui@kylinos.cn?part=3D1

