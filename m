Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64183606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8Tbvjjn
Received: by kanga.kvack.org (Postfix)
	id 57CCF6B05E6; Thu,  3 Dec 2026 12:07:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 554526B05E7; Thu,  3 Dec 2026 12:07:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 442DD6B05E8; Thu,  3 Dec 2026 12:07:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C47F16B05E6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:07:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5C25B1606F6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:07:19 +0000 (UTC)
X-FDA: 85503302598.27.12BEDAB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5EFDC1C0016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:07:17 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f8Tbvjjn;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796317637;
	b=lzCnna7INKcvmyIGL6qDnk8td4VORBQqRUf9v8s7/QavLAifidjnPZEDiI3FzeCFv4tIuY
	7/0+ptv9QwLWwAK7F0rqHatz+0WOeSkyw/ruJ11yRHkGVaWDsF+gt+Pbqtzq3CFHjYxLls
	dUQnZ4vC3oqZAoE1AVNvKbJjyuIx6Qk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317637;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=596hK28DmbBls523ydZWgrstwXbDi9GrjnOYfZvYyNU=;
	b=xlVzYPmClTTvFx1eYno3lD0euUpOpg3oGIzNFsHCx8epTIhSjxMd8RV1s6wuYcvD8eJACh
	j8UlR5+IWxgBYycSRuaTgLX8gBOFlRqGvPl0Un47qzaWfF2eb11MsaeVEFndQB4OczAbFQ
	UtqUlWBw/WxPUmkXQHCkJMvI+7K9cWM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f8Tbvjjn;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6406345485;
	Thu,  3 Dec 2026 17:07:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21FB1F00898;
	Thu,  3 Dec 2026 17:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317635;
	bh=596hK28DmbBls523ydZWgrstwXbDi9GrjnOYfZvYyNU=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=f8TbvjjnsA+wEKpVXmDE21lGSaTo0Dvc+AgloAiM9dfHT9Kj2+ou01DVjvC1n8JOl
	 lRkr7a7FC+a4capRGIa9kEmJbO3k4qB69u3FolnGqDSncSXLBllikOiO0eN4XWAw7b
	 P+wP8iKpBCOmc9PcgqLTGrVRYCaFFDUuYXtfotVLQUl8L7GgkuqPlYKNBKjWrUBltV
	 sssceLK3k7/5713HdIJ7G4D3r/ijNuADyqTj5Pjjv5eAVqrCUoFFY4j7T6gH+yb0L8
	 qq6bS/0RpLZk3mh6SaKOsEdhwaaRebFz9InXUHc9ld83pZfD5anq4U518RJrUvT8A9
	 189VpadIpEmpw==
Message-ID: <7dd16b92-612e-4d90-a705-f2b5e918845c@kernel.org>
Date: Thu, 3 Dec 2026 18:07:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct map
 1G page support
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>
Cc: sashiko-reviews@lists.linux.dev, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org, kvm@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
 <axB5fhoV2W9lZmZy@e129823.arm.com>
 <23c24c39-0fc9-4d56-a762-29fe3421552f@intel.com>
 <axCX__5GSm1nGo5t@e129823.arm.com>
 <737e6641-12fa-41b8-a87a-e64032483ced@intel.com>
 <9854d654-b076-4627-81f0-1c594f140a4c@kernel.org>
 <e571530b-afe0-4706-b94c-ca9e64c70c74@kernel.org>
 <axEzokrHgG-UP5Qi@e129823.arm.com>
 <97de3320-c9ef-4658-a358-d330ee6909d7@intel.com>
 <58e73673-d5f8-4eec-ac5a-3b8f0b562073@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <58e73673-d5f8-4eec-ac5a-3b8f0b562073@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 7o4m9fjknt8p63d4daxzxai1iywj1nxn
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5EFDC1C0016
X-Rspam-User:
X-HE-Tag: 1796317637-939758
X-HE-Meta: U2FsdGVkX1/ZCJ4l7x4P87BtCRaKJouTpc131brJRYb76tBwA4nxAr1bd5YNrXijyzMHIKI3q+rHE5Yjl3G/673CqDHYIO6ELaBLlGr4z8PuwfKDsXyP92ckXOtAO3KF/Ne3a2yb8RRXEGgDGITL6RvHqBrjC3eMmUSTro/+o7tS+JA3FU/Zn6ruuA1ZievW/2zzLK/Jys/5ked4tCHATKbDmrwox7KMnAgdwmSFJ5FWQWF3fVHxUoqaoSJBgejeLLmPXU+4mEUNl9j/DcJMrDk5VFjsRSi6c5UKrH8acor9xqXRB6IVJsWc7VvH0NROeOpaAHDTM4Im8JjZZkMsfEov2oUGSpWg1zA50QBjv48z+PnXwHR137pt9ZAyyvFfCYUu3drW/ExQGxJ0+9QeXUCGJGwTXbfNbnr4zwP1aHRvEuOPczfZJLIBJXrVXjqq39nml/NIUciQMOzk3BDKGIp1QYzcdG7J7/l2h+MJ5t929qpBgtYHEniWY++7e/lSlnGgG2mvOhDGBlHGexBW7wEaSrMQYyIXuzD/c+zM0KliVOjIBOcgWrdLQzVbUydzBb1fweHAXZoh0qQ7Bd4ZQsR9V3HHVKm6q77lCNpa1HuqUXlK/F88Y6711lFpNxNM9bzt7725RARgGgbwJqfpw1oDjl6wqzXyq3RbFbn7H9nCxdujcw5rjlQzD1NWch+CnOxTq8TDNvr3dNPHiWzpCJM6uy59YFyOOwSPE3lyGuL5h+L8vuASdijgQOKXqup6SEba9qaU8OQzONZDpkC6BHW4QCoNj3kUENjsKP6KR7iJE94PYkxgUTq5U4SwS6DSuwM/3xgb9qEY2vCfLPdMlFP2x+bjeXm76jKfgolYeeVDjVdm/2iaq2pRy3YyWq5iYIyG0xgo50w/0WbLD/GHltCk6909vRRIT8s+0ILh0Yrt6omrFmzMaFRXOgkDFJATYp1tMUpVkC8SxP/vmvn
 gFV5HZV4
 EMS5iFWykZE/NFBrrYopmXcn4meBYiOxxXbVW/2JoCv2XvTeoRzPA+C6Qvm7IHgjqkzQKb/5NSp3xdzHum6trjeXER0232U4hpTCChvI71cl+7jDYaE/1lr7pf2OJPLKNunBcpZFHuF9t4ojDiDGr06xN1gP3oECytbKaJSf2uxDsJhsgnMMQbP6h3CZQZ19MkVf2pJFRnprW2ce78fivqs9nzWvqXWpgGNPD6EVLtm9GvqJjVAIklawa5XzMPk9FzBo1c0762SaNCp4KC2KSZ0T5eACV0HztE2UlyUaiUGWhDh+mU6B1MMn+bcHEGNA1ow3eviZyY32a+FGxpdV2TXZbjTeSPWd0Mgv3SA8LI/lt6E/0ptZE3EY6KVepyFPIBvQWiENEYYVzixRHmkIApMBBfRIAScs1J6BYKrLuHnn7Sqx5P8CyPkr5NkJ255G9wZNUrWKFjpKCFVTRhgjTuXODatscn8eVqOxb1/r4eEZYwiQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 18:04, David Hildenbrand (Arm) wrote:
> On 12/3/26 17:56, Dave Hansen wrote:
>> On 12/3/26 01:17, Yeoreum Yun wrote:
>>> So for the Dave's question whether we *need* this fix. I think yes we
>>> need it since commit d367cef0a7f0, seems only handle for first 1GB not
>>> later 1GB area.
>>
>> Hi.
>>
>> So, Sashiko is good at finding bugs in code that's _around_ the patches
>> that it is reviewing. I think that's what's going on here. It found a
>> real x86 bug that we should fix.
>>
>> But the thing I'm asking is if that bug fix should be a part of *this*
>> 20-patch series. Does the bug that Sashiko found actually stop this
>> series from working in some way? If so, the fix should be a part of this
>> series.
>>
>> If it doesn't actually impair this series, then I was thinking we should
>> just take the bug, fix it in a separate patch, and send it upstream
>> separately. Then you can just ignore it.
>>
>> It's looking to me like you should just ignore it, and let us fix it
>> over on the x86 side.
>>
>> What do you think?
> 
> From what I udnerstand, it's a preexisting issue, but we now make it easier to
> trigger to the point that we likely do care about fixing it first.
> 

To be precise, it did trigger on CPUs without support for 1G pages. Now it would
trigger for:

* nogbpages,
* debug_pagealloc=on
* CONFIG_X86_DIRECT_GBPAGES=n

Your call as an x86 maintainer whether that's acceptable :)

-- 
Cheers,

David

