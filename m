Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95321606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEvoimBa
Received: by kanga.kvack.org (Postfix)
	id BFA5A6B05DF; Thu, 10 Dec 2026 07:17:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD2366B07A1; Thu, 10 Dec 2026 07:17:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE7D46B07AD; Thu, 10 Dec 2026 07:17:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4A0666B05DF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:17:55 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D51F3406CD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:54 +0000 (UTC)
X-FDA: 85527974868.28.7691FF6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 22A3EC0018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:17:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bEvoimBa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905073;
	b=5zE43uZ4Zst3b+hT/W+YUjSU3ZZe0PY641Yyno4H1eWapaT7BNvDvoIJrawpkxrWn8dtMe
	a5YR6rEqx7YaJ282KVOeEvDF0mBRsCbDM9cZOzbjFYKVWj4eW+MxYg2KHinZls+cgAXxJN
	YBg2CQA0HHJ/uxGww0PSzFwCjIuzxmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905073;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0gAnhkIoPoT5SiCXBuf63PGwECjBT5IVZdS2CrER68I=;
	b=zMuXuihiuD0Rc3AdmasBNzP34jO8ewptwIr79WKx+0p376OSGkX+VrigRxlDcKGMKeRpai
	wnpr70JhRrczmSUsgKHbqkOunAko3/p9eFlF5ap3Bm6Eg2ZvIzo9+6QZTtGLAPoolx7cRT
	aEtZowJYYzGq5adlJmm0XZVavemkq7Y=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bEvoimBa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BD6D560F48;
	Thu, 10 Dec 2026 12:17:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F851F0092B;
	Thu, 10 Dec 2026 12:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905072;
	bh=0gAnhkIoPoT5SiCXBuf63PGwECjBT5IVZdS2CrER68I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bEvoimBazY/lE0OyZfdFzBnnbdQ6zXNH+LgVdEAvmHtzZQ45pRv0x7faDs5Ma6DDh
	 mrEAWmxapXIziFOdLZyl12dXWWyCIYHSccVf3f40jLQHLIyacy5jahYQ6vzvQX2QVn
	 IfNFRlWY7hG1I6IXbDAaQf0d23QgHy2T+DUONRqUJxZapmS0mETj487YwU8hHoRXYJ
	 HCytWMo+1IojdjssyzIkoncj0w1fkcIT/J5ZH7ptvN6fgaqM/vfaEdoMzOhRaeSTRv
	 6luWFb72Oxpt7DoEHxoNI3vYR3XOp+uhNlctaOGcwnALWpf6MH7NbAdSn93TIIf+tb
	 o46jnB8AJGDSw==
Message-ID: <fa468070-6bb3-40ff-8e89-bb8bd7ec85d7@kernel.org>
Date: Thu, 10 Dec 2026 13:17:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-4-songmuchun@bytedance.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209113010.86993-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fwixnrocy373p7tpxiyb998tzeosr4dt
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 22A3EC0018
X-Rspamd-Server: rspam07
X-HE-Tag: 1796905072-135738
X-HE-Meta: U2FsdGVkX19FD6S+JmdyPgAnEraYw4uz3tR//uwniY8TZO85FaYBWGgyhoNHuduvMAoX55nzXwoi2fLOIBHL8KWT7gjhjdi6czp2Ow3vVqkxHJMpw7F+pVDJROqL4ZVsd6kumwenzr4t4EMluNUpDDBqDP0jIE5rdvm2TrymfTUb51mOtZZm01u6zJJKZe2M5x3p15KYVqeSIw2gp4bIlot/89SGT1l4602rBb4gqcP2aGN6vMpZ0gkt7a7ddUCLAmw3IqoleOvG5gg0EDRxd5H8lKmKHEhRB7SwdkmlQZ/iKwVBhzKdN4pOy1/NphgILkA6hsDpVkO7zS9TuQkKUqxF81TL3gUygnlY6b9SN01ZoBZImjfCk8oeSDX7M+IB0YQl8Xx0kU+xZPAFtfEXMb9+yw0rwsnTonkHRuMnTsKlvc8MaHR/dwNx8IeVa07ryvsr7esUaDBqk+D7Q7rqDtpq/Uj7+/uY8p68Jerup/+DCQcs3uQQ64CZzcM3AGRSWdEabqDImRCVECffuyZitg2pQ4fCNlje0Y8YzuRoKjzVLgu/k1DbIUyoEh5rbDmMlI4ORYzfLPMoIX/6+AEn6b+qrLos6TLr9/+6I324dCTmMReRmvej0yBks2FE7QPpiLYS3ISyOkx6mqeXITqoecpHUl1PDUaAnmrjeniSRCHlwfcZ5fBPui5ozzybg/xcvYv43vIGoO8m9E9tb0DDW7PyMushqq5trQ4hr7AEAxqbB2siteGAP22s8FQJUURTu9ikCAX2KdzimW9nMFm53tk3D2jTJHk4KVGrPJ5J28OvwxvEvKz6iSGHv8H+wr1+f//D+sqnBSzzGufLPIqf7oTYC05FqNKDuJfE8I7pgR6VDUfpA+BNo3ofi34fVZ0ksGctgmRAlSgdPU+hN6IWPGQOmIWS7bkGC6LP3j6KwNjgeW5YXzh1lLCjZj3V0NsWRGJObkYoh9nlJaHd7Om
 iSXe0fOp
 PlSVO8eCYE+zp+/YZ56x4mhjGQNKheWPEC0PlEHy0LB2M57PF71oiEvMfD6dApwSubt01/eyTnWhfuaLIqu+6XfVLt5q0DkXwzpd1GIDKgkUb7CGi5DIoNZIk76Hqo7jBQj54dqntdCG3grsgbrlSLQ+stLvAXkR4uBGRQgkLQrIpMTr0hfFgGPOq6wNWCTDxraijwmvOonG4E0g2SZ/7YJmz2CmQsMZZWcoICa7gH96NxWHDZr6PYbGcAnKWQubQpRHYly/biHfKwXUMcSsZ2j7wlY1jYWceI02KOi0+bVCSYSSJIjCFg9crsIRR9beNU9iEP+6VkIPbUq9M6fbp0xJwSK+o9g5R/1ogtxyhuLlNrSnI2N0JV0mLE8KFB00nB2BnIiyv+ON5TBU79ucHfcoV57+5KISxyx8cY6qJG4bhyYg9J9TiKSZkRXcuzhaec58fc3MSGSEd0Eu/07PY5AdFXHKgeChCeDyNbEJuXUvube1y3u1cKPlolnJnxu+bI5vNKKQPzqZIVLspFmPhPcLhFQCepJyoo9JkjH5HzaCCmdKUOjalEvK/tSMqaPjDlfew2AboeY88+aI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:30, Muchun Song wrote:
> The write lock helpers operate on vmemmap_remap_rwsem, but their names
> still carry a hugetlb-specific prefix. Rename them to match the
> semaphore and the vmemmap_remap lock guard.
> 
> No functional change.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

