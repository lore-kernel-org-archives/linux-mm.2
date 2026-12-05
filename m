Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EF47606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 05:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nh6G8Vl0
Received: by kanga.kvack.org (Postfix)
	id 1FEE46B00EF; Sat,  5 Dec 2026 00:59:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AEBC6B05B1; Sat,  5 Dec 2026 00:59:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 077296B05B2; Sat,  5 Dec 2026 00:59:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 851886B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:59:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B9C69405E7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:59:03 +0000 (UTC)
X-FDA: 85508876166.19.8372386
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8902CC000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:59:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Nh6G8Vl0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796450342;
	b=B1RBlRNhKJXVFwtVxyKSMJxex1dKfw4Q1Zyld3YzsbddsDPNtsr0Za8yuDBrTIVt4utD1s
	9EMPZsOdhxEzBa3EojaphY0BBAVTaEQpi+j9FcpuOGXMWrloZlZSkoe78ilrcYlrLEI3Uj
	M/lMrlid7S45E1lN0tWtHrWkaM+YSMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796450342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7OHn8qwOHNUflRsSyDmZGbsRuaRUoWHimURAtAmlQWg=;
	b=yLvop77n7hhGS6K08iSIq01xAsoBIgH7myi7AT1SCAFZuovBFj0tIIUoRh2vKO3ubbe9yR
	ywK2O4fMM6ADlvyPWyPFYeLjNnitH/LV8U57/gBEiVoZjyep/0Bh8GCff60E/uyfsZU7Ky
	Wzr+MBd1I8Xdd3xJnTjnvRfarCw6vZE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Nh6G8Vl0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7OHn8qwOHNUflRsSyDmZGbsRuaRUoWHimURAtAmlQWg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796450338; v=1; x=1797055138;
 b=Nh6G8Vl0RaRbf6vSNZbcVGJT2KF3zrTWT5vQDQD9JaRokeUhAHpWDInyZLLPp4ectre4m1NV
 9AEWw1teuWBjX3ZG3mDI2o3q4ggZRtAjrJQ+gDVjBQL4sDPtqxkKR/GFhD24y//oEFF9skTIUz9
 76rKefkMKuzlRLhcE6x9xQi4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6d6b5e78e569859f;
	Sat, 05 Dec 2026 05:58:58 +0000
X-Mizu-Trace-ID: 6d6b5e78e569859f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64
 overflow
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
Date: Sat, 5 Dec 2026 13:58:43 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Chris Down <chris@chrisdown.name>,
 zhangjiao2@cmss.chinamobile.com,
 Alireza Asgari <alireza@asgari.net>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org,
 Song Hu <husong@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <631E9F89-3A1A-4DFD-9940-80AD198DB2E8@linux.dev>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Queue-Id: 8902CC000C
X-Stat-Signature: q13acb1xxs5skgecc9u1h3ao6ebr4opy
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796450341-341565
X-HE-Meta: U2FsdGVkX18q709weQd81yAJPsxXxYB8IH/OtXxIX40aehIbErunZJvQnW0UNYbtKuqtx2qLRsWonml+ANmYs8QiSJKezuZtiFF37nHZjHR7xO6Fvsg8LDAdLqF1ar756I5wQBjwhouB82zBLlFKN09jcUoea2twhnwr1YL4oZgRxxmBG58x3pw85ci8k0Tr6wAl/3hw8ik5SKlxTed/XTGjQkRs0p2RjOB1fRzzo7i9cnfCkZtLhayWAuDs66apH/ceWOCvrN3vhpYT9cXy4kT0TG/m8j0tw6xqbeQ8Arw8tYUbZ7dXE6XPSCT5CSxJwS219NTgZaFGPfVALRhWvPawYmCOutO1Qf+cBZhZDlqkPlHYWmbSFM2VIyidXMmUjVVHdqJflm9ujDNkZ2ZMgT6XZg0DQxkDlddR9tLaMUagofKb5EIL/OQJdeBHM1GHIVrltAH7DoSqyjn2E//HGuXTnhPlTgBTFMROsdSV/H+afwScaDCYF0R6JoeCzCgKp2Zkhyr0ou7UXZyVhCqJut68J2cawkDmvHFCjx424Hik40wkqActs0+sVVEPXQ/Cy1SJ5I0bVj5LPCVSXbDWapoHIlTwEj+UqC2R0iCmEorqKJEliE7n+zTabSfOzjC1vpJ5umen89dBsPsF2iiXFHgWHe1q8h1o5VPPRhfOVux+759N+fClJ/jH/xTX2Sd+rGhOGYLU0HdQxQ3zj4Zbhb7d+hlED1IBhmD+cxtd4qA2TweBPRoGnFUYkjDJUW2H+XLyZYEGnAvddv9tj1FMnTscG9KSEuaDSfHDRqeduHTnppMJcmV56JSwZaN92sBMYi3CCTEY8aoZWhd2xMkwi7g6qdK75PkYZWuD1+tqs/GT7CapjPzdSoUfx6U87NUC8G6qSnqiljgABAoiDYShLhlu8ep813MjeZ/0hKAop/lj8ViyEvh0OQQjyIJhOKuFata9+G2pvsrPP0CPmWs
 HFCRdcXP
 hZYB5m3M0yFo0PNa3wJdWodymb3P5A3EOEZI9xX8POWfw0PMcy62Opo1b6FfR389iCM5CC6uxqj+dVM9A1SHJpaBZ856y8Tj2mVNNQuTF9tEHLg63QZvjiqPs+gvybaFmSeeTS+KM3grsQ67/eXgy/Ggee5t7oBorapvE5fS2oXPJBaOG0UCPr0fpjsGioj+8ZP+xvPcYQ07wZyWhZbU0e/ZB2H+DWG4mUGUdnv0BSVUplxNMsQw+6KwSRcRQ/GYO7+OQajzHPBFI66dS+1DTaQpk5GAmqnLVuvWF8WkSP9Y+gQ4y+O0EpLmy5Anlubtrq6tbneupQ8fkjSqJNZkodEFkL9XkU5N36JElFTfbkCLk2r5up1PCjNfkkGTroai25vr1TbipJ2NOd7rXx3kh0tDSSmWthDhhxdjUFN1RfrbcnSbT+Lwra7dkHHYTfjGDtOOEtCsgTWPpgKN/E6o6A6+IAPKVBiUR+4OOUhkF/2VXUie6zB/ODgHjKz10UlugmS6BO7WO5zcI260QN6qR0vqLyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 4, 2026, at 15:18, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> calculate_high_delay() squares max_overage and scales it by HZ in u64.
> max_overage is the ratio ((usage - high) << 20) / high, and =
memory.high has
> no lower bound, so the product wraps once a cgroup is about 130x over =
its
> limit (at HZ=3D1000). The wrapped value is arbitrary and can be =
exactly zero:
> with memory.high set to one page and usage at 2049 pages, max_overage =
is
> 2^31, the product wraps to zero and the penalty comes out 0 jiffies =
instead
> of the 2 seconds the formula calls for. The caller then takes its
> "penalty_jiffies <=3D HZ / 100" exit, skipping both the throttle and =
the
> reclaim retry loop.
>=20
> Use check_mul_overflow() for the two multiplications and return
> MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow =
means
> the exact product is at least 2^64, so the delay is past its cap even =
when
> nr_pages is a single page, and the caller clamps to the same value =
anyway.
>=20
> Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao =
posted
> an earlier fix using an overage cap; per Johannes Weiner's review this
> version uses check_mul_overflow() instead.
>=20
> Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing =
reclaim over memory.high")
> Link: =
https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
> Link: =
https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobi=
le.com/
> Cc: stable@vger.kernel.org
> Co-developed-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


