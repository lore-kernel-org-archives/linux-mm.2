Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49146606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wbp1C/gI
Received: by kanga.kvack.org (Postfix)
	id 6757C6B05B0; Thu, 10 Dec 2026 20:31:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64D806B05B1; Thu, 10 Dec 2026 20:31:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 563EA6B05BB; Thu, 10 Dec 2026 20:31:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 377726B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:31:51 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ADDC11208A7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:31:50 +0000 (UTC)
X-FDA: 85529975580.19.4061D12
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf28.hostedemail.com (Postfix) with ESMTP id 31BC4C0002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:31:46 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="wbp1C/gI";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796952709;
	b=KMqFSRr1S5FONzYdtmBHkALs7qbIldtWbxJw2P8WJhghNQx/6Grd8axLj8pTzfS6oelPMA
	L/Kam5FDMxxbVTDjlHcRMKULSuesFJ62WaUQc6Wt8ECMXTQ066mj0Gb4HNjSusfLT7kC2f
	+EU2T6fk6pD1Tp1f+mcPxyw0NmvdTtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796952709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MBY17SF0ZOs8Pno3gtc3cvHyeB1GROeLgbp4Aik72TA=;
	b=0U7DTalijG9//khPTPiqnzw5TwzlSrDsNayFrpPPjqvJs3f8dvaTQYUQWqVa9MM+a1bY+E
	GwVE61nP/Ui9RPxbTo9x371By2IJGFRGTZbo5fyIEwT1bgnhFegY2yrbKyjAo9sQlQje+S
	ha2CNF3yLJ45iLS3bSfGKVVXbCTnb3A=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="wbp1C/gI";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796952704; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=MBY17SF0ZOs8Pno3gtc3cvHyeB1GROeLgbp4Aik72TA=;
	b=wbp1C/gIJSXh16KaONP+2kZFGB3qWrOs9UM2v8VbPIhq9aAF/ecRbbgUO0o1niPRufmS/gLkokToY5ma6ZUW8gPeGymTCfuCK+MLo74kYHfMVqMaSy4U4cNbtFVxiTId7PIKZt+X6IY6pOe5N8R1/zVlkd8Z2GvXUj+x08HFRIk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGxtGHM_1796952700;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGxtGHM_1796952700 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 09:31:41 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew
 Morton <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,
  Shakeel Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,
  David Hildenbrand <david@kernel.org>,  Zi Yan <ziy@nvidia.com>,  Rakie
 Kim <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough()
 out of the scheduler
In-Reply-To: <20261210131124.3155944-12-joshua.hahnjy@gmail.com> (Joshua
	Hahn's message of "Thu, 10 Dec 2026 05:17:11 -0800")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-2-joshua.hahnjy@gmail.com>
	<179685702971.3270528.10469465011601788209.b4-reply@b4>
	<87o6at7rli.fsf@DESKTOP-5N7EMDA>
	<20261210131124.3155944-12-joshua.hahnjy@gmail.com>
Date: Fri, 11 Dec 2026 09:31:40 +0800
Message-ID: <87ld5w61s3.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 31BC4C0002
X-Stat-Signature: zzo1nn3ybcbxh8dasz7io9pgztp1mfou
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796952706-724353
X-HE-Meta: U2FsdGVkX19dacQxPo64kIrjHnO5XmSin9kl8yyJ097uBNW9NxAgO57iwSkUSwciHEZsnLLkeYVQqbSrn8Ms8xE9Dj9Xf5TSIu8LjZHwtoN+JTkW5QIc4FBz+khePwHn0bTvy6R1vlsh+9RuZibt6GVgsH40gEsxEr7piYyCHKDuHfb55j47NAeWINRWC0W/zeqALxCIPJUJLtUw2YTQHefy6awaoZomZjZbvKLS5wIUyW/ulrJ8qc9deuWOcEsue+xDc1QHW0BQPL9EcQ85kfgtHDf3YYbeVP2CYCawQnnrM+tX2lie+GbO/feSoyY+574lJ/jZo//3Fv00AIYaBsRfFY1rNoqDs1Fc9v1GJP1szWJPY0HaHCNNBUck8LJuYvBMgBaOrikOQK05BLCXo5OuzFA7VMykxKzg9QtegLwK+f9L7BpZPjw6rInYZvTWaw5zohAYYQHqx9q1kiTAkmn+x3gzkIscT/5Lw8FfSy57JvCLe+pvkYdvDykvy4jADZ0eYGkHsWbeU8/c/8wob82WJnUms4B4mE0HohPw7heZl7hBTLV6R++cT/AiHqmSNRZOyAob/Pqd1eFK14nESvQb5mFsSceokaq85ma7Ivk27p8BKFsePFsMPyikGRfGrtFxIsDBU3kBegZs/lpP/VI2R22TaX02lyHfrKndzp2dqyLplozr+ZBxxdwy2mJp6Uce7LqXkZGT94TQzHlJg37mO4ox/U7D4hWaMfi4EjaeHPs3SN6sqjaQnNlI30I5lnTKBfxBMXxnnbH/Cay+Vhj68VSC+aEXLnjP8kv/yWFak9hRMqhqcSYQIhy493RLfjmVqKPyRseVN8/FSRiYnCJ2tTgFYWwCLtkx+5AVceFXXF0P6PWZTvDWQXPkndbSIpP9vH5jeISf+Q3byCiS6JkhSw59mvBryH923cwmcSs+A0g9NNVFODU1yCU3Huvn7Y5vKLKBz0kuMndx2Ii
 qKzCTJzz
 kE/ecbJB1hje1F3IGih9vFUPthKJLqpRynkB89i/dc39I9EaV63spxbxDD3DDis8Lgk+z8+x1Sr1H1Hz604A4AQ4bQQvg9u8wEhxRYH/T79/xPxHusxUTX/TdyN8rXyJ+YHzA7fgYHrLNuV3JxuRUccTWE+SQp73/ecajf6msStplesMeJu2+eOYBPFITQbPVsEfyCichSLU7kE114U4GAhMyU8VQs0z0hu1a3w1dW6vF6srwx3vspXJ5TLis+CCJx7jXlzSYDJAvPij79DtYZMhxe7nXSdAxLCSks5cgEYtb9aYBxtuXZ4ncx7V0nbon8uGKmAV2GrR/lkuKevPu4zSKj6Pf50jGyGY0qh66+Gszz0azi+gLrI437kJCd2DJbGDpOCOpXKs3vpJv4NdICh+FsmPzWoZcMZ1RE+yXBH6u8DP3Cwso1OdVCUDF62RtsistQNL98IHEx1q/l13a8Hvq/DOJBKintJTK3SMNiIkOZLeIlhYoVAxy8Z/2rfYylflZVaacCCrh63Wgh6p0R07U15pdabVZFJbfdjWXzbEfaAQTZovrKFtB3Rz7r2/KYdjDZTxa/5SUjPCL4Cvy4IMi7RCaxywHKXqD2XFpuLi0QPW/miUjTy1XkgTQbdXAHIpvk7YcpDiVTovgEywxWYQf9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> On Thu, Dec 10, 2026 at 11:16:25AM +0800, Huang, Ying wrote:
>> "Gregory Price (Meta)" <gourry@gourry.net> writes:
>>=20
>> > On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
>> >> pgdat_free_space_enough() decides when a top tier node has enough free
>> >> memory that NUMA balancing promotes slow memory pages without applying
>> >> the hot threshold. It is a memory tiering policy, but it lives in
>> >> kernel/sched/fair.c as a static helper, so mm cannot use it.
>> >>=20
>> >> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
>> >> next to node_is_toptier(), with a stub that returns false when
>> >> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATI=
ON,
>> >> so its caller always gets the real function.
>> >>=20
>> >> The next patch uses it in reclaim, so that memcg limit reclaim and
>> >> promotion share one definition of a top tier node with room.
>> >>=20
>> >> No functional changes intended.
>> >>=20
>> >> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
>> >
>> >
>> > Debating whether we should just rename this to something like
>> >
>> >   node_above_promo_wmark()
>> >
>> > or something.  "free space enough" is not very descriptive
>>=20
>> Or something like should_skip_rate_limit()?
>
> Yeah, I do think the name is not really descriptive :p
>
> I think node_above_promo_wmark() is a bit underspecific, since we do add
> the "enough" magic number to the promo watermark. And maybe
> should_skip_rate_limit() is good, but I think it would be nice to add
> that we are making this decision based on free memory.
>
> How about pgdat_has_promo_headroom()?
> I also like should_promote_unthrottled() : -)

I'm not native speaker, so I googled the difference between rate limit
and throttle,

=E2=80=A2 Rate Limiting: Enforces a hard cap on the number of requests allo=
wed
  within a specific time window, immediately dropping or rejecting any
  traffic that exceeds the limit (typically returning an HTTP 429
  error).
=20=20
=E2=80=A2 Throttling: Regulates the rate at which requests are processed by
  buffering, intentionally delaying, or shaping incoming traffic to
  prevent system overload without outright rejecting the requests.

It appears that the current algorithm is rate limit instead of throttle.

> FWIW, this patch got dropped in the new versions [1] but I'd be happy to
> just send a standalone patch to change the name.
>
> Thanks both, have a great day!
> Joshua
>
> [1] https://lore.kernel.org/all/20261208121446.2571154-1-joshua.hahnjy@gm=
ail.com/

---
Best Regards,
Huang, Ying

