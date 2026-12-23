Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2155606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 09:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=a1vMMSGC
Received: by kanga.kvack.org (Postfix)
	id 8E0916B05B2; Wed, 23 Dec 2026 04:30:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 891B96B05B3; Wed, 23 Dec 2026 04:30:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A7946B05B4; Wed, 23 Dec 2026 04:30:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4608F6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:30:36 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 88E8B8065B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:30:35 +0000 (UTC)
X-FDA: 85574727630.29.2E5BC04
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	by imf14.hostedemail.com (Postfix) with ESMTP id E719A100016
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:30:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=a1vMMSGC;
	spf=pass (imf14.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798018233;
	b=QkuHaY5z/eGaiPKms6ic2spOxQM1XXTER6oELDCBnn2j4RZ+wfg3X9zHrYsQ8PYmhgTFM6
	p7vdU4gWsYnrs0HEOJnxpYqVpbR9/7NfSsvA+AH6jCPlLwUKyCEoXJn2AIF75FNJbd+eTY
	6FoU8Y/RcrEOE247YGV0KYSkTNIpA88=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798018233;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kxyN/CWezhdBvwMU4tqgolt3DyZNdNWIKBTUtDAPlEs=;
	b=0OTD+PA/806mQHlbwCepN3HbrK1Hxzieiw/eSfCdo27bfanYRv8pH9hZ1ZzfyITs8bAs04
	RHJPY5pHE059KP1JzqpvwTiWHjTrtTGbTIaaQd3kJpQNAbXqinGcyRcp26n0UGmV09w5q0
	+8OnPXLAQ/U06zXetB1Hxcv4d5UXF54=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=a1vMMSGC;
	spf=pass (imf14.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kxyN/CWezhdBvwMU4tqgolt3DyZNdNWIKBTUtDAPlEs=;
	b=a1vMMSGC/kZk5pdqw/gKavje4Q/Yqe4B+YPLdIc20gfmyDn5vYqBF7tz/PfFnG++sfyPQGmvU
	dLab1bWtGr0qM7nCWWD2IrM+Y7ZIgijZnFC4XAjnim4kSL29XjuSIX3Ijj9sKCGWzQH1jcWmPX7
	ampyu9ojCpzPJBnCgb9y5mQ=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvRWb5PnTzmVCr;
	Wed, 23 Dec 2026 17:28:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5B49A40563;
	Wed, 23 Dec 2026 17:30:27 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 17:30:26 +0800
Message-ID: <02b4cb2b-940f-46c4-9cb2-d4fafc7b79ab@huawei.com>
Date: Wed, 23 Dec 2026 17:30:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
To: Qi Zheng <qi.zheng@linux.dev>, <akpm@linux-foundation.org>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <shakeel.butt@linux.dev>,
	<kasong@tencent.com>, <baohua@kernel.org>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
 <8630ba2b-0b0a-4f67-a653-a8866582ea25@linux.dev>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <8630ba2b-0b0a-4f67-a653-a8866582ea25@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Stat-Signature: p8hwmkc6knziq9eutda6zqpazfsqkpj6
X-Rspam-User:
X-Rspamd-Queue-Id: E719A100016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798018231-869061
X-HE-Meta: U2FsdGVkX19hPijPXDug6TYpMOGeN30KbzFmLLUb2eCsBY1x417qC0uz06duJycUeInICyzBvTNCrsoL9vHn8nfjUzqs1XKJRWqr6WkFd9HpJc76AQpd4zexLgHqqeuzVapY3SGAEs0Fh5RHR9FDz7+kznOjCn7tpQ7FHiI/IkczWxfhSbhhVm+QCzQm3eFGfFtl1kSwvY++tqX4bZBg5COQI9Vs2VNrMhQx7rbTLYmd90zRBrjZQl2h+KuQTsOIK7TRN/HO+uWbLxeCjjBd+mzR8+vkJx/u78lbaeXzVx78sgVKfPJ3TUM2Oj7eRHK4g986babmnccM1UVQuM/sMH+yRFFbaHNqWUe3dbC2aXzH3jrEQC1Ef50Phq+9LqXtgJ45DV2v9IlQbStmEj+N4qMDGpTQClMPLoRAcycWdDxZIaaWiOs/os31SlKkWlUj6qQmOYxDCA5ovoQp1iHNudamOzPJ5802F7nNBLDStIcbTMW2K+VXO5DXu4NYa5cEvwmB+3mT7bxIS0ZukL/0eVgyAhMRRAkCxwG9aa0cQQTdkoXlfaXDRbAT/VN8JucRtVVe+grFtXXv8uBqA4aQnmlVB/WnD7kuSvft9eZsDblusIAHjGtYiKABaVXDvkDWdtJZlfM2BKRwIT8PAWDBZS4qmRUgzWfMYdV7788vQ78hfwtgQlyqtYtUK/Nnyyf13GcPVsDDcxvqnC7dZMEogT4hlZqk9wUqtuGxgPDvUPAX2AAYncFnzFBoCX1G1lx0TftaklPRHrevAhFR8Zlqyhs62/61OIQUF03BsZKtZu4H0i8zSB1vB9FOls8pvKVBr9tWmHiopDzbMX3kM7bUo3HNeIyenkp0poDB+aRCrEm7E750mOzi97tasLNLndcwqz9iPxdfObN5MhVYnsGuQGX0lXDqU6jJeNHsz8QBxvClj2kWWWKnpdjsNhohPUkkp5tu12oe2/CMsgjf5J+
 UtMPMu9n
 XXK9Wfi8dpIjLL5YYsWs0iUQxQyY6EjwVUDVXBCrsFxdALgicgd1zfx7jRNxODjJHHz0GjIfa+ufIe0gctAy6Pq9iQw5dvcpxhA10gfXg1bHl+ePyhoieCpllJ3sA0JKVfJD7lU0g97URLQXwqjkemh7QktX6bO3ieOKBYeTna6C8k6t145Yp3n4weOWviACMFS3cxcouirN6QGj4TX2pdWwZ4YrEjGq97CwrJJTlNTC+f4c8zc3nW85YokG3HCUcLWNAr5uywFV4X3JlpTuUnOn4gHt96UBln5D6YzZqx2B8LaV065Oybm7tyUKQEtx8jqhH/EIwLjOYQtbdIWaLdYCwyb0fFnt9o9V1nr5281E5PPJoH8DAp1xT1TYb4QTINJbE0gGXyXcJeDUxjtz2N3F8GHMBUbbibuTp8h0FWQkcKUe15G3HByOladISInglINm2ABPUa+n3d0MAmsYNNSjGErk2YDoP6YZPUuRHJh4UZzzrirLSqttTgI622QXeZTO4DUcKLwh4ZEDo7bi8PQLs7eNKrjNzwaP/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Qi Zheng,

在 2026/12/23 17:18, Qi Zheng 写道:
> Hi Jinjie,
> 
> On 12/23/26 4:54 PM, Jinjie Ruan wrote:
>> mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
>> lines being the entire multi-gen LRU (MGLRU) implementation wrapped
>> in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
>> active/inactive LRU reclaim path harder to read and forces anyone
>> changing MGLRU to navigate a very large file.
>>
>> Move the MGLRU implementation, along with the referenced-count
>> feedback helpers, into its own mm/lru_gen.c, built when
>> CONFIG_LRU_GEN is enabled.
>>
>> No functional change intended: the code is moved verbatim apart from
>> removing the enclosing #ifdef and keeping the entry points called
>> from vmscan.c non-static.
>>
> 
> No objection to the change itself.
> 
> But the `MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)` entry in MAINTAINERS
> should also be updated.

Thanks for the review.

We should really update the MAINTAINERS file.

Thanks,
Jinjie

> 
> Thanks,
> Qi


