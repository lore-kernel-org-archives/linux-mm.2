Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AB56606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 07:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UlkoKeSx
Received: by kanga.kvack.org (Postfix)
	id 5E0B16B05B0; Wed, 30 Dec 2026 02:23:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 592186B05B1; Wed, 30 Dec 2026 02:23:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49BF46B05B2; Wed, 30 Dec 2026 02:23:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2346C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:23:43 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8E0491A0AD0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:23:42 +0000 (UTC)
X-FDA: 85599809484.25.578D1CD
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8DD8F1C0004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:23:38 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=UlkoKeSx;
	spf=pass (imf20.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.114 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798615421;
	b=OkxO4jAmwOS8UCJE9HAFh0TSqILon+0kfRMw2zNuVsDKbIN/FdUKxkecIbioTjIV95Mhom
	2db1GR9Dfh5BUcnFrnVKbp8MP3SAzBQOdmYKYhFgzNYCNkwPLy3qB6Vbs/uYV/lChqjBKX
	X9/wlRo6fsNMQr9YE0z3ssslQ2p712s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798615421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u2jA6j+jLA6dllL1NAud1CMqWWjQMtdXs+STb08H2Ag=;
	b=m2IwaIwCMtbI7UMKXy/NBuCvyX14lA3qIadZPWdORUY4WSheY4Q7lidzt3Awr8L9c86U0d
	QPp2X2pDKY7xJsLS1DUwwEGe2WVAAp7FAqyfMijh3Uqeg/vCUpBo1WPHRHK++zLbfXqo7K
	TnuHBqCwAKyoX8pzbEPe4UOzla33n1s=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=UlkoKeSx;
	spf=pass (imf20.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.114 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798615413; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=u2jA6j+jLA6dllL1NAud1CMqWWjQMtdXs+STb08H2Ag=;
 b=UlkoKeSxvmAswtpaasjsSqv/VPW3RqD+hVkZDvhWqBUpFQY6yOpFPFBMbzUYHOxpTbLoz1
 rucnU2wVAozY5kRE1+0sMHY/1NhlTY0PKiklb+OMT0oiTNYzQLvjLZ1UiH1qpBgYzCuNNN
 +c1KmRwJUJvXs6+LEQC69P+ZEIyLCAgGLSTWqcO8ho3Y7V73Jia0bZPclvqRoKsQ2xbNRS
 ItFB2x+6p+muAI0AoCRZOubAv95b9F6/BpNUzZX2hBU0vv5mnbQ2CWErgCBye7A4QSU+aU
 ne+WrHGlWkuXtr7i9TPyL4txUXjv0KuNiTlkAbzPXuQ6OBk3nuOTvW2KLg+Asw==
Date: Wed, 30 Dec 2026 15:22:51 +0800
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261230031607.3230862-1-matthias.goergens@gmail.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261230072251.1797227-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, "Lian Wang" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b34b173+9449e9+kvack.org+liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org> <20261229070153.2580621-1-liuxiang.277@bytedance.com> <20261229131615.559130-1-matthias.goergens@gmail.com> <20261230031607.3230862-1-matthias.goergens@gmail.com>
To: "Matthias Goergens" <matthias.goergens@gmail.com>
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7wyen6it46kjj6p5gs34qktrtdqosrqk
X-Rspam-User:
X-Rspamd-Queue-Id: 8DD8F1C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798615418-922096
X-HE-Meta: U2FsdGVkX1+d1dXkScZq0WuuNgJWh0XjM946Ke0W9kBCFZMPCWahp+trTLOAzyfWIP3R6W/24DAo3tgIKhof+o65Dyz/F6ghiqYesYZO8xVSuSwmPsJg0r5MVGcdE8poqqqzQZlOxZNHNrQ8d18vEwpXatTeoMZ4+TliLN+gu5b8ixbo5OLR9qS7Ut4HjJMPLvR0CvTJAsEepS0MD5MImGV+BilEcpTYIQ9OVCEzBK73yfMYj4UC77GLPn9g1CSKhkhqiPs/48r2zsRZXbhB+R/EJi0wAofLTV6Ch8D8DSMZyxnj/w4crp406H/sZJphVz9pNoQiEwLntjVlSJpIHpRhzgFgXZlgL0zxyDNU0X4Cdd4vJ9nLLkbXKDQQb2DjRe5ocszuMf4jziU5dIRYLMfmqn4NjBx1EC3Z/Qcl1sXeCHdemoA+lJnR5QQ/8LzMsMdws6v4fyaFmperC6NdzA61gbB83p0HeBVYdMrpNP3x/LpelweLZj/+b+3QAQrHsFR6iXbU+Rl2gAoZj37O1oAgfp3F8YelRuuv1rwMSf4iCandOBaZwveFMuc+oN0g2ZE9ii+0rHZP6KhW1uUKsQddC1JfzhCvMvr/fn5GefWF3KFmMBivnyMZoTZGQh4v5TDgKh13Gz0RKCZqA0aYfICOJRYJsDDtIp6Tv+l/TCURsHnebHPmP5w0xfQX3/2ClJW/QtDiJK0p3ENWqUe/pzFx+gShQaqKC1SIz5TWr++dVE7hZ1ts7ic0cdFLWL0ShH+BraSTqfS8rTQMBUJAKdG+tSr9LqqJ6lvUmLTwVmK4BJoYoldbiKn5zPwemyVXmHsrLZ6hp+AIRKYTyZ6QlPnFlOxBw5VY5Iq4fUHopR2reHJa+Ozk+BCoumZcLGq1ZLhZhO3hhU1tdA4ihWe+xtkDHZH0licHAN6PIWAU1N4UCQOvCXC4L50WzrV9iIOnLj6Wx/nNC8Z1CyPBnmm
 0VvmiF0s
 Y7FczdPa8dNUlidjW1NzHvQ4Wdw0+3J9El9DkEcm5fVPkAvmn7V8P4XZXkqdHWwieHHErxcgPCie8olGDx/E/GF2jUHMFdfUeiLICv8SEm5Wt1Vm0jBlUSOyLEOYqBO5KDxk8ByQk36nUW+4pl4fEMsXNBvttz3TgEdB5redxtYQuJgpBzzAX7K2LhPyltBQLBucLgZGz4FlTFb3xsg+mAO0nOzdQG4BY4eXEg6lsuMy6oTz+mrNGjeWWy/gue2378qwZ7baptikZuP+QYAD30ycDdlhXGApU4VP6Xs0R8WFKCjMxlDsWTtTMnwxZ5FtgXJC6NdFW159qK/OP/es0U6okr8BPtPy0QpzF3L2lVa5JnBEGtycBDU9hmGiS5T51Zs79Qo/FjP52cld4qKJWxdcOkiGUZ5SJLXkxYqIdj6cBUz7roCejrjhfrDV023JLlu35/d0yF8D4Jp7C3rSNBg7khHf1/1NPI3j07HYyxNqUQcyIunFn2xMfIl7mzZBA784n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 11:16:07 +0800 Matthias Goergens <matthias.goergens@gmail.com> wrote:

> I've now run your patch itself under KVM, on mainline 19ccdec18fd3. Two
> variants of the slow disk reproducer, one for the whole VM and one in a cgroup,
> ran out of memory in 40 of 40 guests without your patch, and in 0 of 40 with
> it. I still think it's the right fix.

Hi Matthias,

Thanks a lot for the thorough testing across both QEMU and KVM, the
OOM reproducer, and the Reviewed-by / Tested-by tags!

Showing that leaving locked folios at the tail (even a single 2 MB
folio or >= 32 locked pages) can stall direct reclaim for 16 rounds and
trigger OOM with plenty of clean page cache left makes the impact much
clearer than reclaim CPU overhead alone.  Catching the khugepaged path
(an uptodate 2 MB folio added to the LRU before unlock) is also a very
valuable point beyond readahead.

> It doesn't stop all panics with the mapped file, though. In newer, shorter runs
> of that load, 2 of 100 guests panicked with your patch, and 2 of 100 without.
> The two with it came later, after 8 and 12 s, and almost all file pages were
> still mapped. I think that's a different problem, the one that patch 1 of my
> series is for ("mm/vmscan: wait for a contended rmap lock before giving up on
> reclaim"): if the vCPU that holds the file's i_mmap_rwsem gets preempted,
> reclaim can't unmap any page of that file.

Thanks as well for distinguishing that unrelated i_mmap_rwsem contention
case and for running the 300-pair large-file read check.

And from your earlier reply:

> 664208a30604 is in v7.4, so I think the fix should go to stable, too. Could you
> add this to your v2? Please use any of the results above for the changelog.
>
> Cc: stable@vger.kernel.org # 7.4
>
> Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
> Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>

Sure, I will add Cc: stable@vger.kernel.org # 7.4, fold a brief summary
of your OOM and khugepaged results into the changelog, and include your
Reviewed-by and Tested-by tags in v2 once Andrew is happy with the
direction.

Thanks,
Xiang

