Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1482E606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbuUJtpe
Received: by kanga.kvack.org (Postfix)
	id DDF526B05B3; Wed, 16 Dec 2026 06:53:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D90FF6B05B6; Wed, 16 Dec 2026 06:53:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7FB36B05B9; Wed, 16 Dec 2026 06:53:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 68EA46B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:53:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 024E3809DA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:53:52 +0000 (UTC)
X-FDA: 85549687146.08.944A859
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2DB9F18000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:53:51 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hbuUJtpe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797422031;
	b=vPY26/uIb/T3M63LV6ZSi8pGkxbWEPKgkExjVyT6/DFeje6W9DpNyNaUruvdsZ5g9a6zII
	HeXcBms5Fpd9l0kxldOuTQv+hT4R89E1QcBR20GdOCbgNvirqrgTlKmQ+nxDKx3jgxMcUm
	gc4qrpebtK/j3GZKxc8MIRl2UHHlGh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797422031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oF3WCjv8gc0lt7hyLEnfCcqPUcBxtb+oXMUuKuqSELM=;
	b=4lIGIUa2UueHmK0rH9RntU5xq20YXUS3sxWDaH9+Sa0bGnH8uC6C+lDylO2qcWtB329sju
	nYhMAE4LM3IbUI9cMaDZ4gg7Spgxht2e3fe2z79VnOaoky7+9tDbO7gnQYihFRsYrvmA/g
	QJYhv/OJ6paNKKRQoCGghSeHwMo0el4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hbuUJtpe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C0A840B60;
	Wed, 16 Dec 2026 11:53:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE7C1F01565;
	Wed, 16 Dec 2026 11:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422029;
	bh=oF3WCjv8gc0lt7hyLEnfCcqPUcBxtb+oXMUuKuqSELM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hbuUJtpectS240OBuEFcSf0XjDBZwVoTx9+osx8bwYuTY33MPLkeNYS6M4E16AK3k
	 j7k5mdVvOLETQ2/+Ks2cKT9Vi2pLuYos/rd5CkGL9DqUceSq6cw9Le2H3fa29gIhlh
	 mDQfOWmkMcdiyPMbmB7egsuHJNJAFuhkh5SrJaDGQ6FmIOBV2ubnRgg0ZXLl2qe1gb
	 4muc+nsi6+9EUjzwEOSDDHZVnqzfsxlmcmfKSvrddfYvdqhaHrOxQPBeEnYG8ME1x8
	 MKHXv3AFt2/6cMtF5BUNBinx7IBZpzmcSUQfKj1hj4QZinSDVGZf4/gPqCOkE+7IHw
	 clno3ZZyqFesQ==
Message-ID: <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
Date: Wed, 16 Dec 2026 12:53:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, "Matthew Wilcox (Oracle)"
 <willy@infradead.org>, Hugh Dickins <hughd@google.com>,
 =?UTF-8?B?SsOpcsO0bWUgR2xpc3Nl?= <jglisse@redhat.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 linux-mm@kvack.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayJwZ_lXFziZ-a6L@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xi478pttcd76r3popgsorc717kwh7qkt
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2DB9F18000E
X-HE-Tag: 1797422031-158828
X-HE-Meta: U2FsdGVkX19/xIVJr/tfN5nYP/vStR7Atoc2a7g/H9ZEtm104xY51L+DI2tXfYOic7P3KXfEkPcDRuIARnLFpP4WQfBKkxXRATwynhlR7yZUOW+/3DJdRFgIDo301xagFdbVsMt5coiSexL4vQi4OqtWaylPcKytjcgrHssYtQL6/+RXBc0EmwvqgXmdwodb9yBRH7UROrTZFWJuchej5a8yjHXGS9qTWCrHkaT/Djw4GCewOE1mpnP3LV05NpG5ZISg8YXaoHx6fW7dWtqICgWIEcOUcA3JiKsHoVimnq7E39qASYkcuFzzcKqF5mCcEQobMYPmEIskA8fu/8ryFwQongUj+zvMFQLBsQdFhMhqvbtAnot91mZIoT4tAGRS+Hv/shKwXOXsYx8wJYGzNTJzSGOxVN0RQMMUEjMG2oy/hUQ6cudZJo1WHLw5paBcQ93uqHmIF0XXc649BVbJ4PrLs/dAiMrmpo+cmu5A+hM1o0y8KPIF6ng1kE+6kb4rwZ3yz4eI9Mb1AXbwTkdBFjXewpZDlOjvpYrzq2feg4heAtHd0/4kHBO9hpKv/EXgJ9u6F1xBM81HzVSqF2yH+cVbqmrzErJm85lx7r0VEnjjgVkYpWjLsDl8BOIK0hgyC6juWyHNkGst0z1GGOrsFtlroKl0eJWD7jKcmfh1KlBDVYTr/HMV0kW035ZQU/YxoI9pNI0C6E+scP5fK8n6BPEeqojuyOe9J3sHb4NhZ8XEqkGPgJGfSjMX0WIJ7IaAbyddK5Z0XHzgxsa/jQHIQI0cFutmqRlUMSjzdjjOp7BUcRxEh+QZEog9N71HysheijQZcRagoD50KuCzK5Voq/Lr92arPftP+JMOvuct8JPJ5NERkLpDtgwESezqUZpjmaKnhCNWtj2oIOdYuBWBGi4Fqw1D7WNQEUgGkQy1lf2Cfy1kgk4a9qAJQlMNamtu4eqBy+O4QTeYoBke7Eo
 pTRe7SJ3
 F9OXK1kQHJ4Du3IQLPAsyE6BUMr/qE29QSLLLpvAei+K1Ch2a+lrb1nxUPHTeSCyZVYT65qB0SsQq0JjbEDuoAORVDb0r5S4A+d7WjowUH0cTa+19cf7RGWWTHhlYnxUil+JM7bG+Lp5iJ5OLQm7lovMB+C84o01AwuG6q6mZDuEwF0EiMj2QmRIlr4q7jAUeoC8rSC5RHYd1irqflEKeHx1lRzfApostkMV8FkE7Hjo/0BX5fPQ0rUHoC+huyk3yXm0dgPsw6/P7qdp3VN537TvGA7B5nst10ky8F1b752vZ9Z2EMqU5XC1hzPrH/f8v/qWIR8/5TzjHgRmpxMTnc5GyAIGhFFoedGCcV8+9QE+qsnxOttum3/91FaIDTYP9eZwerHiUYA2IFjNeU1nFuFyzO3EO94EaB3kGjmRXRdQb5iebhAouK01LiCrS/GJHz52uYMGttmLz9nSeY/bSGAtkflO9yJmGva41iD2kjmZgTZsb5pIxS0DbU8il+l6VKzu0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 12:22, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 15, 2026 at 11:40:20AM -0800, Andrew Morton wrote:
>> On Tue, 15 Dec 2026 15:47:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>>
>>> The usual deal - some more fixes found by our algorithmic overlords,
>>> filtered and beat into shape for your viewing pleasure.
>>>
>>> I filtered 11 patches down to 4 (!), and we're left with:
>>>
>>> * mlock (~medium priority) - per-CPU mlock batching could race in such
>>>   a way that folios are left mlock()'d even after being munlock()'d.
>>>
>>> * mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
>>>   ever munlocks, leaving the Mlocked count too high.
>>>
>>> * madvise (low priority) - don't hold zapped pages while waiting for
>>>   uffd.
>>>
>>> * madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.
>>>
>>> None really need to be prioritised for 7.4, can send all for the 7.5 merge
>>> window.
>>
>> Sure.  I'll scoop these into mm-new - I'm accumulating a little pile in
>> there for the next cycle.  I expect I'll be retransmitting many of
>> these to others once various trees are set up, we'll see.
> 
> Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
> want some more time in -next, can send as hotfixes in 7.5-rc1!

No need to rush, this all has time for 7.5-rc1.

-- 
Cheers,

David

