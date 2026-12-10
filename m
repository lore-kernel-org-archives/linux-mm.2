Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC88A606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QceM+ryE
Received: by kanga.kvack.org (Postfix)
	id 975DF6B0943; Thu, 10 Dec 2026 14:53:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94CF46B0945; Thu, 10 Dec 2026 14:53:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83BBB6B0946; Thu, 10 Dec 2026 14:53:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1518C6B0943
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:53:16 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8C28980847
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:53:15 +0000 (UTC)
X-FDA: 85529122350.26.55BC2A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id BC5F3180010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:53:13 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QceM+ryE;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796932393;
	b=FKSbC2DlLsTbjwB74OgJyRhe8C7FwMlZ3kdsDwdfgja/UxnhZBwyFtbuBA55nFAM4nYMJm
	Fo6DGbim7LPJnjyv9ena5T45fJ5ot0vyB8btZrxhX8hGSzcFlC/BCm+K0FbWZRx3y39UEB
	2luZRv4UZfb7Qh2WyZDI3jRkClhmKus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796932393;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jBUtjO4zXRJtmtz78TNfsuIG3/fkCBjbpg7tCh41Efg=;
	b=iL4owjJoEkohSDbnc6TsnGLyqKrPysCRsL3U4fkWHnMGtxfc/uuVjQGzw85koSQVftX64i
	RiziaPaLefAIREGu+DiMI8e0gMkGWjUdKS2txib9EZ0sW6BTBOyvCChfC5m9jhk4a3CuUK
	bHFQRVXUa8X9cWc/WeTfqMfAL9Ya+h8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QceM+ryE;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DABF6445DE;
	Thu, 10 Dec 2026 19:53:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076841F00936;
	Thu, 10 Dec 2026 19:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932392;
	bh=jBUtjO4zXRJtmtz78TNfsuIG3/fkCBjbpg7tCh41Efg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QceM+ryExdh4ME8pZwqvREF51BKF/fQBPVN/bdyAsyfU90HI0hym5qStnzfN3ffmS
	 7nhHP7lCMYej5xCohqgp3x/dkldfJnMBjPyA76I4awsd+ctzxBNqVI+X+iNhM2G0gF
	 QibAe8yua5BftJP/kPouK2f8i2dFe3ee0Y/Z+7Xqgkr7BFLyamCGak2+3etjZlv4lG
	 iDtP75TysGOlrno/o4VN9GWJSeObN92MsqMzgb/x94mvgnaf13popyzCTJAhKR1jO4
	 wrCWNdP8UKFejqMFAxPe1JtN2u0lyaD14aGgbw1MeOH2YM9IDGprm+YBAgq3hbxa+M
	 UXQqe/nXNYN8Q==
Message-ID: <5c62f243-2381-4e4e-9237-2a4722c2001f@kernel.org>
Date: Thu, 10 Dec 2026 20:52:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: Roman Gushchin <roman@kernel.org>, "Lorenzo Stoakes (ARM)"
 <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com> <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin> <7ia4wlph6iu8.fsf@castle.c.googlers.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <7ia4wlph6iu8.fsf@castle.c.googlers.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wjwsnfhjctm34tsy84fcm7qcf6qodqbw
X-Rspam-User:
X-Rspamd-Queue-Id: BC5F3180010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796932393-802059
X-HE-Meta: U2FsdGVkX1+xYe85gipuZWY44pfht0AsDJcRgVcJOgfhxhlEYk3cXeVO3O6cHn/BuAI7Q5/E+AygAjrTtN71lM2lH/OYWqfP2DQg6mnPg4S4KM+Y6loVTIh2FHM82QCYXpRtwRVq+m2Jz+k2uJHw1ne77gtHYYl8EFWXkFF3btwDkzig9V02CkcwJohqXivNWsR2zf50SeV5UMkXzmNqoDINgIfddkHHeDMFrtS9Zn5fLviaZ+tYIX2dmPoA+F3KCMIYPI4VmRms9+Vev8KOI86NL2SU3MOQqALuSrWomzkxLS/uxkVfNImc9vRiYCawHMdYxiQzQa8R6/xKwWf0iu8ry3O7mdG5NV+WO5CKixi0awFt9j7kjluocMRpqPjPrNk/3NSjEO3wFx9WLo64hVRubqBwY5HBwuAjqiYmrRp5GER6npCuHtmDnZPn44J2RSNK5IT7mWwWFTKH3DXjpp/to01yOBy4e4Q9HK675tvortPO826yID2zoxoQSCPIvA0I0FY3pV+agUeEkeZ80F89qh8yy53autTx6Dghiei9yw3MqEzYHcBtiMt7n4oQEYezS/oizx7M8j70vylt+gsfpnI5hPQKDk3CsnKOIRwifshBdmzoir6NCyrs73kbI6rpW3+L//E9k5vLRvfbn6J11LwQPHk+UrfC32drEdYf5Dwnjqhq7Gogg4yGCra7TGDrmwXX2Iwgu4Sii56811UhGcAdTQoG4MlWLcqVt5VXl6L2TWC6b0pm5Uug0aAo/ASZz4StIjnTH5toHhwmOG8EpdKD37fda/EY1lQcYUaHzv7ShjybyUIfjGZSoQzyrLHa3vpb6ZWAtqreGtz1R3udtIoqyhRvm5mMPmtwN2GAwLCDd2XcqkGL27a9p6tm/1mdy4wpOOQajg61ZmZjE5rCpx7Wy3Qu7f8QYxpG2zT6OTck/bThQhOgYY/u2rOUZhL6K1eoJnS+1uleaaG
 vB82TPu+
 eR9FJfmQthq8qEApJqL3nDEfNqyETryEW8fS3nXa+5YBEfyctnDe6zT3jG3OK9rbxoNT8mKXbAIKCBc1jmVyaj3RgXTirQSwIPPvT5+2bbA/r9z9vzGeAcQ3xzY1UBmyV/uLXd3t5Ix2i8hOaHraOQgphzOqGNxZ8X2Sbbh1YwfJjLM01zPsgPD97bQk3D6iWE1N5hgq2Z19WXKfEE/MwWEdT6rvCPbcdm2LG7SFcx0WWldWI+XGJI7DMDQ2MgBQ0zjp8CYCKTyYT/ARCyjjsxhA1OhhEBz548o5wPVV79jiyQUWbZkp0u6CNbLk8ZrHni2UfQWP0Ht3BZSdMStBdudYr61o99kVXPAxWqLYRouLx963XUO+Sfx23SI2yW3vB0XfnvK3gX0aimkxgiIET8HsZ9I4mv9odzli8sNNLjlJ/nEq4Yq7MMNNPx9U/0fXlKq/V9MbuT/CienqGoTnQ98U4o2geGBBcuVc/3hCchBW4C2CkoER4cgPC1OieTBE+hsCjVhDdPzz1c04efCtQdybuiwYFatob4ZD9rJMEcXu8ZmvRQf0Cd3ldlG+bWFCOsZ9fmjZ5zNrXb3s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 20:23, Roman Gushchin wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
> 
>> On Thu, Dec 10, 2026 at 06:39:48PM +0100, Michal Hocko wrote:
>>> I do agree it is hard to predict anything at this stage. I can say just
>>> one thing. It is better to have a committed (even if not active
>>> recently) maintainer than not having one.
>>>
>>> Now that memcg is moving to a dedicated git tree we will see how things
>>> work out. If we are not keeping up we might need to reconsider our M
>>> entries on our own.
>>
>> As David said, this is about expectations both within mm and outside of mm
>> as to what maintainership means.
>>
>> It's a serious commitment, and the purpose of the stats was to assess
>> whether somebody really has any bandwidth at all to do the job, a.k.a. "Am
>> I likely to get a response from this person if I send a series or ask a
>> question".
>>
>> To be clear, this is not a comment on Roman's suitability for the role,
>> and I have the utmost respect for him. It is purely about bandwidth.
>>
>>>
>>> That being said, I do back up Roman as a co-maintainer and I am not a
>>> huge fan of stats based nominations and more imporatantly
>>> de-nominations. Stats might be good to start discussion but it should be
>>> a personal decision of anybody involved.
>>
>> The problem is, if it comes down to personal decision only, that's the same
>> as saying an M: entry is for life, and at that point it stops being
>> meaningful.
>>
>> I think establishing that maintainers are at least minimally active during
>> a year is a sensible minimum, and stats are the fairest way of doing that.
> 
> I feel a bit uncomfortable to comment here, but 2c from me:
> 1) I agree in theory with the statement above; but the way it was
> handled wasn't great. You very publicly kicking out a lot of very respectable
> developers who literally authored corresponding subsystems (I don't mean
> myself). Without any prior private communication, without touching
> CREDITS. And it's based on expectations, which were never explicitly
> stated or communicated before. This *feels* disrespectful no matter if
> it's "just bookkeeping".
> 
> 2) Entries in the text file are free, so are cc in emails. I guess there
> are no doubts that we need more people reviewing patches, not less. So
> setting certain expectations upfront makes sense - it creates a pressure
> to people to review more. Kicking out people retroactively has an
> opposite effect.

As a side note: I don't understand where the "kicking out" terminology here
comes from.

Nobody is kicking anybody out of anything.

Lorenzo is proposing to bring MAINTAINERS up to date, raising the valid question
if there are stale entries.

And as we learned there are even dead email addresses in there.

> 
> 3) I really appreciate support from Shakeel, Harry and Michal. But as I
> said previously, if David and you feel strongly about this new policy,
> I'm totally fine with this personally - I'll have less work to do.

I don't know about you, but having my entry in the MAINTAINERS file was never
any motivation to do MM work. :)

-- 
Cheers,

David

