Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43BCD606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tSNnw+NC
Received: by kanga.kvack.org (Postfix)
	id 3A6E86B00EF; Tue, 29 Dec 2026 01:00:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 356F76B05B0; Tue, 29 Dec 2026 01:00:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26CF36B05B2; Tue, 29 Dec 2026 01:00:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 07F006B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:00:56 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EB6F81408BF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:00:53 +0000 (UTC)
X-FDA: 85595971986.03.B3100BD
Received: from out-69.mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	by imf10.hostedemail.com (Postfix) with ESMTP id C4A6DC0009
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:00:51 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tSNnw+NC;
	spf=pass (imf10.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.69 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798524052;
	b=DEPUqSLuS87vSAHOyCwTkTXeZvAVLl86oFWumDZPKR08MiSF1c9wagRIr6gyX/uEfvWmwM
	3JYzj9tQYTGZpjAGqhmmPIEK02jUz3gomc1ok8EeNq72ARbuZs8SNrsHQRmzZ8X09GH2aS
	Rk/cIsuQ4Sqo4gVcbVb4as7o/5oaMMg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798524052;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c7089tiUNibplCxzaJzZwMx9XHcS7m6SrxCoQsoTleQ=;
	b=HC/wyvIDD0oz93MJJjV+nIOuLbl0K2H4mxLN/yj9QmvqQEcNYmbiFzbYnDmaDDCm2db8t9
	A1QDpy7YhHvKqzyhbwI03g/4/sDZ+opSUTmD9gxz4efiiONvqPzUlgFG5402+U9HlCQC7P
	FmItXbogj6wr93cUvI3UMsUMsYs+/aI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tSNnw+NC;
	spf=pass (imf10.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.69 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JTh558xBUHJwu/D77QTrha15IzHylrOrKBv8m9ydK7A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524050; v=1; x=1799128850;
 b=tSNnw+NCN+udDP6XkeO6kprCO0PPCmwKQehq7IpIZkSAg2pMHp7ZImA85gx3od0XMNk29/+F
 KjByeWAiv9Yu+t/OIM/DVNLNFS7jHOXqCi0ACRH67QXhnegfgrqNZ1uAmcmCR6FX/WhHzsII0Ch
 RxiGLStslQgBE0uU6zXmmJOc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0c1b4eeadef74e1a;
	Tue, 29 Dec 2026 06:00:36 +0000
X-Mizu-Trace-ID: 0c1b4eeadef74e1a
X-Migadu-Flow: FLOW_OUT
Message-ID: <b416f9a9-09b3-4d0b-bd75-0e7cb1f12720@linux.dev>
Date: Tue, 29 Dec 2026 14:00:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH] mm: vmscan: fix overflow in proportional reclaim
 protection
To: Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@suse.com>
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Down
 <chris@chrisdown.name>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Steven Barrett <steven@liquorix.net>,
 Oleksandr Natalenko <oleksandr@natalenko.name>,
 Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>
References: <20261224070423.55586-1-hui.zhu@linux.dev>
 <20261224164507.efcfb46663e46483626988e5@linux-foundation.org>
 <azI5_NXmgDI7EYzj@tiehlicka>
 <20261228104019.38383603ba640a05414604bc@linux-foundation.org>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <20261228104019.38383603ba640a05414604bc@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C4A6DC0009
X-Stat-Signature: 6sur643sa9ztuog9z1xw3w5fz4qwk9ms
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798524051-664005
X-HE-Meta: U2FsdGVkX19hl4y201pofuGxdfZwlh+S4akFaxRp/ErQBTtjhy3apPDlUwlgjyJhEAMdsg2UgfFiTQgNIe3FYLUnQnraZFaVZQpz4z3vsto/saVgOMsTRsUTpJ9GekLjAXpZqAcX9zMnLr1ocWDEeJMDFJjYQYp0454ZAF1Ax/QPKjM7fwlPkHN/IRBVcL+dnxlSW2a1x+ACn5LCAcog+F7r+FY+rdQQ7liykMICqWiPppxg4qgyrDhWZ4zken1cMyQFgmNO7WDaW+TARif11R2jsrHbeIIyPM6gMkxdAiv8CCZ7diPx8g+3yiRRjjRdRohRtTz1qa35RIJm9RmPJMcXVgOleSXbffLKMDru3Er83e3CDEemJrCobSZ6ApxSjHWkbKc3yQ4jl3uTCuSHEDw/g1gIMoPaz8hE3rLl8EWVoHVPAeMrgYTLcISGtOn3FvhjF0coEzqt+wNamEHSmtTHVCvzDFWhaQ1yobZPZknGL+xEEG7ERJOlBHsmGAum3xQiuOc2IZKXSsCZ2F8OXtqLl2iYXfCpOsl3JfLB3AXYJqb7kuCCSrc7uVT6wYzqdCgUHUvLlZzBbrH69g14B3f7RQRNs72oDF6VTPe6heOou1v2PCw0kq67yOwQqlsooD3SW1DPYOAe04JNdQdxrkmAf7M7yCyJc+mF4fAaEvy4I4FHpvfTmBg9m6SC9T7hbwMLJwqb0EkNDI6943Ow5SCRfc5rSX2MO2vEpM4Yg31U1TjLjHgh00rwZPkjstm3KLy6FQoakXIvBnIIRBKbC2uhOTBlNtDzYBljXfLYEPhzHdu+z2NuWpqo9WhLo1DXuS6CtBmUJnQ5HfhxMZ8YI9YXcYEpxEMOG+ZcNJtY2S1xNsObNin1rLu36Ep9CfCWnj5YORQg3YXBAo5umwCUEA7e6pM75eV3ogTilDQ+u8+n7hEEMdFMApdJtEMBmzufzGVmPmHpq/ihaXFY58p
 57kdZtG6
 A7mOzc9eW7hLVZfxD3B54Yo8dNuceLo1NqqJNdrmVkQrZCmriU/UDvGXUGjI+hyWNdf7KSiqDAkpSUEQuJnoj+ERYzRbyRuHosbyrcD+kW1bEiyg2QI67HuaJ2n4ArEeLg949cD5/LZ5ieoeI3q5uFqNLBbpcyldlTtiTBTptc8kzmXX/AR8KoVMWywIxRmUg1wFxhFt1FZYCgoeUjVkDjW7CM678MhBLPd1tTxZa/dVZLd6ZnGcY7xqfMiba+5094WtTYDP9m7YsFfGMlQ9eWiMiNsJf+q4fZcLFHEawz0WjwCpnfLYUkWpG3ekCgShUQl9C1zNrQ8q4aRiuYOO22Fu0WNFDDjA6YH5q7QBLlKCblBFNXGzUT2A1yUWm6nVKRD/a+VcQotQ5aVJ4gIDrPs8+RGfx2Y7RFLJfDtB60R0kUjJQMj3FH1V38TONAemyXmxOu0jZY38He21YfxOH5Su9hTDD67Wm3dzgfRacMcnWkBo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew and Michal,

2026/12/29 02:40, Andrew Morton:
> On Mon, 28 Dec 2026 11:29:16 +0100 Michal Hocko <mhocko@suse.com> wrote:
>
>> On Thu 24-12-26 16:45:07, Andrew Morton wrote:
>>> On Thu, 24 Dec 2026 15:04:23 +0800 "Hui Zhu" <hui.zhu@linux.dev> wrote:
>>>
>>>> From: Hui Zhu <zhuhui@kylinos.cn>
>>>>
>>>> apply_proportional_protection() computes the scan deduction as
>>>> scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
>>>> product wraps once it reaches 2^32, so raising protection can increase
>>>> the scan budget instead of lowering it: with scan and usage both 131072
>>>> pages, going from 32767 to 32768 pages of protection jumps the pre-shift
>>>> budget from 98306 to 131072, while the correct value is 98305.
>>>>
>>>> Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
>>>> usage, the deduction never exceeds scan and the result still fits in
>>>> unsigned long.
>>> Thanks.  When fixing a bug please always include a description of the
>>> worst-case userspace-visible runtime effects of that bug.
>>>
>>> $LLM tells me
>>>
>>> : The effect is that on 32-bit kernels a cgroup which is above its
>>> : memory.low or memory.min can be reclaimed harder than its protection
>>> : calls for, up to the pressure an unprotected cgroup gets.
>>>
>>> So I'll add that to the changelog.
>> Does this have any impact on 64b kernel builds?
> It's a 32-bit-only bug, but yes, the change impacts 64-bit builds.
>
> It would be sufficient to do
>
> 	scan -= div64_ul((u64)scan * protection, usage + 1);
>
> which then doesn't affect 64-bit code generation.

Thanks.

Unless there are objections, I'll switch to
div64_ul((u64)scan * protection, usage + 1) in the next version so that
64-bit code generation stays unchanged.
>
>> Is this even worth fixing? Please tell us more why.
> scan * protection wraps at 2^32 - say a 256MB LRU list in a cgroup
> which has 256MB of memory.low.  So any 32-bit system which uses
> memory.low or memory.min on cgroups of that size will hit it.  The
> deduction comes out too small and the cgroup is reclaimed as if it had
> less protection, or none.
>
> I doesn't appear that Hui has reproduced this issue at runtime.  I
> haven't can do so?
I haven't reproduced this at runtime either. I spotted it by code
inspection: the idea came from commit 8c39188733b1 ("mm: memcg: fix
memory.high throttle lost to u64 overflow"), which fixed a similar u64
wrap in calculate_high_delay(). That led me to look for the same

scan * protection overflow here.

Best,
Hui


