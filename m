Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6585E606A338
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD6/x7nP
Received: by kanga.kvack.org (Postfix)
	id 221906B05B2; Tue, 15 Dec 2026 14:26:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D2AC6B05BB; Tue, 15 Dec 2026 14:26:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C0C66B05C2; Tue, 15 Dec 2026 14:26:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E9406B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:26:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EC32E1A0B9B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:26:15 +0000 (UTC)
X-FDA: 85547198310.23.1B11C54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2F8D34000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:26:14 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FD6/x7nP";
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362774;
	b=uBIPg9OmwYGW4tf8cZjrTI55+fJ4NWZCWOSt0jkld07WLhfYNA2+gIQbkhG+XwzXf40Imu
	bbGArSbz/u9Z+3IRm5Hizs0jvTFQHX4YYg6eKxftShcoxE8lz3hWCAncT0k+ELoK2o6FI3
	WfkLY/gbHQtEWNbymtXSsWte2+Q5E34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fW23JPgov4VFjPPMQTA8+G1McmI8MysYTmy2LOjJfBA=;
	b=J5T31JOLcnhwzFcmKHGus3tx9zEJBk2tGd6L7e28L/pcVpDgfefEIFQr2uc3ds2ECf4sDW
	IfYQBk/0kqaUZtY3zF+n/o96vXW0bSoJ3opHMmgi6tdnoTOsnf1nXUXSMjITG60Gtrxbbb
	vgr4JIColqVWtT9ym9cA4yfAY9zkx7Y=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FD6/x7nP";
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A373561D12;
	Tue, 15 Dec 2026 19:26:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F43A1F00936;
	Tue, 15 Dec 2026 19:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362773;
	bh=fW23JPgov4VFjPPMQTA8+G1McmI8MysYTmy2LOjJfBA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FD6/x7nPgOCZ5dfvUkj1WBwSyd7GEYFFjoAmzfywQP+5+ire3Zh9fye6huVx7KotM
	 8OUVY5DCcqVk297slMpA0P2rbaUY5/LskXWTmM91S3BLRrQt7Tnan8mVHsyT0fn783
	 4mkfI3f+xxPVkZ/ezm+eQnW8wk09XJ1Yju16aZMR/mRrMFeSjQvaWyWI4gQMFAKGIj
	 1G/rDwgVlxG5Iq6bfvUlP1BHA+jFrDmSvthBWkIUQ1DmTzeLygTP65GlgKMyeuAFu0
	 vfgMUTCLIOZdX1lDfnnMINY4AkxN/Kp89Yw4loHGOrIX4z+wyE5CRpQIexslnuhmK+
	 RQLVbmJR1dOOg==
Message-ID: <6f21eadb-9045-4244-b2ea-ae0c80d1aa13@kernel.org>
Date: Tue, 15 Dec 2026 20:26:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
 <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
 <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <gzcfimt57nzzdtqioyfdt6vf55morusb7eigbb4bdrmv7qxn7r@xntezyvvhwns>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2F8D34000A
X-Rspam-User:
X-Stat-Signature: r68fwrg3kxi3x9pw1tun7j3qcysnu8cf
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797362774-89829
X-HE-Meta: U2FsdGVkX1+u92FLlDfNt28eUlFKbO6gnhlWJhPczN7DxGcpvxXWS46rQliHPyYo+GSfTyCCs+sgcAhrZSdIKTyKRY6zE1wfT6R9Uy/FAMLSXJjL5ARIG+k5N7aHSd5bUEtwzNB0z0INr0BBL4UgAv13LDYlHMbuAndmn333t70uppNx6GpkjdkirAnfFuKYoVSJlUOWJVFEGh6GDoJVZW+eDBEiR1Shb/lKQc6RSiEBAADUFRUwdaaEyh9bsp03ujSzImnnPEJKJtRlP4LzTVYjYjcxDej5fF6wG5QznOS6szHCAW10pwIdQIgl+UZHvU1Fvr+wea0AEBHSSzHlYBftaeNQEn5nt2kpGrGFhgADkT5/ayH2dr+/y7UvGXS4Bs/NjqifdMYOXfHEfQYeUGOFWIMeheuJjKTepKPVYQgdaG3CFLFBhvPj674mFOCFVqZxIcbvGYD18mmT7vaCThFCz4UuxkS4qrN0O7FO4duV1VdzCzPucXHFdC8I6zbYJAkgcPkQG9j5LHb1YUy8tpc4qJpWAcYQ8i4tRWyk5do3OwhY1iC/wYdBmqzdQQSdhLQW4WoCRieJb694PiBranBgtjBPKNYpRF/xs6TGNjWNDDu3FqYEFlp0xvFv1NQV+nhNr3XIPQKPIRTeZvHXDiUizVjd5yrcn9ghUBVZbzoW/mj+6hyhXqPTc7aDfMuYw86MuIMdjQ9ub8fKCPrHKhibSjmNjFG8JZ/YO3GiH/BqAvG43Ew0d6B8waDTE5yiM7OCyFI05+hOMUP2uSO4txPKHlTCzqC7sJdJ7EQuOhOcYiSAqLxBDxmXcEUrbzTgl6grUk/GA4nUE/YR0L95ZwnDg5RSN4Cefs8VlJeE5SgJE/5OOx+6UuK/EpaQzdt0mWMTi6o6hbG5sUgN1QEg5vCR2uMsdigYkgcYmuGTrzJen2a+3hgABQF1qsnNQzUNN9va8QWnFZ4tZ7RK/Pc
 qkw5F+Wp
 BlKjjLIQh6E7OUX8odUNNmj2+gFmH1g/rLIeexWDvm1EHeEXLg+56gMnYAnXb7R2ZCWBDZ7SKvW/f6m2g2nC042MF8/UfzcKZ3pSzWyBvzdVcjih8HciOAsx+j9vjLlB2AC39l9sDDHpQmAMUOvCIePcKlSgHqO8YAgetZX9Bo++7VZ5kwdKlDiR9ayH6okeEBDfqa2jqMgpC7EG3LOY93GWKaKqA1X3d46/Dl8F2cT17Oj9W/5HroqUqud7kBeeKL/XNT5Q+xTMnUBKBGEBnWqQVTeYdKrHQQ5OrtJgOfDpfmz5hWH6PISf0mmU56I7ZJMJpHXzqKx7w1UBP0mOovoAnqvWjWlSczhXHt7mjuiHApV8jxwABxQr6k8LESd6Ril3/tvrH7i6wxwzCla5S6w02dAy1ewFxeGXxNXWvtQcbZ+nIRleBAvhtAlOinao9/R6ffKH0Mw2gBbPCx2XkhKdM+1i1x6gh5sTEBHJ1X9DGGlMZZpCmXKf+xXU4Y7E9uKww
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 13:50, Linu Cherian wrote:
> On Tue, Dec 15, 2026 at 01:08:48PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/15/26 07:56, Linu Cherian wrote:
>>> A file fault racing with an invalidate would normally find the
>>> folio in page cache. But then, an overlapping invalidate could
>>> remove the now-unmapped folio from the page cache while the
>>> first invalidation's TLB flush is still pending. A fault can then
>>> install a new folio before the pending TLB flush gets completed.
>>
>> Isn't this the problem I reported in my series?
>>
>> https://lore.kernel.org/r/20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org
> 
> Yes, it's the same issue.  I missed it. Thanks for pointing out.
> 
>>
>> "
>> Remaining Problem
>> -----------------
>>
>> There is one remaining known problem that is not handled by this
>> series:
>>
>> Zapping (e.g., unmap_mapping_range()) removes the rmap of clean
>> page-cache folios before performing the deferred TLB flush. If the
>> mapcount drops to 0, a concurrent invalidation (e.g.,
>> invalidate_inode_pages2_range()) will skip the unmapped folio and can
>> remove it from the page-cache before the pending TLB flush.
>>
>> A page fault (except a CoW fault, see patch #1) can then map a new folio,
>> or write() can modify it, while other CPUs still read the old folio through
>> stale TLB entries.
>>
>> I think that this is low priority: it requires two concurrent invalidations
>> of the same file range while another process has the file mapped, and CPUs
>> can only read stale data until the zapper flushes the TLB; writes are never
>> lost.
>>
>> It could maybe be fixed in the invalidation code? unmap_mapping_*() holds
>> the i_mmap_rwsem in read mode until it flushed the TLB, so
>> folio_unmap_invalidate() could briefly take it in write mode iff the folio
>> has unexpected references. But dropbehind (RWF_DONTCACHE) invalidates
>> folios on writeback completion while holding an additional reference, where
>> we must not sleep on the i_mmap_rwsem, so that would need some care.
>>
>> Something for the future :)
>> "
>>
>> I don't want us to flush in random hot paths simply because of some corner case
>> thing that never happens in practice.
>>
>> There must be a better way than this.
> 
> Ack.

In particular the write() case I spelled out needs to be covered by a proper
fix. The real problem seems to be the invalidate_inode_pages2_range() skipping
and not waiting for the flushes I think, but that's a harder nut to crack :(

-- 
Cheers,

David

