Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74FB0606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaxdwI9J
Received: by kanga.kvack.org (Postfix)
	id 62DD66B05B0; Fri, 11 Dec 2026 12:44:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 605416B05B3; Fri, 11 Dec 2026 12:44:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51C6A6B05BA; Fri, 11 Dec 2026 12:44:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 24C276B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:44:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id ACBFD40AE2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:44:55 +0000 (UTC)
X-FDA: 85532427750.29.13B2D1A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id E81E240007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:44:53 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jaxdwI9J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011094;
	b=X7ubGCNBWqvrivGiumO7GolTozCRJ+mLjMWFCcJlHthotbdc96u0wfgTA56Wb4LDmx46jS
	OalV+fcR4wleIRqlHC6aF6UCUzE5j7McUg3GutVPwJuTNZeBwzFZR35N/DP8224i+3X1oA
	4hzWZCCnxH91uylRb1gvr4rLSLUZ7Es=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011094;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vh8hYxBfDpSdKJoDpoAVedW0hFlITipAkOMMuNfls+s=;
	b=kLCf1cTRMsqAGet70MdJOW7fEP4KkeEeyxGf3ThEB5eemiNuCWUpQ1M16YiPnpXb3G9/nc
	jucbOq030RGKclm4nCHeWMBxFc5ySLevqy08afwsZo4ghw52PCHpkPIWW0MlbzpNDFiIdG
	JKtOA+hMm56UAaAQi/ESCZkdViFNr8Y=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jaxdwI9J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 228B0443F9;
	Fri, 11 Dec 2026 17:44:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D451F01564;
	Fri, 11 Dec 2026 17:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011093;
	bh=Vh8hYxBfDpSdKJoDpoAVedW0hFlITipAkOMMuNfls+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jaxdwI9JlgM6RlzwTHJ3NQaV2FJ860TpNacME/9zeKen6v0PVrNyqKbcZMtiIY2SU
	 Jye6Vk44YNr38qDwAkzoIyC7FA1uedroIY/woX6VaZefD2Jg6U3vMUiNoS/ZbCvr9o
	 U/JkqlBdGj1xsFKkCh40hkbcUWWkTpRu3f38k8QXY+VN41KPHwqtmplKf7Z9VsSqN+
	 Aw4ecb1x/T8a9dzX/xZ/wtE9BrNkiWdGAnpfPyMDdbk6Ksgt8XZYlYx8c7MwFW9ped
	 YqRIobZYa7bsRRlZy+64iZWkg5s3NytkuOju+Q1YCX2ulYXEjPgnBgnw5MQ3lqhFz5
	 NFJtsamDgGR1A==
Message-ID: <sashiko-outbox-264162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 53/65] mm/vmscan: allow explicit reclaim of
 N_MEMORY_RECLAIM nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-53-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-53-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:44:47 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zregw1efmjd346yqcecyfch8nydjdi5a
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E81E240007
X-HE-Tag: 1797011093-208285
X-HE-Meta: U2FsdGVkX18LEKIIa6C/kcBdkkFSKO4kpr+08O7vyxbp38WTdMJfYnaCIVwKBo1lMDbpgkelmS83T+1Cs34Nd9MDbZS8HMej2la6bup0kv0wJEWe0yoEAxd1xW4mK7BGHVTZSw7qJQm7SvEQBVfJtaGkUlkV1+ffkMm7IBWqRPVEWOz8CvyrX04w08H3C9OovCnrKCpE5TmqHdWSrHcFiTZDiQLZIzPnHwWLFGZktwS/06cTy2Wsw94Dh2liO6ZYI6eDwYJoJfsZbj+H1oXBJZ7apgnUjgf/CuHSd6RZ8gOHbiL4aMpxUnFS50w8fGl9F0MPpipE1trDH1RLcXjOQHt+FJR6t4LRp78CTwFBwx/JeEXL7paalFAWo72/r0WbstvrDM6oijErMj45nVftJjPx0T664h//0o6bqAqPlaqrZh7P7lfPjetiir6iwbXcvlqknyyQMU1Px9yo6287b+llBbv41472cbQj2x8/SyV8HOh5YRMSzQx5KvOScSNuKUJR27WhCKwqlt7gUQOniguThk0oEk2piDcx46ir5rQThDDKc6/CljqKGeO4BwnPZGNYu2c6Z7G8D+Jwcipk7QgxnYKhXqQkJcd38WfU7h1gaA6nctP5TAk7lqEEf/hVCJaXi0As6S/a7hR5rouuUdsoCZ6OgFKgYDOq4oGDTdFXu6Ecthv9fYk2iCt6VNtazNsgFQ3PwVKgW8uPpOk+730QKnz6i0Q3AqKsaJNxW/2U2b5nxrh8HJcpcxgboEHzHJkJIJitHA1GhlZLTKb36ZaoS5AUlOOO3cSPzAFp96ZHskTJm8zorA5O46CrL5UdNP46Bpwt/JLCenvpzht0ahOWXHvuTuLxaO9IxZldWXUPidUzB581GjVaOOLGLruXE75/fpzpSZYDAsuv+kDPXD0OJdflURiWyCAMXvzKw5ewdY3A7RBTkIzCBvPFInVcpBoPmgb7Y46btlMKLDM
 NOzkK/5h
 6YuqiavnxXL4YL70fFmbpqwkIRJTJJxWzTMm0rJyxQC+xZ8T0cXCdn2EUiOOWprEjyDVnm6HtKtU6BtQLyC8pdvfd8/fPIwcONTkWxZS+p7WJvcxSqFVUdfs4Bf9r5H3kqK3MaDHaiov3iwNnmYyP4Xhd5qxFNHt5XF4sq++zet0bf6Vxc3yuRpboUYs7LXuu5piZlUFwbyIG4lPOXFH1KxVcB4c8yAhJ7Cd+ko8gbMEucEZImRo5BXXmPJfwdlSsAonkNegOKQt0QQ1x5u1Ahu0PXlfAJxVquc3vx6V1B0yQqQFfvUAyZfLeyhhm9VeRWcYHBwxJiwzgoKxwqhSne6G8lbmtQ8g5iafABz6UuQcx5FL9h60lpseNyG0RIcWNI9f6LD7PmX4NnhLUFfVftEcpGN9A3EIg4M2Av0W1mY5suQ6AL9An7utR3iVcMrOSJaZLxfzOGD9thGRWpQR2+wJ/0IRMMy9OPCKDKpDF2ozUO3HbXCtoHBqsW7RaWEa8DTJn2wnNk765z2QD8dQt6aHKtj6al7x358JBkppvAcwuAwEeK8i49/8l+a5gwz+OhIqTMNodg8VIrqs8foRo5uWh/mSX2PMSp93y81hWcwX3iK2EvGN0sTMRNk7O8pqtUsKQLx4JIziX9hXpYbvG829K0KDsYhgGnSckqvcSfeOSXu6qMc9MMf5MzE/E2dRuF67wVxyZuic2NxKhJ+ff3SQMlHH6hWqPG7vsPhqkDcN+QbOeX1zz4q5dlld8ttF2/sAX2EjDb5dWL1Wra4kHQ0D9L4Uf/G5f7nV7oUGWqnoguzcBHZPASKCVmuga7szwwRZvGXYXiTHbFnIiwcdl9PskULOcVMzc3EvlK9QJ06Rh198wpxGjNqwenL9fz/i7EhFWc6K98/RTG5/YAtIgrWcHq7rhyoSjgZ4Wgq7v2aIor84=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/vmscan: lockless node_state() check in reclaim_store() races
  with hotplug
--

commit 9a5952e8b4eef032d6216340595c7b3a584a22de
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/vmscan: allow explicit reclaim of N_MEMORY_RECLAIM nodes

This commit switches MGLRU's debugfs interface from N_MEMORY_COMMON to
N_MEMORY_RECLAIM and updates nodeN/reclaim to reject nodes that have
N_MEMORY set without N_MEMORY_RECLAIM.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 857d6a66a5d10..d244e51e4fdd2 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -8643,7 +8643,7 @@ static ssize_t reclaim_store(struct device *dev,
>  {
>  	int ret, nid =3D dev->id;
> =20
> -	if (node_state(nid, N_MEMORY_PRIVATE))
> +	if (node_state(nid, N_MEMORY) && !node_state(nid, N_MEMORY_RECLAIM))
>  		return -EOPNOTSUPP;
> =20
>  	ret =3D user_proactive_reclaim((char *)buf, NULL, NODE_DATA(nid));

[Severity: Low]
Can this two-bit node_state() check race with memory hotplug and spuriously
return -EOPNOTSUPP?

reclaim_store() reads N_MEMORY and N_MEMORY_RECLAIM without holding
mem_hotplug_lock.  During first-memory online, node_set_memory_state() sets
N_MEMORY before N_MEMORY_RECLAIM, leaving a window where both conditions
hold on a common or reclaim-capable private node:

CPU0                                 CPU1
online_pages()
  node_set_memory_state()
    node_set_state(nid, N_MEMORY)
                                     reclaim_store()
                                       node_state(nid, N_MEMORY) =3D=3D 1
                                       !node_state(nid, N_MEMORY_RECLAIM)
                                         <-- returns -EOPNOTSUPP
    node_set_state(nid,
                   N_MEMORY_RECLAIM)

The same window occurs during last-memory offline, because
node_clear_memory_state() clears N_MEMORY_RECLAIM before N_MEMORY.  A
concurrent write to nodeN/reclaim can then fail with -EOPNOTSUPP and cause
userspace tooling to treat a reclaim-capable node as unsupported.

Checking !(READ_ONCE(NODE_DATA(nid)->memory_features) &
NODE_MEMORY_FEAT_RECLAIM), as node_memory_is_private() does, would avoid
this multi-bit race without taking get_online_mems().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D53

