Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07851606A680
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzaOvf/H
Received: by kanga.kvack.org (Postfix)
	id EEAB66B06F5; Fri, 11 Dec 2026 07:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC2716B06F6; Fri, 11 Dec 2026 07:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFFFF6B06FB; Fri, 11 Dec 2026 07:37:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B140B6B06F5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:37:13 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1AE111409E3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:37:13 +0000 (UTC)
X-FDA: 85531652346.09.4B7C285
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 6C87420008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:37:11 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nzaOvf/H";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796992631;
	b=CsuG/RxcwygMGsoWd2l5UknBVsGXdNfgPuK6jnqLJGwrXPppie3bDAu6bzxn45Egyb5icT
	7E/Y2/8tumxcCB7GKxxvbqMAyb8pxMKJ3yp5OmGdosX7zxeOICt1jmEWWn89CFVb91Ma2g
	DqBoZKLC/fVQCpUeY48f/ZrxwlZhMfE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796992631;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uFRIBf7ALnRb3e3GoFmLBC/BchGGRSiIVihQZu2a7pg=;
	b=L8bAuIWwwhRaTltffAIZ5klZTrVVnkMFqSrofQX78ogRiCkGLMWxj8YZa9hWefa1PD+eb4
	ghrDz6dnm0D/1HRJjS2cK/wPOxOJFs21lHsfMSmBBv0j1hH9sHHPrew8fEQ1zfN/lkz3k2
	T5SLTYdYxFAdtG99blRdjnySyGzGKKo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="nzaOvf/H";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECA3D62995;
	Fri, 11 Dec 2026 12:37:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD391F0092B;
	Fri, 11 Dec 2026 12:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992630;
	bh=uFRIBf7ALnRb3e3GoFmLBC/BchGGRSiIVihQZu2a7pg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nzaOvf/HkbbN8qonBs+KZ1q8x4y6Vna2OEo2/kkGOmXJ7L8tbFdCsoddmyP26tUty
	 i4xX/DBtkwNxP2cDd4bebuKx0Vp65Mop1VhTyCfOme9wEbFlwjG2DtX7zqwWyGEbNu
	 /8Jxc0Oa/b9l8aFDsXtPSBdN3lKrwTuKx1l1YYfbuirj3CnJm3Dlu+5Nv/0gUuWaax
	 5WPZ5aT4JSwD6FnrbiusbT7n7BkIbdDUSAz/us7VEWp2jPZNjfmViJdkugxdHW4Cha
	 /UgvkEQZ/Zpxip2cPduOjGDThNxB5DZL4DDfYh0VyL17cI3N9SKtEeDcDS6y1LZV6m
	 j++HAcElBKc4Q==
Message-ID: <sashiko-outbox-263401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 31/65] mm/memory_hotplug: keep private memory out of
 the auto-movable ratio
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
In-Reply-To: <20261211-private-numa-nodes-v7-31-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-31-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:37:06 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6C87420008
X-Stat-Signature: fznitepygwn63xbwhuwn866dtdcj6we5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796992631-935813
X-HE-Meta: U2FsdGVkX18c2vrI93iL/LJ9mJkHOaJZt04sbKrnXaQ4l8ya/hfbFXZuhy6kkLd5e2Gl9XeyGoQv6npMfODbuENre9wZ8l094bUfFbVVDUPOd2CjLz3ix8Yrl0QRyywq3ft1RblyzykBdFp2+UcHCHKWbPHmSdM81pjrUPLT/m2yyfqgTbo9fENMjbXL8jEEAQ4iRpJCuCIl5z/ldlh0CHKzBv/73vsXdW45Apt4Chm1VUra3FvGkORP0IeJFi9Z75yKdQQ2VU0O3vTnuZLMPiv56MmQhfpOKedxFmpu05qUSknZdF8QHoGqYEMknlrywYNbhYS3OrqQzPcQRI6gbRrc2c5lsWDJ4CdOKA8ucdgcTR7mSvCBPHsJ8VxnQlydQDXZo5K3obL5AAju1mgDTqpGnxqGDB7sJys0eLtYPqYw7hDh26BImJQomlOF3R3tFjtovXIFzYeYYcRtuVr/D7hS1mJ4H5nGGcHSVM5/bp58tOEdC31y4YA/HZ2L3QPEiWHEH2YAK9jk4ihHWxiFCH9D5lQzePLK5D4Jtf7P2LtpYdrBWoDC14n6prmWvSrApYXZudHjC7JPndtZRzU2I5pfQzMclozdLpXIDLa0UYwFRF7k/x7DGWMgT/o8/Cyp2ShNtbvCadW78+IRP8jXIR0izYfkfUHoen6dQoMwuYtrVq3m6alhuPeARzdTy254M96zOUU9UVRia4Umthvn/OAEqGF5km6bZxvhR09AYkYyipODHJ0loQIQtzIjcRQIPUeFDF8XSaI8wDQ4U+vBh2hd9XbRrHx70u+9Abj1687jTkb7zcbcyjC0jEBCPU7ymUmP2zjJuVuV/Ac6zGYEWNvxCNf9VY2w8oxpUIp7l/SU5Uj/XquO9ogaaOwQ/6cXZeFOPxOrg8SWA2R8LPpk5Di9ApZZihtzJhPWkfah5aUjfKOSyCBg4KYSprq+Il1Y1MLrTiITgzraeN5/vnp
 cS8gY0C2
 c8sUkFhmLg/T2RAkYssPxNKlUgp3nBM7imbSQ/izpXG4P6MmLdkMWQgjnKfp2TJ8Y9/jgI+sMyHABAGBjUF9whQrRvU7KV5A0kffgW3m4eg2E/pN11k6QjaWfSo2Tw+SMvOBpSJu4+ukxKr7z+NZKhkrXsTxCXCZe1H8XTwoJOn3+EYwaHtnZSgMxntXq1g8hYJxYDv9Mtoaoq7ls6X+88CI7IoZzFgy1CJjnVOp028MQ1fg/EQr4IskB1/I2kXIvXREL3zd10UZYRIm7dSjIpH6EuqMmGIgvOlRGB2xRI7raUfXl8zXAQAG/0WBjJSU9KXojWK8P2IB0TnA2AdmKdo2CqChlx14OU+6Hl8+sq8kb7yLuGie4m6ts9GhpEBIJ3PnMHZ0keDM80S/lOZGhnskh8F6Gt0nIoaxthrN6fBJ4Q0DoCrTsO9bE6oJrMGMAsXLC9ZfjAMTnBnvhga8Z8oqp006qJWyCoRQB5lsHxjxALjQCjahnJMU5v+HerZZdzbb8F90YK5TFXRKLh68uCuDJRSdzsCPzqgj15INW1xYxie260IdVJpxCIUuQA5LFucMIvrSrQE7ENwXEkcyWvaILp7waXVZm1nwskjCietqVBb1jYdPNucAIRD3r2fO9pX1uIYZOapQk6hS4tl9mQQnbxX5C18VW7g7D+D4RamunhdIakLRlXkGo4C5INjIN9FAQ9GqAB7LBmiTpuKhRCMtyQoxmBNAE8hhXrITIEhPKrMjVGHyiqNahUbMyW2OVh1wkRN/NlrSsRFWzy7Az8HdhRjFDFzrQp/jXpEHPCNArHFTcCJzhGik4pEBMG8EcIW1AjH1HNo+53uyc5rwu9WGUV4boNrocLelnGwf7VLdK1u55s3BWbcyO8GqQTdjQVtkVcVDSTA6CAJzxRADLBhFkpXEgA0ZgVy3pLdXQPqjKwXs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs/mm: auto_movable_ratio doc overstates dynamic group
  kernel-zone fallback
--

commit 8c3ee5f5993d2ddf09bbab13f7fa13f9c61dad95
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/memory_hotplug: keep private memory out of the auto-movable ratio

This commit excludes zones and dynamic memory groups on private memory nodes
from auto-movable ratio accounting and onlines private memory to
ZONE_MOVABLE under the auto-movable policy, documenting this behavior under
auto_movable_ratio.

> diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentat=
ion/admin-guide/mm/memory-hotplug.rst
> index 0207f87251421..e63bf67be93c0 100644
> --- a/Documentation/admin-guide/mm/memory-hotplug.rst
> +++ b/Documentation/admin-guide/mm/memory-hotplug.rst
> @@ -523,6 +523,17 @@ The following module parameters are currently define=
d:
>  				 present, for example, because of some firmware
>  				 allocations.
> =20
> +				 Memory on private memory nodes is not
> +				 accounted, like ZONE_DEVICE memory: ordinary
> +				 kernel allocations cannot use it, even in a
> +				 kernel zone.
> +				 The ``auto-movable`` policy onlines it to
> +				 ZONE_MOVABLE, which keeps it offlinable, unless
> +				 the ratio is 0 or its memory group already has
> +				 memory in a kernel zone. Explicit
> +				 ``online_kernel`` and ``online_movable`` are not
> +				 affected.

[Severity: Low]
Is this accurate for dynamic memory groups?

In auto_movable_zone_for_pfn(), group->present_kernel_pages is only checked
for static memory groups.  Dynamic memory groups only check online sections
within the current unit (or skip the check when unit_pages =3D=3D nr_pages)=
, so
kernel-zone memory in another unit does not prevent onlining to ZONE_MOVABL=
E.

Should this mention that for dynamic memory groups, the fallback only appli=
es
to the current unit, matching the commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D31

