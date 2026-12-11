Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD670606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGvECdhL
Received: by kanga.kvack.org (Postfix)
	id 95F7E6B05B3; Fri, 11 Dec 2026 13:19:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9371F6B05B4; Fri, 11 Dec 2026 13:19:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 874DF6B05B5; Fri, 11 Dec 2026 13:19:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 59E926B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:19:15 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CE25B80B4B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:19:14 +0000 (UTC)
X-FDA: 85532514228.17.621DB03
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 0C6244000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:19:12 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IGvECdhL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797013153;
	b=y/1I8t3S11Fvjxs3mY5sUFXSIB9uBf/1S/yQdtevG14f4BIuOgTWoz0Ghvqmq/5pRStp8h
	dl/YOokV6EksanPh81sEZguCy72xoYsca8drX1a8bxWEVNBi+uvrx8LWkBM9WvDUBkbl/b
	eAJJUG/lzVp71ANQc5FAwGRVg+uHTBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797013153;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fy3QlvOZlD1HFBDvCC2kAUBYFoe9tVKqfr3t3Ek54ec=;
	b=jGfNjE7AHF7FPc5PsN+7qE2D60sSMDW3gljTl/vXhRoK+32wybDe43bVTGq7cq915XfdAy
	KJdWfuPCZFyTx99gLE7VVmECMJUQdLRzepziADkl7bmrhFylDJbzLSKmg368nXg6aQJAws
	AoHM0KZPH5uK4RyZ+BJKMQ+fVLF59qU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IGvECdhL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3CC94623C6;
	Fri, 11 Dec 2026 18:19:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DAB1F01564;
	Fri, 11 Dec 2026 18:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013151;
	bh=Fy3QlvOZlD1HFBDvCC2kAUBYFoe9tVKqfr3t3Ek54ec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IGvECdhL9dkSIKKbS3c/dVuHDKcXMp9f2QNkv34fFhdo2kz0qwA59n5s3eZDxOG4D
	 dl6egbFpKOcA1fmlTVusCs2titmthuEz1D4rR+gHcEndOZit0Gxb89BxuXhEr6Sebw
	 I7AvvbXrZNwHCpV+4kmpCPL8mV9ehihuV6x0CSCgVYzZw6KNn5x1JCFVLxO4bKpWOd
	 7k2oUFYNqxTOtZ8aw2nG5jUQ0To5jXhYBpjLCZHGfGOxPSdG3gJdXvUMFQ18QVoCId
	 qLICZSP2ipJ3FH74Y12rsGyjAqnGNcOIbEVlGZwb1I3Kv2cLinrX80naTcVSgMhuKE
	 G9s2ZO8gbNJGA==
Message-ID: <sashiko-outbox-264267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/7] mm/memcontrol: restrict memory stock to leaf
 cgroups on v2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Michal Hocko" <mhocko@kernel.org>,
 =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kuniyuki Iwashima" <kuniyu@google.com>, "Harry
 Yoo" <harry@kernel.org>, "Chris Down" <chris@chrisdown.name>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Maarten
 Lankhorst" <dev@lankhorst.se>, "Maxime Ripard" <mripard@kernel.org>, "Natalie
 Vock" <nat@pixelcluster.dev>, "Tejun Heo" <tj@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Balbir
 Singh" <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261211163455.2088401-8-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
 <20261211163455.2088401-8-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:19:10 +0000
X-Stat-Signature: om1d68t89bz9fnii7rru8d4owcs5ce5a
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0C6244000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797013152-425928
X-HE-Meta: U2FsdGVkX1+OCe7UzPEAoc0+0UJ4QyxVvh9hjOLVgsZhdHLZle/IGdLViP9H0UgtbbkoeaUUhv5Oj4bdTis3S2zzHnvyUZsbap7i/dEE/aW3lBOdAodL68lPl3WF2VGrHcdZB/vagImAqPmKljKhjH72qaPjjJPn8NKb0KYNt7nWX197eJdIJO5nrDYK7pLUOFsBEFxdXwLNBWYwxmdaoJaAm5ZT75REbO5C7qiO2hhk2za6yCnBf8GloHhsQjNtOnJpV6BY6I2SPlG476W89rQ1x22uEW6a9wB0HeUFb5j4Q2/lzzITc1er3BbFE/B6BAcFVvipGLzMMZQUl5xj4PSRPgBDd9WJ3EUSM32gxOQesKYToVY/ZQfxtxv1REBxLFtABwiiZBJQh15e7NnD9gVn/GQp71MpbOEOn98A5p1qEXTu1XUEhm4ZFDjRUIqjXkZdEM1k8/PIVKi3Mg/7Ju5rBn5qJ01Q9GaI5qE4LpCdHjPsthRG4ZcXdCWA1EOv+gHR2PMRcVxjd1EGyLt/T1LAS1PL2BLGRWg/7pqnueqJYjY5jmwk3Df1fcjBrfEvyBG9G1Eqd5Ryd/3pb9FOJ5PerWUNrzCLNA0JSe82hx0fW0i2wTmInn07NOWBdzZ6XVP79rQTA+H7+ZKpveKeTVVorwEGTb3yD9KIo/51jfo/7VgyUrn47SjBy1Gxb7AfrdR7h04AFYK3lJnTCdjplC88ocfPH/2TJdh7sjf3rpQC9KAhblHLAwRDLzIrutd7OGqWMXcooYydKIt5HixsZHmc/hyGgzEST5nfCrrIcf2ikuVif+5Sp3JfCtk7jSPzqMzjHQggXzKCC1xn2tl3AGzhwI5DF4SP5drUqHOgfHgcQTTMVRJHjpYNi13LpfTwbuzV7kkSUqNajBZ6nDiG8EIXjsD0lIKtEg7lOmFFcWqkL0Hwq3JcosiLLVhAod3/6EydMT2p+ZDvpAJKQx2
 EFFPaIAt
 wmW829yu413JxsEXWAq2Zf6uODKQEejicfWeAA6/vsl48FV0f0v8JhfnWIXOEO9Sg2K4lApjbvpCHB/cTLTr/RQvMTImJm1zPRubIVG0iz+NLcYJeTZOMlYoOyWbsGRH3eaXzgScT/yJkj7JPaF4HujCLBg1Q3SQny0sEyAV3pgDmelBikVQh6I60egMzhMdkwpKOGqf+bROEYPgpdxdjA5JXuGrIVAMHDX+lQ5kMIehg5IJ4MOK/LUcKqzmsWK8epuxKwFNPRa/pcjNq0IW7Y1XWgh98jirR/yeC5DAA+Rn599U6tooIoDFG6w+f30aHduTyDChlGDWsT/tVQ0+FYVHDjrA7Us2Z8DXQDzBvNlZx9PlbSpbf0v3QvnHT2YUTVyZ59EGA5Y1+HCcy4o8X6HPZ7NUMCOt9nxIFjgzJaWL3RuE1BXTVcnvJ2Sca0EvY0AANMt8s2PJ9nYTN9E79kr7iS1SRbBf2Y5BNzosgOIkGVve15Yo+LVFvIHvNeiFLbIoluartAXoXj8vXhyAQovYy364z6hcGfW3csBHSN0qAyg0T57g5Vciv0oO1o43RUR0o+S/+xo5FanjLbfbDkz/HWw/lOcok1MLDU7LhyK+kOZMyciwt2n7oSuqJJsT2TZKpzjvx/mniEfhwyeZIe0YCk/SSjXWKxik3pvEfZ3FSrSzAHCd/BZyKDqiX7OZzA2bxM4Ncz6iCz1o4nUU4qIadYpKir0mnSSI4ZTR6GM2ys3RhJknkwirIfq10HjlkRdQpZlEc+/TTuUlpo/Ly0XDOLb/EZUTQ6sMr6XNWyrgZ1tUhUdnlTRp0k2uO8lBAJpsYXvxYbHKGtAuQNeht6+e3Kw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: mem_cgroup_disable_stock() removes uncharge batching for
  reparented objcgs
- [Medium] mm: mem_cgroup_disable_stock() scans CPUs and drains stock
  filled in alloc
--

commit 7c6b8b663aa8bc794746248dd0a5af3987b102aa
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/memcontrol: restrict memory stock to leaf cgroups on v2

This commit disables per-CPU memory stock on cgroup v2 parent memcgs when
a child comes online, draining existing per-CPU stock for that parent, and
re-enables it when the parent becomes a leaf again.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 5f05a268c7144..c2cc014e107bf 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2231,6 +2231,44 @@ static void schedule_stock_drain(struct page_count=
er_stock_pcp __percpu *stock,
>  		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
>  }
> =20
> +static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
> +{
> +	struct page_counter_stock_pcp __percpu *stock =3D memcg->memory.stock;
> +	int cpu, curcpu;
> +
> +	if (!stock)
> +		return;
> +
> +	WRITE_ONCE(memcg->memory.stock, NULL);
> +	migrate_disable();
> +	curcpu =3D smp_processor_id();
> +	for_each_online_cpu(cpu)
> +		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
> +	migrate_enable();
> +}

[Severity: Medium]
Does clearing memcg->memory.stock remove uncharge batching for reparented
obj_cgroups?

When a leaf cgroup goes offline under a parent with live siblings, its
obj_cgroups are reparented to the parent while parent->memory.stock stays
NULL.  As lingering slab objects are freed, __refill_obj_stock() flushes
to obj_cgroup_uncharge_pages() every 4 KiB.

With stock cleared, page_counter_refill_stock() falls back directly to
page_counter_uncharge() instead of batching ~33 pages.  Every 4 KiB flush
then runs atomic_long_sub_return() up to root_mem_cgroup->memory.usage,
amplifying cross-CPU cacheline contention for live sibling cgroups.

[ ... ]

> @@ -4350,6 +4388,9 @@ static int mem_cgroup_css_online(struct cgroup_subs=
ys_state *css)
>  	 */
>  	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_=
objcg, GFP_KERNEL);
> =20
> +	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
> +		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
> +
>  	return 0;

[Severity: Medium]
Can calling mem_cgroup_disable_stock() here trigger an avoidable all-CPU
scan under cgroup_mutex and evict unrelated stocks on every first child?

In css_create(), mem_cgroup_css_alloc() charges the new child's
GFP_KERNEL_ACCOUNT metadata to parent while parent->memory.stock is still
enabled.  That batch-charges 64 pages and inserts parent->memory into the
local CPU's memory_stock right before mem_cgroup_css_online() runs.

mem_cgroup_disable_stock() then walks for_each_online_cpu() under
cgroup_mutex, touching every CPU's memory_stock even for a previously
empty parent.  On the allocating CPU it always matches the slot just
filled and runs page_counter_drain_stock_fully(), flushing all 7 slots.

Because mem_cgroup_css_offline() re-enables stock when a parent becomes a
leaf again, this repeats on every single-child restart cycle and evicts
unrelated active leaf cgroups' stocks.  Skipping stock during
mem_cgroup_alloc() and draining only the disabled slot would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211163455.2088=
401-1-joshua.hahnjy@gmail.com?part=3D7

