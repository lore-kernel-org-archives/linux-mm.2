Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 983AE606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HevE59q8
Received: by kanga.kvack.org (Postfix)
	id A05306B05B0; Mon,  7 Dec 2026 20:56:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B64B6B05B1; Mon,  7 Dec 2026 20:56:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CCBB6B05B2; Mon,  7 Dec 2026 20:56:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 647E36B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:56:19 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E1666120B3D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:56:18 +0000 (UTC)
X-FDA: 85519150836.30.4195912
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf10.hostedemail.com (Postfix) with ESMTP id C1613C000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:56:14 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=HevE59q8;
	spf=pass (imf10.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694977;
	b=Xli00m7mZzuIm9AhAmKi6CTEcLSWO86CgA6CTJD4tOM1ubEPOyv6kalsWkewakt4bAkJ3L
	zoiebV755IsosUEwhphcNlj0c2r8IFCS1uFi3ujKZSQ+/it2INhzynyvHwvZPGAQfnKp2Z
	TzQ6Ma9Dh5x+uIbjpKIHFVgw9JO3F7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gbsodTQ8YGqDbzbDPZ447UnSNCtuUzVE30S6VPJFiI4=;
	b=FldIgA/7bhLeLrSwSOfNPIPo4jdfXl65PpvLtE1YnwcwyeGoVcIuGXs0xoVJum5XGqH8y7
	8jzdQtkMI03XPgK3IgayXEvzSN3er9JckGHEe3UKn5PcjSBdydEroppiwYKl1EDAQV3dNr
	AllT2PaBc38hK41IHojl1h1lQMI5lT8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=HevE59q8;
	spf=pass (imf10.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796694971; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=gbsodTQ8YGqDbzbDPZ447UnSNCtuUzVE30S6VPJFiI4=;
	b=HevE59q8SYgsfeGGlbBT7TivHPSAg5FRQdNuDEmGEBO1wexdVUAwqGQpwjtXXiUn43ZbsIBwC8ht4Zl5xSWFR15c3sH0cn2qt9pRuFJ7d1WCt2+bRh5kTpd0rJLsozeQkeLsYJZfZOSVa+4LjK836eH1RlnRqaPoB77frzvySsE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGeG8M5_1796694969;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGeG8M5_1796694969 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 09:56:09 +0800
Message-ID: <d0414210-26e6-4643-aa19-91a7e909a4d5@linux.alibaba.com>
Date: Tue, 8 Dec 2026 09:56:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
 <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
 <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
 <6bfd39b1-83cb-4806-8933-59e619af4f35@linux.alibaba.com>
 <ba1e2772-661c-474d-8db4-f7047b0316ae@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <ba1e2772-661c-474d-8db4-f7047b0316ae@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C1613C000C
X-Rspam-User:
X-Stat-Signature: tsiz96pwi3xkwdzw1qwr99z1frs6mw8x
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796694974-344462
X-HE-Meta: U2FsdGVkX19ECE/dddO/1TGxbWlfzDVD29Nsi2/j4jSMkBcmD0KJA92v04LDNEaTIe2ZG0KnBhSCkB2FzaB+csIYwQcLcqm6Y2FdWxKTvEyK28bk6idvsE9sWBZJjn+XGMArAZUHDKbIVDOtAY+MKxRmZcTLokVSNQmbcofGo2cOAV5ddKp60xEvCwvA7b4a7hbyZ6uWBsKapw90zpqTlc5BNhlVjRVhFb9jHoSPajU7yoDHKwmHmn4UjN5cRYm3tolKJthfe+fFoPCx1YB53GwmMhdMYXzWsjyx+IaJHkHErxbtY7VoZg9G0SG+TFPf4lQb60g3jcrIKg+X6JsBUYatm4+A9AQt5GtI5E7mtZ1rQEgsud2NPWi9CcxUBjAQMaEOUdDVDAd8oOL5e8gUnzgQA+NECydYD0O/39MqT0OUmW/y3iy0c7qHlrRdUCUlB8uy+A0GxOo4035Utjw0LNji2hA/Bu6SN51zjICyv5eTsqZ4qjmpvJSIIf7IsVm9FJ9CztYU+2Q6S6WIc9Ni6luHMBBk0Yue/J8CFKGlBEf2gvH9WMT/HIa/6lcO5yrKz66eTSL1FesNA4WrlCr82fCjegNbtLkhE8DM84lxymt6FRlnhrFCI2ZoDnBaa8dcLv09oP1WvCFH+J+X8290qyB2DbKG2uc9BHFW46KJlV01ItFhrk3osd+tsUVSXsuZaThqhenT3EtN92C2c65M/3LcvaqnN/CNkWsrj8/5swnKCVBZmZqKl4b+AvOAb6Kvp9ec4w5im6Rr4hIpqXQH6JupxTDUJXdWDcR9awxFoG+UxI7MQg3kT+igEG5WXkFGmtggYUAfXka08gjYGThf2g/15fvnE/fw8H0Ag/p9tFNwi5bd028QNtBBIFBzHd0Ad+ACvzgGHe9BgapryLrIFCgr3iLyxczDULFHpfa+MB3y4YgxFqRW111RZMtUtVtANRW7y9E3KTkvYLpsfvg
 2g5/X5nJ
 z9v0CRpvpj37ckEJxrfPnirgNAd5PefC7gihstKSBxRsqYEkqrhDmemcl2mijgt+57e44sBH6WnWezdOp329K2qU6pbUAjhiGjU5TDtCkhpxT1RXdm3gskR9hXvyDw6y1FrTFB/LnwRcMYsi7gopXQHipgoLcmpOCZPi794jMNiufi6umi9FohhO6ejF3R/iFw49sYWEbvyfsfnAPUJT9GBHgLkgG015RyNO5jbYWp79C2b7GSFMC2tdZ0r7Mv4WXiJSJNZRWeJOX9ilqwcoYNAJdhcX0kyOsFQKjtHWejp91KZOpeDt4FMru9WiklmTCtYsg8XIWoW2+g0xrHA9gzIQIEi8nQ0hVmi1HB73Zy+vPz5K+a7yJxFJcIKtBCGdDIDPstTQvRePOOSsAHJGLhpAVhBres2EeQvNhyRIkmrXY0tUZ/U/p0d/deI2qDqBjX7PuhtIkLnOcfA3oi4QTAkIXVOLjvP6Po2XwPTXA1wv+eojY2ZTeVwtZROnSKNovSZn+PQ3prxqz4sOQP7J/nlvQgg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 5:57 PM, Jose A. Perez de Azpillaga wrote:
> On 12/7/26 4:18 AM, Baolin Wang wrote:
>>
>>
>> On 12/6/26 5:07 PM, Jose A. Perez de Azpillaga wrote:
>>> On 12/5/26 6:42 PM, David Hildenbrand (Arm) wrote:
>>>> On 12/5/26 17:53, Jose A. Perez de Azpillaga wrote:
>>>>> shmem_swapin_folio() allocates the replacement for a swapcache folio in
>>>>> the wrong zone while holding the folio lock, usually with __GFP_FS.
>>>>>
>>>>> The zone check doesn't need the lock, so allocate the replacement
>>>>> before
>>>>> locking the folio. The folio can't be split in the meantime, since we
>>>>> hold a reference to it.
>>>>>
>>>>> If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
>>>>> after the swap entry checks.
>>>>>
>>>>> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
>>>>> Link: https://lore.kernel.org/
>>>>> c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
>>>>> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>>>>
>>>> Thanks, this looks pretty good :)
>>>>
>>>
>>> Thanks! :)
>>>
>>>>
>>>>> +
>>>>> +static void shmem_replace_folio(struct folio **foliop, struct folio
>>>>> *new)
>>>>> +{
>>>>> +    struct swap_cluster_info *ci;
>>>>> +    struct folio *old = *foliop;
>>>>> +    swp_entry_t entry = old->swap;
>>>>> +    int nr_pages = folio_nr_pages(old);
>>>>
>>>> I assume this could be const.
>>>>
>>>
>>> sure, will do.
>>>
>>> [snip]
>>>
>>>>> +    replace = shmem_should_replace_folio(folio, gfp);
>>>>
>>>> Could we calculate this above and make it const?
>>>>
>>>
>>> the folio is only known after the lookup, so maybe just declare it const
>>> right there?
>>>
>>>> I'll wait for Baolin's review before applying :)
>>>
>>> okay, I'll send v4 after his review then.
>>
>> As Sashiko suggested, we should add the Fixes tag:
>>
>> Fixes: bde05d1ccd51 ("shmem: replace page if mapping excludes its zone")
>>
> 
> IMO, I would left it out since I couldn't find a deadlock chain.
> 
> if you know of a case I missed, I'll add it and describe in the
> changelog. otherwise, maybe David can add it when applying, if you still
> want it?

I haven't hit this potential case either. Anyway, no strong opinion, up 
to you.

