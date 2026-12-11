Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD0C2606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf144uae
Received: by kanga.kvack.org (Postfix)
	id 691706B0626; Fri, 11 Dec 2026 02:06:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 641F96B0629; Fri, 11 Dec 2026 02:06:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50A4E6B062A; Fri, 11 Dec 2026 02:06:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 248516B0626
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:15 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ACEEF4096D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:14 +0000 (UTC)
X-FDA: 85530818268.24.BB666C2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9130D100012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:12 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qf144uae;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972772;
	b=IrVIsB//IWA18pmam/n2bbOoeYnK+qcoJca/LriVoouLwFVivYZECgB8bcmWmVMcmgLqgX
	DMo6jHp4RU10FlbuQEhr/lfapDnp9cvcfQF5bJ0+yGgXvCZXNIUTUv13+xYIXEh2RbEVC+
	KhfG7AZIr/4XgveLU/sb+yIsB8txX3g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972772;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wxChI6M8ZPwSxDHgBnPsOqHi4lHqD0NJGgbsx6iyh7g=;
	b=Ytw5XR73n+/8lduckQFRKbDjBE68TQAgL0IyHCN/CR8DXV7TN+9TYJY0egp400D9pxeY6K
	oItLghT4+QmlAYhRL+dX2TqXqsXHboQTXolv+ZW6mfQ5kvwGdW4K7Nl0IGRfw86DRomcZq
	1nJlNEhyx01qzG87PUjw3u2t0qVL/gA=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qf144uae;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9BA445C52;
	Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972765;
	b=EKpD6CoyoMKPsaPprGMO9+Eq1c6NYf36Xb0UX4wYcji4vl7vxujxhkbfbOdTEd42HyGn
	 CWGHRgIK/a7nvh/bLeS2MzFdjzTfsF/vswD9HX2g7t7TsjJwng/CEzX8SkZgFMqMWUAfG
	 sWlUhpVRZXNbwzScSWsSQvOHpDOaOx6vC94ZZ4tV4xzXA7+LZe8hF/4Yl0DtA8OIc9BmR
	 XoUBSaKXf3TCm2/POqCu/6tGN9DjpJo//bgBW7okl+kvl8wBLSKSy43yRweyRrACHa0ej
	 X8wvq8FdAwrczx3lrgrAjMUq8bVETzskyukx1J+fbiQQTYn0TGfqzYUIicvYyeCqkZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wxChI6M8ZPwSxDHgBnPsOqHi4lHqD0NJGgbsx6iyh7g=;
	b=SvPlDIkYTmeqONVyqVGsxzefnQAaiviHv4LLviBP6T4VTYqfbQNFAK09u4a4aSSKG1gO
	 rO1fi7IrZRb3qWK8nY8cDi/wxG21YMyK9mqiGsembjxuAcm17fhE/FT05lEkNfIA0Or5T
	 kyW+7IDIb5atQLwK7stIBtd4LIzgj7fbCePgmOHY2uS2v2kcHnpPG1o1VoF2Q0MmhH4A0
	 AAMQcR5jRVt8nPzxocnJB2LgUcKG6Ut8eylxkBrGklPZCIaETeq29xKzQCzX5W0WhoP3A
	 BC353s83BdVLjyBoLEWRj6zy+n0BJpLw4JG4iwkIEValAUuVHrS79wwTwGU/lSz8xEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87B881F02808;
	Fri, 11 Dec 2026 07:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972765;
	bh=wxChI6M8ZPwSxDHgBnPsOqHi4lHqD0NJGgbsx6iyh7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qf144uaedxFnenEmVVGF/rbmecX8eo6Xn1HA42ne40hdf6XyragUNADPDcEFO6mmd
	 0Xyd3CVztslnFqTSRQ7c610zFjYOvWkWi4h1EoPd0dwAZmb+/3Pom963QWZxzb3U3T
	 2aVTzm9AlnXKyg8qKn4a6S5R8QpTrA62d5V2pG3umCFLNnwv1K6xNfBQxP0fDhj1WG
	 of/HutIlLaW4wI8Obs9twU+xoxfXMjovFROrEqi5LCmxuBYMimAae5jXlPA2fuKNE8
	 XV+RwVo8N6qpfJT+LNRa6G9gZTUJ8CV3uP1JcL1ALOh3lBjWv3T6LI/i2YDGGVpc7j
	 +8u036xLeq3bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA79152653;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:18 -0500
Subject: [PATCH v7 32/65] cgroup/cpuset: inherit common memory when a
 nodemask is private only
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-32-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=9873;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=VsKvePxGpTdE/8GZPovweWsp1DJpP+bvWkYB0KqdpKw=;
 b=wfZXnuxIb+L/7Q2oIu/lzOCaPpvg3I9H7XYJtk0zvE+iIoQmDIJMOfQuCCsiBnYGP03sArZ6E
 EjfZA7Z8UYUBVoA8mNuwiUnXhKtnedzJKuFSkN/Z3KjkXQmHXzyiPoj
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9130D100012
X-Rspamd-Server: rspam03
X-Stat-Signature: nzh9k86ifoc7g9kqmd5wagcswjcoy4uy
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972772-862831
X-HE-Meta: U2FsdGVkX19kDLolCgMhleWXEz8QMtC9H/CpYiF9gXsk/7LhxPa9jSkH7LtuRhfv/5plDUTqClQ6YfXvrE6eYiYo1VOf5uGR68XSg1eJhIgNHYw7xUAUEcFT/CwLxanlI1vM6uDjwA8Pxim4A6gDsDlFrSqKnFJppTQeLx521eSCZwbWQoxg3Qs5L1+WKRe2jVdG5O4gYBgK/IzUXxQkwbURGJ81ynHeBUt619mhEjAp/MENnCbPmkFLJ9PopmBYV5h7edZcx8UmTPQGzxJA1iM6P85QhibwdPpn4KZdZqoyaAI4GiiSv8CJ8Wvrt6g1E5yqaUY2DVOkP+fOHCuZ3HwlF5QfRPT/x2JtT4/0yPkO3PXy/f08PXqUQUrYNMFjlCbi9DssqF/kIFp5u0RA1Afl9WRoHYAgQtjrDNIkUTmrJE/nA07kQPYqx+z4qijvncBI+Tvo62sBY7o9acVf+51L32JwEZjfyrk2mOTT2oEuhnbpUza4YE9Lx2LfTYkcVPW6B4MOZwC6fLqlNwlLHl3w7JQHOwbA1VgwTGXSXe8ZR3PE+AJF5bWZ3plChsNi2S0fL8zM3M9YTWzyn7K9pU2IPE78YYyAgEGizW+mlkC9zUFYHCg89axhi9zBtkevrYT1jiOd9ImJ0husJ3nBSDhoTs07uLYcldzpYR8PH94bFAKGsePW7gxvhtx6leThG2pCO/rRg1dEPteTMWOJGz3B8xsWj0rBCgKJm6bE9TZqtp+83cFXlh/NUTx7Z9WWCHA0Cu78j2qjl64Z16ZAe9Um+4Smj57Zm+h8QEN5lECqnzRLw3Tinr0LFqUUiAABt/y2LjtKhc9L+P+C9BN/9AMzMnH+RhGYj9jEYQzBMWRfkZMSZ4dvg9NJLG+Uv8BNQSm9VqbklU2sLbi0CF30hvrY3tbimO6TiU3V/Cn9KhG8MgyTC+Gh8rG9j6LQ3FqKQfI1e5rpnsJZIOsvpNE
 3TfQwE3S
 1ekqRH3+jQ2pn5iUzCsYl5iZO9cFhA0VK1eORAd9zojpvJ30w1HfrrzzCWyBFwhydGJfQ0iYRJfVhEuOjK3iTKAyjKoSvqokoobaFQ/CNfsKqFUS0puCNcUmyEX3LwzPNW89kdQ0l+kZNLgpnoKo7ncP6jaDn6r3C88/yv9Gq22GkJk4IG/ZE2y57Hr7IcbI0vpETpM5E4u1hklLrl4Nhb+BaJxIN/MU73fErHahUh38WiIVvO8fHyNSTdkUfwiysGpZwnuWmj3CBOTlGKRhr7sKUJc6z2pOXCl6/numNx0B7KNW/xKVce83evOfnaYE2wrxcKs3bwAcRjZDAQZ1vDGJBozIa0EWCOWjwZcPrmCx/uE6GtyCEsWGUthVo5T29jip4tUDWuwO72ix8p18gVjYDT0xjoGAFXFHtZu7YVK1oo7f96lwlENL68pUmItQBsbVACsFUztx+MqVxYqjCib7uHSHOasny9W1Q8JwHOHOGvyE50pREqSOANSMzeTJLPTo/S3l7sCk/BHXVXqrILBo1p8QJY0eO9QtgQ6PVw6H+ODm4+FGZv/J4AMbv7kodVD+SLBLUfET5XjBGDtOeBbkKjeAiz/5hLm/TDQVZifYkrB1wYA7xRVJJqpnSggs3IhzHOYP1nCoNZShewOHM7qORTgobT0bbRZjON96gd8/VGarw6G1auFCqHVLa7H1hOfJpKB6n66kMqcWJ+DITThMIcZgX1lJQ07DAHmwZ77EYT2EGNuLdWMy8q1V2FbJqgnjb/afvXtfxDcA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

cpuset.mems governs every N_MEMORY node, but ordinary allocations
can use only N_MEMORY_COMMON memory.

An effective mask without N_MEMORY_COMMON nodes creates an unsatisfiable
condition for ordinary system allocations, such as page tables. This
can cause an unsatisfiable OOM or an infinite fault retry loop.

Treat a cpuset.mems mask without a common memory node as a condition
to inherit the parent's common memory nodes.

The inheritance behavior differs subtly between v1 and v2:

operation                             v1              v2
 write {}, no tasks                 remain empty    inherit all
 write {}, populated                -ENOSPC         inherit all
 write {private}                    -ENOSPC         inherit common
 write {outside parent}             -EACCES         inherit common
 write {common, private}             normal intersection in both modes
 task attach w/ {private}           -ENOSPC         use effective mask
 {common, private}, unplug common   clear & move    keep & add common

In the v2 {private} case, the cpuset inherits only the parent's common
nodes and gains no access to unrelated private nodes. A request naming
no node the parent allows does the same. Systems without private nodes
are entirely unchanged by this commit.

An actual empty request still inherits the parent's full effective mask.

Example: (C=common, P=private)
  parent.cpuset.mems = {C0, C1, P2, P3}
  child.cpuset.mems  = {C0, P2}

  /* User sets private-only mask */
  echo {P2} > child.cpuset.mems
  child.cpuset.mems  = P2
  child.cpuset.effective_mems = {C0, C1, P2}

      or

  /* Hot-unplug removes C0 */
  hotunplug {C0}
  child.cpuset.mems  = {C0, P2}
  child.cpuset.effective_mems = {C1, P2}

      or

  /* User clears the nodemask entirely */
  echo {} > child.cpuset.mems
  child.cpuset.effective_mems => {C0, C1, P2, P3}

Private nodes are thus non-inheritable unless the nodemask is empty.

Rejecting a private-only nodemask in v2 would be confusing (-EINVAL
on a valid node) and inconsistent with hotplug, which can still leave
a cpuset with only private memory. Resolve every case the same way:
effective_mems inherits only the common nodes.

Reject a private-only mask in v1 even if no task is attached: there is
no inherited common fallback for future tasks. If hot-unplug leaves a
v1 cpuset with only private memory, move its tasks to an ancestor.

Automatic memory migration remaps only common nodes. Private nodes are
never destinations, and migration does not touch pages on them. Strip
private nodes from both masks before comparing them: a private node
left in the source mask would shift the positional remap in
do_migrate_pages() and move pages off a common node the cpuset still
allows, and a change of private nodes alone would queue a migration
with nothing to move.

In guarantee_online_mems(), select an ancestor with effective common
memory. This keeps the task's mems_allowed usable between offlining
the last common node and updating the cpuset masks.

Take only the ancestor's common nodes, and keep the cpuset's own
private nodes. The ancestor's private nodes were never granted to
the cpuset, so they're not inherited.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/cgroup/cpuset.c | 90 +++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 70 insertions(+), 20 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 089f22e4a71a..fd4ed5395359 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -534,22 +534,30 @@ static void guarantee_active_cpus(struct task_struct *tsk,
 
 /*
  * Return in *pmask the portion of a cpusets's mems_allowed that
- * are online, with memory.  If none are online with memory, walk
- * up the cpuset hierarchy until we find one that does have some
- * online mems.  The top cpuset always has some mems online. With v2,
+ * are online, with memory.  If none of them is common memory, walk
+ * up the cpuset hierarchy until we find one that does have some.
+ * The top cpuset always has some common memory online. With v2,
  * effective_mems should always contain online memory nodes except
  * during the transition period where a memory node hotunplug operation
  * is in progress.
  *
- * One way or another, we guarantee to return some non-empty subset
- * of node_states[N_MEMORY].
+ * One way or another, we guarantee to return some subset of
+ * node_states[N_MEMORY] that includes common memory. Only the common nodes
+ * of an ancestor are taken: its private nodes were not granted to @cs.
  *
  * Call with callback_lock or cpuset_mutex held.
  */
 static void guarantee_online_mems(struct cpuset *cs, nodemask_t *pmask)
 {
-	while (!nodes_and(*pmask, cs->effective_mems, node_states[N_MEMORY]))
-		cs = parent_cs(cs);
+	struct cpuset *anc = cs;
+	nodemask_t private;
+
+	while (!nodes_and(*pmask, anc->effective_mems,
+			  node_states[N_MEMORY_COMMON]))
+		anc = parent_cs(anc);
+
+	nodes_and(private, cs->effective_mems, node_states[N_MEMORY_PRIVATE]);
+	nodes_or(*pmask, *pmask, private);
 }
 
 /**
@@ -1688,22 +1696,40 @@ static void compute_effective_cpumask(struct cpumask *new_cpus,
 		cpumask_copy(new_cpus, parent->effective_cpus);
 }
 
+/* @mems names private memory nodes but no common memory node. */
+static bool mems_private_only(const nodemask_t *mems)
+{
+	return nodes_intersects(*mems, node_states[N_MEMORY_PRIVATE]) &&
+	       !nodes_intersects(*mems, node_states[N_MEMORY_COMMON]);
+}
+
 /**
  * compute_effective_nodemask - Compute the effective nodemask of the cpuset
  * @new_mems: the temp variable for the new effective_mems mask
  * @cs: the cpuset the need to recompute the new effective_mems mask
  * @parent: the parent cpuset
  *
- * For v2, the parent's effective_mems is inherited if nodemask is empty.
+ * A nodemask whose memory is all private cannot serve an ordinary allocation.
+ * In v2, a non-empty request retains the requested nodes granted by the parent
+ * and inherits the parent's nodes other than private ones.
+ * In v1, cpuset_hotplug_update_tasks() empties such a mask, so the tasks move
+ * to an ancestor.
  */
 static void compute_effective_nodemask(nodemask_t *new_mems,
 				       struct cpuset *cs, struct cpuset *parent)
 {
-	bool has_mems;
+	nodemask_t inherited;
 
-	has_mems = nodes_and(*new_mems, cs->mems_allowed, parent->effective_mems);
-	if (!has_mems && is_in_v2_mode())
+	nodes_and(*new_mems, cs->mems_allowed, parent->effective_mems);
+	if (!is_in_v2_mode())
+		return;
+	if (nodes_empty(cs->mems_allowed)) {
 		nodes_copy(*new_mems, parent->effective_mems);
+	} else if (nodes_empty(*new_mems) || mems_private_only(new_mems)) {
+		nodes_andnot(inherited, parent->effective_mems,
+			     node_states[N_MEMORY_PRIVATE]);
+		nodes_or(*new_mems, *new_mems, inherited);
+	}
 }
 
 /*
@@ -2688,15 +2714,27 @@ static void cpuset_migrate_mm(struct mm_struct *mm, const nodemask_t *from,
 	}
 
 	mwork = kzalloc_obj(*mwork);
-	if (mwork) {
-		mwork->mm = mm;
-		mwork->from = *from;
-		mwork->to = *to;
-		INIT_WORK(&mwork->work, cpuset_migrate_mm_workfn);
-		queue_work(cpuset_migrate_mm_wq, &mwork->work);
-	} else {
+	if (!mwork) {
 		mmput(mm);
+		return;
 	}
+
+	/*
+	 * Private nodes are never migration destinations, and migration
+	 * leaves pages on them alone. Remap only common nodes, so a private
+	 * node in one mask cannot shift the positional remap of the others.
+	 */
+	nodes_andnot(mwork->from, *from, node_states[N_MEMORY_PRIVATE]);
+	nodes_andnot(mwork->to, *to, node_states[N_MEMORY_PRIVATE]);
+	if (nodes_equal(mwork->from, mwork->to)) {
+		kfree(mwork);
+		mmput(mm);
+		return;
+	}
+
+	mwork->mm = mm;
+	INIT_WORK(&mwork->work, cpuset_migrate_mm_workfn);
+	queue_work(cpuset_migrate_mm_wq, &mwork->work);
 }
 
 static void flush_migrate_mm_task_workfn(struct callback_head *head)
@@ -2904,6 +2942,14 @@ static int update_nodemask(struct cpuset *cs, struct cpuset *trialcs,
 			  top_cpuset.mems_allowed))
 		return -EINVAL;
 
+	/*
+	 * In v1, if a mask has no common memory nodes, it's treated as empty
+	 * because there is no effective-mems inherited fallback. As a result,
+	 * we treat this state the same as-if there was no memory at all.
+	 */
+	if (!is_in_v2_mode() && mems_private_only(&trialcs->mems_allowed))
+		return -ENOSPC;
+
 	/* No change? nothing to do */
 	if (nodes_equal(cs->mems_allowed, trialcs->mems_allowed))
 		return 0;
@@ -3094,7 +3140,7 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 
 /*
  * Check to see if a cpuset can accept a new task
- * For v1, cpus_allowed and mems_allowed can't be empty.
+ * For v1, cpus_allowed can't be empty and mems_allowed must have common memory.
  * For v2, effective_cpus can't be empty.
  * Note that in v1, effective_cpus = cpus_allowed.
  *
@@ -3107,7 +3153,8 @@ static int cpuset_can_attach_check(struct cpuset *cs, struct cpuset *oldcs,
 	bool cpus_updated, mems_updated;
 
 	if (cpumask_empty(cs->effective_cpus) ||
-	   (!is_in_v2_mode() && nodes_empty(cs->mems_allowed)))
+	   (!is_in_v2_mode() && (nodes_empty(cs->mems_allowed) ||
+				 mems_private_only(&cs->mems_allowed))))
 		return -ENOSPC;
 
 	if (!oldcs)
@@ -3992,6 +4039,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	parent = parent_cs(cs);
 	compute_effective_cpumask(&new_cpus, cs, parent);
 	compute_effective_nodemask(&new_mems, cs, parent);
+	/* A legacy cpuset left with only private memory moves its tasks. */
+	if (!is_in_v2_mode() && mems_private_only(&new_mems))
+		nodes_clear(new_mems);
 
 	if (!tmp || !cs->partition_root_state)
 		goto update_tasks;

-- 
2.56.1



