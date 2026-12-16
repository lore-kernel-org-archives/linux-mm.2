Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DD9C606A338
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJKCSbYi
Received: by kanga.kvack.org (Postfix)
	id BD9686B066A; Wed, 16 Dec 2026 15:42:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B88116B066B; Wed, 16 Dec 2026 15:42:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9FCB6B066C; Wed, 16 Dec 2026 15:42:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 756566B066A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:42:19 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 35488C0D61
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:18 +0000 (UTC)
X-FDA: 85551018756.16.DE55BAD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7DC89100016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:15 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AJKCSbYi;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797453735;
	b=oHbS1/j4rAnMFL8ohsNvvMD8c/xMly0qBHcGjk1JX4tL2Tr7RAE7c7YNoDD5/y+0Ga5fxl
	EB6gUV4wjHRPegv7YxPIyOnjVMM/UdlVT4Po+qGwF051xo99U/geIUbbO8+RA/Z++YlnAR
	ew07IBs/NwSmxSxgFRWihWMOgA+a3GA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797453735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cLCyGU1k7w7Cmopnb03YRlzvwnnBo1qgTc9oe7tn0wo=;
	b=cD0h+yzWuO3KFCv0mGMboS947VM3EwUMluzn7ho/Vr9R99sghwW3YUT8ggq/zdmej/FsGz
	Cutft8q2FRGcJpN+MCEF+CNcF5qrngSsHYqtIRI69hNtkn7jNMik0jUO/D8IEPft+vXZFk
	YIh2JZJX6jU5z/sqpLPTfA7FJ3l+a5g=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AJKCSbYi;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9DE0600D9;
	Wed, 16 Dec 2026 20:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54A41F00936;
	Wed, 16 Dec 2026 20:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453734;
	bh=cLCyGU1k7w7Cmopnb03YRlzvwnnBo1qgTc9oe7tn0wo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AJKCSbYi0IlmUbENA9ygaKqh70lQqqZ0i8GcjJ+JwK49ZjERnqtaJDP2coHiwUUY4
	 d2NwwInYxyHRU6nKsDSHXNqwjkRouYA9WOTnjqHg9BjfXGgSzJUdkE2bgllGpdxVIg
	 CSX92Gpl/stCYaClSFC+pQXH+WoDEld7+xzfIjCsvwvP7yk4ULNAtw4CTultXluKzR
	 UEoaDLjIsDqjVWPFN44h8IZJ5hO25egy0qVLnkPBXzAUPKzWjbVelt9dJZugA8/5c3
	 gIEICQkdWGilgjjk9bECQEBL1JLip66ewU4Jc526q2tuzotVTSMsHFfl6as1jiNJdB
	 7FXib3wd/Bsvg==
Message-ID: <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
Date: Wed, 16 Dec 2026 21:42:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
To: Chris Mason <mason@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
 <1797453046.1.2.0@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1797453046.1.2.0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7DC89100016
X-Stat-Signature: tpzt1fjj9b4f8shmqrg55dtadsmoxf9n
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797453735-869971
X-HE-Meta: U2FsdGVkX191Jm1pszzVLNYAsEDIOVVzNBpa9Xq6mTaAvbTqm9myRVdu2MKoaRejnF51Cy/9Mz6IaGm6yuZGd+VcDV1gWlyx1Z93Xz+snuS6xT8Xk/pbeGXgcFINDnEISysu6+EoGeJt/r1SCK0T46V3zT4B2ckEpWEZRiE6k79NJDVGRdaqy/xG1S6doZ29EBA5WXTok3zrNmUhq8enWOvM0qjJjfDTE6JcHg8/47EQK6P4NxwW0THpHceAqYzJ8UOqbsA9km9OTRfx5f8uBP/oE21kg5kivT+G9aNxXZjThP2OwPWB5hkkt7e0EjjX8lxpqBJkM0HYDblPRjG15b7WTd8yNww7H6NRcUXsQ4JqZwpKzcJ7689OUrLJil6NPJxhboflpZQcAxM34F/+ojuEM7KWANdt33mpJAuEh5s4v4YUruJNQOXTIR0LEjrXAVjwoQ8PWOa+6u0EdLKKbCS2qL2yGcy1h4GWlBApoPJQPiRyKSGlLHVFOhpIaefLeetXrWfIfkPJJupCnbtEAMgWhoQ4rAUu9GeERQybQqsQzgDZR2ZGAL3BAfmnjLFmglVF176QKc9q9nIaEm9H09tWbzgF8toPzUXnjCtiQnjR5z7piaygpas9od2r2kHg/sKl01IxYEMe0wm1ExEIRILgN0TxmyOCll9jWa3bmwnZ4oRhF4TCtqM2PCqwnXKqRKXpGHVQwjy6vt6vwasGpLj28o0XyUNkPbrudko8TWt2PXEg5Mqs0YyWGk2DYTzV28BXyRgG1lR1f2SuMCwKrr+JbS17xHaKCRzRzvoPu8UnPMQMucDpa8ehiSQeO/CVo3eKgG5Jp4TIm+BezplxIgAV/5rvEVrVHacjRLahQKfu05UI/xOtCDS9RXnn5JLuU9gZ7zzHJguWh0z7nZ+9QuewaupSYMHhA6iD7bVXjgqhuxtLamiDLkT+JrQk7oI5aduBaM7IN1zHnTykHc4
 oQLix/Nq
 GTRxTReMqUyuadsd0uUq3oc01f0vlVtK85EQje+d0HyCLLJrrXwq3T4yz13mRXWBfeMXCt68YQAPlaP9V4jqNEBhxoixw2n4N3eBS/EjC9bC+LI9FPO+cxk2j6kW12+Uo9L3UyiwZ02wtXspdoqLfsv3QeLN4O+ZkRqgPKumFCMCJJGfT0afotGyzu++JqLBP+b3UplIh65EMorS6Q08P3AnVfwOyZnM1LoL+WL5CMHqbxpVBOTsW2CxBEA3Wj+0qMHBDx7XNRBMIgq1OPzQUCGB2HlfzWZ+Q2ttFK7/8WfUW+Cd717bAiwBcxvM5UIfYoj5uQgG3BKEjOwHt3Q7vs+Y6VttsjW/GFw9tsrHaADJAZe0L6Fq9Vc6P+DGbIm3uRWhCRZxnglnFjyn9OSNmV3Xp3ehAtHuHwavVentEv/Aq6fyafDDDLnMS/yHQ/VEZLU3pqYpdAK3jLJWb7SzVATGV4gBqQh/9F9tb9BR6wY2K11MS0zqwhRnMTv/FIft/fNlktH8hdgUpmrABHHUh7Hfn8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 21:34, Chris Mason wrote:
> On Wed, Dec 16, 2026, at 3:02 PM, David Hildenbrand (Arm) wrote:
>> On 12/16/26 20:13, Chris Mason wrote:
>>> XFS writes data to the wrong offset or spins a CPU if a task is killed
>>> while its direct write waits for the mmap_lock.
>>>
>>> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
>>> its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
>>> if part of the buffer was already written, the retry may land the rest in the
>>> wrong place (the original file offset).
>>>
>>> The fix used here is to pass on the lock's own error. Today that's
>>> always -EINTR, which GUP already returns elsewhere for a fatal signal.
>>>
>>> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
>>> reports this -EINTR to fanotify, as it already does with GUP's others.
>>>
>>> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
>>> Suggested-by: John Hubbard <jhubbard@nvidia.com>
>>> Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
>>> Signed-off-by: Chris Mason <mason@kernel.org>
>>
>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>
>> I'm trying to figure out how urgent that is for 7.4, as the interaction with the
>> other commits below confuse me.
>>
>> The commit it fixes is 3 years old and you didn't cc stable. That's the
>> confusing bit if this actually belongs with another fix.
>>
>> So how urgent is this?
> 
> Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
> the more common aligned case, and that's a 7.4-rc regression I added.

If it fixes a 7.4 regression, then the fixes tag is incomplete I am afraid.

> 
> I really don't like slipping in changes late, so I personally would wait
> for 7.5. I'll defer to the xfs crew on cc:stable vs trying to put this
> in now.

I can ask Linus to pick this directly, but then the Fixes tag and the commit
message really must describe why this needs to be in 7.4.

The fix itself is trivial. But fixing something 3 year old that nobody cared
about so far is misleading.

-- 
Cheers,

David

