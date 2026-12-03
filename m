Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FB2B606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XHoQTRpD
Received: by kanga.kvack.org (Postfix)
	id 1D89C6B05B9; Thu,  3 Dec 2026 05:14:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1899B6B05BA; Thu,  3 Dec 2026 05:14:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09EE86B05BB; Thu,  3 Dec 2026 05:14:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D3CD06B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:14:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 51151C0659
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:36 +0000 (UTC)
X-FDA: 85502262552.23.D636E92
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf23.hostedemail.com (Postfix) with ESMTP id D80E4140006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=XHoQTRpD;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=79090e8ed=dipiets@amazon.it" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=79090e8ed=dipiets@amazon.it"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292874;
	b=M9GT2xs2dg1HrpYl/auab6LK9zfxAg02S+1uVdfmx5hREBlONjnn6k7ak4CHBZFlkFtjeu
	e/S25C/ZiLKzAHRdrOKwd7tpPs5oFG1DCsu8YljzXSFMlYoAOBL3APiTXks1qGbW4bViLH
	x13ITm9asmjL7xG2M4Sn+9TLPUm2de8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1jtFTpZ/L7WYZ/I3mHgw6LoYGTPCC2fWFXFsZ3A2Skk=;
	b=7xmg/xPWXJ4kVsMDsjYAaXQK7phvNZ4VF8iquvpPP6tb2Q6cugBEowFYplPiaHRcL2SMwB
	Fx3MV2BmrW3NzJNpLDkoA7pPcHMnQaKk/8mRKllReDOdbEj0T2Mgp/lrKof3tFZjYU42g9
	Z4UczCs5EetDvUQ5VtNQhg3LBaHKg2k=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=XHoQTRpD;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=79090e8ed=dipiets@amazon.it" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=79090e8ed=dipiets@amazon.it"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796292873; x=1827828873;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1jtFTpZ/L7WYZ/I3mHgw6LoYGTPCC2fWFXFsZ3A2Skk=;
  b=XHoQTRpDuawjLyprWRwCRavppx0xVXiZfPsUzKCLyWNFNS2cu7ObjVEU
   tjRdCmPdzUyCC24t4Va6JqYKAHFS2gxg2d+227ozeAYkutpMeeYVKti4y
   iSRDMJ83/Q0BrAxRGyRVQH7RvcfWQgdywcUlieFkIKG6DtdrlqX8FKtn/
   azFziyhWQpsH73PicsXMW1zreAJCB2bQKCtG2I7TZnSOzBokoH6crZk5u
   ClIoMEQXvZQcqXUPXfMylZH/A1MuLiKMSyLjVkU0CFzsIvRU+scLmxtzo
   Q1CLGZCSWdx0hhyuLQ4RuOf9dcMhVLBssqhfC+eM9G3OjO+GV4Tz6XTKk
   Q==;
X-CSE-ConnectionGUID: wuCsT05sTcGaDFZ8EFmylQ==
X-CSE-MsgGUID: X1dxy3eGTiKaii4tMeF4iQ==
X-IronPort-AV: E=Sophos;i="6.27,248,1787011200"; 
   d="scan'208";a="35597619"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:14:28 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:13496]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.100:2525] with esmtp (Farcaster)
 id 3d1a0b1d-87df-4611-bd97-096c699b2920; Thu, 3 Dec 2026 10:14:27 +0000 (UTC)
X-Farcaster-Flow-ID: 3d1a0b1d-87df-4611-bd97-096c699b2920
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 3 Dec 2026 10:14:27 +0000
Received: from dev-dsk-dipiets-1b-77b833da.eu-west-1.amazon.com
 (10.253.66.177) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 3 Dec 2026
 10:14:20 +0000
From: Salvatore Dipietro <dipiets@amazon.com>
To: <pfalcato@suse.de>
CC: <abuehaze@amazon.com>, <agruenba@redhat.com>, <akpm@linux-foundation.org>,
	<alisaidi@amazon.com>, <almaz.alexandrovich@paragon-software.com>,
	<apopple@nvidia.com>, <blakgeof@amazon.com>, <brauner@kernel.org>,
	<byungchul@sk.com>, <cem@kernel.org>, <david@kernel.org>, <dgc@kernel.org>,
	<dipietro.salvatore@gmail.com>, <dipiets@amazon.com>, <dipiets@amazon.it>,
	<djwong@kernel.org>, <dlemoal@kernel.org>, <exfat@lists.linux.dev>,
	<fuse-devel@lists.linux.dev>, <gfs2@lists.linux.dev>, <gourry@gourry.net>,
	<hyc.lee@gmail.com>, <jack@suse.cz>, <joshua.hahnjy@gmail.com>,
	<jth@kernel.org>, <kirill@shutemov.name>, <liam@infradead.org>,
	<linkinjeon@kernel.org>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
	<linux-xfs@vger.kernel.org>, <ljs@kernel.org>, <matthew.brost@intel.com>,
	<mhocko@suse.com>, <miklos@szeredi.hu>, <naohiro.aota@wdc.com>,
	<ntfs3@lists.linux.dev>, <ntfs@lists.linux.dev>, <rakie.kim@sk.com>,
	<ritesh.list@gmail.com>, <rppt@kernel.org>, <rvvandan@amazon.com>,
	<ryan.roberts@arm.com>, <sj1557.seo@samsung.com>, <surenb@google.com>,
	<vbabka@kernel.org>, <viro@zeniv.linux.org.uk>, <willy@infradead.org>,
	<ying.huang@linux.alibaba.com>, <yuezhang.mo@sony.com>, <ziy@nvidia.com>
Subject: Re: [PATCH 0/2] mm, iomap: account dirty at page granularity for per-block dirty folios
Date: Thu, 3 Dec 2026 10:14:00 +0000
Message-ID: <20261203101400.257462-1-dipiets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <avdg_Q08T-ilyNmK@pedro-suse.tail5790ac.ts.net>
References: <avdg_Q08T-ilyNmK@pedro-suse.tail5790ac.ts.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Stat-Signature: c81pok1ugxajhr89hz4ys1zoykjsimij
X-Rspamd-Queue-Id: D80E4140006
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796292873-693141
X-HE-Meta: U2FsdGVkX19aBCR0MrqRhbc45v+wFLxTqgBNvkhyMCu5zLIEIA+oOCQDEMeCCXiD2sM5tjwIDqUs8uhQfNHpYtY9liIfhuVsbb5QbWhm/P+yXFVueVMC+Uu0hJVvOyibMFpwG9e06DS74VNfNlex3/GkbX6hl1BuwAk/wQmwl7KqjZM89uKj+C9A9yM8kMAt/WbCG2wXlCBvqOVMolKzDLacS2ajZAK9bgq568y9AJYpEmpy4QqrkEGFwXSpEiK75gwwK1E/IizTeC57quDmesoJJrm4c42MBgbuzm1xsQcc/2kvUhhUGLxNrDre+3pB8YhNldpWNOaaqDh2OX8BxCrIYSY9gbvtBTKC/aTrWgIpVvPoU0s3vlcfYlGkSNQvbrjTcyEHCZDgK6vauJohRGRADXba5r9Qz5ETnmM4BQaZYO2dFTfYNJoncm5jPw8HIq/oPIahGcyjkZvEChP1i4y+J7g4fmZEG1k0WNh+ZO3okHqWbsatHVW8TsHM9zDUlxxffCYkysoY9fa1Af3pNDgXfDVN92pcjdYAMqoZp1TU/Dhl6jhpHMR3NqMI8f+ChQnXtskmCjUB0eqPfbERmuaEqJd9Z9SIMbuLvjMCUKzGKsa/qiU6kZglHluAo4NKe3fuArN0tnvpxm6X1gzw15rZOUy4ZbUm56k+XYpkeCewHyEkmW5jsFZNnqXV+dRs8V/P2wDX5+RDgvOKNONta978vVJo/mB56rRecNHDTDmRwguIW7UL3NpKPkah8nCFu//589vmgj7To30dLZFUTJhzTcOqbylMWZ9NP2kunYLViat0biCL5nSGjvF6ddTTHYkDmF8iIJYGNkps/KdLSK8rBABb54PAFUd88UHanOAT+0Jsw8T4q3uoLDD8cdKA/wZmU1EMZAJvWJ2HdtFUwMph7aR5tMDQwtLdFPtcIcKwejgW2ZgRKUo+pf5AkoKztfjdWMDq8Tm2ZzBvwzC
 Pp5uVKBF
 i4IKXSY53vPMsqjy9nDdCvKMKnveGt0W5XfpB1tUFAgef8cojPLpAGaq29rM3rV55xR71H7Pn+pLkrcBz+beUMSPAWp98iY00pPlD0G/Ac6LserJ59XcL7lQ53XMNaq9rAbm7Q2eIaBc2AA8mO/Bggo1E43+btWPv74CA5BIErT5daTsap0q6UHn1REFP4qPaby28dnm42fsaClMXa3pRO5tWkE+W3c+Ouyx58tla/VSg5TgcgQfja3Xj/7PmJU0o2gWBVMhFxXroWlatSB2EuEOzpUSTYo6+DZ7k7k+SgXu6k5givGC/G4grCG5Or6w+4Llb6k1Y/uLy7u4p+TpLyp5fFYNFO+AGf/luCMnzUgtuQAeGGpPfFjn7CKMxfgsJXPhkLkmHSSl0TcwZ1j2z2KhO1hQqavkN3R2ImwGvKKWtKyzJh9OSjgX+MtyYPzwPsFWU+vf4vn5luZhLkbngdLOyUk0uBgrLoHpqV+0JrlAci4edvLk4rdPEuZNH4bVyjY4eWng1bS4E5ye/tz/X++VF4OEukxTQ/aC2SHYdU8BgRF5LA+yjKulCDohrraBilt7FkiX8tcf6mFh//Otg9rQmsSnoxktxhp6zKRdKnBVtKtgnT3JfV0T6yI6e0UF7kEBSdb6rOxgCi33ECqjoD40VR8bHOh0jZiMe50Nc0VFsoxrADVl/OzxZTXjc2ODoa1UJ5WphRK2lVDILq/THBlUwcBcXwcW7segpKAmMblJ/zlUiD22CZkwZTER/PnnvNNwHZV+nSTO4KJTYj/lGekPRv9SbjJpCKfxfz7ICKQ8NodR8eBRi4d8HYjigsxYIvn4WqEdOnQ9OFsTocItZEx2hOXiTSYajxBrLPKAdysSskiJkqaOYMmfKZIn7WwJlJpm40SekzxD39l/HzPZx2ZZw7WZGQPVEaK+EovIZLC4A126o/aaed3qwqYPQxvjiuCU6fp8PJQSokMmEiEsRCYNZ2+2x
 l/aCFpdB
 90DzLq9k6wA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 07:13 PM, Pedro Falcato wrote:
> I think you'll face strong resistance to any of these options.

That's fair, and I'm not pushing any of them.  They are just some
tests we ran to understand the problem, not a proposal.

I'd like ideas from the community on how this should be fixed.  In
the fio test the regression cuts write throughput by 59% (from 9,984
to 4,061 IOPS), and anything that reads files sequentially and then
rewrites them in place with small writes can hit it.  
The fio reproducer is in [1].

What approach would you suggest to fix this?

Thanks,
Salvatore

[1] https://lore.kernel.org/linux-mm/20261027112702.3747009-1-dipiets@amazon.it/T/#m3e489f6e0f25f3499b1e95f36eecd4e346324342



AMAZON DEVELOPMENT CENTER ITALY SRL, viale Monte Grappa 3/5, 20124 Milano, Italia, Registro delle Imprese di Milano Monza Brianza Lodi REA n. 2504859, Capitale Sociale: 10.000 EUR i.v., Cod. Fisc. e P.IVA 10100050961, Societa con Socio Unico




