Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52335606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 07:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=usmwVoPn
Received: by kanga.kvack.org (Postfix)
	id 486B66B05B6; Tue, 22 Dec 2026 02:12:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 437DB6B05B7; Tue, 22 Dec 2026 02:12:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 326996B05B8; Tue, 22 Dec 2026 02:12:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 089616B05B6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:12:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E896F805DB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:12:54 +0000 (UTC)
X-FDA: 85570751868.29.940D86E
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf26.hostedemail.com (Postfix) with ESMTP id DF331140008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:12:50 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=usmwVoPn;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797923573;
	b=6Qcvjor5yHlUe7KD4KK54rd8qXfKs4M3ODiOYyiTZhI1lcNUAvOOpHe1ql2i2r+zhcfv24
	IEmr/o4jQSVSygoMONFuJ4if5yMXmaWvLtGyB3Db3mmi5lA+0DW+TpY+3GDrSLWkNoLEAz
	CBU8bepT5zTX1GX1tNqySBkWGCbIlgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797923573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nywh7utjIm45Hw1Z+K8T+k7FCdPGHYJHVDoUQN53Tqw=;
	b=PWvyyzKqlLvJ6TIRhhsouyMdfAfcHceBHZnQ3Mnb2qtbV/VKBEACx/V4K/I9cdt4Q3JFMa
	AsO6hRbodnqpGSVqygx+n9vogbYOdnCkx4SN/4AMHsJgow7Eg78aF9fassPhSuTgyXvdxk
	5Bm33rmJZ3tqkL6JxolAmQsGzwpwAt8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=usmwVoPn;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797923567; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Nywh7utjIm45Hw1Z+K8T+k7FCdPGHYJHVDoUQN53Tqw=;
	b=usmwVoPneU6EKRzh6zwgOi4XaFzDBhc+XQfv/6dsWc6rq1nTefk1liImWx3+HpV/BT1RxLWzogku6XVScrNsSVJ50nhMjCQwk480XrIUQwmAVA6nZKRbMkXRWrLa8dmYwScq2+3ahk9qWLpWzmn+4zw/lijM8QKQ6Ts2KGcN1HU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=61;SR=0;TI=SMTPD_---0XI2swzJ_1797923558;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI2swzJ_1797923558 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:43 +0800
Message-ID: <8eefdba2-9534-4964-a08d-295ba540d21c@linux.alibaba.com>
Date: Tue, 22 Dec 2026 15:12:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled by a
 racing write
To: "Gregory Price (Meta)" <gourry@gourry.net>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Gerd Hoffmann <kraxel@redhat.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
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
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
 <179749316743.2329398.6992676448439197861.b4-reply@b4>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <179749316743.2329398.6992676448439197861.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: DF331140008
X-Stat-Signature: 7w6ijr7nmbsyexjx7ncjsoci5aakqnkh
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797923570-369339
X-HE-Meta: U2FsdGVkX1/4yY5RfYIqOmnWOI/9dhL3LYbzveDU0RkVQUxB5Z+BvdeVgXKyZc26Pw3yLaEJc1zv1SOxcDLS673TsqgGyE5Z4NljLzK9OJxhn853F1MeedNrksKgXy5n1WWpW4LNiiXAehY2xwq/nqO1rJjABWAbdMQOWBWJIXZ/5fU30HofURpuN8Y1+TSlWmRGWhrQ+06q8aKlW1vBiwW1Yk8FnsTNncnFtzg98DyYppNRELxuGcYSJqHg7ScZc7RXxdPxtK2EDQ7CNyiR6+93UdkS1pfV+1cJtA2zD7I82Qytlmc9C3hRwzHIXOvaSQWMrm8wMWTX0+zx4/qdHCaSyb1nLt1unG4gPSk/6pke/mtDZuP33fH59IY35WxKsKZ3XZ8jSgqNOIzDiFjaPJn8pK3e5ujmx5ZShdPSJsnABEhT66GdJV1yVH88BWC9l0AfmuXvNjDutbZm5njkznQWyuzJYniznt7Qqz+4F74H9j3si1/dN8+L+Mu9CXTqwDkT47NXMBJh3CtYH4uB09EeQda5BIauQkcI8eruq2hWKxsvzdIaeP3Sol9k312P2mvWH90iUhuSiSqKNOAjKHiLkZHXu+sd9m5MV/GQVeRLscOYhV09nRthNm/HAKxqPQTsDa4QXoCESWQOuiRe+Puw4EKcn8IVihWYhDdKMrxzbF4Tqiyky+dh8WffRMk+SQIFnTzw8xeGApj4yrfSlbuzIXaDCDhraFUQQWvOn23DPTH6vTIgnffA8Cbikd5nFTEH2S/yIZFPxIj3sV35OltfMf/+i6I+fQIlxlVAR6mDFj6i/DUqMgFNPPjxVw76HYoknZkTkCRtzGZpOTc5ugvEILfAyJowtPT2+OZlBR8Cs6q52o0OEK8EakSwcUGP9kmnQF1gzxWgg4qhWKgK6c2X+IkEbNYLuRQ6fJpIHC6j/ugAKa3K2NTDhnvr7wrSat1f2iWC7IvTtvrFzwC
 /mZjlOVp
 nDyrcJ+zaX+sLmWSl44+lljf4f9/WRfmQ1ShK0mUvO4cj++HnyA/M1gp+q4WaiVZ6QpI4C3ZYPyLak/Mw8ZzNSU7I34LS/cnXvhEPkEc0+YdxF2kANka39hwDngnUaWO5an4JUioBImCMv5jXhdeppJuVyImojNS4oDAqz2d9Yeie9ZyRImzbr7XNYcpDbcToB7ysRdduQhDD70kALB3lpbVjrLixeO9DBdsSs2ofYNDZBNEU020war1/8+wPEuMNFG9FQzVZQ3tG1PJD9zbOFIS4TkQGPgGMmRCTALJEYGWsE0RstEq7aS0qFeVzV1TcMcqAzO5Kd5xi4MRuJJ9EeoyrvrgtbIdQESAsRNJrELu5pDt5TgZbn6jSqFTqwVBahOrFtjqZ7oYKwCj1uW8qbvLaQyXjavsNWQjzZAZWe4IQb2YMEkYKtKFlYfyFn+wDISbGrdjrAqHvgUL6Gyo1Z0b2obaYL1YsOu0ytSvDS6o9hmead4WAG2JwLt949CxDzB+s4Oo0VX9ZbZwhen3B7Q5j1XGbgXwIPspfio2eCSdmkbQA9NLxpoksOw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 3:39 PM, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
>> When shmem_file_splice_read() finds a hole, it splices the zero page up
>> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
>> looking up the folio. If the file was truncated concurrently, it will
>> not return zeros beyond EOF.
>>
>> However, a concurrent write can fill the hole and grow the file after
>> the folio lookup. Consequently, we splice zeros up to the new i_size,
>> within the hole's page, instead of the data that was just written,
>> although these bytes were never zero: they were either beyond EOF or
>> contained the new data.
>>
>> For example, if a file was grown using ftruncate(), a reader racing
>> with a write that crosses the old end of the file can end up with zeros
>> instead of the written data.
>>
>> Let's fix it by limiting the zeros for a hole to the i_size we read
>> before the lookup.
>>
>> This has low urgency, as it requires racing with a write that both
>> fills a hole and grows the file. No need to CC stable.
>>
>> Fixes: bd194b187115 ("shmem: Implement splice-read")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I was really confused reading:
> 
> shmem_reread_isize(...) {
>     if (folio)
>         return i_size_read(inode);
> ...
> }
> 
> I was thinking there had to be another race condition here where the
> folios get replaced in the middle of an operation.
> 
> Found a truly contrived scenario:
> 
>     Reader                   truncater
>     get_folio(folio_A)
>     folio_unlock(folio_A)
>                              ftruncate(...) # detach folio_A
> 			    pwrite(...)    # attach folio_B
>     i_size_read(inode)
> 
> if folio_A has i_size=1 and folio_B has i_size = 4096, then
> we'll read beyond folio_A's i_size and get 0's, when folio_B
> would have had data.
> 
> The race condition is so stupidly narrow it can only happen
> inside VMs - but i did reproducie it w/ a kprobe to simulate
> a vmexit.

Good catch.

> I think you can get rid of shmem_reread_isize() and just do the i_size
> read just before you drop the folio lock and put the min() case in an
> else block.

Yes, looks reasonable to me.

