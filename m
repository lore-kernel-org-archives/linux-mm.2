Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E43CC606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlH7ZueX
Received: by kanga.kvack.org (Postfix)
	id E168C6B05B2; Wed,  9 Dec 2026 13:51:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC62F6B05B5; Wed,  9 Dec 2026 13:51:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB66D6B05B7; Wed,  9 Dec 2026 13:51:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 911876B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:51:44 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 338811C3C9C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:51:44 +0000 (UTC)
X-FDA: 85525338528.10.DDC6DDD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 70C4E14000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:51:42 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LlH7ZueX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842302;
	b=23i8F2X00kcWFO/ZYdLUMAVgBop61vAyrKvTUuVyLaDHhlrXep4eb13jCisuvYWhkW+NHs
	xJmzTIe8bMt32Pc6wOrMerIkizsJbyfDRxlBsCypo+y9DTHnlBZqecKBFFt/k8QZjQM02J
	uHMb2E6Irq3boswGFliUUAQuGsoDhJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842302;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0JCZfQs/vUvS36Toxxn5CHvg/SLHp1/TZ7Wrc+/CiCc=;
	b=jQvc85I1jUgRH1i/dQxy0ThuSzaGI3oTtzrPQs/U+ZGsdTtyBJeGoBlDezkH6krRn90eYZ
	5Tf/2oTyC2bvN1lzqgvaG6jwHj/qcSHeNoBYXv6vfiS1d8rU2L83k3v6R7Sp/FczYc9wul
	pa7u/D6RVvQD+V/OatYXBvrkXIvLN0A=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LlH7ZueX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E37F60CE5;
	Wed,  9 Dec 2026 18:51:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4F71F00936;
	Wed,  9 Dec 2026 18:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842301;
	bh=0JCZfQs/vUvS36Toxxn5CHvg/SLHp1/TZ7Wrc+/CiCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlH7ZueXoPhpOG5K55lvwE9AMQGyIrXH62UiNWTuRa5EQzWamuJHAQHbD2RaVQnOs
	 fa98Mx1bxCGtHG2dxrM0lv/3HqmkkrcWsiF0TlZX3KtAMxgVZhvHI9ieqYyLxY4Fup
	 3/jhmkaEj8gTdvq+/Vhu3/gwgBk6Y9RjIvbcek6IGPIbDoYJlhwyBhx/pyewQ9E7oA
	 wJMHQgmKdO5/YEUDSqtFWCht5sEuflpmueMsgFvu3LncybVJoxqE81pIAIrDhnz+KU
	 Z1xITFN6k311XR90chVeU1QfzZ88f/r/IrojMg2rGtWRIw59d8W0++ftECuhap/PYz
	 Pttjy1N0OH22Q==
Message-ID: <sashiko-outbox-259393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 08/13] bpf, cgroup: add kernel-internal
 cgroup struct_ops attach helper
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
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-9-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-9-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:51:35 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1gcnjq4zsskcies9r5xoksj9ycu6skc6
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 70C4E14000A
X-HE-Tag: 1796842302-303391
X-HE-Meta: U2FsdGVkX18i7jR5kjSCYs4mlcv6DCg9YGPmhBc2PyZoNqJ03GPfQwZK94wQxKW6uIq+eXfoFBhhnNDd9p0fefAWy8HOEyEGYgN/beQBVJyRTbBfvnFOVmEGZll8WJA6o0d86Pk1ynS2nUTz9Xxa1FLA90kWmsdrz3VZEBnw/eblRYGv49YEcMvNrOnHQeeKF/5p5hWPWEWPCNdWJ+vk15t/566AzBrv5EBk9sYD6tgmcNp+w8lDaZWlfsnuz2/OqdldYurjZ6wseZlK5S3lEWHyhqrOiYyxbTzhz1XoA4D9aZAYiyOliLOUCeg0POoICsTYoyqcbIwBoAAbqwZt1cPciADFPuqa1H8eGtFcI2Hs1wFOK8+PanvKM+PDcujyYsEiJu1zg3vTy+FFZM49cjlttwZvn+KuZz8+AHJq+OFoJlGyQSEDAF3wP1D4yU6AQXx7Z1K/SpQTIhqMxmmqJD3phA3aHi7i8qccdUJ4lmIGBBSf9bQboqokv/m35od8x5Xq+ufAkFsctyiVbD82MP1qcZ8myJnfrhiSWK+aWp1orSWWQF2iuJbb9xPsbOpB+NWvhThVdhSA8JBMoEaaX6R2oOBPYrKOUh2EFhYSfvT6o3H1lpjZNopS1aLI+Pl8wZD1zRQxbiXS6UqHi4OjHn7f09+teE0dxTUlSgSBO+3kKFQPVZ4SSHzHUXsg0fr5zAp7iVTXjVejHk4ZjQZWqjTyxNJvEptDfUoQWWmy2VPd3EAEWSo1IbtSuRg8HOP2MWzveWh8ap3TdNcJPoPoEWj3OaRSc73bc7JJ7WxivGch6YgvLjcMcGCkCwj92iBmR0CS6QEGFYY02q3JGUtX/z6zproeZmC4MHrdA8xPi16mie+586Y7crCZyy7LgOd215LOKr+i25o3q2bwuKWhUnD7RxEnA/wlHwqUL5jRcag5g7/OTmtOGyhKbXVfroqPYqFyWSOJFSFrKYbyQnX
 8TzcgiNU
 ur+ZkK9pNtXTvBWxRztJE7+HNXCyxl1PYpspxId+2UOWPSMz2BuhUGRVRb3UUNZ+Xq3S52u4u/f8sBswQZfkNBSgMGlS0OcU2fsDPHXYE/mfl2XPDkdsJbkdXx3ACW5XhQqMQqeKMhEUCSSThyCZDzNaaynT7D33ajlLnZWK+LFeblFUCE0b35WBCIL604zexmYBi1PmAWu5FKcMOYyqERD/SNIycgpa/nzvYGzXYwoZ7LZp9OeRL7F3ebQ07I7yBUmt/rDNPm9GkRYHzRA3LnvC5E2mgsM6QHPWRfzFWJDHMk2CCXFgr03A4DcmPTN5oTRuSx+Ubcm19D0tltpkDHxKEpaGr5oQFs/1w9dgITOp+4kma+JidpkzsDk60+x8wRBUXNWFDDVaSG4eMgmdkLllxNACiBhdURtFLKwkd7FnmNwHkjYM6ETE1lEKwf+kElwbN+8ADIu19pJfcXAAR3/zbp2efg2//FWxTWAW7TJS/OLUzx18Lzy0EAFcY9eK6yTH/XU1j7NxxIN1BlBTp0CWlR8zipYG4zb4p8ACwyifewnpY/aeY39n0Mz2/RFxoaThaLmxAPQ/Y4+6qShvNc9LbZm3vMuF1R0kOT6esGWwjNicJbIxaA4hUCAZIlMmvj94HrqMbuvAD2hfs7duqps0RPHV6ozWesjVmDLmxgMhxM/Gql+Rzcpu7FmrOhF2Gk5OHWCSHopdxkuptruOjgPyNcsx4/34DJDTVkMIAI6hpKTVG5yxb7caG6krQVTjqpkPQws0vsI6IRd6CSNNBxPdnxOHROvuTtejmcdGEarMmEpwmX5paH4ZzfLiI8lBFdF2/dHGKMdp62y3CN8EmKAm2h3N4W+zg0+aJgRTE3f9v/1MCgy0qTjaTFRf3imuDJ1Sd0cjHoqzTcqY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] bpf: cgroup_bpf_struct_ops_attach_cgroup() omits link_idr ID
  allocation
- [Low] bpf: missing API documentation for
  cgroup_bpf_struct_ops_attach_cgroup()
- [Low] bpf: open-coded map check in
  cgroup_bpf_struct_ops_attach_cgroup()
--

commit e7d969d64f3a986ad0996c048177f6c5d3a7b5ca
Author: Ben Gardon <bgardon@google.com>

bpf, cgroup: add kernel-internal cgroup struct_ops attach helper

This commit extracts __cgroup_bpf_struct_ops_attach() from
cgroup_bpf_struct_ops_attach() and exports a kernel-internal helper
cgroup_bpf_struct_ops_attach_cgroup() to attach a cgroup struct_ops map
directly to a struct cgroup without a userspace cgroupfs file descriptor.

> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index dba22e99197d3..48e21e2cabe05 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c

[ ... ]

> @@ -3325,20 +3294,104 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map =
*map, const union bpf_attr *attr

[ ... ]

> +struct bpf_link *cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map,
> +						     struct cgroup *cgrp,
> +						     u32 flags)

[Severity: Low]
Should this newly exported BPF_INTERNAL helper have a kernel-doc comment
documenting its caller contract?

Callers need to know that it sleeps (GFP_KERNEL), takes cgroup_mutex and
cgroup_bpf_mutex via cgroup_bpf_lock_hierarchy(), requires a cgroup v2
default-hierarchy cgroup, takes references on map and cgrp, and returns a
bpf_link that must be released with bpf_link_put().

[ ... ]

> +	/*
> +	 * Unlike cgroup_bpf_struct_ops_attach() (which is only reached after
> +	 * bpf_struct_ops_link_create() validates the map), kernel callers
> +	 * invoke this helper directly.
> +	 */
> +	if (map->map_type !=3D BPF_MAP_TYPE_STRUCT_OPS ||
> +	    !bpf_struct_ops_map_cgroup_atype(map))
> +		return ERR_PTR(-EINVAL);

[Severity: Low]
Should this reuse bpf_struct_ops_valid_to_reg(map) instead of open-coding
the map_type check?

Both bpf_struct_ops_link_create() and cgroup_struct_ops_link_update() call
bpf_struct_ops_valid_to_reg() to also check BPF_F_LINK and
BPF_STRUCT_OPS_STATE_READY with the smp_load_acquire() barrier that pairs
with __bpf_struct_ops_map_update_elem().

[ ... ]

> +	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
> +		      &cgroup_struct_ops_link_ops, NULL, BPF_STRUCT_OPS);
> +
> +	cgroup_get(cgrp);
> +	err =3D __cgroup_bpf_struct_ops_attach(map, cgrp, flags, 0, 0, link);
> +	if (err) {
> +		kfree(link);
> +		return ERR_PTR(err);
> +	}
> +
> +	return &link->link;

[Severity: Medium]
Does attaching this link without allocating a link_idr ID leave link->id at
0 and hide the active attachment from userspace link APIs?

Because the link is never inserted into link_idr, BPF_LINK_GET_NEXT_ID,
BPF_LINK_GET_FD_BY_ID, and bpf_link iterators omit it even though
BPF_PROG_QUERY reports the attached map on the cgroup.

Userspace also cannot reference it as a BPF_F_BEFORE or BPF_F_AFTER anchor
with BPF_F_LINK | BPF_F_ID, since bpf_get_anchor_link() -> bpf_link_by_id()
rejects id 0 with -ENOENT.

Allocating and publishing a link_idr ID here (without requiring a userspace
fd) would keep the link visible and referenceable like other attached BPF
links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D8

