Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26C1D606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXGtk5AP
Received: by kanga.kvack.org (Postfix)
	id 25B476B05B0; Fri, 11 Dec 2026 12:09:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20B6E6B05B1; Fri, 11 Dec 2026 12:09:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FC0B6B05B2; Fri, 11 Dec 2026 12:09:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CEAE76B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:09:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 629CC1C28B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:09:07 +0000 (UTC)
X-FDA: 85532337534.17.1000606
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 77284A001B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:09:05 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gXGtk5AP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797008945;
	b=5BnqOR70XgDrgc9OfMBkeSAl4/Ib9wmhl69EyqknPPNgk7FKwnyvkkM9ImN4SrS0GnWk16
	uogvblxIdggjvzYN0xq90BQH6grr5rrMh6SBIOljPIX7jWKwRqCoxW78LYcUa2e54azww0
	bHQvXmBmu0rGzxyYAfR2DZoeBPrAvaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797008945;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iEC/egP/gLK/QlptinaNIknhE1gwQ+JM/8kKwfIubHM=;
	b=OIw4Enb75Y2HtR2ufxRc1skvq/Yd1YM1vUKJGG0Bdn1KjWCgOEdG/ZrjOFtuUY6SYbcFFv
	Ov5CjO5Ss6UYcHLboeKEYX+VJ1MWsGQOczfk2FzcdTATCJkEWM+o7dRViqqwFR7muLrjhi
	amog6+h2tnUaN5kOFRzwXyRj4HsY1l4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gXGtk5AP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79EF346840;
	Fri, 11 Dec 2026 17:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76121F01562;
	Fri, 11 Dec 2026 17:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008944;
	bh=iEC/egP/gLK/QlptinaNIknhE1gwQ+JM/8kKwfIubHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXGtk5APsiiBaBmC/nHm/McVj1k8pZ5LLLoUo237eRNn6P2XZGdAblXq3Q2PEg5kE
	 GlzgFSfNBffVJhSYTlwJSM1O7Oc7OG+uCQpukwOYy2EAVFroCP983eqCVyc4VHcV4i
	 OggUr3eKrkqQYwfXivTWBF1nh2lTZOZKyXtIuFWjgk0u9ITJjA6PiRU06z1YtfonSj
	 u2eP99RX1rqedEKHX7w+LPnuHJBoe7Cvguj6uwnNE8F9AEQtl1bpN4kxgCD5Eovm3s
	 DsGb+J3DA2RyNZkX8LZfuJafrIcpGt9dL6P1NeqjWvi/eJb3LkM0lubrPSexLRxRKA
	 Jvx28XfBKx3EA==
Message-ID: <sashiko-outbox-264067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 50/65] mm/shrinker: skip global non-NUMA-aware
 shrinkers on private nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-50-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-50-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:09:00 +0000
X-Stat-Signature: 6jxono3n9mf6qh5h35x8ciesy61o38ao
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 77284A001B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797008945-957330
X-HE-Meta: U2FsdGVkX18VKnm9aMcviUiEPg1/fhbUFRM78hZ/3GygCeJJVPqsPSOOtEfd32HFskR/QqDHzkIUIJt9Bb6ovH30cE79yPrxuWyWHzsu2SSDWYWrHAUHIW5C2qy2liquunRK/eyJ5xOEti4kt+tE+LfddAN9SmqLQ8Figx7wtW51XNqzTGsElHhsrtUObOFiPxhwUOqZ+3qgfs8tm2SKHHTD5NS6i9FdvJ/m4kW3zyfCM74IWjDAvAOdh5n6rfNa0nGZmT4qFd9WmGv5XsgknV3tln+5iA0MzmWBKhcXncmuFNdIltk64BKSLV8eSH4PWp1V66S6hQcg9owfdql+ClQbVwD+wxmeHuiS0jNGekTJ9giH5O52TmkLYcR4GnncSP0lJSi/CJkVEncWC5ASiPsJ1v3BsBbdOFx7ds4E6zdBkD/0ZpJ1CNzSxbTmjDpKG20uP/l1ZHk3+5S7jCxaoiKjzMrdV+STSFt09M7QJko3lTLj+qb5dI0yEzeEhU+AES99cyzlSYPBfIyrvVn2dnYv+C9BK3tojTZaNHm15BXKhZXzrX1speM2wRlmTU9Mmy3OIjjHTPThu5kt28kpRDS07y3zHE6Wv7/ARb50j/tpYNCvYUhPXbX7JepV1U7qlj6BCjDKElaZSwK7ByAtOb8gJqEqSpxSUAs5zSf7SOs/fYSKLA7htrI2pgT3EvAhlR+wLL5ZKzyYmw0e5e/L+B+05OJTZhSfYv71a5eEb9NA19A/ZHI2n7opDmEvhxOVQNvd6LNEUfh0j3HQ147b0XR2nwiodj6IiEcS7WOgGOmiBDuTBAz/G0w9UY/dPyOL7ZWSBAL2KeX/7UpFj+Q/qFVgLk51QbB29yyTKtgogSMaU+iNPa2JTNg/LEQdrPyx0Ns7X2JoEAGnfZbL65XdRJWA56fkVpQTpMO+eABR1t1+XaJpzgNg+OIspB95k6Dfy+djag7IhJVR8X3LcQ2
 cbnm5Z4f
 us4hWyxqahT5tubJtnafJjuoEfAfgeBFAIPW8ZjxEW5e9IX1MDUbIFjKbb5sSDPh54GQWJTEkUXTYE3DMxGxzuJnxDC/J/9SUjWY1BCn5FX9Ep4+vzm19JKc7v6j59GuHI2M6O/3RyfXBawIcNR22ZdO53Yse1wzOUGJs3oaFkFUeZ9azf/0A+7wx4Gd2EKLc/wn7MQ2AU2zMOlOS8KrleqEVCb3znalznzSiAwzLfpn8ltTkggoCy9LBp203XwVMQS2Fx62GPyZBMo4DKi4nFAP0G2xCLg0eyVbSZJBWuqzWRY70Sgsb2TD1mwNv1MzmiWC3zGg6el+AJZOE0zK5kygJ5dwguCJPzibmuXbXmuUu0AeP6hoiCsT0QfbJtSqQdd862b4ZNZp2fPtuoGoTK/wz1K6As1lArI1Ubla1LoHx3gMtTCeL0COnCKfricaFfgrnkdJtYDdLre74ZkYjfH7FDeSv/gpClQ2t2bWZOcX9kD7bjLiMbDOwzeX0LrF4f4Bj1kTVJaXLYrVR8XwEb1imIwYUd3X0YvRfNZRZnPYFbcrJltby6YEf2MFEoBRHIgSuZsYSmhK8hnpQ6g5egJ4gQXec0AJqnDlYUgHh5cqHXcHBXujL89k+0kwNz0ETPqZa05E3XzuKUOHJib7vmdBJZie1FMvQTjfOFjxsi7bV6bfX+NOUXlAdZjWmsaQ10ErmQXTYo4jZ2h0O3KVeA+Nt35cmHI96jnU7qKFdN1W3QCq5vCvNJ0hp4pE8CuX3ErJG0oMP3P2MExUmY2oxZ/CcAdV0F8SBruLBlGgNS4R8uslCTbC8+KoJCx0pCyyH/BBjOLBwsiwxqWhFTZVg8pfXyTMve758TUl69szkxGlUnVy3LHrBc/ZXk3HKjBgjfo8X
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: shrink_slab() still runs non-NUMA XFS/Btrfs superblock
  cache shrinkers
- [Low] mm/shrinker: data race reading shrinker->flags before
  shrinker_try_get()
--

commit a043dd042654feefe5a8440cd522ad1757c0df05
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/shrinker: skip global non-NUMA-aware shrinkers on private nodes

This commit skips shrinkers without SHRINKER_NUMA_AWARE during the global
shrink_slab() walk when reclaiming on a node that is not in N_MEMORY_COMMON.

> diff --git a/mm/shrinker.c b/mm/shrinker.c
> index 4fbdade6d2f6d..aa1377be999e0 100644
> --- a/mm/shrinker.c
> +++ b/mm/shrinker.c
> @@ -633,6 +633,7 @@ static unsigned long shrink_slab_memcg(gfp_t gfp_mask=
, int nid,
>  unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *me=
mcg,
>  			  int priority)
>  {
> +	bool common_node =3D node_state(nid, N_MEMORY_COMMON);
>  	unsigned long ret, freed =3D 0;
>  	struct shrinker *shrinker;
> =20
> @@ -675,6 +676,9 @@ unsigned long shrink_slab(gfp_t gfp_mask, int nid, st=
ruct mem_cgroup *memcg,
>  			.memcg =3D memcg,
>  		};
> =20
> +		if (!common_node && !(shrinker->flags & SHRINKER_NUMA_AWARE))
> +			continue;
> +
>  		if (!shrinker_try_get(shrinker))
>  			continue;

[Severity: Medium]
Does filtering only on SHRINKER_NUMA_AWARE still allow non-NUMA filesystem
caches such as XFS and Btrfs to be reclaimed from a private node?

alloc_super() sets SHRINKER_NUMA_AWARE on every superblock shrinker.
Although s_dentry_lru and s_inode_lru are empty on private nodes,
super_cache_count() and super_cache_scan() also invoke
sb->s_op->nr_cached_objects() and sb->s_op->free_cached_objects().

xfs_fs_nr_cached_objects() and btrfs_nr_cached_objects() ignore sc->nid and
report global objects on common nodes.  Private-node reclaim then evicts
common-node XFS inodes and Btrfs extent maps, pushes the XFS AIL via
xfs_ail_push_all(), and builds nr_deferred debt while freeing no local page=
s.

Checking node_state(sc->nid, N_MEMORY_COMMON) in xfs_fs_nr_cached_objects()
and btrfs_nr_cached_objects() would avoid thrashing common-node caches while
leaving shmem's NUMA-aware superblock shrinker active.

[Severity: Low]
Can reading shrinker->flags before shrinker_try_get() cause a data race with
shrinker_register() and shrinker_free()?

CPU0                                    CPU1
shrinker_register()                     shrink_slab()
  list_add_tail_rcu(&shrinker->list)      rcu_read_lock()
                                          list_for_each_entry_rcu(...)
  shrinker->flags |=3D SHRINKER_REGISTERED
                                            shrinker->flags  <-- data race

shrinker_free() similarly clears SHRINKER_REGISTERED after list_del_rcu()
and before call_rcu() waits for an RCU grace period.  Because all previous
reclaim-path reads of shrinker->flags ran after shrinker_try_get() succeede=
d,
they were serialized with both writers.

Although SHRINKER_NUMA_AWARE is immutable and writers only toggle
SHRINKER_REGISTERED, this unmarked load triggers KCSAN warnings.  Checking
after shrinker_try_get() (putting the reference when skipped) or using
READ_ONCE()/WRITE_ONCE() on shrinker->flags would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D50

