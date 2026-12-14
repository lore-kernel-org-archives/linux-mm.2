Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9AC2606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WebyWYS+
Received: by kanga.kvack.org (Postfix)
	id AB7536B05B4; Mon, 14 Dec 2026 02:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8C2E6B05B5; Mon, 14 Dec 2026 02:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A2E66B05B6; Mon, 14 Dec 2026 02:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 25D076B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:33:09 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8E963401AA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:33:08 +0000 (UTC)
X-FDA: 85541772456.11.E772CA7
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9CED518000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:33:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WebyWYS+;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797233585;
	b=JGLNTUP1FSiHQoqhPEPEkPiQUO8szKRWB6x0d7vRlBqwQhhZkVlQj2t4WIPlgPqAdTGQJT
	dJBiNh5rsIUFjZ0od1Piityz8z75Pzrw8xWyg8RiUOEw0IqgXnZmMWbWlUT9tLzvr0nWCo
	aolvPBVO7OfdB9bCnU/mnCrfBYVNarc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797233585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cb/x4ip/++6YsT3s2y2lTxU7lX2q4C5N0fFXja91YBg=;
	b=iU3p8kZq0I0eQ5LCtMd99g+bq+Co+DupNR2dgn1hwmu9yqQxh/znrZtpiHU37AelnJ5UmS
	820z50DoxIOHSpNRFlbuOvt1bPrIfEI7uF6apiKNqNlG/gSO+aeE0T5YmtORsG/xf2zGj4
	E2r2UoRlYDH4PPs6JONXCmvWN5JIOPo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=WebyWYS+;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797233575; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=cb/x4ip/++6YsT3s2y2lTxU7lX2q4C5N0fFXja91YBg=;
	b=WebyWYS+G1qLCDe9gX1KfJPkO9GyJDa3Fk1tNJKTC8wBlzRPzE4R2eZjiv6crxHIZMGtD4XJoKpIhxk0kyYlbnXgshce0YMiJc2HGJUy2vILW7R9QdSBcYbPDjZq/RfpeercyzpO8vSJOUYhecWmutafcfIBkIs3TJW4fZEQmqQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XH7D8wJ_1797233572;
Received: from 30.74.144.164(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XH7D8wJ_1797233572 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 15:32:53 +0800
Message-ID: <433348fe-0aa6-4a5b-a3ae-b253bf82be69@linux.alibaba.com>
Date: Mon, 14 Dec 2026 15:32:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 kasong@tencent.com, david@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
 weixugc@google.com, baoquan.he@linux.dev, yuzhao@google.com,
 kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261212091933.58467-1-baohua@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9CED518000E
X-Stat-Signature: 36ofz5abryrwr88ig8f84t3mduzchya7
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797233582-941545
X-HE-Meta: U2FsdGVkX180BA5eTPyJcl4zqcshy0v0m0zRIHslf9ZRFK/VPFgU3BwDQZTb1V5pEldwwZS9E6VAi9CJlUC8DuD/y+lFYSp/jV/mDOL4abhldxnPM0rnRAqCb1Bs3lbnrr3qHcxKtsDX8pB4sHiZRdwB6bGavDceczfcyfxuXqqKLUKskkheT2EAg0Xmy94Kz6+hbzACNtfeInxrOfbFrvEv/alRwxD9HXTYp0ON6lZZsQWjUibkuqzymb4Xax+PDP7PDTYghCX3NZ/NR0YnflrP2ZZcqeZloYqd4cjaoVM7LB8uSCZ0JzWyoUKzTnYN7n3rsK82bbeyJCR1eoCeh42tJ9Pf6VXivKcMtlnMXOVr26Z1t/dFeL6HP4bDLTH/4qiU5J/Z/MIAs4Za2H88acn8j0th7UMQVVo5j4rYCaGFnoNtHx+f7OW2vqHUmYrAvHXFyEsSpmdtg47NhjKNPvpnL86HwcHZQIeuw7FVV91E67eW1/NTaTSi/IOu9tvPo2SsI1uTU5QFScRnezgAMLSsJKQU31BKBfRBFRsFqwE/jRWvTHUDNb2WpbmA8PsXyKRQlPVaNM3B4QrT6xOdT8ZOQGO2sZSC525O2VhJ0dn+pflJyJRPdlkWvdeUjVqzGxSc5gBx1cAZUJx+7XYtUTkhHLGMEMySRXsdl0zR2DnTIjWchhllZ+Q5i/PGJex9lAFfSLxggUeC12c59BzNp5wtHYHPNu+mbOehjPG6JDR7BHsR5COI2ExTbSlvzpXvbr6L4JlI3EgvxQ6ym5ksk27uBqKWB4ADHae+/QmN17R8JPG9Q6Z6TGHPF+dRZg/V5DiHFZIbK+RZsuJa21qiPQWPi6WLNl5CWiUlMcnoJeLKiw4uOGtgzRWIF0ReF52fG3Z8luA1BKcbq1EplbA8B/M5AWgiVqL3pjZ1dQXSSirh+oZfWkVLI0nETTSObJic9cWelyvuF6eVB/29Q/F
 c/4ippQT
 SWATeh4ANfLpRj2WhRG+ACXEpcueK63uJ2Tb5YK3noaUYrxUkC2d0owUp4+EgL0SAYDQtFvqJ06XvfPQjdDtWjCheoA6XiwN9ZOc72qU02DSrjM4X4xn5kX9P50PjSoCNaTZN2uLr/oHDOs2m75K3R3j0Wn9HlGusZ3W9uMR4pG1iMU0E7gPjPHAMBwlG4nJgu3wjm0jSSwBPzbl9gMcA0rLaTt/XdO3JrSA2X7UYXA+7ZDpzYnf65DYKU7pv5SWY0OMRWYhlAlL816bO1VWmcmCfVHNg1urR+omOw7lWvH4J1ZpFQHqiYl3bfLZXadBgvVPANJ93LyCriu9NOou1HJH/2UPTKMNd7+3bRmBfcyaC7DVeYWlASf2iPmSGqpPIcO2F81gauBWgFHAXOHl8/xb/MYKDZBqtIwDrSKmjeezDaxFaABAbolbRdbM13hfZVEQyOJpKJViEpxePeLUM6YzySlkrLt9jVQ0Eigsjkj1MGq9vApfXytcQN8bCOX7pkphKD/AXWXkQamJdGDn7m3mW8ws7chyhPW2kxjYB9PBmjuc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/26 5:19 PM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
> 
>      walker 1                          walker 2
>      ========                          ========
>      iterate_mm_list()
>        spin_lock(&mm_list->lock)
>        first = true
>        spin_unlock(&mm_list->lock)
>        reset_bloom_filter()
>          filters[gen] == NULL
>                                        iterate_mm_list()
>                                          first = true
>                                          reset_bloom_filter()
>                                            filters[gen] == NULL
>                                            filters[gen] = bitmap_zalloc()
>          filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---

The allocation flags of bitmap_zalloc() don’t allow direct reclaim, so 
this fix looks good to me.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

