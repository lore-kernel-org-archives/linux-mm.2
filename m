Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 971A6606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s+bgji2o
Received: by kanga.kvack.org (Postfix)
	id AA9D06B00EF; Wed, 16 Dec 2026 08:02:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A81B86B05B1; Wed, 16 Dec 2026 08:02:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BE6C6B05B2; Wed, 16 Dec 2026 08:02:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7EA266B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:02:17 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1FD011A0485
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:02:17 +0000 (UTC)
X-FDA: 85549859514.27.DB495C1
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	by imf26.hostedemail.com (Postfix) with ESMTP id 040E8140020
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:02:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=s+bgji2o;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.129 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797426135;
	b=GTzwyepnRYrTc22tWHTvyrAr8uTH9j0skbtFysfCDvLEzl2YZTZM+eLPBv1I7CK3lTCxmi
	FWA3mgGVkYj2LJLL2/SOxzCTvZhBPv2eAki/dm8QqvQHvWbFwsZAQhfLKxI+/nwodi8R/Z
	5yXrPPfUX8EUbGCJMBqZdT46ub8Jk/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797426135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4JtOAO4aUgdNsaNFDQaqRg1+NRsEpdPsMK9rFceq0uw=;
	b=BytfBSzUb7iPKhUEFN19gqZgxgZ5mGzsZNHPx3O7y/AIXoMPJnljJJQJcgDz3tVJnhgtyP
	kRv4/qLv/45YSbmGiI1qVgkaEDrSg1+L420vs8CfEzOJ6tibh15RyT9t+M07xpxwTleWsI
	HjaRTHQWVn53hIr30HZpjQ1J9bDNGkc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=s+bgji2o;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.129 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4Zz6F5DYAx1TfvXBvXA/g5SFKG3UgvTE0zAQtO2PMs4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797426132; v=1; x=1798030932;
 b=s+bgji2ontDsvCEHD+/SOmEV7Q8dsSZoleDRUG185CVbIZI7tG1pzTf3EZ2S2/FY4q4aCZ3T
 Hlj50FVi/unGYwq2oli5PnpFTDtF1WZtqwOqei/CtbwAjFXOctjffExeXzh2LccbepJ/C6r6Q9q
 T70EMdmDRUIuTuMxg7s56dV8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 13556c474ba1d1bc;
	Wed, 16 Dec 2026 13:02:11 +0000
X-Mizu-Trace-ID: 13556c474ba1d1bc
X-Migadu-Flow: FLOW_OUT
Message-ID: <4c8f73e0-fdd9-481e-b452-0e7ac5375e00@linux.dev>
Date: Wed, 16 Dec 2026 21:01:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
To: Lian Wang <lianux.mm@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Michal Hocko <mhocko@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
 <20261214041540.81329-2-lianux.mm@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261214041540.81329-2-lianux.mm@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gknesz11d545jdseperfmi84qoiq4w9o
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 040E8140020
X-HE-Tag: 1797426134-152400
X-HE-Meta: U2FsdGVkX1+lL8fAJpyP6klmhlYlw4GMfGUwCDcDkqeZfjewys7MYf03Gm+peZRHpaugOocQKT9XuKX4bymBrHw9Z6AUVAzcXg812c29rG5rej9K4zrSxnMPgBpQmcWGLbjZo86TqO1RT+OVJRDWLxkB2UMcWTFnAS062DDTklL6MXTeKd07xvCCPOhaoh+cVMYSDxslY9C+J3cXPM43qENdNAlO1E2dGWUIHYg5Vsu3iD+KAOiJeGNQYgIXL0ac7qDCMlOCjs6/4t45VfJoXMWbLeF1JeUo2nkxaTkfNyBAeox5UgHw/nChkGXXpiTu3JqKYAWmCIwYkxXNEVt464hJMHgZ7hJg/Ua9CGoXDsBoBGzqVXD21UmKkUIhFE2GiMIOpSHM4joYj0lRgXDpQ14WvIsDFRNCI63RAlfS+ZaIvSlm7RYueAZz1gSCF1sjQHBe9rYFSC/OcakGnxkcnBjHp9pIOibdW+JzrrN8bMc4EemN0/sz5zZWhoQm72ojn/9VLrBV/zCIN0N7fbz990/20zWuRO558VGkyRgjrfL8gMmMFRlljLj+h2Xr6PtES9LjIpFyY7azhOLwqnHGgF6gsuoLHpHcB+2kBhg+2JbG5/Uad8Te7iMhtWWdjcpRWlF2y+jGN6h6JLID221i+KyyaqdcBnOpiHaYUeXhTvZZHLwUy0ZlDwbm5LfZjj0Bq3ZniT061GCRv+dFYuAyz/B6NhSvsYCeRgc6qR5DVPvEnT3foEFIMX7Mj1VivpRcP7L3hIoJpmJHLLkOoi0t524qH2fubHpwAIxwWEA0AnzCy06jLwo0EmyIgiv796n7aZ1OML14xHtSIZKIhyviZf+VWG2BoeddY5OAHdD3izind72ltB07RpcoP8534jnowggJ7Gy8HD57JOAPAu0ObXZrgwsr5h/oNd0Ts6gu8m0ywktz8csok1lSBwP/OczDKpQG+v1dFAaK9TCIJEy
 K0pUaGyw
 52Aa2yjeiKmV9Bp2PdvBpFC4A6LbIhZ+TQSDJoy+1X1OEbGjqUx/rGH462zooHpSoekKmNvWd6RLIt73SLKYIWbCGnaO1BnNVaVtUAuTgPCe8FrMHbj+MGD9CSNiO1I8Jsgtt79K5CxY/JWFL2mlnPfqTC3FgqevQyyRwoLywGM2kawpKl4fR37exX3f1OIRdnKd9jmj0vIJC3CIwvvhFAAdNxZmWirs7vQJuasCGyJmEKcuoPizYZZQWjOXko5NPfIB/pPArrIICAjzNzXMcOTVQyoRWciwAjGGkH0SN6CfQOGPmICuvy+04wb2Qt1NJewQ18l03DOviE+ZjIB9nK2s3rLo0WVf83rXYH+2Wgr2qNqlRmcs0p32m+u+OJkQJduecQM1vRpgPbFBoQRT+MWPsImy/fYdbq1crWrqYYfI4o+Hit3S+TiuCZ6Z5WLXeNpdU/PEmmcfMfAFC5vRQjuwoyG6Fyp8Jtryb0zk07p+aBu+mBFRH0fLJSkVQ0rf4PQFEKgFSZqyP8WbuXcbBI40fZ8NRFojM3SJuoj+9flOy/QyMgW4cJiLtlptopnvqKN0aIkEPnka/l98=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 12:15 PM, Lian Wang wrote:
> Hi Ridong,
> 
> On Fri, 11 Dec 2026 15:36:11 +0800, Ridong Chen wrote:
>> Account the refault to the folio's lruvec before looking at the shadow,
>> like workingset_refault() does.
> 
> Makes sense to me. This also fixes the accounting when a folio comes
> back on a different NUMA node within the same memcg.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Tested-by: Lian Wang <lianux.mm@gmail.com>
> 

Hi Lian,

Thanks for the review and testing. Good point about the cross-node
case: the lruvec in the shadow is per memcg and node, so that refault
was dropped too.

>> The per-tier refault stats and the
>> workingset handling still require the lruvec the folio was evicted
>> from, since they feed that lruvec's PID controller together with its
>> eviction stats.
> 
> Separately, have you considered feeding recent cross-node refaults
> back to the evicting lruvec when the memcg stays the same?
> 
> IMHO, this could help with memory tiering, though I wonder if we'd
> end up protecting pages on a node the workload has moved away from.
> 
> I'd be happy to run some experiments if you think it's worth exploring.
> 
> Thanks,
> Lian

Feeding recent cross-node refaults back to the evicting lruvec sounds
reasonable to me. The refaults would still go to the lruvec whose
evicted and protected counters the PID controller compares them
against, so the numbers stay consistent, and it would be closer to
the classic LRU. Since it changes reclaim behavior while this patch
only fixes the statistics, I'd rather do it as a follow-up on top,
with data from a tiering setup. Experiments from you would be very
welcome.

-- 
Best regards
Ridong


