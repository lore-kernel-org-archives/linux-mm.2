Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA5B5606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kv94Xbfu
Received: by kanga.kvack.org (Postfix)
	id 8F9A66B0624; Wed,  2 Dec 2026 04:01:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D18A6B0626; Wed,  2 Dec 2026 04:01:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BFDA6B062C; Wed,  2 Dec 2026 04:01:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B5486B0624
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:01:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9050F140212
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:01:57 +0000 (UTC)
X-FDA: 85498450674.16.36964C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id AA27B1A000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:01:55 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kv94Xbfu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202115;
	b=wnNXfrvcncPCNaSaunZ3lYsd9ztCUAhP1h6wmstwXeb1+ymvxj4+3MfhIBTX12zg5A1Hzr
	XQb/donFzDAGb8OIxx5akSKAffJZqFGtmawsk89EUO/3PqKnntXw5BRZznWbkJ1Bc5FAxY
	NIrwFHNi4EFKV/ods+BuApYF6mpOrxM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tvKJKacCShBU13hzZMm7aNHaqaRpuh8p5kVuWlPk1HI=;
	b=EoNZcpPq46/3M9pvnAiegPdIhBGWriA0EjQYE/Hu0wzQy9vGB88I/Imnbv/jW7o1mSflsR
	V3Lc8Lpx2pRoYoTBs/1uUwfPDyCY2Wtc0pr3rWQf9WjaAcBPbe9qTW7pJyWvDwrP3k/8NW
	fhfPWDYDlRRgIQg/C2eD0ThgWqpdjKU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kv94Xbfu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E031440D9;
	Wed,  2 Dec 2026 09:01:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF2A1F000C1;
	Wed,  2 Dec 2026 09:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202113;
	bh=tvKJKacCShBU13hzZMm7aNHaqaRpuh8p5kVuWlPk1HI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kv94Xbfu2SoXfvg5rRZwY1/7nNFXJwODZgPidoRr0tIDlayG8LP7wtcmIVoO6frLm
	 tFOTAKUOllt5TUewfnpL4bCnHvZ25YZpXh1adE/bucp78zRL4vHMfMwwi1HdQfMTWn
	 /GyJf/cRWffOO3wD9mKkBVT3vG6HjFY5BMpTVjgKIY3H9olt8phQxu+CwhwirFyTby
	 hCOzuaQPuP9ewkp8TpZkTlzPNzTOAWvJxXB/QB0jX5aqV6kbEeyJhX+H/zE0a8kRyu
	 CfIlK80eIbxFB2RRiTnvurY0Ki04tfVzF/gkseFWVaEqVxtFvqqKupAbXUFh2gDGDH
	 U/LVwCGhfBITw==
Message-ID: <fe1c1af9-28af-4916-9eed-b322628fc81a@kernel.org>
Date: Wed, 2 Dec 2026 10:01:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/8] mm: move anon-exclusive batch helper to rmap.h
To: Dev Jain <dev.jain@arm.com>, ljs@kernel.org, akpm@linux-foundation.org,
 hughd@google.com, chrisl@kernel.org, kasong@tencent.com
Cc: riel@surriel.com, liam@infradead.org, vbabka@kernel.org,
 harry@kernel.org, jannh@google.com, lance.yang@linux.dev,
 baolin.wang@linux.alibaba.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com,
 pfalcato@suse.de, ryan.roberts@arm.com, anshuman.khandual@arm.com
References: <20261123053543.295467-1-dev.jain@arm.com>
 <20261123053543.295467-4-dev.jain@arm.com>
 <cbbd77ec-447a-4eec-a45c-c934c0011edb@kernel.org>
 <fa28de4a-f2e8-4473-a037-4fafcd9ba9cb@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <fa28de4a-f2e8-4473-a037-4fafcd9ba9cb@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7yyzjgo4ejauqz8o1i9sfcx39hhj1x17
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: AA27B1A000B
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796202115-982332
X-HE-Meta: U2FsdGVkX18D6ubCULztAWz6ruqkal82TbJWUS3ZQ/a4H3o7K8PEG3B6GgxO/LexvXNvBfnzJQyII5A4IhoFAcNdMqLwX1AJ8D8+juoe5eyZhPXAHlaYLDrNgJ5Mh3SAPpFFSsVTW/J+FRnArrfVVDXtFudhKSd/dCyQpXTVIBKWs7VmlCBmKRphO/4td7ALMAUbNEuFRdzHBgXELFPrH+IB10skS5nyArDJi3KyrcuKz380qfXBL5jGo95ryKQXIy9SBGgNZ3upfg/3647daLwMThw/uiUyhemK3zuXSAhQ9v1akLEUX16iU1tqgGEjWsXz2TYzPoJXyg51DvLEJAFxaw6eEUzv7angkxUzd7HeIEwZ+A+ULFYk/+7szCjZaOn9uijbjhKpH6zFpBfyvmCBZMKA1ps3gIyAoUDLqYESQ9CR+uOvgZazfSZ5eSGGoPIfkHh3drTzGfjfSIp/FRi6dAPGWNRpvfZRujEWouHqxe95mH2b/8fkYjdT/xlWVarGSWf/MW+ucJacIoYo0FMuH6/AATs7kMmv+Vl1K3dipdrqAS0Zc1fIvBiioV+0YgQIHlOLylAm7eC4//w+QXqKk5kGSNqpz7tMQSUkAYjUUZZ8RT/mnuis7KrUa24dSi/DBPqRjCkYoAP0yd0P53beH9V564JAXfGhzIJ9CiLqeOez00f6uf6hlaE0l4rPostAEwZ5Pr79w/Oq1TcPeUJ07JLLApKTa8sryLTcjFsQU7XUGTB97lXH+4EuE8dh6MJDp30z8RjVABpw6mA3KWicWmTP7siLAa5JF+FF1ubIOjfhIu7hxpXRS4ekjKDneGSPmyoPJIMPVVPXmkxnjP/pjbQllSDdW7j5yXn9e2OB58lDqKT3R7+V8Fqtt4uIm2GlmRgv/3PYSezpYEY4T+rChkszACBN3AL2WsMmk1n3nbkInn6WTTT1+DmBrBmmOFB/VKGqAr97+B4nfs4
 7LGI41Pf
 7gsr18gwz6BJA2J3Lo33LE+M2GMLKyIxUAZ6M9epEgtJWf/TZ3OJZcDKW+VqOvi13qiDPd+eMRJG8kXywqDR9Sr+gu96c0pq3xYVMvDKcfW0peIZF0n0yFOfnYu2l1dLWrPNLlWCa2RRIxrtnVI73Umocx4fM5TrtZyTnNidVpak7LNVFv30XlcKdW/TkVsG7pDfLMZ8plFMmWHktAgQdD14Uk/3FGI//4AQE+J3juD5lgiO+TxPonk5IvhaqZDpD00vHt9twIqKaX47mmMQseUZnptADBqZ3/1TQcgusnTtPD0JqAh/pmYOukcYft9mJFUSG1n/kI4fpfMG7QVK4bN8IrYambJwwbT9B4GmRdymWEtfbNxi54gvZbm5EkaxPJTMYtewYaNXCY2Fkm1pw/JLZr0PZkE6EaQXiB4mmPZ0Y8x4PJ0gs0cT1k43NL96pLI40iS9Pf12q0WqnpapaVMECiZuuh9Rnt3eVeRhDm1KZuLs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>
>>> +{
>>> +	unsigned long idx;
>>> +
>>> +	*exclusive = PageAnonExclusive(first_page + start_idx);
>>> +	for (idx = start_idx + 1; idx < start_idx + max_len; ++idx) {
>>
>> ++idx looks odd when not used in a statement.
> 
> Huh? ++iterator is pretty normal to be used in a for loop.

I think less than 10% of kernel code does it like that, in MM less than 4%. So
it's not the common thing to do. Primarily because it makes you wonder "what's
so special that we have to increment before returning the value".

There is a reason why it's called "c++" and not "++c" ;)

> 
> 
>>
>>> +		if (*exclusive != PageAnonExclusive(first_page + idx))
>>> +			break;
>>> +	}
>>> +	return idx - start_idx;
>>> +}
>> I'd write this as
>>
>> const unsigned long end_idx = start_idx + nr_pages;
>> unsigned long idx = start_idx;
>>
>> *exclusive = PageAnonExclusive(idx++);
>> while (idx < end_idx) {
>> 	if (*exclusive != PageAnonExclusive(first_page + idx++))
>> 		break;
>> }
>> return idx - start_idx;	
>>
> 
> I am not a fan of writing while loops when we could clearly write
> a for loop :)
Doing too many calculations in a for loop header makes the whole thing
unreadable. :)

But no strong opinion about either, just trying to make this code a bit easier
to grasp.

-- 
Cheers,

David

