Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B081A606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbOsU7RO
Received: by kanga.kvack.org (Postfix)
	id D28166B05BC; Mon,  7 Dec 2026 05:24:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8AC06B05BD; Mon,  7 Dec 2026 05:24:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B52A46B05BE; Mon,  7 Dec 2026 05:24:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 89FA66B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:24:18 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EB623120957
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:24:17 +0000 (UTC)
X-FDA: 85516802154.09.799DB6B
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf07.hostedemail.com (Postfix) with ESMTP id 12A1F40010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:24:15 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AbOsU7RO;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639056;
	b=M2jDPQaDDMZ90865ewi+C8wXCaOUeuWhYKNIGimhi6u/0I+krGn01ZYdPdQ3aafakZKuVo
	OTKlp9qCVKtgofPGU13t7ZUDx6CRDdm6T3Mi0XPICM2fxgmbeVtH2RgHsT6oeP9e8MZcqj
	E8ot6VMAh4yQNH9MP6L+9LYp0NEhcHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639056;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
	b=noclZb3tTCTEzGHazMk1fAAESOZWKNvUfWoBIMVfbPtcMtYGD6cyZOljZV3Z0oSy10e8Qt
	EjIa+MER5e4Km8g8N4dRiVzPkzfOJlBIanw/l3Zvv9uOf7by6q/g6PWqTxr/Kkzn8mIMt9
	kIBV5FO3c3NXijOwmgdGhntS2cCH00g=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AbOsU7RO;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso2954573f8f.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 02:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639055; x=1797243855; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=AbOsU7ROs2F4N0ftzXR/wkihDCWlIv5f4nLCnrp/m4Uy7S+AYs/rEWVkk5mEDpCtJ1
         x/vlCyZVPmrqwz6trky52sRZ0AddLYPeO+jPNqTbBr7lp1CZbjyYOguvNmUsepkapfIY
         HKKcutBowvyAAT7dESoxfFBhc3n0SrENl+5KfliISvHfYDhc9SOjx0bIPU2YFp59Hzzl
         py10WwJlNVC4SkIox1VuqpdFMCne29OHzITH2/Tb9EZX3atL8q7TDwD2xP9XLX2RlKgX
         KOGfepSwwaWZYqqZNFpb1I2t/3bF3aX8qMOYN18+MTGggs1BRs57zhrrWRK3CBekVmFn
         +tnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639055; x=1797243855;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRrXbXlVuhizb8J17Gn40CYkt0gWPQVZMcK/F5ROGNs=;
        b=PhPP06Mo+lg8Yf7FFJvnHROFOpcEEjMwa4bZbHARw+OhauUB0ylrdVpvRXfMfcf0a4
         38kLuJL63M0/p0FRlLXj+OfQ+ZB4InKkhegKv5Cnv4gOeYWUMZWC7MubYLm8Efj0YWXB
         MtAID2oJgRk7+1TvcMGU8SiyD14gjjoD9mOSHDyX0duUI28h2A9p2JWvT14ME5SXYZHa
         vhaMnOJH0Qt2Dpdkq64S5UiBy7OHnWkIYvLMDSCz2DIuWKyD9Wx5g2nfqS8F+AorN9fE
         Uqlx67RBM3/mT6Q4kHEtbODP8VlmYzWRFd5bHFwJcvSffKZRKbvxQBj0GvZvgJ7sXyZZ
         GP/A==
X-Forwarded-Encrypted: i=1; AL+hErFifblK6HSVWLzm8DOZzw9WAYTV21bDvKNTu7LLDreIGKT6XrsepPAUkgMyAp2m/9W1BC9TJuyqCA==@kvack.org
X-Gm-Message-State: AB4q+uFb8V9rV6P0LtWy/aXsQn9S6ctk0TXEUbZ5BQuNw+d0B2yIlRK1
	47+vGxQnbsUNS48LOfd1549XOl2V64NMjTooms1yeR38Juda39AD2hQw
X-Gm-Gg: AZFdTZcZvD5pc44u0zYshJRTndW/WKdWRAnsPb5nw6S5pntp6nlohOdejS575GsFIoD
	WjcHJhuQkKQExVrsT1BVBsY96i1wDa7smqdM0MEX3aqFh8GQbj6acrIjEB791TgZgoBORHvDAT0
	iOZZSqUJlllvLDFZ1WvlMxSiBfE16RsgBi04kqqNHh+fNc3XkEmHwgxazyAzxxvA66e6HOX2/IA
	oqmonjARAz0U3+xHMrgWh380t17t2izDPntC0ca2YmMfrSEdGsC0Td2uMIlyuTIi7ICevgz4Gxu
	XN076fn9H7WbhpyZ1H5i9QBY08Pl+0Yx8q+7eKQ3u761kY4dgAob87ivd3MPICNDoHZtpo9qqGc
	jZRF+tuZOCkp65Wzz/nyCmjJyl9lMARpq/h4XKRvmAgo2+q6qQQP2sfkGwDWxqWbsfBwf2t187P
	SufrFVLA6EZNiozOaHiBQVoAq0OTFVTCKDKz0qFTAgMz4MFDIlAliUPRgMAv/xviFY44FaBnKXy
	iFiaQwhzxBxI0zCKOazzA4CrPq4/kQja+c6uhL4H4PLvpff2NvnWisLFDcjweBUAjoFFnZDT0nC
	+kkNjHnJ06GNDNr12nm20neYayRK5m6NKausR8vNx4L0qUL5z78c7xA=
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr17126334f8f.57.1796639054672;
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm22799093f8f.15.2026.12.07.02.24.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:14 -0800 (PST)
Message-ID: <b971353e-396f-4d62-940c-3ecb13f66675@gmail.com>
Date: Mon, 7 Dec 2026 11:24:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/6] mm/slab: Support disabling
 KMALLOC_PARTITION_CACHES at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 12A1F40010
X-Rspam-User:
X-Stat-Signature: 9qtr7dmcqsjmffyg68ujgspd38iu3h3m
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796639055-461524
X-HE-Meta: U2FsdGVkX1/Tbls1Q+UpKia7V2GFqSQ9h9bxsIJzkjLGtAimblWm5uPx9DilgFwa3rKZZ+npjoIc7LCwwiKT1LyKn9UbsCJLD8/5D2NRnpnPX66AYSx9EZ+4Wsbb7LKxW5nuj03in06pUh/IcCILQiAIfu2RpeIH3xtDeP9x8D7d2e/edn128CyO6PO7mr+n5BTWBtc1uGQdSEkwhtejADE4pJ5PCHPE2b/0QN/XVmQIzNKIZNXYiX+3GFWVVuncjsXHyzTDWp9B6kCDUF3dHaMqmheEU3x1JUtZcZ6K8g+C9xaahlmZBTAbx243VS1o02Ky1DU/eTwecIWPwB4hRh/yTVh3gkn55HOzQ0FHhxz6A1MKhnOLH+sgdRDmgNmIiQ4XE9YRxg0BX/7xHKGDGiPYD1ma+K5r1zNNV2Q3i8aRHzuPfiiC4kftNLU3nbcgpF3ymFLybZZOUDsQooTF2+P8ZMveV0byYbqM03wkcOboFR0frpF/A0zGoc0uS/d4rN7Vcvc+Gfs4niAqGoQD03pHzAYRYaKM/6OMhrkATtPRfkYaxhBLS0wWMzV+Hxrcxw95QENG2PCFMsfYTUJurtbW+TFa5I81kDoL6SMc2hvAsXq5pIZpUx5b4u5mOVOmUVAAvJPPGOnOnSiV3SQpQCo6NTtE7qs5bSWBsEXRJ5jxbFbD8whvD1AWKqrqYSrVw9PVJF1XHY+twaRaPPz111n5PTGCs6Z6NOSQsjsK3hwHf1vej4ml+9v3g2uy7hvqjFBBJX7GAJzZGxkmpdiSXPinqi877qTuFSx/MRxuLYIMxt0H1oIzOWib9YiNGMx0ZORIRQgcVjvcks+CMKV00knf5XBRM8I7ncXAj9orAHYOhwdr5yokO9JdDJnS9wXXvlAC3ZzIm4JiPBkuoqbitoE3TOIWyI/l3W3kL5gGO40o6inLxFnUcRt9ht34hreL1IAeOs5SQIsvvusoe9K
 YL2cLV55
 7xVXRIfjOA7Ca9joL9Gz//2nMAKUf8NO711ZeiQ6R2qPC/SZi4EgnB6rnul6msTlk4gyXJ005iG4zgbp6lMkwfL6KiMqd7mp++c+uynpNfu7Il8L3F2hmxw1JCLUO4jkf1zxIJLRoRPiRInKe6TwKdhOgDffE5rREbvDXK1lmAp75F1pWrasUGdrHqNndBAEtai2m31Wu9Oh91mBqruGlKmeQ6cGt5lRbuaBK8ofIXxNUILW4a4CDrZfGz3fmiDfiqB1IdQjkx5BewZAGwQgL4cVhXJ90VzNeKJiEeU9oeyrxAFzQpMx63PzkMWQTYtOwSjKfDITMC7TygUdLsFeBQQgVfmhjwiAFW2B39iYKvI4rIPfv1utg3lA26U9+r7WX82ChxP/J8mFj4ROdMDMKhtJZsBZBYnckcDlSLFL+M7IhyCf4agF/+6bp/qxZYzZgeNx9MBbuiXa8o6yh/9NdT+LPmgznt7Co/Wdw4xDRsG2tcLZr7WhmktdzUhkRqYy7roejCyoBf3UYclQVsvUOzBNtKeRQIhsay8oopfqj8mHE3mnWGFoefh4gJBISoCtfDbjoQRMGSbFtc1qoQxfB3QUczwgdFG03ZlF+8CxfV9LpuwJNLVRSf41ReyXRGwWvntbRihUtZf3HC+B4GyXrvnVB6jJD5fA4/CyBwa26DrrHGM/Y1db9tztkofTBRbh0o9lnsE9t1b+zpouqYwfhSFxgI9jEjuW/HMNiCjF0jH9QVxfPZIEPv4BG+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 4:09 AM, Chris Down wrote:
> KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
> cache and spreads allocations across them. That costs a fair bit of
> memory: Harry measured about 18 MiB more slab memory after boot on a 64
> CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
> at build time.
> 
> Add partition and nopartition options to slab_hardening=. Partitioning
> is still enabled by default on kernels built with
> CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
> normal caches rather than being created.
> 
> Unlike SLAB_BUCKETS, the config option still decides whether the code is
> built, because with it every kmalloc() call passes a token and picks a
> partition from it. Kernels built without it shouldn't have to pay for
> that, so partitioning can only be turned on at boot where it's built in.
> 
> Let's leave kmalloc_type() unchanged since each index simply resolves to
> the same cache when partitioning is off.
> 
> Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

