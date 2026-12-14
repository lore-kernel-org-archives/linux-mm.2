Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D33B2606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqRZcW7H
Received: by kanga.kvack.org (Postfix)
	id E57EC6B00EF; Mon, 14 Dec 2026 14:58:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2E9F6B05B2; Mon, 14 Dec 2026 14:58:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D44A16B05B9; Mon, 14 Dec 2026 14:58:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AA9FA6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:58:53 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3438F16051E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:58:53 +0000 (UTC)
X-FDA: 85543651746.04.E90DA8C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 716AC80012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:58:51 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dqRZcW7H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278331;
	b=5LwrAJSOE1efW3ClejOPn0Y7V1zIilfUywYUqPr6BtYbyYNJFw9mBsaKugAWx+2OCezyxD
	KxA4gkuhhGBEaf914hE7vbiSZLokl1zef7fcJE6c5vGehHIMVeZFZp2PQZBzsUv2YBoXX3
	zwCYmRK/55dPn0cMcK6O38zE0KQzLQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5IYw404ir0nWwglI4ljCgrl1hWN0Zm4O+kH4u/QXzww=;
	b=UAHJ9EytmTUw4YtGTH3+pW498dGSaQGu+ahNOJnPdlrNZ7k5rr8Qcz8LBLUpQxop3/Ff+k
	aU1EImo4i+EjwPAsoNgHzNj16lbSmZm2askEayJXBn/fPjO0rBikF3LGiwICtS1HSLjpWk
	pPdJ5G4cPcQaDDualtwz8FrA3OT1JRc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dqRZcW7H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A20B9452A2;
	Mon, 14 Dec 2026 19:58:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E031F00936;
	Mon, 14 Dec 2026 19:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278330;
	bh=5IYw404ir0nWwglI4ljCgrl1hWN0Zm4O+kH4u/QXzww=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dqRZcW7HvSwTBfyHGQue59yMSaEMFFktSBTi+CBHhyCh/jhk8hCSuEbmt3cL8gloG
	 PmPSgFqTy/K4v7v0sx0RrRmvoLFTEWbS5MUIgGSbXYhxsqpMWPOdGejYhdOvBVQLlO
	 UUm/5zVA4SKVKsCqDgKvGr64rgpmIL+LhCuyjtexnyAVzaG1472ul6vB1zk3ZomPmE
	 +xLwjYQh2sE152UCtnv+SPMLOKIA/zK1QDfo4Ao9BqfycMG3SL1g+VsR20P5agaLHb
	 nWuri+/VFMpsIWsZFpzI5XPaMwA1q922ndp0q4tdwDWUaqB6Q3bhJkz8+CEYEptbGu
	 iprf+tg5ix2uw==
Message-ID: <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
Date: Mon, 14 Dec 2026 20:58:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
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
 <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
 <ayAgcJRaH1a0eI_T@cmpxchg.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayAgcJRaH1a0eI_T@cmpxchg.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 716AC80012
X-Stat-Signature: bbjowyacpf6wz9s4tnr8s8f5bx1u891k
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797278331-580401
X-HE-Meta: U2FsdGVkX18D55sOZw5IWm6QT7NhrkdjiudX91qCef9Oh0etj+aHW1ob626GZR1K3AuFD11+n6Fo066RL7GtrdnkuYPP6EU5zGmn6WdPCFZt5JLwVtC0dnwCxVU1erxi1/gv356+iEqknDXE/ubub14OiOrmVr7ffvpl4Bm3Z2SGd9YF2yiZ40fZkd+/iK5esVxzyy6F/qKDxyu6oBD4blGB7oEoZPMQiw+q4bo0zjtxbyenhpANFeR7pequlymdBmyE07JBdREKg1V090o1h4Bb1qECdWaGvb1tJckz+R6NZcY7ttUBXJC6B4D2sBLtBLZzlJkFfG04Ovd+nKOaai1LnpdJLA4z1I5Ytr1tlkL4S/dHGJ5Jm7p9vHemnwr2s2A/m7VZwduV7WhgugDOCOQuK5T8+zhdkYrL8GTTHXfjNdYmYWhgSWrOuKComkuatq/7UTTcYI6UaeIc5WXqzfxafHh8g+Ug5vikpoD5J+EZFpv62N0vjwa5jUEiJShfhVwhfK2/G1QFPTpUfot8/OhtBGlJKwFRG/VMBRzSC8b2rzoxkEToNKir4+BmbQTFkPhUX0vUqnETuggGx1AyEv8DrXSgGC7i+MgRQ6B834Q/q7spwRvPzkuxeff1SQivdEuZYOZwkJ5peeKIgp7pWX8a+RllxnFEGqPRXXFlL+CLyPgBjVTPZ+26/V7IhYle47lCphxzgH9pQDoVdQYFdRFL36v+4/hd2RMMQZctWJCcGcp0rKtaTtErEYJA4krPJrki9SQpFq3233w2emsvkM1MrMTXCv6/GUw27Ej2MBNd0XqqdXU4vyL1LHc3E8OvijN/WLnC43ppXTa/rcUKRd9txrhU9blNaNTz4bpqhEDos2Jc/e0dVZWdxVSDSKHkXHaoDbLDAQpuXLSrK6StQs4ckHNCNjW3Hs0evBiWmLlgxHP+zikTn1Pp2RGF8O8fbiPQN/xNUYSMwDZCSa9
 UOO0/Ldt
 tuf5NV+zxVkWVLG8e0yxpr4oYGRBGjTzFWrLk16mbkdblHvuBd0cgHVuuxq2wV1wcqQHbG9jfBNEDtvfuXDlmT3R18mUMyZxgXRVEg5UevYN0hWQGIFdOhNI6AgRv5R39/Iu7YhprLiWdZ6sOKk8crXhgNXH1PfjOiJ79f4j3VjHQm8g857NSuTtTrOGmUKjXbKaqM0Y39ZTi7jUPYLDeu+poV3H1C2RSslvjzmNTrD4Ha7EzqORqO+lBQAtncRyCgf9mU5Ua28mbuM/eqkQnmvPJ6lMlN1AwguhfO2ZYozTwj58ZKDvHXXWNFBf9BwkLd+iFMBFAM/zIpPB+Kp+wv4MfxxM7x8Bi1yXTWckaDNLp816fFDfjJyckpXC3nU4fAEjvXUq73N6ORgD9Aq67kth6TkfQ0QUwEIQZnRhd7SPVPWyGdVqoB1DoLpq4xNl+1kAij1nhm+gUZUgREd9H7/rjUwyjgFzbNQZYJRUIrreOhoGJhki8XezVyulujw3imLuGPglFKmjrN2o16Tob0YcATYKWF9GxwenwX3ow9qbEQy6ljszK7+g3kA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 17:59, Johannes Weiner wrote:
> On Mon, Dec 14, 2026 at 05:45:32PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/14/26 17:07, Lorenzo Stoakes (ARM) wrote:
> 
> Sorry, let me elaborate. I know this isn't about judgement.
> 
>> I don't understand why "that's not a risk".
> 
> There are multiple people on the zswap CC list. The risk of a patch
> going completely unanswered because one person on that list is
> low-bandwidth (right now?) is very small. The cost of keeping them is
> small.
> 
> The cost of removing them is potentially missing out on the odd chime
> in from somebody who is very qualified and competent. (Plus the
> social/motivational cost, as per Liam's email on this.)
> 
> I don't quite get that tradeoff.

Let's see if they manage to even look at this email :)

-- 
Cheers,

David

