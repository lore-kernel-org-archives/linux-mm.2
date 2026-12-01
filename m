Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C457606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=b6ZHBV0Q
Received: by kanga.kvack.org (Postfix)
	id 0A0816B00EF; Tue,  1 Dec 2026 02:01:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 077796B05B1; Tue,  1 Dec 2026 02:01:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECF5D6B05B2; Tue,  1 Dec 2026 02:01:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D44F86B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:01:58 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4ED2540D87
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:01:58 +0000 (UTC)
X-FDA: 85494519516.27.1817A20
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8F9C9180011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:01:53 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=b6ZHBV0Q;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf16.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796108514;
	b=N7T56tFbTsHlYKRzvl7vbYxMs8UT/zamR+QWfydrJpumx8d1RWhXsoGSnbZP72mDXXjS1a
	d1C26GsyxW1kdU7CISInnH4mVsIHek3JfS3UOFxC4/9BqSZnqDnuFTapB1YlZR/CAcEnl5
	VE5f0DlbyFMZuG03oPvp5naEbZGqJ4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796108514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VNUiK76etZApFNNMmHlPG3IyXuNzfmbp4In3menlr+I=;
	b=WrZ5bLhS0m04Gr10MHsR3fIypq0ckZCnTWLs9UTQimT1YkVeiuaB0Kl7hzop7WxFRNDjx1
	LO+oKKuG6K0A//uJmGhWWN1p0iyYorkUNuWtiE1551pPeSGxI4y6PAsjsUtdoGi7KL052N
	sSmS0VYB+03FAYX6vug7VRsc9x71IB8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=b6ZHBV0Q;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf16.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.112 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796108510; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=VNUiK76etZApFNNMmHlPG3IyXuNzfmbp4In3menlr+I=;
	b=b6ZHBV0QD39Qu7rqKcuSfL8vay4cPlWJXSW58WW1TmD78QCTUOhQnRIbufwmm94yBQ4xhvwbPUGJPYjbIrRb8hknPrf+T7PfmxphEY8HswrUyqvigkSiVvci/Vpj8vSn1oidCW5IxEZYy+pVyJPDOSUKjyQM4mh+JuDmrkrotV0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R831e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XFwARge_1796108506;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFwARge_1796108506 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 15:01:49 +0800
Message-ID: <93d1945e-96df-459d-a1a7-b5a82dab9079@linux.alibaba.com>
Date: Tue, 1 Dec 2026 15:01:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] mm/mglru: count all generations as evictable
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, kasong@tencent.com, axelrasmussen@google.com,
 yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
 mason@kernel.org, david@kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, ridong.chen@linux.dev, yuzhao@google.com
References: <20261129143759.96221-1-baohua@kernel.org>
 <20261129143759.96221-2-baohua@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129143759.96221-2-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5ygfzin4nao7ojaxwhi65i4s4xcuwjyr
X-Rspamd-Queue-Id: 8F9C9180011
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796108513-867367
X-HE-Meta: U2FsdGVkX18jP3EUlpxJg/977f0DCL8fiDXnQiCBrPgGzvvuB08x7cxA5V73sKBHNuXeRnjNHn73ZmVF6OI8QNnwSCIC3PLGeaM4+Q4e2DogzzHYyZXfaBnV52sDQeYQpv/z+BI3sLROMiP5Rxhs7GytYOgk6Ad016R7pYMHJFNNnWYspLV/0+761rkbutoCEg+/NyF5j/3ArtqA0FnxJE4blSh4Tbt6sRm3WrWWj3ySZgwEs4tnoAWJzcW/8ZSEM9kUH+G0++oN2nJuHnwUQxV4nzN1lBCiptLfpBanYtGNpSshrr7+hy1jWQqLFzGqZHo/keyqkCyQpmgBk7xFiyVxj1T2tT6FFeWHMUdVyqPJ5bR9lvv7MuxSUczGoCjL2LP7NbpBk2fenWE7vo/trv+S7qPbgdmaNDAatPMPr6wV19a1WYNKp0K49MHqtRnE/a27FwtwmWwtD9MFh6+R+5/TWqMjsqD7VpSduF2TnZBWUP4rRTueH33ILT1lsvjj6Ybx72QFO9YIuJ4RK0rEw70iDVWuKJkWBMm4GJZDXOSFgEpB9BEwJ+7oKOv/zt4byQMzVQHLy5MzmV7Me/FCRcEgFjrUBbGjVJCAHVteKrP4A2kIuOyUm3+3+1+OrmcAN3SP9POryQDx8/DJDpNpQgpcLBIiTtty/uB1tfFO6bTp3rPHfmRHxnZ7sEw7rgss7klSl2V0Mq2hke5BCqiX+iwREry0NytLIgv7xZjv72sVk4tUiE+uYx2AlhU+dBJH2uZFbfJtlkP84xNH2X3n3YyBXwtSRFmzHfE9PLb4g6cLQMHr0gPT1Q6IawSTq5Kba9IUSjB0PB1yZ7hyccegt/HUkrz0PLDEp2GxYQQniWr1DnKogG8NC/AAytsg9UWZNKXNDNNcCmWGk+WCwduqlwwqLYG2oPQRIbgyOWcEdeG/JH21MJeLKb2iNnuSl/uewHL6TH4NWh/n9qE8QK3
 8RIavl+K
 glfFDdAo+LUG+7PGUsj/IRH/xc28m9c0Nd9eeODuaxO/JaHJCeZ+6G1VSqOTeDJ9pUjjhywxRLhdj8pI45hfkMHnGoTRJ3ACMBfwOBtk0dghCJE+BgCeJtgcrPWbAsCP11QemZxkNNR6OhWLk6jMd4Gj1zp/9/bN0lgtHwTq+YBTi5bBqrjXWl+rTHEusWYB1yw9HTHBWIAdiZSKScigshME8DUZj69ENXL9oZcC/V0rOjdQKkvLxm/lUwdCb/2Vwj9SA16jdg2UGY54Zl0TReWnimL0BVrq3cprRmOfs79PaogTOPTbXg138X371dWS6baz6IZYE/EuGcmK/8w81haEnwW/kPqpTk+diBFpSldehQmGI4uGJi+1yhHeRQG0PxYyNtb0/hRiByy1XQDt7TE0VGqQoE6stOghydWY/UQxLfTgwlduimsxTx5uLJ3CxN3XaK049KNp7szEFbpsXnlLxkDVuvXipBs7x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 10:37 PM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> With MGLRU enabled, clean page cache that was reparented from a removed
> memory cgroup can stay unreclaimable for as long as the parent has no
> other evictable folios on the same node.
> 
> try_to_shrink_lruvec() derives its scan count from
> lruvec_evictable_size(), and with a count of 0 it runs neither eviction
> nor aging. lruvec_evictable_size() adds up nr_pages[] only for the
> generations from min_seq to max_seq. That sum is complete only if the
> count of a generation is 0 by the time min_seq advances past it.
> 
> But try_to_inc_min_seq() ignores the counts: it advances min_seq past a
> generation as soon as the lists of that generation are empty. A folio
> that folio_update_gen() promoted is counted in its new generation, but
> stays on the list of the generation that it came from. Normally min_seq
> stops at that list, before it reaches the new generation.
> 
> Reparenting moves each list and each count to the same index in the
> parent, where that index can stand for a different age:
> 
>      index (seq % MAX_NR_GENS)    0  1  2  3
>      seq in the child             0  1  2  3
>      seq in the parent            4  5  6  3
> 
>      folio F:  on folios[0], counted in nr_pages[3]
>      child:    folios[0] holds min_seq at 0
>      parent:   folios[3] is empty, so min_seq goes from 3 to 4
>      sum:      nr_pages[0] + nr_pages[1] + nr_pages[2] = 0, without F
> 
> The fix used here is to add up nr_pages[] of all MAX_NR_GENS generations
> in lruvec_evictable_size().
> 
> Fixes: 163bc3d68c9f ("mm/mglru: restructure the reclaim loop")
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Rebased onto mm-new and added comments]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

