Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 024A1606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrjZqRsk
Received: by kanga.kvack.org (Postfix)
	id B01B86B05B3; Mon, 30 Nov 2026 22:40:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB2F56B05B8; Mon, 30 Nov 2026 22:40:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C8526B05CE; Mon, 30 Nov 2026 22:40:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6FCA16B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:40:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D9D3F405B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:40:09 +0000 (UTC)
X-FDA: 85494010938.17.5DA6C8F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3DF6F180008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:40:08 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PrjZqRsk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796096408;
	b=vtcUTjLZpnWe7iCVjCbVW05Tn9MCNvxRmE8DqZ36IrUylYg9jEpnW/CMyxi07FnrsSeYPQ
	X95v4kp3g6KBnX+SBnCFXqDJmITHvZNJtK+JtHa0xCHwue1H8X/ka9eZpZMQDkwJByaLhL
	s680/pOxQ3yS4fUnN0tecCgpWsGnVps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796096408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jPAC5Q4eU3XuBYev5i7rZNWgfomO8lI/ORMwbaju2wk=;
	b=Mba8hTmr7RPVH8tI3g8IYCZk+xkbMlYc4UJQt6sONlIFJ7XWnxLRd5TWN+JBROfRMWaA/U
	k1cI8dWlWSk8Fhq9gmn1DlOOikNyyzZmzjvA9q2U1jxRlIvHd4idqSnaE/qo7xNvjiUL1t
	VpjrHtTRMcqjG5Jk4q+7U5myu20M/88=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PrjZqRsk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A70341A65;
	Tue,  1 Dec 2026 03:40:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400071F00897;
	Tue,  1 Dec 2026 03:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096407;
	bh=jPAC5Q4eU3XuBYev5i7rZNWgfomO8lI/ORMwbaju2wk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PrjZqRskvQCY50osQB0g0scbaR4NanOM25S7hjE8CMXWUF4hx6ZgfN58Hrqs0LbUh
	 HxnzeURZ4zpX/n/qwbvymPLUwpHolo+BMgFMjnyzoX3iokx73MoS5m0hG6km/3af/M
	 sdtHKZVoxwM815ZcPfT+jGE0IFI9cbRfCgkkC9u1H74lpImIhfXGU87YyDk7TomKn3
	 4jZ1/h+nDyoTUNbfELefEyAtHHSpNKcDYWet5Y1Y7sLU6DRI7oQBw9VI8X1IEhm0Q/
	 XIiGfz/j4LSOaWFJg627byw/hODHnFWgASShZAYVIRna1/jBHo8h61PjkelRqXkNhn
	 iHj4TRse2JrrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346C538068C0;
	Tue,  1 Dec 2026 03:40:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2 0/4] net: skbuff: limit pagecache folio refcount
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609640601.4171832.16303975894572080434.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:40:06 +0000
References: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
In-Reply-To: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
To: David Hildenbrand (Arm) <david@kernel.org>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, sdf.kernel@gmail.com, willemb@google.com,
 horms@kernel.org, akpm@linux-foundation.org, kas@kernel.org,
 songliubraving@fb.com, hannes@cmpxchg.org, riel@surriel.com,
 willy@infradead.org, ncardwell@google.com, kuniyu@google.com,
 pfalcato@suse.de, cel@kernel.org, jlayton@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org
X-Rspam-User:
X-Rspamd-Queue-Id: 3DF6F180008
X-Stat-Signature: 4o7eswogs1n3743s6bqp4boxthfyaurj
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796096408-703338
X-HE-Meta: U2FsdGVkX18VQAm1so5/skMrlQ/SguIpnd5nc2dBeLEkDRU8aR4YLmjor9iBvxPtfwXfYNgzdhliw6E1Y0QuHiOQtUimD0J75E3qRlYUlYtDIkl5rRwpy0GRHajIEW4bIjq3sMH8gyU81m5WZeNOQrBMPHB9gBGy/9PuZBo70n0/vRD2N/vVTLhrd251gaa+X25DyyXKzIfl2Shbn70IEZJvoCmLitpS7BEOm3XBLLJ5B9h5DATE8AdvwgvCtIOibNykI0BkWpe5zzBVnwiXrP1VI9AZ6PB7OUzeu1IEC9YlijArh1nYfskbF4OJ0VoXUfeOeK7HV5crJ5FT0aNR4geFKBe/LjO+6NwsHQSfH7/r+ZXr+5bTCzVc1UCQ0ZrPyfoVT3t/LDxurXK7Ttr2T2k5wKJ4LJ3IQZJg7aYWQ8e20ahK3yMj2CEnahpZkqI0mCxQGl1x69qVO7qxWQyvKL95fVzpy6olDCd4+suPJ54jeaLp7A+c6RTpxhkAfd3T3hghlFwELqQG1o/a/Go7j0GQUX6pA1WpMuMEIIxPDjMvF0a2UCvxsUwYe0YnM7OQ7YBYmbToF3iNFZ5GxUty8L++qhk9KPtyXjWuyoXgypOT48wfWovaGHbvdWnYsLRV4yYMJzjY2PPQZa3JUGbQbzclUv0kWuF0ifK1q63nul0Wskpd5qck+XER0mnoVQUUmJdmqTXEP3jYNuImyEAUjPub8LwZNr+2c4sQTkDNgMj0eq86YrNh9al+NwUdmrZoGEnGoIHxXIwFbZ86vfGo1qth/tB9W7ECjkn+t1XpDdosKl/LvXteRQAjtMzIusR3hp2ddG4r2Wq76FaPXmR+AUlJzZlNIZHQ6uaz86KYokwyVzzNubJlHxuUIJuAx8pQpazXr9tR7ZVtCH1iK5gupHJ7azkXb3+Qg3bTn65hLwox8/XOlQokAot41o4fXRt2FTdmVN/ludYWRncEkQC
 ZdZQxFsx
 2GYg2UFeiaHD89jiMHm/S/+q8+VW3EkzjJWRDJBtvOLYk7BjSzhbM4x5h5U2h9wz+It2GazADbfce8r3DggjTB6HPshYW/4bSs3/kJptQ9LrF98guazWlsxU34TZfQ7dQnKPZrsMYrgOmplVVqTyBk9UgZu2byXpJjKoIHrPx8wFwo3JWUCWeexUgt6HruTy3sD4aQBtMW33dx9afWVK2BRSU42kMGT4Xiec3eqakQCDQhpPZyt8tv1qoUV9Uy3Wvbq0m1DiYjH5Rsj24X7s+gKNgVKfXtB1LZ6lzYxjvXXJWEsHs34k7obMXG11A9i09E7UFVYydMHKUDNHzj8kDc37eqV3gOt5vZX45PrV4Lko8BpCtKf6kzA4ny0Px9/iPHqocS0GkGSCq8X5hEmHUBM4zPyHjlO7XDvf1nsyB1Cp1pSVLV3ApIYIgccYUNilhaf17zpmndRTqGH8VpXDFtXvMKWnoMWSNypYavq9TpuUDUfBqFPXc2ANX3XjBMzdFg/Wnx2HMAcInmGLh1hCWd45qwbBumg8UH1PX5cQaiOzyFcTaQHCqxp8uJOlV3EFYQLNqbkuESD3D2/zv5mvWiftXci4H7UgH3IDfv2G6XJO8sNj/DaPDwJQU2DjAM2BDir25sAcWzqRnPCKUMvkehdVfbT2h/kp/GjXbNVxSO3V6S55JmsWHe60N+XCpl7PFndUD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 22:18:36 +0100 you wrote:
> Hi,
> 
> This is v2 of the remaining folio refcount overflow fixes that should go
> through the net tree, ideally soon. They address the known cases where
> networking can still overflow the folio refcount by taking unbounded
> references.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/4] net: skbuff: limit folio refcount when copying skb frag references
    https://git.kernel.org/netdev/net/c/ee5c8fcd0263
  - [net,v2,2/4] net: skbuff: limit folio refcount when rearranging skb frags
    https://git.kernel.org/netdev/net/c/c4c0e59c6b75
  - [net,v2,3/4] net: skbuff: limit folio refcount when splicing pages into skbs
    https://git.kernel.org/netdev/net/c/7cdb6670b716
  - [net,v2,4/4] net: skbuff: limit folio refcount when splicing from sockets
    https://git.kernel.org/netdev/net/c/ee511454c59b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



