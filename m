Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB1E3606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsQ/j7uU
Received: by kanga.kvack.org (Postfix)
	id 0E2246B05B4; Mon, 30 Nov 2026 05:42:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 093536B05B5; Mon, 30 Nov 2026 05:42:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC3EE6B05B6; Mon, 30 Nov 2026 05:42:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C376C6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:42:36 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E0518140963
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:42:34 +0000 (UTC)
X-FDA: 85491446628.14.0F24A16
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 26D671C0004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:42:32 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MsQ/j7uU";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035353;
	b=pHcdMephVFZmoVBRtvl8JnBbxqWZwkxzDxp2GL/EiFX4m18DTsXnJ8+NzLx/LhGulqbpm/
	jDx1SZsNnRLzUyR1M/IlZSmH7UDWKmUtVTo50KJfipRTx0LYzDDSHWdR2meP8GDTfaHbJD
	4RlLuf8ZBwM4pD0U36NYbnzE2cOW1sg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035353;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nrxz/YheNKUz+PgpmdcSjuuhYSnFy8hFeB6Lm+C3f2E=;
	b=iatBn1nk2FCZmYumUEhb5fS4vTVO7Z2QrFDHR2jsS6/wVUw1kHgB8pkj+a4ImCqpNAG+IW
	WXhnNOWGGYVJOESAcqCa+nu2uN8YY+p03DBIE2SgA8k7AVmqO2ORItbHxiseLhI++kmDMY
	z8mD4DjdRUx+e2m6hu+IkMQgYcUrzCI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MsQ/j7uU";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D46760F85;
	Mon, 30 Nov 2026 10:42:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399111F00897;
	Mon, 30 Nov 2026 10:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035351;
	bh=nrxz/YheNKUz+PgpmdcSjuuhYSnFy8hFeB6Lm+C3f2E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MsQ/j7uUJsLKQT8KT6BZVRrr60TGphiA78on4zBnN73WgGHABFS4bmHj4AdTX9aAn
	 yFbyXRhQ8J2+EUoq6ZSORDpmtDU1NwgNd/PuqeDHFAve94mSUeWqUQTduJKSuh2iEB
	 GNs4ID1B5Lp2KjkZ3he3PHriLAofIMKROajyrfuMcV4Sz4BPoHcd6EgWi1DIeFy8KI
	 GUgyU24IMK7vVkvRLw/kVAEJlLilvJW9Ut0M72ERc02RBa7ot/44DpjmGEgFOK5zNM
	 0TLmQdPTfKUS6QlqF73yYhoJk2T2beXHlumVq/xsMWFDsBjccb2po7GhcGbx8Z/GJc
	 NbIciY+NU2Cew==
Message-ID: <51f848e6-954a-40a6-ab91-696bddf8c770@kernel.org>
Date: Mon, 30 Nov 2026 11:42:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hugetlb: stop hashing address_space pointers for fault
 mutexes
To: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
Cc: Zhengchuan Liang <zcliangcn@gmail.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, Davidlohr Bueso
 <davidlohr@hp.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com>
 <650e5497-1625-4e05-afc4-9db9472262ae@kernel.org>
 <3a5c3796-8ab5-4516-bb3a-e1c3993d5b8a@kernel.org>
 <aw1NxmIse7AeZofC@localhost.localdomain>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw1NxmIse7AeZofC@localhost.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 26D671C0004
X-Stat-Signature: hw4ntd8anm1gjqon77mz7w9gxstxf915
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796035352-840913
X-HE-Meta: U2FsdGVkX18/vSAyC0EtUJm0+OaEr7QxF2/4mnenGQHJcEWz5s+OGy12oh+sZP4fYeFO7WCKlCNLKpBdLICrORw7KLIbkZx7SbvX45BJOt4GWK89YUQ8Rx+MqagNRkh6Ya7J/7UDKxi5W1IptKI72AsrP+0ccJXcCeT6D678Xst8cIKTom0RM5lCEybvhWjvEXO4PMm0tmhHsloWCiljNVSQXQsunJQLAAS2m7bZHZuyyXZ0cihxl8tNS1KOr9pDJ5rlJwlwu3UL6lw0/CoWiDI5Rg9/JPiu3dFHAJxwSqxdzjN5HC3k9HmrM/0BBLZYTAWxdotnnAza3NW98GP3U10isC15eJsYmzSHoG2MCNZ5Gmp6kmpoIaNLyAZULw3eqJFuhyP/96KReAGTd616GrPWc1NAtRo2b3xr/AQQ/9rIfsoh/G1IQVM5oUFQg9hyPVGiJgRDklCrpklaNnsXE5G8QIaRoJIq7LVjBpzAm7rUyx/ooXmegpFE5LX5QCRyYYydn7mwKwRwLtUYiOR2MdeLlRi88YO0rXK2REO/fiaG9ZM8hcLpgNxgR+OeTqiJ5P9H7sDphB+X1v0wAJH7GzbI337BozqPlyDEN39x45hqBI+f6CSEk0ONecITuLyK7h6HHLyazJ5M3LbdzW01qeCyDq4uN8qGYaGhImG2JPxGdgB9cV+ZO7MQpCITTUBfTBF1fNAvslxEo2OLQ7IPPTAOVd3EEvTx3EqB+jUH6kdx4fot+K2pmfgdf6/IfygW71o78hPU+mKs6LjN3dc/AfUcQzm+hYXTJ3+sXoIfJri25nz79OIL3FgpQu/mu86A1UuMEiJ7jfkiF1aB0y1KN5A5PG2zKBz9y/ygTcTX4Fy1Lw5MDiOMv1KSqVLGsm5Rc9o4M9Px0SGWF9WqunVBRCy66+o3acx0hbVw7khGRVTgfHmoZSxsievXYau27DRERFVsHXpyB/ynQkytHBu
 DXyygpNl
 mRg7X1rVfZcYsZyCOFWXR+73nyA3NpfMSgfAJqsMmwlAiCcMVRFvJSkLBVtusePqtCI0cXXr77KL9dUt1p8J2n9GNOmLEV26/qRueek4dXwPZ7TepsxsJIK3XGs2XZ6Gy/HKTKuAiTL6FD5slhrG9ZSaU+vgBHuBIu8Qb8TeNMV/rqDKziKMI/5mjgTXnn2wGx8QjfL0A/kzg1KuTxIw6TvH5ZnaQo7rZ8ZwZJtQ/QF/eZMvOQ/mW0mbwtYmhgRCficMeeLXuKfqXJekcw/QCIze/8M9gnCQZFfqwYMNKNnvqGm2jmrcdKTGCEcIpsQfL38ptwu0BazHBJZT1sJLWQUcKdDSuocjsYxlbQagVUmQoMbEO3wvDqlFKdW1Lm6Ml94j/YFPKWC6iBaPwvy/9P+X90IQTi43mJe/DZzPp1cTRUBZ8RqJrJgsAJjcSbMQBFPuLRJ1UHUN9rtWGAnuZzfwFiiv1MVUZSVhSo1a8dJIxXSDbHctE9FzwlkgLBgBzdEP3kN0T49440F5AyL6CLw7z+3AzNM19A7HOqCAj6W3cWjU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 11:19, Oscar Salvador (SUSE) wrote:
> On Sun, Nov 29, 2026 at 11:35:06AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/26/26 12:20, David Hildenbrand (Arm) wrote:
>>>
>>> Both can be const.
>>
>> Can you fix that up and add my
>>
>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>
>> ... and add some more details about what we leak and how you reproduced that?
>>
>> ... and then resend? Maybe that makes it easier to get hugetlb maintainer's
>> attention :)
> 
> Sorry, lots of hugetlb fixes lately
> 
> Current version with the const fixups LGTM, I will add my ack later.
> Just wanted to ask about the suggestion of using the inode number. Does not that
> provide enough randomness?

I'd assume that it's not as distributed as "true" random numbers, but I might be
completely wrong :)

-- 
Cheers,

David

