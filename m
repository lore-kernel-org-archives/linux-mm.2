Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF571606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fJsDYLFD
Received: by kanga.kvack.org (Postfix)
	id 0E73F6B00EF; Fri,  4 Dec 2026 02:21:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 098BA6B05BC; Fri,  4 Dec 2026 02:21:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF0996B05BD; Fri,  4 Dec 2026 02:21:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C9D1B6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:21:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5C690A029B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:21:22 +0000 (UTC)
X-FDA: 85505454804.09.F70F716
Received: from mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	by imf24.hostedemail.com (Postfix) with ESMTP id D8CB9180003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:21:18 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fJsDYLFD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.159 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368880;
	b=1xrHT/q1+ObDwrbXPtgNol3XRCpZu4N1qrNcZtiGywoESsaEh3UAhYOmTu7P5fZxCLJAtB
	oYLv+DNMA7e6VIEIQcfJ/I2Sjw9DtltnF1krmEPEwjWA6rLc85kCPDSnUJLzXkL57zVOAI
	Z0eWZrjGvM0KXCneVdkus/iP5DrWFig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368880;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0zvOSq/0M2yTd57kOj8gcpktp0NXonE8SLwXDejid6A=;
	b=Kz9sLxjuVfztjvD1er7Sqw2y0b8l9Nl4xSoYb3ojaP45JCHv/0eiHbdQOlWMoeT4Gj48iF
	FRDNuVzAR3ngJaSk4bBhab3yX39CPaJXskno5V2oTp80gvSkv1Cs3UTQG6TzmrIZ3N7+Uv
	tJKHozEA+emcDJztpmjr3u3vZMkFGhY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fJsDYLFD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.159 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0zvOSq/0M2yTd57kOj8gcpktp0NXonE8SLwXDejid6A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368877; v=1; x=1796973677;
 b=fJsDYLFDSYCvq/eEFNOHUyuUVyo8xZy8ROa90+m+n8Q7sR3kziLubTTL2j+JO0IsQ5FoJOms
 OdN3krdGMKQ3XGZi/gQ9hI0Y2iOnRDeuJyUJfOUVWp1yQ+cmcXDLJux7aqhmzU71dySQvfORObN
 ijV74QLv48OMtQ3/S//N8OKk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c485b875999002de;
	Fri, 04 Dec 2026 07:21:17 +0000
X-Mizu-Trace-ID: c485b875999002de
X-Migadu-Flow: FLOW_OUT
Message-ID: <2dfe4f8e-e87d-444f-b3c6-a6acd615013b@linux.dev>
Date: Fri, 4 Dec 2026 15:21:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH RFC nf-next 2/9] memcg: bound memory.high delay arithmetic
To: Alireza Asgari <alireza@asgari.net>
Cc: netfilter-devel <netfilter-devel@vger.kernel.org>,
 linux-mm <linux-mm@kvack.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Pablo Neira Ayuso
 <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Shuah Khan <shuah@kernel.org>,
 Tejun Heo <tj@kernel.org>, Vladimir Davydov <vdavydov.dev@gmail.com>,
 Chris Down <chris@chrisdown.name>,
 Zhang Jiao <zhangjiao2@cmss.chinamobile.com>, Song Hu <husong@kylinos.cn>,
 cgroups <cgroups@vger.kernel.org>, netdev <netdev@vger.kernel.org>,
 linux-kselftest <linux-kselftest@vger.kernel.org>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net>
 <20261115-b4-nfqueue-memory-accounting-v1-2-b9cc30819997@asgari.net>
 <1a239b2ca50.36a66e22694686.5140051424523797730@asgari.net>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <1a239b2ca50.36a66e22694686.5140051424523797730@asgari.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D8CB9180003
X-Stat-Signature: 7h8neoytjezkkpj3fc6436igof8d57tg
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796368878-77243
X-HE-Meta: U2FsdGVkX1/Y3jrpMnfJEUv62MZlpdMh+ocpA/Vgkyd0aQbX/IztWpOKnUjqu+uJMh9iHJE0PT3X8/L96Qo1H0ecEx6yzHlDKbBfjqWVzO2cYY12ij5m5Z4+TX9T6i9o9fuYf+kTT4sP6F0jgG+Pxq7/M0Qfm7ivxF5i7xrd8UjPYvoNgcbnkIrajwEeYYltHx6P/tUxmnwfR2H3yXMI+k0xnCZI27mQTeLuqiwkV/XjcpBKBnyEjxciUP/sTJvTzGPE702DZZ88jL87SHleQEYpfopzEP20zKIXmwhdvqyiFO0pEG0Vmz/E8X77U3EN6ikyAw5HGRiprUizJzF17T4pG0XOLvnKJSpNVYStGHbA7DYQKqF5A5Kc5y1L/rzNiLQI9d5Iy5QZyloRdCIqRHVExXNLTrQAdWAN7ydhf4FwjJV85biGI60xkclybxbdEYeTOzAcU80AHKF7hOd44JC0kco93UYKGdAP3ikSm1Vu0UGS2gQhi9bxoa2jlohB4bdut2nxkPxkEYfXTjOX7jcE6TqALWumn09MwvQOheXfjj+3l7ut/QsyqFIDqjF0aHB1HCl+rVvaIfFmyHB1bNlu+doVeMdW6awrFLN2fe8/N6xY/l1D1IjaAZVBiIUuB+pJr7+UmcVkVEXMwsN/XXO9q3ooUpTxY+Os4B+d0kmg6tdj9eip32hWTQO8FaZUTYo3JHvCsGAIu79vd6pqOBZ+j+DiIHnde7PSJIxyCmIMao/I5fk1XMfcZX+jVolax4vSeGdui7jT7cJWIsLrvHIDbooo/5wsBbu7aS2acKLQSMxTGmCEyY5qUynBRgnKr810Kj1dZ1vxN0C8bOBPN4XGHGh+RjDu8BJQBnzunTodMCVRCBRkitqqxDCIV9CAZQyAo7bhzGQV9IbST+KXv/vRPQxw1KiGS/jDid13HiejUPAB7s7fNs/XDCUzRg1StXYoETS1nrCheHyVG0m
 RT1D/7bl
 czNrn2L51YwPAmLJRpPbJgylGXh3nYn53MkBuszH8HxC43hHV2vpFlCNtB/Djy8yytYAdZfy/uqj7SBlHAzBnmfal4LEAc/JMWi2NITBXTtT9LGiJe2cj1wwgZuREFvnXpnay/J1/jlxc18qLBkDAS+5bvgiHheO3cx3T7AhUu0xgU1Yi3y0ThHYTRZNuEknmBnwJa1fSPeQCl7Fr5LzIYHgFoy42hMLa60u6gQEBQCRK+P4aKjGRtsFjSwO+3hUrF+NvTD651Cmfj/32lO+i7VzoLjT0r0Ay5YNPe1w8qdpjjFE7jGrjVgvW5Zv+Q4bL160MVvxlKSu7+zMr3yv4SkdKpL4+EG2iDYj70+FUqMsw/YlLyrktiZ2kZrJtSCrOp+8WcVnB60/Pt2Pv+B4j2fRBonzh33IGbnVHMNoc9VzsWrkKq9L5fU/SbbQ0CdLFepV0AtNJmpx04+rByQDKKA+sMKe10PIF7p8r6H2f+7O7FyCQ5N3MOhnq0gV5WNXc1pEh7IuiLi/1hOR0PD8wrfVWu2RBm53JU1EbbNHAfKvtdojVtaT+esZ2eLrIIMS/MyRAEMBf8RxObcSTKMtgtORjwAa591x/6A3Rygp16WXwYasdBi3EmrxDap2qBPBcxCy1NMREIt43nHWHcKcVbaPKBP9YtsRoskvUvnay7Bn5nD1CSr7//HiKe/5Ds7MVhgXRmeqH8etr21c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


2026/12/3 10:19, Alireza Asgari:
> Hi Hui and Zhang Jiao,
>
> I saw your discussion about combining the memory.high fixes here:
> https://lists.openwall.net/linux-kernel/2026/11/18/558
>
> I worked on the same delay calculation in my NFQUEUE RFC. One case
> that might be useful for your combined fix is a task with one page of
> deferred debt when usage is three times memory.high. At HZ=250 the
> expected delay after the final clamp is 500 jiffies (two seconds).
>
> The case is in memcg_high_test_delay() in patch 3 of my RFC.
> https://lore.kernel.org/all/20261115-b4-nfqueue-memory-accounting-v1-3-b9cc30819997@asgari.net/
>
> Would it be useful if I adapted that test for your series?
>
> Thanks,
> Alireza
>
Hi Alireza,

Yes, please -- that would be very useful. Your case (nr_pages=1, usage=3x
high, 500 jiffies at HZ=250) is a good baseline for the normal path and the
final clamp, and would catch any unintended behaviour change from the
rework.

Could you also add a case that triggers the u64 overflow, which is what 2/2
fixes? Once usage is far enough over high, max_overage * max_overage * HZ
wraps and the penalty can come out small or even zero. The changelog's
example is memory.high = 1 page with usage = 2049 pages (max_overage =
2^31); the unpatched code wraps there, while the fix should saturate at
MEMCG_MAX_HIGH_DELAY_JIFFIES. Asserting the delay is 2*HZ for that case
would cover the overflow directly.

I've just sent v2 of the series and Cc'd you on it. Happy to review the
adapted test.

Best,
Hui

