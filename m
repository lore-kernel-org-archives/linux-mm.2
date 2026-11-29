Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AA16606A69E
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 17:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSZv71cT
Received: by kanga.kvack.org (Postfix)
	id AAE7B6B05B0; Sun, 29 Nov 2026 12:58:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5F676B05B1; Sun, 29 Nov 2026 12:58:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 975376B05B2; Sun, 29 Nov 2026 12:58:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 70C746B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:58:34 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CD99FA08AA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:58:33 +0000 (UTC)
X-FDA: 85488916506.21.6E61EFE
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf07.hostedemail.com (Postfix) with ESMTP id D460540007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:58:31 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uSZv71cT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795975111;
	b=iDO29Tkc6xKp0H0DJJ063M7gCb8OxZhN4SQyyxEZmxW7r4KHUYW00COIHc5U0QiQBZVf1r
	VCuPaxyQHt8OadTZw/DEZF959lAB5+/lC+ZbtughrX4KaDWh6jzFTgS/piQWHKksO3IOxZ
	IWbhhqN56NObkQujV54fh8pNrWGQZ9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795975111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R1dy+txiKxyTuQr3VdnIK5FfMy56szNafknKf2Fw/M4=;
	b=FgrYPflJyvndRBD2XSIbGzy2JsaY40FPx91niDAvSOwxlciUMQNhEdRxIXwkG7mrEjAuzj
	sUS13NLvfF6KpEKmxeprnBTp9u2XHdKix0ZQ9twA85Y7CdMXpzjHCSAUT8cXTpyXtzZfUA
	yUk1cZwKnt//gkAQ8W1gLFjdNPBbaOw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uSZv71cT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso119867635e9.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975110; x=1796579910; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1dy+txiKxyTuQr3VdnIK5FfMy56szNafknKf2Fw/M4=;
        b=uSZv71cT4NWpQwy6d5C9N82poDq+VXcYKtSu3ZBOzt/RyAw1W5c1s7fgtc+ucSJ3vi
         cThqVw+URAWAix5+SF5JDeQmlbG8e6LUH4AsaWOz0ytsW7U+TecuSCuvIYvUi7ZWdFv5
         BKhec6Qewzg7cfS6XXtGqYGWOF7uOBggd9oGplQVP0UffPa+CV11X1idyIQ50wbrV2+N
         ff2nuRgX0zTQimMKKY1rnSGDZMq1nCpepOQTWyoZw685G3ZSYuEpP5d2ovf225yoGh4g
         wAVtzyUbM95pZPPZCp9drHmQz7FzvmUcsSkUVvSrMWIfagKwbaS8e9M3x+A8yc2iA0qx
         5kTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975110; x=1796579910;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1dy+txiKxyTuQr3VdnIK5FfMy56szNafknKf2Fw/M4=;
        b=BQnBfMXBFY76j9U4/MiB2jzdHHT4eiHDpt1RjENsjVFC9iVoRtGkLASEYse1E0ekzW
         4ZlqEtvSIdn+6Fp/3DZgyNU1ZjerZx/p/+cX2PVJ6huLhwXOL1aSVXsGyOvQPqQg1jXq
         LLcnkHqBj66rbyo8/m8/nJHfEyleSe39zMPYYV+lGgJ5wO/kf/fgi1yHMGIVpOTDh54O
         1Lz5DfP4UM3cRjVPbwkhuMo+HmxeQDBiKghOY/8uznhde7GfnBUiCspw5UUnX7N0lPKx
         JLOMWvAKeVjvCFI3lJeRKT36izQnPQbU95k6mpcQ4UgypeqzUPDnZTU/K1RdHbxvNcuq
         XOmA==
X-Forwarded-Encrypted: i=1; AL+hErGruTMR0LH3x2IvGkdtZ/LWvnJredfIz5Wq2g3oeYiS0nNWV10XRuGG1DDka77VPNPL6n/XpeAtiw==@kvack.org
X-Gm-Message-State: APuU4Z9krRFIN59HD4qUsfRflT3ksItAmHe4HksZaApiS1sb0o6Hpn85
	VPJAHBXdlt+fJFHhHJGwCO0qidQ3JFIx8EXkI7sgVQaWjS/BcwJ9xjHc
X-Gm-Gg: AZFdTZc4BuYX6ZT9ESD0YqI6x2kkjaDOLr2kF4H6DNWxns703J8iUIsLr/w6dwQoa9y
	h+vCownwfEVGhmR94GtN/NC6YU4nAw9qcl/UoXpiPf4QhD3OOA4vlsUxu+Hf6o5AmNQTU13JbE4
	ynSZocvnuD24jy41MQ+DxHkQfxjfUbJr1TaeLnUez08CZyWrPtSFMo8YoZABn5aSmsHfzHXQXXT
	C+rH/GQ+ehfIcPRX0FzIj6g2JmkOwE7iwd4pa+WfN5UxXm6joYXot8kJwsx28ElUamATffI1O4u
	JzJ4Ts/PFs/JXUtcGkZEbnu9HYqUSyE75aXTubnh/kJzNd5ie6K1NN7dPtSuqFUXHdb4B0pMw0M
	/+imT+rfpTdykVzXqL5raUeXD49bUtWrCTjyTxRqEreJS5GVU138pNtteH53gve4iGjiOOC1JHS
	3aAGySHvNXacTUdlHhpZ4ZZJ060wXuNP8NRSHhZ59jl0muiWXkGOeiawAvy2xxPBo5mpbSEFmiJ
	VnJ9THIsJctGANUAetNo6ZQIUN6UZPaPeoWMY7V+TYKgRREkzcbZSXbTD8R2uMVwJJSxmnShwNJ
	WpGOipV7d+nnRiAawYd6y4kC
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr643436575e9.21.1795975110118;
        Sun, 29 Nov 2026 09:58:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm866519135e9.8.2026.11.29.09.58.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 09:58:29 -0800 (PST)
Message-ID: <a883bc63-0393-455f-a778-970251be8e8f@gmail.com>
Date: Sun, 29 Nov 2026 18:58:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/userfaultfd: fixes for unmap and fork events
To: Mike Rapoport <rppt@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: D460540007
X-Stat-Signature: hmiiugksoqtyck16fq4nnfc11obrzs1y
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795975111-804776
X-HE-Meta: U2FsdGVkX1/lgf98S+83Id1Qde0ZxmIpGPlZZWlN9pGPikEaUhCBaFWDdQ1LEEzvMRIfLiFMG90LLU2Vv+SpyotpNgu2ttk/mwL+LkaB6Zk1Dc0GFl34hcx+sKp1Le2iMLE9cokfdcU4DaMfNr6bHs8GAXT+siPpWt5Qi94xSENzDrAoDZVvALw2VGk588PrKSGvQEm05wXuetyhFwjDnoYDHch22B0kg8QuUlI9y5/tVLrM+GTVD5r8HsYh5n3s0gDJxBlQVEG+Xwzngp7drCbONgR85TX221SwealUQuXJhL1dR3l+Xj3vfU7syJvVI6W9aTxeocON/kaORGKPnZpXeJF+KJO1ObnHYsdj2ZJqqa2mqw33S+3l//MADJLff0AyxZ0u+XzkyA3vKuwfncvzH8o8NcCbuCmc7M2bSglAakDU34wgoH2CLI/CeBNa3iNBbEmDXP9q7Uamh2LLzeQAgHqjcvZ7FNmqTcMDSckNeiwMyOf1BS0tbT/V4DIRgO79x37KjHTKJjuMVtjQmB7UOr8zcVpJS0aaX02bv2fgUGInkbYQp2au+oN3CFuy6WIw5hUzX8gSt6WR7UGtQYecGD1g7wPo7AA+EqFm4xzzA4qyZxvx7ZlbmRFXebEk/yV6DhHb9AF8zSsZbDFD5xyDYnCyS85mxX55i7zk4jBSKCCIDJBh4oXklJmNPd2Gj3bfxQo6VCmlmtGQUrIOYYyl8xl3KCAV2HZAAM6Kry5HDZTXgMTCYg5OtEfFoiEu9cbAtWTVppdRXitE18yZxaWC/m3gJU+8QxxdwxJjleheT9LueEon964dtHy5ghTq3+pRVzqtlsfl4omA3zJR8RKyTAi4cFNW8PF7rcY9sFjh/KDYVXnA3xrvBGnaahBu4Pi0fXmzBpPLpztX8lJwxf5YsbZaNxYo2EgDonOovOSO6mwt8wAaP9On1f+zVRqQRTS1GT9SdzRfljw2+KH
 SGjOLbSL
 rYzL7DDZ5lRqLpKWBmPl+uaCDFJN+YZ0fqVQ705Mg+dFVzuy6rS6BEtI7TAK2FRSWEd6wd4PijSIV8A8dkqMx9GXS6mN2FfVIK7te66bIbtv/8TRx57hc8ZWcnZt7mYunzPzS/6s9wqx+2FoZWyw7CKaPFbond9ddkF7x4mu90KbO6veIaRUazryehdEKsKxtDViXHVwo3jlbhIdqxifQDKeGSmHUphEGkuZSNBwxePNUPzAG7CzuFPS6BY2hLFhGSEMlnKgA8NqGE/DdZNGPUWU/kpMKzOk4Zuegm/kaSbItMXPClC04+0OkxNyl+yFcWtIqI+hUZsojJjzfZnGN6aUDgEIyfkYPjYq/UMmln6LTs43K1kgcoNld859o6q/upjfxtKV6R/T/KjZ1OMzlbEuuUps/VcGbst32AYz7Pea2Iq8HsSxOs9Rh4evfJ9vWjJljx0BueHG+JFDsONa/9i9zChW5c109xuV13iCBYXlxmh91p5afQ0F+IXhgCFn5C30l1XDVWuEbHOsWRTbxIWnQo6QNp1WQ8UeWwtcUPZTvlm+BwrJGffXt3BAeDE6bo8jbRh6vBDOS9Kmxf9TrapKY6h/CBLBBb5GOEqSgo01EjtViOlUNXhFTZg2hr2xIFhRFAj3r1JYCvTwguPacaRnPZzj255wJ+y6x8IV5oURGNDpjLmuTNp5GNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 5:25 PM, Mike Rapoport wrote:
> These are two small fixes for userfaultfd events.
> 
> The first patch charges the memory allocated for unmap events to a memory
> cgroup, so that these events can't be abused to bypass memcg memory limits.
> 
> The second patch fixes a purely theoretical deadlock in the handling of
> fork events. So many unlikely things have to happen at the same time that
> it's hard to imagine anybody hitting it in real life, but it's easy to fix.
> 

all seems good to me so:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

