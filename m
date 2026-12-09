Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19D36606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq2VWC8r
Received: by kanga.kvack.org (Postfix)
	id 470216B05B5; Wed,  9 Dec 2026 04:13:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 420636B05B6; Wed,  9 Dec 2026 04:13:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30FC36B05B7; Wed,  9 Dec 2026 04:13:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0B3836B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:13:19 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 62CC91A02C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:13:19 +0000 (UTC)
X-FDA: 85523880918.02.59EF3D7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9587FA0017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:13:17 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hq2VWC8r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807597;
	b=096/atjoZ1f9GJZdXd9J9XoiJx1ES61CGdcz2/WI9kjEeYl7KJWm4oL1jWnCK6ZhRTitLS
	9SCC7E+WW4h8GjK1/cuB+pByQXCegCJl1+qLvYG856b8oqFbBY4oL9TfGWeOfArkFq6tvG
	c6hnOHVhdWeKWWM77Q9UsaUE/x4HVH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1kc3aWYXLStoHKZ/NQutVny8lrhEcAfsIaJ0DCjZPhQ=;
	b=uBUnKM5WqxNn9ouBEMBKdYYQBZ60YbXJUDf4LA8jLS9Lgz+nZ7TNo0YMep89Qcdn8ZqIe7
	DeuWcMz1MABBvgWSmCYdYS7G2DFGNqjzSLDGsgxEIFYaB+yU+kJwLoDR2I27d1BAwlsHNM
	bf0AOw5wSgyswXQhPUoxhd/1jywVVrs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hq2VWC8r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C61AD45209;
	Wed,  9 Dec 2026 09:13:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1446C1F0092B;
	Wed,  9 Dec 2026 09:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807596;
	bh=1kc3aWYXLStoHKZ/NQutVny8lrhEcAfsIaJ0DCjZPhQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Hq2VWC8rOU26n0a44JYZ954ZxJ9MPX6fa3n56meLspWxvWdd9W21hA8+cLKTVAyQy
	 Hp6Le9fWEcm9jizbuOElenZHzUZFTavVffMu8VpfYB7AIZgbCOHbGTxFgkF15+zfJM
	 dZX3/1ZL9H6g9BjVTgZ3A5waD4vhsjvAsqRCxcKbGZQNkpfJYFSqEELL1ToDHTZRIq
	 nmDZu4pZkyLDn1PBVOrvOOrjEciH8mISz77E7GGmys9JwRBD6/Wx8AL1qJw/YiBV93
	 g/4xIbD6t0YsyCtDmbP794aLwwSQ+iP9QEYf2TuOPTU1nZ/ssVkU8TdC0vi84YzDaa
	 O0zbXC3BDYang==
Message-ID: <3b270953-bbc9-4252-8d12-be24c89b75d7@kernel.org>
Date: Wed, 9 Dec 2026 10:13:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chunsheng Luo <luffyluo@tencent.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
 <55082164-4fab-465d-bf48-ad57395b54be@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <55082164-4fab-465d-bf48-ad57395b54be@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9587FA0017
X-Stat-Signature: qkps8ps7rmmwdarqorgq64tu53m8pkse
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796807597-162912
X-HE-Meta: U2FsdGVkX1+gIf56OYr/MM6z26w9OIN1hjnToK8kAim08AqIpvnGuwy7qTOFWCwdLjBxrCnD7nbn35FKanWi/gWWPM5P7n1e5BW7EdFdMvdeydMCw1DcngpMZ7xGNU0m7quI9M2xV3LhLpH9vSVSZazzJBVtckdTD1g8iB6ix13eoMwQb2R+WWF00QCELfVPdrrEf3WuwsRCfulUHIvb5jkMyzx6mjr6SdVSfTWeR6WDJRfYqq8dpKp676rh7Y/lizjhBO8vFKnNZaw0E30VDANllFavWDdMHU3zUHMmNb9eovvZxW177e8xtzSqR+EBFmkpRJRiEU7Wp+OHi0jsei+5vb+ojIAgfc1IM8ElpsNNKvd7GJAfC62TCHUzgJsz4k8/izQhssBBpSBK2ZZ8uV82SzGuCRnTuaBw9wEk9k5b978cVsj2MXkZlOUqSYYFhy7fLBQrAwfjQBt1HtjulxGmTHOTJwf/k79kkAT5mTYKCNv19bJspAsbGVnf/exi9HWrcrpHL5XDhKuK4h1f8pj8LMpC/xT8GQoEw9iSRyIJHA/FPaeAO7SrycQaIeuyFCoegfWjcYFVS5cC0y9xsDVMiyVAxxo61O0wCvA0YrbLDoghYKugQKTgU7sGw9MJSCIdby4p2DBqv+xOpiC5X6TyNot9lWtFyIyZ+s8Wlp1l1CYxBH9mz83wgXPBIqnrh+cEwT2oXlsQuZEfUjInCNRHJ3hGpXNNnM5fyNe6Dhgu+9/NkU7CUHOi425mGj6xnfRRyJbnAN8WZwE4VJzmWd24cCr9Ij0HCKpkkPovg8lq66CJ51BkoklpxFqwILQISgdiTC5QW/z5umbEKsBjpceQSK35AG68v0S9QSRQ7lN7tW0xF+Va9gMX8rhvkZJiqqcGwv0n4nwUseSVyEH12XWLoTxHiNYlOB98uXMBv3rjj7loUKZjgTrfYZp/CqwWiQfN79TldGeeDOVwgWp
 9QuRCAj8
 6yfGUGSIazX4b+9mTa6BcApM0Wfk1ryw8u2stuNcFfKDNuOEeXTZzXwS1Llrg3ifapNFw/oqiwlhC7i23HtOOcl8O8WzCiUs30fbiF0R6RB+dZi/c2z1NIJXizbF5qnVQZASPfYb9mlW+zNz4d9mmVstizaNcTYIxm+bXutEOOMOioyMAqEO7s8fSdDm/IcYQdy1KKfD+azAYunvlhN/M+SmvB2pJbDpSC8+7nocnbCB1oi99o4uAWdGcthTmHhD30m0NG+rISmufpwduiB4PboqqOtIWJ4Lszv1qNOPwlU/1YlbG1W6t6K6zMw/R3pdEVpIQmK4NvfBNAoRDUnHq1gq0LzOqK3DdilgNWVdjvyqCLpsbrqbYYyag7u1raccbHeW2kk+gcK3fnmaTri7aJpIk4Y9P4PNjcHZxB4vM3hP3J7guV9WEWmD3HhXPm3X/bO61mirATThUWQPEmGffy8zXgW0DWqoB/1vfGiUbP7xVTFyWU6L6EkvU8BLEnfTdN8BB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 09:43, Baolin Wang wrote:
> CC David and Matthaw.
> 
> On 12/9/26 4:15 PM, Chunsheng Luo wrote:
>> From: Chunsheng Luo <luffyluo@tencent.com>
>>
>> A hole in a private mapping of a tmpfs file is logically all-zeroes. The
>> fault path nevertheless allocated a page-cache folio to back it, which
>> accounted i_blocks and, on a write fault, was then COW'd into a private
>> anonymous page - charging memory twice for zero data.
>>
>> This matters for sandbox workloads that keep a sparse VM memory template
>> in tmpfs and restore many sandboxes from it with mmap(MAP_PRIVATE): as the
>> guest reads and writes its memory, the template's holes are replaced by
>> real page-cache folios even though the mapping is private, so the template
>> stops being sparse and tmpfs memory usage keeps growing.
>>
>> Handle the hole directly in shmem_fault():
>>
>>   - read fault: map the shared zero page read-only, mirroring the
>>     zero-page path in do_anonymous_page();
>>
>>   - write fault: zero-fill the already preallocated COW page and finish
>>     the fault with VM_FAULT_DONE_COW.
>>
>> Shared mappings and non-hole pages keep using the existing
>> shmem_get_folio_gfp() path. The hole handling is skipped when
>> mm_forbids_zeropage() is set, the mapping's pgoff is out of the file's
>> i_size, or a swap entry is present.
>>
>> Signed-off-by: Chunsheng Luo <luffyluo@tencent.com>
>> ---
> 
> This should be an RFC patch.
> 
> This is not just a tmpfs problem, as other filesystems have the same 
> issue. IIRC, Matthew mentioned before that we can avoid allocating 
> physical memory for zero ranges *in the generic pagecache layer*. So I 
> would not suggest adding this kind of special hack in tmpfs.

Yeah, this is all known for a long time and I don't think we want to change that
right now. We have more important things to do :)

-- 
Cheers,

David

