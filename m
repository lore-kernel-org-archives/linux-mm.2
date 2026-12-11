Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95955606A685
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbSqe5/l
Received: by kanga.kvack.org (Postfix)
	id B141E6B06E3; Fri, 11 Dec 2026 06:58:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC4B56B06E5; Fri, 11 Dec 2026 06:58:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B2F86B06E6; Fri, 11 Dec 2026 06:58:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 699786B06E3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:58:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E95ED1A0991
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:58:37 +0000 (UTC)
X-FDA: 85531555074.30.DBE7BF2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 51EA58000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:58:36 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="PbSqe5/l";
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796990316;
	b=sGzp9GK7i5Q2MM+X7TBGanJKcK5RVMrLvYbc2DwYCpiNJYNRyhaeZiw0c78w69EZBkB1Ve
	ex4np5Mj3Ugu3SgPbJ9LFbS0Pe1fDUolI3OsRWzRH45Hzqd1Rpn5UpuX8diVeeSaZ107Li
	1Xl6VbZ/+LqbZwVaRHkFZsgqamYf3l0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796990316;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fxuY7hsZbC4HRIaemdmy4m7moBfCXudxre63U6aW1gw=;
	b=VBpG53b7lp6pjzH20ELTtTpAyc/6Kif7Szg8bRYA2iEA6Yy8LlyuQLz6ryDoaLN1zUy5pn
	4AcFVNsUp+81i6rSIe985N//keJXzy+4SOqLnBqYu6NazHWckEdzdDli6iAw5F8ShJMo79
	G3h1U/x2FNFWHFBlTDLSk20bVSJnqXg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="PbSqe5/l";
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3219611BB;
	Fri, 11 Dec 2026 11:58:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9356C1F00A04;
	Fri, 11 Dec 2026 11:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990315;
	bh=fxuY7hsZbC4HRIaemdmy4m7moBfCXudxre63U6aW1gw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PbSqe5/ledjhIV50lumNLXWiPCDfYhXGfYl8c+Wqoy28N8ai/4me9tkqAkUpcKAfT
	 2f0kTygF4/Ad5Vk61GZmD4nbt0niT2uIcaA6ty+pOSRK2iUDeslK8npP1GfuW9bMFo
	 f5iXYn+mUaLfBQR1H7eufzBUcNOO1CcIcWwPPx47dZkobpuLfXMhciZMTStwCSVl1n
	 0FBvSTT3ndM7MyYGUbTuF+KjBRnOP5ibS5sF7W3l8D77Mn7IkL7JcwdCEYs4Gtx2if
	 lVYRV+jQE9rG4kKrGb9sXglCd8KsGPpcolXf3azEHKRZ1RzaJkfnj9hl4C1mIzoR6Z
	 66LgiXGqUknEw==
Message-ID: <sashiko-outbox-263320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 27/65] mm/page_reporting: report only free common
 memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-27-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-27-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:58:29 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 51EA58000C
X-Rspamd-Server: rspam03
X-Stat-Signature: eopiyw1q7bcpf9cqeznnd8bx6fanukrw
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796990316-698412
X-HE-Meta: U2FsdGVkX1/X47KFni8rGI1pAO4jX9yBc+mwqVbGlBV5LrQO2gbvzmpB8itWboMgHt+H9TjDtbGbnTCi+v+vF3x1NSY6HA+46WiTMj8O2xaLTxZ24Co+kjL4VNKko/qBg0SbA2ZdlnY3ayqUjjWTR+2GNtb5fILwb+iI3WFMWj3j6t0z/O+rVgqYJv8PA+XLh0m7yhRD2a99MDOL/yGOMOOIcIQpyjCo6TitPvXspmnW7LBS8oXLx6F+VuO7b9YnaYZ1UUO3QTweIZVUx1xSPhfBYFLnLc6vgjnf4L4oCbQrBDhl+Q6IUmpfAxsBRGTnxVj9yz/t5ymp4kCkYouUthgvRtknXXXlPpt7PVzLP2kqWSvo3xvQfP0j0oqGRMq0KPXnzjKyDOM1oJ1N655PQ83mcsuDZeO6BTAgON2HtrZx5T0gXgyZrMKTXHjiUd8gI0YYF1Nza8L+YHPiVKsUgsvFBgPfbKPTX+s3JF0olH3Xpe6yGGK5EIxzMsAGAABjU3XZfrBiMO5v0r5DD8AohIev1pGr58v79dhkTGsxiWBCZbbm9zF9gGSYMJwzQd7rgzrj9gMzrNKWJp/Sjr5TJ5z+X4DORf4xUFwnQC12UK/KyR1SXzBiJYmG98U26QCxVxydefWzT6j/VX5f8xyzHmUbutukwPKLAiQm6DPEWzhhQbS2nRWyFzr1LpJwOVhdR0Vvmj4up10nkTbYh4dXIhmEj2Rt1Sf22+O02KezTZrH4ETPVTydEr2+3Ail3ZaOTSQ7aJJAueprTaNN6Jd99IQ/w1IUZo/adCvz5x+J8zuGrYEzO9hwCAgYrxvopDQy+tSDC0N378SKbi9alaLGypmqPgZRUy5Bn/0xqXMtzY5r5l3+Xj+yEku3WQqMc/e2CvK9KmWM8G+AAQXo3tZQ7i2/W+BxvsmMZ83rL2ATVC5OHS46vnK2Yo174SnDwB5wX0tYuJMbWbeAgVFyeDZ
 gqBm7+DX
 QZWvihQn1n4B9kUY4n+FPCn9CkR7JUPYygGhYL0NtitR92fJgQdvabMVsmuLrFInhhWSZbuHlYg7OfYXSCCDTr5wyLBYb7M8cjh6VAg2lgbahvBOWRDozHc2KiT24sxs+RiD6P9KKhRjD81b85wKfAZuMxAa1+4jbeEJ8I12iwlj5pCLY3BkC6h6b0y6bQ2rlI9gTwRtzLFGqVJYfvLaQ///NzqVg2XnH5NYYp1qDW45LTqPe1C1AMI3vVN4QWgfOrwGFfdNPZYT6OVPE6BnMYaFygzxoKwp6ZuvAT1t6dUz64HodrdB4IFYbXz6x9VMIJDnM5gc6aIxI5BVhdVGV8ZjL0IEJhWtXrMhW4cX3jHhHD461Z+X3XDEySH9jeRoSzcbVl66CQT8DsFofD+Fbi/5RmzDEWW+ozvi6WqsxU7TMZOTrI+ZXAaDd0UuARc/nMgyhMzBL5octtLUpMLzNzMnZtvQTdIBeC1EW9w2jnP9JcqFpVacrQpiJIlzTke8rudZQdE6gp4nXvQfsmUpToIZ56xtlUrUcioQ/0YME/zJmunLSqlcjssY0paTY3vsiNrZyKIm9gXdgW7I8ehhzeW470rMtURv18Kh81IGmoiq/wWp4WnTyobCIkJQXMtJcPlDzd7+u3noeD+I65KTU+0S52Wi6hxfCyQKfJgj1epWXdlSOQJGUGeHVCIFT/QXzfHNVaDUEWb5ggrhnw218lNewzKZsMNi+lf1WbfWxqrW96kDI0u14v2CT2NZUzWKf+1YC1m/27d3LMaL0HRa/TBFcR7eaZdEPtbEu0bFpsPgbr9AjMviRvpHQxSRO5joIIDu+GjHm9gSFxIkiswNy0IymOfWKDSzOm+YCi5idhJ2dQPQKSG2xyCOojqG27cp7EyZnewfFYnI+IsP4Vbt4liFdoQ8XZX0PdttHX/2ce1EtuVw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/page_reporting: non-common frees still trigger
  page_reporting_notify_free()
- [Medium] mm: TOCTOU race on N_MEMORY_COMMON check in
  page_reporting_process_zone()
--

commit 2e180260f637f77b15021bbb8ae0f319dcaf7ba2
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_reporting: report only free common memory

This commit skips zones belonging to nodes outside N_MEMORY_COMMON in
page_reporting_process_zone(), so free page reporting only processes
common memory.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index de587be178010..1f4d46294647b 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c
> @@ -272,6 +272,10 @@ page_reporting_process_zone(struct page_reporting_de=
v_info *prdev,
>  	unsigned long watermark;
>  	int err =3D 0;
> =20
> +	/* Free memory outside common memory is left to its owner. */
> +	if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> +		return err;
> +
>  	/* Generate minimum watermark to be able to guarantee progress */
>  	watermark =3D low_wmark_pages(zone) +
>  		    (prdev->capacity << page_reporting_order);

[Severity: Medium]
Should __free_one_page() also skip page_reporting_notify_free() for zones
outside N_MEMORY_COMMON?

When high-order pages are freed on a private node while page reporting is
enabled, __free_one_page() still calls page_reporting_notify_free(order) ->
__page_reporting_notify() -> __page_reporting_request(), scheduling
page_reporting_process().

Each spurious run skips the private zone, then acquires
spin_lock_irq(&zone->lock) and walks every non-empty high-order freelist on
all N_MEMORY_COMMON zones above watermark even though no common pages were
freed.  Passing zone into page_reporting_notify_free() and checking
node_state(zone_to_nid(zone), N_MEMORY_COMMON) after the enabled and order
checks would avoid these wakeups and lock contention.

[Severity: Medium]
Can this N_MEMORY_COMMON check race with a node transitioning from common
memory to private memory?

page_reporting_process() walks zones without get_online_mems(), and
page_reporting_process_zone() checks node_state() once without zone->lock.
Because NODE_DATA(nid) persists across hot-remove, a dax/kmem node can be
offlined and re-onlined as private memory while CPU0 holds no locks:

CPU0                                 CPU1
page_reporting_process_zone()
  node_state(nid, N_MEMORY_COMMON)
  (preempted, no locks held)
                                     offline_pages()
                                       node_clear_memory_state(nid)
                                     online_pages() (private mode)
                                       node_set_memory_state(nid, ...)
                                       undo_isolate_page_range()
  page_reporting_cycle()
    spin_lock_irq(&zone->lock)
    __isolate_free_page()
    prdev->report()  <-- reports private memory

When CPU0 resumes, page_reporting_cycle() isolates free private pages and
hands them to prdev->report(), which may discard their backing and mark them
PageReported.  Re-checking node_state(zone_to_nid(zone), N_MEMORY_COMMON)
under zone->lock in page_reporting_cycle() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D27

