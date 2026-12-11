Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA4DA606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tj0X8xLK
Received: by kanga.kvack.org (Postfix)
	id D9E516B05B2; Thu, 10 Dec 2026 21:24:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4F476B05B3; Thu, 10 Dec 2026 21:24:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C647A6B05B4; Thu, 10 Dec 2026 21:24:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9E10B6B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:24:16 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 21E97408FB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:24:16 +0000 (UTC)
X-FDA: 85530107712.04.8888439
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2117F40010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:24:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tj0X8xLK;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.39 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796955854;
	b=xc4ANAF+xx8EPvWV3uiYPz6tahrVhIxzLUYv6az5YvY0NZGUOO2xpArG2B9LhxTvAWJ0LT
	tiyVLwr4/gwXUqLFTIZzcCXAR0nDM7l3q4YueD4xbYY8F6p1yJoZboQlBCFh52Lyh1NlZU
	h4ctpVQbTKli57VWYGilWgDLQLUg4bk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796955854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ajDPi9TeydM9d+m22Pvarr8lXvUoJezQDDhwzWxBPU0=;
	b=M0FZQhW29OSqpwWeC6P4elYFBh3ewGAwGIQ/LV+ppcP0ZQaC+wj4L9cRyEJhbOm6z7rb8H
	ZJ8zLhXd8GXxVC/BwxZUxM26jmsqpJ/iPz7plzblvb9XsuQfT49BRxdLfIu/stHjyqK3se
	idQlQ0gP5YLJTP0ddPLAPavIRfdGFlI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tj0X8xLK;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.39 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qRUm4RBuWeACJBe4JRhwzXr6FPE9jBamyjvv3rtURKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796955851; v=1; x=1797560651;
 b=tj0X8xLK3kJyuL18zOooD5uhkrTv2LhY9TfwcWs1tJl1gN83B/rwiLRG+t+m01SiGgCFKyOD
 aLoi3oht0OyA7ZYzJOufnERigNWiDr6cCAqfI8VGaekTyGolDKPYZAStFWXsEVvwdESboi5cuZO
 /l/Iw5lkNmQa4pVZAck02gI0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2a4f5f9aa6d96b17;
	Fri, 11 Dec 2026 02:24:11 +0000
X-Mizu-Trace-ID: 2a4f5f9aa6d96b17
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
Date: Fri, 11 Dec 2026 10:23:52 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Hongfu Li <hongfu.li@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <20E268E2-B75D-4ED4-B27F-24311325F440@linux.dev>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: zyhrpbtatazquntxthqw5eyyqw3ioxnz
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2117F40010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796955853-960731
X-HE-Meta: U2FsdGVkX19DJrS+L8SvYEvVdsxjV2xTyaT+arwEcAdkgLHeDLb985fKQVGUEDUBU20lHjXF0GXscCNRKjIihoyHk9qLZ9yuZT1pcB05qDmEfktyafSvOSWM70x4qe9on+G+IyZABtLFcNkP6NdfFhsTzYBGoSmumHE2NVe2STfdU/YLeHcjb+uIjQNIOpPrt3bvs15/7hh0bMUmTfZC5vcJZbvDaB1j+7qLolGINTNPv5Rd4kCW/8abCfU9TAb3UuDq0Ttxe6yY2drd+mGWyR9URyDAShkxLPIKJnMtrsD88M8Q8R88D7wk0bCjXt3GRhLkU7HZuW6PapL5YamnbB6mmJt+nVyndtAStU5f1e56TtVn0Zh9hcFBgcZr9M7yqBaUZnb3JgoFrPx+4TGmX+2lh8LrAVgBefAhqMCQhD5YLvqePG+G3X9Pm+B2QVvP/TLKZeTFPoJVeaGB8mlSRrLcbqTlwRC9aTUfM5TTpD+1eHHfmTg+IOVRa8gzRlqo5cbC6xuBZAHWwiGb87eIHsQpNdNMsyI+OSE39CjOhT5QULd4plubeUecHV/wI+QHGd9i08SYUwNe2oR6wVxlB7WOlz3XDHnL6eHOZhJ9LLBRUoSWdpj5cQ++upN8/h9WeOx0uv0ohqiAANEcjkz6WOYwRYrQ/qUgu9/fcIkAQLPXZ4YgQ4i5AtDYfydIWOgwNFNCXimzdhJQfjjotz2GGCrkR+/3gauMjL0/Wy6aHAr0edhI1MlJ4YF0BvFgyWkVcuHAX4b+JGZCOd/U16/EBIvlY5f+z90U+WU8WZDRTNH8CdOG+ulwRgU4T2A1f36DBAtVypIfFlkuRAeLe+OVhhQ2dxW7v40RkmYgVc40Ux6sog+jJYi+cSm9Qo/oujObMh3aCRq1pg8zaKj/MNX95QrFQuAtxZimyv3UmaToZeWWMUwihEiMQNsZJd481YChNNdny8eREeKcQOx5nTS
 GENJb2dd
 S+p62TnSx3MUrbHbIGI53hL75rVxIO7h5c58h+/fapFLHKdR4DechzFiUzLe5hYXyGS0fy7nm3vMTb+HHkmAQHQ6UNyytQCGoJZ1tV4By7Knk/m/8LLcu/CrDYA3+cYFa5uBrlxERbGEUSPUb+YCg4Snkd5mGBqzw+jPqsIm2N+7m6ixRAGPi9SwbkZnjPzVaEGE3VxpvFR82ZCTZhXa4dN/rgE6gv9tYKmj4whu+YxFzb+sHAiMb47pgGZrvs5LGH3KtZMwDBVxp+8bp4qTy0wynA2kOU7lxUXVOgWcg6y/xSdH6V+HQs7Y7VAeDlIdUJLCe76Ramu80SoGk6k0IHo5FRnn+N+gHFjpuyIfi54DRRj3ebBg7CoUGWlcypI3trF38RqM3seHQmEbBxzu6LZpxC1dsw8UvDNmbenZ8hhh/NyqFCPs7gb3XlwXRRZMRO+4aFgYhII2Q0VMNeAQrtYfxzRss9gylODq6M730obtM3yBzfvuz8ERBhxZka8dCbIeQUGBey5TxxMlCQDoqyWP1nRTGry993EmjA7TJk5IVkJOy4vSRmgH0EUH5fOaobGuZea1QbB38svk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 09:38, Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:
> 
>> This series fixes error-handling bugs in test_memcontrol.c. When a
>> read or a syscall fails, the error is lost and the test reports a
>> pass, hangs instead of failing, or fails for the wrong reason.
> 
> I see no problem here ;)
> 
> Thanks, nice easy little fixups.  Added.
> 
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> 
> Does this guy ever sleep?

No, He's a daemon :)

