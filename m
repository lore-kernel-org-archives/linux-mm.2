Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9DA8606A329
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/F9MEU5
Received: by kanga.kvack.org (Postfix)
	id 4B2656B0720; Thu, 17 Dec 2026 19:00:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4634E6B0721; Thu, 17 Dec 2026 19:00:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3523C6B0722; Thu, 17 Dec 2026 19:00:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 013BE6B0720
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:00:43 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 802AC1C3CDB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:00:43 +0000 (UTC)
X-FDA: 85555147566.26.DFC3A19
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id C6C52A001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:00:41 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I/F9MEU5";
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552042;
	b=z52JC8442kyYqCUPQTZJHno813GuuG6/1nH+z2XuvNuIDfoTsEsr1ml8AatIR4c/Hwbar9
	wM5zXyWSgK3iVvc9QGHCuD49o3E9aNzLGIjfgnX6j+Sg8d2LFydgH/KmPTDKxN8ys3P9JX
	WcKlKohG1Xk9x5FQuf/su8/nDc5Fm2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552041;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lWdhsP+exbGO9P0r6OpNjakJjyMhUKfAzrZkpYZLnjU=;
	b=xQYiAcPO2uaT977vkOYDCYRfdqKMRtkMfQZRPzpXmGItjOBetJfKqIafveaFe65Kvh5Hik
	pvde1YZ9EQnqU9dFzP+hq+ZCM34OfOQ+kAzYh2XT6CJEUvqJ8f34hx6jWJpq1Nsc7mxBSx
	jbVdaE7duFXkp7tb+wRvj5heGjtBYBY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I/F9MEU5";
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D831040B77;
	Fri, 18 Dec 2026 00:00:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289621F000D9;
	Fri, 18 Dec 2026 00:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552040;
	bh=lWdhsP+exbGO9P0r6OpNjakJjyMhUKfAzrZkpYZLnjU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I/F9MEU59JOAB74aq6gGBj4Xu2HlssAanuqt2oDTRUJHW0zChLULFmx8vDfnnqF6W
	 EP4sJvmsb7NAO9FzrshYdflKdP1WBu6f4zXBWeqBRr03YXA7BapXXz1f3xi1+w0eI+
	 o62i5O+GbuuuAlTUR+EANu6VhgriL9wCYftgbFiB/pwBACLgeo9kPcChtXRAqly+8g
	 kAvkYrubxTCzbrMQXtSe5oN0Wjvm9V7QTQGW3GZl9ubgAVdmRBIkXDyRkVf8Z2sxt8
	 Ewf3TWJ04+7bH4mYJnCSt4Aw8cPwITWsxEYCFLeiqVIm2kAuqn7VVsx4z9jBvCIPTm
	 IxwV0lktqGb0A==
Message-ID: <sashiko-outbox-276445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 33/36] bpf, preload, oomd: support runtime
 disable via enabled parameter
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
In-Reply-To: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 00:00:38 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C6C52A001A
X-Stat-Signature: rwasmq9awiwmp8mm68poy4irz4nxor7w
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797552041-73278
X-HE-Meta: U2FsdGVkX19YlwpmqKSUExyeH5Cvgh3STafsmi2EnszCUqmUL0zkjHHlbYasc7zSac8gpPK83BQaz2lBBigetNqscynjMKuWOCxfwMLyWG9o+E4uDtjAkEkS9d9s8ylN5IFrPPNnW9Zkeriw/32TnaWk+0o6cppi9SSCJKJaD5UBRC6Wyc+gtkCpDpB/fhE3Gpz0Kdlq1TICrw7dH/zU7uYkENgX8FHfipecqNu3d0P+bv52jZsVOBrGeKydWVgd0RpokZNcE8/B17ZyMMlwLP3+/Nsdi58Qj5MRN4UZ1aIY6zKwZI0RoYoAxIooHFRZwZaAgbEUYCONz632ng5HFPhJCyxii3wFSyQRWPcWw0Y7q1usgXLfqE/OtfVRGc4HGndWu+ixODQc05PSoOlJJyR4tZvL9gSpoDSqV5oWn1tFnoxUuJ/C3URaQFKGunyd+WcqVG6+RcOXCwjCtKtREiTdChn6gEBZje5GNPdvRWkQ3ThjlujGE7ChP9Dk+uLGexrrGBSLjYsO/UJ7ORt3QSU86ivDsK6djRRV4Dw2k2yt+BzEueMiz4eSIKGQOCDOlaLyghpwgu/JXzgY8qUnvhedWpk7MwoNBOVlTNEX9QZw8oOUAHrs86/mmjdSVCEQ+eEg4lP+VjzQ0OPbBZ0Cu2RWe+FAktsql/QSsKbxXKruhgrbeLI7JFWmRqEoV7U2CMzO1weCRumMxhasYRXNB0AvyYqB8VQFHW9si4DkTTjMVEbRxgoZMcI3ZobJY4xVdslNhcsO2thV6fgN+Z64kV06MQueSOLttv8bs4eHiIyHT/XaLg9B72xtrgRSwdRSJEgffxFmYh306giqpKrZb0+qPFFNTidKSz22NGCXvFPpwF5fdzA/a22bKILTrxH61GUmGAE3ZcJotnpH9LiGaePBYYHcYUBBjZhFNplFdUtl4PpetfFKG02UdRltORehYks1V7SRgLH2/QHksJN
 pATeHygm
 VCNc3tn79Egxg8DUEa5EhSNSMr98ipaniW8gOg5PP71OL/sQ0ndTChJvL2zR3TUc81M+7wLspK73HVAnDCUSJqZTgT43Ir5hGBRtJLOViPKFZz7sqXWYQZ3j7xMpPm57omfQg8QmKO+nuuLE1bn+k7Wb1k+xbmK1R0EU5ML0JxnyFyTpuntxO3mz6xPJ6EWMHiRjvdfPduB82HMlGSexg+cPhrofFmfcpegMgGoICkUhtt0nDLZzNlq0NupT4dUDZPof5UzilBcj848B0XY/AbqOs2WN2Z4pLycJ5EaXsmAx1CIyP9kiiLdU+J71EVgPJ9eVAp3lYwm7rTvUeckbJC9ZPN/7LO6VrQBatIbwo+XTLmF/py8CqC2UmS8Cwdnk5+hCc2yffVWbMHYUxoaOBwLLLdsn0VJi8yd9tAhAS620OW7CGxAvXDRi51RqVkl05zbnSRoqa/KAwJmpZltux3Nd7fmLCfUYx0yNXm+rcGhjr+z2kwVZIQldFxoYEIp1GIkh9LhwkK0Z3CawojdDL+uJXiE5ydv+54cJ/GTn8T8cyzX7Mdf1SLVSlgB3dXqpXgI4oBBhi7YSO2wc8FDNKMV3onL9SKZQBJ/NAmKhRskzNO8JAZ10lVeDsrA7cIzDK6IugE61ZOQcO1VjcnQLNCoiIVHQaNE7OxQoQhXJPfZxrith7ZNoi4AOZapPxRzoNPuxuR3vKbOrccR8sgwqYqdqbLwJr1RCYVbyX6AlFL+wHvn14urjBBRDdBwUnkeZMWNFeeGjzGQEt3Nrd6BIkgPpWBEU4g8VKOTj5RNr1m3kDo3FlbWyDkNhi8ebAZ19sXIHYVdknDKnE9yHqsmKbXHqQqafEaTYHLAmD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: init error paths leave state.enabled true after teardown
  in oomd preload
- [Medium] bpf: psi_teardown() skips raw_tp detach and defers link_idr
  release
- [Low] bpf: missing kernel-parameters.txt update for writable oomd
  enabled params
--

commit e45f253204fe312947116fa3c591a1326a7659b9
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: support runtime disable via enabled parameter

This commit makes the enabled module parameter writable on the three
built-in BPF OOMd loaders so an administrator can disable and tear down
each policy at runtime.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/prelo=
ad/bpf_preload_oomd_psi.c
> index f7878877c7a88..0d8c26386115c 100644
> --- a/kernel/bpf/preload/bpf_preload_oomd_psi.c
> +++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c

[ ... ]

> @@ -41,24 +39,35 @@ static struct bpf_preload_map_ops psi_preload_ops =3D=
 {
>  	.num_maps =3D 4,
>  };
> =20
> -static void free_maps(void)
> +static void psi_teardown(void)
>  {
> +	if (maps_registered) {
> +		bpf_preload_maps_unregister(&psi_preload_ops);
> +		maps_registered =3D false;
> +	}
> +	oomd_preload_detach_and_put_link(&tp_link);
> +	oomd_preload_put_map_uref(&wq_map);

[Severity: Medium]
Does psi_teardown() actually detach tp_link when userspace holds a
reference to it?

tp_link uses bpf_raw_tp_link_lops, which has no .detach callback and
only unregisters the probe in .release when refcnt hits zero.  If
userspace holds an fd via BPF_LINK_GET_FD_BY_ID, bpf_link_put() never
reaches zero and oomd_psi_avgs stays attached after enabled flips to N.

Even without an external reference, bpf_link_put() defers
bpf_link_free() to system_wq, so the tracepoint can still run after
wq_map's uref is dropped and the link_idr entry for both tp_link and
policy_link is not guaranteed to be freed when the sysfs write returns.

[ ... ]

> +DEFINE_OOMD_PRELOAD_STATE(psi_state, psi_teardown);
> +module_param_cb(enabled, &oomd_preload_enabled_ops, &psi_state, 0644);
> +MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigge=
r at boot (default: 1; write 0 to disable and detach)");

[Severity: Low]
Should Documentation/admin-guide/kernel-parameters.txt be updated for
bpf_preload_oomd_psi.enabled, bpf_preload_oomd_reactive.enabled, and
bpf_preload_oomd_threshold.enabled?

All three CONFIG_BPF_PRELOAD_OOMD_* options are built-in bools, and
their kernel-parameters.txt entries still describe only boot-time
control without the new runtime sysfs disable behavior and one-way
restriction.

[ ... ]

> @@ -128,10 +138,11 @@ static int __init bpf_preload_oomd_psi_init(void)
>  out:
>  	oomd_psi_bpf__destroy(skel);
>  	if (err) {
> -		oomd_preload_detach_and_put_link(&tp_link);
> -		free_maps();
> +		psi_teardown();
>  		pr_warn("failed to attach PSI OOM trigger: %d\n", err);
>  	}
> +	psi_state.initialized =3D true;
> +	mutex_unlock(&psi_state.lock);
>  	return err;
>  }
>  late_initcall_sync(bpf_preload_oomd_psi_init);

[Severity: Medium]
Should psi_state.enabled be cleared to false on this error path (and
similarly in bpf_preload_oomd_reactive_init() and
bpf_preload_oomd_threshold_init())?

Because these are built-in late_initcall_sync() functions, a non-zero
return does not remove the sysfs enabled parameter.  Leaving
state.enabled true after teardown makes reads falsely report Y, writes
of 1 return 0 instead of -EOPNOTSUPP, and writes of 0 run teardown again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D33

