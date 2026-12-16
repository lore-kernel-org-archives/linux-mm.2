Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8627606B12B
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxirBBeB
Received: by kanga.kvack.org (Postfix)
	id A1EEF6B05B1; Wed, 16 Dec 2026 16:09:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C8466B05B2; Wed, 16 Dec 2026 16:09:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B7A16B05B5; Wed, 16 Dec 2026 16:09:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4FD686B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:09:49 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9E2271A0A89
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:09:48 +0000 (UTC)
X-FDA: 85551088056.01.0DBD872
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id E07101C0004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:09:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gxirBBeB;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797455387;
	b=IbOjHOc3Goiptnvf/B5jJFahE//LLag2IMf9qLuLRluGO+LbKcNoVhdeDXfqg1df7WkcAv
	Ys7tS+yrZQyMZukkdP6IfwGsgbLnXTq3CZJjXKsPFlU4mNCRmqmFuuecVsdl6ZDMbkeem/
	Uq4ICambxAKBZNR9PP1IUhC417Z7eX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797455387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7A4y5tpzLKel9gmbkGD2acg26WdobheQ0RUslmMl1lw=;
	b=RxNII39ZS2FJ4TZMnekHiUQSwLF+cm2htVIcbXbumyheQ8iE+HW5X6OPfn03WwEsngyWrh
	3lqsyh4qn8IxN2O6ji6T5d01/c31YGXeKE6Bg0ajihsjumQOpftWIKgIU1dwx8q3m79Y6/
	6mk5gG5Ekdqq0owy4+GeY2cll5rPoTc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gxirBBeB;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 507CB601D1;
	Wed, 16 Dec 2026 21:09:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13F481F00936;
	Wed, 16 Dec 2026 21:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455386;
	bh=7A4y5tpzLKel9gmbkGD2acg26WdobheQ0RUslmMl1lw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gxirBBeBSib3xSyKgHRZwJuPiaddrHfiRi9vCvOD8aBfvZ91ydr6n6QQ4AOqHYzaD
	 PO0bTFkkz5kObQ04xn90HpeIpU9ZjxJuZiJzwuBSbUDZ2MR4R5c8ZTKBCVV+dFqp0X
	 YWq/GXORXo8z4616KbxHX+4F2YT155KH3S1JPMic1aeUl+zRZre5iGOpirG7tGYrsi
	 css0bUJOpYdVtPcULAsbrk6wXF1JLLcQBDeU4RdsdvVuDBw4BFiR1n1kHpte7vV8kV
	 WwixbNo4geUOhRsTpMvGnbkdebOt4Q9118glPNzpewjltUMc/e8PvcE9pSnkpimWSo
	 7NWMWTZEABRjw==
Message-ID: <41bfddd0-58f9-473f-b593-d89dfc53bdeb@kernel.org>
Date: Wed, 16 Dec 2026 22:09:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
To: Chris Mason <mason@kernel.org>
Cc: John Hubbard <jhubbard@nvidia.com>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
 <1797453046.1.2.0@kernel.org>
 <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
 <1797454734.1.2.0@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1797454734.1.2.0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E07101C0004
X-Rspam-User:
X-Stat-Signature: qf5eyxmwrh6mid6qkzjfsrz7crwwh9nn
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797455386-404326
X-HE-Meta: U2FsdGVkX18ll8Z2Nstq1y+f45RfUH3FRNYo1I9RHxdJL+ZFHVMCwyaHaKAwhkp/0jH9BWbu5Iuza22b0HgpPjhFkw/OMLUtIYDu7zN9Zchju7eOWBBmzoCoudALJFmnq1TNovn2KYLrZ+jD/gP5reCLKWX3ZduJdo9ENNFOlxN7H2B929z4wD5sOE2hqhTvHSA2kcLY5h1wHc9sAi54f59gY7eUPmzJjnBSmBdvMdCRTJr9T/QMAnWFaTtOzUJPgXZfutqvr/DfBaoCmJvwxYdizfo+J34HdBLjhm/ZzONsCCJu1RB7NMt1Uv7f5PzMzJ6KpeAjIESLdF/LDl32w8XYjUW4eWFNmelrWQi67mRzOhxq0Ko5hNXEauzM7SmxBdPshKjtzebujZ1zmLr9otmNSJLRn8qt+wX+0FOoPBzM9NVfgfZ2UE74wqz1DfoVJMhIXBKAxm9qUUwREXlQyWZgoNDiumbJscZYpJEdbHvOCbucedyL7kkXgrUK88d+5btFucemRYS/IkRMQljN9JdkVvS7J1040vuq35P192kLnbxcNUZe2UzN4c+Nkywvs2vTLV/EcQix+mcdRnqtiMC06dXenI5S2DxESUfTVPtderciqufeodse1VETd1UW3tkYudYVctGF9GFoQ+6RC0oSTJlkWoQGWHynj87oZUCBuZBVbqoP7TudeU91BSmCjevJHmnAtNoqwZGTGzZVVanIqPLqfjS3UhBoZoC/1qVbKy6fiVvDpYEQLJM4p7pffSwvPJdGYEGj0hPfitgaWC7s5a6KM2mJMyzEzs1TqZpri3VuZccI0oyr1nLB8V7vk1wueqUoSGAA0Dbq4CfpvxG8Kc4pJblOVwfsOcztkvtaNp5VpJ8Nq6f/dIUPfHQ4Td6HY+twDc5UtTnZv4YFvJPAxJCSEPr8lhn0vFzMiPrjJOG2pedq2DTqvzLP3hxX7e/16zaaxxYP3pcxlt3
 t99g3LDg
 4/iXmdT97oDPz6ucfgaqP78urQPMfAukaCp0oGE7Lcl5QHymYrS6KXW7pq1jflxayuuaHAQ5UGLpWLEae6Q0o/cgMMWgUm4VpsDySDeWAWGI45TIjMjGXUbSyXIh8Q6yp6Ognj2ODJp0ugLvUCMARKg3Ir7J4SFIJRIaTPtq248I4KksWJJHEqMk93UWM4QixGw6hjSFb8V7PKz4RxPB60fG3oexT8qWlogLP1Xs1TEjkbtizpzyMwQLGulCMaqg+PNPACj8UsYrba7JVnFXGeLFJ5mMJL2ZkMMDNW5bUhr/sl27r+G3N30qurUqqRcPLyz/B3n9+c4XeFVxQ6fKqrNkGEgKyIC4kNg2TMenhr7zO06BO9zqax+EvPdpXzQD5JBwpYCUTE4EvFHlLVLkU/KIrq7RFK34vHy9h/vQb8BYRRg5kFcpGw/mUe8uKD8R72BUmeli5mHeofGEPBYhraHqt/CKYxubEsuFpn4+A3rHNDM9zha3+tsxY/Qm9/E9GAxwc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 22:02, Chris Mason wrote:
> On Wed, Dec 16, 2026, at 3:42 PM, David Hildenbrand (Arm) wrote:
>> On 12/16/26 21:34, Chris Mason wrote:
>>> Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
>>> the more common aligned case, and that's a 7.4-rc regression I added.
>>
>> If it fixes a 7.4 regression, then the fixes tag is incomplete I am afraid.
> 
> [ ... ]
> 
>> I can ask Linus to pick this directly, but then the Fixes tag and the commit
>> message really must describe why this needs to be in 7.4.
> 
> There's an XFS patch that fixes my regression, and that one has the Fixes
> tag for 3779fe1637ab:
> 
> https://lore.kernel.org/all/20261216185153.1450-2-mason@kernel.org/
> 
> That's xfs 1/2 below.  XFS has one path for block aligned direct writes
> and one for unaligned.  For a killed task, here's what fixes what:
> 
>     write       broken since             fixed by
>     aligned     7.4-rc6 (3779fe1637ab)   gup patch or xfs 1/2
>     unaligned   6.3 (b2a72dff85fa)       gup patch or xfs 2/2

Okay, so IIUC, the xfs 1/2 + 2/2 will fix the xfs regressions.

This patch here is 7.5 material.

I'll probably have to change the description a bit when picking this up (I'm
still confused about the xfs details, but it's late ... ). Shout if I
misunderstood something.

-- 
Cheers,

David

