Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1AF3606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duXJk/h/
Received: by kanga.kvack.org (Postfix)
	id CFE676B070D; Fri, 11 Dec 2026 08:19:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD5A96B070E; Fri, 11 Dec 2026 08:19:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEB186B070F; Fri, 11 Dec 2026 08:19:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8ABE16B070D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:19:05 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A7C9AA0AB1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:19:04 +0000 (UTC)
X-FDA: 85531757808.08.9AA735E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id D73A61C0010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:19:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="duXJk/h/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796995143;
	b=gdE4Zj4p3kmug4YjGuEyHNbBTxujlOrehuMN195O14RBKijqohiMrLCiyecxP5q+yDhEvg
	L/JmTqsKHN6vyk7/M9TVGI0hh4aQPyjY2aNMj6GG5vpWF3vOa/5H4+goprYDI0CUpjWmdO
	5aF0su6oTZuMVfMW/NKAS/8R2D/DYMU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796995143;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w6ryxGndIu1HreN7MpZA4oAHwxKTRjeoSsPmMWgEq+Q=;
	b=iMDrEsrd2t5Xkn1C1RAr2h9OMHPTR/BdDeyeNMTFTbO8QulTIjd+9VGMcxxxQArtPwz7fn
	PSJI/7e0xYZ2stpNe/E/h6O45Ui8tNRVZ7KZYzxN9RbOCqrL33157qrTzYBiRIudVL9YJn
	A57weMyUCRGte/wILXG5j5wkixnsV14=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="duXJk/h/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0B5943E29;
	Fri, 11 Dec 2026 13:19:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BC71F0093B;
	Fri, 11 Dec 2026 13:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995141;
	bh=w6ryxGndIu1HreN7MpZA4oAHwxKTRjeoSsPmMWgEq+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=duXJk/h/Q5Yl0FSg8qN1MMYZ1afaLaTjup5g3en5XhYZxamxBBe1wx4UbmqLx5AZi
	 Xjo8DNoNhPUJnKGZ6ucNXEfuZng88o901XknzYMp1/4YlGUzn4s4q99pxSqTzqOkYj
	 0onNeVC25SlD7aVWJjnPvMZIiEf2U4WZFQnIPzxNpeD5Y3QK1EKchFDzuzc522jmMs
	 a3qNG482+LwaEvPqoxnl2pekrTp1UeKjvVVW0o+VB3DQHrOgg9lMpxFE34qw9UCGAZ
	 7ngaA9+Uqc/F4pRgaEwLvqanDekXX5a47NNmSXOIKBE0cndLzSoiEcCr1H8frAgV8U
	 bkBuMY1MHQo3w==
Message-ID: <sashiko-outbox-263488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 34/65] cgroup/cpuset: ignore private nodes when
 matching OOM victims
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
In-Reply-To: <20261211-private-numa-nodes-v7-34-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-34-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:18:57 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wsdoofzs4enr74u3dwjaogfufbajqmm5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D73A61C0010
X-HE-Tag: 1796995142-53517
X-HE-Meta: U2FsdGVkX1+1CXrZ9BTCdT1X+s5KY3p299UaO7YZdw3vug9bLJfvly/dvuj+0y0I1cpZp7r+cQ7bzuQLiRJD7//I4E5B/eXbgj4m2OCcndRRWZTYO/nhdv20eM4K7M+3dPp+hiOoCGEUA6XRjgSxMn6YPLLo5kXDr2O5hOCcOmhorb4mUvtplGZEr9hxiFqr5DMx7GzEzLPB6iJDhwLPTN8/461BfDUos3hEVIe2pmeI61lH3K+J59jCup2LJ5VhgUS+xlz8++MaWT3sxOoaUz/Q9zgtPK0Cd9I9ANrf3iGYT1yStG3KZgZfYN1rL0t0FhcUau9GE4MQ2637cBgMbiadGSV7urASSVIlrfYyVCgW6tVHxy6JUok29q5HN1/ZOf4Z+fXn0AYN+wmMeejXx26BOFsewD27ByiGh+EmdrVlKDR41M6BaCnQf11UjV1ZG+QXyHNpByvufXEaMuJ7FTOqjWt6ZGMUKC+zcfG7iOEdk/VYyJXXyFoQIDq+lr1b+BnFzupqARmaxa1eeG9jojIgbqcHmFxbGVsF/Yx1Je1EGYBBmInGHAi4dVwhQVH0TZxAxUIDU4RmSNf0UC6uNxZFrnzBNIpkWHF/VTZWMjaNYX7YeBsuRB5Cbw/MI6AuLoRSARRLw9ySuGeNpEjXxqEPZmyItqrM7zKmvhk6vHBR90XpC+4BiteGyhAWUPJJcstU39jrq/q/P7yyIsoutR8V4XtqexIyFFUeuYUC749QeNOpVZlyi+mKY0pXBEEJ7CcR0UkjJvjn5O+E3Z3z7PkT9V5KxlBLJBN3B9DofqCw/q2T55p9hrE4FEndYaFh50VONrDqjc1Rn1YNHJqmPu/ZyVO9rhbEwNwIZ/AYliL1DXN+Q2IEZQpsYvmfpas1JgWbrkdTfbOyOSGNRnYr2oRA2X0/qVZNpkujSSoQ9Guwx06qNjVViEqitP//SeF+MwuaYkCjvX2/IXbkI6T
 MDn2cdUZ
 ELIPIZ8Lw9MdmRA68nlJKPSgllklUcXdD7menxPBYqRn39AeFTqZhUAklv1fQiCjj199EV1eozAsFOhUnE5qKqFDXJRPm03oIfXmJWhgQaAzXYKYxzxsgdl0FKUxVLZJCGMU0qLn+wOPRjSXSpmCFB7JssTY10Em44FSuBlhV/3ZZKulAX7Kxi/In8XpI9LSinQTdsE/mtK9xUsy7vrKH/r2ZGgvNT2fIFauXxAp1BNbvmyNhoF7OUaFK1yM0GvlPijMfSEEvYLMfV0W/n+qwaYSGbeE+yhGy8WHKfNyz1WjB2L/BwdAaofkVRMVfckB1PSEa+IuuCsfmWOW+aVf+T0ymGXMxd5BT5mTlDdB3bQMOANqibPcOs/ukuQJse5QouVEMPAd78HBAGFt4cy4WvsPp63XripOeRqhBgQW71x/Bssrz3Pad/gUZHt3Wuh72h+Wqf/iy/8vJ86ZQgRDpo60n6vE0o/pbMZMYqAq1jm59DWP46nLOct2mx710rOhOTdxZVbFzWdcJjCaClTEhsGNnoZPI5tYMK4OhYnVdZeguPmZMmcZAY7km8/kRvHbBkU5kcetaKblXdgj3/F2bkFhIBnFVsCP/ni0F5NMcZOZfF4mtMAoreMRdzVYM2Dsxgf9vQ/J430cxQZuM/vIFgCe/s/WBc7IAnA/Si2hsLqlqwrKeoEqrQu5o2k3LSFQVkWB7/KdOf1x3jZbWlOn3uTMLeqicrpIvEh2BrCjsG5sTL0jCHesQkZSPG5gnJi6qn0TnvawlM9zVx/vAEWxjRZ7OVJRBffrYw5vEi9vPOh5auh4OwE+N/aj2YRrFQ4t/tUQdPxcvYDjsm9PrIcZJs8m2tqYOcxcpFt8h1Pkso2VRa96jPHPSligs1SdFS9vGKsxg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] cgroup/cpuset: OOM panic on hot-unplug in
  cpuset_mems_allowed_intersects()
--

commit b7733aeaabd7cb7d94773cf01abeff26581dd09b
Author: Gregory Price (Meta) <gourry@gourry.net>

cgroup/cpuset: ignore private nodes when matching OOM victims

This commit restricts cpuset_mems_allowed_intersects() to common memory
nodes so that private nodes shared between cpusets do not make unrelated
tasks eligible as OOM victims.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 8be1a555d16bb..8811ded41f490 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -4647,15 +4647,18 @@ int cpuset_mem_spread_node(void)
>   * @tsk2: pointer to task_struct of some other task.
>   *
>   * Description: Return true if @tsk1's mems_allowed intersects the
> - * mems_allowed of @tsk2.  Used by the OOM killer to determine if
> - * one of the task's memory usage might impact the memory available
> - * to the other.
> + * mems_allowed of @tsk2 on common memory nodes.  Used by the OOM
> + * killer to determine if one of the task's memory usage might impact the
> + * memory available to the other.
>   **/
> =20
>  int cpuset_mems_allowed_intersects(const struct task_struct *tsk1,
>  				   const struct task_struct *tsk2)
>  {
> -	return nodes_intersects(tsk1->mems_allowed, tsk2->mems_allowed);
> +	nodemask_t shared;
> +
> +	nodes_and(shared, tsk1->mems_allowed, tsk2->mems_allowed);
> +	return nodes_intersects(shared, node_states[N_MEMORY_COMMON]);
>  }

[Severity: High]
Can intersecting with node_states[N_MEMORY_COMMON] cause an OOM panic
during memory hot-unplug?

When a cpuset's last common memory node is offlined, offline_pages()
clears it from node_states[N_MEMORY_COMMON] and rebuilds zonelists before
updating tasks' mems_allowed (and cpuset v1 defers migrating tasks out of
an emptied cpuset to a workqueue via cpuset1_hotplug_update_tasks()).

CPU0                              CPU1
offline_pages()
  node_clear_memory_state(node)
  build_all_zonelists(NULL)
  kcompactd_stop() / kswapd_stop()
                                  __alloc_pages_slowpath()
                                    __alloc_pages_may_oom()
                                      out_of_memory()
                                        select_bad_process()
                                          cpuset_mems_allowed_intersects()
                                            <-- returns 0 for every task
                                        panic("System is deadlocked...")
  node_notify(NODE_REMOVED_LAST_MEMORY)
    cpuset_handle_hotplug()

In that window, a __GFP_HARDWALL allocation started after
build_all_zonelists() passes check_retry_cpuset() and
check_retry_zonelist() and enters out_of_memory() with only the offlined
node (and any private nodes) in current->mems_allowed.

Because current->mems_allowed has no bits in node_states[N_MEMORY_COMMON],
cpuset_mems_allowed_intersects() returns 0 for every task including
current.  select_bad_process() then finds no victim and out_of_memory()
panics the system, even on systems with no private nodes.

Would masking out node_states[N_MEMORY_PRIVATE] with nodes_andnot() and
returning !nodes_empty(shared) avoid rejecting just-offlined common nodes
while still ignoring online private nodes?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D34

