Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A67F606A331
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/K4Hzs1
Received: by kanga.kvack.org (Postfix)
	id 828A06B05B2; Tue, 15 Dec 2026 05:39:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B3276B05BB; Tue, 15 Dec 2026 05:39:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 653C46B05BC; Tue, 15 Dec 2026 05:39:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 35F4C6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:39:36 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B8789160683
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:39:35 +0000 (UTC)
X-FDA: 85545871110.06.84A293C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id F20A810000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:39:33 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H/K4Hzs1";
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331174;
	b=LCBEWxmQeD+eBQPCrXTALG6ENWGHIytz00OpoUSDOxNRk/sl4DOARWklR5Kep4yYPpitn6
	pbNWEwatYU06GuV1gVzhWNO1EkXk2Q37mFu8zTPRBAnEZ2P4dOBQcc3wOn6KIulV1j5cSE
	SXmKtFN3W1bfmSPmMOAGejxlDWu1RCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KnSomW4e3DtMvYB3th3/3atrH5jqif3u6DufjnLFytg=;
	b=a8S7nLR+UuuKW/k0jmt6DrFcuWKSH3odvPJxMXE2sOZneciFuaHhpodPULiRr0TlMpPyNb
	+oLQaS9ZDmsNQTSmbJVUvTvitvOfdOrReet731Wv2k6hzCqZmLVhaeroDXkAsScqvdEv+g
	aoAP/xetGB1RQtg8T0Vkx38Qs1vdLR8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="H/K4Hzs1";
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1141A438A3;
	Tue, 15 Dec 2026 10:39:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71731F01564;
	Tue, 15 Dec 2026 10:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331172;
	bh=KnSomW4e3DtMvYB3th3/3atrH5jqif3u6DufjnLFytg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=H/K4Hzs1a6GRJBqsyiWXnAMrMd9fgFUfub35Lf5obQqMfP9axz3UBIcBQpKGmAmlk
	 /OOm5bmkXshq4xVVBmwauY9Trf4xTCor8POFEC/fijRSDuAAE94sRyEcuWmtysXgTp
	 50Qg3VnWpqybHXfD/+YXbprkY9Ah0WJXzwa7THjYNOUMjzqDLRaUwGCxy6gYpmQkoq
	 oMFi8PDkFc6/YBHrbjQTY/LmDoXg6sBJu6ueOBcg7zm4+Q5ZRSQecNyVCAAm4J2X9R
	 bWlAH0VYKk6E6DKQSOABsyVvqEEuwMEnuIqHmhGxD8cTc43GQz4TiFjEyBjToVOd2E
	 miRERkTUgixgA==
Message-ID: <8d4dfda9-3dd1-468e-aa82-b9b5bbef2f5f@kernel.org>
Date: Tue, 15 Dec 2026 11:39:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
To: Chengming Zhou <chengming.zhou@linux.dev>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Yosry Ahmed <yosry@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org> <ayAS-KtHz67wcL-3@gremlin>
 <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F20A810000F
X-Stat-Signature: 8ozpn4uns3bw3znf3rmp35j1rwetnyih
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797331173-613111
X-HE-Meta: U2FsdGVkX1+KXFQU50/yXb2MqjFVlAi7LAPzyJ6AOqP8SDkxIqcDwO57pcg72VCWB5pEnDWj+Yk58lL3A4Z11PX35+DjKNbYt6N4wTBhiGM5Rdnvj9YqH8Kcnpkf9ay7g1R73vSqiSGlZm942W4wdjO1RfG2HUCXzaxRQaademzawEFs5qlhR3G2NP9flmsTB/jkr/UFbXyssviH5i79PZkqLY6RAiQfRNHufAI+yi5371UUw8Vr3S8hlLVPCC6fE/IPKiEaKJMQES2tYeP51/QZQivD63ULxSkvEBxP4+uy+KsxgUr9/sus8OfeXCAgSu0Ut3OwrD2a+nJ8vVG52E7kTk5oXAs3ddc+VzawFZQfm1M8wJZ4PdkVxnj3iwWLhQH+DiUyLhEnyxyRwlVgrtboWD6yxhrHtddkS/ICm9zV/+21dhQ4qfRxm73kgsjDRNWdzgc0gHb/SKv4TsOHHHttTaHBiWh8PDkLrzEQc0t3KNhe++9kgULKiaDR2DFTENaqE9280yhY9FfoKWGKo01bQ8jjpifLW6rJpc+/8MtNXB3I8ixuNi62CFySWKYovBKnsUoxqKWhO/VNiolK5gj/56o9DpHtnXu6lGQEHDDbf6ESPIF7WHOMedpijHcP/VBDasONF21iz2PAgYzu6o4xudW2TMb0VkwHlq1lmrsDKk0aEJM6CZ3gRllnpaL8Yp1T8IOisGxlX6TF2F4Ye9NktaBoRtYG/Y9AQmAHyn/GK6LWYrH3pJnqAspur6xb9IqE2XdK2FImZ1AkLFovU9v4cLVExgkoP/WFfNJLaI1NF+L9IRvGvIMgcGNWXjt85RRay9wvyg4xqN+WJKAMp2Mlv7V9XL46gQ8wtiMoWl82A6jcWd92GqGo7rhNOgOJNT0BdKp1/O/sXU46ggD3d5TKJGRbznGS6fBmwSUQLuKX70TGaiNqotKnGBIt0KIRddTQW5bx5zqBJt8/f9E
 so5xJ9wM
 pxdCmiL61ltAfGQLSReVqtcq/GSRukSJxuzS5UieQW/BAWn/ffsRxAz5jmUOrBZA5EuB8D0PNYVP9Dxgrcvvcz88Bq0nBj+gJa/CwZ3Ei15PGv3hodMRpMKwbg3ZQwVNRI+502gOjCl6j+QYUB42Hojl3n5QnrVCVXPhxqV2OjkwO2FvQp8lsccB+CuMtvrIEeTDOeGR9dXn5U/lXDghL42B8ELBpqsOVrByeP+ibuPsPQp9InXgMvb/XRar+0jEa1B9hSqtQqw4AT2mmycij11y5n6ZborlP/hMWfRpSeNBB3EsASeXgsmjWXwMjg/frP/E0JyaHPzHEgLPzT/46twd1mUQyy+Z4eHXDinm1tgEXBrfbPR/fN4F7L8+iNWF1k+2ysX0r7BSpMv/Pijmh9zBAxObQSG0fVGOYUCQK3zD3eMlyB6PUsAhvxuPPG3dLmxxGwXKaC8o0IyM6RQYSa27eUdNM7ms0hynFBdMc1hKsrcNnMs3fNehLyihVmY8Sg4NZ08h2WsXcWIOgPDy8Qm9tTqSRHICuXhYPseAft08Cff2K5fowDY61iXFBTj1UCKDD1OL+TIQodGdLxehSLw585PLa917wl4hO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 08:36, Chengming Zhou wrote:
>> On Dec 15, 2026, at 00:07, Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
>>
>> On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
>>>
>>> Chengming is very good. My understanding is that this is to prevent
>>> the situation where people send patches that go unanswered. Since that
>>> is no risk here, I would prefer to keep him on for a bit longer.
>>
>> To be clear, none of this is a judgement on people's suitability, it's purely
>> about reflecting available bandwidth.
>>
>> And while it is about ensuring MAINTAINERS is up to date, I think it's only fair
>> to set expectations equally for everybody.
>>
>> Obviously though, as mentioned in the v1 thread, this is all open to discussion
>> in the community :)
>>
>> Chengming - do you feel you're likely to have more bandwidth for zswap moving
>> forwards? Do you feel this patch makes sense?
> 
> Hi all,

Hi!

> 
> Thanks for the cleanup. I agree with removing my zswap reviewer entry from MAINTAINERS.
> 
> My work has shifted to other priorities, and I no longer have the time to review zswap patches.
> I’m so sorry I haven’t kept up with the mailing list for so long and didn’t let you know sooner.

No problem at all :)

> 
> Thanks to everyone in the zswap community for your support. I’ve really enjoyed working with you.

Assuming zswap folks would need your opinion/expertise on selected patches,
would you have time to provide feedback if they explicitly CC you on these
selected patches?

Thanks!

-- 
Cheers,

David

