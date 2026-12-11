Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D02C3606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RaciLoEA
Received: by kanga.kvack.org (Postfix)
	id F3FF76B05B3; Fri, 11 Dec 2026 13:10:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F16CB6B05B4; Fri, 11 Dec 2026 13:10:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E06436B05B6; Fri, 11 Dec 2026 13:10:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE19E6B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:10:32 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3C674A888D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:10:32 +0000 (UTC)
X-FDA: 85532492304.03.26C077D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8DE38100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:10:30 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RaciLoEA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797012630;
	b=oIevkHcnTaTgxvyAIArccyc3Si8wIBZESTkBn4jfqqPprczuzAGdB5YtaMBtcdJqLm1ohp
	m52955Q0JIZrV0Kk1dLD6K1Nd3RHbVBzGIVirOTXKhO+u6/EGc94wFS+4K0BJCxLoLA3+g
	8ox6R75UxHwolo+3If3KAA8n+iCT7nQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797012630;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kIMFywqlXSlSSqaiLX+NQewNzvbJYbvbZ2zJ5FDuCQE=;
	b=O/q0UQP0vgxPIh9AEfx/y12q+EG9WBRjuBxkv489damWG/NwqJ1BjMfs+wg8r1n4Mw0CmL
	jmpgg61vClUJSEo9CaF58BO18FhOX+lZtEGiCf808RvLjYKUleDk0mkn701qD4dA40wCIR
	Vldy2+N/5TA817XmyxQ6pDUOEbSY5EM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RaciLoEA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49986618F4;
	Fri, 11 Dec 2026 18:10:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31721F01563;
	Fri, 11 Dec 2026 18:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012629;
	bh=kIMFywqlXSlSSqaiLX+NQewNzvbJYbvbZ2zJ5FDuCQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RaciLoEAeTFzecVbMU6bNEZOF9hI+juPurv5P7+wupjlTFSIVPmSBlKMzKmDgMEjX
	 w6N1sqROeZiGMJUkgI8Dl5xcgZk/FIZzMzP+M+NchTKSwBwU6i31iC+OoTw8SkgyiM
	 QELuwL21GRboj2aIu0BOIeuySIdusDqelLVpqGfMbLsFfTF9tu3YpBw5x+Jwi7n3Jc
	 a4anBPl5XGc8lfoBeeRGsqlxhJYubvsD4X6hLPuBb7M0Iteh3TozIwi7UmbjlGxulT
	 SAKmrKOv+2tLF6ELlZdYbPS8aoMMFZG/q35JWsj7OhBo0ybKgtNq+b8A9NPi77K2Gg
	 HQlGbL/Y7/Ipg==
Message-ID: <sashiko-outbox-264227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 55/65] mm/vmscan: reclaim private nodes for memcg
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
In-Reply-To: <20261211-private-numa-nodes-v7-55-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-55-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:10:23 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: md7r18hp6ndspa89d7gay1bejawgg97p
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8DE38100009
X-HE-Tag: 1797012630-197723
X-HE-Meta: U2FsdGVkX18YugRxxicBERXVMQ1DduUJoKTG7/8Yeg3TiSWp8F4qTy2mmF5scUB4ev8cEs02KMbZzIRgVwYVTMkl5PzZoJfyS26ePn2nGIJjUBWvDUpBlxN3yoJ+qOGK7uSIr/TAmekkb3aGeF3tVTUaqASOGwf9dFrx2Bd+eM0zuMV2mw0CBm98UKBmrBwzIxZ7UEXAqS4/JYrv5heZWvSJ3nbIQAY+goor8jS+NutFvtmMpjD/Gr0mnyTNXBQnTBan6cMUTP37hejR+j2zHSfhhlrlfMkE8BHIF2uW8m1yY+kuV1Gfs4DT1YiVMTzcW3uTJ5WHwq/h9ltfWbI7cUySkq0GBR216MHTs8o2JO4MkCvoZJs/FDKQaLFk9r/7qiiFqhIZc5Kc6pqApEd0rCBJ1T84xBYEvl186Q9SVpnzfv3XbAj1cjE/eTjVjKVuHHz3BKjkXlcyo6tH1kQfyjL1zlJOyNrOY6dZ7vYPnOomHR9BSH+0sp0S9pwhwttVvLd1mFBSdlRNPYUQwni1czVMKNj5nCI7bQ2+5lEOzNp7v1wXsYEQUKKb4NZ7qP9KdBs5QOYj2aLw8tS2OlRSp6XNXhZ4B1Zdf6q4mloXbGeY1V7hj7aYISNpLJXlGru94JiOCUo0UWtr7IcRJfWwW5cvjAeLoFIq7DqhwK2UqkRT4BzNpt+PcSoruM3Uek/j1/+HWBF37wQyVyU33hkoY+sQUKvr3vghQKuG+ijcpcCivwmu3NC+cvQF0zo5A3clVP9lOE9iSr/Kwht6SfMUPkQw5cK52Lv0he2Cr3cEpW7/IRlZI0nFIn5TPImXaKyhr7HyMNapyYCeucAJWDLGoO74LNKFzVsgNIx6cTltuJP74jsu6x6NvV4niw/tPTwpYmFQISwhI+ONZfAm85d/UxT4bC1DbUNHU4CrGW+xXatH8dQK9kC1BGzubbrI5WWWAmrYaJ8CUKAHtkgJbcx
 iG34IpjV
 L17Q/cOpDLwN9u7VldFxnOU8ORTQpbOcqbE1/33w/Bei6iMQTkUpvhJEDb/6+CQA58YMEatpMe428ZbbRBewJbzwOJpgvUN/j6RkAiGuYZQAUfTxpZz3XlzVjXlQNGh+NaZd6nGruh2oh8HUfw0g9IxGsH+psJL2sdatfMa0RQjLuc0hr1ZPKn+TqSSqrzouT/dXwmw/e1pmFCX+1d0zy7sUR8wtkBg0RJaFYc4jzLYbUGOaE/L4TjDR8kzUjj9dXQFdfFeY8hGZbclLsap58i5XxiqwMiKVnuIF8rTdlEpWt62rcWAq04/YuLvKw5LO03H/N6tKvQ611fE8HC4HJCu4K9RLk/mkxh+XSJgLjzjb83gcxeUVf3ODVJkn200GSz7VyZn1HQCVnbuA1cRL6Q6I3MADiKdIA7roCrEn3jehII/9XNjmv3hweiOCds6C5rrzLpzYgdpdQJt6EKsw7c7jgMMmB/oIPFPj8vTmOkCnlXdrZYIQruFvVKUM9uX1l3iZK46dnOhybs/mmWEZ7sRdSOZofuGsU6Ko0qoOu2wJUDVQXe76uHwfHgDoCwcDy5YjZ82Uvyws9VoTBA0BjrJdAU0Qo12eBw4x2KksustShECkZ9fotp0XhTjs+82dEFacx5kxyxcAYNrFPtOsTne6LJ3GnXAglG5yO5rxeQeFXDYE3Xf6kJX3GSQjo0jRMZta3A/gbUQ3MVbV0lQ9JZuOF42AiX8JrizIi2KLK9ocQyr+8HomY5Gr0ONQwtgrtBZEDroYU6ZuXSHltORS0GIRXGPcyC6mXqvyYi9jD9ZAZhkH0bBrERh1PzCeJF5f+al9MjFSMVVpuTmInmboJQ7sShNgsqNEBsShWgJGqx2XK9mOyuO+dFhxVatrliS2yqz2/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: full-struct copy in build_reclaim_zonelist() risks torn
  reads and latency
- [Medium] mm: non-atomic full-struct zonelist copy in
  build_reclaim_zonelist()
--

commit 88966c0b1734a2efe3ddb89be141b3ec2ec01161
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/vmscan: reclaim private nodes for memcg

This commit adds a per-node ZONELIST_RECLAIM zonelist built from
N_MEMORY_RECLAIM and switches memcg reclaim in
try_to_free_mem_cgroup_pages() to walk it so reclaim-capable private
nodes are included.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index a092b719bb705..1db222367a413 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6093,6 +6097,24 @@ static void update_policy_zone(pg_data_t *pgdat)
>  	}
>  }
> =20
> +static void build_reclaim_zonelist(pg_data_t *pgdat)
> +{
> +	struct zonelist *lists =3D pgdat->node_zonelists;
> +
> +	/*
> +	 * Preserve the exact fallback order when the candidates match: a second
> +	 * build reads the node_load penalties the fallback build just added.
> +	 */
> +	if (nodes_equal(node_states[N_MEMORY_RECLAIM],
> +			node_states[N_MEMORY_COMMON])) {
> +		lists[ZONELIST_RECLAIM] =3D lists[ZONELIST_FALLBACK];
> +		return;
> +	}

[Severity: Medium]
Can this whole-struct assignment to lists[ZONELIST_RECLAIM] tear
zoneref->zone pointers for concurrent memcg reclaimers?

During memory hotplug, online_pages() -> __build_all_zonelists() rebuilds
zonelists in place under write_seqlock_irqsave(&zonelist_update_seq, ...)
without stop_machine().  Concurrently, try_to_free_mem_cgroup_pages()
walks ZONELIST_RECLAIM via shrink_zones() without zonelist_update_seq.

The compiler lowers the struct assignment to memcpy() over
sizeof(struct zonelist) bytes, which does not guarantee atomic pointer
stores (for example, x86_64 __memcpy uses rep movsb under
X86_FEATURE_FSRM).  A concurrent reader can observe a torn zone pointer:

CPU0                                CPU1
online_pages()
  __build_all_zonelists()
    write_seqlock_irqsave(...)
    build_reclaim_zonelist()
      memcpy(&lists[ZONELIST_RECLAIM],
             &lists[ZONELIST_FALLBACK],
             sizeof(struct zonelist))
                                    try_to_free_mem_cgroup_pages()
                                      shrink_zones()
                                        zonelist_zone(z)  <-- torn zone *
                                        zone->zone_pgdat  <-- page fault

In addition, copying the full struct zonelist (up to ~80 KiB per node
with CONFIG_NODES_SHIFT=3D10) copies unused entries past the NULL sentinel
for every possible node with interrupts disabled, extending IRQ-off
latency and allocator stalls on zonelist_update_seq.

Copying only the populated entries up to and including the NULL sentinel
using WRITE_ONCE() on zoneref->zone would avoid both the torn reads and
the unused tail copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D55

