Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF508606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltAsLaDs
Received: by kanga.kvack.org (Postfix)
	id B45796B05B3; Fri, 11 Dec 2026 09:40:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF64A6B05B4; Fri, 11 Dec 2026 09:40:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E6876B05B6; Fri, 11 Dec 2026 09:40:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 711D26B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:40:43 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E3906C09C7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:40:42 +0000 (UTC)
X-FDA: 85531963524.17.08CDD6B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2F6BD100019
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:40:41 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ltAsLaDs;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797000041;
	b=s0pteARSirer6jJdCWwW/IvjD4lEXa4HzOw9AlAry2wRKJBep45n7bDWOeKU7OC2OAOj3G
	qmh5on6NC6w/9Izm/UGtH/B9zPjy2FcJBpJ+THC8jhzOgX6+6lEB6wk/0V/YSWETJHESFQ
	QwrTlUKkjihvi2jUipVR7O7pJ0qLxOc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797000041;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M/0A8Pn0g3TgVszhJ8fh6tkkN9U6vmhAcpAAWHh2BqE=;
	b=jmtjiuckhXT59vicWeTdomS0wxEKYEjrUS8bjKfX2RaNag9xubszIspSvPP5C7UEPZaTrJ
	QGjSNI3XjUxUWM5W9y4NFDZ+OX7sZu8lu1TsoxNXXMiaF8xrsz4vvP8dVUWZ5ZJiW5Wynx
	Rp36feRA3NEsuLeDXpRDxvhcMbU7SLk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ltAsLaDs;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4B31B415CB;
	Fri, 11 Dec 2026 14:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B19F1F01562;
	Fri, 11 Dec 2026 14:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000040;
	bh=M/0A8Pn0g3TgVszhJ8fh6tkkN9U6vmhAcpAAWHh2BqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ltAsLaDsvTXzBDX9F+wn6jxkBg/KC0toyjC4QSsHPCVHaNAMox4SH/Z18KeOCNMiu
	 sn/F2WtL/K81AECoShsyo/x+xxTKXq40IRX9Ou2vjUf9UJkFF8ncVRr49zbYgp3dcn
	 93szc02mZtfPrhEgU8r3In33yh4brltwGXx65h9mVkWmxqUydS7TGBwWoggWIU/vyq
	 KtCEMvDWn3tlRvrDi0OG5LuO4AokAv9/ys+scS1H9rdj7p9uhb56erKin3cBWji1Iw
	 UgLKE5VqPsKxZkryuM9fApBZX2e2JA/G/by5SIYMeMHvIahmrdFqZLPCjcmzAwIS3P
	 3A3h0VpW2JwLQ==
Message-ID: <sashiko-outbox-263712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 39/65] mm/page_alloc: refuse contiguous allocation
 from private memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-39-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-39-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:40:34 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2F6BD100019
X-Rspam-User:
X-Stat-Signature: c5w1i8duuhdtjysqoe8wdbsppa1azi9f
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797000041-518765
X-HE-Meta: U2FsdGVkX1/BQx/jKjZX1N6NB0yO9LHPuGTfdE1L1pYOxZKJRCwZzsaKSs3069ep+sOxP80yFOq7Jfp25Jda/SmauCLQRnMk98npUt5WVIKRVXHodBDYcaQesbPRGJ9+EVlM397qXd1qELwyR79+klarsutMwT8bv7BNaZAk/lsiuswEZPoQJqsZYmUrSFLAq2oYkGuT4tvlqFiNZrDsIBIBI4oTqOdipiKu8t6eFfEhcLCxaI3DbPogKKTUlIp5BWzmg8UxYhqGi/TmZEurViysCJYxDaiTy0RlhQkV7RokKqNXs0bU/NEBV0KRl99M7+J0ivfxzb63kBT96YKGV2f8KPgyH2sjMfJv2UcLpiJ57cwzTeRxNPCVRdPOc9xLKNZKzY0fbY8AWDkhniA2bUNTSFy7quYbCXIhQ+k9wh6/2YUwXn/PsXFMcBa7jsgx5mktfDX/7IJycXN8UgOnEBThOqw+dcyOt+65mtp/6JfgMdUOVXy8J4d7i8rrSEf4M4iVBOe3x0IGJ/vClhfZsU6jBqYDx8dSTy3VM6b7KclyYkEglytq/HUknRGO/ydmxDF/PfzPcqUqqrTWUxoOCOo/6YvPCGbvlP/kenGEVScxE3QGFex7m60vu1fHBH5jxaKUsmvCsW0XwP8477DcIZFM7BtzdE8u4rVHX2c3V+ZYsQO9TezGU8oyDfvy8yhI7vOC8jTT8Jvmbl1D1puL08dInGttdCnRBFu18UlsH56kwZ8wVR30XacHn0Ptu46AUo/g+r6jK/S5OvL3nVr47DAQA8KU9ZJGVSiwQNhkbIbry5VyeP13aSJGjevQC+qGXrfC2JBuOFzPghCV0W3lC1i5nfwXKmk1JRkl4OHKerJBWR5jZXNK7GeLUiXA8Ruuof+CUr+St64zjzECBsrAo7PSEslgqx65DARLcsJlq1PEXruy8fiaUbquNY7DHcSRS+/tUE+m9e8qoDNE7Rj
 yRxQZZO5
 DNEWKbQYY1k8C9mRc08aiLNQfPZ5t2Kx3eE+l4zDcmJmGBiPzQOyte7NFLWTYH0OtypzlSn2m7vL/ZjpYDxJyzyAU766EJDdw6AlpKJSMOfhCXGIOcsMngd9DVxfnfcxmU/TyxjfwXXEDJxlrW4XRqly+8/3rdzHS5kbBFQQV+WMjiVLxpmzAEM4pfPrRxUeQpcFsXeDHrX+zRzu4YgW7DgP068D3gEZICEZVrmmjSopCn+ukD2Xs1jVWQ2nTvMpg6XzbuJi7MVAOCJboyt4LPQF9DkX+rO49b2bKPK55qhVqZ1b89eNgj9hkYQLcuuETub7VMGAZhg2P980p1YMp5NE+VSozgzwK23BTctM2h696cJhAt65wd0fg9ETzALaFcv5AWGpQ6d0Eh8XC08VGEnMr2OUO04+BXSB6wXPudA4qpPDGxLbEtA0FJswucoXykQ3gSztrnR5pS9H9cQP3CEQ/+/fpUSnhP1sUQADSrTEiyVn0xVAxNK3xemyLneaJx0eS/QJ536y00LVL/lvx5olLJp4e+9s6DRsa6Wy22hZi5TF8+9b6YEWTDVYrjcWygBMFzZwYw91IosHS8HnCC5yKKPCVJRTjXRIVlmJK1K5UnM87u9TVoCxZTHs3B8XjkN9sXEFSMEExPwZi1r4MR2PojMEncqTqRUrlm3t0uOPyb7VmwS2JlFHhgHK6LFSpq7WRo4/nJ6pf6zhseof/QhcUb6nMRMqOmhKAWb7pwyl9t5hyDQ+ACi3j+XCMI+xF4TreWxN38Wyto1uvmC/+Laf+zwVy0rTJnPv0DHg7w/wOn5zP1F4K6mREwOaYOcGv1qMbPdqANBda6SA2O5ZThCKgQEecY0a5mP7Ygz7+wUDaICAc4ja6HGlvh1fn/rUpefWSaaFpPo3KcX0xEh+QL90ONy66AFtZdHq+C07ObZneke8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: TOCTOU race in alloc_contig_frozen_range_noprof()
  N_MEMORY_PRIVATE check
--

commit 6244c818c4c023c649e405e51d36f507aa9d800f
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: refuse contiguous allocation from private memory

This commit rejects contiguous range allocations on N_MEMORY_PRIVATE nodes
with -EPERM in alloc_contig_frozen_range_noprof() and documents the error.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index b7ab5bb7591d0..c6dea4756ac60 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -7410,6 +7411,9 @@ int alloc_contig_frozen_range_noprof(unsigned long =
start, unsigned long end,
>  	if (WARN_ON_ONCE((gfp_mask & __GFP_COMP) && order > MAX_FOLIO_ORDER))
>  		return -EINVAL;
> =20
> +	if (node_state(zone_to_nid(cc.zone), N_MEMORY_PRIVATE))
> +		return -EPERM;
> +
>  	gfp_mask =3D current_gfp_context(gfp_mask);
>  	if (__alloc_contig_verify_gfp_mask(gfp_mask, (gfp_t *)&cc.gfp_mask))
>  		return -EINVAL;

[Severity: Medium]
Can this N_MEMORY_PRIVATE check race with a concurrent hotplug retype of the
node to private memory before start_isolate_page_range() runs?

The check runs without mem_hotplug_lock, zone->lock, or pageblock isolation,
so a caller such as alloc_contig_frozen_pages_noprof() can pass it while the
node is still common and then resume after the node is re-onlined as privat=
e:

CPU0                                 CPU1
alloc_contig_frozen_pages_noprof()
  alloc_contig_frozen_range_noprof()
    node_state(..., N_MEMORY_PRIVATE)
      -> false
                                     offline_pages()
                                     ... (re-add as private)
                                     online_pages()
                                       node_set_memory_state(...)
                                       undo_isolate_page_range()
    start_isolate_page_range()       <-- isolates private-node range
    isolate_freepages_range()        <-- allocates private pages

Neither start_isolate_page_range() nor set_migratetype_isolate() checks
N_MEMORY_PRIVATE, and alloc_contig_frozen_pages_noprof() returns the pages
without rechecking check_retry_zonelist().  This runs reclaim on the private
node and hands private pages to common callers such as gigantic hugetlb.

Re-checking node_state(zone_to_nid(cc.zone), N_MEMORY_PRIVATE) right after
start_isolate_page_range() succeeds and jumping to done with -EPERM would
close this window without taking mem_hotplug_lock, since isolation acquires
zone->lock (pairing with undo_isolate_page_range()) and blocks offlining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D39

