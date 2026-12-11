Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D985606A696
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=t4mqCObz
Received: by kanga.kvack.org (Postfix)
	id 882EC6B05B3; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 832A16B05B5; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FA536B05B6; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 330F56B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:55:56 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 62D931A0A2D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:55 +0000 (UTC)
X-FDA: 85532001870.03.446EE5D
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8D421120011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:55:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=t4mqCObz;
	spf=pass (imf29.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797000953;
	b=J9KFr1gqQpt5OAd/SvgYMoG+XWMdYndZMYGxz88yddHbzsCFYUC7KQSAPZfJ+kkDGGkKZY
	ob+O3c9umdXZFL3hX7MPJKsk8/aj+pzt4vSizgh0K6JD4Gu9KzAvdN32M5tYrlaYh29Kw0
	CmXbYCghsG9QeKZ97QGE6rGBD1ewYFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797000953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=LCzYqxJIMxbqGbe6rbOQlhHOImj8uIsNgXZpw3zAOPE=;
	b=4g2ILaMXznrjecy0qn7/BEnYiNqLUZV3pVT/ObDBlGctHYZ32BZh2lXLPI0dzeKs2+pnmB
	NNtfBdgU0oV/lI17F+hpGcrFELiC9P2qMzZC13lPcJwq+5ReZOE0W5mZnQ4wXhXgtgpy/4
	QVQYaGNxEo54LZsQHctTVS8G7qVan34=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=relay header.b=t4mqCObz;
	spf=pass (imf29.hostedemail.com: domain of khorenko@virtuozzo.com designates 130.117.225.111 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Content-Type:MIME-Version:Message-Id:Date:Subject
	:From; bh=LCzYqxJIMxbqGbe6rbOQlhHOImj8uIsNgXZpw3zAOPE=; b=t4mqCObzBrOmZNZz7UX
	m5fmRYtuhT2Tsg8dEt2XHv6L2ZOzMck/0pvDXDQ3k/o5uUnASsLOzsI7D7lPakTyFoxiGxf6JnwCx
	pGTTC6eIh004Zp4FJbxd+XHkhs2lBtprDL+SAOas+Ydd308e3QqtejCobajMv13K3n2OC/6oKR8NV
	EoatSxwcz+YaVdKytr3vlIcf5kOpCaUp61AWI8HPed0+27qW7ocrMq6+DmopnPyxvtAFZEytcgDhr
	Vl4Oohw7xV7m4F9NXS55JYDrfhngs0ZtmutFswpJ5uALOtjZOX3AICAKyRAoA4M1cSFoSokrA5ay+
	vKNLRK0mIGoLWvg==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc21Y-00Guy7-1G;
	Fri, 11 Dec 2026 15:55:36 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Subject: [PATCH v3 0/4] mm/shrinker: per-memcg shrinker units in an xarray,
 allocated on demand
Date: Fri, 11 Dec 2026 15:55:34 +0100
Message-Id: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOcOHGsC/62OS27EIBAFrzJinY4M/jKr3CPKAkMzJpHBaTCaj
 3z34EmkkbJNltV66qobi0gOIzsebowwu+iCL1A/HZielD8hOFOYiUp0vOISxgYWwgVyTIGAN03
 Pe1iQYMZZnyBO5PxHwdW7FCF4MDgrb+CsiNQF7GiN6NWgTSdZkZRf1p3vAa9v3xzX8R112q0/C
 8LPtZSlx2xyu/5yz858v/5bYeZQQdeg4baXba/lS3aU1nC9hmcdZrbrs3goeVX/WSmKUls5DnU
 3tFK3v5Xbtn0BCDuaZ6oBAAA=
X-Change-ID: 20261019-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-fbfd27a8cd69
To: Andrew Morton <akpm@linux-foundation.org>, 
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8572;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=qGhjdAfME51Pgj9lZKcqmVOElme4VHK9pXgTHS1RPB8=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHA7pHqlZG+ko3YLjL0J5brJ3jDLMAiL6fB3K+
 pgkgbkNOQeJAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxwO6QAKCRBRlgpH+WFc
 Kht3D/9fVSi83LX5EYnKwLwHUJ48/Ii0tDr6OtmlIwt+U63h9X5ihxaMAW4q+a0J91cIsnZt2Ji
 0dscEtSupJeN890nRCzfSQ+c+oc8wNCAJdPQpeFDSm908BhAhQGWRU7xWgO/XyZFJajfjhmXQr7
 bPHAiBH6RjeatwgW5AzA88P/KgTYccqqDxBkUBbl7oVv33e21t9ZoMl8QCfjOeqn11XtUlythAD
 1LFDRInUVPxhRuk3HMp40MoaOIL26m8CrRVrSnprZOEfWTrCTDO/yfUo21JAiFUKLNbYOEWD/px
 8OfuTBIf0fxjmSxSoq5JQEabPMW+tCBA4bOQswrVpfoiBij3XrxTpdWF8V+7AJlWnCogrydMe6Q
 emLkxQGWkfY/3M7u07lKP2tgIe/lvHnRwMfNPrRsxnCvxWNafa5MBEyM7LHeS1CUMsZ6tSJIhUi
 G9hbtWs8iaxOelH8OhczPqlv9+DNL4yIz0mX8pV2c2FTb457m4hBtwBFuDMtKmpQrW3vSQwRNQ0
 ysl81Obzv66s7JsODwqu1dhQHs1gyyLQADt+w+kmxpfOsimv7pslRxYF0BdH5y0yP5ju2qwF9UR
 lVffDH1w7+TY8KgV2N4o5CpAwmpPQ0d2+sjRUlugDvzWm74BvksBp76tCe7vXt3nahjjUG4UgO3
 CZ967Ly+inolCcQ==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8D421120011
X-Rspam-User:
X-Stat-Signature: gc96e3415bmeoso88so6bsd71593hw9c
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797000953-687749
X-HE-Meta: U2FsdGVkX1+g1sRrK6bhVQZhJxrORchljo0La8WM4Qt/qfE+eBCmM17/MeiW+/ign6r4xxnVamoSe2GwllzNjwxa9b8m2yGYlTHwxzZ7fsRk5BAmpZOHUpdxoCamNyfhJmOmGdF7OsiptRsSUmznozjjsbz9fFu27d/ngdRZWdBF0VWHEleCO16cLXiwMNLNT3nX84ykw0Q+Z0LPfvWvT/Zba2S9oYQEy6KjCjZAETjwH8T+LhQmqfSIDODQzDQ6D3ibdc8NHOj1/98iNRqQc/umZ9EJqOrOVaH2riqVn2GHTKlSNv/PsWgdqk2tE1DBl/Zmd6mA7qi9J5jUBGJ2VYFTbTtt2kcqTjch/UUqlQGXF5Ci4azeQk3LDNuO2SckHS/TvR1vMhxQ/vvobI6yzEbAUT4aCfxybVDSEfsoJtYtelOtu70DLZZ0OMTzDMkIZzvUkiBlHll46FPRcrGOdfvs6cXWKGlzs4JQWdBJVs3wxmpS/sC0sXlQAAuwPNpqg4TVKnDUlU3wv2q0u4OAufUXMLJ5tXWsXewplZ7+w5TN2+Y29R0eAS2L8VFGMHLDxgcEGFed6xDFfASioNJuviXunqbAcbaueU/sGCustTYGXU+adTCt3cMQlNj4q8dKvriDeabhF7RXB1za+2nHJdZ355aL18mb6IaHzHjeYGVjAsiG53JhkwOL1ATdqFLbZDDsjARplxRXLRKz9KkSEh9s3sboiErUjW/uruzL4XrR6wXl1SZa9oFuik2VfpnB7aPLr7A9m/suxLmMTe+/uoLusWoF6O3/IpE62Gs03LXJOHiMrgPgiusgErTzi0DCDPizJndQcGPBcd4rfzuhxv+MqlQDwM9G5Q0lRYlrl0KOcPvmayzuIP3nLOAZX5uEH3cfBnPFXw8+9T4loq8p1P5dZU+Sx59H0Vr/tmq9c0ObuTJbP91Mam6LMsip/ymo74/e9H9Z0NW50XTyPZA
 /fnAltOr
 gTlypSgQKgp662tIoc5+fsA1/YRDpQj5PS5ZSeFP8HLbDif83ZcpGJ3yxyshI5taFpmmmegwsIpGEJxl3uHuyzNzwVJ6001VRHlk6Kuvx9hwrKrOkerX9AhvjewRurdh1cUD+WqMgkMgnUdcvJ3+vG6YpCG1QmRgkJy9AUrptNuvRS+QXvYzP4HGjO6dlpe1RK/MNapQPl+pEaK78eUfJeGoi/JjWgBVTJnlrbbj6dFVYNXHmFzwnW3J6HZmiOrxndS49ptf0gjx7ZxpLVwXSDiletV3eD2x+hb+/PNTNMkPuOjgE27KM0Xefmv+z7+4KsOtB1wlvBcgzCugeztp03J58ZNdHb24F5cnMdbzdK7NEC2k+e0ewec5KJsVgOmpZY0eAbbcD2K4rfurQcz43EGvWrscfGaKvqtRpZfWGn9dqwiPLOnp/q3PPo8b20cYBUEkFAiO1GwJsrdG+Ww6fy76xlbQ8kndHVpzgOOQL+7ekk4pZx3ShOtZCievkpaGuqKKz3k0VQXrCs1U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every memory cgroup allocates, per NUMA node, one shrinker_info_unit
per 64 memcg-aware shrinker ids up to shrinker_nr_max, whether or not
it ever charges an object to those shrinkers, plus a pointer array
sized for shrinker_nr_max. Every superblock registers such a shrinker,
and shrinker_nr_max never comes down, so a host that mounts many
filesystems and runs many cgroups pays for every superblock in every
cgroup, live or dying, and keeps paying for new cgroups after the
mounts are gone.

Patch 1 keeps the units in an xarray per memcg and node instead of the
pointer array. A new unit is inserted where it belongs: nothing is
reallocated, copied or published under RCU when shrinker_nr_max grows,
and the readers find a unit with xa_load() or walk the present ones
with xa_for_each(). The units are still allocated up front, so this
patch changes no behaviour.

Patch 2 allocates a unit only when the cgroup gets a list on that
shrinker's list_lru, which is where map bits are set: a cgroup pays for
the shrinkers it holds objects of, not for every superblock on the host.
The install is an xarray insert with the gfp of the list allocation;
there is no array to race with, so no lock beyond the xarray's. The root
memcg keeps its units for the deferred work of global reclaim and is the
only memcg a shrinker registration still visits.

Patch 3 moves struct shrinker_info_unit into mm/shrinker.c, its only
user.

Patch 4 charges the XArray nodes that hold the units of a non-root
memcg, as "mm: list_lru: charge per-memcg lists and XArray nodes" does
for lru->xa. The root's nodes stay uncharged, like its units.

Why an xarray and not the on-demand array
-----------------------------------------

Allocating the units on demand removes most of their memory with either
container. The pointer array keeps three costs that scale with
shrinker_nr_max x cgroups x nodes instead of with what a cgroup uses:

- the array itself, per cgroup and node, also in cgroups that hold
  nothing;
- a registration that crosses a unit boundary reallocates and copies
  the array of every cgroup on every node under shrinker_mutex, which
  every other mount and umount waits for;
- shrink_slab_memcg() walks shrinker_nr_max / 64 indexes per cgroup
  and node on every reclaim pass, whether the cgroup has objects or
  not.

The xarray holds only the units a cgroup has, so none of the three
grows with the number of mounts. It is also less code: mm/shrinker.c
ends up shorter than before the series.

Measured on a 48-CPU, 4-node host with 50000 tmpfs mounts
(shrinker_nr_max 50112) and 20000 live, empty memory cgroups. base is
v7.3-rc7 with the kmem_cache patch, where every cgroup has every unit;
both on-demand variants sit on top of it. "old array on demand" is
patch 2/2 of "mm/shrinker: make per-memcg shrinker units cheaper" v2:

+--------------------------------------+-----------+-----------+--------+
|                                      | base      | old array | xarray |
|                                      |           | on demand |        |
+--------------------------------------+-----------+-----------+--------+
| unreclaimable slab per empty cgroup  | 1.6 MB    | 65 KB     | 34 KB  |
|   of it, the per-cgroup array        | 32 KB     | 32 KB     | 0      |
+--------------------------------------+-----------+-----------+--------+
| 640 mounts crossing 10 unit          |           |           |        |
| boundaries, 20000 cgroups alive      | 1.41 s    | 1.31 s    | 0.10 s |
|   the same 640 mounts, no cgroups    | 0.08 s    | 0.08 s    | 0.07 s |
+--------------------------------------+-----------+-----------+--------+
| echo 2 > drop_caches: shrink_slab()  |           |           |        |
| for every online cgroup, the walk    |           |           |        |
| kswapd does on every pass            | 23 s      | 11.3 s    | 1.3 s  |
|   of it, shrink_slab_memcg() per     |           |           |        |
|   cgroup and node                    | 22.8 us   | 10.7 us   | 0.5 us |
+--------------------------------------+-----------+-----------+--------+

Assisted-by: LLM
Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
Changes in v3:
- Based on mm-new now, not on v7.4-rc1 as v2 was. mm-new has list_lru
  changes that patch 2 depends on and that are not in mainline yet:
  - Qinyun Tan: per-memcg lists indexed by CSS ID, and per-memcg lists
    for SHRINKER_NONSLAB under cgroup.memory=nokmem;
  - Chris Mason: charged per-memcg list heads.
  Patch 2 does not apply to mainline as it is.
- Patch 3 is new: struct shrinker_info_unit and SHRINKER_UNIT_BITS
  move to mm/shrinker.c (Muchun Song), as a patch of its own.
- Patch 1: shrinker_unit_get() is now shrinker_unit_lookup() (Muchun
  Song).
- Patch 1: shrinker_unit_install() no longer handles -EBUSY from
  xa_insert(): every writer holds shrinker_mutex (Muchun Song).
- Patch 1: locals moved into the loops that use them (Muchun Song);
  the same in memcg_shrinker_unit_alloc() of patch 2.
- Patch 1: the comment in shrink_slab_memcg() is gone (Muchun Song).
- Patch 2: xchg_nr_deferred_memcg(), add_nr_deferred_memcg() and
  reparent_shrinker_deferred() keep the WARN_ON_ONCE(!unit) of patch 1.
  v2 made them silent checks for "the memcg never held objects of the
  shrinker", but these lookups cannot miss:
  - a non-root memcg gets there only through a set bit in its own unit;
  - the root memcg has every unit;
  - a parent gets a unit before any of its children gets the same one.
  A missing unit means the rule is broken and deferred work is lost,
  so it should warn.
- Patch 2: __list_lru_init() is left as it is. With "mm: list_lru: keep
  per-memcg lists with nokmem for NONSLAB-backed lrus" the shrinker id
  and the per-memcg lists follow the same nokmem rule, so a list that
  is not per-memcg has no id. The nokmem case leaves the commit message.
- Patch 2: the units are allocated with the gfp of the list heads, so
  they are charged the same way since "mm: list_lru: charge per-memcg
  lists and XArray nodes"; the commit message says so.
- Patch 4 is new: XA_FLAGS_ACCOUNT on the shrinker_units of non-root
  memcgs. Patch 2 charges the units, but most XArray nodes that hold
  them stay uncharged. lru->xa has XA_FLAGS_ACCOUNT for its nodes.
- Link to v2: https://patch.msgid.link/20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-0-cf9b836859c5@virtuozzo.com

This replaces patch 2/2 of "mm/shrinker: make per-memcg shrinker units
cheaper" v2 with an xarray variant. Patch 1/2 of that series is in
v7.4-rc1 as commit faaf8b406c517 ("mm/shrinker: allocate
shrinker_info_unit from a dedicated kmem_cache").

Changes in v2:
- Rebased on v7.4-rc1, which has the kmem_cache patch this series was
  built on.
- Patch 1: memcg_struct_check() asserts shrinker_units in the
  read-mostly group, where shrinker_info was.
- Patch 2: free_shrinker_info() no longer takes shrinker_mutex, as a
  registration only visits the root memcg.
- Patch 2: __list_lru_init() keeps the SHRINKER_MEMCG_AWARE check of
  commit 6a100811c7c5f ("mm/list_lru: don't copy stale shrinker id from
  non-memcg-aware shrinkers") next to its own check for a per-memcg
  list.
- Cover letter: why an xarray and not the on-demand array, measured on
  a 48-CPU host, from the v1 thread (Harry Yoo, Andrew Morton).
- Move Assisted-by from the patches to the cover letter, after commit
  1e035297ffdad ("docs: remove Assisted-by references").
- Link to v1: https://patch.msgid.link/20261019-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v1-0-64ed1f7957c9@virtuozzo.com

---
Konstantin Khorenko (4):
      mm/shrinker: keep the per-memcg shrinker units in an xarray
      mm/shrinker: allocate the per-memcg shrinker units on demand
      mm/shrinker: move struct shrinker_info_unit into mm/shrinker.c
      mm/shrinker: charge the XArray nodes of the per-memcg shrinker units

 include/linux/memcontrol.h |   7 +-
 include/linux/shrinker.h   |  17 --
 mm/list_lru.c              |   7 +
 mm/memcontrol.c            |  15 +-
 mm/shrinker.c              | 385 +++++++++++++++++----------------------------
 5 files changed, 166 insertions(+), 265 deletions(-)
---
base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
change-id: 20261019-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-fbfd27a8cd69

Best regards,
--  
Konstantin Khorenko,
Virtuozzo Linux Kernel Team


