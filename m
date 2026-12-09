Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BE55606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=bXUUhvIq
Received: by kanga.kvack.org (Postfix)
	id 431676B05B0; Wed,  9 Dec 2026 17:38:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E2AD6B05B1; Wed,  9 Dec 2026 17:38:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FAA36B05B2; Wed,  9 Dec 2026 17:38:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 085866B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:38:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 92FD9A8111
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:38:55 +0000 (UTC)
X-FDA: 85525911030.21.AAC0C62
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf25.hostedemail.com (Postfix) with ESMTP id 40472A000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:38:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=bXUUhvIq;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf25.hostedemail.com: domain of "prvs=7966f4ee2=epetron@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=7966f4ee2=epetron@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796855933;
	b=ODWy24OhflLBITx9nE4cdEW1wNqGueHO4KkmSNHsMLdkPCpxu5Z7TSYk+UAAU0JmJJ4SFp
	oZzxUdGHTVp1celAp1788Ip6x1f3h8TLsR5dnkGm0nvwlveYYmazqjTpJhrv+eiwQo+7LH
	dhzkSSVCSrzPV7vOBdctfexaPrOJvLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796855933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uxsPu3ehqLjlNvE8WALH5ofHLLPxqdPIZIwLurz8zbE=;
	b=a58vH/vGycS9oefRRVwsVHKT7Vu63Fqb/cw92nIiuL25RAOZyIkMJK1Z7TtUSWTagJIn3f
	x8gUniu8zOiwYvGR/8EdLN+9tQz3t9xHE2UJ1wEXS9O461d5tt76f++lmiZQUtyvs0nQwC
	EK+IW20qTpmIV142j0HBCTrpoUv7qMc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=bXUUhvIq;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf25.hostedemail.com: domain of "prvs=7966f4ee2=epetron@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=7966f4ee2=epetron@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796855933; x=1828391933;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uxsPu3ehqLjlNvE8WALH5ofHLLPxqdPIZIwLurz8zbE=;
  b=bXUUhvIqvPSCUQDVtRU+sondUd7qaY7E7B1mCPBiB7nuNGJ8EyGkMUmz
   0JNyUT9TScsTLxwcqu5i9+ZdTCDZu0qpzjUdrIvFW+tOre5OA0Z9rM3Au
   FqJVEc9I8LgJP7DszfaCe2R6kAkIBXIouAz94JMnRKNBX0EJ9p/RQKSvP
   cvieD1a9KsKPi430Zuk65Mns7wMXfwvxdhqarBGB7kVuPU9v/wMtQKLdw
   fBtferjeGAwxI1Hsy6VvJcXAnkUIeXeas5ujACH0qFlI3layqdExo2qJQ
   X5/SdGKXxqAMR8LfaTUxBPyD8AZyznHpv75YoflJ/jbcyJzU3iyQpTbf8
   A==;
X-CSE-ConnectionGUID: 1NpYfpBOQ5+r86/QuXlhKQ==
X-CSE-MsgGUID: 7DCo7VzpTIKl8DtLHs+c0g==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36273775"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:38:49 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:30236]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 9831ce16-4c4a-49cb-a2ae-7be522bbf95c; Wed, 9 Dec 2026 22:38:49 +0000 (UTC)
X-Farcaster-Flow-ID: 9831ce16-4c4a-49cb-a2ae-7be522bbf95c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 22:38:48 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 22:38:46 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Joshua Hahn <joshua.hahnjy@gmail.com>, Harry Yoo <harry@kernel.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton
	<akpm@linux-foundation.org>, Huang Ying <ying.huang@linux.alibaba.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, <nh-open-source@amazon.com>, Brendan
 Jackman <brendan.jackman@linux.dev>, Michal Hocko <mhocko@suse.com>, Suren
 Baghdasaryan <surenb@google.com>, Zi Yan <ziy@nvidia.com>,
	<linux-mm@kvack.org>
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when PCPF_FREE_HIGH_BATCH changes
Date: Wed, 9 Dec 2026 22:38:38 +0000
Message-ID: <20261209223838.90502-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
References: <20261209140603.75745-1-epetron@amazon.de> <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: o4gyuef1ryrod8518sp3j6ami79ya8bg
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 40472A000E
X-HE-Tag: 1796855933-759945
X-HE-Meta: U2FsdGVkX1/T6ohxNH/j7foBITrFjUG5guja+E+Io3noFYz3ObZ6eh4DfCAdzO3bbJX5lB1D0Qs57DH90p61rt1pu6XvCKimbs45f6/CCbP/3n0kmKRwkVnkuzryaiN+j8dwmL9HIxqILTQpu+zRshfcIclQLUkctes0c1zBx+1KyBd5SX7mx/rieem566B9ZdWHcpuda/uWNyZospUZwTQefGfVTta9ztMC9bRIpAyBbYbaS5gBoysqgetiMMdIEAY6Mr3Mg0UltkUBQjSfROaauQHAcCT9YfkF6OceYO7DGxnjm/uk6grMTFpx68Iwkrmsi7nEmiuz66poxbSz98zuwLRhYdjJJd2w9k6jm12NXctBGUNjXB5pBhEY0D0KOvWJmRLJ4WpXSHIOTAzDWpwGLsdHSM+oKstg1bcplYmJE+3SbAewE2Z07lu1Ixo5q/qcGDqD+CXzkdSsPCLA0EU74/knh6PMVdIbkQVkXfOVPHZmcNtdxhOGNGZiIFb26hS5ZPM7m0M5d/HinIN5emBsUgkDxChtBoaz60LVJf1Le+e+Cpk1KaicMXQ6dmjwOwOlGKxsL0+jDQs/oV0ukLs60TgXBnIzcCoHJTybzfZkR23Y+SqP8CzkJyWbRwDYDOT6WCr6tzyZohB+NOKAkWEUXtCzx/aHQlMrwgux9BaVtdZG5loLn0p2/Yu7vUi22g4M1WNkb2aJev7cXJX9fkyeNfbnCqPbFeep1sTTmsLv4jDf8eR9e+pJBbsG7nYNWmy/VokkU9tVrmhH77GT+uSY/4x1XClHTqGBoJ4kzpfcZbuzDs4BzxBR4D07QHuVKR1qKRlcabfh2sS25p9n2up4t+re0KukKD+10V1OChFfcgO/8dyVA/XHjUSLwF7lQQ5JXOvvqlfN1zXF8XN4VgkKSfTt1Y4xZhlr51fp/uJ8vzLGB991EWbAYlh0rGp2pCmMdcyR+6zm1MnkYfN
 Xm3TdsP4
 JZMGAay8zh4xrrV7O6CvVXJ7vH2QWr1MvlpKQXOyyto+OMhvB+FeV8/aJD32CkPesjAsbZRP6t8DuJotZz6WhCMdQckPgavDiPrsAB/KJf7jRbCdyvoInLQacYX27M6FHOUX2ydINaQA+co4/OcRzOoy0boR47/WnuAGj4yNM7tYUDRV2UypkemCOETy4br944mZ6sJ5AywrTXm6alCnRub9J0nJn/JiYhymie5nnS1UTnw2N8nQ3/DFWzfaRD1qJ17gC5FZsSfhpmSTuDKNq2UU7axKTntsjD7FPpjU8YoqD98ypkH/u0FepHifoi3xKqeKtkwR3TchIauVslzA4gv2ImOyhiawrU30eGqjE23VOe3v0hK/FMm1b210wGzlZcYDIk2GpKVLRuxj4/J2KTdnsjt+qYXNJVJ8EriIubl1zwKHTjUbGp0a3w//sT9G6ZdLND3Yh8+s7ngMP/NPA2uDoT6q4Ft68mdPsSb+VaieB+EZK3FYymVFPY1G97a1FPndU8I8UCc1KhrNnCHyL2K5lsWTjjlsyNGVSLjbNs39yvFvBTnM7yQxex7+4a2YsPZ+vTndXoRrx1o8SQtlov4JFrHBu/ofbruWIPKV+5eFt7EAHx4s8vJOTWxtCF5wsYICUcPeJbqaU2POwypKI6QNZNhgRRbRoXBjpttFFvqza6BO+RohnjzRDhhIe5qvHXFgofchoGq7oxcMTm3yYnhX24LP9VTB6Q4RaVhWiGocEXCx9QN9HPgwYsxeNizPAfvP33bJ9UeCY6t3q+kW04+pCOsKjMMx6/nnbuxs38zcqSW/RYKxKf2mwSVp0Dc5cU5KFp50N2CWVKER+PzlgXKkO53sK5I3fWhECIrXhVUKWwvLB3qmGROo5pfd5GYD+0Lk+e2uleGdBfyczZwB1DEI0Wg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua, Harry,

Thank you both for taking the time to look at this and for the quick
replies, I appreciate it. I'm answering both mails here.

On Wed, Dec 09, 2026 at 10:02:18AM -0800, Joshua Hahn wrote:
> Thanks for the patch! Just out of curiosity, I was wondering how you
> discovered this optimization opportunity / if there was a concrete
> usecase where this would be super impactful.

The use case is live update. The Live Update Orchestrator (LUO) is
still fairly new: the host kexecs into a new kernel while the state of
its VMs is preserved. The target is to keep the time the guests are
stopped as short as possible.

Today the kexec and the bringup of the secondary CPUs in the new kernel
sit on that hot path. Will Deacon's series [1] parallelises parts of
secondary bringup on arm64. The CPU hotplug AP callbacks are still not
fully parallel: they run one CPU after the other, and
cacheinfo_cpu_online() is one of them. This patch tries to make that
part of the bringup cheaper.

With the Caretaker approach [2] the goal is a blackout of under 50 ms,
and having this figure as a north star the 1 ms could matter.

> But we do have to weight it against the complexity that we add. For
> instance, it looks like we introduce a lockless read for pcp->flags
> which then breaks the convention that is outlined in mmzone.h:
>
> struct per_cpu_pages {
> ...
> 	u8 flags;		/* protected by pcp->lock */
> ...
> }

I went back and forth on changing that comment to "written under
pcp->lock". But free_frozen_page_commit() reads the flags as well:

	free_high = (pcp->free_count >= (batch + pcp->high_min / 2) &&
		     (pcp->flags & PCPF_PREV_FREE_HIGH_ORDER) &&
		     (!(pcp->flags & PCPF_FREE_HIGH_BATCH) ||
		      pcp->count >= batch));
	pcp->flags |= PCPF_PREV_FREE_HIGH_ORDER;

It tests PCPF_PREV_FREE_HIGH_ORDER and then sets it, and that needs the
lock. So "written under pcp->lock" would be wrong for that bit, and I
left the comment as it is.

On Wed, Dec 09, 2026 at 04:22:10PM +0000, Harry Yoo wrote:
> "pcp->flags must be accessed under the pcp lock, but
>  PCPF_FREE_HIGH_BATCH flag is special and can be checked without the
>  lock because the free path does not clear it"
>
> is quite counterintuitive.

I understand that, and I see it. I struggled to find a clearer way to
put it. Any suggestions?

Thanks again for your time and for the review. I'm looking forward to
your thoughts.

Best regards,
Evangelos

[1] https://lore.kernel.org/all/20261009100738.31288-1-will@kernel.org/
[2] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/

