Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8EF5606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=LbLenM66
Received: by kanga.kvack.org (Postfix)
	id EE6976B05B2; Thu, 17 Dec 2026 02:43:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBE876B05C8; Thu, 17 Dec 2026 02:43:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD4E66B05C9; Thu, 17 Dec 2026 02:43:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B66FB6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:43:11 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3ABD3160227
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:43:10 +0000 (UTC)
X-FDA: 85552684140.14.8C5F091
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf08.hostedemail.com (Postfix) with ESMTP id CD0F8160009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:43:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=LbLenM66;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf08.hostedemail.com: domain of "prvs=804500362=epetron@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=804500362=epetron@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493388;
	b=sTtVcJN4xMhKPfRNvbf91LVCYH/jWAkT5aYJluTId3Tb65WoXwnnD7VsS2HQdsd7Cv0x+2
	3HXYiXJgQSJqkXPrX26eRkGU/jAGd6S/7Va/q4oOcI15RfJWFZmsa/mrMmCqfBtHli/GY1
	RqYp2kVNd0gK/O1NGTwOODMM1GgNzm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9X92er7SGTXl8U6uKS/WR2mPtZ/qRd0CWdemudh34+A=;
	b=dyMe6YUw9ytEupUedLiNbjD5xSgV/piu9bkLAWZ5J/6HEILl7/bEAVRZ0d3RFpp1IpkNkD
	nz6nK/7RxoaA6EWeGeL67DPr6yeX/EWe7DtK0qkuQokzUelW27EfH26vVaV+iH4PRSPQiL
	GJodxCa0C2DYimdRQoI0+xMFuK7aM/I=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=LbLenM66;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf08.hostedemail.com: domain of "prvs=804500362=epetron@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=804500362=epetron@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797493387; x=1829029387;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9X92er7SGTXl8U6uKS/WR2mPtZ/qRd0CWdemudh34+A=;
  b=LbLenM66OF7k7RR3EeN/dg67EfOZdTOAiUPODI0yNlBYOcyd+nYVDcdX
   wW739ag/BYEfwxkKbx6ynfteIfpSFyRc+vG3fC2c49Kx4W74LrKUKR47M
   0NP0l1p2meq+ezcPHBIY9CDOqp3olHzKN41ZFgs+j35gSeD3T5M1midNE
   3EVnvhb76ZnN8HwmkX4h23j1vZ8agRUAO7HIB+/XLGSIN59GGTmuVl0Tn
   5hFSvlI3PpwEUtD4OiO6if0wblWDhWpSBgtiYzxhrnIWWfTz2b05fVV6F
   RvZWz09qRXBpPVmxVBuAT03HViK606+EPeq+H2jBkpkVXit+xG3kAVOtF
   w==;
X-CSE-ConnectionGUID: Ti5pkfFjTLm5AMTqZnxZpg==
X-CSE-MsgGUID: wY9/kiEQS9u7X4b5zAS0+A==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37212116"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:43:04 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:12472]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id 30d066b6-3e9e-41b8-bc82-630ee4f7ffb7; Thu, 17 Dec 2026 07:43:04 +0000 (UTC)
X-Farcaster-Flow-ID: 30d066b6-3e9e-41b8-bc82-630ee4f7ffb7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 07:43:03 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 07:43:01 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Joshua Hahn <joshua.hahnjy@gmail.com>, Harry Yoo <harry@kernel.org>
CC: <nh-open-source@amazon.com>, Evangelos Petrongonas <epetron@amazon.de>,
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, Huang Ying
	<ying.huang@linux.alibaba.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>, Brendan Jackman
	<brendan.jackman@linux.dev>, Michal Hocko <mhocko@suse.com>, "Suren
 Baghdasaryan" <surenb@google.com>, Zi Yan <ziy@nvidia.com>,
	<linux-mm@kvack.org>
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when PCPF_FREE_HIGH_BATCH changes
Date: Thu, 17 Dec 2026 07:42:50 +0000
Message-ID: <20261217074250.95572-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210100239.3155944-11-joshua.hahnjy@gmail.com>
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
 <20261209223838.90502-1-epetron@amazon.de>
 <20261210100239.3155944-11-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CD0F8160009
X-Stat-Signature: x5sn9rmfu9es1gfmbqpqtq3w6rnjiard
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797493387-313041
X-HE-Meta: U2FsdGVkX18U6acVXmm0rI644YQZxMO9JvEEfEsShRbDhVyzEwMHxEaKgMk6LYZemKDKJ+fH0/OLjORbDnZ3tNJbvZ7M9UeQKVrUtTrBvlkam7HD6p4MLHHUGYxS9mNsdNcEzfujryBKjGUTuJjZ1m1sPUukrbk9JmbqgCeUN5j7y7rCG7D8NFDpTU9lbhEukJv5Hm7HtLQXAlfYnEZF2vz/Uws/x1wkIxv/TeeoaLm0b9mGbGOlmcklUOYR9Sm99Gzf/5+wPbXOAwg7MAYZJsMiGFwQbKURPxJ4dcB6cxEIzy2XCP0HfNdSoA6CgsuOVfYG62gKauPv7pELD3f61NPH/97wUrACEJkRT0gWpBHSdi8rXPXTv31ghkiA9/X+GS9aenro/x3ijuQXmAeLdLupNNPL/pBWAG/waqTutjdXayQ2VUp3ylPwLTEVhA0a6PhyF5kfZy4BHxoinJjdT99CawPkplVBcw1X5kFMwkJQXNlNcclkCoJ1ODAl9+3Jajr4OeayBoOFJPZpd61AeoiLxUcWabPW+fPXfOHMhjZnz56EihkqLQvNy1eRGRJ4P3yUjk8/dPo2i/V3qJaXDV83Zyy8yUTkmumL7R64xw8rktLbk6pO0BmWu8BLmorg0LTXa1cGDuD7wRNmvaLVcwA4+Y0yiG4k4H5QOFT7//dTnWSJ7BsAToxTibLMzlOStgCfQQhpORQWk9ZPls8my15ppQ2nscHkdFH5sDqoz2DpNB46aGEGVOesIrqiB/64kwUxXt4sTwLlo8JV1GWZNDdyFBtyHWp3f4YRg/CktBH3APoA8E51q76X687TPAwnsb1tdB5B33bNtzDdAKlLsPdeWXVXAhOoIFa0HWv2FEnGrXMlrAu/N1YTQFfWzH/SX56IUQU88gk3OBIhgRcYBIj+dXyc0OyY07XGqzXL/qoW+ErUE0UpWxZzPDgFQmwoJLOMfOtCuI86kWnbPk/
 /OLE1713
 ZD5crIXbcUh8h9vEu+FA3TsgsqIgWIccqmI/c8UrMAeqscDEcd47wMOKfgxInfNFKqZoxl/bSXc8b8XwKDGGQFezCzf2iWBME0lfeHvKoEmRqTPyKnEUO9scF3ltUhDe7WNt6AsUW+fBzsR3pASyFXuXpLpqkxgqsrT+N/lflIxAEbMgazyQt9n0IQAEe0+VX3SvHHltsy7BhdcaSmvf38/wLp6b3czVPWVMzr4MWStof9sIGBxIPzNrulo/FnRubKBdEeHtPFeWKZyTNYrRWyXk9WJC0aq3YDuKAJrGH/8aUTQV+QiYzmgqCtDm92K6uRV03X3GhfeS8Xldy4N8XdzLF5WvpXmQ3LiQPV4vn7h5Dq0F7+jKBjomPi7fwr0Q2oTnu5ZCNG9c1LqIe0yacIeyyBSK6DL2OeUtLGz1NxryejHjZ5r+3/soxFs1TiYWv59duDB3Qa0YQ/LI7lmMRU5q4K64gbMOrr4sZyYULc0fblEpicLMnKvh2bvTZQp4IYHOzyiDkkpjMVucbP2GflR+e6oKtt/uN/G2J63KM4u5Zp0JMn7scn2ykpGdXukn3in+28N/eK3T03G9UnPlqd/JykIxvjEPQkmAoPFiBNu7JyHI83+17CLv8bhWoWOBlyKJmOYSOZ2TzKHgcnvDkfTvtpUyJxPh2J+conIF3rtYm4b//HFvZMsGp0xwsjjAmrEDE0Qc83KTp7RisuzjfJgWnDPBYbEl97WeQrJlS7wUrAM4DyLth7IHYGhmFnplRwEaPZSVFPF2Z2QokLeGvMiKuy8/26F2f84+zK+Hlzpvzl/PoAQNlwAmp8PW6lKeriW7OGNWt9LNdvPermL9S8LiKIaYRMv2hm3mys923zWOWF+FJ0KwA/iIkMyxI3gK5Xcy+s/P9HhKjPb4mMN2dE6GlCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua, Harry,=0D
=0D
Sorry for the late reply, I was on vacation.=0D
=0D
On Thu, Dec 10, 2026 at 02:08:32AM -0800, Joshua Hahn wrote:=0D
> I see. Please excuse my ignorance on how LUO works, but I must say I'm=0D
> pretty surprised that (1) 50 ms is possible and (2) of all the things in=
=0D
> the boot process, we are spending 6ms in CPU onlining. For the figure=0D
> that you noted in the original patch (6.9ms --> 5.9ms) is this on a=0D
> normal boot, or is this for a LUO boot? Just want to make sure that the=0D
> 1ms saved does indeed apply in the LUO case as well.=0D
=0D
We are not at 50 ms yet. Pasha reports that figure per hop from=0D
prototypes of the Caretaker approach [1], but the RFC itself is a design=0D
without patches. In that design the guests keep running on their=0D
preserved CPUs in a small Linux instance while the host kexecs. The=0D
kexec and the boot of the new kernel then happen outside the blackout.=0D
What stays inside is handing the guest CPUs back to the new kernel,=0D
which has to online them.=0D
=0D
The 6.9 ms is the cacheinfo callback alone. On the 193-CPU host the=0D
whole pass of onlining 192 CPUs takes about 82 ms today [2], so=0D
onlining by itself is above the budget. The RFC relies on parallel CPU=0D
hotplug to bring that down, and that has not been posted yet either.=0D
Until then the ONLINE callbacks run one CPU after the other, each=0D
callback pays its cost 192 times, and 1 ms is 2% of a 50 ms budget. So=0D
it hardly shows today, but it will matter once the rest is in place.=0D
=0D
The numbers in the patch are from the live update case. The CPUs are=0D
onlined one by one after the new kernel has booted, so=0D
cacheinfo_cpu_online() runs for each of them and walks the siblings=0D
that are already online.=0D
=0D
> Why would "writen under pcp->lock" be wrong? That still is true,=0D
> right? : -) It's the lockless test that I was a little bit conerned=0D
> with.=0D
=0D
You are right, every write is under the lock. My worry was that the=0D
new comment would read as permission to test any bit without the lock.=0D
That does not hold for PCPF_PREV_FREE_HIGH_ORDER, but it was a weak=0D
argument.=0D
=0D
Sashiko is also right that my READ_ONCE() races with the plain=0D
read-modify-writes of pcp->flags in the free path [3]. KCSAN does not=0D
report it today, because mm/Makefile turns it off for page_alloc.o.=0D
With KCSAN turned on for that file and a thread that calls=0D
setup_pcp_cacheinfo() in a loop, I get reports between=0D
free_frozen_page_commit() and setup_pcp_cacheinfo().=0D
=0D
If we still think that the patch could offer some benefits without=0D
making the code worse, I see two ways to move forward with it.=0D
=0D
1. Keep the bit in pcp->flags, as Sashiko suggests. The writes in=0D
   free_frozen_page_commit() get WRITE_ONCE() and the comment says=0D
   that the flags are written under pcp->lock. This is the smaller=0D
   change, but this one bit can still be tested without the lock.=0D
=0D
2. Take PCPF_FREE_HIGH_BATCH out of pcp->flags and make it a bool of=0D
   its own, handled like pcp->batch, pcp->high_min and pcp->high_max.=0D
   zone_pcp_update_cacheinfo() updates it with WRITE_ONCE() and=0D
   without pcp->lock, and free_frozen_page_commit() reads it with=0D
   READ_ONCE(). pcp->flags then holds only state of the free path and=0D
   its comment stays true. The cost is a new field, which feels like an=0D
   overkill.=0D
=0D
Which one seems better to you?=0D
=0D
Best regards,=0D
Evangelos=0D
=0D
[1] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.or=
g/=0D
[2] https://lore.kernel.org/all/20261210103526.27255-1-epetron@amazon.de/=0D
[3] https://lore.kernel.org/all/sashiko-outbox-261234@kernel.org/=0D

