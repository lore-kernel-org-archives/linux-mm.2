Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD940606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6ak0DYz
Received: by kanga.kvack.org (Postfix)
	id F09D26B05B3; Tue, 15 Dec 2026 05:40:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E93566B05B9; Tue, 15 Dec 2026 05:40:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5BF66B05BC; Tue, 15 Dec 2026 05:40:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A561D6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:40:52 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2B559140EC3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:40:52 +0000 (UTC)
X-FDA: 85545874344.19.CAD0B57
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 57FED1C0004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:40:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C6ak0DYz;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331250;
	b=FHIMll0ShKNREIUxq6/QuekKNgrb0llssQEZfP2E9SUZltOxWDdFlZYgdy9oCEHeXjnhPk
	Q3UM1xxxWtyn9fbAQDl4FZjhh/hWMBKIwp7J8lspKkGOR5CxS6NGCzfKHpP6Pi+OeeD9RU
	hpR/l0yvETDn+nBuYtPjKVhQoC/bcWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331250;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T2VJDo367xN80EsBBxR2oMhi+zknii5L8x9flIrYDrg=;
	b=SgeRAKhXOIo8+ZBij4KbeBHU5QMezwjXUyGE89drab0u7yyTNOAByO6jFCQcrzhjjYAmoa
	zn0yq2IDYDjEcNTy87iZsNdDmZ30AR9JT9Uh4xH9pgcBxon2dYUHWUFTGJlGCR1q8HEvjM
	CZM/IjKE5LtpYu5FEQdxQr5agNQXyvg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C6ak0DYz;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 757EB40266;
	Tue, 15 Dec 2026 10:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5121F00936;
	Tue, 15 Dec 2026 10:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331249;
	bh=T2VJDo367xN80EsBBxR2oMhi+zknii5L8x9flIrYDrg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=C6ak0DYzjlRIwtnkLq6eogGzWQZR0SlWcpi4ml9WjN/3RAOLYjgV8F/8dFELjVqBC
	 P9RARYrqbLi69dHEgBOefgxzTi7mG9eePLeAj8F2eGSnN+LbqCXdaM+Uj9Ijp8Sowp
	 t3TV9ehesX5ZngJ4VMSGtnR4UQh3McoUPgNOElC4Z6yY/4yfhpvmY4Wm2D2yCgU66C
	 fEM+Y0kguJvrd2iixORMRM4nju/I/9ffCjtAvZ0XKGk0kVu8Zl9FkkdF5UH+6iBTje
	 0E2pV/9+IvXNjdHYS/MxkTvTAgRTliANIZFILIyQdjuWWCJT3c/bouBtCGelqHzY2W
	 UbVep2Y38w5Yg==
Message-ID: <2ddfe8bb-c2e3-4f95-9758-291099e91866@kernel.org>
Date: Tue, 15 Dec 2026 11:40:31 +0100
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
 linux-mm <linux-mm@kvack.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org> <ayAS-KtHz67wcL-3@gremlin>
 <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
 <ayAgcJRaH1a0eI_T@cmpxchg.org>
 <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
 <CA+mpNMn6huYj8u9O+zdm1LQi-c5z8+GL0z21isrY=DAwRMyYfA@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CA+mpNMn6huYj8u9O+zdm1LQi-c5z8+GL0z21isrY=DAwRMyYfA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 57FED1C0004
X-Rspam-User:
X-Stat-Signature: mm648omx3rmbow958nozr1frqnhpfuwg
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797331250-796491
X-HE-Meta: U2FsdGVkX19kDIdRbG+Nz7Bk1JqK5WMqm67PsaC2ner+mCwMya0G6oziG1paqNq1N/TDKSs4aVfVj7dpNJem56WRlA7/rEubNlls3grrJFiotnCsMNCeF+bXBdbCysHG8/jxMJAv5wrzSN0a7TpU1z0C6WPW8k+etRY3UsQlda3nA3be6jvv9Ze+Ts5r4Nahadcg/K4WxFmjA4Jmf4dKLtpC6kc6iVtM1709ZJyHOAeVXtwKj7KXFGKBbXCF7quRFPWLxhxiq9+bhgScppxgv/gCAT2X/gUULqs8TWAOobjS+CrG+7sM6/XY6qu9TuBQGG/qt4zw9SfB/L8EUmqIygk3Cx+Aq697ALTFe8qIP+RS1LkctKPwn4gLfKdDCCfiEfMIdTyKRzVV0X1e9cDuC8vk4VIcTIL5Ua8bFPLRIaPhMQDdRKs7fPFj8Q4qQWGfOIF6PQ52rL5Q0nZDpBtwY/DHuPfzAwrxNSWbLHhEJetZmiJJlgVvCvVRT6SBpn5OW+OykIeDA722INLl+D9JCEiiUYh6Bwjkhzz7LtT36+rl7gWRxYc5c0reYF8/dNhYaHIvcwIxRY2YikynGHfV84nf3WoiiVtxZRrGKACMFNuk2qe7aV7eiLHTotZcwD0ayyos5JPcySwkHKm+AkEVmGZOPmyvY21Zacyac7hc/kwjnzGzoxui7E+3JGE4uDGPCu80w2JsbchQeXZQoa80o2rYq6u86zYngaleta8afhB2c9G/fgqJvwcFDk36a2abJm79uKACDNyYaEm2ov/fpUaa9ZWA997qQmwzn5mr+RXevpEpAIw9SPTJz5+RUNVV8cTf+HPe+Aj7U0BXyqE5ZXkB98L62QVqoWeC4mpD0sKX+MbWLt+BhyPSSzcrh1sKninpLlEfV4H4JIu74ik6K5ndK+8FD4g6UoNxaUoH+ENiRiMS2wf9CN5vHINu2doRFnLNJhPhgMiQhhNrO0G
 rIFfXIgA
 /mmjk8vvJCeBNR2WZVHMzNXvQXhVm93CqUl6Wqsylkrjh/yorYuExbP31uNSYlXpC3r3xweFP27l6/1gHXeQtwmILoJlaFkyEsCEIAuNqgqbhwH56Ld+zLKn/ZTuDPXMTHuPCcIBWp7oAWI7Q9I3ohA5kH2HREvmKlQwavTVbmHPqQdT/csDQHDN6aRvfGmkyxDsUySNh0pwgK91oA2gNOjp11DH7j5uos6f9cVcxS4X88kEOehqA63kePYCg4GIvDAFSrJfzMFVH3K7dG2+S7lpLEQLIeOlDGrTr4LABSlNurEgMFXVVeYgc3cnQYREExcOKYuhbxIKUvz9UvP9iAaLjXH87yHL6y1EWFUXGQAjIhcbj4kMami0uWVHN7i4vylPKYFZMZkyoQwsJWqxgGHSi5skpEhxDieMOkb/U4UAyVLCe1V3su6VGFuz7x+Hk+DHEK2IayKd7Vk4adv0ZWJeyBsdi6CDFWVK//U6wsGG5ri6H8ob3MsFEKlhrqHM6NLwFTTQpvxs822RieODvZlbCnsC8FRiiuCu6l/Vj6fdUdoE8kK0HLzQbBNM71A1L7gOV05pij3BbTFgVxSnl4Fl76I7sdKhU0EVt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 23:44, Johannes Weiner wrote:
> 
> 
> On Mon, Dec 14, 2026, 2:58 PM David Hildenbrand (Arm) <david@kernel.org
> <mailto:david@kernel.org>> wrote:
> 
>     Let's see if they manage to even look at this email :)
> 
> 
> Ha. Fair enough test ;-)
> 
> And good point that there are other ways to subscribe and filter for keywords.

It's probably a good idea to CC people explicitly when you think they could
provide valuable input on selected patches.

Not sure how often that is the case in zswap, just as an idea.

(that also means that people with little review time actually only get CCed on
stuff likely relevant to them)

-- 
Cheers,

David

