Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E2B7606A338
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 07:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PFyiMlNq
Received: by kanga.kvack.org (Postfix)
	id 306066B06DC; Fri, 18 Dec 2026 02:12:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DD4D6B06DE; Fri, 18 Dec 2026 02:12:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21A956B06DF; Fri, 18 Dec 2026 02:12:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E4A7D6B06DC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:12:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 601EF1605D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:12:22 +0000 (UTC)
X-FDA: 85556235324.27.402037D
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0BB8940002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:12:19 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PFyiMlNq;
	spf=pass (imf17.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.187 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797577940;
	b=0+9QXWRAo/Wjb4n63pEIJlyKObZzs0GRx7kEbwWrSzP8p0uXxOkEnUa6nhDhjoz7bz+VBk
	Mnf9aK/cxrHSDOqHwFLi6VjybqitoJgBXe915n3eEVwGkaVd+rrkkBsGfILQxGR/1ceP4r
	8e/5A+eIpHwTs2pEjdIF2bToFtRCVG4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797577940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GDLI2+IItZFcvYjjzHTxV1q/+CfEtkx1WF1AcTh0kcI=;
	b=3bNVPBem/oyvMnMWixXljxCRcj5vgq0JRybvCbgiU+C0RFltP76sr9zez++OhttOhoTE40
	rX5LcLP5RadHn4THvuxpiGoWR/BTeGYPp4qrZG4UGFJZEwHHPsJ0yprR9kLPSjlU8/REyb
	EIxzQExYhI9MN3YOk7/ySgz9yMcddnM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PFyiMlNq;
	spf=pass (imf17.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.187 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lWsuVxsSrq3Uz37xtT4+o4Zs2gKVi7hWL52ZE6CqQhk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797577938; v=1; x=1798182738;
 b=PFyiMlNqyujzks1CN8S5mkWkmeSythJJ2kgfeBTH89yNpylEJiSdN6QmLzPEJvE34h+4fe8S
 3v+fZs1wnUbXe1bZu33VSD+Po0subLYidIY7yWjnqj2c1knxFbeVBl6zxwxr0EXZ8xFM6WdKwXH
 E4DsjpX2bjkbt6ZlNj6Xxdlw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id eb7ceb7f1a037df3;
	Fri, 18 Dec 2026 07:12:18 +0000
X-Mizu-Trace-ID: eb7ceb7f1a037df3
X-Migadu-Flow: FLOW_OUT
Message-ID: <1fcab34b-589f-4ad3-97b0-d2f71c1a24e9@linux.dev>
Date: Fri, 18 Dec 2026 15:12:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Barry Song <baohua@kernel.org>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
 Thomas Andersson <thomas.andersson@gmail.com>,
 Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: weuens4qener6inr7ja1qidro8aah13i
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0BB8940002
X-Rspamd-Server: rspam01
X-HE-Tag: 1797577939-498020
X-HE-Meta: U2FsdGVkX18/E0YWkA6TRy3as33oTKlgrZ3odpbNiz6k+zhV1H7A1sffXfTeXv5bAg1XTEdADBReuvP/UKYsnSfHk32f8YUYNdS6SZjcoMiwZg6BdY8dcO0COmQXb6lHDiNIVMTXpIyIsCP4sTjSPk238Zj00bRP8QmosSUwQDpgCMsGeUHyXvVIpchFkGCDc1Zx6yZEJY8TZRoxGOb/KUmaNf8fGK8olodIvu9Qs78JhgLEeSABE3D3IF1JrPW0Ax+/Wi4WOLo/nidfI6FqnPIdciJPuCLLngppX62yuY4bdd2PcGZbw3sao6YPLfQ2ZkILH7JFskcQvgkuxMuQ/FfTJd3x91x0dEXajgRw8Huztce7pw2vvvEnkAFMUyb7PkQ/iNifgcVohEH1dbwXX7cjObPX+KyqG+lcohedHxkY0LQwbIet6CRFUQtG3lamIYitSNACnliEX14hi6/kAYd+IDSLPeFEDVhQjLLKi/6ZVAxMJ4ZUCQjYgjmrivPniIYWnOMMYvuUpp6Pma4YBdpvngPOAALyzx3dYkAbq+ZgdJGVo2+XVqznVT4ss/CPHSFT0lc9G6JQx9vcdtl8lRXXfRPvxhg+siGjNWJWO4k68VfG1pDE8yB78huBCeqhhqT9DUqUbEEBwxK5pnewtuoS9NN+owjRmTcHb1is6io8K+xj8o2RM8SFVfrmTO3dkhPxURsvwnrdqWTjxTRAHRLOiJdAsYxloZ7uiRRpfs2JhXJFIQANMwtiD/CgoXjsiV7NRM/Z92ggEmLVxACkjYI2G4eD/j2/05yBZb4onmMfVgqaegkIRyu47y0fnGoyXsqVyIs8clCm6lwD3H07CDYMYd2cYwT7SfzADKSSHFOa8w6vuQT9s/auIHEbfEQMS9wHaOZUmZ69N4d+rZvx1U6RMVVhTPSyEcDr7a7N/h7J+LeVREtbHKqScW+ZTw8pB/wlT1VwIh/KI5wXOVF
 5tE3Q8lq
 vq+zPE3MdpnUvLLpLH8UgXZAIQyMYcpTAaI/KOokrFfdH6/QAQMLrBjLIbxcCPbFcyAJPBVFGiuPwfC3kik2yvV8CwhHRqaF584G7W+5LDfPpOtztvVm5xq692hJwa+umfODwXrTjVDNvBxP3zT+QCkYak2c2HfIFVm5e8uS83mFKJWMG3IjI3lphECQ6ZmujJcq9tIRQ/ph3f1zHgZBB6e1i/hq0q7QpcfjJXY9O3O7nE1/mdP//eE2hGtLXzCDLgtLmMnM+krOPg/C0f7Wbogh8Zigj+8S9e/E+0rYxqXbLFNEZgmW5urd2Xcsm3lEpWIFGVBGGQWqUl5P8/7cm4GGvbUACeuJuBn3K5KryMFAjjZ37sgO7qrdGdnYcrMR70yHLxizqChORCczxZhfsqtCdbLr+XvgbVs+WXfxk9GoLEUlg+Yb6yVnDXEiAn5HxCEx/t5pqCgVZpZEaO+FHAxEs/0Dp2xdw9P/TEzHy4Mqey+mnb+e96uLWFnqmD47atUEyd+KYeu1TDtg5PgM6pzdnBPpWDlabTdvvMVDGTXwqFLnO+cSFD1yQiBD9/le9UAay32ZawoavRs/4fLDY2l7MtllrVl6LK2ZGXX0p/VRd8bZGyFO/Hp43dfmY/Lw0CBI23zswMAtupyXyTFpE9hd0v+lXOL0lG3mTAXQgP+/5etbNROM2yp3oTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 7:21 AM, Barry Song wrote:
> On Fri, Dec 18, 2026 at 5:01 AM Chris Down <chris@chrisdown.name> wrote:
>>
>> When direct reclaim has gone through all of its priorities without
>> reclaiming anything, do_try_to_free_pages() sets memcg_full_walk and
>> tries again. Only after that does it override memory.low or report
>> that it has failed. On the classic LRU the first attempt may have
>> walked only part of the memcg tree, and the second visits every memcg.
>>
>> Under MGLRU, root reclaim instead takes its memcgs from the memcg LRU,
>> and the flag is completely ignored, so subsequent attempts simply repeat
>> the first.
>>
>> shrink_many() only walks the old generation, so a memcg which has been
>> moved to the young generation is out of reac. It also walks without
>> memcg_lru.lock, so it can find no memcg at all while
>> lru_gen_rotate_memcg() is moving the out of the old generation.
>>
>> This is not so easy to hit right now, but the next patch will move every
>> memcg below memory.low to the young generation when it is skipped, so as
>> you can imagine this is fairly important to fix now :-)
>>
>> Fixes: b82b530740b9 ("mm: vmscan: restore incremental cgroup iteration")
>> Cc: stable@vger.kernel.org # prerequisite for the next one
>> Signed-off-by: Chris Down <chris@chrisdown.name>
> 
> Hi Chris,
> 
> I'd prefer to avoid introducing shrink_all(), as it could hurt the
> tail latency of direct reclaim. The current memcg LRU is designed to
> reduce reclaim latency while maintaining fairness across memcgs.
> Having both kswapd and direct reclaim follow the same memcg LRU also
> keeps the design flat and simple.
> 
> One question: we already have a memcg aging mechanism that advances
> the sequence when the old generation becomes empty:
> 
>          if (!pgdat->memcg_lru.nr_memcgs[old] &&
>              old == get_memcg_gen(pgdat->memcg_lru.seq))
>                  WRITE_ONCE(pgdat->memcg_lru.seq, pgdat->memcg_lru.seq + 1);
> 
> So I'm not quite sure how reclaim could get stuck with an empty old
> generation. Could you elaborate on the scenario where this happens?
> 

Hi Barry, Chris,
			
Today, shrink_one() only moves a memcg below low to the tail of its
generation on the first visit:
			
if (mem_cgroup_below_low(NULL, memcg)) {
	  /* see the comment on MEMCG_NR_GENS */
	  if (READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL)
			  return MEMCG_LRU_TAIL;

	  memcg_memory_event(memcg, MEMCG_LOW);
}

If it is the last memcg left in the old generation, MEMCG_LRU_TAIL does
not help. The memcg stays in the old generation, so the generation
cannot advance. On the next visit its seg is already MEMCG_LRU_TAIL, so
it is reclaimed below low, while the memcgs in the young generation are
not reclaimed at all. This matches the low events in the cover letter.

Patch 2 moves it to the young generation instead. The old generation
then becomes empty, memcg_lru.seq advances, and the other memcgs are
reclaimed first. So I wonder whether patch 2 alone is enough to fix the
issue.

Chris, could you share your test case? It would help to see whether the
problem still shows up with only patch 2 applied, and if it does, which
memcg keeps the old generation from emptying.

If a full walk turns out to be needed, could we fall back to
shrink_node_memcgs() instead of adding shrink_all()? MGLRU already uses
it for memcg reclaim, and it computes the protection top-down and
handles memory.low and memcg_full_walk the same way as the classic
LRU, so we would not need a separate walk to maintain.

> I'm aware that concurrent reclaim may delay the detection of generation
> changes, and David has a patch addressing this:
> 
> [PATCH 1/3] mm/mglru: rotate memcgs as soon as aging is observed
> https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@google.com/
> 
> Does the problem still occur with David's series applied?
> 
> I'd really prefer to address the forward progress issue within the
> existing memcg LRU rather than introduce a separate reclaim path.
> 
> Thanks,
> Barry

-- 
Best regards
Ridong


