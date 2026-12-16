Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EFE5606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0AdSwoJ
Received: by kanga.kvack.org (Postfix)
	id B7F946B05E3; Wed, 16 Dec 2026 15:02:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B57716B05E4; Wed, 16 Dec 2026 15:02:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A6CF76B05E5; Wed, 16 Dec 2026 15:02:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7FF556B05E3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:02:47 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 13B3FA86C2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:02:47 +0000 (UTC)
X-FDA: 85550919174.18.EC9A36E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2E0C61A0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:02:45 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d0AdSwoJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451365;
	b=rwbDemNyxpUnN+mFDdr2rq3DplKknyL69jyJ+oH1uPt/2hGh6u4RMabYAl36vEwaH0GltA
	l6e26aWpMi6d09UAnn/lkthZQ1uSAQwTl074nxxm+UxOjJZAIkXrVnJvwZ+pXjo20JlgCQ
	G6rJ605jfB3T0u3XQb7RG+2ydSAhmfY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451365;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DZgkYfWoqJLbEH47sVmwuJloClDjiQ/A2hakwo7Jd0A=;
	b=Vd1t0TVlGugY4Kv3+4BXWg/A2J/uEt4Tt+Cm8HcX27F/h/XP1Nj/SzSRkijsfHV2cTVpkA
	48UJF/MGjuFuhRIg/snz9xVm2U+Tji26oZ6Zu0E1MRZs+jYkko6iQEmANgXAJfiPhQvLxd
	6arEcR/al94qfubSt6pRjX6efVfgEnE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d0AdSwoJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65FE940436;
	Wed, 16 Dec 2026 20:02:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732831F00936;
	Wed, 16 Dec 2026 20:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451364;
	bh=DZgkYfWoqJLbEH47sVmwuJloClDjiQ/A2hakwo7Jd0A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=d0AdSwoJjjS3hoAjKnZF0shLXTiW/iF64Gl22Sxvs0hru1Kyb7Z2bshqu8py26w++
	 OTfYZqJx1dil85BlrVhLzhkbpFdkWlrhf29bp2kzP1bn4yBmsux9WnDMg+6cCOKN8i
	 9MWnt4oHSBq5J9YVudu2lRpIGKbdWPmrLuHN9n9c3FzXG5bbN6m5dGByk/bO2Q0MHT
	 DVd+XtFQp9Bi6Wx2uld7R7jFP9RAvVvrfnQDkstMpVQIdVUMUuBg2jBlPXy8jQ/pzu
	 P37JuZbjy9PvKw+WaD7jPSqOb+SoFI8nq5fwAFFXKwhKCzQoe04exxEdDj89mRG0qJ
	 euv/ls4RecKkQ==
Message-ID: <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
Date: Wed, 16 Dec 2026 21:02:38 +0100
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216185153.1391-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: eo1xmhtya76fe5daoipxcc1gbduyg4bs
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2E0C61A0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797451365-615336
X-HE-Meta: U2FsdGVkX1+mcCHdIo2gPV59o98PJreNZne3fwVkPlPzFJUtB7mJhtjeR0hChVtrnGk7VghPc3eSMy75CR4Y8NBNeMA4uEIsz7ZABRMwFm+FJmyCPb4Lftq4vYlmLuXMYeggV9x37EPPMXrUNs/HjMZC7nRcjkOgSVTSJNzHpfZT97iYOuYDPWnC+uUAjGu0DbPpu3SI8WxIE98EvQl+HvZZCrpwxl/DqD1pDlqZEt5FXbl4/tRudU82bMRZ6WjuiiC1pH6YgEPx8DzE+Nksq7iIES8ZqMNXRtD95PQRGM9ss4v+0eEJVeNi/aFZ6sseRzVsD1FjI+0WDcIgkEfwofJ2Z4QDjU17gZ8rFwC7aE5AFZwzKG2Ynd0Azp0UQTMIhLKsoWY7dyRoDI3SEWnxJ+usAnR5ydbntP8fvc7u7ePrc7YnT9VMtNLmPDOO2NYmvSElkrkl20he0/xs3jakbRHxU4SAiNaLCO6gjdnMxgenqDAUGF0zIafIMXx4SCxb1ZPpwwD2OtrxRMMY7Cpu6pbMpSR4U8yChulpTyfjICljsuxg1E33Xssw+ORF6960vLrKi8WY3Zp2EJ8DytFKEiTd13sP79KujhHZCZ0TPG70KxLO8IV4Zpzd3VWBkUzyjYb1ieObblxImwCHjFo/g5ypA1bG5/uZ7NMUq205JhTVOkRnUDc0WJ5mDTTidLKBniDz9hX2Sx67DLvTzwwxcS5s31Iq8PCWRO5gW74Rv3kRwnlkXiXaT0oG0bgaN2WuCegADtJlEFJ+o0aPrmC7Iky5rlo8ASsvQ2k0xbYUkyYaC8d5hQp69HhkTJL1fLwlHhTkriwtAZzvSdBAoRqQH9tCY9ghyaNkHy+Dey19DdjqIYw1rRsM6iyc0garvJon72BcpTZm42KEsJZODT8MeMNcKkGOQhtXw9AnnoC3x21+Upm8vNU4EZwTvJlKPtM8Asaz3yR4YpWEfjM05vd
 VBecgvUO
 OFUBjT0IyeMgqBOvGu0weUMV5+TBWfk8X907edCTAVSWboVoGjYASQfOvvWS55iSmWAhULYjK3YkyPcbfD2FwuFBwLJjVTgwTy/ULHIDVUJgAoZ1xWm8j5Ko5aUHJEfkz4ey9wqu2gjCfI5L6CoXUhhDlNYS2Ahzf4VIO8xhtakoW+ZZyRBSVJjTaEd+mq3gSqPqlPYedcKAx1tYBp3fNs6W6OFtIGRMybS8ziJJqikXvXtkp2YfFsxvnkKyw525EisLjJT+yIPIIcjJUAcKNmEp2GqaK/1Ee8kpzNw7z5Pqnoww6aJlI8el76qOMmEIZ8quj4dPYcMERokmFARYN+9H9UhoTwEL88UHNB+3vsMyuoEtQj6ygk5K7Sr49p4U3UR8yg133Mdm2l9PcPraQxQ3YhcsoRspw/kUB79jr2zP8HCmEVWKHklJ6oxteez7ponjJ+2FN5sMchRByDf9ldvVQfimqtFkFMBWO5BGYJFZOyfKw+gkRxtzeK5OnzuT4FMEAmnO0hhUdsvOI2ywQmY6I3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 20:13, Chris Mason wrote:
> XFS writes data to the wrong offset or spins a CPU if a task is killed
> while its direct write waits for the mmap_lock.
> 
> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
> its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
> if part of the buffer was already written, the retry may land the rest in the
> wrong place (the original file offset).
> 
> The fix used here is to pass on the lock's own error. Today that's
> always -EINTR, which GUP already returns elsewhere for a fatal signal.
> 
> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
> reports this -EINTR to fanotify, as it already does with GUP's others.
> 
> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
> Suggested-by: John Hubbard <jhubbard@nvidia.com>
> Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I'm trying to figure out how urgent that is for 7.4, as the interaction with the
other commits below confuse me.

The commit it fixes is 3 years old and you didn't cc stable. That's the
confusing bit if this actually belongs with another fix.

So how urgent is this?

-- 
Cheers,

David

