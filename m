Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFEF0606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekt2FRYi
Received: by kanga.kvack.org (Postfix)
	id 14A3A6B05C0; Thu, 17 Dec 2026 02:39:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FB276B05C1; Thu, 17 Dec 2026 02:39:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2B326B05C2; Thu, 17 Dec 2026 02:39:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C9AFE6B05C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:19 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 59BA6C01EE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:19 +0000 (UTC)
X-FDA: 85552674438.22.842541B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id AA20920019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:17 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ekt2FRYi;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493157;
	b=hLsJHZDMybgaxri7pKDOVNS46K6XPKanHhjXoMQo7KK0ao+Lcewy2TbP4Y3jLAevmnqWAb
	/eUgmKck/Dc7jQbdtiraRjh7LqcLDj0+V5EpvY75ARfHuD5lByEyuFoQt24WzOuuVO8GiV
	0UwA/hBc+aeAwfjvrv8D1bFa0ic9aHE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493157;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E7n35/fXaAtsVlJq69L2fe/aED2OVol8yutqnMahNbA=;
	b=xckfJDfR1HaMoCaPHpagk6OVBRZwgxd0+VMmhXbOvo7RwEacU8+zQoBckokvzbrugmSHoL
	bVVakR/fzKE7rsuNHu9RWKigM//oZ3Cpfi7m/ZTfapcd7a4LJT++eUMh2JKZAAhPlR6eNx
	3NmewZFInt21nPvkPVSvyjqUSRjhjXM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ekt2FRYi;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8A83416DB;
	Thu, 17 Dec 2026 07:39:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A22A1F00936;
	Thu, 17 Dec 2026 07:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493156;
	bh=E7n35/fXaAtsVlJq69L2fe/aED2OVol8yutqnMahNbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ekt2FRYiO/8TJpri4JqJ1XttUXrgz+CV8BqKfqhe3vP6Xae2/+4mOsT5NQBdT01F1
	 Rx9IP1OeyBVmCXTpncr5l+DYvF8sO949W2rAooeEhCnNjmxOrubnQBAFWGQm+ikFSX
	 rEzcPno3OJxpqHLJdkAv2p1eba6Q+ysX0EXoFIOfKexc6CX9iiaw5/bcK9eGldZVZq
	 YQ8e3gG++ZvWKOcV08g9DzdWie7XyGwoqAgUpU65RHHIvtK06zGV8ELNZ0L8Yskjgk
	 y6zzSGiftEL/PJcxifbwfIQRYBYSkk8fYYuU1yGOM0KYVCnv87CIv3cAcGiTH9cKdY
	 JLHzySAj8LR1w==
Message-ID: <sashiko-outbox-274715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the
 system goes down
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:14 +0000
X-Stat-Signature: ijwiwpxkfijgp99tcp4rdej47a7kh9uq
X-Rspam-User:
X-Rspamd-Queue-Id: AA20920019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797493157-610512
X-HE-Meta: U2FsdGVkX1/iTVqU/njJGNTqYX29QSZLuiIoTDOnfJ5pdE08Iqu2banDrv3P3g4fqe1nsqsupsIPFuYyU6fGUosBT6U3M2JDm+oO0L6KzAa5zgbp3VXEJCrEO1ak9BlZ9zhxMhIRh6pgWg0Yri3gdp+ScvVUXStguunHXwk8H9zwqpN9Hup6VzqrDy9bzfwogJ9Pkcyyg5KYpoRf7ErEqFbNQAv4HIJSqoJGNCwuOp9c1Zr4seLLCRQwXKlKS/j5PCwSYPNj/1uYpmzyeNuVoPXFjBj2C+yoT2TKiS9DCF+TW1cjWZiMB3BIoE/+his9qRVt9UJMcw/TECwM0Sh3+S0LgriE41dqF63yfOPNJ3hlw8G0mH0pLInYbNMa7FO9iitPfP1Iwo6baqKn4afeF3cVjbUdq0ekKpbr4u62pMKmhfcAzO7IXHLO5E3j1UWPn3p2WROoSClSR/DYMjrTtDOlWJlu+PYBqJCV7miDZllvY9s1Gn/CTbc+4sI9YRvkmwoZPO5GsQ91VxCBye5B4TEdUuSWYZbBltS/qLzYpDln7AJcdwFgHJdYBPo/vqeaMyyBjo7xOXfUrPpSPdgbBGuOWc9HuDqukm60lguK1CjK92uy9zeqrsqy1jdmm9eWnn+UthMjMNg61QfvdlACJeYACKny97E8kZAL+u3K5DNs4BdI7jJdxZ9zEm+egP5U/TriLBRPlZnHHSl29Az+qxwlNKMw3H0Q9ZSdzIOs4CIijHICpKGvx+WzNjbSeUGQDzvODS6kcsMKFKZIYF90c9se12EF2Ii0U9gEKfK9Akb6OiQFC4tdwPWYOvId4pIqXLzPGckujvHYZjIl+dcPvGRgY0PgkwchLEtrrUlfY48fXrwzYnC6ahCivy3xIlZKMe/lOR6Q6DXJBqB2SxC1cQ6LQxoYuj+MX+5gLIJz+eZ0U4FZfnKoqjfgo/pvGmgkcBEkoAOAea6Kj77BldF
 lI6MU4mj
 SAWhf1oxvRQufKf927ZU0mSOTWvbWteNQXj4FOGz9RkKmPbZ8kUFkfudTGX7KL8KFqfWqdOscpAyc8yciEjkzzCvKOR5Z4SyBIZwpo5H8iE+EWAh4M1uXeo5Bab2YJYkDSK9c5TLRR5DpyrNkggF09WJqO2MKprUSa0U2P7vOBtOCJS6RSj9DC1QzB0skB2rTnwlcI6uuzRWWTGxm3wPJLWEdlRwZeFYkB8IsNgU1S09rNWxYF5f1Z6q1vf8jclXqfjUaWdMqkZtBhEiE1YIjJY3T5hOiuopSmGUH14AG9SejlWG1NqpQGKh/7KbzXpjvR6szYUkaTRlqHIF5LPsALRAAfi4/tHEMNCKjyQPQztSY/9M3KegZtvDEJB24TWygJWzofIzFt7IgUjF53HJp7IeePLlyxVXDNAXJf/xLOSu8cLLNDc2N2/9KJ7BVHDesEgiXcNeHUwdoOZv8gGTPq/5NPLuMJ6zHhwjw8vWAGMijatxv2YQIVEb6tc3/CQwdS4zZtt6OmkyDmtZO4QmDPw8lBeSSmiE/EqZWll7VxEB/M7IBLkK4p18qKcZ9V5VwH94f5VWtRDBnsZj67iKC7k6VPowc5nevCtoc+QIY/KWDiUd1yWxyvxZG4G/3dDBvBgGeIHl5eaIvQJjQOhvg5QzcoHAmUn+i+lkA+3FILZXCroO8p8sUmEgRq2BRmz+TxaZL4vyqPuLOiw1exXdTpKKKBHc8r4uekTVpjHZ9l5+lsqXfAN/nKaZJZovRyCBVxmJw7PtSsxSbHbjG5c5jbvrQ+BJMeFy813WwjhHQ5FhAqStcrG3w3bmg8C8G/RxO5te1lT19//oL04tL2S6okCNSWTGtv8UXT/tqKMbpDxRF+01L0tKdI8fAei3weRCezQiJld+PVd4UxHwJK9webG0FNLTOlNkya1/Vc/4kRepABZO2Z/PuVm15FQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: late shutdown check in offline_pages() repeats per-block
  global drains
--

commit 9a91a0919512e278a0c798429b823ab906caaf66
Author: Chris Mason <mason@kernel.org>

mm/memory_hotplug: abort offlining when the system goes down

This commit adds a system_state > SYSTEM_RUNNING check inside the
migration retry loop of offline_pages() so memory offlining aborts with
-EBUSY when the system is shutting down.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index 2db2df0e70fe0..a1c4cc48e2176 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -2079,6 +2079,13 @@ int offline_pages(unsigned long start_pfn, unsigne=
d long nr_pages,
>  				goto failed_removal_isolated;
>  			}
> =20
> +			/* shutdown may be waiting for device locks. */
> +			if (system_state > SYSTEM_RUNNING) {
> +				ret =3D -EBUSY;
> +				reason =3D "system shutdown";
> +				goto failed_removal_isolated;
> +			}
> +
>  			cond_resched();
> =20
>  			ret =3D scan_movable_pages(pfn, end_pfn, &pfn);

[Severity: Medium]
Should offline_pages() also check system_state > SYSTEM_RUNNING before
zone_pcp_disable() and lru_cache_disable()?

Multi-block kernel callers like dlpar_memory_remove_by_count() ignore
-EBUSY and keep calling offline_pages() for every remaining block.
Because the check only runs inside the migration loop, each block still
performs global page and LRU drains, pageblock isolation, and notifiers.

In particular, lru_cache_disable() runs synchronize_rcu_expedited() and
drains every CPU before offline_pages() immediately aborts and unwinds
the state, slowing down shutdown on large systems.  Adding an early
system_state check before disabling per-CPU lists would avoid this work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D23

