Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FE41606A336
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYAZZLK4
Received: by kanga.kvack.org (Postfix)
	id 288F56B05B9; Wed, 23 Dec 2026 01:24:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 239D26B05C6; Wed, 23 Dec 2026 01:24:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14FAC6B05C7; Wed, 23 Dec 2026 01:24:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D5C7D6B05B9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:24:39 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 413C11C3B0B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:24:39 +0000 (UTC)
X-FDA: 85574259078.28.89D6BE3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 843034000A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:24:37 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FYAZZLK4;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798007077;
	b=1sWc2G9KLQaY0OH6dHXhqPPUNvhqYIgvJYU6CoBt1pSwb15t4vn8l2+EqRYz+2t7aEzrIT
	/x6MYxg5XeWNm3sIwmUL7eBby6K15xxfUXcvAtxZPIrlv7RJDioQTI7B1BB4uVSSuVXW9n
	obFIIIbFgDl/ejBm8K2B2GYi2V4kM/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798007077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qAwkkRU1G8MvWQPEtisjNRZxdxdQrrtHhsI0zLV4X5g=;
	b=HdPhCZjD84RiOZY36etC5IA48xYslsFuPoXI7D2ow6y0RS5jZWyN+bAi2UUx0yAN+3Sdwr
	k6cG0UlUE3mYfvJUc9ykewLNqYUOssC9UGgPy0W7tiCzI5aQt55o2d9CcCXCgqj0xieqsF
	1VUuyNOf2jBM0q4a/WChavpF9t63+6Y=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FYAZZLK4;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 126A3618B0;
	Wed, 23 Dec 2026 06:24:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5A91F000DA;
	Wed, 23 Dec 2026 06:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007076;
	bh=qAwkkRU1G8MvWQPEtisjNRZxdxdQrrtHhsI0zLV4X5g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FYAZZLK4YgRLFY+lAwijTNeTOUSgCUFKzsuAOJY0dixvro1BCZpKztZuQ4Z2TlBag
	 Ca98x6Eyp5pWU44JO7P4tqNuSXo/MWEZGyG/L0u+H2RTV5oElKU2q7J3ABkJWhzWys
	 tJaBbgYMLBpUjdYyYikdPXQQ9qB6rIPWXGQ4NW5f/iO1crTAsj1gyI3rPO2yuXX++I
	 2h39aUXeOuo1I3DjocGHBUuvVPJhxEZ079Akzq1BkZr+z4p6oRliGbNo9t/hccAfT6
	 y9iSjmXMhYyrhATM7zyMr8xqUxpUzIGUbqpf8y+DEy8oPApP0H0Y7LLkRkR8tjTDwZ
	 kJwgBIr5WP96Q==
Message-ID: <315e191e-b45f-4827-b879-de67f12d13a8@kernel.org>
Date: Wed, 23 Dec 2026 07:24:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.1.y 0/7] Backport of the pagecache folio refcount limit
 series to 6.1.y
To: Bjoern Doebel <doebel@amazon.de>, stable@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Chris Mason <mason@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Christoph Hellwig <hch@lst.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, linux-mm@kvack.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222132225.1175764-1-doebel@amazon.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 843034000A
X-Rspamd-Server: rspam03
X-Stat-Signature: wmjugprdgxcerc9zg1grbszfu81y834q
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798007077-502788
X-HE-Meta: U2FsdGVkX1+QNNQ0PKhUvzV2NgqxZhR7HaBQdVCtDQc3IVE9GZ8zF4eDpxJFCQFJPFio+sO9cQDys1Zxyvta61EVoh1Oo8WOnpIDK64dzSqPJl3f4yDWI98epp6yP5/cLNJ8KQKiONo6zDlG8ozbTrmQIa7vTAagELbOrlbVIJVxDYXxk84GT+CJIKjNXVVX5YHt1ldJQPd9qbsiaDyAc5mimjPQ8Sh5UhUjJlE53f2aJGf3XN7UMaINAo9bvoh9JspEyy9JzZiMhKufQ7dDQzaTLeiE6pfGQRe1xS3Hk+6B50zuRGlq+pB2Du0C8rTAPt6gucpubTiriEI6125+Wqt0EFLXqNpROkXYQ2UBJPP0LG9Go7+cnTXYaKSMXF5WWdfA4pwU01V4FeWAl9IOosh+FR2JDGCekCADMztaWFwqd5P2DYrHyYN7aAr+qoiHxVsxDnhnr66w4HFr+XXgZvob6a2OAcKxncD4ideVs0luXKRMRCZiLXWabiE+zaun4D+ejxhMUfmi4RklWvgfC+zWBPTw5Hv6s/fono+MPhS1dLsW1FomRAUCNeuhoJHPedB9eegxT4MaS8z9xchn1tfFb0JUvAZRs1VZcc6PhLtv9YKfnW/yvICtNSIrL3ve4CT4aUu8WX51GMeFcChIhcuKlkYY0vJM5YkjNX9xvUAmkmRVOZNeD9FdaY8WqEgl/Ph97ryQlcBRD4iRL3qvLnDssgMG1pDtaHyriKLtJGIFYIXimRyscAkfN68gTnCgHx3PEH6bdYxBcBaDUVcaXLHXU8ChHBEfCXuwVVt9FifCBnCmA5Wk04UimoO+BbGv1zWCg4ZTWbfWTBUH01qpCcdrC7KiDqa1JHY0/7K9MbE6WWmVOjLlsYLr/WCGaINib7GBMFa3OHGB3AIWlFLKttcgRKiHmckwRe0shz/SkM8a9R5bp73WNg69RqI1pL1NBPJeFpX3h6ZMRpmmSC6
 RJh6DIj7
 cOKWTN/gsK/1ybILIeUVFXjEJP283AMLMH6qyv5sM6Cr3u6sZrPRHiRhA62JxDDTKpOrBK67yszvMJ/Uv5OrXoE3wXNwJ28fBV3IdaK3gWq1oIRDZSzprlBFWQVibS+bsQwFb6tL508pS51RxIzs189bvOBSVvHqC/nSw79fhFHp/XinO8cLHdxG3dHxrlJIK1wCQTCiVVRaMQRhuaC5vUTzD355+SAyrxHIqzLjMTC0NFrdVoDtYdHGcEoeo5tdoj3IPBKjaguoPy6GMIjshr/49Wc9xED2q6+rZyvj4vefUvvEOwJrnAkbctl5KD7HjPTGDPVbNnuYdIDtcAUwEEsUsuLwidr/gozDoZ/4WJ8y71TRnS2BGmYn5Sj02nfR6MGYIHk3eAm+TfsHdrDcXgKKF0E7kCrQchhVNKpwCYB6Tdw6Qray+Cy8ut35LiNb0MlW4RjU7hLI2MLyVccOMenBJAbtyWZLifwxg6TgEUBoQ4Bc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 14:22, Bjoern Doebel wrote:
> Hi,
> 
> this backports the remaining pieces of the pagecache folio/page refcount
> limit series (David Hildenbrand) to linux-6.1.y, completing the series
> for this tree. 6.1.y already carries commit 317bd7d28b24 ("mm/mmu_gather:
> flush pending references early before the folio limit", released in
> 6.1.195) and commit c818150bf00b ("mm/huge_memory: flush dirty file PMDs
> before removing rmap", released in 6.1.196), and 6.1.196 also released
> commit 1024f1207161 ("net: splice: Drop unused @pipe") and commit
> ee511454c59ba ("net: skbuff: limit folio refcount when splicing from
> sockets").

Thanks for taking care of this!

I'm too swamped to take all of these stable backports, so it is highly appreciated!

-- 
Cheers,

David

