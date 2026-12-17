Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48794606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAHStolk
Received: by kanga.kvack.org (Postfix)
	id 67AE66B05D1; Thu, 17 Dec 2026 02:56:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6510B6B05D2; Thu, 17 Dec 2026 02:56:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53FFF6B05D3; Thu, 17 Dec 2026 02:56:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 31AD96B05D1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:56:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C4B03A020B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:56:34 +0000 (UTC)
X-FDA: 85552717908.10.F34D5D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 133CF1C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:56:32 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UAHStolk;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797494193;
	b=CujpZmBEHphUkfSQFeFwK2G7ooPP8Io/WVrylulKbgMVzOr2f3wUyuY1J6QxdFnG/ycLvc
	HPPGhj/qMJ8Cf13ciHPGBlU1JCBB5XJWpj0FlvF+BNRuHVf3YQ4OJDfQ5KxLQPAKRQyZr4
	90h501f7Mw6RMjOU3o8GxmrgkeQwz48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797494193;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iitTcjYIo5gUtY/Z+CRgqwp85rv1O8altZKJhBa/dz4=;
	b=SYAWqD6x3ekRiUrqt3xv57mrp+cWPyZShacp8o+V3EE1DJ/vmiJ2Z21RQ3GIMDYpzlN5xo
	GbrsKK+VMqfkXA9y9wnf/Vb6pyfXgJJDH7K7DZ+hvrBlKmiRSjSGjNYiansYXkCm+ZLjV8
	eJUef8a8tE5gEcOqbvDccHKbOv6RTt8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UAHStolk;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93A5E60CD0;
	Thu, 17 Dec 2026 07:56:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C661F01564;
	Thu, 17 Dec 2026 07:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494192;
	bh=iitTcjYIo5gUtY/Z+CRgqwp85rv1O8altZKJhBa/dz4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UAHStolkSAkK+omBqrOxeRk0TnqwwlZkuc2wp2o7rQQQ6ykDe5cfu3Q3EBSNVJwyX
	 iY3QsQtisyP8gaS5ivkxPxYfgdrCRnq0OdqjkH8cyKQ0UHa8dJ67wC0CaIlsaXPME0
	 MiQGgXFzPswXrNYWLht209zGFbQk82Hm/cEP4GgJtAFOuJidiA8ZVv0NPhuz/IILYX
	 VOQcYODBENt/lY/8Klg16TSO8Ve31zXbTKspZ0zr0RkQjsV1iAoDKoH+8U3J9Lmqkz
	 vlsMx9Z5EgIJvoGOB+QzNw2aXO610JLxrBwDiUBKLJsaMi7Dg5CV9bXU3rYYGWd/cv
	 jvR/AuqX+wc0A==
Message-ID: <646e385f-d519-4288-bcad-5b7129b0a45c@kernel.org>
Date: Thu, 17 Dec 2026 08:56:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 133CF1C0004
X-Stat-Signature: yw9xkk73p99sjktesehs8eca8pi5xor5
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797494192-822158
X-HE-Meta: U2FsdGVkX1/U+MfyhsuSo8FYoCEp2xCIqVc9UemUodBrrrv5JLj9v5KjWN4a6NKqcSJ40caKinzILozRvPiMzo0TsMG9wZmxFJ7Us9Xv9njBoB/yItcsiA3LO+fPJezJ5kAucIZLLh/TIwfJwN9JGXzBf4Qg9FGa4IezOnGniLti+sKdpWM3h7rHPigNy3QndUlTJCj9Jj9TxoldPnXdver417/WkOu9Kp7WJi9J+LSAGiEIFyqBNfJDgUq9g6hYJugFT5J4sKJ+iFRLVbmZGOGzfBLDizdnGoLGBnqpCIUjmLGoa3RoTu+DyCQ3RoBUTCSVecmgWiEMkpkO0LKM3aPdgH6Z9Uk1A10cbN7fXw2u8mSL5cMWeazvaRp9FDShZwGxu8AMN9pamAfJp83aMuMnLPPp6zVyiGYm3iKl//UTaEG6PcSa9wPSUrCC7mFbVWLdqIfuBQJlS8w+8ALwXDSJQHy0AHz2yvw4PSVRwFuyxFBFQu38WSIJWz6ZbUck6hfI0deTsE993DndRrwrjGj7Z4ej9oIA6aiXDVk2sPAdGYaUil7ZXHm0PE/Kei34PI2ZAkvroadAg57/E//3VKOJ03NFUDXbr5AC62jshBZUtcf/Bq1SPV+nWZk5YLB418kLr6zmyXDp6CBvgnV7q686/QXypnxG+7K3h/G8YUIOGDR+906L2zrPiGNWsNK2pqjNluS7bQ66CudGNJH6vbtT5BFCy2SkwGyYvFkHqLec+Mf+XD1oWpi98Jc02ie4qjygI1IHbe9fbS12nJc3QPan+B+z5+lMIyjj+kwngSnpWkL6gX5TREuA9Kvsbg5cQ2jjHraYqoqJJNbzGOD/MjyU8fLnj/6HHehd6UcS7zMj/xXI7uMH+rAXy90Q9c57sjIwVaFWeLR8JWfziQ8Kq8/vAsxi700KjbR6rGAm4zVgUP4jp+fJPTkJ4crC9QCl6hflc9diSlsaOeagDLC
 1Bw4GhOm
 gWtJK6XQ5rxJDmVTgwhn3zhGMzXJuPGhFKaij26wql8b7FXvy+vqqFraNhpn11HCwIC5rxxzQFYNsyxprofYL/3cFPlexeagF9g5HBBh7peShNvppii09SrSSQURjWSvH1lzHU3AOFNZqEhDT4iplg8qG+z5IFjUvSIZXUS7nY9TvSEe8IuYlypPB6R0PdOaqnYjPjgS8GrrcEyrU/qSLTMrSZUMJz8bxMRtgqajnhrm46oBF9ebsV6yd95DoZDT4eixQCps0Q02RSqDPd4t6vIdZ3ec9Kv4mA5G1qGSGIHf92cXgrxkTdolUv+jo3wDjQbx1Q9opoYVNwBMUSn+v9r4KcaIrcfN3zcXsvFBQxhWd+ZE5j5Fz7RHYN+5lDXwidnNhmW8+7yBfjfAjs0GX/A23dgIDUEXP6IsZpgQsEPZh9SA+UIN5ofwUEnqfF8PhpCaz3+fccVEIIyiK74s07sTy78UR2Wo1u0eyyjTV19cOXq6Pwi8OJ5SHxJIl7683O3zwtG6413SWrXP+mviDOTumyeImnR3Zwf4jgKv9Kl0N2jYtOfWCMvdvxcXGUbe/9kfAf4pKIT5D7MbgBCvHe60viTBv+tvZYURjf9KxLa5s3jRh6nLFLouk40QGBxaB0Vnn8n47cRPTCQI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 08:04, Andrew Morton wrote:
> On Wed, 16 Dec 2026 21:03:00 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> here is another set of fixes for core MM that I will pick up once
>> ready. Nothing really urgent, mostly just low-priority things we should
>> be fixing.
>>
>> Primarily fixes for AI-reported issues, with some fixes found while
>> redoing some of them properly. I include 3 patches that I rather consider
>> improvements than real fixes.
>>
>> There are some nasty migrate_device issues, but they either need OOT
>> drivers or are harder to trigger with selected devices:
>>
>> - "mm/migrate_device: don't block on folio locks when splitting"
>> - "mm/migrate_device: split PMD migration entries of all processes"
>>
>> And some nasty GUP corner cases:
>>
>> - "mm/gup: don't follow special PMDs and PUDs"
>> - "mm/gup: fail memfd_pin_folios() if folios overlap"
>>
>> I did a bunch of testing (selftests, some targeted reproducers/tests).
>> More testing is always appreciated.
> 
> I fed the whole series to testbot.  Seven hours, oh my tokens.

Thanks.

> 
> Rock solid.  22 of 28 bugs were reproduced and confirmed fixed.  No
> functional regressions detected, no performance regressions measured. 
> And it was just brutal - check the first couple of paras of the below
> report.  Please add
> 
> 	Tested-by: Andrew Morton <akpm@linux-foundation.org>
> 	  Link: <this email>

Will do.

I release Sashiko review for fun and giggles.

> 
> to all 28.
> 
> As usual it found a bunch of unrelated, pre-existing bugs along the
> way:
> 
> - mm/kasan/init.c: zero_p4d_populate(), zero_pud_populate() and
>   kasan_populate_early_shadow() drop -ENOMEM from the level below, so
>   kasan_add_zero_shadow() returns 0 and memremap_pages() proceeds with
>   no shadow for part of the range.
> - debugfs split_huge_pages with new_order=1 on anon THP hits
>   VM_WARN_ONCE "Tried to split an unsplittable folio".
> - lib/test_hmm.c: two lockdep splats, from memremap_pages() called
>   under mmap_lock and devmem_lock in dmirror_allocate_chunk().
> - KSM, max_page_sharing=2: a migrated two-mapping KSM folio ended up
>   with three mappings.

Yeah, all looks like priority < 0 stuff.

-- 
Cheers,

David

