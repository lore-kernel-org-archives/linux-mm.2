Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26297606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IbdCJveL
Received: by kanga.kvack.org (Postfix)
	id C03146B05B1; Thu, 10 Dec 2026 22:43:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB4116B05B2; Thu, 10 Dec 2026 22:43:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA2966B05B3; Thu, 10 Dec 2026 22:43:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7CAE76B05B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:43:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E805B1A08A4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:43:15 +0000 (UTC)
X-FDA: 85530306750.30.8677115
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	by imf31.hostedemail.com (Postfix) with ESMTP id CA3DD20005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:43:13 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IbdCJveL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796960594;
	b=ghRecC9NrftPs4HCSxK8WOWF5AZSJD+8bp/VAJUBEg1Zi83JRc1PzHKGsBhtqXcwO40Fzb
	/eOxvsCRYkKP4n845isuySsJgZ4iN+j5iBT3SxTcZz9LOU7vLY7yvc+cPD36Dx3tt5SN01
	Cm2NQ9ixSlNd3N9bpfCPB1zcNc9nwOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796960594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nuokVj97cWtlQ/nFLX4f8QN9aOh8DFc+sDtkHPdRB10=;
	b=NA1Hb6krj7VpAXvqVlm1immb69geZTrgD11BCtVFgYro55rZ4Lh2OdD+ZuWDtMQG4GCWme
	x+ffg95zWEX7IihO4tuOxCZLFdsdz7j9YDEy/UKBKfN/crXUYJJDaHBKTIlq++uwJP2LgQ
	Ll2mdKHkl/A0nuLAKngnJMVpL+LmyNw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IbdCJveL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=bfvrSLkKc+v0Gk4MnMK6Gq9j79u5nymeJLncGhPFSzU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796960591; v=1; x=1797565391;
 b=IbdCJveLblc9ZXlDrNTfD5M5EKj4SVtQX3/OEDGBh5JVfRPwgaxobdJofzSaBl2tgjLp+Vm5
 77UdLgjdZ0aqWA+fku4m52r9qOUcTVWt7g4GNvxYAGoLOOec14+dm6FSTzryKTcS14pC80G0FXn
 5QYOUT9WiDBNyTa2zyncAMWc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f0739fddf0c7e364;
	Fri, 11 Dec 2026 03:43:11 +0000
X-Mizu-Trace-ID: f0739fddf0c7e364
X-Migadu-Flow: FLOW_OUT
Message-ID: <95880337-69a9-47af-afd7-b06bb80bfb56@linux.dev>
Date: Fri, 11 Dec 2026 11:43:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
To: Zicheng Wang <wangzicheng@honor.com>
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 linux-mm@kvack.org, Ridong Chen <chenridong@xiaomi.com>,
 Ji Zhang <zhangji1@honor.com>, Tao Wang <tao.wangtao@honor.com>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-2-ridong.chen@linux.dev>
 <20261127031110.1034854-3-ridong.chen@linux.dev>
 <179695513296.1693072.7105032761120722304@honor.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <179695513296.1693072.7105032761120722304@honor.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CA3DD20005
X-Stat-Signature: 9brybpe4wfkb4cbk5xjnofuibdf5ncjh
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796960593-49838
X-HE-Meta: U2FsdGVkX1/oUDR4+YKjqK6SugYnhsfWZ7lDZxZj1VmgqHGtX7hqa216vNEciVkCqfpsH04m8C/fFCJxuJW3IebQ+sWWWXkFQVWkYWv8GGKmGLyts+DF4eBT3KgLhNvMHAK/NuTWkACJmU3vyAlfDmcqk628lRf/s3de0JhqxeqiRXuBKSH15TFrscrFqkWOMhKnVp3cSLe8kMxVfaqETwpEoqy86sR1xyKcUOSbFoPrxloivjUXEK/WWo1rssiuPVOwcox1fj8sGKXyWPVgU6Yj1sfmu+1Iz9XBAdLj1Ga4r9RusznmcoBcygvtJAXNd/tw6E1Ht9ihhUxZEQrREex+TtyL/wXtsgQveP+TF4LL4l+TfoT3vejP8KJ6UxwR6dVSmQ/e7EMP6TcXgID6BSVBkyaiiumI9R0AtbNwUIXZ8yviD6XvKpLrOqJYlKmfiRS5wZRlFYVLigMHKbe9YKONYLtjaQlcTGFdnw52OOloBuPkWBH4/IrruJCftnPjhFs+V4zaAXPCDtSk40ld6PduIQ5rBMZ37/zyCHgqFFi4IoeB6gRgDD+mzkfUSzezorgtVwrSCMZCtKpM5hWRr0r652D0KgsVymB7Cvw7v40QHHyH4wHOpQup0j0QqZUR0WpZ/DQT0NdTJIkrjVdYR05EzACJjpaSyNLvvqX7RfpAgxtk8Ulc8LwLppkTImX64RY7SpVj8+xHw+X6mDEri4K5L6VXr4ZNPrMU6qAYAUj1QVTfaJWGKseAxctrmMNWqE7fIVPshGNdrCxZyDEHqSlyRs96odruEajvj3bQFdhrVW4Z5pBnp90HiisgKiL3EvAdJdEQ58iICZIWw6XRUyTi/4Lixkdph4iKOTFsdCJnDyAqeaFJmCyE/W+CFtZAVrWX5tJ7Y7r00XzgLZE2yMMJd27jZ568Ki+q5eUTZFKHBVDUmY1GvNU0FEBr7WhuYn1vpiRSrA7EY2OeOIo
 HKZvqRes
 wAN+SlFZsuBAMcBWcf4Six4X1a3T+vTX1O13/cacCNAPCx3mLM0rumTeVNx9NkW1fhf/99SmTtSVPc2LS90o2rgJkrEq1D2w8AuU1MXsLfwQEWfeCycMKnMntF0Om8nMqK7wpmVcf6OrdzL/SxInWJi9ggXgj0cUVWaz9djpKfIDuAVi9r5XH3nXnxrOvzd9+fNmEFF3yER0uNiVIt6pCSx/XTisU+SLqkvadnzqpTuzLp5TkXnGX/GXhP3S5rdPbZt2kNQPvBSAUzzSUNZX2TAYnzVgOYMASDlCqML9Oe4ahIiGmXeuqWHIVppALlyXpKFimMOsX8rICrhU1ArTLHfAY4O0bmCx1kXNu7FHK4p5qPeFHPjlKnUks344QCRyqAQhaBDewxpQjmAqCcmTByAVPdAmPZhMschMJZcasyL/hgx/XWXZ327fY+A2d753qGvYNCQ5aNDwcqAeF95rHWZDdPNTG5fT0KiQ6XBn2H5Xn7PQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 10:12 AM, Zicheng Wang wrote:
> Hi Ridong,
> 
> lru_deactivate_file() does the same delete, clear active and reset refs as
> lru_deactivate(), but only the add differs now:
> 
>    lru_deactivate():      lruvec_add_deactivated_folio()  -> min_seq
>    lru_deactivate_file(): lruvec_add_folio()              -> max_seq - 1
> 
> lruvec_add_folio() does not cap the generation.  Since
> lru_deactivate_file() has just cleared PG_active, lru_gen_folio_seq()
> falls into the "PG_reclaim && (dirty || writeback)" branch and returns
> max_seq - 1, the second youngest generation, not the oldest one the
> comment above the function describes.
> 
> That branch needs only PG_reclaim, and an earlier reclaim pass has
> already set it.  Clearing PG_active and resetting the refs does not touch
> the flag, so the placement is wrong on entry.
> 
> There is a comment right above the call:
> 
> 	/*
> 	 * Setting the reclaim flag could race with
> 	 * folio_end_writeback() and confuse readahead.  But the
> 	 * race window is _really_ small and  it's not a critical
> 	 * problem.
> 	 */
> 
> That is not what this is about.  That race is PG_reclaim being set after
> the add.  Here the flag is already set before, so the placement is wrong
> either way.
> 
> The fix is one line plus moving lruvec_add_deactivated_folio() above its
> first user.  Happy to send a patch if you would like one, or it can be
> folded into a v5 if you are preparing one.  Let me know what you prefer.
> 
> Thanks,
> Zicheng

Hi Zicheng,

Thanks for looking at this.

You are right that it is not the race in that comment. But it needs
PG_reclaim to be set by reclaim before the invalidation, while the
writeback has not finished yet, as folio_end_writeback() clears it.
Without it, the folio goes to the oldest generation, or the second
oldest with PG_workingset, since PG_referenced has been cleared.

When it does happen, max_seq - 1 is where lru_gen_folio_seq() puts a
folio that has PG_reclaim set and is dirty or under writeback, on all
the add paths, as it can't be evicted right away. And once the
writeback ends, folio_rotate_reclaimable() moves it to the tail of the
oldest generation.

This patch is about anon folios promoted by folio_deactivate(), and
lru_deactivate_file() is a separate path for file folios. So I'd
prefer to keep it out of this series. If you think the placement there
should change, a separate patch with some data would be better.

-- 
Best regards
Ridong


