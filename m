Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C39F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTFtaW1i
Received: by kanga.kvack.org (Postfix)
	id 23F2E6B067F; Fri, 11 Dec 2026 02:53:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EF256B0681; Fri, 11 Dec 2026 02:53:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DD586B0682; Fri, 11 Dec 2026 02:53:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C95B76B067F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:53:41 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1EF04A0A05
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:53:41 +0000 (UTC)
X-FDA: 85530937842.07.0B07E6F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5F41B2000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:53:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NTFtaW1i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796975619;
	b=YvP+c+RnPElf40i2quR2YX1LK7n8A0CBbjWN2ki7DGMOvxFzwfMNTIp2FN6YpCPqNI0mpu
	BCw13UfCWDGmjSds7GwkXQDzl7knVtGc4y8aI/6AaLuWSLatlTKv3tUog5w1T+Pzxv4jTA
	dGOzbG4koIZ+n2FgruCJLgxG7HMLs3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796975619;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zAHktWkoP3Qam3h1aK/q7/Jv/0erWIyrwBc1zZe83hs=;
	b=V5oBTwdVIK6g1yYVHPfLh3tDE06nqZO6BuEejj6XPW9B9lEyuy8MYYOxlqoP2YLBQPPUBa
	+2MCl/Re5EyApF/u20sHBFxNoVbks8rLG21+wibgR79rya+PykZY/4I7P+X4I1FG7oZ/zZ
	bs9jHc+rFMe5cLu0r9wTDhqf4wNYZcI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NTFtaW1i;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8103345761;
	Fri, 11 Dec 2026 07:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F571F0092B;
	Fri, 11 Dec 2026 07:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975618;
	bh=zAHktWkoP3Qam3h1aK/q7/Jv/0erWIyrwBc1zZe83hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NTFtaW1iC+WQzpIrLSYjKqZ1rchzU7hslcUFAm5wwdF5L4CfV//rCDVbHBUWKJMAh
	 SXZdUoWtdcDwnAOWLFpR75sX7/UDWkwP467zoSAwLjU9UgAgU7DzrRaxsPkDHZovbs
	 VTJ94Q6yQKrE1Be2LeEr38zdv2gzH05ZAhq1QKVZr+hA6D3COjYSQ5Vo28AGZWtRMi
	 TuJpPkt+u7pdMAiAzpC+QJBzJdAHlIv73HW2vzp1N+PjFIYfn7RJt+4/RsAzozu6D7
	 fpi3qap2SqNcGoeFA8QVS85NB3o2giPQvPQZLhoPlYk53D+FUkFcs6REF7HiaVQaBW
	 SHS7UN0Kcd49A==
Message-ID: <sashiko-outbox-262819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/65] mm/mempolicy: keep interleave and tmpfs mount
 policies on common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-5-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-5-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:53:34 +0000
X-Stat-Signature: xtomxridqm5cb6knnrdt95iw8mq6tkta
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5F41B2000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796975619-474046
X-HE-Meta: U2FsdGVkX1+jgxQOm7tpuoIdbdCzXiLNrI6GF4+Gf8mzOl7DxzhYCRBrNPnff3yVAyN0Bw5l5wvORTkBETrnqGI1pD5Y8mq9WABt2AMVzLhWTStPCxP2FEz7WLhQrhW4llxEJEvdtoOsrMpnVLKRQmeXdRQahHaG/mL4PwJURZf7sBapCDP4sj/vXwDacbPvM2tqkMRV8XL6D4badPlMFjEtAmfAPupTqwaq6JUsNJkW+0cbhbfLDZvSFtd0D/C5U6lS+MBu9VtOEWu6BGvgjLT8/dQ6yVKKWzwDNso0kKF7f8g+bA5stO0kHHSgn1u3H47aURphUA7VK76k8jtnBgBV4qVfUmMemFnneTkmqV+WrHz3OwOMN8XnCuReUxGvVsZX41HRW+okhGmsDHktJzDQ5IBW9wCSJbgP4NR4qiLaTSp4tnmXoqU+f8it/aMDhp4sEsg/uAtNGn4oZcYkN6SoLcyigHOsEgHtChYWfPrPiCy2Kczr/eDR+puyyC7IiLnRaNASfUSLODfK1DqtrDiJ9Xo1IDKxnPhvVT9dEA7lb9Xj3XscnmxGK8FyBkRMM4Trcz6wtWeK/I9pa1qoHAzzwdKuaYmJ8FwOIc2l4ODPl2vzNrNWW2NOW4VsOg6dSmeisaypqQEimkMlTbj107MmG2lDGNYrOlnpxYzAI16crE8pn4pNe3B6JPjWeqqYRDl2i1PQFlDsKK7BAHyQtuqC6ZjC7QLS35QhlDvZTCPlnslq9t6QQkPfa6tA+YwhFGtH0XiK1mXheDYlWN3nMQmlnfbEDwOLpHA8ub4G6xovs9PZQGQWph20qxHH/n00/SPBtnMwdEoo/Vwzh4ct8etP7kxZ+4ekSEsjMKVahWnF9Pxv32R9OYyeo8owVf3KYEBAf/aLRvrsK0Xc0w79maeWkb0y7kPigJ2QZS4oT+DcKuQhjV9onTB2IpWDAzZd5jNyZzWC+W9ryIMznCp
 HQOrOiX+
 wtYKeju58PbAGRnbbUBwZu7FMDUFZ1I3QzjLxGK2F8cJ85YkWAosi+O+qybzkxDVUcAjdDU9SwqykxH3ItBzwWRkanHlvXZfydoKzuWg5+p+r/8wPu+SMuJgvN7gnPPHVGULv6yN1xeI/LpOdFYgaKHN1xwLdEs8MVQ57eqqKY1UfCicFDNJpCFcUiEr6UcoRKfxe7KvVxGs2LNKMMGJvgvFxWfDP5MQUURVPGpfDz54lp7XvP5y5dLKS+RgcwzL54Hs2jby8hmT6gR3KQ894aG5MZYPM+BtxZV5NYR6kLfC2uJHfdUJlqSxJawUgg8fbpQn215+rAPkVfxKtcfwAmrC6gK1I9r14icQovGPq0m7O8w+joVn7bmpXXlyzyBd+BI47DOZgcV6LgsZpUcYrKXqr0hP0QiHETdifAsJupsgk1H8xlM5uWl8Db2SHVzhF9HzKPyJzkTr2DSaqTAsdkG1CUsT5X6o+ndMImR/c+VmvvheQ+AFpkfHiSZN8VXIYMbhxazLy8bcGxZBm6jtq/rxhQUg1tOZP3XxDQ468Ng9qCbv18calJf+eUTdTXfKiP/46K/WTTpAZ3tjClcGGYTssMm4r0ETAuyDV3JJ6IQ+ZQ2F5LtRb/QlZPprYFaX0Bwgi29f3Fq6b9VOwXZpXaA8J488Bdn/g9Ord9mr3p660y/K13bypO0E7FQoWhKbZBbA1H0rjkWiQzuQxhWiyjadhte+BSvazq39eKEA1Z4YP9lrH616bOYTpH8BhojGYW3rWTymJTeMFt8d2LPQtB7HSq3lmagfkWq4A5BQDSw5h1+RsesJsF5h9UkW8fRsvsqIjWfTIr+GNaiCFhrLVZtciG/fJXzwWAv16aaLHUfyspGqIvkhnXGnMXvYim2Err4/w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: unbounded relative nodelist in mpol_parse_str() corrupts
  mpol_to_str()
- [Medium] mm/mempolicy: do_mbind() passes unfiltered nmask to
  queue_pages_range()
--

commit 4612247dcec993fcd7fe49d2290b157491d72e50
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: keep interleave and tmpfs mount policies on common memory

This commit restricts boot interleave policies, weighted interleave sysfs
entries, mpol_set_nodemask(), and tmpfs mpol=3D nodelists to N_MEMORY_COMMON
so private nodes are excluded from ordinary memory policy nodemasks.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 03974f08d3ae4..0bd4a02f4393c 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c

[ ... ]

> @@ -439,9 +439,15 @@ static int mpol_set_nodemask(struct mempolicy *pol,
>  	if (!pol || pol->mode =3D=3D MPOL_LOCAL)
>  		return 0;
> =20
> -	/* Check N_MEMORY */
> +	/* Check N_MEMORY_COMMON */
>  	nodes_and(nsc->mask1,
> -		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
> +		  cpuset_current_mems_allowed, node_states[N_MEMORY_COMMON]);
> +	/*
> +	 * Memory hot-remove can leave the cpuset with no common node for a
> +	 * moment. A relative mask cannot be folded onto an empty set.
> +	 */
> +	if (nodes_empty(nsc->mask1))
> +		return -EINVAL;

[Severity: Medium]
Does do_mbind() still pass the unfiltered user nmask to queue_pages_range()
after mpol_set_nodemask() strips private nodes from new->nodes?

Before this change, N_MEMORY could only drop memoryless nodes, which cannot
hold mapped folios. With N_MEMORY_COMMON, mpol_set_nodemask() strips private
nodes into new->nodes without updating nmask, and do_mbind() still passes
that unfiltered nmask to queue_pages_range().

Because queue_folio_required() tests folio_nid(folio) against qp->nmask with
MPOL_MF_INVERT, folios on a stripped private node are skipped. An mbind()
with MPOL_BIND across a common and private node and MPOL_MF_MOVE |
MPOL_MF_STRICT leaves folios stranded on the private node and returns 0.

Passing (new && new->mode !=3D MPOL_LOCAL) ? &new->nodes : nmask to
queue_pages_range() would align migration with the effective policy nodemas=
k.

[ ... ]

> @@ -3545,6 +3549,11 @@ int mpol_parse_str(char *str, struct mempolicy **m=
pol)
>  			goto out;
>  	}
> =20
> +	/* A relative nodelist names positions in the allowed set, not nodes. */
> +	if (nodelist && !(mode_flags & MPOL_F_RELATIVE_NODES) &&
> +	    !nodes_subset(nodes, node_states[N_MEMORY_COMMON]))
> +		goto out;
> +
>  	new =3D mpol_new(mode, mode_flags, &nodes);
>  	if (IS_ERR(new))
>  		goto out;

[Severity: Medium]
Can skipping the subset check for MPOL_F_RELATIVE_NODES cause mpol_to_str()
to emit a malformed mount option?

Previously, nodes_subset(nodes, node_states[N_MEMORY]) bounded every parsed
bit to < nr_node_ids. With that check skipped for relative policies,
nodelist_parse() accepts any bit below MAX_NUMNODES and mpol_parse_str()
stores the mask directly in new->nodes.

In mpol_to_str(), !nodes_empty(nodes) tests MAX_NUMNODES bits while
nodemask_pr_args(&nodes) caps %*pbl formatting at nr_node_ids bits via
__nodemask_pr_numnodes().

Mounting tmpfs with a relative nodelist whose positions are all >=3D
nr_node_ids succeeds, but reading /proc/mounts emits a trailing colon with
an empty nodelist (for example mpol=3Dbind=3Drelative:), which fails on rem=
ount.
Mixed lists silently drop positions >=3D nr_node_ids.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D5

