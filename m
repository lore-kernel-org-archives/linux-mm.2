Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC9FF606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6FfHBNy
Received: by kanga.kvack.org (Postfix)
	id C71836B08F5; Thu, 10 Dec 2026 12:45:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C22AB6B08F7; Thu, 10 Dec 2026 12:45:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEAED6B08F8; Thu, 10 Dec 2026 12:45:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79BB96B08F5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:45:34 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E8BC9807FD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:45:33 +0000 (UTC)
X-FDA: 85528800546.09.FDCDA3A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id DFA664000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:45:31 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j6FfHBNy;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796924732;
	b=OPiqknPmYDes8T/nlMjzn2tk00z3PyEqg43iK3ghecyfzW6ZFcpVvGBugFpvgwBICyOjMs
	cHKdaHoeP6+MSuefzSvydh8s3GqUwK6nCVIUX72DQBv0gT1kJ1Ui3rW9jutlepV7CGJElg
	EvJgSKMSVvvjx0xcZWfXYCHIDaPeTXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1k0qdRl7N1qdb8Gh1wx2r2H50YHys6EbbpMfnrQpdic=;
	b=dAnW5lhv8cIVFVz93gBRp8ieodySpGY7qThKovC0nw8PLtQoyrnGw7xyWwK34pi5Awid5j
	xhivWNNSPJe5ZUjHKbh8vV5xdGY5MqhaZ4qFWHoWlqJz2MVD5fZwq/ZGFR1LBTjppWJCJ2
	OeuIxhNpCSlSLAaPrt4leddW+ou0j7E=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j6FfHBNy;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 348FE4032F;
	Thu, 10 Dec 2026 17:45:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7568B1F0092B;
	Thu, 10 Dec 2026 17:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924730;
	bh=1k0qdRl7N1qdb8Gh1wx2r2H50YHys6EbbpMfnrQpdic=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j6FfHBNyQJSLpNTJOFmwq1LIrjGUg/iBTCbdNahqWRo/ZzFn/To4VDiAB+Jgw6Ani
	 zpbEAlifskAhr1XymxBYM1EwnPsH6XQJbRUqxeLUhkt6F46e0039qGjbxBDAPuewlo
	 1kS3YV7ClWzUFDYDyO3ofdmGYiAi9m86iI/PvgHdSbwevJbxyYPpnPnBTpOdmXPvsW
	 zm196ht5l7R8tNniE67zGbTSkSbUrOC52iOmI8eAyY7+JAA2oSK+oq+wmlm7q56jmM
	 4JJLGSPcmJLCS4CIrNg6s6xUH5VaEYEJmk2cdRJSdL4+SHcM+sZHVvlPc5N62jCP0N
	 IX+5L/qX4cynQ==
Message-ID: <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
Date: Thu, 10 Dec 2026 18:45:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Mike Rapoport <rppt@kernel.org>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>,
 Wei Xu <weixugc@google.com>, damon@lists.linux.dev,
 Suleiman Souhlal <suleiman@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Michal Hocko <mhocko@suse.com>, Yu Zhao <yuzhao@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
 "Liam R. Howlett" <liam@infradead.org>, SJ Park <sj@kernel.org>,
 Brian Geffon <bgeffon@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>,
 Barry Song <baohua@kernel.org>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DFA664000D
X-Stat-Signature: 6bzbx4ysknybsxs97zusfthrxwsswuf3
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796924731-603077
X-HE-Meta: U2FsdGVkX1921YUQLJ8wQq8zhiqiuQtL+ywL0iHJLRt8t/UahHOoNG//+K2/ncA94ELppggzJNdfANlK2IIruFJAbkz4U1mkeogUYeUfdxxQWj9FYMtWXLLldcGs6+Qia38uAzH882/hbxHlTCbRka6JUF9UE0V6Zn3ighzGC7mvEYTR3r8D3GThiT36n0q7dTAm7ZRHx59J+BxclOH9UwBNqU2Ie76H7zmcyTXDnxYr1bZT5WxzjFaBvCW3iCBqlCTzzOA/zPMY/uEVeE+P4YVYLA89Z+CafJ45cCn7fYprMncD6/KrdIRAsBO0fCBslA+F1kdW6JTV3u2VrBtMbKBE3jYVCY3pL1J2f2q8PhdxuGxil9bBS33Emau0xuXHSzf79kNtK5LYY5KNWBZ2ihyEhfIKhg2E6DK0z+qkny+VmpXIJ6bFD8SzT1zCD51IQnrgC9PTGqY4InsXJNr5vtGujg63PmbVN1Mf8bECroK/OOijDBVvAQ2JMv9lbVv+7sKxUuMkrh9CG5u60BIo3gZMmyDn5XbmAiG7me6dqfUcXgtYkkFgvOXW1NVR/SIVAbilRVV2UeTPL8GYb1gHeRODPygUA9iOwDw9/9S2arc3yxBMAWxRw36O521BGjJdianFBZc6484MxMkc6hEwuyxQ/p4gG87H3OKz9NZ+0M8bvv5YGhnIcnK2rfOYCYgoXS7LB9DViziOokQlNtBFzxiC4tzQqLA4wIlOrvpQnKWpMTd/y5TkyFH/+MjDuUArZUzzYjVGrpHEhzIcLAiFMFVFhgMmlRROZeTK83yapJDxnXEyba4054HxL/NBx50aFP/UrBluxfqndpVH5qEvukbHkHREYK4+J+ErRb8kjG3V2NQbNLtYe5GILX3cMUo1tJhet3gEUM6Mhh7s8TdVmNbrzXuCKF54OE0GWSEUuElwZERDA26OQiBEoJOGk9Y/B727aPWD6x1eDv5IKTL
 DZzKzBml
 OVZGlBxcYZ/sY7iBbbSJvjhgLA8ShPs9qBycpaoRNOd+aCSC5lBcdVM+R5iRhtIXgxXF4V3KZZTGO6M6PNIilYL+OaZwxdZGZMlF36IZ+w58eQ3PrtTfOQYXYp5HXSRNVMFUEIt3NBCi0PheQVPnxJTF+fo2o1DGkw1Yohaol7ubO6W0Q0xDej9xNkoljVKzyJw4to6m5rfSwTbQCMbJNe8G+wmjB8o9qEhpQsc72T5V+0G5SbvlWVhB3dBRwZPHopkPYwycunymA/BQHWTfsfqPfcX5zxmoRtOd+uY37sLxSGNobLYRI114C05iosSZ/5Taa4X+NhClu5chvZ7Y7B70GJEla+PX5Q32wYBzmGyYa+HJ529v00kXdbYj3H6+ATvdzZxQ7bj4AWnw/rX0molvodh2BHB4JG8bY+lgCEosHwE1aE9xnj+NLSjN7typWP0pb6hQQjDfBdzP+rvHv7pEWaOaIn+Q1/ipA4ouwJ4wKniQ/PpIcX6JABnCJbAV7oHwjbwUttro5ux3uCSiqKbVZ4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 18:10, Aveline Noir wrote:
> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
> 
> Fall through to the existing idle clear for MGLRU as well.
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Depends on MGLRU-FG v9 in mm-unstable.

In that case it should be squashed into the relevant commit. Usually we reply to
the relevant patch set.

-- 
Cheers,

David

