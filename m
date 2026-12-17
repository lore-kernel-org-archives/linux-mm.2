Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53B28606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u/r9+suA
Received: by kanga.kvack.org (Postfix)
	id 71EC56B00EF; Wed, 16 Dec 2026 22:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CF3C6B05B2; Wed, 16 Dec 2026 22:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FCE86B05B3; Wed, 16 Dec 2026 22:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 329996B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:22:22 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7B9A8401C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:22:22 +0000 (UTC)
X-FDA: 85552026924.26.E6ECEF6
Received: from mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	by imf03.hostedemail.com (Postfix) with ESMTP id D78752000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:22:18 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="u/r9+suA";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.56 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797477739;
	b=eKsfXf/4rPiQf3RBJudYEeCxfjH8Y0FWsTv63QNy9EtNWp4HeqESfFIfFTgsZfsi/qKuaV
	DrvFTHqMMJbhFfli5JrpWAK5yIPrd3LZFXEtqcFwnvwstyAiUO+2l0G0/RsB2JX873Jw+m
	g6TyfkCGBJ0yMm/KUzbgOM8G0sBCdlY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797477739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mY5PaYBqeYLyJ+LizluOjBJBhNJVWGA5aBneNoewaOY=;
	b=MjVcNlg21Uh7+ipCrN0kLhidPreL6gggTj+4SIY3s6nZk2TB06ydXpGOgfuwAcgyIYC3tN
	13PkwYmVISLAoVTKqeJfKV1/O1Ucvj0vP33mrjf263/FrUkq6Yo/VJtfd6scXIn9ouLm75
	DmzGyFWPoNpY4q2TkOeeI+Q0bndLDmU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="u/r9+suA";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.56 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mY5PaYBqeYLyJ+LizluOjBJBhNJVWGA5aBneNoewaOY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797477736; v=1; x=1798082536;
 b=u/r9+suAIxVUJbPW3r10RWvbA4R/gqwVC6D/tcLs23Cft0jIsAhAgeG9D10xOxcGoCx0Ics9
 gUXN9YmnmCOk/UYGYyGfopIOd/w2DbLEIw2E1++/34wrL7MfaGQRO0Rhw+JeknY2oB5XGuxY7To
 0jxtTryvLELu1qWaGSdPcVPI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3669f31fad242c52;
	Thu, 17 Dec 2026 03:22:15 +0000
X-Mizu-Trace-ID: 3669f31fad242c52
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in
 __remove_mapping()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
Date: Thu, 17 Dec 2026 11:21:56 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>,
 Kairui Song <kasong@tencent.com>,
 Nhat Pham <nphamcs@gmail.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-rt-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 Meta kernel team <kernel-team@meta.com>,
 syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com,
 Yosry Ahmed <yosry@kernel.org>,
 Masaharu Noguchi <nogunix@gmail.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <E5B1AA5D-E814-42C6-B276-BA729C3CE8BF@linux.dev>
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
To: Shakeel Butt <shakeel.butt@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: peqsfc1p9x4yxkjr6t54hk3fb1b4t5dj
X-Rspamd-Queue-Id: D78752000E
X-HE-Tag: 1797477738-945792
X-HE-Meta: U2FsdGVkX1+cZs6rfLhxrmcwYN1hW2mUnbzUilxI5mMc+Cz1Wa2dqbtnyHGElJRq0eSIeYOhr0sK9dRI5h3ZYdeHnHTA1Q+u4cT7M1db3gG2YhcrxDw1V2m7N48bMtFrlUpxAbd7TTtRT2vSp5079G1vjCaw82Dtkh1wJiZlQACj34a1p6+zSWYlGXwTm/FBelXGwef6OAsOc3qwFTkhXD5qsD/83pjZ8SQKec6x0JSFwZvccXULO84UDAJ9K2nABq5JOSnVUBixLcuLUhq/8217yuX0xqxuWGLGk/1mAqV7v8ow073GmL//CQE9Z2W+ha2I8l8rmbuRBRwvpZdJgggqGZIZFtIVghF4Z1LlTNAbgb7er/48EfDEy7SOB/uHtJsdXdFHAcoFGPj/PI1gGj1za/pd3N7EUW6mIoKNgHo/DnEs0LFxeUGCdgEho5kfAIBK4BxDrSVB92vYNhw48dUlTdenLJA8K3fcDGZfQI6Pk47ShyXsGzQ4sgkSjHJvBpFvtmHYAPPQqvbB9/rDACwG+mStovtENtPL4rf46Mb/q7P4GVeXZEHqWnkiIy5gQ1uU+fF3Fr5r0IiyPiFPJoXdbyAnv9pQG8ymcYJ9LBtvs74u3HMsx4pRPI6Negf+AdhQUoUoLDITosw0YGJ6X/lVUgcHCxISX4VpKz1ZTBO764vreZaG2u4/lfpciSIkSilaaMynC/kne9/PgJ0SzhPQbLpXE0SzZRqfJ/N/s8YRVYhpilIHD+X4/5/cTUdESfQYLOSFE5V1UUL8uet9tUSi6kNDiV1+bZ3UAdwRqf/TDlusy2Rp683RTuBHxMHy5lIt5t5nOm7CWsobTZ9y6lywXHVL5OlQc0O3kxJFFN/9zB0Us6f+inBX192kb9oUdCRfd9LhYX92SiG2f8QMt8pa8LTlSZfUpdAX6uhjwwjDmZYRxyLc+STGNgUHz+X0O8WnPzKubI1wUkKOgQ8
 U0waQ5zk
 RvZVAeLbzLQginNmnYBEKeOHAqL9U+H47X3xCPptqeuwNTPF/YCa6jnZzhrSUk6UDdWmrpd4yOamf1VD5BS74JfCDiYfFyg0iyG1B97Ga95Go77CjKNxc15C/gUkoDw2fCdS91Mne486jJqKqK3WkBnP7Gs+cnvZcCeuA6vlbpcLU0dqtVJAj+bJxRxXOtBA1Mrh/ioKDVlpG2AMDCFcWC21Zofq7i2SQ7UIJVQPmzi1jCAqcm8IzuKgy67Er+EQwKgMTk4YoBskPBTTO4qbET3/xOT6Lek5Kin5MaERf1ZTL43fc09RenbexQ/If3tcgpvos6jcskHEOJs/Jc+cXwcScpUR2a9xjplxzry5rM9u5Hhfidi33XpWD+NeC+u0RTbQ/u4918t+9BT++MA8IZ53ilV/WYl62zddcPtcfUUY+ApzVIOtFEk909PFI4FQtL4IbWyxszfazJWQAJ6xyMozeBFEVowLVBij8Y7uQWbNl5XouFp72mk9Z8AwwqM+zN0f6IDwYNLsoHAVRXSeDoKEnxCnV0erFiazMHPe/tORTQpT7+JqpL2VVwhbKy9XOBqMUfGabYAq87ydcI8bZYdZ0K3AS7Ad6OW8hlbFxu+y6QlzZpn3Dxw/0UWVipKqtaDwXBjCz8bkK638qntUs+sYK/j4MnNbuiSaNB5nbWi+wW7Y0gMwzqLCAQOWbKbsRC4tjEK9+FJNXeF65Uc/6awY4DyoEO3EJcy9u+vGvMmQrvyhpzmLKH4h5c0kyDAeKY3SVW6srUAKb24PPZIkeVfyL68jmYwjx9XhL+grBFTGCdoOZxMNmOtn+ldqfU8I6/Ia+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 16, 2026, at 23:44, Shakeel Butt <shakeel.butt@linux.dev> =
wrote:
>=20
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>=20
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as =
it
> is never taken from IRQ context. The only reason is =
__memcg1_swapout(),
> which requires its caller to disable IRQs.
>=20
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>=20
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>=20
> Then take the swap cluster lock in __remove_mapping() without =
disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under =
the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with =
IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>=20
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>=20
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in =
synchronize layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


