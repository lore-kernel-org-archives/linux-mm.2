Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8DDF606A331
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or9oNrw9
Received: by kanga.kvack.org (Postfix)
	id E8E236B05B2; Mon, 14 Dec 2026 06:10:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65946B05B3; Mon, 14 Dec 2026 06:10:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D54566B05B6; Mon, 14 Dec 2026 06:10:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B030A6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:10:29 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3AB051202F0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:10:29 +0000 (UTC)
X-FDA: 85542320178.02.0EEEAF0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 6C88C100013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:10:27 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=or9oNrw9;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797246627;
	b=4LHw7aur3OBvNT7cCOcjC9FIAg+DEDWwR368d8lTKdn09SksgkFGTwVEGvdnvLGowuWOzq
	sMGjvjGJJSvY/j3UeM/b89ZDUFcfT1G5PPbD2uq48E+ugkzTXRfTbUEvGASTbhLHBse16M
	Tslc8mFxlnAfZDwwVjbaMxBPzaJYCdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797246627;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KmdsPdYSgm7Jg8n0Q2B7Ypkxx4zTbtkR/cM0jqCva9E=;
	b=L4PRlwr9gsU26LoS5cX40tJ0cMSbP3oiWZ7O0eAq9Tj/xaJAlgQeWwvuoY3cSOhZi053d0
	9oJ8epRVk5bXFY70bkGktX+U1kE8NdcXf74OLqA0bUGaPy0cvw4BKGcRbeax+wOsZytjuA
	nNc8w6CK3WYM/SEF6UKYP5f3kOpC9G0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=or9oNrw9;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6F0762109;
	Mon, 14 Dec 2026 11:10:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59CC21F01564;
	Mon, 14 Dec 2026 11:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246626;
	bh=KmdsPdYSgm7Jg8n0Q2B7Ypkxx4zTbtkR/cM0jqCva9E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=or9oNrw9VA31tkRrQuCKbThEW81lArD1ZMVLdJOC00HenYJCq/SHAwmLvXak9LRA4
	 UoUhquSD79NUdbiDmIRXCufBRAjGcjb56R2uaPfVklYxCEped5w1TaAMuspsq8ABI8
	 g/sZBackgpFUsjARiBgBHt545rG50lMgkqjqCL1/glG2ew7Wj240YEmfVr6GXyUp7l
	 2PdWfX3oVg7PyObMO1gqdGJpslG90KL4ba1hH/2VMDhJTbqNHorBmuD9SauJrLk3rz
	 DcXi7IC3vLRb4HXiVJmie+m/BQJF/2bzmnSIJz+xI04CDOjPaqih6a1KRP/Pq5/l2f
	 VTbo6QS0FuLPA==
Message-ID: <8fe9dad3-5473-435c-8f9c-62415e4251a2@kernel.org>
Date: Mon, 14 Dec 2026 12:10:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] page allocator changes for 7.5
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>
References: <e3ea44ff-6e4f-4ccc-a3e8-79e4f2a6315d@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <e3ea44ff-6e4f-4ccc-a3e8-79e4f2a6315d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6C88C100013
X-Rspam-User:
X-Stat-Signature: en1mtchpxroiw1mqocetiakhfog39ohe
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797246627-472744
X-HE-Meta: U2FsdGVkX183+OY3/UExCnmP2mozDprZFgk8NU/15ACWKfelQ64WpibIzgsdhys08z3YCezbfUx3h4sdtTf9JwN4ve0iAuyt4jwvZsurX9wCsxkKcqc+FuG0VJmYrSQsuPvkFpyXVhjpCRrLSr54xgiM8S4rlORoeOKAt12CM1HB4vHsPXWLwKKEU6uB022v1vUtrbh0KYOngHA2XIQAwqG9aC7U+mdChVmyiinU2L4AiJxpP/yps0NeCqGsvS2Nl5uGJEvitO1NR0/AAJIVHHrrpFjxMt8tP7bSaMbEc7pSyHAKUHqe4e4fZLJtIMh1MpuIIqc9WrblEjciaJVyH9o/sR8tm5b+V8a7oQ/Wlo6+/3oLyreQUx1oD+aUL/MMAkE9HsF8pFSiq6cwPrNh6ecpHV3Z4ZOxbORwDvYkGI+0IplnbL9Nzq/1edxtQnMVoXmdPNj3k/vRTXhNtPokN/etw0E/uviVKYaM7MLwKw8bn9LrHAaPClk8ADLant3v4pWSEL5yd3APBdm/zKK/slzVTUadF5ygLKG0yB3uZF+6QlwOQGdU5gsXQRrln1SBTaGbRNS93dfaNEMyP3N9VofT5WE/zBD9P2KXJOidwWq/HYbzTMLCngzY7XgbCis844PosDyfej84yy6pKmm+FPn+A1gC8EckJ2NIPnrpktVrP7Jou9xc6CY9W+/ZIE6vgA3lE9Ur9gxhwK6BbEreEo9nInuGl2fntwJ6it4bnNFX6IL2yV+CUO/41EZzoeUvM7kA0Yw6NiZztR5jV/Eypo9uyjfulKFsM1TOQSbo+FHsF1yoh3AhTV+x60cRGhssffD8GCNEgUuo2yt7TYwxaFFoN3rU3eeun8q0zKzYUXaHy2S4VNvV11cziweZV3QPxm4mFOq3FQmG/F1iSWadoclavQA8NbVvSxPrwNuhB7DWBcvJSLxMXt7dgI4Sqwx8sy04WiGUdBrVOHJ8Kls
 mJ1OiVh7
 TuhAT6jy8xItGexWwTiwCfozSXEu65sYBwtY3oLGccHQs/LVuj0RAf5FN0oLhDkDRE+r3h4dqfY7/tymtK6ZWO+GbZFyoTyvROxq2NFoGUJLoxyms3sdwS2sVzKL6hzqyUlB25n3xdHCH737bGF2YAU+s+7K+vfo1baVtTlr6lZfUCNQ8hy+7KiX/mYLfpO3II6BVE1PQHXogToyQOcKuAIi9Cq3QvIvQPUAvS2NalgRVPC6zOEsP+oCay7vyDMDSu1NVNp8XCJL7x015jeHK/yUiRNofeqgUJkEgpiod/0TmnK/zs0oUnTwZZNPo1Ov0GxklQNp9TcZCO6PpdTu1wTA7dZWGvg0Tjo89qrRyeeLVoAMKw95DQ42K4449FDdz78CpJces3CxxHJtTAsLOgpRpAPwhWG7Z7xbwo9rZHZtFU3qs5Jn2navF1urDfPSvXr5RPQXDMSbCxuyMXwI7B8HAn4xa13/OsT0lN0G6rZa/+nevoLsrIseK1ExTwaJ4T+jZRQiHm90lqcbeCce6K9HIjjy+u3QEOsc8QRgqmZfea5M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 19:37, Vlastimil Babka (SUSE) wrote:
> Hi David,
> 
> please pull the latest page allocator updates from:

Pulled, thanks :)

> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git tags/page_alloc-for-7.5
> 
> Due to the firefighting mode, there are no new features, only fixes, with
> some functional improvements to existing features (defrag_mode). The more
> notable ones are summarized below.


Ack, thanks!


-- 
Cheers,

David

