Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6806606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aesTVBn5
Received: by kanga.kvack.org (Postfix)
	id 7B5456B05B0; Fri, 11 Dec 2026 10:26:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7651E6B05B8; Fri, 11 Dec 2026 10:26:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 655226B05B9; Fri, 11 Dec 2026 10:26:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 400E06B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:26:17 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9F8D240AA5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:26:16 +0000 (UTC)
X-FDA: 85532078352.22.89A5E8A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id E2AC7120012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:26:14 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aesTVBn5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797002775;
	b=7JK4Ln47gArkl2kPQjQYsQ4HDyeIF8/hKvCOasqoidWYC5RJ9h4SCvxruRCoSRhoDNd7Rp
	Gwz7UhsvhwgmBdNpFpokhi00sMY+9KWpslbQEM7AXA3WZhdUrbVR79UfWHWDCRPoiWyy2g
	IOJy4KrIkGI3IVt7F71heluyqa7cyBc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797002775;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UneaezZkGCvU9Jg3c8L5z7ziRD2mM2WfkgpmPdF2oms=;
	b=R4G62wKYddshQGyQA7WO3zbjCBXC5YXkHiaJDTxEoIRcWtAIn0AMKGPJXBasLjHe/9afu3
	YBfFUTLXV15iZXLmnv9z2IxEXKn10bhycjAg8SPpXwZxoGRT4ovIxJgZuvSw2Ptie3D7FQ
	QNDLYMap441dTfpHWFI5ShYTq8L6xxo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aesTVBn5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE540636F8;
	Fri, 11 Dec 2026 15:26:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866291F01571;
	Fri, 11 Dec 2026 15:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002773;
	bh=UneaezZkGCvU9Jg3c8L5z7ziRD2mM2WfkgpmPdF2oms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aesTVBn5w2wImgKQB/g295eW5/EIcYyue1YEsRLLNsfIjthikWfua+w9Sq5Xvals5
	 2sBOF5LQCJg6fPKXsMU7/oed2rq49BTgGQS3QknU+IT1wyRKehubywdjg7pQb3aU4m
	 +7iK9yAOOMyilrLpLp5+RnPV99Nbo+bN+0fQvhG2/ldvYP3HXSaSe83isOosJJFG6J
	 eWSi5q6wJRm+DvU1lG2ymgoVnLjpyGJUSjH0IbuWrmZuOmh9snPdXm17oAIu9thY5x
	 oG2O61KYWkDLglXFXn7PJsYW3ARhZztgGg6/7t12C07zRJh7K+yLdOUOcIu6NDe7de
	 QckGyW9TRnd5w==
Message-ID: <sashiko-outbox-263812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 42/65] mm/page_alloc: relax a private request whose
 node becomes ineligible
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
In-Reply-To: <20261211-private-numa-nodes-v7-42-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-42-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:26:08 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: my5ed3bmrhwfjyx5qb88czopno63wkjj
X-Rspamd-Queue-Id: E2AC7120012
X-HE-Tag: 1797002774-229878
X-HE-Meta: U2FsdGVkX19U4VW8XB8+8HDPrtOrKUCQvvj5IRYEaLU/V+TwUh8wqAJeTLBaS/DuspEtEGJi+hVh3EszVeGF4xRPOV28d7FImuREq1ExlKqUnkHZBqp0zrdxsdhZXgpHIS36YbnwLZMIMgGXkEsRz2yIAH9ZI1M4RfozfzzLlZlUEW2+W8F3RdjM7TIAZt5zHk7LT7BV9ugPKP3rlAB84NpMyFnBqiJYKjps3u3KBRsdL+ypxee28q6Vr1yXNA6OAnPxeexi+xNBYfF5WwSef9ntr4Ar5GlZ4V/WukWCSYKR9CCnpwPOMJujgnDIqjgHpr1vLS6+VWqoIJVc4kXml9bF60vu7ysouBYDlUZ44k49KXtfX1ycxjJUnXQf1oUKHbF2fzTA43t4rMyv7ThyWcQYToaxCv71ygTyNlRAmlGKiNUW62wjxdlitrRZOoMruc+c2mHvB1nhDPvKAUu5WY+9HJcqNNLcIOWdKCENZYBUSCzTDhzKeXdGa0H4Qr5roASdg5h5IqfoRynhX8jqsYqMUV25woKU/RulfcRMkslOoROX/ACPrCkyk397uNBR9lpTgz4UacgPMbhGWqvC1YgMVrmUkQsWJ9Imlb8YrBR7UjRW9/9PsdwnVptDIKXpNRbZ9d7VU3OJzVbT3fENwtUEPjAWtT4ywhmHeW296aTcLuWnrBGxs3KZJV91OeenP6uEs3zT8rYmQiHpccEujvD67ZnF7POGA8LV3b2xqxJL9kpHWYrPc4/ICukvb59kYjIJaghcP6Wy46+PnWNOHhVjWptakj+I9CrDJaID0heL8AEEDe5R04vy6XckTUgMCFkhtgTtcHLvU70mMmkrXmJZvdWkqUmc6DC/NQ63EdH73i4CWIFW3qmjncZKja5PD+nL+12IelxNitXjGzYZfRKK7z4RXpE/Bas/JTyZXKTQxEyLyPexNM+XsEiuwkha77qMzb/tkzxFaMK1lH1
 zFVSBhXi
 mofnGg+C5bBUz+Y8wgUmeuufibaAM8BWJ3qxBrHESWpoSBgB9mMBFccmXGljY/+ew5+hrRwZScBu65XrugqSCO5kG5P0l5Dm7tqeg9Zwq6HKRQVITV2duX45W+Y4Ba51Atwg9pSv0dn+LmJ1utDSksM9Xsxn3z4sYiX5lFtb270LCY6S1wIhARKOWAIVxBs9rvQnhqM2XSrdwnr9Xd43Q8WooOwWI6m1HA37g2trqbcAUB9DMbedvEBIfFPtMksa8yMaztESxE603uPfqu0EAoMoat2i1/CQ1b6dMkuj2X0udEQ5g+3s5EC3FTVbePOIy373yFQkm4NwEiyiftfY+pXJ7GHIP8xkWSiAyJggzzi8+xMHvcCSR/rLApGOwXboCZcGxd/lgRTxBPX/B6Bgu6e5DW6kO1i2PQ8Ag+GCcdVTvU2zaXqeLvDIzwYpx391jsMDF/Vd+9HoXii9hK+mXw4VN6hnOeLPiU+CZalkBLM2ZvUvoaRAYFxIhjIafDIA6AjmR4MFtOezBH6C9cT5dPf3DOJe0G1skMSqId0vM6s9+ZLmQCcUkR+Sie0mbBgYVcILibtgZqKPVHfrUB9EnkLpjBudpZXkn4q2buNq1NA/RaAOotRPGm5TFz8pfO4cf68e0jU+b6Nt/XZkQVSSzepzmM+ZLDWgf2t8tElXHln9o509nvXtwMh5CZIbk72Wpk87T1Fkx0MwBRpZajQwXwbk4wbG16ityTwO6qwnwNVB1W1Bj7Rsap+OGjX5rv3+QZJAkR2anRYpC84zV9VnfkfUNIGofm4uuj6SmoyqBW5l5LAGK0alLcCWFnhP9HJWb9KO1ldWzrop5jTXkw991W/rZ9aL0t+Oyc4V1YzeHackVIPhTvPNoo7aV7PYhpKFXXVrlmWQsHOHcFGzCW3g3U5d17W/ZX95p6XR/G8y9Vzpr51gqPuoWR+HbtSughHr6SUNrzXttE9xXJ6uRP/CfxID72w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/page_alloc: synthetic __GFP_NOMEMALLOC persists after
  private fallback
--

commit 37aec8d2393c10edd80da5a462be4a3e58724c1e
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: relax a private request whose node becomes ineligible

This commit relaxes an ALLOC_ZONELIST_PRIVATE allocation onto the common
fallback zonelist when its private node becomes unreachable due to a cpuset
update or memory hotplug.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index bc19caaa0852a..49fef3a6acfe9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4754,23 +4765,54 @@ check_retry_cpuset(int cpuset_mems_cookie, struct=
 alloc_context *ac)

[ ... ]

> +static bool check_retry_cpuset_zonelist(gfp_t gfp, struct alloc_context =
*ac,
> +					unsigned int cpuset_mems_cookie,
> +					unsigned int zonelist_iter_cookie)
> +{

[ ... ]

> +	ac->nodemask =3D NULL;
> +	if (ac->alloc_flags & ALLOC_ZONELIST_PRIVATE) {
> +		ac->alloc_flags &=3D ~ALLOC_ZONELIST_PRIVATE;
> +		ac->zonelist =3D node_zonelist(ac->preferred_nid, gfp);
> +	}
> +	return true;
>  }

[Severity: Medium]
Does this leave the synthetic __GFP_NOMEMALLOC flag set on gfp_mask after
relaxing onto the common fallback zonelist?

__alloc_frozen_pages_noprof() sets __GFP_NOMEMALLOC on gfp when
ALLOC_ZONELIST_PRIVATE is passed so private requests do not tap emergency
reserves.  When check_retry_cpuset_zonelist() clears ALLOC_ZONELIST_PRIVATE
and restarts __alloc_pages_slowpath(), gfp_mask still carries that flag.

On the common-memory retry under pressure, __gfp_pfmemalloc_flags() still
denies ALLOC_OOM and ALLOC_NO_WATERMARKS reserves, alloc_flags_nonblocking()
denies ALLOC_NON_BLOCK and ALLOC_HIGHATOMIC, and an OOM victim aborts at the
tsk_is_oom_victim(current) && (gfp_mask & __GFP_NOMEMALLOC) check.

Gating reserve suppression on ac->alloc_flags & ALLOC_ZONELIST_PRIVATE inst=
ead
of mutating gfp would restore normal reserve handling after fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D42

