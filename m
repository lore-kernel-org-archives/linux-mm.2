Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 277F7606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLyBmKL7
Received: by kanga.kvack.org (Postfix)
	id 460776B05BF; Mon, 30 Nov 2026 05:57:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40FBA6B05C0; Mon, 30 Nov 2026 05:57:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FF646B05C1; Mon, 30 Nov 2026 05:57:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F2AAB6B05BF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:57:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 55A0BA0A1F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:57:18 +0000 (UTC)
X-FDA: 85491483756.12.3CA3334
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9607B100006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:57:16 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HLyBmKL7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036236;
	b=QROSVPcfey+//67yt4Xfha28I+VmOa7iWf1zJhZ45zEbVmzMwnWNJe6sRFtCL4zFOyywAp
	nUbmXeCSee/si2Ik0pXkzAzFqOnqlN+GSUXwPO4b1P9zRULODuS6VJHVyKgyHxQjO3MnR5
	LpFZq66XnuOo0Kw4f7lqPw4PLnmi6vY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GNEdx8Hh/4jTJiSYxBN5oyPbOlpD33GJW+usAUyt3Jg=;
	b=7EBn5oxTNbL9LAtuJN1c86XfpeQAk/XWd31fVNS4Nawd2xypp3eAySTLwZDLJ01+SJjHBb
	CsTCiFCpA3t8Xn4fHzFJvak0wGhEyS1bRxut0yYIngx0CVINwHcSh3PMp8hYUWZh25NCUZ
	Cx6PZIi0hgdTfzjbkXZ2MAk5ba+5Xag=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HLyBmKL7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 35CAE6132B;
	Mon, 30 Nov 2026 10:57:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA8B1F00939;
	Mon, 30 Nov 2026 10:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036235;
	bh=GNEdx8Hh/4jTJiSYxBN5oyPbOlpD33GJW+usAUyt3Jg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HLyBmKL7ahk6JRUDptFuhIxphlMBDcIBee/+DqA6wgHNE1BkxG4mKc7DkmjOZCAuM
	 PeMZlx2uKoHCV/JUAvt2y2kMIT3w4h1i8dHAIXjsB7R27r7kO1RaXnm2iQNeDEwV0u
	 k7DyarbFM6OVaJQKFLkg5TcAnTJT1ZPekpXEEIyF200wvsXDaWTzXjpfHISjxVuRBT
	 cuDbPAWVwE+NFcLwsug5nqVSDZUcAYrQ+roALZIeWnU1VjY88rQl0HQhBp2DYrnaG6
	 4z69wc/EjCdh0s1/50kQT6/ygRoayVZdxuHoRI7BucKwntdUTP7FJWRENG/gXQsJOv
	 Cw9Lh70URZKAQ==
Message-ID: <69909d41-2221-41ef-9f49-915cd69f654b@kernel.org>
Date: Mon, 30 Nov 2026 11:57:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device pgmaps
To: Naman Jain <namjain@linux.microsoft.com>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Oscar Salvador <osalvador@suse.de>, Logan Gunthorpe
 <logang@deltatee.com>, Leon Romanovsky <leon@kernel.org>,
 Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org,
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261126053433.88531-1-namjain@linux.microsoft.com>
 <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
 <74edd490-26bd-41a4-81ee-cd18b9f28154@linux.microsoft.com>
 <06ea7db8-51d1-49e0-8592-300d084ea5fd@kernel.org>
 <20488a10-37a1-44a6-986d-e92dca87dd01@linux.microsoft.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20488a10-37a1-44a6-986d-e92dca87dd01@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xyf1m9mus66im7wngfqme6ay51rmwi8k
X-Rspamd-Queue-Id: 9607B100006
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796036236-619847
X-HE-Meta: U2FsdGVkX18p1eiAtWtHQyiaYpX11jSHPUBzTeNtVDB/Bvw1QT2TOaOSVjIwcQ9sqSAXSDlCKLHkO4kiEpoCpWVCFcDGGU8MIsnf/y1/jzrakTsdWZZ28rDvnOTjwLhfNPo7GW11tJHS3F80DSeGDBMc/Vg/CwACBRBws2Cm763GEIql31na6YSPn2O51w8JfHrrs4K5AQIym4efkbywL/gMrlTQLT8qNOfarpqGXzkEBhnNYBO4uJTa67j8LaxnmPCozGqeanT8DFaq+u8B6TUqkUcg+jCnJnSkGB4+RaUIJosJlUz5HpWrz7YhG7a0EZIhaGyAAO8CBKeUwjUgYHMMyG5sQ6AmLQPoaGksSP6RDp5mzqvTSljfNbvQ6KOrvtT0iAZe5OrZjxfxN1jfiESSuw0s/LVCdc6iFpZ+si/EgIqC+UmPnZQaw5EHbflhggjriWT545mPamkEvZ8AuGy1jS1MhiZiFdGt4Ar0EI8AG5XdooVzFP4S7UJx3Xlhmt1WzgpOJDk8R9EaLbui8vkzEmI05TjqBfBpdDFuD2g31sTndbA6XPur2iSSpsitUiqGkT+oaUwPawqhPddQbs6ANd7UtkKiiTdEFEuQ12ZQAifcUc1SdK7L3u8Dgd3s8hqLIgXR1eT9mXdDtUy5+Jqm1ZWN+fwDYaTkf+idZ4jAnVxGo+blYBMCluTymDJEFspeU4eSewGSPZvgJLMd4KB78ceraY++P3vp8yoLMpKyk0dRHvmMvu5tUP244THvUtWU6pXXVWEbFE433KeBfGOMuxv63OdhpIPRPmmm+R3cXL0FmlOZPUBSH6MoOkvZHyuJULZUyuRtzZzPFbZcUJrC0fcIkU2/Zqkm1YvQL/Cnd7sga+MDy8qaVXrc6HLdbSk6vyKYafbzdnzdVTA7yoeBbau1qpzRwD1LB0cQuwQayW23eQO2Dy06gYD9lqhlFc/it8fS5svYWgbdG4N
 rt5D2Np5
 qoJFuhrrOZcyDjvNFD1AVtMn61TEluBa+vgLZKUE3tANGIPIGTZZBNzV9gNKwpifgW1q1ATrGYsDTKrl4+qCyWLECg0nQ/9V05OD7+5mO2vIZrgOudXJjJfV0wqWESzJwkIw7WbmxrLqt7JsLE/p46pAO18goZfgNrTHhsS1SlUSCrJE0iVhMutgkEV9Tnn/DTOlOG++YolAT6L5/vyENy0DQQtsuNLLO6h/NZVbk9TeSzvUP3UnWyaT2gfOuIcn5Dr5d7MnOjAbdnxW09DBfd56Jiw3FchSX+VuKHvoOayhUKvxpY8CYNMH+owK4t026EgPjM+bgA05IOq81jUUxUxfkoPkaFArwtaVDu7AFWK0PMRp2uV2P5az0dXpcXCiV21F+gA5jEEi0clwgjNpfNSpKXZDZB58DLRSQooI601AAUedOkDIAKvvKZFG5TNNzWKKSg+nK5QYtWYN1v88ZmGCS1XbUbkjNnuLcLRsQdlbdoC0QDKCppw4pEPiPJEreEQiXG1WNdmXL0nmiTtmAsouE/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 05:44, Naman Jain wrote:
> 
> 
> On 11/29/2026 4:02 PM, David Hildenbrand (Arm) wrote:
>> On 11/27/26 05:05, Naman Jain wrote:
>>>
>>>
>>>
>>> IIUC, you want me to change this comment to kernel doc, something like this.
>>>
>>> /**
>>>    * zone_device_pages_compatible() - Check if pages can share a bio
>>>    * @a: First page
>>>    * @b: Second page
>>>    *
>>>    * Check if two pages from potentially different zone device pgmaps can
>>>    * coexist as separate bvec entries in the same bio.
>>>    *
>>>    * The block DMA iterator (blk_dma_map_iter_start()) caches the P2PDMA
>>>    * mapping state from the first segment and applies it to all subsequent
>>>    * segments, so P2PDMA pages from different pgmaps must not be mixed in
>>>    * the same bio.
>>>    *
>>>    * Other zone device types (FS_DAX, GENERIC) use the same dma_map_phys()
>>>    * path as normal RAM.  PRIVATE and COHERENT pages never appear in bios.
>>>    *
>>>    * Return: %true if the pages can coexist as separate bvec entries in the
>>>    * same bio, otherwise %false.
>>>    */
>>>
>>> I can do that in next version. Thanks.
>>
>>
>> Yeah, can we rename the function while moving it? in bio.h the "bio" context was
>> quite clear. In memremap.h it's a bit weird.
>>
>> If this is all about bios, I'd squeeze that into the filename and make it
>> clearer for *what* they are compatible.
>>
> 
> zone_device_pages_bio_compatible() is an alternative. Please let me know
> if this looks good.

Yeah, something like that is clearer.

-- 
Cheers,

David

