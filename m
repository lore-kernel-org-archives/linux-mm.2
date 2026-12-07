Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4362606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uah96B9F
Received: by kanga.kvack.org (Postfix)
	id D0C376B05B3; Mon,  7 Dec 2026 09:31:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBD2A6B05B4; Mon,  7 Dec 2026 09:31:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAD0C6B05B9; Mon,  7 Dec 2026 09:31:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 93AA76B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:31:25 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 24BDB1C449B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:31:25 +0000 (UTC)
X-FDA: 85517424930.12.7C22402
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 31C9380018
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:31:23 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uah96B9F;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653883;
	b=lrFpHg7ggOPjpBp2jxYBhOeYGYFsc+cE0D8H4vhyZVmdPkyQEWQ/9dKotgr1YweKLHu+fm
	TGKWRR7LsI8acq1uPA+yk5A897wZ3ZxSdPShBihXiDl566PoYzV+4YCKY9DJxlEgRDTLHC
	BQwP7+HIXrwdkHNLjuCezx1AyfmGZP4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6tyuvkB7c2AwX1+4lVUYxm+5oTzK1d4Tgl+HDZfccZg=;
	b=z2TyoEz2LmRdYjlM0jPI9tEEGQrFVgi0a8quNChcTDD9b9lVXBqo589xiP9TDdwNodwz32
	JK1zRB7lX/jD8okXzvAe6b2tySBHU4Hx3cn7Gj0cIQ2aBzaF4+ZcZpbXC5ZYHZUxrDNGpT
	1WgWhIdIoVKCy1JRx/AVze4VsuMIKi8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uah96B9F;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93A1042ADB;
	Mon,  7 Dec 2026 14:31:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DC321F00A13;
	Mon,  7 Dec 2026 14:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653881;
	bh=6tyuvkB7c2AwX1+4lVUYxm+5oTzK1d4Tgl+HDZfccZg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Uah96B9F8l+xv6dJ8B1prqi9y/1HLoxpRDcG3Nia3fFbyFj3+oEDkBC0lvVpg9Mxs
	 c+TatT7UDDYJS3T65hMU/9T0xyD9gC1tL7TqVQergyiCqEcDttDiD6mcBMXU6+hHku
	 oN6BL1BN0neIz7cb8HxkP+ma7cJUgC84dd6YyKETCKCRACRedfLh9sEHUmw1WP9y8Y
	 42XNsigJKC7VLd0EtmxCb1xw4KlEtox01qX3TXqad0NVVrHtdFz04IoatVkTQpmQV5
	 j+rGFV2/SqNp949ImX6mXSlVKVg213CFe09Wztu3SdKQJI+2ec2T9COdWMokIQr9bT
	 Urvoi7htzIv0A==
Message-ID: <242cd5e2-259a-4b91-8493-a2160969f6f1@kernel.org>
Date: Mon, 7 Dec 2026 15:31:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated
 git tree
To: Michal Hocko <mhocko@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <guroan@gmail.com>
Cc: linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <axElxOlX-36DW-nn@tiehlicka>
 <20261207140755.25489-1-mhocko@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 31C9380018
X-Stat-Signature: eyg9yd1okkxhjxzcg31w9t4uykpzffoq
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796653883-66621
X-HE-Meta: U2FsdGVkX1+jOwset4LTx2USzmc7RYP/FKA9T8U7sM10ZtIlgX5qsFgAZAmg4JLJjTazXQtPFWW4yFXoJ+9Ge0OaP4BuFFVb7ZZX772p8nWG0h5SyYJr1nVC4J63P5J7vaqi75IojHFYV//7HuTqH4BEndpb0ldSlVSMpHr12LlAIgbaObz+SoI4ffB26oeenLNs5652UVnmRK3zHko+fJKlHopXPya08i312xZxgTs4G47/XL+Kv/2eJFLY5CNlhz4il54/+UexGNXW+y7pAPr0QE5YonCoNtaYa8PeQTCw6AW+vE4s6C9uFWZvCsCAH0XIKzV6o/i/Y63Ukwsm6kS2xxxR7XHEZI2BrvnLobOZBxbtpLXQDlAoRq8d9TqC/eQ5y4rzw74AQTMSTza+lWUTHr2+EIME7OFaVr8ruT9brG13JjGq4K5QFpTUytuKqusKaWkxH+8rQtV/rhSIPVp+p2Och6Z9DmJ98S4if7CCAcI65F1Pf2WrgAbRqpcTu8ZYgGo8u7Pms6HQ4Se9oj/CJx9gtvBE4HHkQ1v7jjezuAFnSn3Y1xNAMrscpClleCkZ41jC0xRSQEMWy22kQMM5YZHzSkP5pfAiYy3+uRu2hfxB/Z3RgAAhTQRfPx9InieWCrDk9Ut8ul7wERES/Jfu1NbGZJJVApdKZWEhHoiq02/ZNcJxbPguCV52GZxrbLuFmjuj0tDjbNJBNmTkOU29ZupzM4WTrAu6prRpxOF9/AUwRKbj0J4oyU376ScCU8Rzgpx8EMu3VKsRpkEjfjYdpP8nV4FKyQGFwPC/bY47nWrGk7Cb4eJ+woQ+Y0j/G3hQ5uYIZFbwPGejw/AY6YHUM2IIu0RvkMXQCuyqS6uV89sKnyEijSTnQzChXPrK7GRvyL6TjreM+loD/LLlBXba/c/P+P9/VWBIAN/UTqzzXo98B7J0WaNTyG51lFtUY1v67S1owmwqIiZ8P/U
 qwcGWmfE
 GyizE/q1s8uuUpNnDaGgjjoLeAekQ1xedX3N9NX18klj1/zAt/0aXArXGMsYDGzugwxHk1FtR/iAkvNBN8zZw38dQE3cCGVjUF4ZywOw+8MUgTHvKZ+hC7J8v5c5NQUXPUOPofcTTTWki70wg5wRsA/AGAZ4EX8XVGAxQOuNImsYxefyQyw3nSBBIl1vmU6a5TwweTJKYsoJO1iBeObs8qf9rsuTZHKl7x0Nz+Q+M2rpwss8tbuZ8pnvsgTv2mA1n7wLYG+AZjYVnPj51raylL8N/y/Dyv48JhCgDYd5RYGpsfJcQ7GlvILjvO+jc/BK8ErikagsXrewJaWrQ0DTvC3m78gvc74ar05Jx3SDkqi/T4gMk4TbjSundWQhx2D0zV7iDBKt2YBBpcLb1wkvZ8gV88URp3y6dOon7Bi7HXPVQfxyKEtutUY6OTVy6gthJZKSdtYsRHsVXGi7oOnnAzJWBirY7SxHgbuUpVhd30f/PPAGIzZSHJMPUuG/prnIyAIYTH70NPCk+tJq4SDXNW36assf/+83fCbA64Jz3Gg767VgD3+7jkJW+mVMQilFdzQhvkPm22PHubdaYjFqAy75Vo/W6M4/geSTA/ps85FtjopViztIY94Kg2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 15:07, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> tree. PRs will then be routed through David's mm tree.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9b112419e48b..87fd8c40cad4 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>  R:	Harry Yoo <harry@kernel.org>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
>  S:	Maintained
>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
>  F:	include/linux/memcontrol.h


Acked-by: David Hildenbrand (Arm) <david@kernel.org>

I shall pick this and send it to Linus later this week.

-- 
Cheers,

David

