Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0CE8606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P8caCQQo
Received: by kanga.kvack.org (Postfix)
	id C59E16B05C8; Wed,  9 Dec 2026 23:36:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C32146B05CC; Wed,  9 Dec 2026 23:36:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4B4F6B05CE; Wed,  9 Dec 2026 23:36:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 887796B05C8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:36:26 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 097A5A04FA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:36:26 +0000 (UTC)
X-FDA: 85526811972.05.4E34601
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1157D12000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:36:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=P8caCQQo;
	spf=pass (imf29.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.123 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796877384;
	b=oj08mY9II9l/Y2gm0JKiD++7AbZo79aAtJDaC7P5qKzxTNG2w8YyZhXE4PVckRWjt36cbw
	NJepOp8AzB6YG7HUZtewZpniOEyedhI7/MkbusYsEXt6fhB05Nedl8YpnDfhDOi8mhfog7
	oFpzoFT7lw9ouRr98sx5d/WxCLnUxsA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PhXhSqhMa6JLkbZ9l/Lmjcd6rWrcG/Opn2dV728L01E=;
	b=psk/7HpJENNgWJW1AAW2IQ8omnT//l7nwAcV81htQC1kmIeLWU5ChCT91AdjTNbEYcBbSM
	1ySPHYHm9Ief8tXQJbOPrjyTd0uRCD2ZViA76dg9lcLDdfdCpKZEAj6vA6B9y4QV5yg7XG
	k2MRBYCywssUPWJHXmQANAQQ2NsEpXE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=P8caCQQo;
	spf=pass (imf29.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.123 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fCGezpL3vhUiFb1H6/AIQmqT0YLCZJ/hNL3BShXqf8Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796877382; v=1; x=1797482182;
 b=P8caCQQoilpNGOVx4NEGcjd6XT4jGKBoCOQgadBVD03H/7pQcyZOT6qDYt8hXlLVEALsKQ7U
 YHSjgLUdVF+Ipg9m1d+o0UnEp4VkLKSdxxi1PWSFXhds2F+Gaa1o//q2ugfjpG0bUzk0ZklAtwv
 e5NdILJd7KeLb29e1rKmKSjI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8fe5e0e627652b8b;
	Thu, 10 Dec 2026 04:36:22 +0000
X-Mizu-Trace-ID: 8fe5e0e627652b8b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 04:36:11 +0000
From: Hao Li <hao.li@linux.dev>
To: Junseo Lim <zirajs7@gmail.com>
Cc: Harry Yoo <harry@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Message-ID: <axoo1mM5wfP4HA31@fedora>
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation>
 <axjpX7iENU4Dx_6K@srsys-zirajs>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axjpX7iENU4Dx_6K@srsys-zirajs>
X-Stat-Signature: ebkgqw48nxxqwfxo9pp47hdwg5w1w9km
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1157D12000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796877383-621866
X-HE-Meta: U2FsdGVkX1+uH0lhG1RuC+cUZ076FoxKZMjOjLKLULGkCUgB617FnAiR5oZO+EVFJJeFm2RFL+A0+bBuRmR1EiB39iaKLjmuq6hwr1vZGhxdyY3wEDnJQXCZtrO8rSV2JXbjjC9jLa+XECwI1JctglW9y0KgWsphghNl0k/A1CmpiU/c3Hh27Ma3eIbp4otFO3MucUBaHXQPPskx+/wXumWI1xSRdhGnzJo8gXnej8lW5vn7DJnWulkQieZJsnVP2wpm4oUVCpTkWlevyIo4Ih3UtBWwn2t/jy5uxxtT9xg19QuoD2Ef/SmDwdluwr9aZBX84iVxD9LzZVbhhphAQLw5PqVvl8wFMtLZ7/+lULRjs9G76ZaujKKOfivWJWYUtLALX/R4EpYdWPVF5nBhf+iOytUgofxbWizOiD9c2623F4JkxP/fWCB2Xrwevbf/9YIBlbDx7JdpAoKcQ3o0cDgIWUmklE1DVmJ7M4a2COKYT2mRSnmOIh1coZK0XUH9ACQqT1B10wtVSVuZz9t0k3NmLcG9dQy6vDKi26wmKwX0iryLIKVbOlLR7+aNnjSFabaNBBy9C0F466XcsZUYV7mnXpJcYX1zqTGHjTyxtzU6KTBjVBX4qtJ8hipHLba05JBnIPm8ePExyV7m/BBbRfp2+jXTKMIXEUTmS6H09GahP2OIv89S3FvH7vy+tV6FpkroEDZte0ExNQZEiLO45NtuI2e6UswP0e9RCfq/oML6u5qryJ5EIlp/ZlbmGLg9rJbQoIaRJG11xqC/z5TUMdLsKS64ZFEOlr6JIj8cnRaCgDTOJar6NaE2cyUumiF/ZaiU9ScyvLsr/VTek2voBXtnC8gZqGU64R/KjT71XWs95aGU6TFLcYjJXyj10lE86tJh3WZXrnZpwsNmczdEmCJ97T+aSeJRWVIIdioArF6ze1I2Tlnt/y7dRPYPWHD1gA4JTJyPLse0Zw64qTB
 Mf+Toxlq
 4OSlkul/KLggOhXMJTMAUfLh1B6ZcMmRcLJI+/5pSv8SNTazr4TVwigFykeYqwzp6+XY/+VRJBiU1RkcVRtlxUCRbmUauI4DBAviupeWqEkQ2+Fg9HRQcmxhoQZ/tlgyQW7VVvv+AjEQg6nW0xySsBV5NFW2pKtw1y+IcVUi2M046LS2I9bQKzUNIvf0gHI5/BrCWf3szMJit2gGM4V2swTsC6yz9chyTQIMaZbAh/3E0be7kF3uNWgzxRZToS6p2Ed3lJsMX7nOiqqsOrVIUZJm/rKLgMTTb0L9M1Lu/z2Rrw7ZnhL8QYQtdhSfKs71pq9kui+GQG4L2ybP9DYawhA+cAtKQjqUa0xmkIMyaoRqn4wKetTbSE08woaPsiUOudFhfZ2DU7d8Ehp4iHkDYmoyGC1CjPjf19Qf8tE4wEf+qxxy/Whx53JRh9fLI8Y+NvgpgdwpP2puvexSkQ/JQsClkUSw4/CrrfeOy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:40:18PM +0900, Junseo Lim wrote:
> On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:

[...]
> 
> > IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
> > racily reading nr_empty/nr_full to solve the problem (just like what
> > rcu_free_sheaf() does now) or am I missing something?
> > 
> 
> The problem is that the task can be preempted/migrated after the check,
> and other CPUs can pass the same check concurrently.

Maybe we could add a MAX_FULL_SHEAVES check inside the critical section of
barn_put_full_sheaf to keep the full sheaves within the limit. That seems like
a simple way to limit the full sheaves.

(There is still a corner case though. For example, if the barn happens to be
empty, one CPU might end up adding a full sheaf via
__pcs_replace_empty_main->barn_put_full_sheaf due to contention, and another
CPU could immediately replace the full sheaf with a empty sheaf via
barn_replace_empty_sheaf. That would increase the empty sheaf count by one and
leave the full list empty again. If a lot of these sequences happen in
parallel, the empty sheaves could go over the limit with no hard upper bound,
even though the number of full sheaves stays within the limit.)

I feel like empty sheaves have very little memory overhead, so maybe letting
them go over the limit would be more flexible?

-- 
Thanks,
Hao

