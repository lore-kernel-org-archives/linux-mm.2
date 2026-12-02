Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 851DE606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqx1OJ9Z
Received: by kanga.kvack.org (Postfix)
	id A87146B05C1; Wed,  2 Dec 2026 04:04:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5F9B6B05F0; Wed,  2 Dec 2026 04:04:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99BF26B061E; Wed,  2 Dec 2026 04:04:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7D3486B05C1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:04:50 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0310D80205
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:04:49 +0000 (UTC)
X-FDA: 85498457940.14.F431A8A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 51D1C20002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:04:48 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bqx1OJ9Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202288;
	b=rIR3D6XAm/MSv/fYbWCYMhQ1xRGUw9cgx5zepG87kvk+DSReP3BTbaCk6xnuIKSC/XzLRh
	QiBBsPZf24NfnKyJdOQPy0WI/nAdUacjFE+x5vuGqkVh77Ml+MmAPdTZzyntIkZpETC6Dk
	LwyxKVaH8kae9uc7KpF4Mj6qLdakTaM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1Yy/mBueog+9Xo3Vew0JemO7yhnhfLcTOOUy+7jTIlM=;
	b=7jqA2DH2e9JD6kDF0PuO8RRkdADdZMs7GGuGlNQvWZ7DGozg6flFnGNj/yoTOo3EioEV+P
	S0cs6CdaYw+Lj/DbLmnSCMppDTS1vKnDJcKc91HYIRyvZkJV0J8nzQY+rLvrlxOxIfoye7
	IFGDV3alSFJeKiwGmGm74pcOK/Vob8U=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bqx1OJ9Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 80273419EA;
	Wed,  2 Dec 2026 09:04:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C821F000C1;
	Wed,  2 Dec 2026 09:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202287;
	bh=1Yy/mBueog+9Xo3Vew0JemO7yhnhfLcTOOUy+7jTIlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bqx1OJ9ZXdE+epFJZWoc0qB/xhktgCj2wp4+wX64cF5suDEy/7tmOq+w56TKQppww
	 DDk5J1UJBn1U0JNhnF+ydHNKE4Lfo1NnIsbLXQqfXRSUX2y8RPxp84uA6hqqe1R1n1
	 KNfdtR37I/GsOJFTygbXSs+x/b3wSuNCkXiasnq6SUEWsow2Ybem31pZO/B1n322oX
	 0EJEvx90O+LC1P5mmVbk6HznHAq/nO2XzX8wOAvICfpnZm0WNeEwEannjD5LUArf69
	 7v1yANfr9rxYh8gR13KSp8WMCsJ4xTgmWAbFgudAgao3T0deJO7jGeyIEiKxUi8BfJ
	 cTFo7YrO+IY0g==
Date: Wed, 2 Dec 2026 09:04:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <aw_eDN1Dz-JG_8WI@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <aw8gcEHjaIDGtV3z@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw8gcEHjaIDGtV3z@thinkstation>
X-Stat-Signature: bnya8z5ntbuyxojfr9gsu3f187d4neig
X-Rspamd-Queue-Id: 51D1C20002
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796202288-979533
X-HE-Meta: U2FsdGVkX18LvWM6B75U4VxZORNVdj7Cl/+b8zlDUfGicLPUyqgLixdvmOhK1b26pMClqKUA+q6TaaxVF6vDJEHedyWI4n7sPEQtoSYKNlh2doZrBVrm6dAvJqB+wULVgZ47pfT0q+OeyaCgQtJ9HQTwq+6xzgfzLq7VU3t8ffcBrtrW2TvJjpfTGeoDBONke3Ib9/IehkuPqOw/JyemtoZpGWfyDbfUcCFpne7tMTy5FYZJBVdAS97KEO0OcqatsfcHTVeja2/hL/jSkEjFV2fdd3My9sbYtLWGeoRQ7aSqdN8n9OHjztBCyobgPwPYRyvl8pSxj9LXrMXuCZC8m62v8YIy35r+KTV85YVr5JEEqxtF4B3Y87AFMNswhct6P9MjIusLcFZRPvuMnyhqVOEApdLCJA068nkIWdpJ94mVJhWsZbyPg152fmUN3MUlAX1tp0TIX1AZfLMIpM+IVT+hCE28SwCvics+YoNtDuZY21FpfQ5oTGcmZ8IpCRqN1CzJrvMrJeEtqd8lGhO1LwyBeJ1GBKSJzXoFZv/r1iJb/Txwn6FCOmdBD7susDTof+X6l8BrCkmjzppwKv7Lb8q2xAH0FqmeVHXeuIC8qHPOdOGbOM5DH6lzj6ObkW3yqgi0qznOdYvgITqqObcOWjLIeFCCZ5YHi4hcg0ijHIRyOUWMJvJYpvv91sJMlYqn6zKDEZqqu+tBOuWBxtpf3dOFhRRIAixIeQyZwBnhrBvFOFRPgWz3cSIR/uTk59QZIduRNlycnd2sxlpUEmStrzAs4+8jQPCxaXJmt+IzK4rQILSLfOPRuLgL0OgHeGC5WLc8U7mvnWWqqhE9xyR1Z1sdPeCpFe7fuuPxceoekaUTFR3M66wnQvG2vmrp+bJLPxJp4URpVK5SsKUyeF+yP3VyeZQhKa9/09p/1ecm9EbXGF5/g4+c/nGPYWbTmo5XBy2+EHkbPg0oh+HKM9f
 s0GAxb2C
 +039efRYP0cqbICklOlWN9FqtAcBCSTikUy3gi6daVuPA6JtF85pPKi5hfU1nby7qIG8Vycr/JxeimBedAP0L263NuoPkZAaPwur/7TGD2Vno4HMkTvSsPeG8VLb4hMeAgDTk2dKGCO0V6fVtg1J3ZNB+cPGL/G1tE/y/czdAaFB0oZyRpharo/n9RHUERpjQFYlCb/twgk2SX9n855X5uAfbP5w4NXBeQLT5fC+BqhySzhOxgXC7ErdB9PxnQq1qQmh42pHBkCfskB9BDp22qbbQF6fVsRWDuUPHmQeYHNnvgZCS7SbtMBLtCuMdeH5JPLSbVldXhohMQUAJZQOdP1i5qM7Aqlofw2EMS0ASUCoaKYkGRXFNdgkV6iKi/bVb2lO5tQfOxtg5/tww1u5faChAaNiBJtJH9hnvFPELJ28JE2sOFoEjqR/Tvc/Xr2wZISzdZUzKFeM7tIr4VGkTDme66dqnd4s1/iY05XTDaG03HAp1pyd5iS1IfWqYYb8ncbJLNmkwWBJt6DTOlvZk1T7MWFB/s/QNSG9d83Y9AwLNtdA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:23:37PM +0000, Harry Yoo wrote:
> But I do worry that we would lose critical knowledge and insight by
> proactively dropping people who invented or reworked subsystems.
>
> New maintainers often do not know exactly what previous challenges have
> been tackled or why/how the subsystem was redesigned. Keeping the
> previous or less active maintainers in Cc list for a while has some
> value.
>
> or am I worrying too much about it?

I think so :) the criteria applied are essentially asking whether people have
been at all active over the past 6 months or at least somewhat active over the
past year. It's very broad.

So it would suggest that anybody falling into this category were not in fact
contributing advice like this due to being busy with other duties.

It's important these entries reflect those who have the bandwidth to engage.

--
Cheers, Lorenzo

