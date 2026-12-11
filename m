Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66216606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4M/TynP
Received: by kanga.kvack.org (Postfix)
	id EDE2C6B05B2; Fri, 11 Dec 2026 13:19:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB55D6B05B3; Fri, 11 Dec 2026 13:19:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF2256B05B4; Fri, 11 Dec 2026 13:19:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B62436B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:19:12 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1E839140976
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:19:12 +0000 (UTC)
X-FDA: 85532514144.06.B89C9FE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5F5E5140004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:19:10 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F4M/TynP";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797013150;
	b=YLtb8zzFNt+ErPksfDcudg0/DGy8jaGsjMhl9TBxakaPOdt7LOnnwDIX6TrS8dlNMYglYJ
	nQBxGDq5WIdwsgYPSoxdHYRWznMoTrg39DRefAL6EtsOwtdL0O6Gr9iQ7cXJ1UtQZKyX2g
	2sVRGpihFEnRHN8tCniMb5LBjHWtu0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797013150;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lz304ZIJcSSrSODbU4n4zlwtQBGvYdDoQJX8+ipwHmQ=;
	b=IAbyEPzmwVT7Ns09x6iPgZeRh0MNQHRRMKyhZKLG56BPh9NeZlwiJXnyHOFAqS4NjD0a81
	19bABizNedSiVpcdd8L+E/Z104DJD8grBuUB8prBtg6SbSNOZzT7rEJtbN9YFEJ+klpLoX
	ltxp1osDfdLpE6l9hsZFCrapOdfyZKY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F4M/TynP";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC96B43744;
	Fri, 11 Dec 2026 18:19:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982011F01562;
	Fri, 11 Dec 2026 18:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013148;
	bh=Lz304ZIJcSSrSODbU4n4zlwtQBGvYdDoQJX8+ipwHmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F4M/TynPPr/LPp+NS42mZUoWPy3dnCmplkTaxXiuu8DtrVpLnGVKkarxEd9XM7h0+
	 +0pBO2KtkU8y63hZcp2wezqZ62S+KLdlmWGTkVqPh8puah+TSzfu49NxkCS0+dSWUl
	 uzWTNwMW7SnVLJi4WHxI+RQDG7TR/dHKtEoT3S3buaka/UaMDbtNS0R6sx4Zg1F07u
	 ry1lJiDryaByl0uwJwtiEVInc8VEY51RQYgXde1TwMrFfiRX6w0Pk4JeCK1qsJ7EId
	 kVt45mOGMEo5NVxeEbJ18k8nyfdWT3fjASI7bOe9OyP/EOeY+W7ujjvyNDzvrIK0eW
	 B0AlUO0wU9gJg==
Message-ID: <sashiko-outbox-264265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/7] mm/memcontrol: move memory stock to page
 counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Michal Hocko" <mhocko@kernel.org>,
 =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Kuniyuki Iwashima" <kuniyu@google.com>, "Harry
 Yoo" <harry@kernel.org>, "Chris Down" <chris@chrisdown.name>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Maarten
 Lankhorst" <dev@lankhorst.se>, "Maxime Ripard" <mripard@kernel.org>, "Natalie
 Vock" <nat@pixelcluster.dev>, "Tejun Heo" <tj@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Balbir
 Singh" <balbirs@nvidia.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261211163455.2088401-6-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
 <20261211163455.2088401-6-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:19:07 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5o8ygxzkp78ukpeu918dft9xrksuzoim
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5F5E5140004
X-HE-Tag: 1797013150-924557
X-HE-Meta: U2FsdGVkX19Jy5mTp0DeBeg7rzZGz+wKk7qKCk6irUcZmE657ZFuojy4Y7FxwYsMIrhNxEmmVK00IypneY4ocX0AJdPnnmdSdOdgHtlRGoftagRaGURDW1UjV9sGmG+GijlUj2DVYdxg2zYU9Wk9WTl419tXYWu6TzH/kBi2sKXb/pSIenBQAWf3kFYzRRQQ7Jz1Th9NfoNBERl/mHPEpx/DZjQDgauFqo6Maryi7K+dUP6+o4WAbuU2i4ncR6CAv4OR5ACM8l3Jte882PLJGplI/UeTB0IoIoXT6PCyvWMk+ihep/WDcnR/sgWxZxFe3Y1wHH4K4jIRdQsGlyqf04Iu5CSY2HluspXCXK2sG054ish4Vy0Qwkkelj+pBA8EKR/jLlsiz18tm4iZve83a5sa0Kv+eLY5f9tj+aPEe8tvTT0c4g9btXPNj/nkhAS8gZFszZuUPYO92dJrZhge5EAQvPW2O3vaQymxu2jcEjrOeQr1pIStGnLsivRPrAtY0hl6OAWyRxNkn2bMFMau4tPBm2dOwDcmDDf5xG7yfhNSc42douwAn2GVrck7CWbnAvNtO2pRr4NA9ZuxWBd8WZXLVE3KE6YTtzDsYekRJG5IYNwQh9wG9ZzYUquobWtML87FH6NKycxK088geNvvXM2ONewBFcUNe5eNgBIUDFoBfTfycUGpbWSsxq1a9bYrzdpX0b9BbV0r8ldmLe9hHls46vVnxeh0evGG4SukGv58fCyD7PetOGlwUr67vcaTM+GQ74Ca363lgG80qt+eWF2Dv9CQtUSrfrYaQxv5ea/Y/clxt56CpqLU1muPj7qkVsIRMqkIXUZagAxMHShU5/onbGbWvML0xc7aqXBIAE3DJYzOXVTITlQeAlM2sCovPx9CVVJ1aL//sCHuI6V+fEnZT/zlxz8Kk3VXqzZd5xUqktBpSv/1Lk+R1+Kgv2FerGSrtOhkIDIb3p7iv6w
 eJI2nxus
 olIUS6TKoNyHz4uQrQPyaWjnD1df34ShMyiYu1wJk0pmxScgUcSBAjGVnOlm7GxTuNl7j7cZLdrv6Juw6YyUKU97TKccrW0bfFAEtLqyS0wbT62oAeDgylVvK/qRgA657M9hVm8QfN2j4zZ6rU54kmwLYKmNwaH9tZCqRSgbHsV2CmNpzrKEd+HaJJn5I+lRwzxJtcCvbZ0YENGAOSlzE/5UPI6aE3gvsUvdG3PzyKSRWpHuFSYbNgj+9jeQEPPTpfCbG0B0aPSHRu+4M/A+cBaEksNWE9DvSWxd/3TNyfBZqbyew5ZYOqBsX/fH1GnBBlrrR/K4I+KI+YkA7OlFrvC1ihMuXqkBNYzgPG/3muwO0qpi8uwHbmdormOUKod74gjMLyX7m6+CkGHYEDe2uMD50p3XoYRhfheKXtk4raptTfeoO26XQImChe0YShEbF2ycKSY1/ypwOyS7pDGSTZWEodb5KWeG0Zk5OoaGl8yHLsfFCVBSFPZiK2Hu/2PafLfH7ml+k/k9qcq4kdTBi1Led8letu8/LegL+Te6Ze5bgb1E5kXB1X/CqnOAJ9qLO6hHX/nEvomkkCUCburhuPvrEUTFga9eHgICk2zirgnelWf7P7AKNlsC4Eu6/S2Qgc1NgcrGljQInVICfPjbVGlT0/OADWrRwado+D8IulVAk8Dn/ppZUBwZfhuLbJqsXkpMF0hKWCPWQ2KwMAEVFrU4hvUXNdY5ptN7w9Vm62v7iCgvbT0rPWwzRlaumAkY9n0hfnkXiTLD0dgu2DQr5kJ+sU9XEYj8fTx7lg2T/aKSKum8CFJ+1yn0ER7AmDDVuGzMAvSx23JxWaTTualu9W+I3mO3CDYI2jplt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memcontrol: mem_cgroup_read_u64() peak clamp breaks v1
  watermark resets
--

commit d49b2321a9066f75faa4d75ecb903706d4eb5f2e
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

mm/memcontrol: move memory stock to page counters

This commit moves memcg's per-CPU memory charge stock into page_counter and
updates cgroup v1 usage and peak reads to clamp memory against memsw.

> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index a146e54c6f9f7..46ecb4c6dae4f 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c

[ ... ]

> @@ -1594,6 +1602,10 @@ static u64 mem_cgroup_read_u64(struct cgroup_subsy=
s_state *css,
>  	case RES_LIMIT:
>  		return (u64)counter->max * PAGE_SIZE;
>  	case RES_MAX_USAGE:
> +		/* Clamp the peak like the usage, see mem_cgroup_usage(). */
> +		if (counter =3D=3D &memcg->memory)
> +			return (u64)min(counter->watermark,
> +					memcg->memsw.watermark) * PAGE_SIZE;
>  		return (u64)counter->watermark * PAGE_SIZE;
>  	case RES_FAILCNT:
>  		return counter->failcnt;

[Severity: Medium]
Does clamping memory.watermark against memcg->memsw.watermark break
independent resets of memory.memsw.max_usage_in_bytes?

In cgroup v1, writing to memory.memsw.max_usage_in_bytes resets only
memcg->memsw via mem_cgroup_reset() -> page_counter_reset_watermark().
If usage has dropped below peak, memcg->memsw.watermark drops to current
usage while memcg->memory.watermark stays at the old peak.

Reading memory.max_usage_in_bytes then silently drops even though it was
never reset, and subsequent reads track post-reset memsw growth
(including swap) until memcg->memsw.watermark catches up to
memcg->memory.watermark.

Separately, counter->watermark and memcg->memsw.watermark are read
without READ_ONCE(), racing with concurrent WRITE_ONCE() updates in
page_counter_charge() and page_counter_try_charge().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211163455.2088=
401-1-joshua.hahnjy@gmail.com?part=3D5

