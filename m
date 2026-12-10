Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37FD1606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pruyjTIJ
Received: by kanga.kvack.org (Postfix)
	id 129176B05D9; Thu, 10 Dec 2026 04:22:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B4316B075C; Thu, 10 Dec 2026 04:22:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE4876B075D; Thu, 10 Dec 2026 04:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C57596B05D9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:22:42 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4767E120677
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:22:42 +0000 (UTC)
X-FDA: 85527533364.10.56303C9
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2DEBF1C0002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:22:39 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pruyjTIJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.96 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796894560;
	b=DARrnDrQWoDHNPmKlnKJiV9VkBkqPWvcEkGPcSh6n9WRbOVyPIOjd/wdd5wkUJWGYeQ/DJ
	LBz3AF4t66sDC3GHFKfvmLzva69256fcqCuFEOhElfZKaNUksUrT6AQVFoIK15N1gJgzhC
	+Sb0fOFXCYAP5N+G8b60Q1gcoCHv9HI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796894560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P43ttih7miLuGqeq3yY8HifooxwXvmhgzleQB0bYgXk=;
	b=1BLZ3BhcLlHv59WhwM/cozYgH+oqmrpmDY47R7HZOUB1dAF1y5po8BFq7jogsLezGpxWZW
	p7bwSUTk9ReCuKvcOK0pigIQ9V55v54/inUF1ek8qUsMTPiUIvd7v5yQkCrl+cRTUpYlgh
	vYAwYYd3Mj4e+QwUaA2n+Qe/rV1Z7po=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pruyjTIJ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.96 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9vxSM2PUhqZhVgDHzJNr6j7laDgUFvQQ0GztiMd8SQM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796894557; v=1; x=1797499357;
 b=pruyjTIJdpn8h6jup9BFvba88FAjfC+Y6PPqW8n6QWegDjULzuEvyiTjpLBVffT/dAbI+A1T
 8g1agBzo982op3y9BZPQ3KwdJAgAQNLH0yPFsBtwzQ3KMc3X4NBrDMJBTof4v1jiPZxmt/Yk8Pw
 7YhRdjakGhMRHHZbrVJ+MGOE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8020b8fee0531e1c;
	Thu, 10 Dec 2026 09:22:37 +0000
X-Mizu-Trace-ID: 8020b8fee0531e1c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/7] mm/hugetlb_vmemmap: generalize the self-hosted
 vmemmap comment
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210090015.7699-1-lance.yang@linux.dev>
Date: Thu, 10 Dec 2026 17:22:19 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 akpm@linux-foundation.org,
 osalvador@suse.de,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B7C4EA8B-9235-471D-9FE8-28C933F44388@linux.dev>
References: <20261209113010.86993-2-songmuchun@bytedance.com>
 <20261210090015.7699-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: f9r4ukma8un9mankm68xpt19x8erz63d
X-Rspamd-Queue-Id: 2DEBF1C0002
X-HE-Tag: 1796894559-847485
X-HE-Meta: U2FsdGVkX19g+eQdYaqYTiYa2vkbeAoYXMqIjoUe9d7W1p1x5EpoheTQQhgWDWFCMEs//CHUXqEQlY9IlLByQd3qXuqiYun+qybrLe6WHD+h/6uBozNkhDqUzL2KDWK8GowrYUbV4BfHDKUuBP+BCe+ZRhomC0IopYemCs5f+pCGa+84oKzs+UdLaqbPFOZ2eZ/HP2jC0TcD8Y39DIqjEW99OGOETWvFGVXwLouHczvic44EWf2sb9UCPh2uG27RrD+gcWWTJyvO9E5fSVG/sh3bBOYPrwvfFSlYnaqU35GiXoLpCCELDYifuuDcqaAUdanVYmLesWtjewqFTCGnlacYzMdNlqO7bStQKlB1MPQg0Mp3zoklA1iz0irGSqNFiqf3y6ROzsMhHA962cXUzXH3exIrGVE1HV5vJrmyWdCrDf1pzCfMXNhzprvDGqhrGTpaHbKqEOQUWnXnIAElVf1ybNYdBlY8bdivxnu5omjjHvnizRrqNVTf0Cm95OSSQ/AIdTK9nxO3bGIjyHY6ru1XwFT5PUFwi+fihebGUhF2iaauT6Qd4Ml1HRx1TRIxY5mwJl8ZZZLne4iJbjyrbeAUXt/wE7kElCnLM1qqEShUN4aYjH/PKBpC2rzCJLJ60mywM2pc6hWpthH67LZsp3BgRtkqrVIYW4677acnpj5zU3XQwOdHmrOZ7SBnOfC3JV5/m8Vul8aeLb8BJcP1HTz0NoalZj6d7u9YIyz+R/cYQzG0eyXocaXbTqVyQiIpXA7hxfAYRQKsMQMBYKzXSicVfzZ1UJu9VL/WV7NqbwDSeD5gtgT9n6g/Qu6g3aHjjCM/EIkcb9B70VSiq6GgovgUwvxaeBZNas0o9KCCjFRPOMTt0TtCaxF2rGeUivK+TVlXwFrqa75XmUN1dFlSNhPnc2KpijbcF4x7WtryisL4Sw+yIfwCfOuoVGtGHpsjZqGIvGOfmiJydPkBHvz
 FHZ/Jabm
 N1bttVZLUzDP/Guq8Hvc8wHdZIWXsNaOt51F+ObBuJX/SviNaMrEIfOjCo7BxXO9Mikq0jycb7LetBPgkXehFhmh+31MQnZSl9QVbUrQKCKn7w8CpQGh06iVRkO9jXpxJHHrSXdADgEekoWnFbJxZAFn9NfId9XqTbN423YvDJ1vAPeV/5MOvC9rE/PJ/JPe8Y8OqtguboL5brOWREvKgW7ZRQq5lC+m7Bt8agIDqFu/RUTqqZOivGmqjywdeeJGArHQZjLI13kbqg2QXHqygIJWo+J+xiRRAiqZO+yJO3UuRltcV57RhcLoSbdc1BwjMg3gDOqpQcZpeBTEQyZg8ptAMQgE1vOyS5lezeS0Wl4lAonPo0etFlBKxQNh35zvXixVbiANvQtlF5Bl9v8coDd7761TYQt7CtfPJSNS76tpL8tXNF32rLeeggjsuXCsj2RyZ8LcM6ssyEA2LT70RvHa7/Y86EJc1cnoqEkVp5mHkJL+oK4Rx7ufSub0InDALRcpkt3avchDtnzMoFwgTpGATonxpiyt5wYiy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 17:00, Lance Yang <lance.yang@linux.dev> wrote:
>=20
>=20
> On Wed, Dec 09, 2026 at 07:30:03PM +0800, Muchun Song wrote:
>> The self-hosted vmemmap check is based on the natural alignment of a
>> large folio and the placement of vmemmap pages at the start of a
>> memmap-on-memory region. Neither property is specific to HugeTLB.
>>=20
>> Update the comment to describe the alignment requirement in terms of
>> large folios.
>>=20
>> No functional change.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> mm/hugetlb_vmemmap.c | 10 +++++-----
>> 1 file changed, 5 insertions(+), 5 deletions(-)
>>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index b3d0a5c0127a..9eda9d8f91af 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>> @@ -109,11 +109,11 @@ static int vmemmap_pmd_entry(pmd_t *pmd, =
unsigned long addr,
>> 	spin_lock(&init_mm.page_table_lock);
>> 	head =3D pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
>> 	/*
>> -	 * Due to HugeTLB alignment requirements and the vmemmap
>> -	 * pages being at the start of the hotplugged memory
>> -	 * region in memory_hotplug.memmap_on_memory case. Checking
>> -	 * the vmemmap page associated with the first vmemmap page
>> -	 * if it is self-hosted is sufficient.
>> +	 * Due to the natural alignment requirements of large folios and =
the
>> +	 * vmemmap pages being at the start of the hotplugged memory =
region
>> +	 * in memory_hotplug.memmap_on_memory case. Checking the vmemmap =
page
>> +	 * associated with the first vmemmap page if it is self-hosted =
is
>> +	 * sufficient.
>=20
> Maybe this reads a bit better?

I'm fine with this change.

>=20
> When using memmap_on_memory, vmemmap backing pages are at the start of
> the hotplugged memory region. Due to the natural alignment of large
> folios, it is sufficient to check whether the first vmemmap backing
> page of the folio is self-hosted.
>=20
> Anyway, just a nit :P
>=20
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.


