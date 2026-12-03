Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BF53606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXvvJL4p
Received: by kanga.kvack.org (Postfix)
	id 74A076B05B9; Thu,  3 Dec 2026 07:45:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7221C6B05BA; Thu,  3 Dec 2026 07:45:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 637FA6B05BF; Thu,  3 Dec 2026 07:45:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 36D576B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:45:12 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5B0AD805CF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:45:11 +0000 (UTC)
X-FDA: 85502642022.21.A50DE45
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5D45840007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:45:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UXvvJL4p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796301909;
	b=7SklpYqA80NMK96OYyb3cLb7TiRLLHd5gF9bcdk1GD/vqqsrcKfo9/Gsw0uQdqLkRaZb8A
	lHGYX2X/zUgROaInDHtYf/kwKKJCGenAMg/REApLepHu4sc7sHc9WS/rSNSWDFdxah8W2B
	cpm3qF8nHamkFzSajCioaJzgzWSKyaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796301909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GyOcGI5LcUHgA/mKqqaVH/W0KbQWqUWkgzp6EV7+BX0=;
	b=rXy31X20Or/GzIUyXEOwu1Lw7jNzhz+ruynhyNri2xyJlprMHvBR9C4vNLUZpLC81+3lOG
	nkPsTGRiupAW4VR1Lz80LA1r1UgU1GZZH0XQdoFnPtvqpAS4FV/9LY/zE794scqcizZtDM
	Av7oy4hypExaxaYSotvMEE14XHqIPeA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UXvvJL4p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B09445480;
	Thu,  3 Dec 2026 12:45:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735171F000C1;
	Thu,  3 Dec 2026 12:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301908;
	bh=GyOcGI5LcUHgA/mKqqaVH/W0KbQWqUWkgzp6EV7+BX0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UXvvJL4pRb6uIHHI//bAafJM+JHXMoA6DNenA1XGgR74cmfYF8Sedi1MgD9JdOJO1
	 faDAdCswvVpWT/DC4MjduhTAW6ca+qR0m/HwG/KtAoHxR50eihYmOy3k2iDX1UO0F9
	 FhaLQk/ms0NdfcgFmyV6d3GApONabqV1nzF85wcFDpThP+2vw0oqFKgzETk1JVmn5R
	 /skKK1Hh6IV1fy5FQjx08/WUuCZxZkUrviz5i8DnkiS9WjnBWUgZidixTQspocPAhB
	 dDq98Lam0ExK0nPTlTMrSoRv1/pYR7QWnrzgFVL5w5u8bmNHzRAeeAJ3yw/GUW6r/w
	 QGOeO4RWgCXgw==
Message-ID: <c566838f-418c-4322-b033-19ae21ddaad4@kernel.org>
Date: Thu, 3 Dec 2026 13:44:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 29/35] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
To: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, Gerd Hoffmann <kraxel@redhat.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247752@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-247752@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5D45840007
X-Rspamd-Server: rspam12
X-Stat-Signature: go9ahqi3tchhyrrb4gyzc9en8gde7u9q
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796301909-336055
X-HE-Meta: U2FsdGVkX1/tFjduNInKOTrymtoCvGKYScU1I4hSi91su+EStA4G6i6tJ9aQpe8qawUuWclVbVw5mLFvwcKQLR/8vkYc1JULoXcHVY2Yqxc8kjiw4vXtkhr67VV6UOLA/NeFMloDJkdJQ6L+RfYOIAUiEbRbcqP3r0FQYVYSa1ZUenJxUizK4GyKWFyfQD7a+2tIkBd/S+egdaullZIuJTN5Qio34qhXTcGU2TXxLaGrKuOhiopNri577POTtyIFAWHIVTH6aIfUdCc6kdn/vLu/1/KizDf8754KfP+6HIoSV4g21flt6VoK/PRGPOoJtP6TaGM2+ZDR0MswKyVOBsLUCKnZyw9GE/Kuh2sBE6W0DsTQoZyY51T+0/rvenz3L8vFqhWNWg/Z0i24oE4+wbA5s8aLhQiyYma6FVDdpS9FoaEdsM/sTWTKQ2NMyMcSYCCtcmjud6y3w1xSoQEFfn0A9jVWVuRhQSc1vW5tyBw5QuYDnq9bUR6jb/qYbRC0pdSZ/hMrMIAjSfMuhBfZSZDZ4xEDLUtOz3xhS0qgVGWSgYHzZTeIrXxpEjTcnG6//oQ6tjzyI1Bzk7RUrs2UBEqFwanKXGsONSEipx//tJNZ4MPJzfklpkI5OpJHkXgZ8Z1osiY4pIz/sU+FtkSTOdQnnOqO9N0cb3JRnprPqfsCfyZFsb+CjudrvImrA7v7U8/FXEwHYZOl/HomQoRX/nb+iS4CR7gP8one4raiMMdXCMomfieUpdm/8fxAOlK9zh7GBNgkeiW+JXx1zEZbbxm35ve99xfadmMQoNJTUXIlSol04webz9efhKpsjoHSU/Z+2SO8DvsfifvP+GPtSOqhVA4XH74PlRMf1FiQPZ+gg+uF24r3YBTIkK2UAsW/DDP3+LEdyvp41urH5h4LZulnIww7QltcHjgp3hWZZ1VKivIpMJ1QF/EjaQgdzBxgIflUYTPXeRakT2u6hD4
 tTqn7ci9
 QfsoZIRxCfCNHkddWpCRznSdAfUsRr6IRy/g9yBKRdTfrlvPWbpScmwtwpH7pyKDpDKYAECqnDBTzm1YTPcrzjqItBNjN/JAljZOcnggvlIiGlKie58TsOPObdGGrfZD90b/Q6pLVuSLeVsMU61+vJBzDRttikP0SDELo4Syn6lhGeO38r8QJzu6n9U5OsnSr0IW6AUlmEqGIOXJ+XE5x0jdPzcvqyLnbp7Nlwci6Bn/ud0B0JTEnw33qgxFRzLxTiVSCw6ozaA/sLpkloNUA/KvIhxZ3lJKC15KtJfdDFcRYz3HMJ0shAApRSNzo/aYkzu5cAxib2wdtOu6cloaGhYABGEncY37Wnblecs1jDKUxstQLmAPh1S6Rzbrrdkq9K09Lhsx13rPIyeM82lB/4OIvoUaai9mlFUaN9O8yHg2Ofg5luBSvUPywu97YesykNaErnDzB6NWqrywzDj8YHiyb4JYcPvXYQ9kfb+yE5JXg/Jj9RzosR38Sqo69vToKxgk5nQCMcfSgY+zgtoPiJnEVBgF2kKO9k5SE7o2cbVK1SAjL2cVHPsT+riD6pyjOK4OZf4wd8nDa1+E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 13:29, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/hugetlb: unconditional mmap_read_trylock() per VMA in
>   huge_pmd_share()

Shocking news; almost as if this is what this fix intends to do. lol.

-- 
Cheers,

David

