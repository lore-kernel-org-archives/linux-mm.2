Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E1BD606A337
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdJsz+o1
Received: by kanga.kvack.org (Postfix)
	id 552A16B05B4; Wed, 23 Dec 2026 01:29:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DB526B05B6; Wed, 23 Dec 2026 01:29:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37C836B05B7; Wed, 23 Dec 2026 01:29:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E72106B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:29:04 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 46E82121900
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:29:04 +0000 (UTC)
X-FDA: 85574270208.16.33F0B03
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 83BE340007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:29:02 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdJsz+o1;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798007342;
	b=x2wgGktuItdRDcdsh4Vru5dng1dqbatSuSxR9b7he3Ff0/JaH9cKHUcSu3kNmvEoEW5VY3
	FPWPEONJLkNPEvCNawsI0uApxpvOTl/JQ12K2Jms2fCWDy22+8SHWXa+PrXdBSgrArOwV2
	zGmt8yFJ08Eo6J9NnhMyp4tSfi0tBus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798007342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8vp5vvlhVW8qSNSDp/BR0vKcL2X3i5wWrvPJZRl4H/g=;
	b=0q1DsbJI51tCSuWO6HXVAOg5D4i1pIJUyrxpvJkSBMFAgZabEdfA/OY89sc2CPFydUj0H3
	BCo23aW1VXcJZbC5SZrReRjPJdoY6YQIM7YPB8Oio7YH3oVZ41YT9xA3qkWNYwUtYDFnBS
	0kduUB2+71jpXULjBul03+C4bb0xtWo=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UdJsz+o1;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 138E26111A;
	Wed, 23 Dec 2026 06:29:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359091F000D9;
	Wed, 23 Dec 2026 06:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007341;
	bh=8vp5vvlhVW8qSNSDp/BR0vKcL2X3i5wWrvPJZRl4H/g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UdJsz+o1hr5aUiO/WvFMkcSN40ZAiPucPR2/xRGzRZHCGpIqd/hxaeUMNr5pRMWyJ
	 4Fm4kbgOsNW4xieeTDeeUGhtTNPEbKeBAxqE0o5t36hwaKlNhhg+PcUzbrPcoDfEPr
	 nPX+c0b3AEX7Jb9nu0DT9VDviX7q8weIbcLqHYh4OLUCQSvH8x3Ok9wLoqXf1ALzc3
	 0CS1QSWv4lOY5c3Yx+rNErvsXopvERn2E4JeXNFczzYcGao9SJjQ5ZUsF6aFH8iGE9
	 kSQAikGx/9By0ggkAEp1ruHrBuOnV4wolbiWOCEJmtOiadYOoNYrP6JpnGqwPcZ2jL
	 5c2DH6QK3AAUQ==
Message-ID: <7e0365b2-5403-4fe0-980d-c0fdff798fb3@kernel.org>
Date: Wed, 23 Dec 2026 07:28:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>,
 damon@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>,
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yu Zhao <yuzhao@google.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
 <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
 <CANOyQmF1SE5-JCf+D83=dp+8xhsaG6VVSQ_=o6_Q6jpX3xJUUA@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CANOyQmF1SE5-JCf+D83=dp+8xhsaG6VVSQ_=o6_Q6jpX3xJUUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 83BE340007
X-Stat-Signature: ro7bgbs54u18i1hrb88hs3defwxy7uxm
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798007342-407118
X-HE-Meta: U2FsdGVkX19Zwvd5z0tN2/RS/Su0Eo7YeLvyaHoTLwgx3zYOEGADPxje1nuaDVPQ0rFgnTLZv1lYXkanGLtz5dr3flQsAhaiaZT1YR5PWpYyfnea94jb410rG3mgIB1u9gusNaZF7FCIrLS6oTDo5k2qSBmzzDZLYWo6pZ+z1wBDS0J7mdniZ+splz4cLm+pFenYUmTQIZHzNa37zweNvnjiM6pJOLVO5+CK0Q4jq+/epwyeXU4K1vUEVBOttSPmg/I/8l2mzgdsOa4rEm/vlo7ISMTH6exvfORSe8/yMH1Y+oINYW1A22b4/j/kB/8V9uYHYsQWrvFzVsWm5Ks63NWRSNNAs/9PdOfo67ULhhRW1x9yL+zeuMYW+Qfs5ePpR5oHTLvjc7NbdwYNZb/iQC19GI38jI+fBZfcGNHK6tuRk/PYEiwQ8NHvL6H1ndGKqprvc96csEzjG9qVCLCLgs0OOIyna9v6cJ/2Ao7zd5kXbOM97R3s3PqXSxEr4h+PRU5/zzMU9MwFHjhg2wV3vPl4/eK58AmCwRrX0p5YdCh6odIQI8CZrnjLSRFEu4Zy33EeQJYNIfnDR8SkCb0CRBzKXQgx4ZbuRIGoUXeoYoTKfZTlUS+AnXrIe9KPjLUx/9CCWQ7vnLmMFOhrzX0ASGLeRjfjKeNUsOxpBIgrUklp/l/ElJ6di3/EEZ/vgFhklO5hR9Wg2Qm/ImVrendro5UhP2yiVqQmlH2IiCahxWHIsUc+gfgzvByH104Qs2lbrqGEhSnQDBqYTn+y/22hJrSTZWFUmU2bvEfeX9rcqPOjXK1gSTVX0XSPkLXYPegd3Xcm7SOHpPUPLsZ2TP1Vvtdo6dNX8CXOWBysYNk+7jXeKjZCGGy6pi1708Jz28G6sEo8zatRkQCXqnxXMB5QY4eBqDLOxm6XVKJLM/Dn6P/w3NJVQ1OxdGY8zSOR+KLmLmlFs2uUOj064WznKUY
 EY050/5b
 UlOvwPXnjMYJUNtuJpJmFC+ePYsGHD+Kjm0Za7ucxHkmLTUJrdM7KgAuak0ZhQnSftW678E0xiihkf2WwBJOsG3R0AwwwWtP6TybqbypheNeHq51j4QEFrkqCIv1iF7p5lgzZFq+bQm7fd+N2/jh/5aIOwUTDdG/Tr8C6OYBsuQ0jS/7+/atIOsKpv7JKFwrdudgSN/MJnvA0/mA1ye0oLwtTFAb3FLo+bnjSNIzN/I/XMpXYOx/FuQ8l1+kvtpISMl9zmRg8oeQvDNFROBR6RiT4EaU60fd8s/gQLwnFUpIa4LRNTnkeC1IigBtosDfgOZIfdFAH2UMsF0nSfOiy3busTozSdOqQ2jG9fnsApW5ln33K9Anz1ocMoric5N6Lxb+4TVwIVkIdcc88JgWC7YqbejJCIQAViTHw07nFfj4LtN4VCn0zhioZUwNfMcJ/3Og3TfsziOJWXgyEfScZYikTtH/8oVb9eDO7DCbRX8wCjvpcx4R3cCg4BMuH3p25j3DI8OWteN15X0ZSNePEN86c4zwgit7UBTPLO/hX2PJ3BRXTFEGtnXaudjd8Z+le6bzfgfpnr2qhTUjJ2sZlhfYhSo/1790Uoqudo6Y8HZQB8Rx/IrF85SY8mmCFz8oaUNBZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 07:17, Aveline Noir wrote:
> On Tue, Dec 22, 2026 at 5:23 AM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> 
>> Is this urgent? If not, it shall be ignored [1].
>  Feel free to do that. Happy holiday :)

You too, please follow up in the new year :)

-- 
Cheers,

David

