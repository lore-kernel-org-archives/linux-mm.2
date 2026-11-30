Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 952EF606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCsDNkSH
Received: by kanga.kvack.org (Postfix)
	id A2FB46B05BB; Mon, 30 Nov 2026 11:48:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E09D6B05BC; Mon, 30 Nov 2026 11:48:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8820E6B05BD; Mon, 30 Nov 2026 11:48:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4DE5D6B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:48:48 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C465CA8919
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:48:42 +0000 (UTC)
X-FDA: 85492369284.24.DA00513
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id EC80B1A000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:48:40 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NCsDNkSH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057321;
	b=gRzcBZjuw9n8k0yByZRbXi8d2XhueCfDMYN/hz3g1TNVdBEc+f1RjspW7I/Ml3VEoWMvhn
	5sEWdFcE35LEnRxyNAEwlx5k0OyADb0I0pk0qcP+JJ1V4lnMkmRO7DayZ2umxXJOyjh7GA
	lddrqspE131EoK3nNANOCM4aXTwvoyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1I5RAiSO4H995ULlBwNL3R2hGVI8QL5DI15uoN8X7UM=;
	b=B4BIv7Mivi0f0Zftb13TI/YioErcEU7W+WyHL9yeF/6zpBLMqIVjcOOPFxTRZqRhuL5+m1
	C4RkHSghrM/Q9RuawFH8L2r2cisynz0FIKwOYKURqKQmMRTxQzWNrx/ASi9SFj0AHZjQ2U
	zuSq6Qx2+5ORmfLLlYKKkVlGm11M6Tc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NCsDNkSH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86EC962248;
	Mon, 30 Nov 2026 16:48:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C71E91F00937;
	Mon, 30 Nov 2026 16:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057320;
	bh=1I5RAiSO4H995ULlBwNL3R2hGVI8QL5DI15uoN8X7UM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NCsDNkSHk2jdBrJgRZ19d63bZO1oD9wwA2vTnVVP96L4V2nJ+kg1I8dmBX8+ssEyP
	 cwuq/HnaDveBBJbHky+7rbCtbWnJlBtQMaL7yRTOiiJ2OsedTKaDPv9bCHO9yoodQd
	 f5fvg7guJGjMOpCy09iJEaA7hVU3K6Y8QsNAQt7vaDEswB58sQNWJv0P7BeEE4jp4A
	 U80xoBQ9j+hxmFE40NB7PYZZrPvIFlDYZQ8ITpKqNQxqi9TjxD5O3ZHV7wjS7LjZeY
	 lzPhxgn6udFidMIn7iD6zOC5buGlJSGS4MADd+6mFKAeBXFxMn7eZ6evZL46T4uJQ0
	 /o5nSdEOLkV/Q==
Message-ID: <3914f4ac-6985-4ec2-abe7-1c4d2d4d8c1d@kernel.org>
Date: Mon, 30 Nov 2026 17:48:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Zhenwen Liang <zhenwenliang@google.com>
Cc: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw2eTbXIkgot0Q14@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: EC80B1A000D
X-Stat-Signature: gbxi1bkk49wf4g9hadajgstzb6njp3q8
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796057320-552064
X-HE-Meta: U2FsdGVkX19pO5ErNzXSj3EFzhIBmGUbgwdoEttlv1urHKaARUkteEf2jRRsrkb1u25xagL1QgTg9REYDICSGcOCyE1mFlJQOPsfkCSr3plWn4kAyR38itFZQQYwrwr3dlF46pT4mEWP8PxJWj3G2URh3LNtyQnqhK0Y+i+Mrrd6Cr0e31xCdAzy7oSLDSg9ha/rWblIoKXXFbHeDWu7fZnQwx4R0Jl0QvAxg/gJd3YR8iPBMQ4Mn6YtIqjerbciX9j2pvAGGuu+yOlMRzrWVaAvGdZusfJch7zVhyfDo2oPexleb7p2Ug/rpmBjksWAwUaIbpmiS1T5BQwZAEMfil0WdAXaTj0Yer0SvangD6EofFeliNQnlM3ntqqmCCcY5Xqtzf5qI1HQu/6oTVTFzkpHof31OXXdjafbclLYTYfu2iOUml1q1InAXVkMn1ecojdQqf27+Rg17dtEvExDopWw5jG/3HFfT3sYcTTbr4vDBZIGLKD2j9aMN6AUccMtZ7zkwNqjMw93JBHch7I8oGGoL2Cx1sby+WGp6OIyxg+wGE8tFGfIym+43w4ffZllM+d/5Z7hXN64fl+xxcZ2QeNTi+59R+3FDjj+nX+/qxQGKVRpzdcBmo/CbQPRlec+K4cQsKVzEKAANNs3V+3hGcYLWJ9lwcm88vkNzwplgPoCE/JRvcm2F2hU0kHChdPJigZ7uDr8RUoVZ1vG0akXhBGPSAKsusMmvTUqkS+SXXZyY4P7usgO9fPPsrmQSAtvKOCfgSwYhgBhidFyBmsKb1KRxD6XlXzQQtndKG4T3/fcyc6laEsmtpgCdUHpB7zX5P+duh9oNFs6LUZybxScDQhtXRvm+vtEJR26io1SIXevY0eUDaMfLFtP8xrawwlc8l5h5zaiowKjFVmiO3GL64u5U/yTjoPwsztrx3E3iW4QV5eWhWsuYb4pkD7daqjxXZ9MJUpm8VmrcTAYTWN
 q9pJ0k7m
 WX37eq9tO+W+opo64hHyjgOJVebr6TxkdXaSSTyjDAWwNRMLDCAAEwBk6XGhWElWB8IoJR3k5naaVpKQBEJGajArecpDsm5S4bw69zTUNVSRXhqMohEyNUQt7FG92jK99rBnfqMGp7IHvSFDBLC4dWB0ONbpsUPDgqseU2oP+r0ggm770z2ZYQ2crRdmaiRgqcrhzy+LdqwiCNT2j5letguWZAPJ3PSMKlpe6eIz/HiiVC7o9KMBWMALTyKgppNYOfosVos02QB7AkPZ2zVMpdEKoaMz9otg9IPj1w1fK8oK9ErT9BVK4ajEr945CiLkWBZWBk+ycHzE0GDytzhbdtwWh5m1SGt91e47vYwlPSyt9D1N32NZ0F5LQ9shqOsanvhi/LRXpx6lFKQbS3yV56L1nDTjVkymtbK6NNo1hmnjPGoLxKNWnVT7htcPIvPjChxgDwbN4F+l/nbdQocBxQKCEs1omgz7nj/Kv8Z58IvXBszZB/BnjTY0MMEzPHJDO4rS9ZQmsnqfd0sbKk3CDY+7+vkZfu+unFWK5kjMnuPHlAGeS4E5HRyflG52BDK4tx4p92MYTZioSCiA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 17:06, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 12:53:01PM +0000, Zhenwen Liang wrote:
>> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
>> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
>> huge_zero_folio, ordered only by a control dependency. A reader can see
>> the flag set by another thread of the same mm and still load NULL; the
>> fault then falls back to a normal page. Add mm_flags_test_acquire() and
>> use it for this test; it pairs with the full barrier of
>> mm_flags_test_and_set().
>>
>> Compile-tested only.
>>
>> The problem was found, and this patch prepared, with the help of a
>> formal analysis tool we are developing that uses AI assistance; I have
>> reviewed the analysis and the patch.
>>
>> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
>> Cc: Lorenzo Stoakes <ljs@kernel.org>
>> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> 
> Little annoyed to have wasted my time replying to v2 only to see there's a v3
> already, and also already taken, but anyway.

As my length comment in there spells out: this can be yanked every time. I
applied it before spotting your comment on v2.

So let' please have a v4 if stuff here needs more changes, and I'll apply that
one instead.

-- 
Cheers,

David

