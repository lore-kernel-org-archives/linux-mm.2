Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 303A1606A333
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 09:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+F84yWs
Received: by kanga.kvack.org (Postfix)
	id C09226B00EF; Sun, 20 Dec 2026 04:56:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB9F66B05B0; Sun, 20 Dec 2026 04:56:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF62A6B05B1; Sun, 20 Dec 2026 04:56:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA666B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 04:56:44 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 025C5C0EB8
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:56:43 +0000 (UTC)
X-FDA: 85563907128.03.91D9883
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	by imf02.hostedemail.com (Postfix) with ESMTP id A592380003
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:56:41 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L+F84yWs;
	spf=pass (imf02.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.116 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797760602;
	b=ueDW5kYrR/v8++lm/OgwBxJIPYlZCh8yuad6jai7XBH21WJtWfmKhN0338hFV4H60MMO1S
	w3vjeLvD3Dal3hyl7mTmYmLm0MAHnQ/IJifnTxESia3vp/4aE8TC6bkJde7pjVAAYyLK/3
	HUYP2nI7iXeEyEoBoXHD+Qo7Dy8/9mE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797760602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tTSVYIws8w7/Cgyv/XyBkcnwKn89oIXwlzMAYKpxdEo=;
	b=mlvxoIhY6KmxbS7dgvbH5OpBe/ChUZ6TtS9toVeFoAHaNsVx3TCPk5RC/eOH9UE3XsmEf/
	nGXe8kWXvYsbMrRjKjU0Brw1slb4XOmKcnTaW7panBqsXn7To70lWTR7LMe60uz6cfE2Jh
	errgBaP8XyQqZy3ACI+oUV6g0g8lL1Y=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=L+F84yWs;
	spf=pass (imf02.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.116 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=n4tqUo2SPf+uKpqHLPfe2stEQPNRWU3ln+w/SGVQXfY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797760599; v=1; x=1798365399;
 b=L+F84yWsUHkDNtyJugidrndJ0FROBcHi3n80SUO4rrLlbtm2gKeC2kn9qixklGhyTL/ft9CH
 Ivn9CwdEzbOun/aaWvzOeSC/qRHpTrbXwZc2B5el8cM/SGGfrMB8OFHRTtX01JzCvJyUkL6ew7Z
 GW6+7O3fMkSZHIFk4KM4OhC0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 17dff9c0370018cf;
	Sun, 20 Dec 2026 09:56:39 +0000
X-Mizu-Trace-ID: 17dff9c0370018cf
X-Migadu-Flow: FLOW_OUT
Message-ID: <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
Date: Sun, 20 Dec 2026 17:56:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Bo Zhang <zhangbo56@xiaomi.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A592380003
X-Rspamd-Server: rspam03
X-Stat-Signature: yf856rypdgwwwhe4nbqd5fk6ctee3g8m
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797760601-786602
X-HE-Meta: U2FsdGVkX1/Ip3XQ7m03L7nJ1LVHcqlO6W/8HBakKrxfSk6ERM8QgL+HYMGIjFoPTFhukcI3hlUHYQ7XzHTHirWhrAfMRq3y7pYzHu3haQKkaCZBcU4OL6vF//lisacSZiuuzau4OUCmS8Psqa5rd4JH3iH3qgoiQTHGGad5MDDbG6msC6KoAZw0fy3Nkrpj8Ceh7l9JzxSIIIAdm7oZZCPrTA7ja5sZZ80NCuFZWlVqmXMVB2kGRffSjBBSmsZsQjYqbj+grcGaLAVKm2/375CzCt9S/w36Q6RRrRHrdwba/m/Q7wLHcI8loalhg6naR1/UE5h7INZuf7yIjNrP8PZKgqTksf2jaxCOUUhyvb86GZM3j5CPY1EqTYvsBikGwZ5PGBEsTYzvctRwfmbOJPScvHZqgGuv9+KWGFEnjeRkplWFfhDdzPxFPjzPSkKsPkcvsa4R+trJXO98iARpOSdTf1gZLG7nrar79M3vV07BM6IaULvxgZNfwKK3TuzF1eIGw20/yIcxY1mAY/BB5jk8hL7tKryk47x4XLFGLldLr8SR/OR1Pg1LM3QF+WjzPNamCnRa1Sx4VUccaUAWv4tmVVMsfLeLNt7MTnPDK9GR6vyBUC3KlIq26K7zEHEXM91FqFs50F/BFUN7mC3XCi1eJNtpJJKp41cZQMitztZehoBLy3tEEe6DhA3EYww3f8zQ9sdcf6UeHevwmAD24CfFQ08uac7HAUTxMPVaQ1O2WnjUZXhJVuioh+22v0TE1E/i1PNvtm1AoHjGSpriA4VjobD2M9qvFRS8tfxRJFLmszywjCUPJrGIunpWZ/l2ass1LjnWlCzWZwbZoe3b5hGafaXru0bo1zj8GCXuDnZWvDJefMYn1m8pzuTKq+W6dTEzDiVosfciaFWvkCzwKOOc2qcWjeugFVf79EUsbWj1XxfJnbJ6/gsUOucsx9iM57qmQ8gbtxAykJDW55H
 NuN0SZhS
 JCMBvc+or4nc6wZamykAFM3IZcWSIg4BnfG0MnIFBJNMLPcNIQ0BCUmffe3btUTgfaqTNOjnIIK7LuFf1Uued9myZOk/nGbcsDx4FalQ6YK0Yka3xFRzGkvvUJQMu8ZP8FGU08uAYkPnJtHmLVPx8Tv9mH/Psu3XyNn1JuMfmpXBwu4HiayMjq2Abeg2pCSGVrX+6dU39S5rbPtbtQ8bQfudOKyIleuPpWLUo64G3QMRKPN/VhS6ndeZ8s8AJeDT/pD9aVvS2FerJKOLZkYXSXnqY6MRKy3ozDJmDbXILxXarfAyxcdeiIRXdhsN1iK8ng+PANBkb9OJq7uk/wOD4Lk3ZqWN3dE/o7xU7PsHR5yXh+WQKOp8yHEGk42nbVQOJgMHj6r/vl09CiE61J+cazOPbMnYGq0K+8PO/PcWATUy5vDs+O0G8Ac6XOFGfHs5T0Zyv3sZfzCJYMEynSoYmM0CTUqmYj1Fx3rKx6K9bp1aKnG/Ei2p6dDqgThHldssySJjXqDGzSrrcyZV+MhqO9+n5mWhdlIq+5tTpyuJa0SuooVEm8rhGmh52hlEnuSSbMeh9kT5OZs+Uj1y4qXqg+s08Cf1vyP/1j/7ciMQua7N8CXQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 4:47 PM, Xiang Liu wrote:
> This series fixes premature OOM kills in lru_gen_age_node() when
> min_ttl_ms is enabled, following the discussion with Barry Song and
> Bo Zhang [1] and review feedback on v1 [2] and v2 [3].
> 
> Overview:
> 
> - Patch 1 skips lru_gen_age_node() during boosted reclaim
>    (!sc->may_writepage || !sc->may_unmap), mirroring
>    lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
>    during boosted reclaim, anon-heavy workloads with few file folios can
>    hit a false OOM even while the node is balanced above WMARK_HIGH.
> - Patch 2 caps the priority passed to lruvec_is_sizable() inside
>    lruvec_is_reclaimable() at min(sc->priority, DEF_PRIORITY / 2) and
>    drops the now-redundant set_initial_priority() call from
>    lru_gen_age_node().  This lowers the first-pass per-memcg floor from
>    16 MiB (1 << 12) to 256 KiB (1 << 6) to avoid premature OOM across
>    many small memcgs, while naturally avoiding Sashiko's 1-page residual
>    issue and preventing tiny idle cgroups from aggregating to suppress
>    min_ttl OOM.

Both patches look good to me.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

A side note, not for this series. Since commit 7348cc91821b ("mm:
multi-gen LRU: remove aging fairness safeguard"), lru_gen_age_node()
doesn't age anything. It only does two things for kswapd:

- computes the memcg protection in a top-down walk (added by commit
   30d77b7eef01 ("mm/mglru: fix ineffective protection calculation"))
- does the min_ttl OOM check

Both belong to reclaim, so I think they fit better in
lru_gen_shrink_node(), right after the may_writepage/may_unmap check
and before shrink_many(), limited to kswapd. This would:

- keep the boosted reclaim check in one place. Today it is in
   lru_gen_shrink_node(), and this patch has to copy it into
   lru_gen_age_node().
- compute the protection right before shrink_many() uses it, and
   skip it whenever reclaim is skipped.
- drop the ordering dependency on kswapd_shrink_node().
   sc->nr_to_reclaim is already set by then, so things like
   set_initial_priority() don't silently become no-ops, as described
   in patch 2.
- let lru_gen_age_node() go away. kswapd_age_node() would then only
   handle the classic LRU.

With patch 2, the min_ttl check doesn't depend on
set_initial_priority() anymore, as the priority is capped at
DEF_PRIORITY / 2, so moving it after set_initial_priority() wouldn't
change the result.

-- 
Best regards
Ridong


