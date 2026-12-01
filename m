Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93490606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXsD0qbG
Received: by kanga.kvack.org (Postfix)
	id 97C086B065F; Tue,  1 Dec 2026 15:37:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9531C6B067E; Tue,  1 Dec 2026 15:37:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86A696B0688; Tue,  1 Dec 2026 15:37:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1E6C66B065F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:37:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C1C141C4B71
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:37:07 +0000 (UTC)
X-FDA: 85496573694.23.C206814
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id EED278000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:37:05 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hXsD0qbG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796157426;
	b=nV4zgCW6mV11i3akU5pI0XxCUNEqhclB1A+Ump8JyWSyrtbrYy202N2aVrY76EW7yyZFKk
	TQ74GMMMId0IpQ6Au8/izS1ooVfQyyUn4OfTTqU60p2hYaLnetgiOe49hJtApwVVDJb0+v
	hqMY6hZss4kCqLe1N/aa5kt6KboWP+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qWybcQqMzwecl2yIha8e8+jEAVp8pkk3paFcfaX3d6U=;
	b=q83AN8W3HgI8hGGeg8qmgaBV9BDNhPkfP8BJQi2+ugCGOTYm83KEnMTYJzK1lLEvqlKiPv
	nn0X9rQPrSeSni2QRZXOQzcXJCKEgKsiRuJxcQSdMMrlOkkIYBeaV4pKXgMFuZtZIQuwTY
	dH8ls5Pv2qA8t4Yr0KXQPJ0WjosuIXg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hXsD0qbG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C6BB40058;
	Tue,  1 Dec 2026 20:37:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174611F00893;
	Tue,  1 Dec 2026 20:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157425;
	bh=qWybcQqMzwecl2yIha8e8+jEAVp8pkk3paFcfaX3d6U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hXsD0qbGeTRYSqNQXhNCmw79KPsMUdi4ZuBeSADgRAfWqV/tWTXONfHVSVK7Hjlw3
	 pOFBf0svY4kSdE+CtOr69pSdTMRezdoMVlVxd6g4oMSqbVX+Dcq9oRddXJCCdLzPF8
	 cff+kHPT8RJTh61WCpX++exb10XAL+lke463/Cjd/ZsEspKo6x7tM0BPBIgWB+e0sO
	 B003Fw+V64+JkJkc3bt8EUIsbKURixPw6SsYjRxxLwuk8H6bQQsq8E+btTJQMKF+J9
	 UvNZ7bCltHPtRMBPP/KstarhsZXJgw90Cj9xX3ZpkiVvSXvi20N/JwZeQyWGZZm+9Z
	 am/LeyydMBo1A==
Message-ID: <bee4e42c-36c7-445a-98ee-8f6ef469d9f9@kernel.org>
Date: Tue, 1 Dec 2026 21:36:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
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
 <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com> <aw8kM-3clJAUhGsU@gremlin>
 <03db4d1c-db7e-427d-bc0b-fc87bcc12250@kernel.org>
 <DN9OEHNO7GHQ.1AG3M86U8TUD2@soleen.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DN9OEHNO7GHQ.1AG3M86U8TUD2@soleen.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zir8w6of8h9jjig1id19wxcm5iyxhixj
X-Rspamd-Queue-Id: EED278000C
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796157425-724032
X-HE-Meta: U2FsdGVkX18FFVoDpLVKQ/SFL83uVcIbrCx3T7RYuCMeq0goyEJz1DJYNMB7SMat1W1wCcOG1fbEKF/AVOBk51k6VxXb2T9DeyZHcxzrDKqHX+BmYX2bk0bMy+ceNgcNhAVFkAXrYTJda7mUz5vh8ZoQqj9c+GPRxOlhu+2Y3npAR3rp4tVaaiXyfC9Hn51JTimK5DhqehtOMZEigkrDIyO7JafC9l/pE45t7H+VN7HKr+CJSb/HaLNbynJyiqhUhKOTbRGe5ROexdTUOBT6gxNBPaRVIUExAkkGa6aCCLRPWQ//jcnMVpXO2njYbnLFZjhqVI6+NjVTKrySZ8mPTYPkmJzkxLWAayxyBBEPydgzFjQ0WWloMMmG1/G65Tlvq9C7JozE7XcQ9h9jcbQxNcDj60jjeI6XLLYQNsZYUeGXBKNK9DyypcOmmfhW7rM5cGX/iTKprWYS7T1okequ5JRPylzdMPbzXVI0Gz1vraA3SJx5LRS6ZYgf1FcqzNuw2GTW5q2wJ+xjNRFeETPqIzIx2vItqFfq/wlD2QhPGz+ZuIMd/DWcU09FwlAUQhUfWLDvu+boYdGWoeSqKL/foWQ3gfkDjSWDer3nVVa6WWddVgZNLSHOS1Av6tNSbyzaVPkDzboi/M/Tr/F6VtuUJzOPfCheDc7fheMthn0TfQYaBRyGC/i9zoud2gmETxckoOuLzEWDErAI2rr8XqsadMHj1J3dBONio/ZXmh3bV/FUB7jd5A0dx+HHSDBP5t1lJfenw4k7r9AKm4pZVvZ/0nPdIujmRb8yxBX9a3/tOop9ZuIcQQRIL6fORz8N8TjvgfyAG9VUqpbUwonwqplSYmUV5oe3G2CAHGLoAuveqLwfHISB2ZtLqLqlPTU+PfBbLChcKNQzRFUupjaa/Nw+HypZ+SVJk+XXS3XXQVfTxqiVyXGzshDi5TpT0PC0WQzGGLCRxe+MFCMeMW3FeTl
 uZOzNnXW
 iXNXndsV9dClB9fzXHwb6BU41n0+HQJbB58//I8cgy32xe+sqUe4Kh/JGtxOiqn140fndf2ncilDjJezsLD6AMrxJawj2Mhpg87ELPI3EolSgYmPij71ATUqDB1q2j6IazgnvKWUpIlFzM6UOaS7cMVdsPKhmTh5u0tuNMqjG97blYYMr24/4D4QijuhXBq7IpUkGmrTanGaeNsS0bvwn5YqfjBM3xbWNY0ghqxvI9dqyu1DQB19QQ6pMXZUYHfAN/b3G90yTftmvD4dXt0efxgeZDtI7V60isxM6umeEeq8w1BSKbTlVXRFNNL6UjUCS93QL481K9UDvRy00QsfRwa/WGNOKCG3KFMEGYYKZDd64+nZ3riiq4/b9zRS5y4B9N8W409mu3eD10U2a4sbRyEBgJ0FJ3Mk78IYFMxpD4TlndddF+aOxd5Ap+TgrnsMmqovYvVDdvEf268vkqYr3q7YqA2+ZHuS7CBxIOj/ByioSqnJqJ2CC+JZZCEPPALQhuDpRONLqiENoSpF5SeJphcZGW3EeztcYHDWSh6anSneCJMiMWhlDmTotzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 21:24, Pasha Tatashin wrote:
> On Tue Dec 1, 2026 at 3:13 PM EST, David Hildenbrand (Arm) wrote:
>> On 12/1/26 20:51, Lorenzo Stoakes (ARM) wrote:
>>>
>>> :)
>>
>> Let me ask my 7yo daughter whether she wants to some emails to get into the
>> MAINTAINERS file ;)
> 
> Sure, you've got to start building your resume early. And David, I'm > sure your daughter would provide better feedback than some of the
> AI-generated reviews I've seen on this list ;)

:D I can't argue with that.

I'm afraid it would be all German, so you guys would have to get used to that. :)

-- 
Cheers,

David

