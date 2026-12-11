Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39175606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PLzBMGyx
Received: by kanga.kvack.org (Postfix)
	id 5F07D6B05B6; Fri, 11 Dec 2026 15:28:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A1C76B05C2; Fri, 11 Dec 2026 15:28:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 491026B05C0; Fri, 11 Dec 2026 15:28:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 28B716B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:28:22 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A22C01A0A69
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:28:21 +0000 (UTC)
X-FDA: 85532839602.19.8CCAC26
Received: from mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	by imf26.hostedemail.com (Postfix) with ESMTP id EA50114000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:28:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PLzBMGyx;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of luiz.capitulino@linux.dev designates 95.215.58.88 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797020899;
	b=ko4Ch07phoIGyVeJEx3lmLooMmFf0FJFI93aF0SRyXvPUGwvbcvx4T/YCovY88seIOSWt/
	rNj/8eNR6vGws0K2pEBxamjNEnAH1IKYJZXhZG7L2fZRp1UQ453HBH0NrDegxi8L4yClWs
	LlAxNF7uqNk9lyL51VWTMHUchHF94v4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797020899;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VXqxMFaRtwmHKMibeZvEIIXGqvNS1zPMjgzmGq8XE7o=;
	b=NJjNBLf1uSodWXPrGE3lM01MIClNGJLUJv0zk3go5v4tRkvak7NfTgAwi6HHyx+KmF4hmQ
	mB5BT0y2xfXGHT711npHmi7wkWUkxAaO3NJpQD+qPUiGZsIYuVm7RBoJxj1dNAqYfgLaGb
	Ytd+DIM+wgq5BVlts02iJGKPdCnUsGg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PLzBMGyx;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of luiz.capitulino@linux.dev designates 95.215.58.88 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QrevDcruU9A95B9hd7zO4cbmMPLdEr60cCK+6z1ZgYs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797020895; v=1; x=1797625695;
 b=PLzBMGyxHq+B+94g3IFxCpVz7OWEtF6e597L7eKYYLMnwG9vrpCq1oPmX5KNm3yAz5/a1+Wj
 bzhgMyk7/7SA7lyuOC5UANGCPBoQTHSD48ve3teYKqY1Fp1dkKaahRLkWexW8tvypbVGMpFe405
 +8Q9h4zwpTnDA+WXk/r9ZfCc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5ef29b24e742771d;
	Fri, 11 Dec 2026 20:28:14 +0000
X-Mizu-Trace-ID: 5ef29b24e742771d
X-Migadu-Flow: FLOW_OUT
Message-ID: <55054a10-30fb-4867-befa-595afc32b8fc@linux.dev>
Date: Fri, 11 Dec 2026 15:28:10 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
To: Heiko Carstens <hca@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261211193500.17564Bed-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 547eqfxjw36snprh3xhgyy8d7r9egfq4
X-Rspamd-Queue-Id: EA50114000C
X-HE-Tag: 1797020897-695297
X-HE-Meta: U2FsdGVkX1/L+9oztaiKYoS5l7Eq36xg6CiMs+WeJiiuHY62A7Mv9JfOX1elWB0OaAoUhuWldKj0xOQSiQRi1cW3fUZycN2FCqCdkkBWTpCdG4yTTvU+fKjg2A615bNShLJG1dRx0XkOp4lOyNv4wZvJcM3ihh2XXhsGK4LZEDFwzoCH6hvNZNpBYFMSReuyyGihwuIOEW5jD5rPFIO+eaUtXX/rtNtXXM98J3BKYJVmJkjn3QdsDflgwkkucvx2/m+Zi/w0+PedOFipmoIFxNIvFZZ6zR7SjZZdOoSoKOpN5hFC0Tm//P9I8C+zdHZkxE40W+MIFsCMGs1T4L5aEpb1NLY6xIwZeStqUKIGP59eim+RBSLV34p/VjnvQ5sBFeP8G3tRJjn4cvgUM6nB/c8JHjL0SdyPDcxyPxs0LmzHmkZCxWW8LvbX2Cif0te1OmTHfl+hcAt7CIXclbIl0AqORCwi24uu0zde6L/TZq6IdI+ifrV92RKKJ/vPNUnJSyJduB1BJHNLFMumx69uZC3O8pRmRhzcFKxWSrMCBIxteZALy8HjYQvejj9ulY4l4o7HLJqQidGdPRozKh/B5H7GKFLn20En+n69Zf8WRIK9Wd4K0yllh2h8DBBuKtUMET1tYzAS/NkWYNPBTvuEixamAMKXhPGgl15ML9ov9Pn6WUgpNQlNOnzhl39y2z83PpMddsbrQdXu+lKrImXYk79tQX97URVXYQa2N8lWAaPl4EabxiknccJvnTDh2gJtv8y5qJQjv4cOcJTYPpVXH/mmq3IxpTRY0ZtO9Ofa4Zp7BdS8rtDByH7K6Xao+qq6HiXAnC03OvIIy4LWWHsdZ7hsinqZquDOMgHqysgPLQRjTkizJzY2R2B8QCmHnR4mt0QFiRAJTbT51tTVDyofjonB2FD4brNwAVaGQiOScho6euw2Ff5k9SW9XUfNouA8yYL9jbGQLD7cxF9eKHD
 2VR2y9Cn
 +Y1zIII7CDdUJI/McgTovyZi/Q3Ev75KBw7RGcmoO2F0LCEy7zxMeoLGg6zhp8loCtv1DpoA6UppvbsCOaivpRJK7eKAChGbt1Q71MmPihQyPvR0JGehmqPZZ0OB0H8kDTsozXFgilKUixex7s8eRB3r7lCcVwE7GhSbdT3PeoNpfW+QUNIsib0NhlPMpMmh2ibb53tLlfMQ8iyDtPZVO7XsGxc9tngq0lNkbMyCwDfL6bu+gG7B/4X/cQLh05rZvhtsIomJvKwIxE9Q6DNw8CI1AQXxX7zaSN3g5eSEcz7vCPs51W/tS0E7t0MX1/qNt8LfKplwxlUWOyuAHKIsuXfg8G6uq1pF73AFdtIj3/pZtNhjSKLdYqGrODsdh49Dc4Cdbna8JNjvf6UPx9EI91KA0+Cek33j1wkDzjIWMweHf1gI8JuEfw1qn5wxVh8z6Q+h7cMEwvcZH6/YgFTrEm1mcOBKSx/pLmm4Zjv29NxL6aMChdalXH7xslFPSVvyFNPPJwTHxUzon036lTZ+XAD4fU3xgTj4NZxsE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 2:35 PM, Heiko Carstens wrote:
> On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
>>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
>>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
>>>> mm selftests. Everything seems to work as expected.
>>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
>>>> mappings.
>>>
>>> I performed similar tests:
>>>
>>> - 1M run-time all mm selftests (HVO enabled & disabled)
>>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
>>
>> Thanks for your testing.
>>
>>>
>>> All passed now, with the exception that I'm getting this new WARNING
>>> even when HVO is disabled. It doesn't happen on mm-new w/o this series.
>>
>> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
>> population").
> 
> ...
> 
>> It is unrelated to HVO, which is why it also shows up with HVO
>> disabled.
>>
>> Minimal fix is to restore the check in vmemmap_populate():
>>
>> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
>>                                 struct vmem_altmap *altmap)
>> {
>> +       /* The vmemmap area ends below the absolute lowcore. */
>> +       if (WARN_ON_ONCE(end > __abs_lowcore))
>> +               return -EINVAL;
>> +
>>
>> This keeps populate and free in sync and restores the previous
>> behavior (the out-of-range chunk is rejected at memremap time).
>>
>> Please note that this will still trigger a warning, now at memremap
>> time instead of memunmap time.
> 
> I believe this needs to be revisited when I'm back from vacation -
> initially I though this would be just a trivial patch set, but.. :)
> 
> Thanks a lot to both of you for helping.
> This is highly appreciated!

Nothing is ever easy, we can only hope it's fun :)

Enjoy your time off!

