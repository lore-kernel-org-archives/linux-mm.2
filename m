Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34E91606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCJerc/R
Received: by kanga.kvack.org (Postfix)
	id 51F9F6B05E5; Tue,  1 Dec 2026 16:03:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F7586B05F6; Tue,  1 Dec 2026 16:03:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E62A6B061B; Tue,  1 Dec 2026 16:03:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B6CA96B05E5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:03:27 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 365901A0F42
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:03:26 +0000 (UTC)
X-FDA: 85496640012.14.A76DD32
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6B732100004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:03:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RCJerc/R";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796159004;
	b=O/UG4CDPsTeuiyz67lgL6zA513/RPPeOFgsn7nOEf2rkIA7rMMO4pJ8S3Je64UirXNamIb
	XjfZgVO4wsNXV5hNelo1f8spGYX0b2Dld02l2BQh6rhHNLSpZANBCGE34wHsOPnGtB1Hna
	K225y/ShFOM3wQ5hzswm6S5PUTiAJFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796159004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=whzTw7k9bev5xqj69HynQrByaNh6k2X9amvTnW4Iz20=;
	b=JePZYlz1X5hN/MiY2VjB6Ksq225KAdfel0RUL+uvi3/C/bHIjOWR4QawB2Ohfr1X/pscBA
	bUTVK1HEua1sD2h9TaImLw2Hr2pCjAcZ3M8F5dgF0jlkYW9HQFShGYVrsmbzvx74gmNZnq
	fPS8RnYkIEZrg9QDN8X9uiAKp4IrN1A=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RCJerc/R";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81E0662470;
	Tue,  1 Dec 2026 21:03:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6951F00893;
	Tue,  1 Dec 2026 21:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159003;
	bh=whzTw7k9bev5xqj69HynQrByaNh6k2X9amvTnW4Iz20=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RCJerc/RnKBksM8mDSqdH7xXC45ZDKQtZA/4g9VDv64UAc4RtKPzY4alw6OMvhIAS
	 PpY9qL0KtP1nJWdhYl63w5udYJidonKf6S0EiUS4jSn1c36Pf0QRZjl1zxm5RtkEnG
	 21BJVk+AGq8vjFQxHKJCx92EPnLpompUYGubaGKhOvg0V2kDWNaN4s6UAe/2bmLpQU
	 5zLmfDyulGgag5bDBnY01jzqJfRBC9KpH+WkCQS6bfO25rpggD5Acx7SPs7xC9Hpsy
	 xkSv3Equ/i/ReGod4XnjLy2iGwJnYc4zACvfuhLs0wP+qWgIGroVimGXEHQvYQQ5km
	 xi33lSAZ8o7Yg==
Message-ID: <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
Date: Tue, 1 Dec 2026 22:03:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: Suren Baghdasaryan <surenb@google.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie
 <airlied@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Mel Gorman <mel@csn.ul.ie>, Dave McCracken <dave.mccracken@oracle.com>,
 Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>,
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>,
 James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Wanpeng Li
 <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>,
 Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>,
 Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>,
 Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>,
 KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>,
 "Kirill A. Shutemov" <kirill@shutemov.name>,
 Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin
 <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>,
 linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org>
 <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
 <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: iubsme7t1zhn61ggcxroqqfecrrju184
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 6B732100004
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796159004-691519
X-HE-Meta: U2FsdGVkX19en3oFWtx5HDeR49tMc8eSXK1BmA1uRthiBFiioHMIKNKNFfzEmdo+Yt7oZ/wyWoKuTKksXLtV3OlOsoeSJ5cdVsnhNufxVujvvh2IDVuGAkiCyVk/+gXlnhbrnZzsC/qOLdGNwq9jToQJjFyIYsLkSTw0RgOJoQWc6mKeuOtKyIuVB3EfI8VdyEdPhR7GAlUjFr977aXOMCmUb/mXigquJVB+RESjttMF7+16D2nzjUqR6ujNmMoa6+QAuV6QRZtQJ5nMNMH3v7guJ1R/IuEPbSBAX1SmJ0VYVzv0ksRlAYlqFS2R4c96N1Cx5gVHUHGHugbu8gyMKE25V76WPn0DF/oUnMe8DFX5naBfxW1N6xpHKkMauvakfZzZhKPn8ttJhHYi734vUGh/CTNhGpKt0cejWxTGVg7uJDfEAOIN8HcsprHMsB3ACUt+CPQrTFbSx1XEg+ahOyAKstFCuSJiVS3iwR9TGXVuQuKivqrhDFoBXlki25+pgtIpcxhLXhk/zmFtE5YRF+IdYpk4q4okHx5c9YXmuE4T1OQH6o0f/TXjvwqQD1BTmMr0mTIYLxbSs7ypNSJ+PKHI1c9H4Y3YGbcwrUKnfvoLCAvitqTWlvInkVEEAAxBggK4OU2XoYsJ60EuAbmlsF01RYl4uQHSW0jHLh8UlKDMBJ/FxiU6XM63ZMqAQ5Y7lOOufyCUag0m3l1iaJLB06Di5vEGZWaIktcQDaoe90bPn72V4sgGNr5FsrQkwVGkvgv3LFHDobigIzIHYRIRGpkWBRmaKp0Ow1GIViAHZRvYxQ8txO45qTYiWtaMZQkdG8mpMJC4eHaFdOqlvY7xzsX47Ogjbe1fHYMksJnoNd7bEXB3BZwRagCkG9n8KFgPAjwBPVdT9B2F2Tn5ELakj17QPNZUqb/XPQBYhkQjjOirH+iQ5bNFc0LzD+d3IrLhORpG2drIGPOiR4AeC9M
 ZIUyd7hw
 8/Hf440+ZdRoaL6GBlLIhoXfRmu6f+JLhpkV6aKaOULB4OTs3TfdN57CcVTSPvvSNJxGqkhkUUHOeWfDNKb5AaRbU1xQkX5N91Esw+lD0goMoFvf3jOYNQ6htAVYZGjjIG+3j0IUwoMd2lMgaV5TPOxNvuOAr4b95O40uhCARaPPTSJLlrLoeWWKADXzZWMI+OnbQ7j+je4zNgg9WXTyuY0qQbJds1zgrYqKe5Fb+bl/+0grhPeO0qtu45hI+QYgZUJ0hMV0Bs9DiTv3XmJcPV/T5eHTEcVcvXXOXR/yD3MYYukBscTQ3K33MQ1vqLIx4Ift34SNDdod3CDbyifiSXKfWg6D1f9r1kTp3IzV+0Y9t8teCMd1aDLV8C56yyXFWIBXBPpAaPBMIxjX9r4ll0D6qnInmt0cejMN4Eu1Ob0Cy009GxTIxe7ZfZEQsSYGf1EMABsXzL5+JecRUIUcnRBteyT7UQXcK1MQls0TQhfQkwPxMz08obWBsorIejzwYcx+TTX7S+f6HcUc2f4gShDdjoPPERVeJXOY6nubtIrsy6fSqbLl5Dn7tzhK+ro6AzG6ottGLl8qmFgTEOo/W4Eb4Rft1iDa2Kg8z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 22:01, Suren Baghdasaryan wrote:
> On Tue, Dec 1, 2026 at 12:24 PM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>>
>> Hi,
>>
>> thanks for the review!
>>
>>>
>>> Right, it does not block on contention, it is designed to be used in a
>>> fastpath with a fallback that would block.
>>
>> Right ... which is similar to what the hugetlb scenario wants. trylock, if it
>> fails give up.
>>
>> Just like giving up when trylocking the mmap lock fails.
>>
>>>
>>>
>>> Completely agree.
>>> This patch does not introduce a new trylock functionality. It just
>>> exposes an internal function, namely vma_start_read() to the outside
>>> world.
>>
>> I disagree. It exposes a reasonable function for a reasonable use case: try
>> grabbing the VMA lock while it is guaranteed to not go away (munmap etc
>> impossible). Just like trylocking the mmap lock.
> 
> Ok, you have a point. However, the way it's implemented here isn't
> what I would call robust.
> 
>>
>> BUT I agree that making this available to other users that might just abuse it
>> is not good, and the use case is likely not important enough to optimize for
>> this at this point.
>>
>> I'm sure we'll hear about this again if it affects real workloads and I'll let
>> all of you figure out a better solution then :P
> 
> Perhaps knowing how the VMA is guaranteed to remain alive in a
> specific case would reveal a better API.

It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
sharing that the VMA can't go away.

That's very very special :(

-- 
Cheers,

David

