Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32C20606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8lQsmb7
Received: by kanga.kvack.org (Postfix)
	id 3CE956B0818; Thu, 10 Dec 2026 15:10:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37FC46B081C; Thu, 10 Dec 2026 15:10:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 248366B0820; Thu, 10 Dec 2026 15:10:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AB9B66B0818
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:10:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3D9C2A0898
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:10:20 +0000 (UTC)
X-FDA: 85529165400.20.80489DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6A6B74000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:10:18 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g8lQsmb7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796933418;
	b=rztmrPIkP9jkGVfl68oSKHAy/5ZXFxmpbUCckCBhVMjyJ+1EIcuFkErkx8SsXei9oFzyS0
	i/GRcgevN4GyXufqF6eZBZ6a6p+9BbxP4AhWqxoDvui4uE6eQsG4N3DV6V8avcHxVyA3th
	81JkEfJsKYZFWCDla3Iw5MA2isUCCLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796933418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V0dvFDD97U5fWDfGEy7hVW2qyX/L6qvzkxH1hV+yCc4=;
	b=30u+tRzl/eyi83q6+24CNjwf/EoNLnyFIs4xBziCRMcvyZD/T596W49eQ4Zfr7dTurfzaP
	9UjvXMgwr9pmuVoE12TV/M6FG4C8zyomOtoyGTzC29dbDFBTvBCWZQvavmQL10x+mhPKhq
	aonUgWPvl5OVMKDTQnDpc03i68p6s5I=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g8lQsmb7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C83262991;
	Thu, 10 Dec 2026 20:10:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8321F0092B;
	Thu, 10 Dec 2026 20:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933417;
	bh=V0dvFDD97U5fWDfGEy7hVW2qyX/L6qvzkxH1hV+yCc4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g8lQsmb77w2WLI8RyfPIS6qbvVqVLA4VeDLtZJ7iiQqFR62Hwxy3vFfShE1K3H6bO
	 Wn7ARguHG5GlKAOyNoXtu3ewnVptB4QVbuo999tsxNhKV8rQ+yQdWKDj7LAH9XcQGu
	 qZQDjBiMv2BnirwW2r7YoeFdIQYs38YQcwVMT/dJRgpmOYciC/dXpK5w8DApZuadgF
	 x0JOGcj4ljnF93DkaCATxAuc6hdaodRyOL2EWxzrR6TWiAudlycrRu7eghU6vhj6Es
	 2PK7BBE09Wd+f3dmT+RV56051tI0db0IAjMpm2Pih3ZeUs6R8cIfL2C4T3vd6pBLeV
	 6CcwDYfBm/H0A==
Message-ID: <85eb6580-a1da-498e-a554-5e91e33267f6@kernel.org>
Date: Thu, 10 Dec 2026 21:09:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: Yosry Ahmed <yosry@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Roman Gushchin <roman@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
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
 Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com> <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin>
 <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
 <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
 <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ug43mypdasi19b5wi1zw8o1nwcpeab6o
X-Rspamd-Queue-Id: 6A6B74000D
X-HE-Tag: 1796933418-902514
X-HE-Meta: U2FsdGVkX1+X8ozqRNQ35F3HgGrWGta6UV9UI/fEpYAio2HuGrFN2Oah8jzAfU97jXQJSBFSfdwWLbK8JxBecCSZPxMN6KXMLJ6KRt34Cop31TAX04vR+ZtHvY+0/LZDHUjTCaFPcql0L8X5oNQCv3F1WumDzZM7hfWOT3b2WWn8MOEyDMhln1LZl2MMlG+7RiwFqsbo6RC/l0LkCgi7yLSU5dNjlUEh48XTxQIsa1/3WAffNYZPUmIhZ7OqycMw8WARJi3w8Fgmt0vKyak278qIFl93J9EUy8q5lXQ4DERRPQbCS2gk1zL2n1J3ut1WCrsvRQ2+MI8Rr5FhaQVN0G57ZSgCHL2tNh8PXWcYxV0sjKjMV2TejrwVBus3luuYqGkgVbk/5lKIhvsCZc6T0UjOGNIVF9je8W0VFwaQcEUehT7tbuN5gaIG7NQcQKC66NXXgIrNIlBoy68dNTQ9gVBodnO8gqrBOco57DBnjYJoAfotdK93zZHUti/PtWLyV4kK34RswegOxKAFNCyNSbhsTHdwC/lwW7aXmpurT+gSCceqkoZfCL+ZxA3C56US7z/8cgSklVnYMGUGsXSMn1OwfD/kIjFTomt3DBs4IHPulbHAfBglCS8rTIVYo35QxisJHRfTHYvLqo8BnY/W/1et9p3BRw9j+5QmawBaggMV29JTg15Q02gtki/WPhpXykiXCLYRhnlZF6Y2DsEwSRfB0tuHF5bUww/Y36NCL/JHvaKaBghXxOPhPDsOtYTiUC4cGiuQjrmduQrOFj65QRixI9mweks1bulWKGaIX99lAa1ZgpWk+J59NI28Ptm9oEZoI+mfK7VqX2fkWgdq7+7YcrhQT9aQORnAwUGUnu2sdXkkSwWcI6Tr/HN0NBoZr0vrj5QDe4w/QibdnN2E8Gx0TuYdV6k/Cc7/2s5qOCmK49KznJjgWu7UZNAfRGCHzpK1oqPKPSnl8Yqh1FJ
 VEBVq2mN
 u8H4Ve9m7PEdoJJendXRhprm1Prkn+yZyWwbnl1K25UDgtqZbLi56HzrxTmziJINJ2FLTEQ/gEmS1Z7n3h7OMrMPso0iqB3RkblbW43wo/cqWmRULxS5VS8NUtjoK0yRW+gW4gHol1kfc811ygwHP3BIh4luLkwbC8bdVSmTBBPVIm3PPlXMn8e7Wen+7Nl8RMM/UgzsnjgQqZ4JkfWbkF2FtN0lwwMWNgQx7wKxglZtgtSR8UoYW1uwIDvY302usaDkX4jgqMcsqAd4wUOLvMlvb1HDa1xQr54+PlIUIfrDW4LZGDg9heqAqyI7bXOQ6/4PeVihSAb2Og4HI6gsPXIsu1BIYuRQ7jfW8P8P6L2Qj0bx6Slyds2qMopz+UMLxW4y+hjD2brWM32lpT2R4WfHg6xI6o1algTixBEsaXKWQyg3H1bYEFsm5QV5EZf5ul7NP5TL8+2D/1mGHiMP9tgohhbK+TYGzqegOlNK3I2jKmfojA0rmJ0MEiLAGFLfiHz1k/i+rGb7nsx9B8NXIDOMy2XCvHLtTdqSXZ9o8CyLJ8HDoTJ7Qrg40aDVx4DZjfxIBZ/9HuQoHc5+oAJ4ss2yqMvxcstuoVM4K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 20:57, Yosry Ahmed wrote:
> On Thu, Dec 10, 2026 at 11:52 AM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>>
>> On 12/10/26 20:33, Yosry Ahmed wrote:
>>>
>>> Thanks for reconsidering, but please see Roman's other response (which
>>> I also whole-heartedly agree with). It's not just about the time
>>> window.
>>
>> Well, to a big degree it is.
>>
>> As I wrote in my other reply:
>>
>> "
>> Maintainers that are permanently inactive are not maintainers anymore, I think
>> that's clear. I'd consider 6 months already borderline ... but life is full of
>> surprises so there can be valid cases where that's not the case.
>> "
>>
>> So sure, if we expect people to actually maintain again soon, there are
>> certainly cases where we should have exactly this discussion.
>>
>> If this whole discussion encourages people to actually maintain again or review
>> more, that is *great success*. Lorenzo's push then actually helped remind people
>> what they signed up for.
>>
>> You say "that people should talk about it and decide, not solely based on the
>> stats." -- and that's precisely what we are doing here I would say?
>>
>> I mean, this is patch review. This stuff is not committed upstream yet.
> 
> Some comments on the series made it seem like this was a data-driven
> decision that was kinda already made, not a discussion. Maybe I
> misread the room :)

People took it very personal, and I can understand why that happened (and it's a
shame that it happened) :) That's why we hear statements like "kicking people
out", when that's really not the goal of this.

You have to start somewhere. No/little upstream engagement is a clear sign that
something is very off. So coming up with the list certainly is data driven (I
don't know how else one could find stale entries really).

(a lot of upstream engagement is not necessarily a good metric whether somebody
should keep being a maintainer ... but that's a different discussion)

I expect the same discussion we would have on any other patch review. (note that
I didn't ack the patches for exactly that reason)

"I was very busy with other community work throughout the last year, but I
expect to be more active again soon, so let's keep me listed to see how the next
moths go" to me would be a perfectly reasonable reply.

But so would be "Yes, I really don't have the capacity, but I would love to
help. being CCed on mails (Reviewer) is sufficient for that."

But I would want people to be honest with themselves.

Side note: If we have reviewer/maintainers that each review 0.5% of the patches,
we only need 200 of them to get each patch reviewed on average ;)

-- 
Cheers,

David

