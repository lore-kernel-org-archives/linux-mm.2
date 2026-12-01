Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53BA7606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xoU6MxLp
Received: by kanga.kvack.org (Postfix)
	id 639FC6B05B7; Mon, 30 Nov 2026 21:07:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EC1B6B05B8; Mon, 30 Nov 2026 21:07:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5281F6B05B9; Mon, 30 Nov 2026 21:07:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 347346B05B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:07:44 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A0A50120D23
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:07:43 +0000 (UTC)
X-FDA: 85493778006.04.C09F741
Received: from mta1.migadu.com (out-161.mta1.migadu.com [95.215.58.161])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2E6CB20008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:07:40 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xoU6MxLp;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.161 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090861;
	b=yYRQHAwopT3Xb1muGBIRsItM/h2CoYczfVR2uKG+Dchr7B8nBYIPDXLktZVB+zVWeuv4Rt
	ySMzhgwr6IqtHZ9ENIESVjM7/5ry4eSST0EPE7K403hmRd8+x0TDAJd0zElvM1m8Ti3CsF
	z8LzOr3v6/Yxd18SfqG5NRoHMwd/Pwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090861;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Ud7tipF1bW6EUTwpYqTm0774kIA0+XGgHsmwXezI2U=;
	b=YCSFw+Jfaq85nc8zcBot0HIV0wDsHnth5ZJia1ehK6LtchjW2nVGYudZzLldp504M2UQj8
	LN1skEu8GWNOufbBS4NMoaZ8wBf7N32qm38G11s/jCv+42rBa/HpQCTM4etTXexvIfHfeb
	0/jhsXE1EzoDRDVCwce51kTzDpP41/4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xoU6MxLp;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.161 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6Nc3rrWvi6iit6WbC3StOcsN41tw0MtrqHc0fa9MC0U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796090859; v=1; x=1796695659;
 b=xoU6MxLp8TT0KOcrhx6mEdYx+/vDDE4moQw1RolqjvxKleiTv2fxPq9/G5V/sE2P0suTVzdW
 vhI0uWevatHoteH2QvPpXd9L7Q3Ev6vqLMaxoUU0mkRhAdIZhRBQkXvD0a1afPj1L1+3lh1keKc
 0sarLO48Hog08Gn1etAILVbg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4e15bc0457909a03;
	Tue, 01 Dec 2026 02:07:39 +0000
X-Mizu-Trace-ID: 4e15bc0457909a03
X-Migadu-Flow: FLOW_OUT
Message-ID: <13fc687a-5573-4359-8410-1127112787f3@linux.dev>
Date: Tue, 1 Dec 2026 10:07:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm/vmalloc: drop VM_DMA_COHERENT from
 remap_vmalloc_range_partial
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Ye Liu <liuye@kylinos.cn>
References: <20261029-vmalloc_remap-v2-0-c4705cbf26c2@linux.dev>
 <20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev> <awMMuDowZKcMYc-8@milan>
Content-Language: en-US
From: Ye Liu <ye.liu@linux.dev>
In-Reply-To: <awMMuDowZKcMYc-8@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qkszqcjgbe17yug7prez6qob7c9ppofm
X-Rspam-User:
X-Rspamd-Queue-Id: 2E6CB20008
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796090860-788153
X-HE-Meta: U2FsdGVkX19SGm8Wh5oH4dvct6snpXeJJV2vxBsKAEJgRwJk7NWyiU6CFLCoUOL9zazZAM5MJMEzp9V0kVOGo7yvFm9vd9EveCClTv4hzIU7r0au7dnTYkmKhC+PwBVHiJ/+xZBhw5dqBqmSgOe6B0BAwtoz1JH1T6A1D8fYVaFQl1WmhBBr+K0TlgMvYhHP3c1KLqxYTL2c29FCCSn5nd5Yqf+mHOB2L6oxU+KTV2/sorzBOkrN3tei/v9DsDK91m0R39UrVJsJMOVWDPl3mbWinAKFTKYY4Aqta29a8cWxFiEBCPGssRhiz7cu6ReHVmeeGT41k/URfj28Fa64fXnEMGUJLElF9H54+hU1LtLEZ329iZmH6OYm9QQ05+w4V2vo1sam2/FGCeKa+5X2xsgFMqt10AIbNXyfVHbWQZ6EcSWsgHALC+4O7YmS/thuIhCeVuPHBXlg4ke7GgWZOiY7jfz/JIwSVg9+OdJ9P9PUQS/iywW6BA71xo4oJ/jYm02EokgfaZCcDDshuHmY8RGB9AdpbTlj8l8D1e/8HePlr6EdOQy6vGTqSmvKjdO7booHFBgMeWu6OK6K7kI5DrJRD5p7zJxDiTrJxlZF+RAMRXkLKdXAKVhGL7vixD2Ytfv/RuFBSbRpYw9aJozIBQAg7O27wWhACsyP5z3UAQs68Z2M5TBn1ZYIphBmQTTPSU9MGfaBnXvlpZx7hzXtdqYg0Q35+e9M2ejvfvFVd1dI+j5DkQWq5YT9ldqEDiwZ0oC6vQVevKLDeWZIr2i5CvTRvIDJdzaOmVQAS4sr/GN43gFHg5OtLd4f3wajL3qCz4mS8LdCiAsHMrrhYMli3HqQe79/h236TYVOgAqG4LEX/z1UnKIq+ZYWFe64PTtxHf7rmeHiN8xrM7oAn9GejCMcIMgKRBzpXjJKNNCnt8o90qn8Ouat15cNwbXDt0sOtClORZrDFDNnYGOVAdX
 7c89RWXh
 U32SV3HLKfb6z8xHxpzZM8pvr9jWyJu/Rf0MKB+jzINOVeBlpmzT8aci1sr51qXvbadbdAoSyoBdaCklfRz9hiN72QAyIJbeL0RpMPK0GDneAoDEPDUeuTFsK5lWIRmCiUIanZA5xxlNAsA2E3Csu3ZcC+Nykk/NEd0BKbHHktsDpsebWMgvw1Oyrmhcpj0YnMlDoQ0ZxbA4HrsU86KQ0nyu7eS7P7TE3EYdcTMFILo9857OrfSzBv8MeO/noP3JJlG6S5Kp+rMQVEF8UKQm1Oe3XSqsaVUo6hCi3gcOuj+T4f2hWAt0GPFWCQYj8lPs/CpSFmwcOmQdyOwDzblayRJBRtMQSy2nsUgScI+2I6PRZKY91MG9Gk2jSaMu7i/ggdf9JuhAgJL8t772MUwqlNfjF1Oj4eGbMmaqCeJ+GDqLJIaecc0Ah1nbQGoe1WKuEw1LFKNvVY+xMSwT9evAwxFNOvZnGctJ5uqTYdoJdXCYvnAjXf4BO//SknrmFOJ/Low2VcsaBg9rtsN7af4TyWn+XV3p5yl+MiISIULvj+3AYGwQ11U+b7z+Mqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/22 23:39, Uladzislau Rezki 写道:
> On Thu, Oct 29, 2026 at 05:19:07PM +0800, Ye Liu wrote:
>> From: Ye Liu <liuye@kylinos.cn>
>>
>> No caller maps a VM_DMA_COHERENT area through this path: such areas
>> come from dma_alloc_coherent() internals and are freed via vunmap(),
>> never through remap_vmalloc_range[_partial](); all 13 callers pass
>> vmalloc_user()/vmalloc()-backed addresses.
>>
>> The flag was added in commit fe9041c245196 ("vmalloc: lift the arm
>> flag for coherent mappings to common code") as a mechanical
>> translation of ARM's VM_ARM_DMA_CONSISTENT.
>>
>> Drop it so DMA-coherent areas can never enter the path.
>>
>> Signed-off-by: Ye Liu <liuye@kylinos.cn>
>> ---
>>  mm/vmalloc.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index db669103dc66..a888eca016a8 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -4894,7 +4894,7 @@ int remap_vmalloc_range_partial(struct vm_area_struct *vma, unsigned long uaddr,
>>  	if (!area)
>>  		return -EINVAL;
>>  
>> -	if (!(area->flags & (VM_USERMAP | VM_DMA_COHERENT)))
>> +	if (!(area->flags & VM_USERMAP))
>>  		return -EINVAL;
>>  
>>  	if (check_add_overflow(size, off, &end_index) ||
>>
>> -- 
>> 2.43.0
>>
> I think we should really clarify why а remap_vmalloc_range_partial() should
> no longer accept VM_DMA_COHERENT mappings, because this change explicitly
> disallows a previously supported behavior.
> 
> Could you please clarify why we should disallow this now?
> 
Hi Uladzislau,

Thanks for the review. Sorry for not making this explicit enough.

The key point is that "previously accepted by the check" is not the same
as "previously supported behavior". No in-tree caller passes a
VM_DMA_COHERENT area to remap_vmalloc_range[_partial](); all 13 callers
use vmalloc_user()/vmalloc() areas with VM_USERMAP.

VM_DMA_COHERENT areas come from dma_alloc_coherent() internals and are
freed via vunmap()/dma_free_coherent(), so they should not enter this
remapping path at all. The flag was introduced by fe9041c245196 as a
mechanical translation of ARM's VM_ARM_DMA_CONSISTENT, not as an API
requirement.

So this change removes an unused/accidental allowance rather than a
supported behavior. I can reword the changelog to make that clearer if
you think it would help.

> Thank you!
> 
> --
> Uladzislau Rezki

-- 
Thanks,
Ye Liu


