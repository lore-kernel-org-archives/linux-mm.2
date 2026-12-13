Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5776606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 17:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTPfZHJZ
Received: by kanga.kvack.org (Postfix)
	id B57786B00EF; Sun, 13 Dec 2026 12:25:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B31136B05B1; Sun, 13 Dec 2026 12:25:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A459D6B05B4; Sun, 13 Dec 2026 12:25:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 745EB6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 12:25:01 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F2823C014D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:25:00 +0000 (UTC)
X-FDA: 85539635160.10.B085E06
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf19.hostedemail.com (Postfix) with ESMTP id 252471A000D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:24:58 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZTPfZHJZ;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797182699;
	b=AKfRQ2nAYN5temHcWTPSj338/oogP+Tb0mrv+kJZkttvoFp12FfUgOI1QGK2/HhC5MACdd
	e7EiK2FXlujxVhBiRc03kfAuOfyiFGwrNF22P/nThUlLeRzHd0De1jSRWFixF/o4AkDqQw
	Bjez3axG37Vr5i8kkotrhCQeFoxxlpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797182699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
	b=J8EqiaakApL511LiZPETnYmFaHKFkTrJUqgsnZEn1g3kJhFFfKMMZz4P4ogotToAZGVRjb
	G0dwJf4dRgmqg4Aqv+ki01SZTk7p9yC1reldMkvK5ByxFdbwtxBbRPKdegz6kV2R2wTD2t
	+p4l0D09NgV+ml3y/pFlbRadsNgw3KI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZTPfZHJZ;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so10572695ad.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182698; x=1797787498; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=ZTPfZHJZyPitcyATT4e+9LRUhk7r8NPQG/bo34Ostm8aK6hFi/9hEQ7lz4XJXs3I8a
         AFhwk3lc2NsoSQLEXeByb1BIKEC1hMj4gtcx6DpCtF8yQ+6Bs2j4u2eOfOizqu5h42sS
         GopwoAnI1700Tj367V4JBp8Hr/5/tP1bBn/vZuc6ugZ9R4TId1O7784q3Cz5l2ygdVwD
         X3vTtJhfZ9Uno1OkhPDOY4CLMIErg7sL/qdQ/3nbzt/7/rlo1/vBsshNTEkyV81JkNJe
         xb/SPtwiLhUeR738oMzgNNgih4U3snkdVlK50Yjp8s/r4tZj8tIrAQ9Gbhci8o1qY/GA
         dEAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182698; x=1797787498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=W3/9maW+v1CXT50EUHAwZjUmV0s3KKhLAWOtb0xyW4PwgaMBO0uEuQ/GQ0+/GSTeG0
         t2jtZOldrE4rqQcNZCYleHcP88gMwMXOUAFP92vxp2mMwer6uLVq8szsfxZHgPFj+V+y
         Af9qLiqBsw/aqT3Jwga8TcNXM/JOxI0z76yamPlAhsENci5DQlv+I6eVzlg7GK9tWKwK
         9PjyBBFh447MMZFq39YmxPYKcXLksvPK2U6awHoZ7lDlO0eWtLGKgrV8yM5DA1kUdkKO
         4tCX1cdR4cLB4GIx/1mEe3PdU1BJiCWE2yMT1Xu0/mTEzshAhOCQiFB+49ILKfTuS3Kg
         ebuQ==
X-Forwarded-Encrypted: i=1; AL+hErE3DC9+/St6u0/ohRt69OMzhqqGXNgBy/gv/9pGjO7F6qjVkBDVQqiV9bTnNE5DTQxpICAoGaj+xw==@kvack.org
X-Gm-Message-State: AB4q+uEZqEHM6w56DkAi82F9yJ+zQIu831S0o0/gtkCxc+cqtaqh4CIn
	Wu8XR6M3ZpxndaiMPotJrEEgE6GbJbORyzpfL448WJkFX5ScHpNARsOf
X-Gm-Gg: AZFdTZeaM8rBGNnA33QB3iVV0pLqwMs8qXBDqldzLPWAAEp+JTh0KwYzEcVTWirH/fS
	/6krk5xZdP0lklYB5umRZvYJamqHzXWWrIDQUIAeoxWTo0Ea5v5uYkHkvlOt9GE29SlsoOMeu3K
	UkKywG4vADw2WM833b3YnKQ9NjdxKRJXMgLwoZZ2uxn32w+fQEVt4/0XIrXYcEy3myWSmMmUiQV
	fKhNcvPXRG065ktSIvFQ2bCtvswCHd8LBvsCOwu3/+ku69Q2y7txdJtEGQu8Rng2wOM3vysxeiv
	QqHUKlya10p/l9S11p+ZvLCkk4jeoRsQIQqwOmbyfO6ntT5UbQZt8NDvsxF4rsLdwqcDZGZ7mNz
	0pRQCE+ourKccjHAED67ZEEtwMcYkqbNkGuZjnAWGjRvT3XyaU3fwDy+bIJR7u0maOP51/O0h6q
	1WGPtKIXXLmv5uCCOMckoI81QQr17YJGO/DwNABFyHqO84Q6l8tnmI3LnzvoulbH5JpMd6KZhY7
	vBOnRiUThr1C31ghuIFNoW6tKnZnw06is/89+m18Ah7Ysh9WkG6wcrgoQYEddLel+KdCRKcFWCY
	QhnLWbrA6zl54Rf5t3FltwW611Xu7NhxZN3zi1wQTrtRX7fTXmjiwTMjuEajz7hs4WUTFmieWFS
	IskfE6RGYSPfM4pNEhCKmt57qa3CtLKFcnFp7zRW+z1VoQ6U9UMFTogJY3WlrsA==
X-Received: by 2002:a17:903:3885:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f4a9296853mr33947175ad.15.1797182697851;
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm20598525ad.76.2026.12.13.09.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:22:32 +1100
Message-Id: <179718255268.388778.6537896078957883212.b4-reply@b4>
To: Lian Wang <lianux.mm@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261212092649.40485-2-lianux.mm@gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
 <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 252471A000D
X-Rspam-User:
X-Stat-Signature: ds7791tfe7mj3zr86ucownxgc1ztq54p
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797182698-52000
X-HE-Meta: U2FsdGVkX18zR4AQmpdgc4ov7RwAdjV8rQy8ML66HRFGUB7LchtMpGeiQjNeS3WAr5f1L8ZOP9m58jDsVIz7OX9PFoPRBxy0KFOzvuCJYwKlpirq6oRkza4j1uFk2FsukNPDA+F3wQ8NF1qo3omc9XyJ3vfP7THBc0TZk4r+Cey0+65IhIB9d3zov79uWP2wIKLEb/BpYGd94qs/rNCZoxxengqfviHcJRcO8EsDMvXFNL2/avXpQrEMPInjuTX1v+a39Qe5CYFYJT3GwtRsGlUT30bCItcs8U3ovyeVgRDKBbMrLGzFGTGOmLTB1KF9wC7TKAEQYVggB77LHeJO07u6mywFFgbuuITu/nnX7RxRaQA8FsbZWxwXIUwSzZj0C/4EB8b1ah74tGOj5+gmrTca11ra31oNzGHY3YvyM7FmjeziUUjUGlXEtuX9pY81ubaM5VT9o94RWbl0AgKAQLFlA1Os/HhLCwzRoytPFHbwiLsUxPoSbpDHoLmg818btZi+2Fs0NTbi83RXkvUut8T0TwdUHdayHJUQNYGOs01BT58u1ZpHBpnfDQ6UeIvlA5FmoK7AsZfFwFvY9aG0iJu2oF1QMTY+B3BBKxFypJxVnig3O5HzfdMSnw4zjZ9CFZZXv6w50bLdEmJZ43KilebsBc69BJ3CMLuQ1NXTG34NaWCTbRyvtlcPa6GiIqIeKVdTXYSLneRo8mf0dg1U17VQiiZZMZbf7o6xrfMUAwIUeF4E5ZhwknW7rlkiRo/iJy80gmEoXWQD5qZ5aRwqrqaBe4uTA8ZL6mOX03lvCFTnL0DaU3LJnvVT6BCp4mlY5McD2g3iOH9EWHs1BAbzFOvW30M2TgC7Cr9jH2uG6nhc08NNdQu2AqUGtgCSDJkvzoAPsRJZgh7m/R/0ICqKUh+G6q33dWd97d6FI2YtiviWJwpYNRH5ThezWMnTA168aC4V88+3Wkrgk25GTFI
 zrQBagBE
 g8qkIAKys6vhZKLPuMRAM0id/7+yRJDQXZh8/0aJcKooOtd9Mx4lMcD7f2BUZYzVrvO2Ul+LtYpUFnjmnO9rUgk6+ZD3/Wc3UB3RPaBUVHRUxOVml1sB1ZYCb6oQEDepSKKu/n6rSJcfeOCgurUxRrUUyzSSqDUwTgDhZeHKQjxJAmFCOjJcWTf9nUUlXu2eclDkBsWwYEuvpjir6KQ9KRMbC2FmCTkld2cUvCkKccD4m+gBG51eH78oCfRVyZwr0fyf9V6uBEDxxU2l55wTNaeakrcbaDxxl9ogynXDxd9pvStBQgSPzUToku9GntwOTCw7McROIJDGmUzIIR5KpF04mihC/IoOX8RkBzvAh5yyMN3XQj5Q6RKjV81oqFyKZU+ASs1drZ4jp3JfLRVl7dNnHrVSvNYOo+3gjOXSaHv81fq1tf6kPpYZM6VFhfQdzIQo5i6E/I4r+dg8e252eAaq+8zxlQA9qGtRW0ISz6VFM2++GOjraPL2CYMYdlU/CURByLh1JkghWxQU/On4tcwIPR4YDyxlBYVB0JHe3M8OgSCdZYoBO+dn5w1v3KAexNYP3OIEjkfB66S9qt3rG8o5IPtbxVjZ3l1qAqL7vb40yjoVOI8d7XhhiqRfEnqnAZewVTuRpFeiUvQYZ8388qw5W8cbdbBOn8Nb/2f53WSqYE3JCC8eckAY3jFTxXvzQrQOIskilAYEbqAeo6yA7Ojz8DZBL51GT+ky6YZbeBJp9OSY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lian,

On Sat, 12 Dec 2026 17:26:50 +0800 Lian Wang wrote:

> As a short-term fix, I tried clearing PG_idle in FG's existing
> cmpxchg. The bitmap then picked up all 128 pages I read, without
> a separate atomic clear. I can send a small follow-up patch for
> the walker if that would help.

Thanks for testing it. I think the same trick covers my patch too,
since folio_mark_accessed() goes through folio_inc_lru_refs(), and so
does the look-around when there's no walk context. Clearing PG_idle
in the cmpxchg of both helpers would handle all of them in one place,
with 32-bit still needing a separate clear.

If that sounds right, I'd do it as a v2 of my patch with your
Suggested-by. Or we could make it a two-patch series if you'd rather
send the walker part yourself.

Thanks,
Aveline Noir

