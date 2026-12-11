Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01E83606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 08:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CerRzJfO
Received: by kanga.kvack.org (Postfix)
	id ABFF46B0685; Fri, 11 Dec 2026 03:07:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A98286B0687; Fri, 11 Dec 2026 03:07:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AD736B0688; Fri, 11 Dec 2026 03:07:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 742196B0685
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:07:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 10E8940978
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:07:55 +0000 (UTC)
X-FDA: 85530973710.14.E4BC5EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 619ED20005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:07:53 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CerRzJfO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796976473;
	b=ethMrXvNbDfzuVrBkM1jr5ZMdbvW3r0o/K/7+HQylEvOQDVJONahfjzHw4J9DhP0ym+hMJ
	hz7VRHYMJHi4Ch0LtBW0BrtAQ6UZHA62EAcDzE+UVEkwgx/z1fyW9fQqlYnq589lNzgwdE
	eYDwI03HZEy5L8XRQ2WPpNYYPEwTbqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796976473;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SI7J9YjtSpd67wpVhRBgZRDinFzTntU9FK0ZB2TrKhk=;
	b=oOFYXNbeYoNSp3rbJyYjoH1ltYiJAiUVWoXNohFnkBlB+3aACWFP457hfLCBcnUpC1K8PC
	iqkqy4Qdz9TSZ3LEEz9G8s6Hwi7PWsoSm6MN+J+36gTtXNQ8Kp5vqabOyOQdFpqjmWwA3w
	j/w7QOmdSBlM1G9es8dv192njpOi1fg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CerRzJfO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C3D660E2B;
	Fri, 11 Dec 2026 08:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A80F1F0093B;
	Fri, 11 Dec 2026 08:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976471;
	bh=SI7J9YjtSpd67wpVhRBgZRDinFzTntU9FK0ZB2TrKhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CerRzJfOY76eXLA7141EKLOEhB/VuOo3AOwGfD2+4CH1HdlQwSdXsxvrV7On4RtAI
	 ETI+erODsCG1tsrfNt5iU4hHyrSMj4vxwlpZESXQPcAHXnhPpGjiIWWdPmg4ZPZH1L
	 bsp0WS4QIXoWhnvdDITS8sVLEaXwpoCiXt5Kd8iomwJXuNjS9zdUwQp2xizT65g42a
	 YSoxLLgffI6h2x2JvzHzAFy0iJMAjZcXHdCdsyZknc0xIUt7wfW78i4S+3AoY5tuQh
	 UWtEZriqiZmNeq/tC1Cfsp4vN9Nsl3RaXRKVpBt3l0GcRjefUQQVYBvAXU3SNUj37c
	 UVl55/9q6xjDQ==
Message-ID: <sashiko-outbox-262844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/65] mm/memory-tiers: restrict demotion topology to
 common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-7-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-7-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:07:48 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 619ED20005
X-Stat-Signature: znxo46o1w8n99mjapmq146bs7hpwh3kp
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796976473-787224
X-HE-Meta: U2FsdGVkX197FlebcvL8uMSMdIFD+Ww2DFPSf66nguWi29zT/TFYPSV5tSwZrHv3MIk74Lzs0GC0JBKxWkbDztcN6Eoh/eNPIYiW3gm3jThqftQYmXoGF6o8cZAizkPes1BtdWdYzGUgdc8lBq9UvXlj2+onLbj57QM4cErxSYPsAmzogC1MDRXYuWxOVxjhssQpJa7TtbXP7v3tRIkgGkWyFcfGb1jnV81dgVyaamQXDTFGr5mPvAyeIvPypSsiJ8pDf1YSDu3d3GsadkcRFT0+cq1yagEb+CQ1AlchyLKIb7RWwMknWjCHxEmSC8K1yvGfmHT+9ai9aPMJHeEyeGpaJ81hbAFxGshDroaqBMyCltYm1bBW7Y/WqtOs9RxflyRNPF32YDztWIeASxIWEPEdsBZuBXh3PNeFU1FQZW41uwP2imh9nsXGA3i2tp0FhcI2FG7dzDsPxLq5SZIxWPeiZuXAah4oY8G/ozRgcVoGbBpj5aofm4B4AJ1Txr53bpuptVhgNi5VntZ3qxZZkTFVjbGKrTYtPOJi9t3uV2f505dvxqal7ocNBcMRsotDoglyaHVUPlhZCmZdp4EsYrkIK5R5rEEDRkVL2tIjPdUuOum1/2acZzj/NHl4bma1bKU05PjHUaIn0u1f3tIv2PPlHpTtO3+jsEW9sVBVkEChOitxL/rbeLOdxRAYwMO1IIT3dr0J7AZVApBVD3AlRakifCdXv12DnHRz+z7CjlPhI7qRbasHxCEPl6ncg9c+Z+pSmd8pml0v0j2iUB9rrFAO0AeSed6ns6ob/qlNDcL0vfwTlMmpltS9FycpYR4jfXUZ3K2Ojo+yXncxVBdlxRLhycrYWkzkZMd1Zc9e2kIo8ILEJT2qy2JYu+y1DaFCLP1c8317eNTaOugbdsg8/BKh0gbzDZpUnL6drmajgaUTJU4SESocczgaI32+jG0LMjhAenJtjaoGd/RfcKb
 4vqEDUhQ
 dptdxrqVBPDjoz9eL7nxL+X37fLQT0/a6c35oC3TTfoem9JkIrIsbCbEz8dgEpttMo7Zq7QsVmlmOMehxy6cTWBo3rvCC4o+smtRaKNIiZjW8+rc1QaU7mVbp7QoMLDHJxBvgfxeRuFotAm0X+vKZlIY+7manvWKdB1g8gVrCb9uWvNpxrJ8V2gTrbE37VQd1ykTU4ly3fMFk2LMdCtIUMO/N4Exk6tO82e2MLERplXRqrtza6/tYTdWkw4JldYlUGeLDdQEuXLCnGPJFug8FIV8b8qS8NFf4mPqA2gqUHaAu40AKMbqhnIGZpy6DvPbgWn3U5hLSwRB4oa/B7biLu1iWQDB6g7/DXGznzOJJp+tWzDCni+HbaNYJGJ8W9XOsFUSITV4XsDczGvOBV5ni84tP9a0D2ypspYr0vU+z8XC38G+kRqfZKrxmRuqOp/WWd4kyjSPTenSDs26Zk4QA9iuCg4BWki/6Y0XN0nxvnJ+lXWimfgwjxgV+lGPW7tvCeZuzCf0WKPwggR6cVZgj+S+finu5b3hU5cNUjDf40Wf/kg6AgFJRFhdFnoKYq3A9BdtQJG31O/+ML0+XL/VjNge5gsOlgEjtoke04sbWSF4sSPXfUZf9EPCfcJVBP+s6JsA3ib/9vj/uUCJMzSFswrsXfXva3ppj4xsCkPnGvd1fYrkUwZ2ghdL0BUkoKHDP6Rl2PcKfDwWYO5hn7aRU/7hVL5CnGSTPXnO5LpKAL9X938PN0N8KWDM6ie7Ej+c0epCrxrIP4UVQD7OE9SEJGGopV+ISE/0At4YWNCI9LPGPzO0f0t/9Wz4KImDE19RsSpQyu2mwxkZbuMBZe5hsk7lNeeyKiKKNSd0U62cllz872rGFOFwjMhGk2qa2yBJSEiQu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memory-tiers: disable_all_demotion_targets() leaves stale
  targets
--

commit 33f7400f1ecc9cc967c1e690641593adf73b2a18
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/memory-tiers: restrict demotion topology to common memory

This commit restricts memory tier assignment, demotion target calculation,
and the default DRAM performance reference in mm/memory-tiers.c to
N_MEMORY_COMMON nodes instead of all N_MEMORY nodes.

> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 8eda313cf6192..2bf156cb617b4 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c

[ ... ]

> @@ -550,7 +551,7 @@ static struct memory_tier *set_node_memory_tier(int n=
ode)
> =20
>  	lockdep_assert_held_once(&memory_tier_lock);
> =20
> -	if (!node_state(node, N_MEMORY))
> +	if (!node_state(node, N_MEMORY_COMMON))
>  		return ERR_PTR(-EINVAL);
> =20
>  	mt_calc_adistance(node, &adist);

[Severity: Medium]
Can a node that unplugs and returns outside N_MEMORY_COMMON still retain
stale targets in node_demotion[node].preferred?

offline_pages() calls node_clear_memory_state() (clearing N_MEMORY) before
firing NODE_REMOVED_LAST_MEMORY.  In memtier_hotplug_callback(),
clear_node_memory_tier() leaves node_demotion[node].preferred untouched,
and disable_all_demotion_targets() only iterates N_MEMORY, skipping it.

Previously, re-onlining the node ran set_node_memory_tier() and
establish_demotion_targets(), wiping the old mask.  With this change,
returning outside N_MEMORY_COMMON makes set_node_memory_tier() return
-EINVAL, so memtier_hotplug_callback() skips establish_demotion_targets().

Although demote_folio_list() currently exits early when pgdat->memtier is
NULL, next_demotion_node() reads node_demotion[node].preferred directly
and would return stale targets for a non-empty allowed_mask.  Resetting
all possible nodes in disable_all_demotion_targets() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D7

