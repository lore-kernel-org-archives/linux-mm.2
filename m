Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48E02606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY0BwwVs
Received: by kanga.kvack.org (Postfix)
	id 6BB0A6B05C5; Fri, 11 Dec 2026 14:05:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61D986B05C6; Fri, 11 Dec 2026 14:05:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5331D6B05C7; Fri, 11 Dec 2026 14:05:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2C8C56B05C5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A96B3120194
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:31 +0000 (UTC)
X-FDA: 85532630862.07.3A0B3A9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 027CC20015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EY0BwwVs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015930;
	b=KUMorHTNtsGC1cpvdCRmxUH+aKdEapjkzkAPZzivY1QfM1bjfYbMpSdUuKd0jnWG+mTAUw
	aBIYOeI14w2xFhpX+cxrZQHJ71qkS7syRDE12D8PHWdehlliu7C3HkMNcs038leT2poYVi
	7mFRSow3epgE7CTbv7iHckmO1ssyR8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015930;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pEO8DrXUVOkjFaPgVl9vJtDHSk87gXkpJkFQJXdWFO4=;
	b=7jCD5nU/0xGqe1zvOtLY4tTxzXNnH4SIKOH4p1W0ImM2hRi5BLOu4dehxAWRkQxI4SvoGk
	Si85m6SUCuKSF6poSOfTUjT/zGgUIF8DHnJS2ZQ6+stWF4wyqOdt5fKjJCSVsrBc4yva+W
	LlSSlkmPbPGji8pBlHRDvCxH+XPGJNM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EY0BwwVs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3CBAD62718;
	Fri, 11 Dec 2026 19:05:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602911F01562;
	Fri, 11 Dec 2026 19:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015928;
	bh=pEO8DrXUVOkjFaPgVl9vJtDHSk87gXkpJkFQJXdWFO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EY0BwwVsx88ew9ldE6l5+PZq6PX8FGHpWkYBkPlO3rZen3SfDdyf6EEIO2jwmGey2
	 qg+/5AKYECG328Fvm9Kx4QSrspdc0gWqN7ZzKoTAg52n30MXlOxtmg0K/gHZffcrdH
	 197Rc4RtiEuYvGdIBEDwIR+MfEqx67xhDqLrmxH98gzUtQN6UJbcZZWwXnvBGgNPvu
	 KDCpjIqTVHKe0jX1221XD9lol6xemF+TAhjbhURiNY8MnpAxOuTuQPOj9XK8qABZtn
	 3XZk0VBYk5GAdlX6SL2QIVCtIUsKhMpoY8IpVluBLMdVmwVLfORjJ2vLshYZ5955q6
	 Ffm+ISDvTELRw==
Message-ID: <sashiko-outbox-264364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 59/65] mm/migrate: route explicit NUMA migration to
 private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-59-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-59-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:05:23 +0000
X-Stat-Signature: 7sx9iyfmwn73867xzrh1xyzcr5bbt4id
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 027CC20015
X-HE-Tag: 1797015929-609984
X-HE-Meta: U2FsdGVkX1/H4z7hTirXEXDoTSV0SmCAvvTMhr5Mu+nYySzzRB5sWytSxbrtYKDqVEybgYHT3F6Q6KqwfnScgDQGJV+tHk5epxX03Sbc/IYRRMrdcZr95Zmz3NGCHaGTdWsWV4hNwSc2q5VT6EYVRjbS1p7+IG92EbWq1NCDtvSVuU7VGlHjZ6HRv++5h2ztUWOHRktIfdwV+pRTPdw8co7yCDSqhsyp7Lg7azfzogqk2HJpDGjEYCjUaoeyauPHR2VLYD1HYwQAcZEmiQLSG7YK1ttffUROZxE3Q9U4pyIg2olBJ/MZ/xPPeaPXZtLjBt0X9yz8Zug42XM9pKUCTTn0LgPb99bli43Ug4yqTOOhOCdlDCxriruxLXFcmtnQftkVDsBFTAgGxapFHMXZhDPwcCdRt8Qrpbh/HvgoIPN+5CUNuu72v5TQoUR26BX+9022FPrcwRruuzbphwoiNF3Aml8dzuWeL6Cnf6C0XLuxlnnAP1uKV6uBHlnLu9aoxm+IgiKt0B8URdvh9tIaTDtXl+7C5OdtKkK+kOAm9n87PCvzkKhn6Pny1d0T/XRLiLMlRQDAAV9ggBuqYDlHBqiqA9a+Z3EC9SvxuPdAbZZjwGg6g5bFN5isQJCNSzdkyhecQUFV+KyfO2YUH7kYdO4uiMkrm2uYCG2rG/biitp9Ym0FGIjQpqePxDlOQHjQ6djr7ojAkMwSRtH78OxqytJIBDQ4xKhpkB5BSEfPqhg6+vCLS/x89+6OvtpVfqMc6lQSjPsRp4c85jq3cSFE+Qneb9lVwhYC4GSry1mlzgQUiYVqF1DlMM6r4JUpCTZmGcyztkUZ6hwhl3UJVZfLYDa1/kA2N7Wfw5qKseSwiYC+4iMBl3v+n/I9uynXvw6jM7NKlxqenYT/V0g0DXSwpaHt61J9norJi4MpPwrqE6H0cRxu58tFtH6i1iBcu7CV0ALdAM5tosas19KU6Lv
 taIokgAz
 JellgX87OKaLCCcxVCyQlHzD6K6Rm3Ta4Of3F3WN2VUC8y4btfyo24UQAqF9WWGkNt+7PUb7DWvy9pJ82fhFzNw6Qwk6RH9VF1/MAS7kIVAv9N8zH1Od1OAmU7MAgW46LBUZ7P4GOxCO2y0fGEyKU2oqkfAWFrrc4OsHJGrLcXphMTo76PdHU9pZAAgjsHVLwMQa57uusdy8DQoxXBcH/MJq/W0KoXcT8z6vtFxzfcXSM1DGHrCiWpzzagP7F94QR4BUfs91iQSn1TnpP0LgdYz4CPsXccqoBMBcS3XzeOcMyj12Ss1Qg1pCUceGIF+CAfk9YLabJCC8tGq60drXgQuHhqtFqyDopeGURUfOhxI3zuyHBp90PgBNylK6TRI7mkcv15DPP4UZTHh1tjI+daMmfhWl2o1QbW/WzVfbw6urkhM12BfTBXxvHU4ejC4DaxkaRrneeGBNR0TChexX4hxiSUY2zsTjxWUot6+WnaGsyNhMuL3FIjyC6Waco38M/ihn5K4+E4mM5abtK+BwzeWZvfzM4Rv2uKCvDaE8DEIFFZih87xPNLfzrAnw9H26xWc8UUGBck/vIkBz4uSr9Xj4DLuPljnGnpyPA2StREDEMRiPTFYkJb1uQYSEyNrDKoePDpJm1t+JTfJSmriiSNxOQm5YraZqQ4MV9pRBwQXwfRMz1frP5cOGL/MEE7w1g+DWqqgU9RR1isQUlM/q4671nQYLpZiNtsXcp1dCC+GivQ1NQRRf1puTAbl0YdzMvycldntoK9/y32yTzNq5vwjq6Htcve7PffELcvp00amKKK95KZVFDOeLOEE1d9u9yoVBMC6ddgsQHPr5HOTJIkOvMOFFTHloTjVrNs9qaatn87puL6GA7fVD/f0xSYl6l4Whm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: explicit migration can target non-mempolicy private nodes
  via TOCTOU
- [Medium] mm: migrate_to_node() lets cpuset migration place pages on
  private nodes
--

commit 9da42a90c5e3913975420c95b1dedd5f51c458a2
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/migrate: route explicit NUMA migration to private nodes

This commit adds an alloc_flags field to struct migration_target_control
and updates migrate_to_node(), do_move_pages_to_node(), and
alloc_migration_target() to route explicit migration allocations to
private nodes in N_MEMORY_MEMPOLICY via ALLOC_ZONELIST_PRIVATE.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 36a86404c3198..63f464618393f 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1344,7 +1344,7 @@ static bool migrate_folio_add(struct folio *folio, =
struct list_head *foliolist,
>  static long migrate_to_node(struct mm_struct *mm, int source, int dest,
>  			    int flags)
>  {
> -	nodemask_t nmask;
> +	nodemask_t nmask, dest_mask;
>  	struct vm_area_struct *vma;
>  	LIST_HEAD(pagelist);
>  	long nr_failed;
> @@ -1355,6 +1355,14 @@ static long migrate_to_node(struct mm_struct *mm, =
int source, int dest,
>  		.reason =3D MR_SYSCALL,
>  	};
> =20
> +	/* Private placement is reachable only through the private zonelist. */
> +	if (node_state(dest, N_MEMORY_MEMPOLICY) &&
> +	    node_state(dest, N_MEMORY_PRIVATE)) {
> +		init_nodemask_of_node(&dest_mask, dest);
> +		mtc.nmask =3D &dest_mask;
> +		mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE;
> +	}
> +
>  	nodes_clear(nmask);
>  	node_set(source, nmask);

[Severity: Medium]
Can this allow asynchronous cpuset migration to place common pages on a
private node?

do_migrate_pages() is also called by cpuset_migrate_mm_workfn().
cpuset_migrate_mm() strips N_MEMORY_PRIVATE from mwork->to when queuing
the work item, not when the worker runs:

cpuset / kworker                  memory hotplug
cpuset_migrate_mm()
  nodes_andnot(mwork->to, ...,
               N_MEMORY_PRIVATE)
  queue_work(mwork)
                                  offline node N (common)
                                  online node N (private, MEMPOLICY)
cpuset_migrate_mm_workfn()
  do_migrate_pages()
    migrate_to_node(..., N, ...)
      mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE
      migrate_pages()             <-- places common pages on private node

Because migrate_to_node() enables ALLOC_ZONELIST_PRIVATE for all callers,
cpuset migration can silently move common memory onto a private node,
breaking cpuset's rule that private nodes are never cpuset migration
destinations.  Gating private zonelist routing on a flag set only by the
migrate_pages(2) syscall path would avoid this.

[ ... ]

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 64c8245dbb3d0..1d3fd1bbbee47 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c

[ ... ]

> @@ -2326,6 +2329,7 @@ static int store_status(int __user *status, int sta=
rt, int value, int nr)
> =20
>  static int do_move_pages_to_node(struct list_head *pagelist, int node)
>  {
> +	nodemask_t nmask;
>  	int err;
>  	struct migration_target_control mtc =3D {
>  		.nid =3D node,
> @@ -2333,6 +2337,13 @@ static int do_move_pages_to_node(struct list_head =
*pagelist, int node)
>  		.reason =3D MR_SYSCALL,
>  	};
> =20
> +	/* A private node is reachable only through its private zonelist. */
> +	if (node_state(node, N_MEMORY_PRIVATE)) {
> +		init_nodemask_of_node(&nmask, node);
> +		mtc.nmask =3D &nmask;
> +		mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE;
> +	}
> +
>  	err =3D migrate_pages(pagelist, alloc_migration_target, NULL,
>  		(unsigned long)&mtc, MIGRATE_SYNC, MR_SYSCALL, NULL);
>  	if (err)

[Severity: Medium]
Can do_move_pages_to_node() migrate userspace pages onto a private node
that does not have N_MEMORY_MEMPOLICY set?

do_pages_move() checks node_state(node, N_MEMORY_MEMPOLICY) without
memory hotplug synchronization and queues folios onto pagelist across
loop iterations.  If the node is offlined and re-onlined as a private
node without N_MEMORY_MEMPOLICY before the batch is flushed, even
jumping to out_flush still calls do_move_pages_to_node():

CPU0 (move_pages)                CPU1 (memory hotplug)
do_pages_move()
  node_state(N, N_MEMORY_MEMPOLICY)
  add_page_for_migration(...)
                                 offline node N
                                 online node N (private, no MEMPOLICY)
  out_flush:
    do_move_pages_to_node(..., N)
      node_state(N, N_MEMORY_PRIVATE)
      mtc.alloc_flags =3D ALLOC_ZONELIST_PRIVATE
      migrate_pages()            <-- lands on non-mempolicy private node

Since build_zonelists() populates ZONELIST_PRIVATE for all
N_MEMORY_PRIVATE nodes, the allocation succeeds on the non-mempolicy
private node.  Once placed there, folio_allows_mempolicy() returns false
so move_pages(2), migrate_pages(2), and mbind(2) cannot migrate those
folios back off, stranding userspace memory on a driver-exclusive node.

Both do_move_pages_to_node() and migrate_to_node() also latch
ALLOC_ZONELIST_PRIVATE once for the entire batch without revalidating
N_MEMORY_MEMPOLICY in alloc_migration_target(), leaving the same window
open mid-scan or mid-batch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D59

