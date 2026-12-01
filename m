Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CA5E606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaUZOcQp
Received: by kanga.kvack.org (Postfix)
	id B664C6B05E3; Tue,  1 Dec 2026 10:02:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B17B06B05E4; Tue,  1 Dec 2026 10:02:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A05E26B05E5; Tue,  1 Dec 2026 10:02:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6997D6B05E3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 05DCB40ED6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:02:48 +0000 (UTC)
X-FDA: 85495731216.28.49A166F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id F0D7714001F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:02:45 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AaUZOcQp;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137366;
	b=364PoKw9qBYJE8apEsH0YTJbgYyaS0tyG7VUdY+jOt9hO4C/c4eSCuKjuoh97p49RKiK5m
	9DvWzD7iuJRAoWXlWV9nIe9IuY7WRncwL0V3FcOEOmfyKyRth21jSXxzhBHXCKQqoHCFYG
	siqXjiTc97jNBAAcX8vuxUGjI683Lpo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kXqbP50joKJkWO54mkIrnMHZuZhGJR8/vCZYWuEml1s=;
	b=pPTeLHTfZ7VDJdy0mYhvpDh0aANDRR1XnbTiLWqdgZ1NfTOOcPQuGFt9LplZ+hon3UWyjn
	8LX8KFk7j3Zn/bbbPPBVzNuxDWm9iYVLiGTsLb6421yeRcC8nYTWG6hYaKajLI5Nu3Pc3s
	IcWronWzkMOxDFfTUCtpfM6/Oq/XWqM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AaUZOcQp;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84A574444E;
	Tue,  1 Dec 2026 15:02:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9E81F00919;
	Tue,  1 Dec 2026 15:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137364;
	bh=kXqbP50joKJkWO54mkIrnMHZuZhGJR8/vCZYWuEml1s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AaUZOcQptcyDzYhi4vtS9+osX1mW+8YZ0bkTdN3xhN/+eeVT7y3X4tCpELqK1H7RP
	 7aXNVyXQ4PkU9UOhRxnNyT/SUl6dOti13QLt+OhRSgk2Sfx8fbpZEUwHjqKhLeJXKr
	 d1uvvz4/zGW8xl5xm3SyqYSKGIz/Kqg3T710+nn7los3xdvLjWa2PRp8+vuQsaBYmc
	 AQrA5U+UlVL1CUN8j1BFgyvM9sbWBeXvLmPQK2HObMscmlUhhFxEpVHCJ8rmgesaCA
	 UiJ+qonszDzE+w7/UhjQOmW1T3OlgX08PafEi+nzkEznBvuZW3CjbBSlgzSZbF0B27
	 QJIgYlKTfejFQ==
Message-ID: <a35ea282-556b-48e2-beda-ada55d6ff4d1@kernel.org>
Date: Tue, 1 Dec 2026 16:02:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
 <179613360848.412063.4518613320510841501.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179613360848.412063.4518613320510841501.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F0D7714001F
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: fcy8ri1dbiydpriqggh5msbsraipmdu8
X-HE-Tag: 1796137365-898984
X-HE-Meta: U2FsdGVkX19J6/Qa5YGOTYKVqAOh1kPjcZp3IcRQty8hkEZcFxakhsrLB1qlLYXRDjgR5Vhyexsf7R9tRS/j6eVxJ2OQSHXzgEzSSwiqBO2rh2iRcD5tcNvm3YG/lA72iurXteLiwe27U8F7osnD3Le1f6Lol9wEv1sSXTiMqfa29LxfpIjlBKg3B5LcE6Lj1WegBNyIwIE1se2KfvtnnKqiC5Dnzw3K7CqiF367xTtDDbJ6KyQAqg546d8EhJdFM7y+9TIkO4YrcH+CGlIMFG6pJNtqlPL9pRvmV6puQVSdHW+rtkrSWcyw6tpAqam7u6HDbPkTSAMFRwEkt8DoMxRNCGuc2hqMYvBw6Z/X2dxxsHlD2f3TQ4X7guMoelbJANrkGlqyFpy8ufc4YiQqmqm7s1WmuyEtyOAh/pXUsEqpCYgTg27Vfe+AKCsIF5zn/bCSfywXs+xr/8YatZv2HBwpTMNFuSpq23I2uxig9LKD8+/FsXjfBiZND2AtnlDQxQPn+yEo7p3A6jApYvt6A25277BB3GLFGEN03UjvvIgFj79LnUORPatnz2NHIO/mHq8OV29uEsqQS0ERElU8c0b11HPMlTOG2Vu2PDYwK7CXdHjcGwFXuqSG9s8XlWKsIJI7p2dNs55bkBm+JOXwZ5aGPOZFIKiQV50GELwhPVX1sL9INzpYMVfFkuAuHsD7vIGMTwMkrXH+XaspaKEmo0JsB/o6P83AB9B/kr5I1oEu0jXgR1AzLDm9Dq7Idw5YWR4rej4cxZ72etbJ2xYHtKWs/TB4mJnfk5o/bhGskgO/LIi9ckhqVM86jMdwkrBa3Ept1axScfW6nEoWau8cobcXeUb+49aP70lsqivUOFEJGrl7R1n3nR5vqjbOcGi/QrwyS+x99iH0XJeCOSui6pvn+mrvmid2W/CFZKH/RGTpyp47a60m/0Uf2wP1o0m9G/fI2zRb7gTm/NTDVXn
 0Aafw05u
 Q1RbYchTAN4SxTTxwhV336Kws7rhdzUky5fOJMoqUBkOfggI/uYnrz56jsGVelR3+QzLGk1R4V+aTz4yEmArEOu9KvbBv6DaJyzp731L3KTKiQqxFkrXUw1vuVlt/TLuVz1Y9jaJlZ/uRAhhP+XN4KiTC/n7RqC9KcBzQ/LBK6TSx4KieUOzajj7pKhCwjNQNi32FnWqCPmtH+FKfWWItyT0mLfTwD2sLOZv9ISFi8LJmVvx/bAY1YolGasurgqgeRtiMaWxln38udLLDXQlMeRctWLWCk8/BADfaMJgZ0tvXyREWxT0wjqlWMuE40i59YrT9kmakgbuRupzkpJ19pIIrv/1aWRkP9zpFOz508VSGAd2tT8LiuPik04Pdcary48NzipPbp+JfYDa/5Ci96glu1eKlkNPtlQWRN+qH7ut62GtzQydOtHvMcGprMLfnd/18GKZMTECiagb3nFyotKofA3e2VPJMUP/ApiEY9wgMB0YGY6owFNmaW/Jhvczu0QBHetUrsJ2r3iFRhFVoS31ImfD5SueEfGU+jChSrhiLFZYD0qGuaPlcFx7QtyqHe756aBNn/X4ZExflJ6LDS/z9tOJoIa4+AmXJKg73US531aE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 15:00, Gregory Price (Meta) wrote:
> On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
>> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
>>> Gregory Price (Meta) wrote:
>>>
>>> I think it's fine. kmalloc_nolock() are usually bpf allocations from
>>> tracepoints/probes that do their own thing not related to the main code
>>> and its policies. Preferring local makes more sense for them anyway? And
>>> if they get remote allocations, the bpf programs will just be a bit slower?
>>
>> Cool, could one of you take care of handling this in slab code then? Would be
>> appreciated :)
>>
> 
> still recombobulating from the holiday, but yeah I can.  Vlastimil let
> me know if you've already poked at it.

Thanks, so I'll drop this one from my todo list!

-- 
Cheers,

David

