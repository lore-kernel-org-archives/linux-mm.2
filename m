Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5566606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Wn/WoTSt
Received: by kanga.kvack.org (Postfix)
	id B77736B0621; Wed,  9 Dec 2026 21:20:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B00A26B0623; Wed,  9 Dec 2026 21:20:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F06A6B0624; Wed,  9 Dec 2026 21:20:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6AB1A6B0621
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:20:18 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA151120613
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:20:17 +0000 (UTC)
X-FDA: 85526468874.11.CB5CE98
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf25.hostedemail.com (Postfix) with ESMTP id 43A61A000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:20:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="Wn/WoTSt";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf25.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869216;
	b=YJ+jsuJ4XL2w1Bbbvo/eYD45qW/ybiQ3FzfK56tO3iHyuSYsbsSYqGRPnO8ZPStx1TZ1So
	oXhFfsmVx7c4sKtzV4zgnE6jPMKtkHn5Fwye1DB3lgVmFB+gX5NO93yoib2/XzqxRLcI6o
	5LBfHlloT4MhB89dYS3Ho9il5Jdg1oo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P36REhipl6x1JojBzA5YDWkLW2zRIiRkRx6imRB1E9A=;
	b=4vIO9dOt3crQacojHm3WpojV1jXdQZ/6O3/jdYphYTGu55PUbHgg3bgrnhNuUL7mzFKzP1
	o7CctLaKZTATUF5seT4bEpGZSTquIg9eoWL77FfVJWg/HWAqi58grRL5ABrmI4kmd1mBSE
	V942m57dpXvuczBqDnyyp13xBS7+1Ok=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="Wn/WoTSt";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf25.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796869210; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=P36REhipl6x1JojBzA5YDWkLW2zRIiRkRx6imRB1E9A=;
	b=Wn/WoTStprZn+VeT2O14uUgHbhyndOzEyksfpqYl+fMpmd9oiS0IGe7aUZO5YWJh22tTme+48IkN+nGJj0AmyJPC1GgBE0tmTw2WEPuFGlo6P0ca1q4VVV1LOL0i3m5fnYaunRCldefM0/H8zBid4DBoiUDCLoCg/ZdeeGbBLmM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGv0zH6_1796869200;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGv0zH6_1796869200 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 10:20:09 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew
 Morton <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,
  Shakeel Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,
  David Hildenbrand <david@kernel.org>,  Zi Yan <ziy@nvidia.com>,  Rakie
 Kim <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
In-Reply-To: <179685715286.3270528.5148457030069405213.b4-reply@b4> (Gregory
	Price's message of "Wed, 09 Dec 2026 17:59:12 -0500")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-3-joshua.hahnjy@gmail.com>
	<87qzg1yv12.fsf@DESKTOP-5N7EMDA>
	<20261201155714.294531-1-joshua.hahnjy@gmail.com>
	<87fqwgzau0.fsf@DESKTOP-5N7EMDA>
	<20261202150538.294531-6-joshua.hahnjy@gmail.com>
	<871p7zxaxb.fsf@DESKTOP-5N7EMDA>
	<20261203200426.3155944-2-joshua.hahnjy@gmail.com>
	<179685715286.3270528.5148457030069405213.b4-reply@b4>
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Thu, 10 Dec 2026 10:19:59 +0800
Message-ID: <87a4md98s0.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Rspamd-Queue-Id: 43A61A000B
X-Stat-Signature: 8ek35eyyb6nsq7co3taaec9bqgw1rzgt
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796869213-959643
X-HE-Meta: U2FsdGVkX1+XGU6sBdmoNf3wLbn+XvJbSeoSdgPh5wcNOEdmJrv6nkTm1JjFHtAbXoFPVCwiYLAxxUuGKf10avw/owRSsfezRI7t+xMUvaq6xIcS4rQR/LfSaJKrvN8wo8v79Fw+RyH43W/6mqT3SRnpx3AWIuSWV9RyIQ5ryNkgu2aV676HHuWS4KDZopt5M2ChlaWN/+dxGCZAbcKK8JrGGCQuxLUK/TcXO3+dUbb+rm6wROMaW4cuThJV0fQZXCviygp6a8hRm7NDO432t83Ki9KC127oB9QhtPPlMS4pO3kVEy8pHLvlrSsHP2orLtft7cy7VJI9M4EIhhOKkCsRaSoDWlNvzbU8FFAjUaGqEjO0rJAj6gmadPi2/jwtzewMLsxB/96pXGT92jk+MtbHaPW5WzmqAfMiLEkf70IliQk2ZHcf9T0SNim/f+ewmnH6SORIzYTmqVvA9IAj4fXDBpziRm51murAnlPwW+g1tI7qvTfi4nZIbUqZOoJeu6w9a+9p1LgTyRY9vIFXMQuB7uUjDODKIuoEwDu7LB7Q4xmtk8Xfrg+rRyPLskPj/WlFa+/N1jdQ4pHfMqfViE38cwpKHGAV2O1okNmkLS1oKJEae6Hpx3dWeOTXagKMRO1ug2Eryyy1lrjQ6lKGFDPYELBgnuEor950ULhrEu4Rff+tb6IXd3AC/bXPzxttDaPRcdPkpo+JqIUeZ7fNlWxtco4FRC9jmLyouV9Dlgh3PkBIkdMAGLZzi+OD+H497WbTwQXgsCA9w9Sysp/L+KhQfwbF6wGXXYwE/nVDAYi8gaJK3e8mhYwbD8hllzooujI6en3bXngL8/PpCLIwPm1YI8QlBLgJweU+Z+Ib2D4ZQx1D7Y8FjuorMnCZY4jlh7LvsTrs2jFuiQ8SbzCSfgsZ8UlWvfDYXTd6O1ZSBfGKUk+SW+v9o4GBw8zr5vX/HFbjqsytV96sU6CdFk8
 YQ0qQ4AI
 e4g6oWkCkEsYnD0D32+2xlLxZZ9xJDfjzEZZ1Lh6Y7nf/GU1gwdb1Rp47PEwXj40p9ZkKZtILnO8cviDckPTVpk496BjLF9DMF9cPl6ztHnqqzqAXZcrEfbpAqRvNt0u//twz7S97HU+HpsAq/TsnKfm2Ay0KIeIrcVOcK9bhHZmQxXt0oAlUdtWfXbCfg9rKicDpnvvfklMgxWTfNxWg/XoiLol9gMT4OYozjQBvUDbFUZWkyj6QTF4T7SgYI6U0qvH20Tl6n363Qq3HJwuEuCeZW2uBAMCY3WZNj3MwAxf5QP3pjuTAqFOqudNM0KBpA2OXFt5356RF/nQGQIAjpdHOUqy/Y4+HL/0fUIBwxOJJXfHyDpTro6QtvqwmiitV+kNaVrAHKBZneAT4DbvYxdhzHXyOO+H1wwYSXtnmX76zK8FVwIl7dU3AACfpSE8RNd/wZHw+8AaC5ZMWIgXEoI9ECbgTQiwXeN+sbFM8fwdvZSQUW71j2+4NeNyc48d9HipIO26lXyh3+OkDx4NOWEaNyk73tuFipLzaPrM/AG+VOt9FTuLVvvOPXdOOJsgDCF829+FRdQd4WYQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Gregory Price (Meta)" <gourry@gourry.net> writes:

> On 2026-12-03 12:05 -0800, Joshua Hahn wrote:
>> On Thu, Dec 03, 2026 at 12:09:20PM +0800, Huang, Ying wrote:
>> > Joshua Hahn <joshua.hahnjy@gmail.com> writes:
>> > 
>> > [snip]
>> > 
>> > IIUC, if memory usage < DRAM size, we want reclaiming; if memory usage >
>> > DRAM + CXL size, we want demotion to create DRAM -> CXL -> swap memory
>> > hotness tiers.  And we demote in between as well.
>> > 
>> > If so, I think it's better to use WMARK_PROMO + drift margin, to avoid
>> > missing the second situation.
>> 
>> Ah yeah, that makes sesne. In that case I'll go ahead and send a new
>> version out that uses a step size as the drift margin? So it would check
>> for promo + (promo - high) for the zones.
>> 
>> Thanks for explaining this to me, Ying. Have a great day!!
>> Joshua
>> 
>
> I was also a bit confused by the existing code, because the limits seem
> completely arbitrary (magical 1GB number, arbitrary >> 4).  Would be
> nice to know whether we could do something smarter here.

Yes.  It's kind of a magic number, and we could definitely improve it.
IIUC, tuning it based on a set of workloads may be needed.

---
Best Regards,
Huang, Ying

