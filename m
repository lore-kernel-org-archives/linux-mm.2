Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E2FC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCuEF3iL
Received: by kanga.kvack.org (Postfix)
	id 3B3D96B070A; Thu, 17 Dec 2026 18:58:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34CEC6B0711; Thu, 17 Dec 2026 18:58:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23C686B0713; Thu, 17 Dec 2026 18:58:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EECD76B070A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:58:07 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 85A1BA04CD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:58:07 +0000 (UTC)
X-FDA: 85555141014.16.3F1FFEF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id E19391C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:58:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hCuEF3iL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797551886;
	b=GyOFMKDFPovNrpFfWIeyywitvhX8bsPvzYC3n4zWuWGTK2NsXOH8vfL5CdZHfZC/bQeSZz
	xJfkbVAOyP+VrgbAmmkd/PJ9x6AtDNG4ElVVA2ueuRnzZxtkKtYLuM/uVOsKub2KLBJafK
	lVlNrvoI6qCy+gH43xuXwJ5FXGinqmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797551886;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rkaDyftioq2FrjWuFTJFgZ4Wr0hToG3UbCp5lXIvyC8=;
	b=45fKOP1HdDkmgPYoIdTj4sqer+mGzCm+BNZRabxghKziYWhguak8Btet15BFdyuJZNJnrM
	WtPQdppXnn/AdhFB1N4XtqB3nQL5583is6JlzqUQ+WfbkjvSVaUQCoT1QR2WUkaf9OyBZv
	TPg32n4Q1WW/rRjgNEONxiT4fqN6al0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hCuEF3iL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 82BC6600F2;
	Thu, 17 Dec 2026 23:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985781F000D9;
	Thu, 17 Dec 2026 23:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551885;
	bh=rkaDyftioq2FrjWuFTJFgZ4Wr0hToG3UbCp5lXIvyC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hCuEF3iLxoc8ZjQ/dYO8JohzIWU4crh9+T2TiSJckql+iylVy0VY2Vd476n9mgABO
	 WEDflkqO7yus6yR79HiizcoGHi/DiBTcIaAk4Y9zFPGNdUU/E9gCfB9K/MeU5HPvCA
	 aWpmAVk4/N07D/WBKWx7Yx+kZNfkU/CbfvGXNoy22emHhIrr+JZotpNxiNbMxzp5E8
	 Kb/uwHJRbbcvdsff3fzLGHRaHU/hFImmHgf8ag1vovo5mDrQaRdGJELmcYD8gREgmO
	 QtFL7NvXb/oplDm4FIke8p1jFFRZstjgeqCywodldahBLbUdOxrw3XL4g9+aM3EJ4i
	 yDZHuzYqLklRQ==
Message-ID: <sashiko-outbox-276438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 09/36] bpf, cgroup: default target_fd 0 to
 caller cgroup ns root for struct_ops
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
In-Reply-To: <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <9063de083da8b9c9cde69d8b097605fb21db05e5.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:58:01 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: i8om36bpi3uux3awgc14mfgb5x46i4ob
X-Rspamd-Queue-Id: E19391C0016
X-HE-Tag: 1797551885-198942
X-HE-Meta: U2FsdGVkX19gWvtG9/KB2Lqdn7N4Xd2fQBMlcaMGk7OXW2mLixaFvVS772Hb9mRqQNWUw9X+yY2txZsOF9GPqMbr3lWnR3TiWVN6R0PPcMCpCF/pkZeKCr57TAsROizQWRogg0Hw5uMoiMdT5iX7wPLQQc1no+BhJ+tvORzPCrADQbnJjZOoXMPE7NXkg+HmKmOz36JS0ekHe3nXoVuQbli63Cz5pdjTbf6wR5DbtwygbS5WHKNf0IRS54ltXCxeUjhF3s0Pnsuxv3TrcplfzHDrgTcp39eIh7/2semxvg23eZ5OJi/njPs8wemXtU8j3n7uUz8w5c9qz3EipLYGBDxz4ERwkuwsCfF4JB8OFBQW1tLpCFnVw0dqoLciU84dckiVIC07Syjy6O9QT1NoQshZ6fm7YE08kVtrSvKH8bHlzAGbw1xDQafB1wnCXLzqp8gsi//fp9gfibnIkUOVCaxoe5sj47Rajt1ojgVNjYayI/Mufo8P4YSqQSr1kurVMaodOdi/nNEs/kN438/Pun+2ftCi75Lkxvdlte5mvbwK3xCsEyLegGiRj16nZfl0CtkfxwiimVVWmnlNXeXIW3BjGb39NPAaYfM0qUx+5eo2xHVqLT6XPLWB26EjVw+mBD93MfwX7R6uqC0KYnL8s7va06/TfFYt131P6htomaKdCYuimkYiQ3Hh+/I0Wgq1SN5MzdKuSciV6U3xp0fbx1caCZLcFHjA4eZmaST2sWK5GlxuPu1Fa9Gg2DRUGBiJe5T2ExXoJeXHy6kjUMxhXYvD0TKdkYKcqclaigizmdIZVkqgUrNxaKOKpo7JL/nQC010lMcJobojC7BUM5r/j6s1foDk0YM6Be4nzli5tD1Pij9mV2hv7Ud633ANxHMuqC9zkS+aXZ8NXfCO2MKRCD8HmLpmoWSywK/fYUn8XZsYDHIr3kHBSM5lBbfcS1TpGCBynysxnOOYVYur+aV
 9o871Cze
 eKxm7OtjR0p0wd3fN2rprdJ4Hfbafn2fLTzCmYoQjegbKpVchpPDSD6N4BUizc+ZHpRVuOc+VgAXk6i0KCVG4oN1HencGVoLqSlwc5ni/eaKxiWT8dzkRRjwXJiPPeYBCFl73aYJ49rMNMFvm/Vs0PYbtpwtgLKhfJGsVpuE18IMrriN5/8fxPF0KaFzzniMj3wg352KCsZibfkZL65pC+L3bmyKi93nvdDqgVwJcvooSBXPcLpN8+AD1qVNoB6CEq2ae/nNx2gdRTHdvxaUJ2k/Mu90jicXIjGfL0sKmTwkKWYbbf/ijtVA/qXIaYn6jh94LINUqCwhgzGA77Cd6B0ZEq3z2895enfqmdcN8Xha3osIz8ye7xjGKJ5diZ5FFRJ1KZpdJeb36XNwRw0yhdJzkVwQuRTOyw9iRolMvNTjh7XjMvqRPzQki0sZORrU3gToVKOaWDQM7hsEshGEOEl72XSPK+sPmol4+BdDuN8mdiB8cBnyRRudZritqZHd4yK5phzspdqK+aEFplAcNXnkS9bu06ltxlSzTlRsfiSRPFoqWqw38/i792X9QU5JcH7DmA+bEt+s8AjJqResCa8LkYF2vTrfXn0Lk2nD4DA2srVmv2/2cuMQ69JmEJnZDUuudW45kEoP4Y3LQtdXTCflULI6BPPey2uyBNCoapcHm4weyrXJ+o3z8HtRYnJnk8slDd/4/tpIJ05m/JNA1L6vDvkb1H09x/gKP0AHus8tUaNy0NDYTYAHUnHihGzLVzuHuvmbHlXJljnw8Xi9XeiBgSYq3PhXzyFVLAxT77vWZjhA0OSXc35YunMpVMSUfBQH1+T0PGkN39uDrQ/FAYcW7K/UBPhQEA495QlEwloZ5eNpsMmnucVZh0yQrZfEaoPgJoZJ62XEo34A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: undisclosed and asymmetric CAP_SYS_ADMIN check for
  target_fd 0
--

commit 9b46a591e4922ae3f308f04837e68705ba357d61
Author: Ben Gardon <bgardon@google.com>

bpf, cgroup: default target_fd 0 to caller cgroup ns root for struct_ops

This commit updates cgroup_bpf_struct_ops_attach() so that passing
target_fd 0 attaches to the root of the caller's cgroup namespace via
cgroup_get_from_path("/") instead of treating 0 as a file descriptor,
provided the caller has CAP_SYS_ADMIN.

> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index dba22e99197d3..7e0cb8390bdb0 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c
> @@ -3266,7 +3266,15 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *m=
ap, const union bpf_attr *attr
>  		return err;
>  	}
> =20
> -	cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +	/* If no target_fd is given, use the root of the caller's cgroup namesp=
ace */
> +	if (attr->link_create.target_fd) {
> +		cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +	} else if (!capable(CAP_SYS_ADMIN)) {
> +		err =3D -EPERM;
> +		goto cleanup;
> +	} else {
> +		cgrp =3D cgroup_get_from_path("/");
> +	}

[Severity: Medium]
Should target_fd =3D=3D 0 require global CAP_SYS_ADMIN here?

Creating a struct_ops map in map_create_alloc() and loading its programs
in bpf_prog_alloc_attr() only require CAP_BPF and CAP_PERFMON (including
via a BPF token).  Attaching the same map with an explicit cgroup
target_fd checks no capability at all.

Because capable() checks init_user_ns, a CAP_BPF + CAP_PERFMON or
delegated BPF token caller gets -EPERM when attaching via target_fd =3D=3D 0
(e.g. bpf_map__attach_struct_ops()), even though cgroup_get_from_path("/")
already restricts the lookup to the caller's cgroup namespace root.

This CAP_SYS_ADMIN restriction is also not mentioned in the commit
message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D9

