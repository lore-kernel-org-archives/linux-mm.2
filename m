Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E28DF606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 10:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn9Ngc6t
Received: by kanga.kvack.org (Postfix)
	id 63B6B6B06C4; Fri, 11 Dec 2026 05:52:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EB906B06C5; Fri, 11 Dec 2026 05:52:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B4316B06C6; Fri, 11 Dec 2026 05:52:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 25CAA6B06C4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:52:42 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 70958803D6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:52:41 +0000 (UTC)
X-FDA: 85531388922.03.49FF894
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id C04DB4000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:52:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bn9Ngc6t;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796986359;
	b=8EU8yH8vtpBxZT4JqMLKAUqwqSf9ecXlbG2DnIk75mhAjTw/62NeOCUfvte8x1xRGQWWMy
	hcuUby/D43UJHyLVYbZ4RvaWFRublZ7o/Si3bKndWyJUg5RW8hx76vXYwV6MU3FCfMuLub
	x0bk0A6kCox4YoG7TNd382LPsiGGlj8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796986359;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=baKtLvogWOut3qnYVwtuo4+/c7U9k/XKNS8bIuPDt9E=;
	b=OzQnMa+sIU6aoNlVHLxZ+X/ACh1znaoj5gLXxz4axihEXhlkmZ2Rxi7hsX7jmEdJl9rXOu
	+QzqSQwcf+YxE/zinWReDY93U1jGvv4YdNp/Xq61BFhRzN4jZ+ahLCoy5OC7F2d7I/4wGz
	s8KqC3jE41zcapwNvINMvrbKoCpUinU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bn9Ngc6t;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 353BF60D6F;
	Fri, 11 Dec 2026 10:52:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74ECB1F0093B;
	Fri, 11 Dec 2026 10:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986358;
	bh=baKtLvogWOut3qnYVwtuo4+/c7U9k/XKNS8bIuPDt9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bn9Ngc6t8j2+pleV30MiP0FpPdY3HE/6p/KS4L0qotaFSe5wk5InMzNeCw2wtfma+
	 Cywr58t7/IQHMgMYjTn2QV9no9O2Y3z0LEM5zZdduM30RA7pOH7IHY7nxNHXOA4lYD
	 rqaH/GSDnXaQZ3GnVASd2lCfNB3S87CxK7i6ONQpaxisyUm55db0KRKM9c9LqZuJnV
	 TYWwvux81waaEX2inJMISF/vKMzvt45nCBw3Je2MqTc2y9kBb92v9ER1FcF5/fWy//
	 RE3RTiLjTzy5lPpP7yzjMLY1Ygf1dmKceQ7iG8U6A2X+j/fXj/Syl0545ksWrBEQfr
	 C3nIegwBsSN5Q==
Message-ID: <sashiko-outbox-263174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 20/65] mm/ksm: restrict merging to common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-20-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-20-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:52:35 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C04DB4000C
X-Rspam-User:
X-Stat-Signature: uyeu65uo4n3f5xwwuaq7u347benbkrdz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796986359-687007
X-HE-Meta: U2FsdGVkX19cHVs8imHkZO7eT+qyLPUARiSI9mUC1i16ZywnUY1uiF+VrldHHE0bzqxk9mzT7hXkXVSsaC5dXxyqkAmjhxScaE/D3l2Q22QIVlBbtmYlrsG50/orLSngOGmawa4LLpyi7u0JZcRumtEEghOaQL8N9Pte4gpVM1p8BWr95MaRGXJSQyYtXRVqKi6ELbe75hAr8s2ctlRROWrUeLVf50KyuNOZnsL3nRI8GOP3K9LmmWYYrcLbWwO0/VMwGLIzljHZaKlhq2SZWZMkBahP4BWJ3ypsaNVSCTNXIETxK9b/xd+kFTcmZXKc2/WDers7Sdgt5jSBlZ4hPyJifICCxBt3Nil7sGgBqieHmbWUcNcfDc3ofaUlqotKRi+dossPc6uemhG9Cn/QPKMT2iq2HqdXGbc6/QZnETMWYk6hnH9KO4OzWGfaeocfnc5PUrica4M0i9j3LmwEJVZiBraMUaxd9mIzWXSMDtqXr7O9x9H3YHzQ1iKSpL3ZUpXbFvy/c/ekP4WhyGtGBj5jtaeiDr0Febw+QkwlZb4DoteXcDA4ti2t1phMzLalz9g8ezv+Pc6IEzz8zrcekt6Pwt3bNf+cAnz62W3JU/7egXpcI7lZmGDPpHIcd62huqYH622FaJJT/Eo0KIjv3Dn96mAdCOQxPRTwFz4gmufMaYLl006x/BMA7AGP2iEuIQ2JLekhL9j/DZCmIRyqKEk5Bt3hk1WX2NuPkgjqEG6Aitec8FIt+HtnxAOddufzIGptWa27gq/XE7D3fwyjyLiZZNBrELsDMiApiml9cdexd2iuWegs3NFA0Z9rbYXc2om7Ie1nNGZKGuuwa5zf+diHtykyq1if161Blby1HcPveXel1WiXCzsEzQ1s/dlwg/valEJTg+bp0FGVv88BvGLMoWXcKCPfBLM5kpmMuQ47UqW/gTwLaYd6D09r3uklAimjyv+RXEzXcX4io+j
 9zfSLXMn
 AsTNZqesbxKlw3AFSOa6cYCISVydXcltUaM9WPZQWA8Fgdr3c8pK2RIQ0myAAEtnf/6fsiMQI/0NuyPEitAMRH+p1tcLpyAjuuF/TF4p9NEP/d/rzva/vTacU8a3pi/CmyZ7WGlGB1zWG7A8S0Hd0Q5YucaoP9jSTl/ClZxDYrZ56vR6hH8DJ8yX5Tqz/xhRu8eCZHotbWoEsfIRBjAg0RkJsnI2P9dgxMD6I00q1Mdi28DPCWaSA3naqNGLn0LK5VqmlgqTD8ANt8TbKp2hdDQsgqfqxazDW2hUDDpap7EHZC6f8XlGk4nax86vrjAcFzjFi6vfoW1Icp+v+AZd9bw2usOM7HIYGgrMqr+HqZdZna6xHr+8X3GHgKL80e8n90X1nfLeXT9bZIKF6nPk3/xPi0ugye9PMKM4d1CYz+6ho5rVwC7CeVRhMBjVJ2gp7bNqx3ffsRB66C41+h0NkbZmdQY64GfP/jBvCAGClDYDLIKS08daUkukqD0glogtbCZIAJOq7pOVdpTb7ArHLn8mf2JgSqk+3i37jyPkZ05mLWZUXGl1Uqt8ld6J+oE0Zch5EPle/ApVOTqURh8XO2m5guDQ5Cfjc4zWJpKjWp9evzU2bZYtwQ24a15Gm0rz+/6BL1XAy8aEv9acQSe8iCR8MeARYl6lhFlOlV02qyDBqSfHheK9OwLdEqCyPjQ2Z1WvSV7PNHnlOtOSro/Pw8tZW6UU/EYIs+5LAMBgoC/UWQVIFhgzkbSMrX4WE82powr7TKpNQLvkEJ7Jdd8eUoRqWj39fjIoTaldiNoRuOSP1Y9PIBkRuvas0K7gtcOH+Jh6q+q0fWYI/VZ5YzkFUQWnSsu0YrgTnYOylHNm0co/CTYojgV0it2Ze6dNYJd+fCox7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/ksm: ksm_next_page_pmd_entry() drops rmap_items for
  non-common KSM folios
--

commit feebdcd3a9a565ec01591ec04fb34ce85bc125cb
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/ksm: restrict merging to common memory

This commit replaces folio_is_zone_device() checks with
folio_is_common_memory() in get_mergeable_page() and
ksm_next_page_pmd_entry() so KSM skips folios outside common memory.

> diff --git a/mm/ksm.c b/mm/ksm.c
> index c4556f6a81de8..63a8461a89855 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c

[ ... ]

> @@ -2595,7 +2596,8 @@ static int ksm_next_page_pmd_entry(pmd_t *pmdp, uns=
igned long addr, unsigned lon
>  			continue;
>  		folio =3D page_folio(page);
> =20
> -		if (folio_is_zone_device(folio) || !folio_test_anon(folio))
> +		if (!folio_is_common_memory(folio) ||
> +		    !folio_test_anon(folio))
>  			continue;
>  		goto found_unlock;
>  	}

[Severity: High]
Can skipping !folio_is_common_memory() here drop live ksm_rmap_items for
already-merged KSM folios migrated to a private memory node?

Unlike __migrate_device_pages(), which commit 0f41c57aae7f
("mm/migrate_device: fix ksmd oops on a migrated KSM page") updated to
reject KSM folios, generic migration (folio_migrate_flags() ->
folio_migrate_ksm()) moves a KSM folio onto a private node via move_pages().

On the next scan, ksm_next_page_pmd_entry() skips that PTE, so
get_next_rmap_item() or remove_trailing_rmap_items() calls
remove_rmap_item_from_tree() and frees the ksm_rmap_item while the process
still maps the folio.

Without the rmap_item, rmap_walk_ksm() cannot find the mapping, so
try_to_unmap() and try_to_migrate() fail permanently on the folio; this
wedges private-node offlining in offline_pages() and breaks reclaim and
HWPoison unmapping.

With ksm_merge_across_nodes=3D1, stable_tree_search() also allows other
processes' common-memory pages to merge onto a private-node KSM folio,
causing their rmap_items to be dropped on the next scan as well.

Should generic migration reject KSM folios targeting non-common nodes, or
should ksm_next_page_pmd_entry() keep returning folio_test_ksm() folios
while stable_tree_search() skips non-common folios?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D20

