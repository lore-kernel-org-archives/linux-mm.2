Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFF4B606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=g33mqJCx
Received: by kanga.kvack.org (Postfix)
	id C11026B05B1; Mon, 21 Dec 2026 10:28:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE8356B05B2; Mon, 21 Dec 2026 10:28:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFDA66B05B3; Mon, 21 Dec 2026 10:28:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A8CA6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:28:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B56461415ED
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:28:35 +0000 (UTC)
X-FDA: 85568372190.23.DC50791
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8563180017
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:28:33 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=g33mqJCx;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf02.hostedemail.com: domain of "prvs=808d0bda4=epetron@amazon.de" designates 34.218.115.239 as permitted sender) smtp.mailfrom="prvs=808d0bda4=epetron@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797866913;
	b=1jgyTYBLmjfRlP3UCpxSi97Yj3mF7sj0wILqzfR85CB0CWuOufgFKNEdAEsparhCX7noS4
	wFuiMNY90ytKX/y4WnjcoU4lwqKmqky25cYsoa2ASL00UR8XuhH4/4AT9Jf4x2bUd3laUY
	T5SEXfAkQmmR9ywDIGD5mBahZKMS2fc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797866913;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MjblUSXqyqcRIxcN8aDRKpO3LK1H8dGNlRVPvMdLgBk=;
	b=RUFUu8TdQLJz/Xu6v3nnwapgaCFfEDxDjOE363/qV6ABvu30kAsxmwfT8bU64EPijQNan6
	FziVBjFkkyOX1vkHFw8z1GorawXG2s9Kvh5bTyOVu4XzzlLQ1cNkK4vR20p5Ih8ekzRryr
	b84H9prqtf3afGInP3cpDq1ZXOmyoG8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=g33mqJCx;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf02.hostedemail.com: domain of "prvs=808d0bda4=epetron@amazon.de" designates 34.218.115.239 as permitted sender) smtp.mailfrom="prvs=808d0bda4=epetron@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797866913; x=1829402913;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MjblUSXqyqcRIxcN8aDRKpO3LK1H8dGNlRVPvMdLgBk=;
  b=g33mqJCxZgrRmSi9tgJU0paP9kJ8PyCGctrwcKhE6nfU0h1HTHF8UO4L
   FCwtSXyDvp7eCbpicxDB7Nklz/gj9XCrMGK8qqRKAW5AnEVeOneYyjBuk
   x6fCoJLPkCNcUWP/z5SRNZpLkiidFbLJMzNQFCPxVUBvAegqf2cvBwXAX
   9ZHh0b84rE5UK60QS87LlSNHnturfVRQoV1iagZRgqh+Qz/pPwE1ryADw
   hAo6G/0sgwJaJyzV4k+l2oGKQTGMwCdaDWOqU2n5PS6ea8hJ/kWPsDknd
   vleDj91qdHhPwMKR9LMXrRwpYyWXPMw+ZATB068iUrky7/XoLACBgmZ2J
   g==;
X-CSE-ConnectionGUID: OfAsZ3F0Sny4B3k0D/nKcA==
X-CSE-MsgGUID: 4WS/1a5HSo6Tydnu21QfgA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37417834"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:28:30 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:18446]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id d4a60676-dc05-47d7-bac9-2fee79ac9378; Mon, 21 Dec 2026 15:28:30 +0000 (UTC)
X-Farcaster-Flow-ID: d4a60676-dc05-47d7-bac9-2fee79ac9378
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:28:29 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 15:28:27 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Shrikanth Hegde <sshegde@linux.ibm.com>, Saurabh Sengar
	<ssengar@linux.microsoft.com>
CC: Evangelos Petrongonas <epetron@amazon.de>, Joshua Hahn
	<joshua.hahnjy@gmail.com>, Harry Yoo <harry@kernel.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton
	<akpm@linux-foundation.org>, Huang Ying <ying.huang@linux.alibaba.com>,
	<nh-open-source@amazon.com>, Brendan Jackman <brendan.jackman@linux.dev>,
	Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>, "Zi
 Yan" <ziy@nvidia.com>, <linux-mm@kvack.org>
Subject: Re: [PATCH] mm/page_alloc: only take the pcp lock when PCPF_FREE_HIGH_BATCH changes
Date: Mon, 21 Dec 2026 15:28:07 +0000
Message-ID: <20261221152809.274253-1-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <92386b2c-afa8-4486-89eb-6775010c00ac@linux.ibm.com>
References: <20261209140603.75745-1-epetron@amazon.de>
 <20261209175947.3155944-10-joshua.hahnjy@gmail.com>
 <20261209223838.90502-1-epetron@amazon.de>
 <92386b2c-afa8-4486-89eb-6775010c00ac@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8563180017
X-Stat-Signature: 9mjhi5f51xawiub8n65eiohfkqr66s81
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797866913-949503
X-HE-Meta: U2FsdGVkX1+YZ/xfSS1msVG1PvMic6UAnrjoNhBGLcuKzAPtmXXWHTNytlEm0bDQBebhlcFDrITKjhYK0RGN25y74eRfddXOQO26jxE9Pl7CoSIXQE8Z3PwaevryKV5evXveVnyBg2H6VsHGaVU2broLxTf9gE28JxT+HqvTmd01W+dJnPZHg7E5TkI+vwbu6j/AHpoMOUvb9MMZWiBPZEdcgPEv/ZWZU8qH8CZsZOMlXNkeVmiVlM/IObxLvyBQq6We/9QNNPH6+TQrSEE5WiIHnkvv5lmtWPm2V1Wg88KaBg9DNLz1E80GVuUa4+DyAr5wUJEw+PExcJ2R77s3QUvxaXbdqo+3KNzF4VHoE6wpdLO5dQXXh8HZ9ZR9Ce3G+qNddZ44M4JYo0PORCSQSV1X8oDAfaI2qXLx4EXQZRmU3P9n9+J90zcDkHl8lFX2u3NGNofwdkrCKbiZhqCtlTnI6CEobW0d6sLex9vGRese9PDhDv+C+/H3SRA0cm3578TwLWg4PQTE3RcM0wvZqaNr2s0i+orQ5L4dHeA49mJAb1d9KVX47/6hoOfPugGIBSfUJEkuneKnMKuNuN/+40vNVgDQeHYJlqK866vYPhym5cePpO6VKKAs+nmYDL8M88HcvbZth/6ZDLeVG3tewknzdyjydgmSRdmGESAn+CB3Rd1BAwVwx4WNksxgjspeTzTYIR9XR582+y4FYurGU8KjNcORnpB6AoDysV+L2qEp07wbEXsMLqTpqY8dkxnPv6l4bx0/QihKXB31stO/g8WzVvVi2fWCCGDWzxosCFiSQpCUG2TeNiPUsWyvJGFcsQQpeHoijEhgxzyC4Gzo0Le1SC2I2yC+QtPql78Z+hN10a1QCHA75biwxqUUXmNZMmDEucxiBuwIqWgEh4srCwPd2tiZ20DypUlG09weXKYNNECIzmrjfYJl9O6n9O+cVIBEExzndsjxNcX3O5c
 BI41zVFw
 f02UewMU+RtVQeG5liwtJ46OuWjy3AwhTyyWRg4a85AXbxqejQ4bwKyiJei1fsvgicNsKFsBNSoMNiHWgGJujetitJ38QuIyA7MGzwF3KZCmQ6CDEwpyZmR6p4YXXHs5IzO9Ka8RpVjoF646V8qKWUuhFLS/MZ0+5Dh4L6yEQEwsH/TzFxVRh98Kd70tDdh5epN12Rttp7atQ/xwatBdcHfnNwB+TRzvtN3qPwiIr4JmnAAddqWPCTpUQy67eDxgosLXo5SpAd/oCWT5Bf79jhKvOE9rVk+FtVdfkyDBT736/5SXlB6jCsaqol3+6suJ3ePSZgkyvRCk0Vz7s1tR1qqbdThInoVi+ocTMoVX5ri2/hdd6/N0pM6p2Fr7Hv7OZaOvsV9EiwB3rdMVRkC42465x4gZj6EcCTqIXs03GUFUGys0ByWdI/XTTt3afSyXU8yKx+p+VsvUd6zpGbVAGMqlx5XHGtbNoOHJvkB7SM+1mhSzREFvzCpJ8DtlWlzG79tUpFYp27oZCi6XihHcfP/U8mK2OLjC3rhQo1PJbE/JHT8Ae5RRP0z5hRlMjKu9kibkDjH6dO2xzsuHpsVxyj0twFFmLp1p5vkjMNi5Lje8wrZGxZ64BCkdh6Kanm+1+cr6SiU4hXxf4sBLsiLO64t2HRnleTUNnKJ06wxKhCC+kNN7YIET0/hkTT33zzB2Awtq6f+/90/pfQSE6l5O7NSF6iL1y8+BQAt1heXyG0SNXp/sVgLLvbogvBUCrZlVwKcF0azIIpfQYfOQuNYb+5J4mci9WX1lRnnYHu/nSgHsnxP7+b2nq/3nqZQVS3Thdp4pOGfPFqpvP296ia5owrAyQcr1IqW4mw+KpvleinXIJOPE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shrikanth, Saurabh,=0D
=0D
On Tue, Dec 15, 2026 at 09:01:20PM +0530, Shrikanth Hegde wrote:=0D
> If these AP callbacks are serialized, and if the allocator can tolerate t=
he=0D
> values until all CPUs are online, would it make sense to call it=0D
> once all the CPUs are online?=0D
=0D
I think that is the better fix. It removes the walk over the siblings=0D
and not only the locks, and mm/page_alloc.c would not have to change.=0D
The flag is a heuristic, so I expect the allocator to tolerate a value=0D
that is out of date for as long as it takes to online the other CPUs.=0D
=0D
For the boot path this is what Saurabh's patch [1] does. After boot,=0D
cacheinfo_cpu_online() cannot know that more CPUs are about to follow.=0D
thaw_secondary_cpus() and cpuhp_smt_enable() could tell it, since each=0D
of them onlines its CPUs in one loop.=0D
=0D
The case I care about most is a Live Update. There the new=0D
kernel has to online the CPUs it gets back, and that is on the critical=0D
path [2]. On a 193 CPU Neoverse V3 host with Will's arm64 series,=0D
onlining 192 CPUs that way takes about 82 ms. The live update path has=0D
no such loop upstream yet, so I bracketed a downstream helper that=0D
onlines a set of CPUs. cacheinfo_cpu_online() went from 36 us per CPU=0D
to 27 us (31 us with my patch), and the update at the end took=0D
0.04 ms. A live update then spends 5.3 ms in cacheinfo instead of=0D
6.9 ms.=0D
=0D
Once Saurabh's patch is merged and there is an interface that onlines=0D
a set of CPUs, the siblings can be updated once after all of them are=0D
online, and my patch is no longer needed. Until then, if we find an=0D
acceptable path forward for it, I would like to keep the patch.=0D
Otherwise I am fine with dropping it until such an interface exists.=0D
=0D
Saurabh, thanks for testing and for the numbers on the 640 vCPU guest.=0D
=0D
Best regards,=0D
Evangelos=0D
=0D
[1] https://lore.kernel.org/all/20261215180206.2250996-2-ssengar@linux.micr=
osoft.com/=0D
[2] https://lore.kernel.org/all/20261210103526.27255-1-epetron@amazon.de/=0D

