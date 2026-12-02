Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EF76606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJtPFP4P
Received: by kanga.kvack.org (Postfix)
	id 2A4296B0612; Wed,  2 Dec 2026 10:15:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27B626B064F; Wed,  2 Dec 2026 10:15:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 191B86B0613; Wed,  2 Dec 2026 10:15:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EF2386B064F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:22 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A0F301A038F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:21 +0000 (UTC)
X-FDA: 85499391642.10.8017795
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id BF5E6A0006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:15:19 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iJtPFP4P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224519;
	b=02MzuVGQiSxvvNfU7w3KAr3AKhCHge9jdOxXZWp5dtw5EAsvyefXeUjiX2Ex9BhAJbGyIH
	VrnOKnszE/i3gBUUgdyh8QgFB2ustNenuODO5ovo+MvGQw32z7BBgbsoLx26EiPvlNEElC
	7kfcICdxJub54Y+WsYaHnwAjdKpDHW4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q1sj770ZiezE5eIMBIgrbYxePqew7ya5vOkK9hQMXfY=;
	b=sgnUiPrG1Vf4meROrq6/BIz+8zlkQSSU9qwQXO8eKjrWUJef0IQeYjJ5DJ2QDowF8Vvlxb
	+PRHMbPOE46h7HKGzg9CG31h2X+ILU1QwPMr6BBODvEo2r3QSzFfUS59oOxfSDdlzP1kZe
	j8lOtXbQAROZrIhPDWWBzdyy+M3XOo4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iJtPFP4P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DFAD61248;
	Wed,  2 Dec 2026 15:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAB51F00896;
	Wed,  2 Dec 2026 15:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224518;
	bh=q1sj770ZiezE5eIMBIgrbYxePqew7ya5vOkK9hQMXfY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iJtPFP4PTt8CIn+MMebbjdxZd4QyQ4FdIvQDmBfGsNAmZUnJ1trYxNqNGwNIOcFGW
	 ODmotPIMZXwwFfNIxHkm1m2kz34iJ6MJdRBZmRWVnRzD2QrOTTyin+bHyWUvN5sKiJ
	 lruGbEvuPqscqXDGuHZWX+A57QPJSQnEm576V+XLqYV4ednfE9oLQULUy656PmeIze
	 tRPnTHBVXSKiu1MqNDHobLO0hkLAgbkXl7iTmQXLi5O7xUGVPa64MxJSkjiZpk3uxZ
	 WdfNfZYcVy4hWGAlRoa53v5+05X3A4LVs2a7Yy7PFZpnIbNb938auZebFerD6IT6Ef
	 4QJ7sRQcAP/BA==
Message-ID: <e088d36a-c052-4c8b-8070-8e7d938c3e79@kernel.org>
Date: Wed, 2 Dec 2026 16:15:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
 "vbabka@kernel.org" <vbabka@kernel.org>,
 "liam@infradead.org" <liam@infradead.org>, "mhocko@suse.com"
 <mhocko@suse.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "rppt@kernel.org" <rppt@kernel.org>
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
 <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
 <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
 <3c87431d-04b6-4079-8e68-b3dc726a1d72@kernel.org>
 <e71d7f218084f3db77881856740a7b2186ed0520.camel@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <e71d7f218084f3db77881856740a7b2186ed0520.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: BF5E6A0006
X-Stat-Signature: dqssama15pj3dyyuhicq9ba9q1i3z5ge
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796224519-912762
X-HE-Meta: U2FsdGVkX1+tyjaF1xuU8z2WTzCqUdRqRh9f18Z+iCyOwCTta4ARbLDeP529JIvBoN7mbFBYljQaPvjtl2j2ULRPpBUHyAbWlPeSctj1TKV5Ee1puUqXoAsUYjKuk21jK2uPc2DGXHH41dZ1x0UBaDTisesJGHHHWAOI7IBj2gtd3eAJZhX/4BjUPgK456gV5txy/Kes58qPrwHhwYbwsgRXc5Fi819/WNit8JMK+oW45tgtpxSkr44m41yaxNCrzV69IDGR0zjywC9PATNw+AkxdaVXmzLg4mofU5d40vyBGrtw71wqEAzJNAb8nKkqt2Enw8gDs4d8IsdGG5iwjavUFMCKrG3N8V+wnHWPnjcZC93I6p+A+p7BvhHhkEM+AW5bMe7ooA5FCuWLt9OO2T8fk1Hqrv7MBR7HB613tdoM9S2QR8cbi+avv5TagUejLGZZ+RQ/uGJc9kcHlWWvIoxbCC16qBOJBV7L6jJ/pnxbefNtp/AZaUE3YDEQCulS/LI5fIwM8fqxeFbANAF20z+uhCdDcKc0iz5s6saPKqplPHTxtoHIPSLqmOkdQOE/c+Ke/TVZwHjJllviWo8l4ngBAF9VIT3gW3EabsN9ON8MYSqK0XD32br2Vek9LTCg9WlppAUoizNAlI6/jqiKoIECcu+2jlhq/1SxGWZnYAyYVyHHa4+rYpeXI/dIY5MR0UVrp3EM9hliz50NDsQIn71/z9JPvxyMb9MB2qCwUbi5uZNt4GDrYIm3+yhAjaoUAUImBWtrh1o32MnU/gGIOK6A45ryohD80gkhB9mNdFNJleBwwlpBBi95zlbIYSZQaFFfj0LmWS+TQbi6FyxAk7AzDs4SrFScdttnMOXup50T85AiFmHHx3v46TyNeMxbuLV9Rph6H9Z+dE+qdVZfIATi89kYjVxhd2gTGD0BtiqCG5IEKfz3Ndxck5YWbCP/LRj9Mbj2Q9gl40pikhg
 Pl2NPR8e
 p8E9sI1UfI+i0WSytMUVe/fyvSHirrlzj7D4Abvy10aSOe8XBk0TQ70vpwHK2qi31jKBmND4uxKWvQli8mkj+SIfKEGd6esp3Yi6M0yOZ1bcsYhXOEB3Vyvppg4ClNrTT7ZyQAMJ5Z9VEJpWBOlWDaJ0OLVf6YSC+t7A6lPZO9NKtxNyUNLPogZmfocdtM6kCbaXO/V0XKd6VHtcvweFH3bMqow5trtqkCGcWxiUZtF2HgXS4u0SJCxtNEVYfTeUmijA6DSRWvZV3u1oXAFZjpgJbUaZPI3rZ+CDC7pVUNbOEFMuYSmkOzP7K+ZnCNsCvDQKlKUAYLOuKzbwXBDloIjCNqc19yx/agqkscmc9wGgFrrBEIYBqtoCdAv/Y/ar+mLZiNFcXlRRb64XnhFsh5ic5SEKoQ1ISoEYAhP2KfNuSZCjYHYvSBKLljjI74kIZEAlGWLai+WX8vaikCpapwJ88dqyKMLQzSCrgjuZDfJG/Srbj1yb49BFm6voX679+1VMnnNPYMajgj9SIA8MfhxxQZwuWqNCZjyMkyNUx5bjljlWKidvyZ3L28w2s7nvnbODkbxIV01YFnB/uq7dfeIlNhU5CxVSSBPIcYSAuhAxqUxI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>> Now it probably doesn't make sense to address this issue as -stable
>>> patch only, because these macros would probably cause issues again
>>> and again until converted, that's why "master" commit. 
>>
>> If no build in mainline is broken, why should we care and why would it "cause
>> issues again"?
> 
> Because a macro disguised as a function ignores most of its arguments
> and causes warnings at perfectly valid call-sites and even worse, not
> when original developers build with CONFIG_MMU_NOTIFIER, but after
> the code has been merged and being built elsewhere without
> CONFIG_MMU_NOTIFIER?

We do that all of the time, and we fix it when it's a real problem upstream.

I'm happy with having this as a cleanup (if you switch to two-tab indent ons
econd parameter line etc).

But it will neither carry a Fixes: or stable.

Because that's a stable-only issue.

You can then send a backport request for that commit once it's upstream.

-- 
Cheers,

David

