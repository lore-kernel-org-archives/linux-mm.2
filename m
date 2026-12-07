Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6016B606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFsizHRX
Received: by kanga.kvack.org (Postfix)
	id B11D36B05B8; Sun,  6 Dec 2026 23:58:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC1996B05B9; Sun,  6 Dec 2026 23:58:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DD086B05BE; Sun,  6 Dec 2026 23:58:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 64ED86B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:58:36 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ECCF3A853F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:58:35 +0000 (UTC)
X-FDA: 85515981390.13.4DDB969
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6534F1C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:58:34 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nFsizHRX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796619514;
	b=EVSJKbzsDHBCRnktz7bgZHCMGyI9dP9iJDNLLF/6YUDH8YciV8KVdMW++4frvkLHD7239T
	xu7bvvYm34yeUqBfT8B6Jk+5PcK7mN7cdYD0KJyoU3FE2X5r5XH9iGcR1IlzTqXnV/yBn8
	lZ3dgpjZ5chPvHZ02I2+QQhYitobE/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796619514;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZovWTAnw/0swux4lDS2RyuNbQ1/AXA33nDEITs8lV30=;
	b=7hHU5S45wDyG6Hh2KR7F5koKJVTc7cSN8dzUXj8CcWyZ/tzACvBqM9w1olfQ/xkADRmMRq
	clIzlXv7OTqhnnEMtmgReQD0GJbHSOrbpmP1YG81jIAT3KEbqaHBS5hEPyrIhrTz5xlbyK
	S5gGBObuQHc6a2nfB5UTmyCJtRw66rA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nFsizHRX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D29C260DB6;
	Mon,  7 Dec 2026 04:58:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58941F00A12;
	Mon,  7 Dec 2026 04:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619513;
	bh=ZovWTAnw/0swux4lDS2RyuNbQ1/AXA33nDEITs8lV30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nFsizHRXKAL5MIAFLH+STWXDDuivnvRxI+QydUHmYGucoSPOMf0cRq6kN3MWN8n5A
	 DwEvv3em0KqDozh8GpFy93eWLXbqPctcE/aZ4sL6hKePfqjdCQM5uUlSgRTt0YUTF0
	 q2sbN7QdSZcdxnyhTH0mN2GJ7FVZwGb3wet7Hqh3Zj0KdB/R6Ypv/bUGb0SIzK5KDX
	 JaIAepBPAdM/4yrS5UM3+i9nnXkNOJKe4ViSMzomzNUfL3t8RNzjmrNQGfj+n9M/MN
	 /iCYDHRFfqc0+O/N412JU9+CWwKWoXD1mLvEjCt4hc2ineJ8DvIbfyFdmT0emJJOaI
	 ww3aEn1Yv6lAw==
Message-ID: <sashiko-outbox-253315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting
 even when MGLRU is turned off
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SGFycnkgWW9vIChNZXRhKQ==?= <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:58:32 +0000
X-Stat-Signature: y9bq8dzydjq7187abymzw3xutdimj9hu
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6534F1C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796619514-745802
X-HE-Meta: U2FsdGVkX18SnuiUuTYJVf1TA6Z01jUZ7YcHZioCSmtMTUOF4NL7xUDHnZmAEo5qMdoMDceQRtzEDnlqzbRyTglioX18EC1ZOWwi1loyxlHnk/bOogrO5B+yPEUaneEFPfp1SzaJJFi+4CNbg7F4e/vAAoexf59IM/vJOp54S7PT22KBfQdAIu5Qo8il7svzE8VNvYqdd4zJPMDJljc3ymNYEIWJqRtxVGQ/SbvbpAzL8YPZQg60l3lnAGXLQUdN7YYRHUTw6y7zYQtzVYOOnh7gtvyseKmNEMRAWbCjIOrTqkblkDkDMQSKbpgBdUCBl7uQMzLPSf5pYDcxzGzqkGz4mefL1PQsTqzg39XYC9ytojC3jfZolVeYAiWE6iSntw8SPNBVMLx6cXh2aE0XIRh+RnRqlm2TOlVNGP9fpEoDcobTYJXB7qs7eIXulH3tLhp0e5sSG45Y6VgU02KX8LJ9QeaZkr4GfH/uQP0mHvjAtrixUZLx+Ak0GDy7sBc0cHs3Y4NYOblhGhfW4nJLQGLWw9wcCxYPT15cfMvgATIsYKCEo/CryjYlR/bvz5y6M2qeyhfdlPf237mGpj+JXhL81F7sXCbdX2TXfVZHDgLG8TdD4IwyfCttRqBmYOdn5huEzMPqInunk/ZPdmM6gd3+gEh8uy5zKkeMk6YXGG2XLn0rtd4SZC7bDk8poBbSyiGmjV+gLemlDlx46EvvfzDt6bInmUjUrWCIPNf5Uf9ZVJ8Ojs3GdwneTTFH/rZf0uvE8MRPffu35zZPCu80g43o+eGiYPbMvewKLWQGX8mNpJwcj5t5zglU7e3+Fxe+2izE8SnH6JOPN2mH7ngJvprbBVd/GXhLbu8KTnaaiMzVi5Yr6DFQIOjo1WNNNqVNfrqbein8rlvtOx1JxXD8SAT6SrUNSdecDiQHe1LFQcZIWwirr99ItBmnLlJM23Ja5m/fz4KAWQyK+p1YUmI
 9SHJEkwN
 Xkoo1HtOz+xQ0WSPGoPUtC6cCvWsSQNNJOjTjjqXtnz3yHpRw6Ssjqq4oShPiGgRtjTbhGwtcVvh4RjVd5iLbGrozukbnUsAwF3SlDFYIKAvreSzci2I1vqvN6KXxasC/yMzhl9bONQiXsobUSm1UNfprAZnyZMds/QPw+tDqnYo4+Ku98LX0cVSNOeZvsgrLQYbqryf3fthypmD1fVBKvPzudoGgWDdh16K2OZrhcr2R1vcXA/02ixexYqb3dEs+Zo0Ko31mU/WR5fBy/F606fDG6vBB1MbXuqZT8IqBH+G7oCXUB71yY2pYM46UcIEfiW+5VFyoczt6kM4dBZ8WshfMzDoL7HkWPLmIFYSaqpkMzipKCsnZgjLG/NHlHfwJbD1QOaDgfeuLNIkmx8ePkZhJ9k7u6+1OYs/wCLJVD/oIQWq/F+JmdNCI1lpVAPhfs+JNrvij+aynI9JuJDzzSaf8pev3rH7Rp1yYszFYIggtAPwD2BOF0D2ClvJH79I4ww4+/bC40Yrbzg39Q+XmyTyPkPI36cRw5YemlehW/qWs+Y/EwDcRXVotwyV0pnfZexXRNeehHI9xqs1vQPlVX5x1wWUIEtR+33Fkzy07bEr7icS5fS3yv4kBwCo/why4Chzao1yhP7Ij/YuLiFweJBSClah4Rmwd8U6REwpsYX0IixK232RP6HeVfV3sZY54Cp6dKVz8sC5kKjYQmOXMGOXd6pEf4R9AKcdQbT95PwQz43wZvZayjzDzupfHdBHCUpajYNNIO+rueSFXo3sdUTT4k3UDKCHBYEgDSTtYHZ/73qrXyBTwDXpAguI4LvbVTB94F4DTi4GHYrtomZhPo/HmYWtkL88tgZ0CGoxuSfdLh/Syh1YMzdhVCWL0tnqohYTJz3DRv+JDHrFLFgK2b9W+wA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: lru_gen_reparent_size() skips offlined zones with stale
  nr_pages
- [Medium] mm: missing zero check in __lru_gen_reparent_size() causes
  redundant work
--

commit f03b2de996c1725142bb815d684367aa14c6cf93
Author: Harry Yoo (Meta) <harry@kernel.org>

mm: memcg: move nr_pages on reparenting even when MGLRU is turned off

This commit splits __lru_gen_reparent_memcg() into
__lru_gen_reparent_folios() and __lru_gen_reparent_size(), and calls a new
lru_gen_reparent_size() helper during memcg reparenting even when MGLRU is
disabled at runtime.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb305690..63bdf6900affb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, i=
nt nid)
>  	}
>  }
> =20
> +static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct =
lruvec *parent_lruvec,
> +				    int zone, int type)
> +{
> +	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> +	enum lru_list lru =3D type * LRU_INACTIVE_FILE;
> +	int gen;
> +
> +	child_lrugen =3D &child_lruvec->lrugen;
> +	parent_lrugen =3D &parent_lruvec->lrugen;
> +
> +	for (gen =3D 0; gen < MAX_NR_GENS; gen++) {
> +		long nr_pages =3D child_lrugen->nr_pages[gen][type][zone];
> +		int child_lru_active =3D lru_gen_is_active(child_lruvec, gen) ? LRU_AC=
TIVE : 0;
> +		int parent_lru_active =3D lru_gen_is_active(parent_lruvec, gen) ? LRU_=
ACTIVE : 0;
> +
> +		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
> +		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
> +			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> +
> +		if (lru_gen_is_active(child_lruvec, gen) !=3D lru_gen_is_active(parent=
_lruvec, gen)) {
> +			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pag=
es);
> +			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pa=
ges);
> +		}
> +	}
> +}

[Severity: Medium]
Should __lru_gen_reparent_size() skip entries where nr_pages is zero?

Because memcg_reparent_objcgs() now calls lru_gen_reparent_size() on every
memcg offline with MGLRU disabled, nr_pages is almost always zero.  Without
an early if (!nr_pages) continue check, this loop unconditionally writes
child and shared parent lrugen->nr_pages[] cachelines while holding the
global IRQ-disabled objcg_lock and both lruvec locks.

If MGLRU was enabled earlier and then turned off, parent_lruvec->lrugen.max=
_seq
has advanced while new children still start at MIN_NR_GENS + 1 in
lru_gen_init_lruvec().  Whenever their active generations differ, this also
runs pairs of zero-delta __update_lru_size() calls (including
mod_memcg_lruvec_state() RCU ancestor walks and rstat updates) on every
subsequent child offline.

[ ... ]

> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *=
parent, int nid)
> +{
> +	struct lruvec *child_lruvec, *parent_lruvec;
> +	int type, zid;
> +	struct zone *zone;
> =20
> -		if (lru_gen_is_active(child_lruvec, gen) !=3D lru_gen_is_active(parent=
_lruvec, gen)) {
> -			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pag=
es);
> -			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pa=
ges);
> -		}
> -	}
> +	child_lruvec =3D mem_cgroup_lruvec(memcg, NODE_DATA(nid));
> +	parent_lruvec =3D mem_cgroup_lruvec(parent, NODE_DATA(nid));
> +
> +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +		for (type =3D 0; type < ANON_AND_FILE; type++)
> +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
>  }
> =20
>  void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup =
*parent, int nid)
> @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *mem=
cg, struct mem_cgroup *parent,
>  	child_lruvec =3D get_lruvec(memcg, nid);
>  	parent_lruvec =3D get_lruvec(parent, nid);
> =20
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> -		for (type =3D 0; type < ANON_AND_FILE; type++)
> -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1=
) {
> +		for (type =3D 0; type < ANON_AND_FILE; type++) {
> +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> +		}
> +	}

[Severity: Medium]
Can for_each_managed_zone_pgdat() skip an offlined zone that still has
non-zero deltas in child_lrugen->nr_pages[]?

offline_pages() drops zone->managed_pages to zero via
adjust_managed_page_count() without serializing against cgroup_mutex or
lru_lock, so managed_zone(zone) can become false before reparenting runs:

CPU0                                  CPU1
walk_update_folio(F in zone Z)
  folio gen: old_gen -> new_gen
child C marked CSS_DYING
reset_batch_size()
  applies -nr/+nr to parent P
MGLRU disabled -> drain_evictable()
  lru_gen_del_folio(F)
    child[new_gen][Z] -=3D nr
                                      offline_pages(zone Z)
                                        adjust_managed_page_count()
                                          zone->managed_pages =3D 0
mem_cgroup_css_offline(C)
  lru_gen_reparent_size(C, P, nid)
    for_each_managed_zone_pgdat()
      skips zone Z                    <-- stale +nr/-nr left on C and P
mem_cgroup_css_free(C)
  lru_gen_exit_memcg()                <-- VM_WARN_ON_ONCE()

lru_gen_reparent_memcg() shares the same for_each_managed_zone_pgdat()
filter when MGLRU stays enabled and offline_pages() migrates F out of Z.
Because lru_gen_exit_memcg() checks nr_pages[] across all MAX_NR_ZONES,
skipping Z leaves parent P's stats permanently skewed and still fires the
VM_WARN_ON_ONCE() on child teardown.

Iterating 0 .. MAX_NR_ZONES - 1 unconditionally (as reset_batch_size() and
lru_gen_exit_memcg() do), paired with an if (!nr_pages) continue guard in
__lru_gen_reparent_size(), would handle offlined zones without touching
unpopulated ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-mglru-repa=
rent-fix-v1-1-b089a00a960b@kernel.org?part=3D1

