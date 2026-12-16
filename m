Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F3A6606A33F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cb4nhdvu
Received: by kanga.kvack.org (Postfix)
	id A06DA6B05C9; Wed, 16 Dec 2026 05:04:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B6B36B05CA; Wed, 16 Dec 2026 05:04:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 858B26B05CB; Wed, 16 Dec 2026 05:04:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 59E0E6B05C9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:04:12 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B4AE440130
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:04:11 +0000 (UTC)
X-FDA: 85549410702.16.FD39145
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 006368000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:04:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cb4nhdvu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415450;
	b=tuLVLasbc9pbfWPhrke0iyassDwsoSGxcC0Nx3+dwQwDeTPrYHxfMHpmQHzkm8Dsye3dwC
	QHvV1vqZySZlLft8H6uw2QwV05MbUGPgd3ILbOEMjrF2I7G+of4wWybxKWNDvkkdX8Le3s
	Qpk6oc3NMcvzGMoRE8/2ZFEOejoktg4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v3aqhoF4YI51SEUtVMoI8qbJW9tD7w+pr+Q2FgY7DwY=;
	b=dkdUng+4zkFkLc7+ZJBdsD3i96cX4WGPWa9bLKbYGyP4JBFnosYJ5mSAwHwMF2Bn0zzkuK
	TQ+o5PQbCfx50brshC27rYLLK3eiM+mHKq1gVqORS0uiU0NqUPk3UHjaE6vYYIfQmdmxg8
	og+atHENU+iYi7pIa7R5j9kQWWQl7Zo=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cb4nhdvu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7CD2626C7;
	Wed, 16 Dec 2026 10:04:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2241F00936;
	Wed, 16 Dec 2026 10:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415448;
	bh=v3aqhoF4YI51SEUtVMoI8qbJW9tD7w+pr+Q2FgY7DwY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cb4nhdvu7MMXgq3XAo2PLQGl1gS/a1mNxe/B8GaYulXMTyxyoxjjVVBS/x7UZgBvG
	 v4sEAE4Yq82wPHDAtjq9vi8Pgr2cIGR7nkP8TVTY/fPhehSAIkAXyZ1czXJTjAHExi
	 Swh2KEntR6SlAT49qSC/0jQ2R7yb/7NuFn5g+9cJ13Tb+27FeJM/RGmMC9baGHq9OS
	 x04361o6kBaw1JeS1IlgTNyxucOD2J8mb2TcmaQxlTHAhbIT+yyDLZ/ljN4SfuuU8t
	 27lXahHQU2kNVVGlzZU/tVzQ3/iFi+ktv7rSxA3NwNrGJWJT/WBpkLVAadqxjqMzCf
	 mF90SAEvwiNYA==
Message-ID: <b70c7f65-e127-494a-8996-ed160f757f08@kernel.org>
Date: Wed, 16 Dec 2026 11:03:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: Jin Jo <jinjooo0321@gmail.com>
Cc: tarunsahu@google.com, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 dmatlack@google.com, Chris Down <chris@chrisdown.name>,
 linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Kairui Song <kasong@tencent.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
 <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 61qxewp7isb8m3kayift8fjj1wokrbcn
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 006368000E
X-HE-Tag: 1797415449-147651
X-HE-Meta: U2FsdGVkX19sy7MQp1LFrtF/I4XiwS+ynnfHyz+lHr5377+56PZmUhP1z+1O+WHeeGzkQRUFttptWqvCguSOrDksCD5uElAwV63b3HXXdPAXMt2F9TkJ9Y2vGXY3yZxIy0Svnf2gV7qsF0aj4vM0Jim8bqktyNCh08Ec3LhiNpNpt6FWvuQ1v9eVlP+BcENYOdwYP7A456SoeTFXRkWH8UhEYxX7b2/x7xLtSeCYF52Abgiz+YnGlUK+qX7mFzV7MrUYRU2CvfZTCUDtoKRhyWJZvenHtIfV3CEpzELgodlpxZ1ALdURoiG+dn+bRZM7sYyPVDjRhR9XvckcXiLTOFf1E81h2rUDoYvdxO/ok9h1aNzVcpxp5K6VnWGicJpD8rrfEbMwRllUcG2+2m4++6yuLqlBnEjzmIKHa2louvSQth5pLt4/v2OffXG2IPjEHrxlcOkSCONZ3Rk1ZaOEsT5KuDwWYOX+Q6DYGm0UN2SIxy8Q+xEJsZzKWEETHo/XrHwmDSZNxoY0SnuxFx5QBMF2Dsl5tTzgvsOZkJvnB72HzkZw7moYwhdS6iZUI48yTQ7PFDvHYOHRVDf00J8ZICZH8pCIIxUhZHu498Q6d2mrW6yHMIgzr8ZdIvTU7bc52Qa/ptFNcWXSvmKK9vkfMJD/h4xqgyb0gRBeZmxuo8csI4wYvOKNLaoi9/fXZqdcavRNymyBwh2pXXxZOOVr0APMPi78KukheHHnBXT9BRCUYKCXuZyk6hnzHM7WQZY/YxZ/ch5rUY7PlpdXahsNsNA+vS0+W09O1bqFy4MCSxohQqF1rgM4bSvemLoPbm3vAXteFKj+TAkLAil71wZwyV9l6/FPNRcTD4SKxRRDZP7tltf3I8VOvjYnn56H6xqKNQOxmIBHMf9Z7tFpJehFDGHi4CP+4jiNcSZF/4uFDSFOVWI9ph7ogrderqsIuReQfCTNR4PwfP8MdKzxKSE
 f+eugKaU
 L2uM4fTtXVMDmQNLR6JYaFomB/t2kZf1zFed9VdA1jy8GT4A4vHjbWRNCWl63TJyT0fq9RQldqHD25D9nSHqCAvVcXELVH3R+tfh7w7dzjRTyvx858sebPbjJQLQM3k1BGY/KCENA++xUnNhguhfasGmlRUsmsdgNOslH1TErnfuVVMrB6jRpZaR5BR1LL/lkr3dEGFkTMI5XGv7LoDslhi5Wb8089E6mwnB5KhF19pgTtopxNKzZ8vBdspw0BC1k7o3oMjK5DjvpSfyaI/ze9edrYquxh56G6dCRWEDZmBDdQdDsW25mJ5mpKsHRPLTCm3Xz1luaeALTHwiezODkIzIVDhtPwaPqgW0+HEQ+tsQX1Ldy24kRrJr7tV39n+gRpULhlO0B4/0JIWwc8jcZsDb1Qvte/1ENoz5j2MAuThoeFGYcU0B/w2Cf/GKqPcFaNREiKeO6tY3/nzIRSVAmsQeSY1+J4yklqNR8b7N1HKHpYh0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 08:01, Jin Jo wrote:
> Hi David,
> 
> 
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
> 
> This does not appear to be specific to CMA.

Thanks, just like I assumed.

> 
> A similar issue was reproduced on an unmodified v7.4-rc7
> kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
> node, movablecore=1G, no swap and THP disabled).
> 
> After anonymous allocations fell back to ZONE_NORMAL, the
> initial allocations in ZONE_MOVABLE were released. Memory
> pressure was then induced through page table allocations.
> 
> All three runs hit OOM during an order-0 page table allocation.
> The last complete samples before OOM showed:
> 
>  - ZONE_NORMAL free:               2-3 MiB
>  - ZONE_MOVABLE free:          953-966 MiB
>  - Tracked anon in ZONE_NORMAL:  ~500 MiB
> 
> No migration of the tracked anonymous pages to ZONE_MOVABLE
> was observed via /proc/self/pagemap.
> 
> Georgi recently proposed an RFC [1] addressing a similar zone
> imbalance after memory hotplug. The above reproduces a similar
> imbalance without memory hotplug.

Right, but damon is the wrong tool for this very basic rebalancing job.

-- 
Cheers,

David

