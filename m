Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11AB8606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HIcsm4nj
Received: by kanga.kvack.org (Postfix)
	id 038736B05B0; Mon, 30 Nov 2026 03:00:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 010076B05B1; Mon, 30 Nov 2026 03:00:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8FE36B05B2; Mon, 30 Nov 2026 03:00:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C2FD36B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:00:57 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A1799C09BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:00:55 +0000 (UTC)
X-FDA: 85491039270.29.61425AE
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8410E80002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:00:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=HIcsm4nj;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf30.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796025654;
	b=5DoeUPlmATNBPcPWVtCwRzbIKSVLsiUJ6nGSDoO+C8A7qxExmC8d3Gadduyavs5vOtSRzH
	1GNP5Q4udfNS3UZC5f1U/9H+uORiXV6HLoVZqn8RCZ4iQe8bYQOEbe7SbtLQWP6U4UDL09
	8iZbwdAHp261kYEmkEOnt75H0wCNZAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796025654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YQvt+Th0J/6ThMhc7taSQud7y2dsxJbYpDlDW5VVURQ=;
	b=PcIKwmsM0Ic8jN/JftjmxVzof5beJW9R5TlqyzMnPhbBF+LgpHENIYFet2qbnCQcaPwYV8
	AZIUqvUh/t8rx54roDmVAjvUb/I7QmPhLtj+m4PwGqCuqLlhGhg5lbqN6A/0ik44CVNrMi
	/OjwOxSsyqS2KgE0DgLyjSvW4dD8+s4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=HIcsm4nj;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf30.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796025648; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=YQvt+Th0J/6ThMhc7taSQud7y2dsxJbYpDlDW5VVURQ=;
	b=HIcsm4nj3qihVXaQMKUmi1ORniaMUCo8NxvE6NlNdgvFIOrmPr3UsYzX2fgWx6TofX16/OnPeTzaYrALKrOsD+Xj3m8e2tEXV8F/XOLrMY81i30ObNHVNFvQ9pJPVTPQHoNLCArA0WlAAfBo16ZxQ1SiuQjCFXzTXkf5mtoVX2Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XFhK.Q6_1796025638;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFhK.Q6_1796025638 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 16:00:40 +0800
Message-ID: <a3d9347e-1bc6-4b7b-be95-d0760f9c4d77@linux.alibaba.com>
Date: Mon, 30 Nov 2026 16:00:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with
 mpol=default
To: Yifan Feng <evanfengff@gmail.com>, Hugh Dickins <hughd@google.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Greg Thelen <gthelen@google.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261127230015.30733-1-evanfengff@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261127230015.30733-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 8410E80002
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: i7e37berne1g9jzhf74r8ooghw1morsn
X-HE-Tag: 1796025652-62002
X-HE-Meta: U2FsdGVkX1/5sjUvwgVHstsCsvvu4J3XdRbk+IBgGBeDYfGUuvimTYo8ULJZIouLZcCYIYOBN6sLRdurPfzgpDcLcFsUtMq/7PYLiKIfrn9BFpo8/qfIaKCy4wRCzc1SFW3TOAHZUMRSf86F2FczLQLxOBQUzHfPQsjyQNiw90C4IIhx/mAwFJDbtygMXvXi8PASiIVASHshVYGG7VzLWUvE9gdzNJ3vRlgmKktTjkp4+XLLYLe5Dx3b335FyD8pIt8eBi6rvh5qUGIhRfEoafFw1lLxPkREhnkbI41oHDqut9YzjPIXU0vhvCjeCfhRpFihZfIL7RXIwWVPVOsOCj58K8CwscjkI503DHi1CDbQUM6LYOLA+Yiv88sGZhQntW1MBHP55nQGgrw/8h0OfhUOUV65hFoe/BzJerQffpGC12QlSj/lDUVs0PMABzHpPs57tEg2L1jP1EOJJIa95Era/76s9eWXVpBoQ9VBK3Oz9msddlR+MAFSDQVuKBm820Mqeaz7/e7zXe0zGFTeHP3flzbrXik4f0FVpqFv0rBHGRO1vXQpiBbR11dVgYHjucp19VtweFq7ycupeWXxAZq7VhOiYjrYW+lpSrhLkd76QjckrWzVArfCrgO2AHJhABxhvC6X1o5LLh7dtqWTx1enkD+Z8VNI/710MVVEDZSKiDikC6rd6ZyV90WywieM8aOhomfpDtyu3iT5jhiEjpHmsp258oiss+nL3W9YcV/R61bc2griPWiadLZtK9bSDist6QIzGCh1P90TZSCQbgnGbyBXPSsEp4b+NnqECdp/54fVk5r3V//bOI+CBdPSm4ikS9E0gUt9m6cxfCXVGkbaJSuQX0Q+uuP0jUK3MWjMpyRjUQp9bl+AM1I3W2/vYyq+fFZN8hcjTU5XYcTemTJBTMsRrC7b/xYEynlzn+0oRKyQViE9F8DKXEhweGgKZmp93dLkDiKkojESWBn
 Co4UMRjV
 SjtgSqWyNjdWEctsl3JPZgt3L3WwiWgN5kCq18ia2f8ozrAVrlKiS8Qmz6RuyaTVOPipKFkAapkoCfeM7bYSw3MLXcPDs37/wYR5nnqcxwwdMbQVq2sWQWO7ErdmMJ3jR1To6CjmWIu/T2f7Z/o2Hb1LlLzfm+83FBSbzQpud5TC/GUI0vY5939i4atRnfN4wWzgEoA9CpyhZDbzU468yn8lfI5bZyspjimDjCa0mwuZJMbv8olLzq0KrdgkFrXoTV6O+Qk2sDSXE13lHyM48XfoARp+gOJkyRLZ4Qq7BGKPkFvbhJO2jzup1Dy/k3fxFsIsY3ysKOmnWOiyYn4chltH6vovbopsAdZdTbg0lLieJ5ykiG0h8fKCwwVRM58jxk1qCqhfxJhTR1fvm8JX6YfJ/nMUpUD2+Vx575L55YRu8KzWbaEXylisY11TWpgZz8+OQvgR40clOElEJ4Nee62Y4xCjUl6v4qyA8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/26 7:00 AM, Yifan Feng wrote:
> mpol_parse_str() returns a NULL policy for "default", and
> shmem_reconfigure() takes a NULL ctx->mpol to mean that no mpol option
> was given.  So a remount with mpol=default succeeds but keeps the old
> policy:
> 
>    # mount -t tmpfs -o mpol=bind:1 none /mnt
>    # mount -o remount,mpol=default /mnt
>    # grep /mnt /proc/mounts
>    none /mnt tmpfs rw,relatime,mpol=bind:1 0 0
> 
> Record that an mpol option was parsed, and replace the policy whenever
> one was.
> 
> Fixes: 5f00110f7273 ("tmpfs: fix use-after-free of mempolicy object")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---

Good catch.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

