Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FD67606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCrNjQmV
Received: by kanga.kvack.org (Postfix)
	id E21476B05B2; Thu,  3 Dec 2026 16:06:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD1AA6B05B3; Thu,  3 Dec 2026 16:06:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC0876B05B4; Thu,  3 Dec 2026 16:06:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9CFA06B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:06:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 184D114014E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:06:32 +0000 (UTC)
X-FDA: 85503905424.15.FD8156A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 33BD520013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:06:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HCrNjQmV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796331990;
	b=d5Ytp4a5gncvoy9m71un4Mz0n4Sd09A+zXWYvyeRdc8BKfvKKjy+jT0nMppjUHtwXH4sR6
	3lnIznUyCLH1x9HiCezu+kI581sG1SwGvGfhTwWGqgSKzCZZLfHrMt6/ktXAHC/ts/ciDZ
	InbRYa7Io4cshhsWD/Eyj+99ciGgiBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796331990;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PAk5cs/oXmv3a9c1Ic3c57s5wnJBTqEXecTpAesLdyQ=;
	b=l+cdokFRWG3kkVXv81jiTPoLqHfiRI3+gvMI6kmzt89OAHROqA8ePmhW11RYeFo3MGS6qJ
	Cb5FbcsnLOtdu8WgGk2muZOSI420dcL7RbCL3XxQRqGPS4uiu5p0yu+pavD3n7fBPiJXvB
	xpHRlhDCk4tKgQkiQ4bQo/02Ngs76EI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HCrNjQmV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5617E449B4;
	Thu,  3 Dec 2026 21:06:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1161F000CE;
	Thu,  3 Dec 2026 21:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331989;
	bh=PAk5cs/oXmv3a9c1Ic3c57s5wnJBTqEXecTpAesLdyQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HCrNjQmVyacqfxZj7tUxa/Dvzo0Ka5ZVHXJMlStf5+6SF1DzGqq0QqMIPcZAEuwqF
	 CIHut0E7ZVisOO91p+5TnEWAFcqIvAYVI69kcWdsxUlGhrs1FhUx4GwMVGvP1NmCQg
	 SoAp7U/DEzQmBMk/A8+2pUrt0G1X1ovd4Z920nptoy1A6zNUvUQBnvmVTrOIun3iBH
	 VsBE4bFnTune0COoBEj5hYUHGH5B1StadaSYqOZ94pND8Gqg61Fa5i32437x/L+Chl
	 5qVh0LN6HHAVfzuoZnHSlyBdnYzU2ZAKIWq9s4BfguGVJMlXjXzvsEgxLtfAjEYZ/h
	 jfhOHg+Bj5Kmg==
Message-ID: <e56857ed-e1af-4fcd-a728-94f60860c2fa@kernel.org>
Date: Thu, 3 Dec 2026 22:06:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
 Zhang Peng <zippermonkey@icloud.com>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>,
 Sasha Levin <sasha.levin@oracle.com>, Ingo Molnar <mingo@kernel.org>,
 Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-2-994d587aec8e@kernel.org>
 <axB7IBBaEEbsMrgl@gremlin> <e22f00be-8914-4b42-8377-07bba44a5fd5@kernel.org>
 <axG2wcIK_oMR31bR@pazuzu>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axG2wcIK_oMR31bR@pazuzu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: tncsngyrmoo5gbehihhu8c3gooeqed3d
X-Rspam-User:
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 33BD520013
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796331990-283949
X-HE-Meta: U2FsdGVkX1/wuOJJomWZspn7rP7+JLvpBOQtdktRoGFxMH50g9aEyxI0PgbB/EL6kTeZjT/hKA2AeiS+79ZeCgqh4xzsHYmh3DkXnb5l1JtHl/DmllezVY+FiFUxkWODUs6+yqhrOUek520mOL6VBtJKNuiwKDKe0nuw78zhQJZxtApso4i2WT08r4VIjeGQd1xqn4bj9qO+tRH4NNinUQY0EcE3NrWs/4DQTvY3lBMZtbWYvY5fus+zQMj9qE/tSXt+9y3uxFOxOjKs6wIlwGKnxeXS3n6Sx11lduZZnIU72h8bQMYKKX+6u/uCrEzPzwSmmkjLsIl6of1HswGC622fN0+GpucXOX6yPOHPllmiK9khdPhbaPzKQVXxEBtHsth6yyuIxBb7s+QdamCDJ5+mtmgA1TdqqvxXFyvOxB1Xz/1Lu7CE5IkrF0BqgAfXJK4ROg5PqqvutNHqHicXTxYD1Xs6Yn3q8pX38NzUAXtyGy9FZn5gItaaDqs886b7mgEowYKdl4LfOtbvjIUGIizndOSzQJE73rAsSThBmmPKv+w0lDRTd7KHRY/4LGBuM19slDlq1/hz1dqBGTW53rylaEDC0uGN9dgefaxLi1LcMaMK804JSngFuYra8j3oQ90uFJ2JzumGiyJtt6fz4CTLIsjGkwabFZFUinMYv+7ZB96cUF2MCnE9tekfDChqsFwbJbgcpGiDw6qLnAl7bT/dtXcmLSolChagh78LXjSIjNeSLLjAWDoPtkXVcIeQ72T52PcZUd3EtjJO/68DXVc39CaSrxIn/x0Px1pnhcpBOPf4Bk3zvHfvtjDq9mwwwTvjHRT1AVe89K5UuIep2U/PxxW+ByMmrMyyRMkSOmUwkMmIBfleyzuv9iG3h4hFNoK+ChSdKzwA9Stkp54WQQ7T6Vl1XWjnnQGWThKDy0VH2PZbsZ6Fvu8vXsZyVLOnq+9GhEZUJrCcOSgCTuC
 FSqcVzwQ
 sOsqQbNGOH+F7CWduZ3Yvf4EwNIZo2/dQhKjbtUPWAaaoLJGcnxq5PLy1JwNRVMEX2yYwFVG6YI6IJzZxTpekRKf/Vss5CVHV+rAkj3lH99pL/oCDuPvtNvJS/ybimXfD1NjH1Cui5yxxDJUU7hG8II+u6LL3VoAHGFFqrehk9gP5bUXhooeonPAbb+XkZQWL52uU+FMd17lauu+WAX0dHer3QZ60DPELTvV7Tx+XJ1GX0d8Y2P4N54edybEUTidYIUksDoFBlDhhTk8nOW8LyVbs8wXWSqbUQYerezKR09sRva1oFTGKYvkglguP1B9KdavDtp0gNIxX4xYeCUsappmcKWbFVwk+xlnbGR7q6ODaYbEjrI8Bx4jEpyrZSGCLKBj4WeSZWN9cffQptCojpZuK6RhbQLkGEY2shgmKLmSOm9wGgNc6IiJz5Qu+GIYeasB6PvuKhNGpI0PDe45v6CShgU5Yoewe1AKbb7ZgQKeKMFB9YN+o9aLlzIJDfa5dlfpVseXT9TGEo+w97kjPxsY2oZBbgB6p1m4gasUD6++mdhQy3Niznu5qxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 19:37, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 02, 2026 at 10:35:59PM +0100, David Hildenbrand (Arm) wrote:
>>> I think the rest of it needs to be chopped up to be really reviewable, or at
>>> least it's late here so :)
>>
>> This is not really the material you're supposed to review after a long day :) .
>>
>> If Kairui, Zi and others that are familiar with this code give it their
>> blessing, it should be good enough as a fix.
> 
> I think in general I need to significantly cut my mm review load + focus on
> vma/rmap only really, so I will leave this to you guys.

Your review is always appreciated -- and for something that doesn't need to be
backported I would completely agree with this not being the way to go.

Firefighting mode :(

-- 
Cheers,

David

