Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D790F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqZEW2Nt
Received: by kanga.kvack.org (Postfix)
	id 03DBD6B05C6; Wed,  2 Dec 2026 04:49:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 015B86B0610; Wed,  2 Dec 2026 04:49:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6D586B0616; Wed,  2 Dec 2026 04:49:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C42586B05C6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:49:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 56A3FA794B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:49:31 +0000 (UTC)
X-FDA: 85498570542.11.C8B3A77
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf04.hostedemail.com (Postfix) with ESMTP id 71A4540004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:49:29 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LqZEW2Nt;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204969;
	b=Barmu8hPXpv+gdT/KP9qPebgAa5zSpxE7v5q0DoLhcorU9WVrx/dFQ0CqeA5s7xYr+DGAO
	9a9YUyG1g7xCS9PUQ/rN62EUq+Z3869RWQ2ZRmIv2Pwn6R0SSP/jrxYUDqXAJWpX93zg2x
	0jgrfP7yK/Ghnv46Ln73IDjw5rDNXZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DNtAqE73VBBFrzQWxgkQBFGSfAXHhLzWuZD9Ec5HPOU=;
	b=1oussNnGhx8TDFpFmDv9WyKGdnAMcse3ENThFpkmBIi2i0fNNKpm15apWxDb2jElJlcL2n
	11O0hkWPpqRCLXuvXXW6Ky6J0KtM42b2UgTBDiUnAUL9Cp3nSt4ZgaJ5c8nNxlbptLBFvI
	PeTy9rlJyaspae/n9+W7AWMgbsVA5ao=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LqZEW2Nt;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10675763f8f.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204968; x=1796809768; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNtAqE73VBBFrzQWxgkQBFGSfAXHhLzWuZD9Ec5HPOU=;
        b=LqZEW2NtZxSuQZDIP2AJKSLg/GOKUex3Kbz1v4DIlMuE6iuypD0Hj9rHkMfGLHnYC8
         gCn5DxHlffOI8MLj0u0ykuozbn/lpE1ZdWtQFDHMQByDtzMKZE4yXUk5ZDpx65nplgD4
         nMew1l8LV1MflbHnssfefguv/ebYbmN13hwgtscPfJX+8uBpYCUg+SxcsIrVpXefD5u6
         nDpZpHrd4PcG6al9vxGzigqBXvfG5jZKonllGLbUvlz0Q5pfPPVwg7fbU7Nf6aKRZhjH
         FlmVb23z1Jbo05xP+W8Cp4fQ3UCC4SSj6Ez1L7jGljHzrBKVNVr7J8mkOcge4DMPKTPv
         KPLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204968; x=1796809768;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNtAqE73VBBFrzQWxgkQBFGSfAXHhLzWuZD9Ec5HPOU=;
        b=msM9I10NwMQGKTn1LZhcl+KOQgJ11MfwYhjGNgAYKrruXG84GffVZx23r/pqb6D8dW
         Y1Rp2dioWefeEB/4/0n8nLpG65ZFhh05kJFWrQoArdXSIYEdKA/CdgKeuNie1CFG9++n
         6PCjDaV/sk8MqGFS+df4wsdNDxMGA0VXMrjouioH/kQ5mG5EW1y7KBpmW7hNJCb3WijG
         ay5tO7d30SfflHSvkRe9DqQ6gaq0bQS66oZ7pdFTE2OKh/9eVG7dv0cgPLmY9mLCONMB
         VRW2Yot5kt5ASWVB1K93U8ao9Gf+5NFzb5KSpu+1s5hHTxH5+bJsbt5Pk71CSxqHj3xk
         qSKg==
X-Gm-Message-State: APuU4Z8dWI7Siu7I3vfQRB+3XC9dTaDQT0YhEy9VQi3iHbmP4XzbAtbn
	m18tpiqpztGuI2/xLeLQRGn0CTWEn9zHLIYCQddjfgFFpXNHFj7PSPfyzeB/Gyt0
X-Gm-Gg: AZFdTZdd6kNH8xIOywRI7sYueQ4cgpUeXVGE5SPty0KMNpj+OA1oFMPyjga+ziowYFn
	d4UH4DROOcqAbWPQKOVfvWVy6saNJvtGKR6TvFUENy9ESU4E7my36hitnaNQIOKErwZkL+JhkRc
	2iBkQOGAO4VALtihgubluR4jsxSUpQKq5Wx54BF6HwTBSU9fS91jLPbGjhJGPhZVzJf89yrXfJw
	b2sc449WfK4cEVX5TQ6fobIYqj2oes8UDixBeb9G38fm2XG0/fZstXRa71nJfstOSAf4s7z2dN/
	P+lagmjCkFTe9xsWOlBWgpUDAqnE7oLq2LJ2EWSjIhctnizxafpydg01sT4Ndp/qnyCzAMR2uuP
	t5CgRoOqmrybnw6RwHAHK+IOihl6dLVf5ZuyWndMR9WF//bowIEBZ/xfxhz5EyVPNlfOrez6T7i
	h14bjvkvpn4NZDifxNTdocz9Sy06rBO3AjwQwk6UJmSoSOlAu2nX64dZzYi9PI+d9R1+FGSRl7x
	/M8mJ6zoJOIaZBC5KgZRhZZkLfgkk/+eFhHTmuwC4FZpgm9kXT0dpoc/2kpAYoL6Ero4uvfQWst
	l//F0J3N3fB20VLkq66GX6pa6zXEzgMGILrCHxOaomY0Nz8uxGcM1d8=
X-Received: by 2002:a5d:59c2:0:b0:4a8:663b:63e3 with SMTP id ffacd0b85a97d-4c8f7ac07fdmr11431175f8f.4.1796204967781;
        Wed, 02 Dec 2026 01:49:27 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm63397233f8f.35.2026.12.02.01.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:49:27 -0800 (PST)
Message-ID: <140d1b94-71fd-417a-a8dd-6735e1ec7fe6@gmail.com>
Date: Wed, 2 Dec 2026 10:49:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: don't allocate the replacement folio with the
 folio locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261201221305.93395-1-azpijr@gmail.com>
 <ecc37588-8324-4640-a094-e45dfd59633d@linux.alibaba.com>
 <aa390202-1978-44b0-b744-b6bdaf106366@kernel.org>
 <1a850e32-9242-45e6-ab46-bd23beeacc5c@linux.alibaba.com>
 <03aa8009-48d2-4e4b-b01e-a5f4ec15eb7b@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <03aa8009-48d2-4e4b-b01e-a5f4ec15eb7b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 71A4540004
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: ti5yz4fb1ap7bsx1gfhesn1caj3x86m1
X-HE-Tag: 1796204969-841478
X-HE-Meta: U2FsdGVkX1+9rh2DP24kdip1g4u3jDcbn8eTjoazTPwjCEHOlzLR7FbPYrr16TqK3IT0N1PAiRj+aLb2f4eTnT/vM+xXutARpP2EPfkga7XqOFn6ggaCUbTbdlGfgmqgP8yK1M8Mr8IEyCjykUsiXQWIFEZAeaitBMeWQeKchXI4VarHElqNZYYXbkU5c8md4mw8DeFGqI2uOCKdGKxv6s0ZAUFdqcNrupPFG9bcd/jfuC+SF5uShHnSNJH4/dgIiiLwQKxnw27qXO1/bT2TZCq8GBzI8tNLLAKUjSc0j+xbmVUnw5qz8Ne3j4Tniz6HaEkCAoNFgeBselw5Ppg/IUG2tZzRg1SLPjbntOj2D8qFyHNjrlqFX2ZXflh20zKWwmOisO5rSB6Sze0Ldh/YReJep+ZGaWiBhhXH+quUt8tyoZQq3xW8jSa+KKvUa3fRgy/U+49th3n27IfAuUwL5tZBkqQLrmtvnuOCUg+gbNEqkJASvBR58tjtFlHo3MnwD5n3ajDAEoz2QJyVM1sT6HKpXndc4s+H5hQLrJYxFZnjxJmvXwneWb7JP/snhdQmTuoYcwjJyrsORSsn2POZYXQmJ4Jwh49pooMKAryzHL5QUItTpzxNxMD3wMWnNVNFDfMNVno0VmnFrouPe5R5mQluTm3D1dhUJms/08pRz8b3FTM4GXFjUjxNjvGvOx7+zPsVXtzrBr4CpWKsHNAfGmKsQiK+KQEJslbjFHmLTJ1KmwQ3W2cM2f6VPIgY83AIBkpwwVEanxY3PLX8oNAKql5aeuw59lOefei1PtTnqmzDPMGMMu+DEgQLG0NmRyh5vy8CLAnDoZhBjiAH1zuAdeT0FT2bh5XQHcFZpqUHP4mFhAimj1MPshBcrSbd2f+QG8cERTrJj5CJ3tSeIc2kOFS6CYEzMBvtL602NlH9o4/MLJkJQOWD5gqrY1WtRfg2JUrzhVyS5U+FPUALSJq
 0Ev21P94
 /oJvzWhaRM3tITZeiBX+gcTkgqzFg0POkQoyS8w7bukEZ3hIafEWA96Vuu63qn9+F+f4CBkYSiDZKizPcbXOiYLeqkSJxSyZZ/ZiJolLkh/O9E2EMFyriVx/r8WVPEJGwdmvIi3f5iuat1VZ68lzhALUTz97/IzL7c0t2kge2tA6diOPJyXtLum8NjmcbLU7cL1DCBqKXYyIotdKhYB5ZhMIwtpkimSudpIIUHaBys5Rt69s6+HzGMg/yp+YbOMxaJE3XlQXBv2skcUkOpkTLRIZdowWk2zf14RpGyzwHw8gQ3xqmLAYMuf8u0DMUhpwlAZgulKWETQ4TwX+zvviDrTO0rAFv0uM+mzfXJm2/GeoGPvfrRN3qxlVquiBRO+OK7DQN0Y+i1eH+KCyoTWrX21vEt5TXyrTWVAAawxtHZNnnWjPBrwtqK/txsraedUp8ST336glK+RHHpVIZHtmhWC85Wajzbg/lPZjbJ213oC/v8G2oSFXJ89BuZOxpjdMK4wAHwosy2fP0jzJjhs0XQRnjE7v4L1ZY/8OOPxr6O1LJ3cItbqPj2e5d2d6UfWHkmXcjFhbI3m3yJeg1UxePRJS5PSwR9mN8bwh/WYZNA9tq9X2yfFJWAQ9S4Tutz6fApo+JaLm1UVsLZa3xQvN4Jzs9PUfbIgrbO0TYc3d1JgJSJqAK1z1as72Few==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 9:47 AM, David Hildenbrand (Arm) wrote:
> On 12/2/26 09:14, Baolin Wang wrote:
>>
>>
>> On 12/2/26 4:05 PM, David Hildenbrand (Arm) wrote:
>>> On 12/2/26 08:45, Baolin Wang wrote:
>>>>
>>>>
>>>>
>>>> Why not just drop the __GFP_FS flag in shmem_replace_folio(), like the
>>>> fixes in your previous patchset?
>>>
>>> I think we should try to avoid allocating under folio lock wherever we easily
>>> can. It just screams for bugs :)
>>
>> OK. But I still feel uncomfortable about skipping the swap entry check. 
> 
> Yes, that should absolutely be handled correctly.
> 

good catch, thanks! :) will do in v2.

-- 
cheers,
jose a. p-a

