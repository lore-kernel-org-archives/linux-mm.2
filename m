Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93024606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT76zq+U
Received: by kanga.kvack.org (Postfix)
	id 7055D6B05B4; Mon, 14 Dec 2026 16:28:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B6C56B05B5; Mon, 14 Dec 2026 16:28:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 556EB6B05B6; Mon, 14 Dec 2026 16:28:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 249226B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:28:42 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 949F2A8D30
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:28:41 +0000 (UTC)
X-FDA: 85543878042.01.BA38B7E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id CBCE920011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:28:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dT76zq+U;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797283719;
	b=RY1420MfF1nXkXenhtkMW3H1/YLcfKQ+21cpS+fc3g7emTq9okpP8DmF1zvJn14Z7QLExy
	uJTN04a+Z3tgAa8W/yw3ll9k4RJzW0F24GwKNnZ+KpCcOKtbrd+dcxEXAhcLOCDsKIv+tt
	l4U9GBUTmGiBqeQuJ47QzjwHI0kphQc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797283719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6TEc/xSIeQbZuQRNitfwuhf2vMjnTTmxpE/AQK4vw8U=;
	b=G7izHimmpeDp00nySB524e29YPeh/AgKCGSCb8+GVIkx4bwIk23cnCEv6WHyLocz3Pkda/
	GwihN9DShWm29xtAnMkwLl1ju2IwUN9D688kr2eLWZmS8XErIzWK0vnWcdn78TYGpxTmBF
	15BwT/2flcLvz+IZO7VcJXZHs7/Q86g=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dT76zq+U;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3806C605D9;
	Mon, 14 Dec 2026 21:28:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8697B1F00936;
	Mon, 14 Dec 2026 21:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283718;
	bh=6TEc/xSIeQbZuQRNitfwuhf2vMjnTTmxpE/AQK4vw8U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dT76zq+UYn0Xl0qTKeOPm7QBLH3D8m0O+xaytpZNQC1hW0Xj9D12DmMn7OKf2p4ew
	 XL5esc3s9vjFPVRggj/Df9PfHRyurMou0JHQAofbuMG7hOwUg3LsGlvJK2D1OF9Pxd
	 h9vRgJyE7ke7Cl1YVvRT/IRoMPWAe91LwTY4Tux3rCXyxLIMDCS3Rrb8l2EswCzmdQ
	 PCadnjnTDEd3btxGSceYT2UDFAnU0p5DEPjX/FiAJGh0hzoy/yO4Ab3WEpzFilGxN7
	 5b4V9uY+HqVqRDkKQkvqeojUXsL9A16oyNgeRJtXgjUfWc8RW0tnrpYtPPNiqzEyzk
	 OIdxMaWw1a+rg==
Message-ID: <ea256a3d-6d34-4f7a-a3d8-de94ee0d6579@kernel.org>
Date: Mon, 14 Dec 2026 22:28:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
To: Peter Xu <peterx@redhat.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 John Hubbard <jhubbard@nvidia.com>, Xu Xin <xu.xin@linux.dev>,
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
 <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
 <ayBROI-tE3jTwiUk@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayBROI-tE3jTwiUk@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 565gtiqjwgfetmfwwjwgc6hob1qn3ncn
X-Rspam-User:
X-Rspamd-Queue-Id: CBCE920011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797283719-358946
X-HE-Meta: U2FsdGVkX18+jtB4NW90DmwF21Vid8eiQHH4x/4M62zVdsgvywKbCyG3ehrfI6/ic+nOqVFLJ01/2990X0pGSEDB+qQplaqjgI2utsWNRKV7mMXLlJTPKAbfrYK/MMhaKEt+aG3OqDY+08NQj2tnLfb5O/xxbGkOZi5J75na7U6pLLpeMG63chjsMVzzsXUUfdeP+Rqcxocwuz0vf6GlNp6WHARgd0/vmHScmyuJfdDpq7yJ582jvATbAFybFbcbDV3wuSNSJwt5irf7poO4kvJmRJ0zxhL2VHLmFhAnvyeUISvQBDxC9t2DpMfUKM9PXjLL3swgWoc+3msj+6WSZoNRttjlzUd5huy0w+zpaMcdrgAevffkrPHClDK2UBaZIUJwJ0l4r7ukYtgsDPimfbgZ3N6h1t40STa2i+Cvg8GQ9h4THur1w6vrP4togKdAQB8trBGK+oVE2v4UIbi7hjI1Wp729kb28h0Mvsq6MVi1lIzDdscKoczvj1PJEzVr+hN8sqwMWDbrmgiGz3EqnV7tXuDTXL9ejBX7hFC9KfoIwqeBktjNjeh0sR8MmGtrI+B8JPPdrkEECYMPcmNnYBLov2o4jK60IsLk0xAli9+Kowk9UN0w/9oE1Z37K/y6hMTcquluvnOvW+ihT8xC5+oXtl7pH4/qYPQ7W9MlNu/6+F2s4NBbD4ZSQBt22dpL6OtkSYD/usMBByiZmbxelOBfxFYDeawmjzRI3i0tbxHTtSnx0vrKpWhPISGL1y+9dVcvrkTYXG5W7S5mb0J6NHDoZHbanl1NPsfBhHDji7P21+OJD7Q8RqwhMQNrLh1sD1facbuw1tg13CGxnUqeNbgaOaj3DbmDfpnFADFr8RNN/5NpHoFcXpLITfK/2ZvgoYQAiBu5AH73/HuUWXLyHijkA5vvvzf3GF9PzubOyvU51D3/tUPeNiOp0lcmzbTC9iDVNpzc5K3ktTD84Vg
 oLAbpZQ+
 Aj8mgU0qFQUMNccqA+gKN7wS3iFVhC9Zifo7JiSweJ7tieDAlUxCd4rfY8eP22RwhLNKQCAVPKV3Y+Sztvuoi+0jyRlNilEa26U3VR3XIFLdKMvjIctxXCCg4I3XiIh2dz3CIm4ZL6/jpg+sqXnZcG/qVfkiBKK37wSaiSSni/bCVeKgyDItvK6Ie2iwmLfMDJLV8ZadN3T8Q6VlENwr50XdhoY3q5y5EJZKfu1gCqeXSKz7e5186VSs0LxyfdxMwZ8iNlm0HfcQ2xEWvuxo5FhxcE97h4x7q65UY2KYlBnr09xjzB1CCBIs18ipC6sBX4DYZQrhfOollsme9D3c+CktDYXqUAqYVIp9xXIaaVJdLvryRJkfpMG9M8u1gM866OYwYexWq6epAj+e8vo8AJACzf5ODYm9s9WQXcLd8bFN2kyxyCxP3mpkBWFRQD2L9MSRWi08WiDl/liJLIs7XH1YmW3qZEQBWNvXpEW94opdRKFqyEjJBJ88Bs7dQbUiVCgnZXJERzO/8S1xv3EB1hHkSdGb41Z6K+lFENptWcEFrD74HphXim/oZww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 21:27, Peter Xu wrote:
> Hi David,

Hi,

> 
> On Mon, Dec 14, 2026 at 08:58:32PM +0100, David Hildenbrand (Arm) wrote:
>> Let's see if they manage to even look at this email :)
> 
> Just to mention, not responding may or may not always mean people didn't
> read emails at all.

Sure, I think I raised this elsewhere already.

And I am arguing that people that don't show any sign of life on the list for 10
months are probably not the best candidates for official reviewers.

We shouldn't have people CC into a black hole. There are other ways of
subscribing for lkml emails with specific keywords for the ones that want to
stay up-to-date and cannot contribute by providing review.

> 
> IMHO, for this specific entry, if we have the sub-maintainer saying
> explicitly some reviewer is helpful, I don't see a reason to remove it,
> really.

I am sure Johannes can defend his position. And if he really thinks that that
entry should stay, sure it can stay.

But that's what we are discussing here. Because if we are not even able to get a
reply to this mail thread, after 10 months of no activity, then likely the mail
address is dead?

> 
> If a sub-maintainer cannot decide a R: entry for one's own submodule, I
> also don't know what a maintainer can do.

lol, what are you talking about

-- 
Cheers,

David

