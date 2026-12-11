Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F00A8606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuhQrH7r
Received: by kanga.kvack.org (Postfix)
	id 935296B05E4; Fri, 11 Dec 2026 11:15:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E58D6B05E5; Fri, 11 Dec 2026 11:15:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D3746B05E6; Fri, 11 Dec 2026 11:15:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4150C6B05E4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:15:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C6D7080AAC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:15:05 +0000 (UTC)
X-FDA: 85532201370.10.2A618DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 01FE010000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:15:03 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FuhQrH7r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005704;
	b=zJTgfW5QVGn5XDkq0V5P+ZWARuBOrxmmmbIhf6sUkKcQtEYg0FQpjlKzTPMrtwATBkGQ3C
	q4emAW0+Gj8tUyG4GellIPqxFqt+2Uzu/EoBauk1V03mmGsz4tjkHcXZvGJPiz6Uz5wL3j
	dlEDJPPIDRVjysR2ToGnAMlC9LBl0H8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005704;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J7GHyw24OOhCp5su4HrUHpF4aPTW/KQfmzg7M5TP46Y=;
	b=reykn6cljEqaH5O/bDTrQikZeTsk6NTh2ahBGlYToiag/k5l2qZ0loJXKkBpH8OtE9uFkp
	5i4ySulRdARShcYmC/TFhiHsstnTeKkEGIkpHpk6283iOaH5qHB6iuFSsE1bC3noM40FrK
	O8U1Z4tmfZ602njNjiuLaXUtdNqY0u0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FuhQrH7r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C72040F3F;
	Fri, 11 Dec 2026 16:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4D21F01563;
	Fri, 11 Dec 2026 16:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005703;
	bh=J7GHyw24OOhCp5su4HrUHpF4aPTW/KQfmzg7M5TP46Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuhQrH7rXL0T3ROs8gB+fIjk3PieAjfhTETEFNI5lTcWSDk2DxmNr7SCrwhW/IBDt
	 HUivNnLYIGBzhMulD44MxgPKVDF2eozJ2MOALEnbmLOR4ZK8N8rJCrJ6dUxmq2UWfn
	 O8iwSehm8FWU3jvEYGeiwyDlStslLWV5vo/M/MMnp7Qhn09JAgBkNQYjRZcokQLwvJ
	 hJFw3qohIT/qnjxQF3PgIvubafYDgdL03M/1TQMsjg94nMsNOyQ1GfNFfqy1lGg1ii
	 QK7IYMMbs7wMuIgXhtj+lcLsp2++NeljhdOF9Cilkd3u/c/+9m3rwE+Z0+NCqzO0Uj
	 IdKkcrtM39uZg==
Message-ID: <sashiko-outbox-263932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 45/65] mm/page_alloc: fall back when a bind policy's
 nodes become private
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
In-Reply-To: <20261211-private-numa-nodes-v7-45-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-45-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:14:58 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: te95yg4kfzu4cux8yffdi5k9pwpypw9o
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 01FE010000A
X-HE-Tag: 1797005703-697412
X-HE-Meta: U2FsdGVkX1+pdeLjwbshabiU0UIAzy5c4dAamcQfNkqAlqnrIQF/WI/+cOjgKXVYf7rFkSKQ7Q1Ow9HBzUXfb9IywL/UHIp8oJgc0f+cN4JTbJmZ1gBmTP1rROdBBYJhFzr1VO5SE3VVfgQWQDOWLWUt8WMubjSb8ZtQyOBERm58g4WgihczjPV/30WwfhGoUIykRct6vLrsLoFZJX+0juvRXc9oGnI0oisq/GPQBHrtR7DTjvYvpYtGKLNkocXtKcTyOoqrc7FMkYrDXfXfRsBa4ae/GvkDqFhIxppYwM8OELbfyesFq0tOhbr90oltPEDk1PvhhUpXRHqgY/UnCcKV9coquupXdKb3MRFWoOB8ZMJGata4fm/GCLVA6yNTLSlMLQ66tiNO80NtKLTAVIwWMeAU3jYQmo1jhLBMNK1lC1SHpv9Al114ini5MU0nzV2+9EZwVWI48Wm3fgcyzmg7pFbgfHfcFJkwUKq+z/Ok7vQauanOiIJ4z0qZdl/Gwu5WcCO7HEyVFWVhnloC4sU250V/Z/Hr/RZCyIc11tNOA6YbpA00JVIk1a/v6xVzpfMQDNsUgFBHhs0yhesRZFRNEocrnpyX/MFOb4Fe4eETh8MChHPimNb1F48+cO3mZqZKdj/smcgIUWUo5OSx5tB2M+OOGpeIM5T98szw8HylFo34Rb46JIXTXUsqDVWn2jkkKjaoIEih1DaVQmpipQmESHq9WV4VK3Nd7O5EqJi4VcZU18/gXWIoI84LGepgOb19tAq85w96YG0qmfp6tPSWXK6Nw9A+dwv+wwISrD8RwINamPzoOj6R4c+1RR6W8YYcm+lR0QNCvqqoQ+lK1MzlKNisxjgm/DbVgVfI8NpruOb8ey9AXqtPj0zXHGIldKXRhLauxZfj/oAsbr6Qpr88mJ7cYLUCqOPiUfl227z+90S5iy8oCvyN2PtNO8z82QfMeDwYOG3uFZK1hpg
 iNUsBqFz
 73QFK2cKpfJ5OqwFguprtSWptfa731QZ40x9LfUGVshfJZAiBgtMU4cbtVtj30fyVpRRlU0EG2BTkODOkw9hXBYjfKndyF+oL0MRn0WRyIBtEYdbWBD/OowLTJKtO8Wdwjdn7YHJMWgiAF6Cm53u92An1i/JApQcqrefTc1GSZPGudS6nYtlGkPLEOWtv2an8e0zgcHUhoF/0Jig/bK8Rz8uuQvD/4LFHm8BnP6iAgcvxa1n8vt2aLi3wVx7JfjNHxlEqgw8oTP5LnF4C7tom4CckURE2xxRb1fjT5brdD9I6XMXGEYddBTuQXRSULc6YZj8c7RgFyLvzgrZjgj7CH1aE54aDSoBbldiuSb9IPcQbJdVxus9RpMLAC/dqdcWY85tQLMOuyfbvus77vAUhEmeIPOvSHZuf7Pa24aB9+r9D0mxtcK0tSwvTTC7qiuCqJuSipFW0fJ2CzDCYdmqUd6lCifApua/Q2erW300fPPSVWIOWb02yCd5beJGsOIL//9Blw08SaLCBhtFQtln2l5yXGN4G1lumKL+ky1q/zHBnDM7Iu0ouEd5o/9YrRw6OoTs31hWjvDgGCJQkzeN3fAT7eUiLwW89HUMivx6Vx4AVac4lRhkqMa8e26gZSUFG4vPrt6w8NJCAlCOM/oXCodv7C2oXkmsOQJX/AOZFFSHh9Xo/ZtvEqlcGRuIpHLkg0c0VxFIjjF+mVIzpXMQ5p9Iq/keu4/m5WSHusBdRSbgj0N4EfFK3wl57zOMeO3GDglX2wSwjtJ5GROKfkDrtJjOmNX1vAUPsLVtFid/EIk7vS/l3wb2HQ4mThp0VAbHiScrBzoBmbFrHtM1equidAfnOuEsEGfs2km2eZrVLkJPCWew/R+QRKFpaQn1sKTxCJVq/vd5Nh/BQgJZoEfSACmNomLJkC1R86Joc2nyq/f/6eHw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: alloc_constraints_unreachable() misses mixed
  movable/private bind
- [Medium] mm: policy_nodemask() returns unreachable private-only bind
  masks
- [Medium] mm: alloc_constraints_unreachable() drops nodemask on
  __GFP_THISNODE
--

commit 5f6d16c45794df46b01149ac419d7432e53ad280
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: fall back when a bind policy's nodes become private

This commit extends alloc_constraints_unreachable() to also check zonelist
reachability when ac->nodemask intersects node_states[N_MEMORY_PRIVATE],
dropping ac->nodemask when no zone in the zonelist is allowed by both the
nodemask and the cpuset.  It also limits the __GFP_THISNODE early return to
private zonelist requests.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 7d8ece0132ed1..41d89028826df 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4746,17 +4746,20 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned ord=
er,
> =20
>  /*
>   * Whether the slowpath must drop its placement constraints to make prog=
ress.
> - * A private request is unreachable once no node in its zonelist is in i=
ts
> - * nodemask and allowed by the cpuset.
> + * For a private zonelist or a nodemask that includes a private node, ch=
eck
> + * for a zone that the nodemask and cpuset both allow.
>   */
>  static bool alloc_constraints_unreachable(gfp_t gfp,
>  					  const struct alloc_context *ac)
>  {
> -	bool private_zlist;
> +	bool private_zlist, private_node;
>  	struct zoneref *z;
>  	struct zone *zone;
> =20
>  	private_zlist =3D ac->alloc_flags & ALLOC_ZONELIST_PRIVATE;
> +	private_node =3D ac->nodemask &&
> +		       nodes_intersects(*ac->nodemask,
> +					node_states[N_MEMORY_PRIVATE]);

[Severity: Medium]
Should unreachable non-private MPOL_BIND nodemasks be filtered up front in
policy_nodemask() and policy_mbind_nodemask() instead of only falling back =
in
the page-allocator slowpath?

Because private nodes remain in current->mems_allowed,
cpuset_nodemask_valid_mems_allowed() still succeeds for an unrebound shared
policy (such as shmem or tmpfs) naming an allowed private node and a
cpuset-excluded common node.

first_zones_zonelist() then returns the excluded common node, so every page
fault runs full direct reclaim and PSI/ALLOCSTALL accounting before
check_retry_cpuset_zonelist() finally drops ac->nodemask.

Under !CONFIG_CPUSETS, dequeue_hugetlb_folio_nodemask() and
policy_mbind_nodemask() never call alloc_constraints_unreachable(), so
HugeTLB faults and reservations fail despite available common hugepages.
alloc_pages_bulk_noprof() also degrades to single-page slowpath allocations.

Filtering non-private MPOL_BIND policies against node_states[N_MEMORY_COMMO=
N]
intersected with current->mems_allowed in policy_nodemask() and
policy_mbind_nodemask() would avoid returning unreachable masks to these
callers.

[ ... ]

> -	if (!private_zlist)
> +	if (!private_zlist && !private_node)
>  		return cpusets_enabled() && ac->nodemask &&
>  		       !cpuset_nodemask_valid_mems_allowed(ac->nodemask);

[Severity: High]
Can a bind policy naming both a common ZONE_MOVABLE-only node and a private
ZONE_NORMAL node still livelock on non-movable allocations?

When a private node is onlined into ZONE_NORMAL, online_pages() omits it fr=
om
ZONELIST_FALLBACK but still sets N_NORMAL_MEMORY (aliased to N_HIGH_MEMORY =
on
64-bit !CONFIG_HIGHMEM).  apply_policy_zone() checks N_HIGH_MEMORY without
N_MEMORY_COMMON, so GFP_KERNEL and GFP_PGTABLE_USER still get this nodemask.

In __alloc_pages_slowpath(), first_zones_zonelist() finds no zone at or bel=
ow
ZONE_NORMAL and jumps to nopage:.  alloc_constraints_unreachable() then sca=
ns
up to MAX_NR_ZONES - 1 instead of ac->highest_zoneidx:

mm/page_alloc.c:alloc_constraints_unreachable() {
	...
	for_each_zone_zonelist_nodemask(zone, z, ac->zonelist, MAX_NR_ZONES - 1,
					ac->nodemask) {
		if (!cpusets_enabled() ||
		    node_isset(zone_to_nid(zone), cpuset_current_mems_allowed))
			return false;
	}
	...
}

This matches the common node's ZONE_MOVABLE and returns false without
dropping ac->nodemask.  GFP_PGTABLE_USER faults then retry infinitely, and
GFP_KERNEL | __GFP_NOFAIL allocations enter __alloc_pages_may_oom() and
repeatedly OOM-kill unrelated tasks.

> =20
>  	/* A strict local private request keeps its allocation domain. */
> -	if (gfp & __GFP_THISNODE)
> +	if (private_zlist && (gfp & __GFP_THISNODE))
>  		return false;

[Severity: Medium]
Can gating the __GFP_THISNODE check on private_zlist violate MPOL_BIND by
dropping ac->nodemask while keeping ZONELIST_NOFALLBACK?

In alloc_hugetlb_folio_vma() -> alloc_hugetlb_folio_nodemask() (such as
during UFFDIO_COPY), a hugetlb VMA bound to a common node and a private node
while running on a different common node sets __GFP_THISNODE with
ac->zonelist containing only preferred_nid.

alloc_constraints_unreachable() finds no matching zone in
ZONELIST_NOFALLBACK(preferred_nid) and returns true, so
check_retry_cpuset_zonelist() clears ac->nodemask and restarts on the same
single-node zonelist, allocating the hugepage on the excluded local node.

alloc_pool_huge_folio() also passes __GFP_THISNODE with
&node_states[N_MEMORY], causing wasted slowpath restarts on cpuset-excluded
common nodes and private nodes whenever any private node is online.

Keeping if (gfp & __GFP_THISNODE) return false; unconditional avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D45

