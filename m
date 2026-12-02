Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D138D606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+abRcwJ
Received: by kanga.kvack.org (Postfix)
	id 0D10D6B0607; Wed,  2 Dec 2026 06:29:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 081E16B0646; Wed,  2 Dec 2026 06:29:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED93A6B064B; Wed,  2 Dec 2026 06:29:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CEA8D6B0643
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:29:20 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 66BA51202BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:29:20 +0000 (UTC)
X-FDA: 85498822080.04.85797F7
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf28.hostedemail.com (Postfix) with ESMTP id 81A76C0005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:29:18 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y+abRcwJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210958;
	b=yv5rPA7mqYLDGo0yb/qNNY8Y2mT6bHzizA0JBKq3m3Xbx8EUsDmjspiT3ZjvxTSEFuefmI
	OMhP6EEruehu5bgvuJgs+OXvyg9+sKz0chHr1MfSLwoKVQupsRajA7sxjMdOCUKSA1gqBE
	ok3bPDC2fsctDygBZ9voKTlQnviyuns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8iUqX04NnvFSBERDtrvpbaG68K/PocNLYFQXAChqwr8=;
	b=rAMlSItF4ZpA4m04NdfrRFuZnCDORJmHhu0aeS+2oXCIUbKUMpA4E6RGF41oBbq6MZ8oqt
	lCeZxHV3iX0QWcbQqRzkhCCVIrndzrxkGzl6nArHPYBrnkdEdQk93zAOP+8TSGVxATYkqr
	VimMEpxGF2kVoniThKMYvKfcUwC8d9E=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=y+abRcwJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so119587735e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 03:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210957; x=1796815757; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iUqX04NnvFSBERDtrvpbaG68K/PocNLYFQXAChqwr8=;
        b=y+abRcwJRGIcgHpaC39OtbYAIpeYwalUZgzOYlA8Wh/zsoT/MfG6llmE2Ve8tIlTqM
         VQtNIXMdtSMCKC1OCb/TLy5EP3twHKK7SrY0knlu2e6yaNpdrL6vFFHFC0SM6PekagnH
         1pjZ8DLZGOxDPgZEaBjDsNh9qAz8njXCeQ4z2KQ3aG8kG78Lzlso4154xJryIhFDGI6G
         KKGVOId77zd/kSf0kjO0TrRHph0PKU1CYQGy+pnt6yhkvUmZnHxqSx82IsdXdRn1b4ho
         OZYChHfJRsLvRShB/sQcqHQr4X5Mc99Ci9XT1ZaeBt61GvnOENINQkgpG3f5aaogvM+e
         1CIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210957; x=1796815757;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iUqX04NnvFSBERDtrvpbaG68K/PocNLYFQXAChqwr8=;
        b=Wr4EXbxvWhYOOAjLAR9IRbt49uTCnXWMkSSrKRBZ6oyRrPH3TbNY9NWO8K82V4mpR1
         epjFBmgTigvWs4k+Qh9+AltTWH0+pNiP6TPZzHJrk5iUKaRQ/jvjcDawN6Hf7YgrMOCV
         asvX1Mna+CXfKSLEC4YVLDv7Iv9brkigFS47wmS73eYuwIpkPyO+mcLCSlBGTSKhwtXR
         /hvpkxn1hA2Y1YVOMBgVgPTyjP3MuROBBrpe6TRTwBtrfkHrpctnI9SIRzWuSiYIHl2k
         9s8YuQrAGeDm9I9xj2g+dJAskjHnd3zyYFEtHmBaHR4b/ZO/dhEnAyVuteyNcJ11sQOr
         O/kg==
X-Forwarded-Encrypted: i=1; AL+hErHZ6egeIJNTWjXRjOkffPMn7jbDdP0c/AGBXas5r882L9K4idg4OKyQcDnUFKHf0ZGabxi2xlpY/g==@kvack.org
X-Gm-Message-State: APuU4Z/wLM9jLvUiVKtmTnUZDnxUW1ePKZMrUij4uRR56/wKr7QhF31D
	S1rJVUdI92+sIH7aNHwYQrWTeMSBDJLJR4OhctJsZErJsSYgTz0T3oTe
X-Gm-Gg: AZFdTZekW+pyZSUyEIg5387pxEKNA9skbYEHEsceC9jZaSENRoJlcAar1I7JNH7XaPg
	cSHa4ZFcLZpPzYYbx+F4CrDg6uy4aR5gkwvq2T/cq7iSF93n9Zbu8/FE/0+ncrw5gquRAiBHgC8
	ypIKfkBH3znXxd6UPQ3r6NwLHjBYx9cSzol4kdvy5koo5g4oHLlnZfEz8mV9MMEW1LoGHjQuRNB
	oTUq+Jky7mP4aoZ4QrbBXkJm9oe5p53827Em85aUDFDf0zYwySM1+hx4eBacckTNWZSA6h6ebSu
	v+4dz21Ad8UlOM1H4GzTn5cdYM8keBLQ7IVafdyG1dQnWW4GzWTNCxLLjy8Ub43y42GqFFwMaCL
	A0LW10clq4h0hLyS0zAb3p1niosg5fcYLAEVqdEN6K6svW4mcK78W4QXra0tQOuiFN9GB1TiDdA
	ILgxPOmWr1tLY3qfrvBJCPeCMF8NoX8ZKZJ47QzORu1xeUN8RQsz8KmLoOoyoKZu5ZjoHAX/jzF
	35XQwr/T8apbIWbhgfffEpFm9clIiq1GHsGz4x+SBp02MXnNFUV7/LLtrVseI1bpleFhJUDJviN
	o9vU7QrLuA24uguwtXQlk/vZX0XiuPG+8n+PhUUqa7jGZt0WrMOk1K8=
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr833667805e9.31.1796210956790;
        Wed, 02 Dec 2026 03:29:16 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1260899665e9.11.2026.12.02.03.29.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:29:16 -0800 (PST)
Message-ID: <2b517f05-7c9c-46f9-b7e2-609ffeb23cd9@gmail.com>
Date: Wed, 2 Dec 2026 12:29:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] mm/slub: two small cleanups and a small fix
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>,
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 81A76C0005
X-Stat-Signature: 91t4z46imrjfn3anwjyc6hi5arg85b6j
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796210958-719641
X-HE-Meta: U2FsdGVkX18BDIQEel3kecX/X9il/Nc1QOESYlf2kdZhza2Co6jD4mKn7vVRxjyWzdACTGRI7lqxS5vFgDwBwz1imVs2ti+0NTSZKTpk7FUDMDjwxppkfFfLR8hC3Af1ZFG+JUfovtGJqmFcoKbjtAWBEQD47FlhhKgLthsRpKVIPC6zhFq5Q3T9x2qUCP/B/EzJ840zuD7KJY24Hww/PhF4R02MUMIU8PC4Hzd6q7nJFsV7EmKwfMODNcdOrYbLH85afqI6iABTJ2SbJWtGzYa1n3Rck53zlxxPpGWrDFPPuKIvYFDilUU/tvHjq4Lc9h+V55N9txYOw8shHdERYykhHI3BxZxjSjp4qYKQLOMdl8Sb9lbeNwakjQf4669mKyauWz91IDESDLwgnfASA3Mp6an9iHNW8d+MDzpKLXylCEmJYTNyL5lUDVsZWgoCAHIo0uqAN5NPqGkkyU6hjlLV+hr/C1B7rqU0k5lXJdqhFC+wYWgydUW0mhqyWsatP+/cwL1WdA+i5sO/nfvtDWcTPVKuKzXAVLKp7YxT4O5P8k3wA16QzFTBgx30bYbn5qsfX5A6o4g1HNYTNb3BK5cC+nTjSUHCSe0dqHmY8r5SYnqE4GAQfB3SWhS4DjinNWOAAw8a0EN++SLJtwKVhppJGG+t3M54L/ZcubEpopDIaa0FHrTPYVeuiTrMyXsxC6aUBTy9z/p30EUtn3nshT75Kqnxrj02aY9llQiOxO1299p8awPhz+S+FJ1ScGQyMDLZzFlHWmUrVdEXEkTComeKzgx6JBrMDir9LYYqhgumXR0sU5RWPsRkEOZkahiXSfuHqc+3jekmVe6EdzhT+ZXxSacS5iQ/HUzYrvLprV+B7s0uTNrNMxBsjWTldBCctyhTC06KcoHkF0IJT7bJ1n5JPf6mNpZVSd+AJP08fP04zRSN0pAnLdz3P1TvaUO4KB0FckN25yIwUrT7I0r
 VOB2nf2z
 bZS6wFAhwgUj2ka6zPt4h+hB5Tws/jMxZ56dtKv5GApT6au+hsY6ZDR1RLkhgWfC/k80g0+x3bnvS6v+y3lvC1agDOUeDIIcJ55P+rF9qwkWDrcMg9T9B8yjuyLrLawrX1KKJu8xL9HSLVpw6fbP8yo6J3MIFLt6/3BPmg8MvPYRK7PB3FRTCZ5t1/6XAdHn6lVdGAc6FxQif34F8A3l8w8fDW8/ERV8mVHU6VZbKuUSsOCecvfdfpvX7gYzr5rqYCDst2+kJ/FTVtOcJ5256kOnUzCOCHNgWhBYiEBWucsPrC99HZFRrJIU4/XOL4sxvbDM0UEKq0K9PQNmugmYj1B8mYbcKGttchJK6X5K9Ua/DXiY/qk6X6eJtF9vIEKWQnGp205dSj8KVviGefkHQiOij6/wm2bhW+dKPOtEdYzWCu/6v1Ti4HnnTRFnbWw+o+Snc7ltUJjs88i9DZJr7eBLsfNYZG2znF6uxTDsMMAaGOTP4rM3R+kR8YsY+56azpDqDZe2SLY66RrsAfS9H33pXoUB1058/OrsBaZagOC4WnGUd07pI3qjlLA9q4iemFZ0A9o/4BaQEIDCJTikQ2QlJ5RyHsvkKdBK3/9y9ZUsHIFLL3v4J1Bo3G04btC4Kz5BCrYDn7E3xsj5HTpXQrPSHgEP5WbWvgUFoZpJ11hBNoxSTne/uy6RhgWCGBS9ysdH/YCD1e1j55/k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 5:52 PM, Sang-Heon Jeon wrote:
> Hello,
> 
> While reading the slab code, I found two small cleanups and a small fix.
> 
> Patch 1 removes the always-true check in calculate_sizes().
> 
> Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
> kmem_cache_zalloc().
> 
> Patch 3 copies only the requested size in kvrealloc() instead of
> ksize(p) bytes.
> 
> These are *really* not urgent, so it is totally okay to respond after
> the firefighting is over.

all LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

