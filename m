Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD14E606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 05:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bgjSrcVB
Received: by kanga.kvack.org (Postfix)
	id BCAD16B05B7; Fri,  4 Dec 2026 00:07:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7B516B05B8; Fri,  4 Dec 2026 00:07:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A91736B05BA; Fri,  4 Dec 2026 00:07:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8E3CD6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:07:20 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0D22E160256
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:07:20 +0000 (UTC)
X-FDA: 85505117040.17.FDF27C4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5270D100005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:07:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=bgjSrcVB;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf14.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=wsw9603@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796360838;
	b=xhE+fBpHJn+w55sjsWlvxJdF13aaPxfeI7vlGRBlDXrTQbL0Xk5t4EmekrZrlihppCBaHY
	oZ1P5+IJFTuyf54MafUT1XXzkT9L/Q5QDJUbZ0v8ZHYm8Sr2BUU1o+aNNPdTL7wZK9YVGA
	cs1Y3oGMuhjmo08r0fUTXnnt09xuz/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796360838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ChA5j0bOr8d6SRGpA2wzowbzSsz3jQIzGkQXmb0w6dc=;
	b=yxFEZtw1VQgrw0aiLbFFx8Om48UGsJqSjW7APeJ+5EqG4HOa+2ePuYY25gjN7n24zPxWf4
	jM8kQGUWxeleR2sLxNX1bBG/V0g7zFzfdu6Ei4xgE62WLX9J4XIyZ7Jfnlxj5fJSKWot5f
	SLrAdkmoVcuE7KoyTMXpXK3LdmWyBtM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=bgjSrcVB;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf14.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.5 as permitted sender) smtp.mailfrom=wsw9603@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=ChA5j0bOr8d6SRGpA2wzowbzSsz3jQIzGkQXmb0w6dc=;
	b=bgjSrcVBXEM+HmSlUSCbwBWC0JKhB9KLrNpVqGJjtUKplVgp2VAXojdyKYUNxr
	HdDl0ArloNWoDfYTJaNcs0hWUb/dmDr6kVP6xfzePCoxLaZsSlQF0MW6fmW4qVuY
	Ja5gUbCI1dk1i5S9KBpNDYzZpW9puqixeYJtNU8xGF100=
Received: from [IPV6:2408:820c:8f88:f630:a0c2:1b1:fe91:f52e] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHF5tnShJrUD1WJw--.7931S2;
	Fri, 04 Dec 2026 13:06:48 +0800 (CST)
Message-ID: <386c93dc-2051-49ee-9e59-44fba03288ac@163.com>
Date: Fri, 4 Dec 2026 13:06:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/swap: Don't warn if swap_cluster_alloc_table()
 failed
To: Youngjun Park <youngjun.park@lge.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
 mhocko@suse.com, brendan.jackman@linux.dev, ziy@nvidia.com,
 akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
 shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev,
 baohua@kernel.org, david@kernel.org, linux-mm@kvack.org
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-2-wsw9603@163.com>
 <axImOPNAQ8yzd64c@yjaykim-PowerEdge-T330>
Content-Language: en-US
From: wangwensheng <wsw9603@163.com>
In-Reply-To: <axImOPNAQ8yzd64c@yjaykim-PowerEdge-T330>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PygvCgDHF5tnShJrUD1WJw--.7931S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZryfCrW3JF4fKr4fCry7Awb_yoW8Zr1fpF
	Z3KryUKF1vvr97Ga17Ja1kGF1F9w1kuF4UWry5ur9xZ345XF1UWFyDKrWrZrsrur4kXFyF
	qr4qg3WUu3WqvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRiiSJUUUUU=
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC+QgMFGsSSmi8YAAA3u
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5270D100005
X-Stat-Signature: dxe717x6pab8t9pp9hkmrrfyqucbx5i5
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796360834-726433
X-HE-Meta: U2FsdGVkX1/L3cLs6963JAKhcjoKsyFR4DfpqZZG5yUAu2zzMEj3AlcBIUF2QIgFiRzRBEdfpiEyGzG19IE7nSP+oz6KzZrJkyINxxko9wPB2G9NlbWRHD1YVWirMRiVbOg/+5+mHCrFmB6W2ThCwb+iLaHtzULo3T3YQdjbHPBpKK2NDZ6VnwkXbhtTTLn/Bi+jpbcoyWheF/UDaUPvjZbGSzLNYcsGWZrm/KeNK6OP9ZqytnCKDAYDynDVdbQocfzL8nXTEuB044nNee+ZS/GTE8CkaZnwQIQjQhGHj1n/LM7ATjIXNiA6ymSh4cx6DkjzjnPCfxILVB0Fk/RZ4kN3kNlRpR9XZopv4LhhgsGAC9aHrMCJ5xEWemhP+f2zUVx2Z5/GsX8yasTToNs/jjhvs5aMdhoxn6gm7NdkutJnFdCEPyhwWVThT4kHEaFrFUMuKR8ejsw4J5S+06AZbACtR2cVwWcwT+bRBScR2cvcutyjpdyzZcVXFGUfoIl3ypttHgb3oNSCiMVNrD8mNNXZ2Hw7LxGEbYktVU3nR1GLcxR3tH4v5D+DQEZxoCzpDPv4j0beJpnNatW7ihGqDUuwpbiYSOpTCE0w6q1ICBIPwW3XvD7jCyr8/0syyfFeIDY2Yi7MCaZgrbd96LWFM6Jc4m95rIR16hPc6ps5iZMkvhELsJDWWfwiafR+oDjH9yzSZGCqPn/lvXh4zat6LY2tLC7ehFO+C4P+M7X1SUUXFMp+ftgcgIWWmA6WSEJ7wOYWKowHBKzgQZA+yTAlsiFfQigYpV3zs9vQkTZxXFvF2FSMhMA1yUtzv22APytZy3/bhAxeHLZHjnOD+ZG/slvFcfhKHu9lRK4Xt5TKv8MP11BzDE4DzTc8FPjzDmrgAGt8xfAWT6VjJ8YKn+vTtyMz3WFG81D1DL1ovhLgiXNM9Dt6A3oJw704uyozgb9vhtCJM8FmDxixIjlv8wE
 J1mPoImB
 GmTRcsBahtL05gb5T+eW/hn35epagdG90QI1Qnc5WYFBl+5mgCG5Mh5eCoI3QYWrPgnlcYz9wriiaSz5+sjUZqPK0HK7Mg5J0+SNKPqUiaZCu/7lKgh7113RztowEU592jN3tHy7pnAQscX9eL/dM+1kOgWlkIS6LTLPQ84p+lKH6uawxmhM29Ylj9DyB7x5mi7GW3XKzd2XSDn0y1tqfuq9U059GgvjlYiqbnkx451eBr6BREBpyVA2hT0W5TtQdaBINcbtxUMMJ4ZsyA0Ua1qb/VPtyrVZNx5xMMNvcUoqPtx0FXdGKdeje2zdZVGvvEl+oBT+edDAcviN+V4GZA6xZ/gzR4Q7Wggw3GWyV2s2y6QGkQYhRzm7Xl0VB394tt4qiXvUpP1o4wANaendWRY5uKXHiLKs1vg/cPz4QZHQpKxIQwRdaiFzXQigyaHRGME0giynFrryelb95wfL2HjieZB3wEokxw1XTNHVLkYGWw1nCGdxhBdWHIKxNKHc5fJtOEGPaMgMbKU/aIgkYJasC6IKivVcS7EaxfB/S+wUfYd9hwF6lbTcP2Lj6rxtA0+ogD+5w39TkdWMU7d3hAQDDEKUL/ObJWjhOvKojN5eftFgV5tCEvrjNki27tMePnSHVkrw+CYOXo7L4twhxaWPYPGnkzSYVu48iXm/mMW2iLYw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 10:32, Youngjun Park wrote:
> On Thu, Dec 03, 2026 at 10:23:05PM +0800, Wang Wensheng wrote:
>> swap_cluster_alloc_table() is mostly used in the memory reclaim path
>> and should not warn when memory allocation fails. The actual user may
>> reclaim pagecache or slab to free up memory. Even if the user ultimately
>> cannot obtain memory, it is more useful to issue the warning at the last
>> possible point.
>>
>> Signed-off-by: Wang Wensheng <wsw9603@163.com>
>> ---
>>   mm/swapfile.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/mm/swapfile.c b/mm/swapfile.c
>> index 226230dda0aa..b8fc4e25f1f3 100644
>> --- a/mm/swapfile.c
>> +++ b/mm/swapfile.c
>> @@ -602,7 +602,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>>   	local_unlock(&percpu_swap_cluster.lock);
>>   
>>   	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
>> -					     GFP_KERNEL, false);
>> +					     __GFP_NOWARN | GFP_KERNEL, false);
> 
> Hi Wensheng,
> 
> it may point to a real problem in dynamic cluster allocation,
> so the warning could be useful.

What else could be wrong here besides low memory? If there is an issue 
with swap clusters, we should emit a separate warning instead of relying 
on warn_alloc. If it is simply a memory shortage, the warning should be 
shown when the actual workload allocation fails. Since warn_alloc has 
rate limiting, a hit during the swap path may suppress subsequent 
warn_alloc logs for later allocation failures from the workload.

> 
> If it is rare, __GFP_NOWARN isn't really needed(not bothering).
> If it is frequent, it suggests a real problem in dynamic cluster allocation, and then
> the warning is useful.

As for the frequency: it reproduces several times across 100 test runs. 
Only warn_alloc messages are seen, no OOM occurs, and the workload 
remains unaffected.
> 
> IMHO So either way, it seems worth keeping.
> What do you think?
> 
> Thanks,
> Youngjun


