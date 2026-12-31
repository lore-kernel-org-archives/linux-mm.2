Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9025606A68B
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mE7lDTSO
Received: by kanga.kvack.org (Postfix)
	id BE0096B05B6; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6A2A6B05B7; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA6436B05B8; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 870D06B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:38:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A383CA01D7
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:28 +0000 (UTC)
X-FDA: 85602568296.20.C3595CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 28CE6100009
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:38:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=mE7lDTSO;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798681107;
	b=2B5tgPJhcwzYOQ9AdyXOvXQqOxaKnTr6aat0rGf90zjpNHn3UPM6wXltkRwi9wnVFrQXqy
	yrlNhBKzVzS02va9R3lnpQ02WgZ2z3PZ3uI8R773FYK4KaLH1EtfXCaoAHYnnA00pStYJ3
	ybSIP3yLTgCr0whNYOXVK9zpPwnKgqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798681107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=EzEu5EmvkAEcWZCwV2bpKeAYm0UrnDj5CgPglN3jILs=;
	b=8iDzgsAVXp9g3pADljippO+cJWlfp0T1pucsUn7F5PVNV0SkNN/uQCjumjX8wknMkZ678C
	g2mjdeJYxMgWjhTm7+7gIgO3V3WvUBbNF5ocM0WAIkB6rRkyOQmAmPWgwro4vyaolI0tJ+
	JNgKybWAGLJPtNYJe5bwoIDZUN5jUUk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=mE7lDTSO;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71A0E430A0;
	Thu, 31 Dec 2026 01:38:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43EA51F000E7;
	Thu, 31 Dec 2026 01:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681106;
	bh=EzEu5EmvkAEcWZCwV2bpKeAYm0UrnDj5CgPglN3jILs=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=mE7lDTSOsN6WB8/L7cm02JwOXgAKC0Iia8rJYGk6+w/YOXG3GJfEbR1m+3cApyjmE
	 cVpqOT73wSwrEeXvX2m7uEA3T+ttcq8QmI3d0LYqhI/0gADXPMlo5MIOaMAMlq2NDc
	 DUQEswrGFgj3WlbNaHUUfy0x4+Bia6JoVG1HX2lM=
Date: Wed, 30 Dec 2026 17:38:25 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, Roman Gushchin <roman@kernel.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.2@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 2/4] memcg: make memcg_wq WQ_MEM_RECLAIM
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ahm9wh3udtsgpujhera8pybchk3cxkd9
X-Rspamd-Queue-Id: 28CE6100009
X-HE-Tag: 1798681107-561339
X-HE-Meta: U2FsdGVkX19aieCvDzdKqwF6zkgH4QYO7qdIwAAyxoAs9n3De3UmZK3lefJ4mQyY6ayw8hiN3w8dsLRjUwmq+yNZwZ6/HpckWd43lMSJKogNv4rutkyuX+fSVu+ZQAs+kTJXwutyl/HE243ZSZDQUCIKwYS/lazL4hLA/iwFBu9iUCgJR8YZTieOYKCNUonEI72FpZcjN9yljoojnc1qsyTICEtckSTnR93jtpG/uMOP1bPd/QF0/nQrlnZq1rLV7LxbWXKqr8fsaA2VFu7HA3AdRN6b8l4w24HcY2Ql7M2E0MqDHdiJSrVod80AuF1HhVWtR4OWcvSUCFh1gPprpAEH0XVJtmeYA3CFX3JLwIOt2H2jkQSBeZvLB3v7RiK08oBGQTrh8+z8E3JAQnB11OGjzl7pqsBHUmOiZYerNsZu9Rlun81hGox0F7fD2rB/pqJDePY1BCz4+QO3LeH4mGyQZoWOQj+hDT3EzczOlArzNJ+NTYi9m1L8lfgu38p19RxUQSriuP2pPar5rkJnd2HN79TPKbG1mWSTj9nQtOTHVaz3h7ggbcbd5BU6dMHX1WRIZEovPATfNnqGGK0d9vz3Hg52Nvr3sSQpCU0hEMvEpsJmfATlCA0RVosfsnSKlfS0wwWxT4juctACmm3dI5sYzui9Q81QbgrXBCtS//jRpocUpwEokIi9Is60Co+d1qGK3+XfxptEpB6VbBgQ8YPnExC42IS43wW8+7VbQLHtHs0RzxDo+mb7RHnLun+QfTw9qikGR6BuJ1pAjsqz67fyUYKENQMSxX2bGGC6gboijGCxOpU5JRoNYebSa8YbSSumlzXT+E44vWPosr0wlUu2l2UIKWpawzgboAqocDuqVpCvgCLbb+mCMTXqqNYLg9EAthh1GKQxLjs/jJdPfqM2pfdHILP5+MPIbjfuLa98e7SL7Rokm2LTv1xOk0WDArXcWPRKhxHbc/25tJR
 tZv64IxR
 jYd9e02lZg67+dCNCxoGV7DFD3BmeI/jYfBHoFNvJO2rqJyWSXO3TXD4+dNJ/HdGhedFySSKpwrNuX+s5P4j5HrujBqWxts1FAmMWCh69SjZQqY+15idAEisiQe/z5xa/JNs3dP01W4FRk30VbTFoJWlXdMhoBB6zZyur730nQn5PZhmxWR9CLZt/0lEeRQIkYfdKtqagSwOfz56LqBlLcDfw2JB094qKhELma767nF3di1KvVcbhxOCpCS2bMHOl02RaIz+Dh65kzuSnaZpg12U35J5A8HpnkKziX2Sv8pVIX0eBlZWjrggv9zWBaOiSfzHkc+Z7JZ0/Czt8bPlFUcttaYr8XWjriu64bcV+cD08tROpDftIcMaeSLlZyd8URgm2NqkU8XQXw0NvrXq58ZYOzpShwy5FPCXDq1fml2E411QRcQesG9y/ye9aJc66ikvBeeaYiP7nkRiAy1YHMtQAUDoUmNq2hv6nmTPBzelrfx25yBzF/Qry64vhFoMGNfhpVzJWxoBuWKdO1ZZw8FpF2hV/1xNGEIJsmA0CJzRWJENgVcYaqxj6+6GZpS9a8W6G3pn6kkmjC5tHNKOtJR/415gM35vKyUWUyIpUVyX21nh0nYd5yjJmYP3tI4Xon537gqsv1V+/jXb4UADsyY7RaOwNulE8xCJcQRMpNQUtq/iy4Jk2LWjd0eYDQW2sVK4muu6leIyl/zoPblL8vcs9AQkksPW/1J2DnFNGjHGTNY7x5ohldDOUquIrEdSTmwBWnqzl4SEfIklnEf9uXhmrsaicSEkye7gA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Michal Hocko <mhocko@suse.com>

memcg_wq is used to drain pcp cache charges. This is called also from
the charge path which is a deep callpath of memory allocation and we
are going to wait that draining work so we shouldn't go through a system
wide WQ but rather use WQ_MEM_RECLAIM to avoid any dependencies.

Link: https://patch.msgid.link/20261230095927.237372-2-mhocko@kernel.org
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 mm/memcontrol.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/memcontrol.c~memcg-make-memcg_wq-wq_mem_reclaim
+++ a/mm/memcontrol.c
@@ -6033,7 +6033,7 @@ int __init mem_cgroup_init(void)
 	cpuhp_setup_state_nocalls(CPUHP_MM_MEMCQ_DEAD, "mm/memctrl:dead", NULL,
 				  memcg_hotplug_cpu_dead);
 
-	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU, 0);
+	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU|WQ_MEM_RECLAIM, 0);
 	WARN_ON(!memcg_wq);
 
 	for_each_possible_cpu(cpu) {
_

