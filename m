Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0200F606A334
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrluTW6t
Received: by kanga.kvack.org (Postfix)
	id B81F56B05B5; Fri,  4 Dec 2026 03:21:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B32166B05B6; Fri,  4 Dec 2026 03:21:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D2796B05B7; Fri,  4 Dec 2026 03:21:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1816A6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:21:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4E39CC0277
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:21:18 +0000 (UTC)
X-FDA: 85505605836.21.32CBF86
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6939D40010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:21:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VrluTW6t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796372476;
	b=PwDih4mCM6V+yz2kg9xgvDGOmb1xwCtH18DCjOq+tit25Ft/E8jPfNzaEBO9y3gqTxLFLs
	CosVYthSfegGwOd+RjCUsyZqWnc4vNkoGhAiaK6Bc1LgY9G2wcOAA9Ur2mUX/nVhmRWSSO
	0Z/i+NWUga8yMqBHngsSltXBJkufA2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796372476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xp4jKUyE4w1PE4Ng43iRKzDjHtiD9PWwXaSaEjIJiCc=;
	b=GysfRfFswhVxjOynRnd83daI+lzbt+ebIZ5Kl9kl8MSYcplPRfIYRtJmB3bDLLXq7VikvH
	AUijRSs8fvU5juEQmZlTmI5WqPDCIMb556c0yqqC/smLuRaw3q4Dh06cIgGGaQwoMSOp+s
	VVrHU2lJ7BvdLuORTvgXOX436FoZ+S8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VrluTW6t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5BC56404CE;
	Fri,  4 Dec 2026 08:21:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6481F000C2;
	Fri,  4 Dec 2026 08:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796372475;
	bh=xp4jKUyE4w1PE4Ng43iRKzDjHtiD9PWwXaSaEjIJiCc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VrluTW6tRjYgBh/bt+6K07vwbRu/NXjOGGEpA3twxg4DMGyiPIJ9HaqZRSaYMLbyG
	 5gCgfLi4azZQJNEHh5YFy3g9w65gHLRF8+PFAsFPFdn12q6u4jVktYK9GAq6pgRveK
	 yi68iQyduiZL3pHKACbXWh+VyEAxVE1prDJuXfI6zGQahoGR/VBP943HVMnWm4n7K/
	 LkQr3tsNc3DdM7OsksvWCJGOf/G2/Ef3y8HFNOM4bV03wlril+vWHEKUJpS9UmyqPg
	 yzqG6teqQsaQ9R6bEpfDQi1MKJiQFFSc9CRme84GBVuc0PKqaYcWZzyzlJc/2tlhaN
	 arp3UfyWiel/g==
Message-ID: <e39a2240-4abc-4076-b916-564b392cb3a2@kernel.org>
Date: Fri, 4 Dec 2026 09:21:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Content-Language: en-US
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>,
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
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6939D40010
X-Stat-Signature: o8g7piokgwf66mcs41a13bbpm7id3wfb
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796372476-555876
X-HE-Meta: U2FsdGVkX1/w+4EtHsBw9Octz+kaViYGrrhAMQYV/4zo6SepzB6tnoovmvdLSVwOm0+/Jr7Afayzzn70xliC/s+lcN5gQm0KLvoIH4k/3sIscinUHq9/5IFyp6Mrqlf3k6sF2R50lmxemxvyg8NQMgdDfAf4TVzz129euY9agBMI3wgAS2p8p6JA40V99/Ph6BLJH3E0cxMa/wd/R82ZL+gmi/+6rRSIbQ7R04g3537N4MuXiG4oYi9XPZY2IpyUTC2/T+w866CEh9AOPql66pebfSJGuL5QhuLlh3RQMspf0CfFF1w9yNKPcjgiU6URknRTFqav1mEWloQUmUP06nVKVh3VdGObutGwxpFUg++y+q1Gn4pVYDLCQrknnZTfxrUeJQiD3lSBa9XXO6AZG6pvUNVaWvKGfyFoPxrldwrJd2kKDEyX9jJbhZocrzOrpzEqO4pQQCic7IWN9aN4SBWxuB8IOmD8eGEb+10JOhGutFQC1FrYn6FZZ15/wOQr8j6sh/7B1cRkyaY/lsTSSbOp/MBiSxzeSAeH0ON42GFUwdSFdq7dMXnU9l5MLEQ+smvIMk07FXFMr/NpvDUU+73Mt+SdKzAbsC6+1DlYG0lMR9yYHIYRieYZQ1Ot/6xFELlqHf7aLAm+9RN4f15cMsIYwgtzkPnEoPDwfGLbW3esl+QhArSPSyf+sBmFBlywvHagahelC/4gRxdTrwCeSyOjvtJ8zDqR1B5cgT/70uFkFZ3yqpXw233t+ayXlnZbdqPChvQLqyvXm64mhIQAWABb89whIHyNd5xfDgDsJukGe0Q+YDQEdwiQr+kLrTlBH6Y6AJapnZ81djszD1xentryWDJRvKquP6S9brzvi0YR7+P5yxxLpet75kbteD87vz8Up4bDI7Kkqkeqdn5OBvH9U+kgxblGoZJdPVev+KTygtN+KtUCg5zpgvdNvxEodav7HYZIAvBaBGHXIH1
 /XNyn2CE
 7FC+iBaTcjI5lXgtY+NWxia1cI40fH3PTRP1zt9pD9GElU44EZqeCCQP6hb0rwUaFzYe/kv1bH50MRv8gIt6mfTG+YsKtecHZ3QocvXxYfEdEShTD5AXJVjgYJOSaTgd73lBKcsvELAZdTmQUqvRS3S/ydqk1MdcuU2qcFQ7r490UvPJPzt2f28jU7eZkBOBgvlB+7hqwnQITq77XUKoLTusp1MNOyS1yrbAXyQbdq9Fn4p/2C0rHW9ab9VjdmzYD7NXVxNaYEvUgGtfOnrbiXOouNynGZqpt9opaYwOK5RSc8tFf+vV+YEnHcJNyQyR1M8n/dDYg448nmA0/Wspd3UKD+68DL1+/6kgPOruy2WyK7vRFrDTvu5ag2ofihlvaKbDGlQfaGYf1Te7l6UFZLRgyfwybLq8+k3QkfYjnZhn30vPD21xu6hfkWTwatBGjGJ82i5Uu6lWobUAukd2kJ0bBjSriiTJ3SDlTqH3daynou07QsgcuwhX6t3fRPfPQBcKsrvLLDNkwcrZQFY/wbcJ7JiJ1t0tzQ4RQoxhL40woqUgl3cuhKd+/xuL+HFxtCglmdfmzpSDIBso=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 19:58, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.
> 
> Therefore, this series removes maintainers and reviewers from mm entries in
> which they are no longer active, based upon on-list activity over the past
> year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry.
> 
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over the
> past year were considered.
> 
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

For ther record, I agree. As for a formal ack I felt that I only should send
it for the part where I'm M: - thus slab.

> ---
> Lorenzo Stoakes (ARM) (17):
>       MAINTAINERS: remove inactive per-cpu maintainers
>       MAINTAINERS: remove inactive memcg maintainer
>       MAINTAINERS: remove inactive memory failure reviewer
>       MAINTAINERS: remove inactive GUP reviewers
>       MAINTAINERS: remove inactive migration reviewers
>       MAINTAINERS: remove inactive MGLRU reviewers
>       MAINTAINERS: remove inactive swap reviewer
>       MAINTAINERS: remove inactive KSM reviewer
>       MAINTAINERS: remove inactive slab reviewers
>       MAINTAINERS: remove inactive zswap reviewer
>       MAINTAINERS: remove inactive KHO reviewer
>       MAINTAINERS: remove inactive THP reviewers
>       MAINTAINERS: remove inactive userfaultfd reviewer
>       MAINTAINERS: remove inactive VMA reviewers
>       MAINTAINERS: remove inactive mm core reviewer
>       MAINTAINERS: remove inactive mm misc reviewer
>       MAINTAINERS: remove inactive rmap reviewers
> 
>  MAINTAINERS | 28 ----------------------------
>  1 file changed, 28 deletions(-)
> ---
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
> change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
> 
> Cheers,


