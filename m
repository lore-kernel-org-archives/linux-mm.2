Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4968606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SlmR2uuq
Received: by kanga.kvack.org (Postfix)
	id 84D546B05B1; Wed, 16 Dec 2026 06:45:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B0646B05B4; Wed, 16 Dec 2026 06:45:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 679C36B05B5; Wed, 16 Dec 2026 06:45:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 36A996B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:45:36 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F3326120351
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:45:34 +0000 (UTC)
X-FDA: 85549666188.05.440038B
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	by imf08.hostedemail.com (Postfix) with ESMTP id A1CFC16000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:45:32 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SlmR2uuq;
	spf=pass (imf08.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.14 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797421533;
	b=YOxFmQpTKD1/pBb7tEHZ7CS5NyE6iOLONrg82iSyPzZAmYnJaU6aEDN5qGuPNt0Y89Om7y
	hf8P8H+aKNBEcAhxjqdjSD+/uiIIibamE24n7Hr2eL9IPnc7uvLkDD3gj8hCW1lQ+L7rbT
	OYzB5rcABOif/22rRiJRyBllfj7agWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797421533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wqYE2tQv7sDOYItN6DouzbE9FmnIoPB6pC+2p3Twu1Q=;
	b=44BIheLuHGfV+SI3fIKdgiljfQsYa1zz8Md9liOL6RE/eJ8zLh6NuefNM20VXkEKQS4peq
	Ol5u+84BrMpDyjPF/hBpU0l7rSI22aGfNpSjCHrKqbGrPfHLJEcNQgVtAEFr12TjCqGAyg
	nQNl2bbewCRfGo+UV9X96gbnvOmxNFE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SlmR2uuq;
	spf=pass (imf08.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.14 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RxxLmFP5GRYDOJvbPgoy7adTzN2+wSXoD2zuT/xDH4Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797421530; v=1; x=1798026330;
 b=SlmR2uuqSZIDkTgsqKAGnQkuT0WqT3i9NSu/5U0uywYCErj/sW7y4XlzlzO7VNM44o52sGFA
 iVvvV2LKdBknHovDN9F3CmaaI9NdWzPd0jjPa9wYOhj/YaTcbtApY+bO2zbaUiT2RiEdbT8VC+i
 stF8TsBjvOtnhlQG6Ksqf+Js=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3eaab8007f3b0d27;
	Wed, 16 Dec 2026 11:45:27 +0000
X-Mizu-Trace-ID: 3eaab8007f3b0d27
X-Migadu-Flow: FLOW_OUT
Message-ID: <aba4bf63-9c15-441a-9dbd-6900b4e84c5a@linux.dev>
Date: Wed, 16 Dec 2026 19:45:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
To: Zicheng Wang <wangzicheng@honor.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 linux-mm@kvack.org, Ridong Chen <chenridong@xiaomi.com>,
 Ji Zhang <zhangji1@honor.com>, Tao Wang <tao.wangtao@honor.com>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-3-ridong.chen@linux.dev>
 <179695513296.1693072.7105032761120722304@honor.com>
 <20261210233825.5f4a420baa118aaba1755dfd@linux-foundation.org>
 <179722071980.624582.15112710983160273956@honor.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <179722071980.624582.15112710983160273956@honor.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: y7gwfdtg8nqeeayd9bto19rzifausibr
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A1CFC16000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797421532-904826
X-HE-Meta: U2FsdGVkX198qR6xcnlwz1jmxZ21sHlAZ8T8UhF15u24+/cNJ6uF7tAGnXt/uYi2pbgATErC565ZLkQDbnZIgCrxY0lgtXlOJ4W1bwh+Dzs+rcOr61faeDUqEcyIuPZQZB98wi8dZgbkdIS6ad+y2T+qrqH37oiuC7gSd+kpC+zZLFIU9B0oHacdCYc0O6SRHrSqwdWb1ha+hJrXhs62TyTIpvA82YX5r4WEJPizoGzvLgupI7DhIRK8SUll1WsRk1kPdTp7dl0CBJ+DzZArAt9qdlai+TjrpL5bbXAgADgYwzwdopyCdsYdfkogZTJ1ml5RqqvLJuTF1HT2+MgoJJxKEPenKaf9euRRPGE1ONH/NKNK2US5y9vYs/d70OG1BKFt65NnnNr903E5IKc+qQ91Ij1kVyUOVuXEu7Ns35ryjm8CwtwWlBdlALgg8pYDh5fB5199mMAZM8fuDWXYJlWITybRwsRnv8A8geo3WZOUro2+RE1ZH8m1joJrdAm4MqtbTbM+aFwdzVW+IG4Zc/Yq94Y/8d5RbMdvXAELN60RV42Zy08uzr6i9zhbjr6VBFlFgP5+xGzyGta+fShB62TItkZQz8rpie5b+nwKHLe2eb8O4bSXZw0GNIyFnOk/OhPNq9OC6XCXGpGP/UozZn+s6MgTTHq38HRx+IKH358dKA+53B2fa8tS3FniJFG1bTYD+YIvgjeSzlKRvEWp1nYM/FMotZWQvIk66SqVnekPayQDdabMtXn8+GKHfhaTMqurqwTjBS0hKhUyynzcmRNyZj8tCD07AYjrP+yKCU/wQOOe7tafRjm3ZR2pT/hqkkAkSpZ9R2mhlNWb3XXDjiGEE6E2jw1GEOPn5+9ZlkBfy9qs6I2GNV8drpNULbc49A9C025j/uYySu1wKf34gIwO2U+n6Hq9exBNrMDcfJCcrOl5RZ0qcyQOZdSt8Up5CnDbOQsIUwScJTR1aiv
 p1B2lSWX
 ENN7HQN15oaZ07jVK9P7oP5c5fI6+uwfvZB5gM9oZs5BnVeJ1xgGz39nZsUL4Z4LHrRMVryvkvPZQkoyLm/r0Lss73cQrWpeiCGHmHzMVRrigwzm/0H35vGZTfgUytBq0H2ZV1QXrT5rF4bLRPqycQ7pmOfK6wKkZTzzbilypT0pylMnmt50vX+9ZR+uSmg6vp542Vjp+vMzFpwlLy/Askv/JHjWY99vZ8ayR5qPRe5K+n0lkPmjAHn6CEd4l7Zg6m9FzYuA+1Sy9/q/gDP4pgyi4VMjkbwXCPsUGk7Ijki1YD5Ek8PLgUnkjRdE4w2pk3oF4C1u1OpuWWUSTzZakXkvSqWaJ2bgvcvjLRzI9QzoaWekdky9yJsbZ8FMzHyecx57tEmObqMKgzmqXOKim3VsSqncXcSIAcDRfS7ODJZw0lk6A5MUW5MX4Q+BRE00+WHz8CZJCV9oJHRsgtiToR93OXJxFOFpcCTpTWRrpLbAvrvI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 11:58 AM, Zicheng Wang wrote:
> Hi Andrew, Ridong,
> 
> Agreed that there is no macro-level benefit.  I found this while reading
> the code, and it is clearly a corner case.
> 
> I still ran a quick experiment in a qemu/TCG VM (2G RAM, ext4 data disk)
> to see how the two trees behave, with kprobes on lru_deactivate_file()
> recording folio flags at entry.  The second drop_caches is the trigger:
> the first one leaves the victim folios dirty, and by the second one
> writeback queuing has marked them PG_reclaim.
> 
>    sync; echo 3 > /proc/sys/vm/drop_caches
>    dd if=/dev/zero of=/data/victim bs=1M count=128   # heavy IO load
>    sync; echo 3 > /proc/sys/vm/drop_caches
> 
>    # folios entering lru_deactivate_file() with PG_dirty | PG_reclaim:
> 
>    before:   46 per round, stable across 3 rounds (of 5491 calls total)
>    after:     0
> 
> On the before tree those folios land at max_seq - 1 via
> lru_gen_folio_seq().  On the after tree they land in min_seq on the first
> pass, and the next deactivate_file_folio() early-returns via
> folio_reset_lru_refs(), so they never re-enter with the flag set.
> 
> So the fix does change behavior for this population, but at 46 of ~5500
> calls it is far too small to show up in macro numbers, which matches your
> measurement.
> 
> Would you like to keep the fix in the tree, or drop it?  Either is fine
> with me.
> 
Hi Zicheng,

Thanks for the experiment, the numbers match my reading of the code:
only folios that are already dirty with PG_reclaim set at deactivation
time are affected, and that population is tiny.

Since Andrew didn't keep it and there is no measurable difference
either way, I'm fine with leaving it out. We can revisit it if a
workload ever shows this matters.

-- 
Best regards
Ridong


