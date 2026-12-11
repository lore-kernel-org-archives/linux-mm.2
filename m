Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31CA3606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/gAjmuj
Received: by kanga.kvack.org (Postfix)
	id 4F4306B05E3; Fri, 11 Dec 2026 14:28:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A6E96B05E5; Fri, 11 Dec 2026 14:28:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BA8D6B05E6; Fri, 11 Dec 2026 14:28:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1B42C6B05E3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:28:53 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B3291A0BBE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:28:52 +0000 (UTC)
X-FDA: 85532689704.06.5E64F27
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id EED50A0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:28:50 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i/gAjmuj";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797017331;
	b=11oilAUBsnJ/rrjFtSnDJBaIrljW2SXfvbR5n/7BS42nj9GGHlax+jnTsRwXeNQW2Tz6sf
	2h0d/zfDT6sq9jlehqK6W5zJRqMiFC4t0ScR2GLWpzSv/FZnwNKLqvhKx+VhVgQT8Y+F78
	0051bJYEQetB48iP7BvNfKVrPVNYJM4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017331;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+kpEhbSrQE3H92t3vV5V6ElCuZlvLZxI9wHM14KM54A=;
	b=a5ZvtpHjKnHfa1UJdF1ByO9dy2/QIYTxKnDZfv5aFS4yAR//OhXmUvFba3H0WiA4EBTXrO
	k551h86Ulqg/4w3C8A7gWpYms2BZyZ4UTvPku+/JqnmuORygm+GNUgvgH4s1Y9gQBecQvt
	jxqowXXLwqoZqtEpkMrLp9PhGpE6t/w=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i/gAjmuj";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6500343A6C;
	Fri, 11 Dec 2026 19:28:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF7F1F01562;
	Fri, 11 Dec 2026 19:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017329;
	bh=+kpEhbSrQE3H92t3vV5V6ElCuZlvLZxI9wHM14KM54A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/gAjmuj6isX0FLKsVnv3OHSFTH/ClR4ooiy2RbkMq/WjXWO+n9ROTu7C3c2O7qyx
	 yD1o4p0AFaDG3JMskfAA4cQ/hZ8kNdLSFpx5uKuHRU+UjOyuzIVGmL87g0ndqBoBff
	 96MY7gHfYPq5EyyI/0a6ZXqBMx2Khg86FmpkHVqnVPLqzdHs7O4JqEks5kQwa47vtf
	 DZtrmlu7bvTAMRXCV2vgCujUzuCNJEM0yyeWhNhe9ug6XpG868c79fBGczs/Rwabpf
	 wM9yJkfPxHuH+GydnY1TRdA+FJJNv5qe3fvyTpGVsgQXe4mxEC+ovanrnz3dzlH6is
	 l2qFKTSbCRL5A==
Message-ID: <sashiko-outbox-264407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 61/65] dax/kmem: add a private memory mode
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
In-Reply-To: <20261211-private-numa-nodes-v7-61-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-61-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:28:42 +0000
X-Stat-Signature: opniq9x1sgh7hn1b5ifuppcyo4pufnje
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EED50A0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797017330-166245
X-HE-Meta: U2FsdGVkX19/tFItpyZeC1ZJGnCms/n7MIDfTcWlQCM7uGGxMJnMAwV2Xk9NaFv8Me4ZbcqVyAOQo6yQZW2jdMLRZWMWANiYBHlUnfiuJxhldBC+vDEr5bctQlV4+Sa77jWRWX7bO/Mpzq1NERZbVb6/jKf4NgEo+vG6M4qZM/T1MZRS+7YuhHDRgwKkWdfIAKYeNAcRFUnA0WJ2Gj9r8hre39UR/02+lYaFoAgnWZwcA9Re5qQQnl2zvV95smjwJ1+u8FNUwVX1gWAxRT9xscJ81Nmadw98r/2TRv2x2q0aX3Y8TilJIp3MuOIKnqmtsqmJTIps81AnSdlId8kV0pGz2o6ObYzeORkfPc9877dBRAhgmWH5b8uE2NzX+jIDoXMhnh9kO297QU7XmH6Ijco+wpxcSIa1KVj7l8PaKIvo7X1HoGDgapeY9YBKOTykCnpXSklLZ4/kTEapv9EuSBA9yer1fd+Ey5bcbGzEgHydiL5XaE3/e4NBS83vuISXv6Db74g3L/c9LNKL+Z14aLrLNYDAWCA8Cfo+SZ1Fbe+DeUc1uTuT55D1mdLzJzJH68uguoPSifjpRgQ1Up3GbeoJP7lBwPegxrEirWHAOTXEhEn1rJ82qq1OWV1+wNYYpbGpMVSWGGp+WNDwYUxLqfToCfHsmKRmOYyJhqfhG2jOMykH064tu9rkFBBEH9kB8CBj8GrprzksPB/41GN1zPL6Zp3D1wyPy54xVW6Fp4MucW9rYwmBm5XdFqIRIaN8pXNGACcm6tUTmfkNOW7hWXFNndhgyPdzbHYehhwfvEJeCeyFWQ5sO3/DclAECbgNYind2cSh91a2mgu2byHQp1p5YnSy0vCg1o5zyEVJtg37S81Qamy5+WhfEaLyWXNOx/rdX2FCxF/Vl+VOfAvK3HHj8z7qojdk6GGy0h8+BX8cwIvzBRtHDbGP7/ih1wuutTgQ88ByYX6FQwPkwpc
 SKTAycdp
 KiCnlwxBYpyxzTP4wuosHZvwzgw/8MKoPWdZ6zHUBwp0nmVMqSbi+tjgUXO7TqpEQ1ilaN1VyzTD5x+xbib8GrZlNmjS+7mgT0QK0kWEnuEQ1v4mX8DRThjff27eD0k7HtCrwftAF+3KBlGJrJctPkthOxp0MvdNv+1ie/vRCuxeiCHWnEXIh6IsI4ESRIxIx2GnQ9yK/Ihr7U96ZEYUKiR79GZdMkIbnahdngeSK7d9lX+YTcMTWd/ztB0fWr0TjmeyeH+FKBU9asEJaaafzmzcCx/6BSS1PHcuJ80XCRJ5VfemVNEGd8oRyzHqdnMC+lGAIH2xkqVVfaD7D8/q8d4fAJHu4AdW78LbXrxCHYTsDExwyLXuXPkhddnTM0mnkmAWMsk5n9eCGm/QMfDsooDNjvfdR5nmRl5qjw9W4kO4mfL5AVq5NqL7nxxnAO4RUs1rLgwH403qYYDZDJ9HHkwcOXlYGh9C44j6vXq16orhR1RnsOIxOE5zG2qptlHjVO4uG+DqwP/H6w1AX/VkFbdEY5yDel3PeJNze4Sx3Rnx9fAVRmp8GxTqMaeuEPYs5HOFEtdrfl4yBaTtJeFjfX/VkqVBWm49FuwJM0DzT4fVVUM8DPbfXn+TPwERJmZrgWoHFXltXyo9en3HtejZNQNbKyMXGvQnFJf6vfTP46z5UtztCg0lUoChkMWxRON8miFHrIW4Cbmzv2zTvZPEpKD745qU7g64Kank3QDbwjR8FTrxlpWU/qHgQ7aMSsiFE39RFJgL0l1rzbpMxc7mo4wQZYuCGK7LyfEgIf74WMYVm2Jfj3KgtV4p0vBGs6xXZP7NSRUcJnI8m12X90EERchA85HEZioIcv3rBse3KOP1tR0nls23vJc+ZHx2xGRNvnWAy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dax/kmem: unlocked node_memory_is_private() check in
  dev_dax_kmem_probe()
--

commit c74169ae5760711943a800f4262d91d108929846
Author: Gregory Price (Meta) <gourry@gourry.net>

dax/kmem: add a private memory mode

This commit adds a writable private sysfs attribute to dax/kmem devices so
memory can be onlined as private memory with mempolicy, reclaim, and
compaction features, and initializes private from the target NUMA node's
existing memory state during probe.

> diff --git a/drivers/dax/kmem.c b/drivers/dax/kmem.c
> index 5ec653bc88f07..237d5bbc2aed3 100644
> --- a/drivers/dax/kmem.c
> +++ b/drivers/dax/kmem.c

[ ... ]

> @@ -457,6 +491,12 @@ static int dev_dax_kmem_probe(struct dev_dax *dev_da=
x)
>  	if (rc < 0)
>  		goto err_resources;
> =20
> +	/*
> +	 * All System RAM on a node is of one kind, so a device whose node
> +	 * already holds private memory starts out private.
> +	 */
> +	data->private =3D node_memory_is_private(numa_node);
> +
>  	rc =3D dax_kmem_do_hotplug(dev_dax, data, online_type);
>  	if (rc < 0)
>  		goto err_hotplug;

[Severity: Medium]
Can node_memory_is_private() race with a concurrent hotplug on the same
NUMA node?

Multiple dev_dax devices can share target_node and run probe or
state_store() concurrently under separate locks.  dev_dax_kmem_probe()
reads NODE_DATA(numa_node)->memory_features outside device_hotplug_lock
and mem_hotplug_lock before dax_kmem_do_hotplug() acquires them.

CPU0 (dev_A)                  CPU1 (dev_B)
state_store()
  ...
  __add_memory_resource()
    mem_hotplug_begin()
    memory_features =3D private
                              dev_dax_kmem_probe()
                                node_memory_is_private(N) <-- uncommitted
    arch_add_memory() fails
    memory_features =3D old
    mem_hotplug_done()
                                dax_kmem_do_hotplug()
                                  __add_memory_resource() <-- onlines priva=
te

Because __add_memory_resource() writes tentative memory_features before
arch_add_memory() succeeds and restores old_features on error under
mem_hotplug_lock, CPU1 can observe the uncommitted private state and
silently online dev_B and the empty node as private memory.

Conversely, if dev_A finishes onlining as private after CPU1 reads false,
dev_B's probe fails with -EBUSY instead of inheriting private mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D61

