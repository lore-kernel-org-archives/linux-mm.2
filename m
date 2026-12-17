Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 312D0606A33D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xiy7zwhU
Received: by kanga.kvack.org (Postfix)
	id 2B6026B05B8; Thu, 17 Dec 2026 03:37:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28CE96B05BA; Thu, 17 Dec 2026 03:37:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CDBE6B05BB; Thu, 17 Dec 2026 03:37:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EBDA26B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:37:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8CB9B16023A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:37:49 +0000 (UTC)
X-FDA: 85552821858.15.E917186
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf16.hostedemail.com (Postfix) with ESMTP id 095CB180004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:37:44 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xiy7zwhU;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf16.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797496666;
	b=VLPr2T3L2KqjASa6ovGQWYgA8QJfmH8H/lzI/65b8c2gHVnGOI++EdBslAS0Z1C/adPMqV
	RmbCPgdliUj1OU6VLkgDFbZMvZefqK4Ec6njGIuivHGnaedI5Fk9DlE9YL/mjLCqhZyvHr
	GpfWmYwL9ifCwKq1wFNdI1NALYotVhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797496666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kbu8E0mvY2wfRRikFeeVRvV5RYxF+kW87dqZkbHk4bM=;
	b=rphf7CL7Bo3xfLF2UODGPrTR99vTAgEK7NMkWkNVTtZ+XUnZMQqsP7qPNKIFoo/BCf0fED
	+uR4t49XeVg3sWN1xguhmNM8WmgqA2zuECXNZMuDl8MIk6QlsEQ8i2bJpzka4CCQdmBrLC
	JEem7jFnGH3YH4gqpiOxSHYYvVdKKj4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=xiy7zwhU;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf16.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797496661; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=kbu8E0mvY2wfRRikFeeVRvV5RYxF+kW87dqZkbHk4bM=;
	b=xiy7zwhUypl9nnPiVCiojCTdp1a3c9M5FnprvfsI2+5NIYPCZ/LglqwGZu0PpeOfZUIh6FmKTge7UWhGDGVtbjNHm6K98yyuq4V9ZLVqT7H7FGv+q8V9Q7DMfDCluckht2p7/O582k7v7f1Z07R2RqAdC3eIkIeAMPTjm7DFVM8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R871e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHb6BLQ_1797496657;
Received: from 30.74.144.142(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHb6BLQ_1797496657 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:37:39 +0800
Message-ID: <d2dbe0fb-0a9b-41d6-a5c0-7063077c6de9@linux.alibaba.com>
Date: Thu, 17 Dec 2026 16:37:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
To: Ridong Chen <ridong.chen@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
 <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
 <a7559979-0ec6-4220-ac96-3afaa8583ca8@linux.dev>
 <76e8151e-6ad8-44ef-a9f9-7fe3ce0f8e8f@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <76e8151e-6ad8-44ef-a9f9-7fe3ce0f8e8f@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 095CB180004
X-Stat-Signature: 5n7qn7p6qz4bqhozd7k7k9m51cm57c3x
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797496664-356634
X-HE-Meta: U2FsdGVkX1981KGpQUIwijFiutwfCHuN531PDG14to7Mmy1lfSejPesWvoQ0EStBmHctSXcAzNYUnzDKQwQ4pBo7gaxothcMZLuS+duhQEDhfWeeJxHMN7c0AOeV0myPUbA0hALW+SNIBUBnlu46HrGwIDt4KrImKjRAL2nnc77dsyr01WNnlpEs3W/zXK/txffqp/JZgkTVu3EXsllKPkiKUP8IVhmyM/dH20HuV9+OdA3DiaxPGl+gr/d6fXdpctMv5yTdwfT1g+w3Nsyz7Cmi1UDMb8RxoGEFQ6QhpgQKgsYR64UV/Xg0cZ1Iwr182YtNcCjWPYD2XTrVEPdpoPAhEsc1HS9K0aShOP+hJRxuGzU/JARwo2h3fqarbvOJ2/4foxQxaLRflPCRGy+PNi7s1G6m/kjvydmfixGd5sF5dE6GJmjU48RnB+8mE4PypNn6eHw5hSkniG5mEYGS7loGPtWURfHmHpU1LP9kZ8LYqY6S14rLECSpoqS22zIwVX1vzYyTbLbTuGKaQCtn71SJ+OTIE8/SKvHUEKUlThBihXTrhvF2CjSlPFW/U7koEs3Jr/85vFXAlTb9t3rNn8jRLbllicE0OpwV+9/8cRDDcMQ76+OPRHtJd5ezyp0kx9fYflsURxfib7DBVjMsTA8+xpx7J9jeJAP2CE3PnZz0Ovru7be+hnHsHkaJPsGEAsAmbyi904Mla2OVTVIuPXeyZW0+YCU2LUzwIx7GYYX6vhEZNItUBAQnL1iNbtsV6M2gBbD6e/TX0GTw8snsnezu0y2doVpw68L4gzI1fhw/qnNhI+CrKxwgmJadPvVL61DXn/KZYnlODpmXWz0I/1XH7qfs6n5Yd4uZR9AqtRCIqjwH6fa+iKas+PiVHmoHx4WZGPkXS/coDcpRisgZuRp44twdbDxt40Qqyxe5mVIYYrBQ31tMxs6lNzGlcmvd5Nk8U0ITHY3IrXC4KLg
 btMnX5hg
 rLOdzoDBeuzzDxzSs/Lb2iQsbsHZxNGbLPjHTk169tgFjhA6ZHdy9vYCCANYC3pK5IDV7/rwhbMBnYJqlNMAHAbgvVYJ1rNQE4tdwXWdmH744ZKf1MA8cFL4k19YiFvUIPJcwgC1wUsHT6wHzBF9fDh71HgMNPJeAKNmwPOCtGmX+pe0wJC3IFF2+REkmYytEFGDWUZFrQBe3nNEcTO1GRnn7ieIoKrwL4VTwA9FcrBoLzxDBlprHemaCA+Z8Dq6emsr82YPsZuQ1Y/DckPGoY9ewP60AvDhOOtkYjx3EKYZxSYrdRkQrQK9DIDl4ZX9As0rXJmtDt0GP+bJPyKQ7KbBrF3deUWeq1DVHPy4nbgecGdEcAH4BVu5dyJ564jHMFqndbKS8I/Kr+f7AqvGCDD+owkeN99iNlxGJtgBAL2Mo22V2lowE9xXLfjDRYRUcRtQ6DAn1xDGfNYKYs0yi6UYRydgSJvvbfB77BxnJAug5yLVV7LhqJADbVBfN3gijftnDbiowrpMIbIWDII6KGUTxdmq1nHxRh9MVUiqldp7D8wBgAuh2GCMnZ0xK6568CGuJ9NqKaq+snNE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 8:57 PM, Ridong Chen wrote:
> 
> 
> On 12/16/2026 8:28 PM, Ridong Chen wrote:
>>
>>
>> On 12/14/2026 4:11 PM, Baolin Wang wrote:
>>>
>>>
>>> On 12/11/26 3:36 PM, Ridong Chen wrote:
>>>> From: Ridong Chen <chenridong@xiaomi.com>
>>>>
>>>> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
>>>> decoded from the shadow entry matches the lruvec of the refaulting
>>>> folio.  When a folio is evicted from one memcg and faulted back in from
>>>> another, the refault is dropped from the statistics entirely.  This
>>>> happens whenever file pages are shared between memcgs, and also when
>>>> the evicting memcg has been removed in the meantime: its private ID is
>>>> gone, so the shadow resolves to the root lruvec.
>>>>
>>>> The classic LRU accounts the refault to the memcg that owns the folio
>>>> now and only uses the shadow's memcg for the activation decision.
>>>> Reading a 200M file in memcg A, reclaiming it, then reading it again
>>>> from a sibling memcg B gives:
>>>>
>>>>                                workingset_refault_file
>>>>                             classic   MGLRU   MGLRU, patched
>>>>    A kept                    +48648      +0          +48643
>>>>    A removed                 +48648      +0          +48643
>>>>    read back in A            +48648  +48643          +48643
>>>>
>>>> Userspace that watches refaults to detect thrashing, such as Android's
>>>> LMKD, does not see these refaults.
>>>>
>>>> Account the refault to the folio's lruvec before looking at the shadow,
>>>> like workingset_refault() does.  The per-tier refault stats and the
>>>> workingset handling still require the lruvec the folio was evicted
>>>> from, since they feed that lruvec's PID controller together with its
>>>> eviction stats.
>>>>
>>>> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
>>>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>>>> ---
>>>
>>> Good catch. But I don't think the right Fixes tag is 3af0191a594d, as 
>>> the problem already existed before that commit. So I think it should be:
>>>
>>> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
>>>
>>
>> Hi Baolin,
>>
>> You're right. I built ac35a4902374 and ran the same test on it: a file
>> read in memcg A, reclaimed, then read back from a sibling memcg B
>> (with A kept or removed) gives +0 workingset_refault_file, while
>> reading it back in A gives about +33K. So the refault was already
>> dropped there, and 3af0191a594d only moved the counter before the
>> recency check.
>>
>> I'll change the tag to
>>
>> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
>>
>> in the next version. Thanks for the review!

Thanks for confirming this.

> Andrew has already updated the Fixes tag to ac35a4902374 in
> mm-unstable, so there is no need for a next version.

Great.

