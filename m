Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4132B606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUG5BRd2
Received: by kanga.kvack.org (Postfix)
	id 9BB2B6B05B2; Tue,  8 Dec 2026 09:20:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9926E6B05B5; Tue,  8 Dec 2026 09:20:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 830BA6B05B2; Tue,  8 Dec 2026 09:20:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1DD406B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:20:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 027591A0AFC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:20:11 +0000 (UTC)
X-FDA: 85521025464.29.DC4003B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4AB714000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:20:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUG5BRd2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796739610;
	b=5TmIQsp3VwZ4sNJLdhE7AxdoL0Z9jPEI8nFpdVcuav0y9mVWFrVRipM+0adMqz1w3rmXCi
	Hja4WvTTNyXiKDSNnTQqn+Y37SFLMA7e3XyB7+hOw1rIgoTcER42rlJzV9XsJMeqrwfZSQ
	aA0lV1vMVQxiIU0SRp6JiPgqCK+7K7M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796739610;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZcttawugGEOlHzn9qZnTTK1DGJk1DyuUZYWlrVfDcU0=;
	b=z/uHAOQKDdXhmY7q4zSwAcWaWqu+nFPvS9Qa9zlUdO5bU3Zcm17CaBRh6i5K8b+ON65DNZ
	PAzuRfWbqJRGk7BJC1tU5P+tSAQXhAjVm29zl8tfAuBKGcKiV4r2SeOyP9w0RrQYrOfe2l
	F9TmwJXzATW03WKeetHIHDVLdFhgta8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cUG5BRd2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 829FB416AC;
	Tue,  8 Dec 2026 14:20:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550C61F0092B;
	Tue,  8 Dec 2026 14:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739609;
	bh=ZcttawugGEOlHzn9qZnTTK1DGJk1DyuUZYWlrVfDcU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cUG5BRd2OP1G1RBipTWMFh86hfkqgNtb0Tzdwvvk0Paxc/xXtfUD2szIfkprJumRS
	 2Jk5G+ZYaflXPWd7nO3IvY4Ib4EyTsvR3H9ix07TqBNcGnVIFClKWzig5PldjB2e0P
	 4y0bydXc+1lD6AC6BaEhFHF3YzEtKYsKAL8RWq8+az4y6ODqeNWbpXQ5+YRh2724Qq
	 aZBEghQGJ/88quj8oSfq5GZU6RQyCHGd1FkAEo5rSWUGvSlq1giquTavsU/YSKYFDa
	 TV054L3R5hIgotMDYBG1i2qodQbQaTXA0FwB/r3VHzxTBM5q6xs2IXzjAEF95JDC0N
	 th5v4ZXgJwxyA==
Message-ID: <sashiko-outbox-256731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Michal Hocko" <mhocko@kernel.org>,
 =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kuniyuki Iwashima" <kuniyu@google.com>, "Harry
 Yoo" <harry@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Maarten Lankhorst" <dev@lankhorst.se>, "Maxime
 Ripard" <mripard@kernel.org>, "Natalie Vock" <nat@pixelcluster.dev>, "Tejun
 Heo" <tj@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Balbir Singh" <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:20:07 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: bikcycsdh8n51ywrjmwu1foxwpfpj3id
X-Rspamd-Queue-Id: 4AB714000F
X-HE-Tag: 1796739610-919367
X-HE-Meta: U2FsdGVkX1/QVwkEp314QGAkserZCW38Ud0nuvzcXe381kqrfapVdFE49TPFk3EgPX5zUdkGVupSOnTWZq4biygHxmEPwfihVXBNSqJ2dAhkE4/6zO3CFnX3OoE7iWUndQjUnqnIwiZDfGZrdGIoo1etue+lsnwq/snYRR8gM/tG54idQd4d3GhGFGpnc/MivI113Uy6nsuuj4YmwgKjhpj+F+plaYVI/4MbFaIlD5EbHkMeHBWG/FNElU6fc2VFZaQEoGRoZuPjW0Lou6/ldAfs2A1t1n/HehOnxtc/sq9EHXuyO/2X8k/DjyqWCweiLIaI1rRep+YerM+Yq4G3tMP/2TOE6KnLkRSnLKqiXEnqDiFk0FsPgmrOWzhSIXjqV94TV7n9pxu8FcGhNg27IunTEfhSfEBgcAxQ7H+LROh0SEIgE73ibUkT7y1VnacRVpVZqI7SnDwkJ8CEY7Vy5HU8BGN8zOpblzjxED4/WZGy97HFdT3T2AsFabyiLoq5pdlaJ0DSo/zfJqF8w8Lgjs5T+4kSzYnbgfIiBTy/61Xayy+yTr6M42fqBIPBAQPY28fP70/6cznfduF3UjgyHWV9X0uij4HMdzyEch47MblIlYEK3hBywO2xTcaqsgJzfYICwz6tiZsAb+4qfZKYkGyV0qSlU5hiBZ7c7OmEAZnwGg0lenW1D/W4HXgRq1SYbvLaC+TGfZr/Iut0x5L4qpsMXcKyXUeTYGVbqzWfEg1lQJmbvZMxP86UXXIRLjy85iE/OpvdDJbeciI9q1hJyg26+9FG4+KMPE+vWN1iLfON1MSBNEV4U5LTon/b4Zzlx5g4rFowyZ55jNyiGIY1Tt4IPoKiL8yeaOmy8VxBPma0+X5sP596pN/OTvqtyG2JYhaQGD5X8dq1KKKDqOHH9ywZ7NQiCyDls3hgSU+2dVIpjvnFj6H33waYxT6QF+CCoP6TecvvZXdmkjBTKZS
 ecz87bTV
 ByMuqV5A/NXb0R/IRxGujasxhtp3QQip7oxkK5QzSxbBMaIlpvZcTQjqFIakX0XPfQ26QE3UEB7kb80/B2+HxiJTTJUCsZBYEyZziXcVOkJhRTtJf3fwBVlBTj5LDppCypyRMjVVjXBCecLZx9iloRMSD6rglpLP7xsor9XAa4s803LqZ0UIH20Vq2AfFTzX3VzEnNiS5hJ0BH3e4e8FwnuZ4rmipQ5LKS/YpUuDGGJ8ISrUvK1KA+MZLkfyAtbpQWoKKwfhZWnmDG2qhcrk2l5fnnqyv0MsJE9uTyb55/acvWcT7HSUhzR/Jhrq9zbZd/vN0uSIrnFm+aPy8pAhmirs4VN1q+xyTL/MCQ5v/UD7MCbSL87+B6oRoSocaVp7KnEo2bVAP+KZOJlLzoctrd1HKP9ymikxhhPDXDB3tjMB1dUvRn4MMamxgvb8E9wR/Z2s6y6qTseHJSZ5fYEEGeo3v2zMT57tgB3921DfmNwlyFmnyR7Qhbr4PP5iKGOAnSxGoPrvni7V1bw1OHJvfUANcJkOK0HC0teQ6DGvnQTcmhzDRLCN2gLQ/JJfg8Gz1KkX8EhYmItVX5dWWfQOVdSz74e4Zc9fIOGJno8QujVHPw4J4u2nbIBtlzloiHAa389i83L3qazSjXAMak69obYXlEuXsc3otJIWOU3XJkHkwY2Nz4Tzf1ZILdfUu5MMwUpA/06YX1CnJqDoj3shaMgcIsOLtInB8uv3e1+cKpn0NeACxeLkKm+zFp/txzNV07udW3xW99mPuT7fM3cJguThUmdFsZN/PiAT17j11VuAINl4279IPk81Se81QtTUsfpJtVuThnm04WiNLPqY4uCLWAxe8vLCywu8B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/memcontrol: unconditional xchg() dirties read-mostly
  page_counter line
- [Medium] mm: mem_cgroup_disable_stock() scans CPUs and drains stock
  filled in alloc
- [Low] mm/memcontrol: mem_cgroup_css_offline() inspects internal
  css.online_cnt
--

commit 863fa94553f6ebebea9015c313b75c575fb4770e
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/memcontrol: restrict memory stock to leaf cgroups on v2

This commit disables memory page_counter stock on cgroup v2 parents when
a child cgroup is onlined, scheduling per-CPU stock drains for the parent,
and re-enables stock when the parent's last child is offlined.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index a9f32e31369d5..ac7f67b535446 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2229,6 +2229,22 @@ static void schedule_stock_drain(struct page_count=
er_stock_pcp __percpu *stock,
>  		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
>  }
> =20
> +static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
> +{
> +	struct page_counter_stock_pcp __percpu *stock;
> +	int cpu, curcpu;
> +
> +	stock =3D xchg(&memcg->memory.stock, NULL);
> +	if (!stock)
> +		return;

[Severity: Medium]
Does this unconditional xchg() dirty the read-mostly cacheline of
struct page_counter even when stock is already NULL?

In struct page_counter, stock shares the read-mostly cacheline with max,
parent, min, low, and high.  mem_cgroup_css_online() calls this on
root_mem_cgroup and already-disabled parents, causing cross-CPU cacheline
invalidations on hot page_counter_try_charge() hierarchy walks.

Since mem_cgroup_css_online() and mem_cgroup_css_offline() are serialized
by cgroup_mutex, checking READ_ONCE(memcg->memory.stock) before clearing
it (and skipping root_mem_cgroup in mem_cgroup_css_online()) would avoid
dirtying that cacheline.

> +
> +	migrate_disable();
> +	curcpu =3D smp_processor_id();
> +	for_each_online_cpu(cpu)
> +		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
> +	migrate_enable();
> +}

[ ... ]

> @@ -4341,6 +4357,9 @@ static int mem_cgroup_css_online(struct cgroup_subs=
ys_state *css)
>  	 */
>  	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_=
objcg, GFP_KERNEL);
> =20
> +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
> +		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));

[Severity: Medium]
Is disabling parent's stock here in mem_cgroup_css_online() too late,
causing a self-inflicted local drain and an all-CPU scan under
cgroup_mutex?

Earlier in css_create(), mem_cgroup_css_alloc() sets active_memcg to
parent and allocates the child's GFP_KERNEL_ACCOUNT metadata while
parent->memory.stock is still enabled, batch-charging 64 pages and
inserting parent->memory into this CPU's memory_stock.

mem_cgroup_disable_stock() then scans every online CPU's memory_stock
cacheline under cgroup_mutex via page_counter_stock_flush_required() and
hits the slot just populated in alloc, invoking drain_local_stock() to
flush all 7 local slots including unrelated active workloads.

Because mem_cgroup_css_offline() re-enables stock when a parent drops
back to zero children, this repeats on every single-child restart cycle.
Disabling stock before mem_cgroup_alloc() and skipping the cross-CPU scan
when parent->memory usage is zero would avoid both.

[ ... ]

> @@ -4393,6 +4412,20 @@ static void mem_cgroup_css_offline(struct cgroup_s=
ubsys_state *css)
>  	drain_all_stock(memcg);
> =20
>  	mem_cgroup_private_id_kill(memcg);
> +
> +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
> +		struct mem_cgroup *parent =3D parent_mem_cgroup(memcg);
> +
> +		/*
> +		 * The parent's online_cnt counts itself and its children.
> +		 * Once the current css is offlined, a parent with an online_cnt
> +		 * of 2 will become a leaf again.
> +		 */
> +		if (parent && !css_is_dying(&parent->css) &&
> +		    atomic_read(&parent->css.online_cnt) =3D=3D 2 &&
> +		    !mem_cgroup_is_root(parent))
> +			WRITE_ONCE(parent->memory.stock, &memory_stock);
> +	}
>  }

[Severity: Low]
Should mem_cgroup_css_offline() reach into cgroup core's private
parent->css.online_cnt field and compare against the magic constant 2?

online_cnt is an internal cgroup-core counter not read by any other
controller.  Hardcoding =3D=3D 2 couples memcg to css_killed_work_fn()
running offline_css() before decrementing parent->online_cnt; if that
changes, leaf stock re-enabling will silently break.

Since mem_cgroup_css_online() and mem_cgroup_css_offline() are serialized
by cgroup_mutex, a cgroup-core helper or an online child counter in
struct mem_cgroup would avoid this coupling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141943.3506=
310-1-joshua.hahnjy@gmail.com?part=3D7

