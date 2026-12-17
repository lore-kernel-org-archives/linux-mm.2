Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F959606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqMbr0Bi
Received: by kanga.kvack.org (Postfix)
	id 64F2C6B05BF; Thu, 17 Dec 2026 04:54:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FFA56B05C0; Thu, 17 Dec 2026 04:54:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EEC36B05C1; Thu, 17 Dec 2026 04:54:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D88BE6B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:54:42 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 67B544026C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:54:41 +0000 (UTC)
X-FDA: 85553015562.06.E6BE3F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id A75EB80005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:54:39 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YqMbr0Bi;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797501279;
	b=QkTVW/AyQBkvuDBqmYPRwtfnz8rABXofRFENNEXFnPY2Qs/YD02Pp0Y4psFhZ8dANV7aWC
	MQazhvkHZa3eQaDux8wYdTytQdI5Tbn8qQDRn8m6dVDO20N/kjVG2XuhKDEu1kW7qELz3O
	TUszKPSIUTQBMwNhGpYMogJKNW9bekI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797501279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+epG//msZEx6vJwzA09HNbVwYtla99saBCM7lCfKO+w=;
	b=C0g5LzuU4KgWa1AOVE1F7JXkkJ/+ZrfB23b1IsQ2Cu2w/0QsVFkJaXU0t3oYIOf8RnkkNp
	9TWZEuWd+hXUdQ+B+pZDd9YVvXpcEJY0HwBaZPgSUwyVQYitLXWthPnex/zBgM8asptNWt
	HZjPkqEnkOefjypVZOalejraS4oO8qs=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YqMbr0Bi;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 408F561E8F;
	Thu, 17 Dec 2026 09:54:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14551F00936;
	Thu, 17 Dec 2026 09:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501279;
	bh=+epG//msZEx6vJwzA09HNbVwYtla99saBCM7lCfKO+w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YqMbr0BiC5m7t9K2kGc8V+NIbe7aE+K+tJrmtPinnJA0GkinlQmbuC3MDE4Dw19kV
	 1pzkwMFSNIecM9OH3PjB4Ea3fQoXOLaqoXmlDC8wmgscBVoJj8WbEB2pGchMjIQeT5
	 GQfJqhD/wqhbjCq/7Dym3Rurk3YRa+rEcUVRUSydhp17YOAJRtDlxphRyd76oKOWIF
	 CMgKX1F+YDxu+G8WvimlUjf/jHukt5gSFRbNQi+JcYLyDicg03GACukR0VW65hHkGz
	 1Tq/JYaUltXTQatUWNHBv0DOFA+LL/DcmnBgs+5UTj/R/tSRfH3vf2O3VdM14VyHkJ
	 8FK4L+MBC2vTA==
Message-ID: <2c19a3d5-ffcf-4ee4-bef3-f6a965442286@kernel.org>
Date: Thu, 17 Dec 2026 10:54:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: what is the correct hugepage dependency for large pagecache
 folios
To: Christoph Hellwig <hch@lst.de>, willy@infradead.org, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
References: <20261125084300.GA23551@lst.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261125084300.GA23551@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A75EB80005
X-Rspamd-Server: rspam03
X-Stat-Signature: 4ih4jfgwkxkqf1tpfhfc88fphyi3gh6b
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797501279-226512
X-HE-Meta: U2FsdGVkX1+4CtM5Oj/OYEqMHGjP6cbqr5gu9i1XvGJI7eG1DTQsQCU7FlCIlXk44+WUwojkdkgRM21e2LwD2x1x78SHTsp21SPOFYdcV9j2PVt6gylFciQhELnFfJXNGP0G3Zq4hLqiHdZqzmv9N9gxezvIu6ijFqSUJ63lcTrLOdApISwUcs3GWbHIFiXtKqW9X5okdiqxONdKn/OrwaDTBQoZ1uvlbyBRuq52OJkjo0FfnO1obcmaKqoQKuV57n+9JoxwuGv8XfAlFFOtMNJwQIlzQYOfDA2zBL4S+A0sYlhesxW1M27oTDjErvoRaw6E3R+VfUOPY/owAr8bk2+lSTyPngovuWvEfN3xLjJzwBm3BrBlg/9OHVfsATOMR12XJnb2qtKH94kZAd+sfQauoklV0BZgpMqAjpDQBt4fvpqlimL9Afd/wmjRk6ilA7pxbpAsDlwRT20cB3XZ2JWg9ApzYedtM1pFD2zkmpRnBB4ZsLcZ3aguj7hVOl8WwsS88jiZEg0flN3qeV00WSedNjVRQy9qiMRvoB/iagtEMwwvbXZF/7Ri892aPnMUlqP1GC0g7Kq025oSDPNzkxFv09GrMrdMv00k/JkCs/Jd34vjxukANV5oYHuIu4cIjmXczaZKhTGpnhAbZSPO/dXFR+baLyrrFZ9rXQQpw4OqWpqIgBz7p0ZH6IFFKvOYuKzYr+Gk7e4AZ3K0bF5ayBNRtZdj9NZuUMa2jzU3+JrseuXXNaTTn2oqAHXZcEqcecvBpBfMbVvODHAfPng9oGQCA/J3yQ1zBexqH8EFF4hriVw9sc6wPeF6ouHKB0wINXV1CHjf1l7KQdpHaVU2CGe9oAIodf0L4qYUppodwwiClUDhRTkEuX8GRDu8HTqEO3dLMOQpAGPCRVAxwz7dQN3sO2h6VWPVeVuKCQVj0otCFHfebj02QF7tJYxZhPDneIG4YYS/AhWY7Bxhw6k
 DWU7+Xyk
 ecBKo5VsviHtp30NrVR0WtXOcFNszyt22CpWu25uGmeLcfppMDsOAFEAUa4XawYrM/E0zj6UAwNZTrHp6WKh7zxyFHA9/+X6XsYTJIwThJZypSNwSmmtsa4JrCU8AvGks/LttWW4CsXbNJ0GN+7Yzx/exBcS/GSctxqE+/2vKd2rBHm1zO4sygemf9xH2fga0mYYK4z8fk0YvpF0L9OKzKgyqlZX90Zas7xTAyd+v3v32eiD9PUxrZEjtDfIARaTwvEdwIBgVa8rDINjIogPwkHNfS1XmK7xhtYQxCAkNXIHjyckdcRO0wu3l6dZM5O41kjqmcktxIiI2KA7x4kcgK/aO58pp3g6VVntOmJgtHXJc9I0TMLJJ+1jdC5QGHdxazbca0rB37OTf4JHW9TW98O4cviwVnJaj/AP3bAhPtURN22xXyy+eKGPbfksJSGukXEVzB/OmD8m9Ydzr0IY6duE1zgjW1nDwNkFyduMRqCSgSUS719AMy+9jS+/DRnbEwPs8tHyZ0/XB3rRIIANN0HIbaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 09:43, Christoph Hellwig wrote:
> Hi all,

Hi,

> 
> we ran into an interesting cluster of issues with an LLM review for
> the (not upstream submitted yet but public) xraid code.
> 
> The LLM complained that largest_zero_folio might only return a
> PAGE_SIZE zero folio, and this can happen because either:
> 
>  - CONFIG_TRANSPARENT_HUGEPAGE is enabled by has_transparent_hugepage
>    returns false

Missing HW support for PMD mappings, yes.

>  - huge_zero_init can fail to allocate a PMD-sized huge folio even
>    when transparent huge pages are supported and
>    CONFIG_PERSISTENT_HUGE_ZERO_FOLIO is selected

Yes, although very unlikely to hit.

> 
> This boils down to three interesting questions:
> 
>  1) should mapping_max_folio_size_supported check has_transparent_hugepage
>     instead of CONFIG_TRANSPARENT_HUGEPAGE, or do all the required bits
>     for large folios in the page work fine even if there is no hardware
>     support for PMD-level or other mappings?

There is ongoing work to decouple "hw can map a PMD" from "supports large
folios" in a better+cleaner way:

https://lore.kernel.org/r/cover.1789695931.git.luizcap@redhat.com

>  2) should huge_zero_init aim to allocate a large zero folio even
>     when has_transparent_hugepage returns true so that file systems
>     can assume to have a file system-block sized zero folio?

We could do that. Does it really help to simplify things?

>  3) should we fail to boot if the allocation in huge_zero_init
>     fails?

I mean, can we even hit that on any reasonable system? IMHO we can also just
give up and panic.

-- 
Cheers,

David

