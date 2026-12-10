Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90533606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=G2OHOyB3
Received: by kanga.kvack.org (Postfix)
	id A4CBD6B08AD; Thu, 10 Dec 2026 10:58:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FE4A6B08AF; Thu, 10 Dec 2026 10:58:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C6D96B08B0; Thu, 10 Dec 2026 10:58:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 50FA16B08AD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:58:57 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DA8B5A83F0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:58:56 +0000 (UTC)
X-FDA: 85528531872.23.CD6DE92
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	by imf25.hostedemail.com (Postfix) with ESMTP id DAF38A0014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:58:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=G2OHOyB3;
	spf=pass (imf25.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.219.53 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796918335;
	b=HYAaTakIcFO1Ceo7NC9mN6l6VCyAqEYdKCu5eJN4994ylFQYqwjTcZENrEfogb0Ddb4FhK
	MWyY4RrS4Djw6yjP9OWw6WSWLrPGDPDRsoTQUTJ5B2zN+Csssr4ts19zv4IvX5VBtr8j8i
	hni5E1sjYRsvwW6DF/sb0MfP3+fO8F8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918335;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
	b=o5vxfJSa0HJcfEBz/o2uCvVPPQTlQ0Xw0yP4SJhk/5E0cEwokye0ddDhxWeUH5Kp7xmAnU
	GVs/dGFtdWaOseurQQbeeMNIkRexAz0OquwdqWqYSZ/gv7SLz1Z2iPJ2q/weY3s382/Wm6
	mZbKaGzMnHn9B0uW7W2XZBmuEr8PL0U=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=ziepe.ca header.s=google header.b=G2OHOyB3;
	spf=pass (imf25.hostedemail.com: domain of jgg@ziepe.ca designates 209.85.219.53 as permitted sender) smtp.mailfrom=jgg@ziepe.ca;
	dmarc=none
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921df8ee95bso7479216d6.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796918334; x=1797523134; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=G2OHOyB3opEzH6fkef0KEPI5HpQQ8Vp7nPUXvkBNuHw4PPdF1Hgh23UBXYf6t+J5xg
         3SJ89BqXG62QQ4mwwMiU8Ksob+iku+R0u1syTou98v3FDkVAK/46GrRHaPXRrH6enfqJ
         9lyyxJi/ESbqjI+0zvqq51HOYOP+bU7ZyY+g74QlyGWPGkoc06Rq6HLR0vtXpzndNlEh
         FK/V2aW28rcCYRyvhm1VexPLcv77A5K8xLs97aCP4yks6DArN8nMlYHmCv72IApeTDC/
         EsBujr+llV+DHhgzVcOw3Bxy+JtaqwZYF3KtriXvtEnudETNTUvxNdhSdgLiVX1F8rO+
         Y8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918334; x=1797523134;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=yS2kSypLpbNbYaHTRvyuNrq+ycDv3Nx65AsZPH6smEDncAeVxr/x6SjH57SPNZMb7h
         XB7Lxu2sHk4L5MVlL6nOg0ESZXZpmp8gonyoAelb3hxJz1IuMF9jdlKiTDyympK2Gm4t
         8yiNAYla6wk+smBVvHZk6iLjMNDAne0KeuNMmr5uIgPeIQfoUm/Q1LEYYzKXL2OUbDeP
         Zl6ssy3JBaC6BX9FxCOI1K/QO7rtOOIYmovPSenUc1HDY7tiUCO/hF8Doe7sPARbmXn9
         WuUwsadrpruBE/5DIA/oxBz0w3E8b5tSlHDSUpgKIk8fXeJHcnBJqnhQ6OlKjBQAehPf
         Q27A==
X-Forwarded-Encrypted: i=1; AL+hErGrBChgHsOLMiyjKN2UlWDdIAenf5Rv58C855pWOrkQUlAAzn0Hztr961PPJO4d0gtlHGy4ct8ucA==@kvack.org
X-Gm-Message-State: AB4q+uH3+/3pU1f5/SWEOMSXw9JBzbGYufj3TLwC3R/OgGI2L7BK7X46
	xJSlAWfB7hQmqJSDNCuijjLn/CEo+5Q6Z0bW+fLSRTt0IYRKj8GUljeIX0nTfK3gqjk=
X-Gm-Gg: AZFdTZd6gopITFRAS0K9VvQItpr9vNIuWipEw8kRAqecsE7EtoLPdb1T2FkrRsloY1+
	nCSEcK4ejC9DN+CpZQBfWn/S/hv2/Q8k8Po6u7654GLFpnN0mRV2H4ZLhB03EZYtDFqcUZFj3rU
	k5L0FW3dQMnlHgSJxy4id3F+OSIaXGwPgEbsORMlTPicuWlSJU47wfITRKdBpuG5SYR2fE6XuaX
	ijo5GeF15fxYSV4l8xAV45zuEx0gyhSY2P6bUfAaMTSfgDS5ao3pf0GQUkAfJddtl5vAchSfxoz
	MMsYLqUhR8qVfyMJ4muCKG1PSqR66tSSmScGsVveIcSXwRCH3H5WiKTnDH6EK5O0D8mf2hjlmHD
	XZ2kLmRcCmQbmHzcaFl0/kT8Pi2a5WGFJn5+VMfjVcSxwHZR+RWRZKmmPaVZgZA+yrk0OlIps6E
	8StqE4BxcGVfZ6r64S1tZIHJpCQUgpIcu9ZuQDIuTPdhXfxUNuAusP6MrgaKktYyhrTxfXJ20U6
	4ZsUfixSFUxkizOcqTBcbulcJdOj4TGYa9pMcPgo0FQWY9LwikXXu0KR/L6c507vSWNWtwGFzAI
	BZHZ9aHht6FqcMwd+dEBHPtO38/neymH+IsgEHU7m0BoS0Ag+rH5JRhFZz7u9wwaQtE9qmm8M/T
	BLQ4NVNhDnA==
X-Received: by 2002:a05:6214:19c4:b0:921:f096:e47f with SMTP id 6a1803df08f44-923c3714301mr96461136d6.48.1796918333720;
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319ff58sm44264486d6.43.2026.12.10.07.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbgXk-0000000AGvR-2Ie7;
	Thu, 10 Dec 2026 11:58:52 -0400
Date: Thu, 10 Dec 2026 11:58:52 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Corinn Tiffany <corinn.tiffany@inria.fr>,
	"Liam R. Howlett" <liam@infradead.org>,
	Philipp Stanner <pstanner@redhat.com>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	Samsung GOST <gost.dev@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: Re: [GIT PULL] Rust XArray for v7.5
Message-ID: <20261210155852.GD1855835@ziepe.ca>
References: <20261112185748.8877-1-da.gomez@kernel.org>
 <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DAF38A0014
X-Stat-Signature: 5us51hjj61bfuj5u5hrd3g4m6ua6uh1p
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796918334-65322
X-HE-Meta: U2FsdGVkX1/poEo8p1YVH7vwQdv0FmFwhEsDFXnQdvb3vk7cXgAyoc2TZImfMMmHYPTd5pxyOfTTTakaQyrb3wlfnDG15cxy6y6HEelKlr/l5kBvNF5chlW15QlHWBLw+uj3i2qNRFBuzFEVQOFcWepmn4B6AHhU+PK9huokrEXk+uhWAcEeQTuqKOOvcS9TABffIZG2i1d9XyH1F9DJBT8/XLgaM+DPLwZq49sU4XK/6BPpT+batEhkpOSoJtMqyYapICkbh4i8WLSOTWAItkmni+1akiKqep0rDuk7XU2uc84dq0llpPTLkL4qu3sCP79U6LKO7Kks5x4Wdwo5rK9MLV6ko8isTAD1vy8G/ZCdMbTql1NWCdb055PBd4CQ5WLtHqacifNeDJFHUBuuaVOA8qJmKfUaKmFk6JTVn9gS6BnpoO/cby6ysCCpbwuIdhw76TMPibvxwCNbH4YDztCwCCTOYh05dzWVF/HP2Kh8ODmN0oOmU8gnBAtSZn/aneBYK+74sKxkS1vwlMSmdfHtKGJa6vtW4YPWSS6qYF2/gfZBAGvZmy+tO1Fcw6ZGNnDuvZF0AhnXLZBYifXDfXIIsaUR8L09peawsuhl78HVOTCXMESngG5gWXrpAQmqSAQVysAJWZigWTttj6KMYDf9B2bQWBdcIuZ9r5tj11WX1Vpu1zZIU0e0+K3v4uXGgBUva2S/R1Xo8CudA9T1u8p6ocz6igUpzuU9ZYVHo3dFq1FjVvmvKRmZFBnzsVPqlerXK6hv4Q8SfwlvTT2SwnHaX81a/cYN4UvW7ZfpiVcmJDDXX4K7aiPje13cRb6yu2dt5kqer1hyeUVpo6aA6SHk9OiwxA68nRYwd9ZvEWYPK8X1qry3UzcNeoBfXWmV4EV4PEYoAwOKepC1VEMGbUuGoOISEsj9voF353z3pctODB27hJV69fE8y6K3Eoii2UI/caIXEZmrDm5/gON
 xDXM0qFE
 xAKYappQhvEAsPIeHBFZ7t2vPVqP9xBD50SZD4BEH9OlUnIbZEEwk7QtCnEO38djbbHggB56InrWz1DyqM3qLSflf7uc9TyRLfe5gAUgE7uxPjSJWcgpmr3gw6S2qF7igmUulqoXqnbz74/DrOJ6NB6DPS5iEwZJC3jOYIZpVllwHgX8sRDTPbVGusADzOOgEMPx+Ho3SXDZZcQdA8acMgK+GECh0pjxmGNT7+8EOxYS7aZk8D4zBUUYcczWcIMfoPXx1Pf3EiF5MsEDXEZjozv6MUIf2hMujZdkuz8p+bidSm8CBaB9ufwRtuF7p/XPL5EcCiWaBfukBcBHSnOzLDaPzqL+24eDOoUrxPqwBAWOhLv90CxV2hcWsKVCT1LOa049kzrW83g9kCT4/VnMZ+xJAiTqwFwgfZes9SWGGu3KcQxTcZvOG9FUdrb7gM7tlzqWtkKhVAVbSKr4P8QbKxwUdGgs3m5PJ9DiXGMUfQA9Ri7Jrcrr7BOSCaK645ELdbM4KC2n2qANJVU+OgFeNwt5Lcjj2VuOL+/BqXS+IzZL0Ai2i7Lqdt/DTZcnj/JJDFWxg7zmF8RluL13bFiV0zWKm+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:59:01PM +0100, Miguel Ojeda wrote:
> On Mon, Dec 7, 2026 at 10:33 AM Daniel Gomez <da.gomez@kernel.org> wrote:
> >
> > Would you mind picking this up for the next merge window? It has been in
> > next for over a month with just minor conflicts with other trees.
> 
> Perhaps Matthew does (which I think would be ideal), since there is
> still more than a week until the merge window.
> 
> So I will wait and put it on top of everything else I will send if
> Matthew hasn't picked it up.

I looked at this and it just isn't xarray. It is a perfectly fine
textbook implemetnation of a fully locked radix tree, nothing wrong
wiht that. But it doesn't provide any of the special properties or
unique design that motiviated specifically what xarray is. Nor is it
clear it can even go in that direction since it has already made API
choices about how locking works that are perhaps inherently
incompatible with xarray?

I don't think rust should code entirely different implementations of
kernel datastructures and then call them the same name. It's confusing
and stands in the way if someone actually needs real xarray down the
road. eg because they need to interwork with the real actual C xarray
struct as part of a binding.

Jason

