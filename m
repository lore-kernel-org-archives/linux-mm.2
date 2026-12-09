Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CF3C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/CEGIaQ
Received: by kanga.kvack.org (Postfix)
	id 14C3C6B05B7; Wed,  9 Dec 2026 13:54:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FBAE6B05B9; Wed,  9 Dec 2026 13:54:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2CB06B05BA; Wed,  9 Dec 2026 13:54:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BE1B76B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:54:20 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 58EFB1C3C08
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:54:20 +0000 (UTC)
X-FDA: 85525345080.25.3205EAC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id B1CCF100008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:54:18 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="l/CEGIaQ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842458;
	b=kZQYRNE/w/TymFJKTvv0JBneSsGUDaNaqBiKfSceEQtCTy5OFj+82mmZ7o5wGPhWXuJxL/
	FLmYWSKAxl7Prcn7/SsuMA1CHDfFo/y7YzDlM9uxZo6DKX1Rw0kRrucn6+PoRGvd+A4iPj
	p4J4vJhNNdcMKxVCPnMpZO8ihlOWcg8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842458;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MuPDPoR3qnjuJo1LXTuti88SmNLPEcC3WFHqtLQPbOI=;
	b=u5ClP6Gc5UcMwNaD/ysEvi6sIwckTDxaHK6CQqw/+sWOevNhC/8wFLLrgAId5nbaxzCDc3
	tjH/xI2MWiq+CIzPFO0ZhbGHjDL/hXDmY3O6r3wMdPSq3qBgFYd1qk5ksb/Yw6wQY8xR3y
	i2J9CsUx0UxSt1ILUqfUfZ6VW++/+ew=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="l/CEGIaQ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 38B51611B4;
	Wed,  9 Dec 2026 18:54:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79CF91F0092B;
	Wed,  9 Dec 2026 18:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842457;
	bh=MuPDPoR3qnjuJo1LXTuti88SmNLPEcC3WFHqtLQPbOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l/CEGIaQq62QBQiYrh7rwc/h39PuS1VmBXcUbciQ+SW4BpbzxWbiUpVrn+qLT9+fL
	 Kjq1lLqGAySCZ36ge508h5kOdddo766z24VyO0FYnvvSoXKqrRPFL+4Ne9wBqU8Hfu
	 OOXZc+0J5bH5H8FLAwyHI04dSAoT1xxyZXydhHsTvmWQYZtMf8L51DRIAC1nodZXsB
	 s2XVOZht2qDC5bBmRLlGX5G0gnAIlVnmnZPHGTolD6F/4xr9reMYTjZTzFoWgFzTji
	 gl9F0d9u1RVgSGoCgoCKv+gmTjz642qR6WKK4H59Wg83f86hLSVYjE8jwkzc3/msMs
	 aB+Hr0KzVrhcg==
Message-ID: <sashiko-outbox-259394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 04/13] mm, bpf: introduce BPF OOM struct ops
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
In-Reply-To: <20261209183232.2129429-5-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-5-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:54:16 +0000
X-Stat-Signature: dkhqi5feqqtrpdh57fo38p4fzor1ce8e
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B1CCF100008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796842458-877726
X-HE-Meta: U2FsdGVkX18ER1lqAsHdsrKU/Me1k45EXijT4vOdjTBV8yM4gCXRaQ8GkEqxodzeANKFgwzotSxtoCkgc8lnt5tAv9xjz5EwVK5YlXf6jwGlNJp0FVVRKzvcY8cXE64cEZCpsAtEHY+VbmeqC4JTXRoyqJeKS8MblN8GSptiRRpfOZ+CjHKDloZ6+gR1CSlaRz3bcwaBZVBcE1p5xkICGiuwuDIkkfpTcgL8K7X4WjjBIQ12AdPXqDgMhw7AVRMffv0E+4UJGXTaWsEJZU7MOZ1DLyHcCUympqglh/h3vWBXk/bm6GpcG4hmywhyUtd91uCp82lOtc3eOq1W+8fjf59NTAtKhOpFE1J/bso5IH2Lj3lgR5MsfGS5qD0/oU7O++mSzaUBFeYqbSeTLQX9+IZtrRqUShfHm66LYz38s4pA2gyQDMkUKU3VkKVnwcg06zAfTOrOQlNI5JhBUplO/lN5Ml+LzRVwmos3TPA8LuWb33zL/qQVdXyL8cWGds4BPaaqFjDynUREPlqcSCNDZ0x/+ocaefihTQ0dA9jGxfShTu+TV1DdYkZ33uEgLIeCFI8qvMTTqX4NQ/+fy3VlbSXEhRMAwOTTB+S3m7Oi2uKFb4Pm0F2SYPOX/mpCPOB7NJohOhvnAaiqdPdySMLFH+ZzepsI0zfjCvg+RbA6PNvn9foPqbeVZDYV+FWnC7Wq+38bXGEWS1orCwp913Xga4POHopQaF5yTWW67wmkjX3jypMV5W5fDHGMfGwxmSU3UIOkCNchO6Q0O/nrDH2RTEjSB5M+okPrQAiRpmnFHarxjaNdSeoF/DbYugz8MpUE5V7a0nkd1ghB8f9JhcByMFHydxe0vpawQNXc9YDKaPHkiNOB/+tGal2AZaw4HMfpG07TKt5EaEcxP+Du4MOh2cHsYhvGtKPEBfjSsHbOYK5UPyFmgg0YmpzG4aB/8ytnxKiW9ZI3azvqZnq6nKD
 7GzWhNUm
 zr/d64hWVi6KXJ+u70mS9sDBHi5/s6RLqgMSOqNwor9xgO+X+TwonCPuz/n2i0S0W1SH7yP8pQTczX2PMNelHtS5bgliMOlsQxtSdsUxqKgOh0+BaXPCM422/RD9xn1Q8XJOZ40goAetQU+1WxXcJgxbr8GEEAWosD2cCcYn45xKeePMcLJ7RpPZWY6LejCCXQdrgxDksgil6hkee90Hst120dclleIdck/B6zsYOr8/9/EPSHoDqI4HvhwXU9qObVjDL/SwDV+LyjtYlygveeNRsnt8p+qBDnIEKEhY0YW47sLnmp0lsALgnx/qblgk+NlYQfwHTZnXI39E88o7LqfbngieASiWlxr0HNu2Q+7crgfKpsfx4aOvCglQPFFWME4gfjQKsX0DYxHs+ChyUeYxIx90GoRvqKWWkCeROGSQ0ZSN8hQ7hgOYEun8iB8ONvpqyHD/3K0tiJ2urS5ajBWSpWT+cSXUG7SGRrwxeRnZ3H4VJH8324UzzNqn1L0jk592y3Te3syKYnhdP7n4ri9FKSO8rGSV9pr13wlHMlIAxn0BcA/KW+0t4bfsXxXoRG7sJ0CZyKJkffNv5GwB/HKTSdHqdee9w5NJpnu0rF9A4857XozYfi+k6tttPEqVvoZXyJOpwtH+2LRC5xZlxvmdCewgwY9ue24yxTSglFB+gIBasigAvYxLU2mrBjENffc7NKAEkZXxw+PSHFnbrKOzhum+qycFtZujS0Tl9Fwv2vyKkVQJinWkapnsNfkEmcN8uXreBEytw14PkkysvUJbJG9aXFCqdaDQ6h8njv/tEJvz/CbXK0oK4PS44HBtUjbYnQUD1P8n5o4Fzxeb0acQ64A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm, bpf: UAF of v1 cgroup_root in bpf_oom_cgroup() on global
  OOM
- [Low] mm, bpf: include/linux/bpf_oom.h missing linux/types.h for bool
  and false
--

commit 65dc88b2443c6786f1af71fb08e3d020d40c81f1
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce BPF OOM struct ops

This commit introduces the bpf_oom_ops cgroup struct_ops interface
(CGROUP_OOM_OPS) for custom BPF-based OOM policies, invoked from
out_of_memory() before the in-kernel OOM selector unless triggered by
SysRq.

> diff --git a/include/linux/bpf_oom.h b/include/linux/bpf_oom.h
> new file mode 100644
> index 0000000000000..23e3131a12be8
> --- /dev/null
> +++ b/include/linux/bpf_oom.h
> @@ -0,0 +1,44 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#ifndef __BPF_OOM_H
> +#define __BPF_OOM_H
> +
> +struct cgroup;
> +struct oom_control;

[ ... ]

> +#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
> +bool bpf_handle_oom(struct oom_control *oc);
> +#else
> +static inline bool bpf_handle_oom(struct oom_control *oc)
> +{
> +	return false;
> +}
> +#endif
> +
> +#endif /* __BPF_OOM_H */

[Severity: Low]
Should this header include <linux/types.h> for bool and false?  Without
it, standalone compilation via make HEADER_CHECK=3Dinclude/linux/bpf_oom.h
headercheck (or including linux/bpf_oom.h before linux/types.h) fails
with unknown type name bool.

[ ... ]

> diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
> new file mode 100644
> index 0000000000000..94601dedc7b20
> --- /dev/null
> +++ b/mm/bpf_oom.c

[ ... ]

> +static struct cgroup *bpf_oom_cgroup(struct mem_cgroup *memcg)
> +{
> +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && !mem_cgroup_disabled())=
 {
> +		struct cgroup *cgrp;
> +
> +		memcg =3D memcg ?: root_mem_cgroup;
> +		cgrp =3D READ_ONCE(memcg->css.cgroup);
> +		if (cgrp->root =3D=3D &cgrp_dfl_root)
> +			return cgrp;
> +	}
> +
> +	/*
> +	 * Fall back to the cgroup v2 root when memory cgroups are disabled or
> +	 * mounted on cgroup v1 (cgroup BPF only attaches to the v2 hierarchy).
> +	 */
> +	return &cgrp_dfl_root.cgrp;
> +}
> +
> +/**
> + * bpf_handle_oom() - Invoke attached cgroup BPF OOM policies
> + * @oc: OOM control structure describing the OOM event
> + *
> + * Return: true if a BPF policy handled the OOM, false to fall back to t=
he
> + * in-kernel OOM handler.
> + */
> +bool bpf_handle_oom(struct oom_control *oc)
> +{
> +	const struct bpf_prog_array_item *item;
> +	struct bpf_oom_ops *bpf_oom_ops;
> +	struct cgroup *cgrp;
> +	int ret =3D 0;
> +
> +	lockdep_assert_held(&oom_lock);
> +
> +	if (!cgroup_bpf_enabled(CGROUP_OOM_OPS))
> +		return false;
> +
> +	cgrp =3D bpf_oom_cgroup(oc->memcg);
> +
> +	bpf_cgroup_struct_ops_lock_sleepable();

[Severity: Medium]
Can bpf_oom_cgroup() dereference a freed v1 cgroup_root on a global OOM?

bpf_handle_oom() calls bpf_oom_cgroup(oc->memcg) while holding only
oom_lock, outside rcu_read_lock(), cgroup_mutex, and css_set_lock.  When
oc->memcg is NULL, bpf_oom_cgroup() substitutes root_mem_cgroup, loads
root_mem_cgroup->css.cgroup, and dereferences cgrp->root.

When a cgroup v1 memory hierarchy is mounted, rebind_subsystems() points
root_mem_cgroup->css.cgroup to the dynamically allocated v1 cgroup_root
before disabling cgroup_subsys_on_dfl_key.  If that v1 hierarchy is then
unmounted, cgroup_free_root() frees it with kfree_rcu(), which does not
wait for bpf_oom_cgroup():

CPU0                              CPU1
bpf_handle_oom(oc) /* !oc->memcg */
  bpf_oom_cgroup(NULL)
    cgroup_subsys_on_dfl() -> true
                                  mount cgroup v1 memory
                                    rebind_subsystems()
                                      css->cgroup =3D &v1_root->cgrp
    cgrp =3D READ_ONCE(...)
    <preempted>
                                      static_branch_disable(...)
                                  umount cgroup v1 memory
                                    cgroup_destroy_root()
                                      cgroup_free_root(v1_root)
                                        kfree_rcu(v1_root, rcu)
                                  <RCU grace period frees v1_root>
    if (cgrp->root =3D=3D ...)  <-- use-after-free

This causes a use-after-free read of cgrp->root on the freed v1
cgroup_root.  When !memcg or mem_cgroup_is_root(memcg), returning
&cgrp_dfl_root.cgrp directly avoids reading the mutable
root_mem_cgroup->css.cgroup pointer altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D4

