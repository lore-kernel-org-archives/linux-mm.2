Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B49F606A686
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsiKyL5+
Received: by kanga.kvack.org (Postfix)
	id 52EA06B05CC; Mon, 14 Dec 2026 11:45:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 506986B05CD; Mon, 14 Dec 2026 11:45:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CF3F6B05CE; Mon, 14 Dec 2026 11:45:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 140A06B05CC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:45:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E467C80471
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:45:50 +0000 (UTC)
X-FDA: 85543165260.09.461CE29
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1B8F7C0005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:45:48 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IsiKyL5+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266749;
	b=J0VwQJKaI8TESz1FkEtC2U1YOGvAbXt8RhrHSV5+uDMsm3kZs60dbN9MNCyo8qgw3u9qKJ
	L9kuVb1/FzziW/OPQpaWE+SE/szKJDvSLtsi4EWvJe54POL8lg/bJBFWBp3KKriZr1id6m
	mYL5tPAx3b2nGYeBtYxpxB3SHCyipVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/zXyIyMXvvo6NXBC3gS6aZjNGbQ2ywEqxNXSRSBXO3k=;
	b=WfXmahSCW5rSQYny4ZzTzeHbkNiOeXo1ELcNWafAWAmzrp3rMT0mmdLeByzFJeCYV8uqGW
	ZYLxXHianiPfIkGhODx7HzPFe1lR26Rb4nXcATJ48SxbhoX7rhIf4V+wZsIVipzZeU/WT/
	AuvmeSWtT29kje5F65bwVsJujBznhz8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IsiKyL5+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66C8641322;
	Mon, 14 Dec 2026 16:45:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58ACC1F00936;
	Mon, 14 Dec 2026 16:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266748;
	bh=/zXyIyMXvvo6NXBC3gS6aZjNGbQ2ywEqxNXSRSBXO3k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IsiKyL5+ZTseUMxTbGyOJ0FCirRRccqK49QwJRRTcMFh/Q6AcjwiALNnf6XMrEUQt
	 ZrEfTxqySRwEaBBpzB8JLY5FwijLOP7tP3QwV4LXG1ENLynieBnqhC44bAIOztoWxB
	 DU3szpS7rsPSokAw7sqlyqbXEiuu8i/fXzn9WPmo5+VasP4wAYPW46Lz/5bB3KA1w0
	 8gdpKN8pCbXYgxSq8KK8elFiyRnrpBm7/WejQtJllHFp79flgZDDb2UJy9MTOt2xcL
	 zO2HYHfDFJ3bRfV8C3s65oS6TgJWIH/J+F3fDiPYdZVgdmUCRK7I0DosA17UKva8vy
	 kSwlwe5jsh0Jw==
Message-ID: <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
Date: Mon, 14 Dec 2026 17:45:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayAS-KtHz67wcL-3@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: us4wiip8564nxc8p5k3me3fxg3hx6ftm
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1B8F7C0005
X-HE-Tag: 1797266748-506519
X-HE-Meta: U2FsdGVkX19zl1712FB04wwOFyUch1WpQ+f0YlsM3gNmaSPGYGlvjm4+t0pUrzOsVgkAB3vMFqhPmVMyATJTw23F7DqOOdaO8jTPCSP2Klr4mHLnIkwb0TG3ezfz1hcGAMN0EZS92xrSX62fWZ81UhW/juryZLC2lIA4Fg+3AcBKaXBdDgxNkxnONm01dYwUP01/NdWHf+Ay2Y3go9Dt5rBGqN52EyEjpz7gGUeSflzc6C4nnOy/2hG1Yv/U4vPoT8KjHfbIbx14agD0Krt8+XCplUwC4Z3eMdkEsmeWuVEZO9BlR+1z9wSGwi3cXt4eFDUyqDXCp/c7u4hx1fPv/TKtHjjEzTCh5OeDz9xO52DOnVx5mU9nniLyq+AHBOR3znKwUNpyrkp6moe9NXnmfiR37JBPH7rE7usWNOdFqbTghEggVudZYHdmDZYwCtsPLBWrkUi75rGAVNskMENgwFVQgZfRPYxIv0hpMVOVaq//wZ80K5N0dSiFdxaY+MYgQwK9yQoKmZoV9w3eymXO4iTm/4vrT3HgHPbPx2IBKOGgIx0kO8KdHbKar7UxRn97X75Hzpcm1/WtEqmxlQpEmvDPYIqn3f+aDuqv1Uahfk+b07S7wospX+nkXJFxmfmNe5Efywg8PiC5z4Ct3Gma9TvQuwdhQ2hsrrxbu4faIdQokbiETn7brhX41SYkxVPaqEOq4FjWPrJy0V+hXzaBXUn/AKUbrcEXCa2XQjsEWebWfTo7uaz6MoqKMAVKjyVM2wO1ZjbRF/OUyin7iIuhYhfvAGODArm05M8HXqn9aX95znZhbBq+J40UCW5dGqBuqSoCzk9gBvWzpeGjo1oBAcZSQVfu+mBSsEvZr6lBe/cBkGLPZkk6taz9i9w1ey3/OoJm1K1xXtjKjJrr5xNNAvGfaKd2aOY7j/jyLz9Emf4dsEr36daavtFUeKxna0jr5e4Gnzy265/OKPIHXn2
 ypwnH7lj
 9PxK8JtcicQIUZ4uYj3mMPIZD6XVLBfma8OB4v3Hh1vEFzCLezb+LIqtfLwZuspSUoR7vdl2N0W/wOsjq3mrMm8DchbvzMglnjsiWkymz6GWeCWokcWz76v2DcFAtiUhVnEUtIFU/i8/4PKeGTcR6C6tXHBwIOKtfMJm+fpw5NN0BRChl57dODGUFMVVyEkUEJerUGQ/JmNj9Lcq85UdcA2ZgvSgwnLFkt/H2DYtP8+hH1PhOJWKrdp0eHkdn/or52x+WdECTpXM917wVXieejXH2JSrWMpeYd++ssqFBehxm1rX05Xpr7ifDyAQ7zu5EfJsvGHLPaxXcBz1tfhWgizbigGaeRXCG8ghtfRBmQ7BN+0gBXvWgRd24gvKitgfs3v0TdEF6gtLQUPjXB2+rutzDLLIm/QwC2wVWMVN66rqPOtwFGpd4iOb+DXhI7vfTyUyRRrZZl5XWD317DUJEPaFDzpO/6oJrXsWJ3C3+cylzc1nXlFVwFL8RnqXTRlYtFk/iSiLlzWk3Sm1sv8SN4CubYF3Yfo0N936ZgDFPyoI498R7q7Gi8rzKQnOxbudszAT6Nc5gvY4yzSY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 17:07, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
>> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
>>> Over the past 12 months 189 series touched the zswap entry, drawing 893
>>> replies.
>>>
>>> Chengming Zhou - 2 replies.
>>>
>>> Remove them as a reviewer.
>>>
>>> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>>
>> Chengming is very good. My understanding is that this is to prevent
>> the situation where people send patches that go unanswered. Since that
>> is no risk here, I would prefer to keep him on for a bit longer.

I don't understand why "that's not a risk".

Their last message to entire LKML was on February 9! :)

So sending mails into a black hole ...

-- 
Cheers,

David

