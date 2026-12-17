Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17FF2606A33D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zP7tx2u8
Received: by kanga.kvack.org (Postfix)
	id 1E83E6B05BB; Thu, 17 Dec 2026 02:23:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C03F6B05BD; Thu, 17 Dec 2026 02:23:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AE496B05C2; Thu, 17 Dec 2026 02:23:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DEFEC6B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:23:16 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7E64014023B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:23:16 +0000 (UTC)
X-FDA: 85552633992.28.4B18471
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8C9741A0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:23:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zP7tx2u8;
	spf=pass (imf19.hostedemail.com: domain of martin.ankerl@gmail.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=martin.ankerl@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797492194;
	b=0rEySWtwA+lhFhtHv8L2vPzpBl0DLKxtH5BLxa/6scakZjcE/xA+WwOJe4y5mkXcig+rNX
	SnAA+ojm/9FLMch5b7msdYKAx7ByPkw57uyTZ+TGkIX+JJRTur+GHGX/sbZ/5X1x0gin2l
	PLOb9vjzf7VzCFLzKiWN7oIMNol8D2I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797492194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
	b=WGGvgBodYckyjSi2CHW1kw7eoBHTwWEWQCaIu43vr3fzRZm3Gp3q95iFA3ty9dNrdhaFJX
	o76QAJZCFxay7Q6GkH96XdS54ZVQpgqcAevyt+gXQlP2TXI6sej/Kbjw9+inUXKAvm51kZ
	5ltrlVQxIxEtFIFZNs6ifd8NSOb/7iY=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zP7tx2u8;
	spf=pass (imf19.hostedemail.com: domain of martin.ankerl@gmail.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=martin.ankerl@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so594307a12.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:23:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492193; cv=none;
        d=google.com; s=arc-20260327;
        b=SqIr+4sNLM3IEjLsKuyAl1njSbWxzfyZZtmAqvnVvblnI4vb9vIYxww2kXAIAK4JxX
         EHQGxlYSZgwx+bKQj0YLXfsTy7DmXWDnJkmNHqptjqVo1IAY27wWrJ6sXrM6EOb8ocnz
         QpdqSuAK/P2Rc6MXBnb3/2H4WTO1Yp5Ir66NVmhdTctUkz0WBC0yIvFwhYs7s1twfkxC
         ebwtkJzOHp0xwZJ5JZgjIlFJYoACNtdEPd2+SDn7622q1x8D6nmOGmeBjXeqBY5DHqQI
         io8mwWTKNIpL9s1nsXcNN3UPmY69xQS+0TvXGn9yqqWUn67IrKZww6wWFD+cEQ8i63DU
         eNdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        fh=dFuC5GLmzuMvGcy78Ol9w6B6B6Lu2obxBINzxRzWCIU=;
        b=js/+zRYDKMmIYdP/VEqFrJDy8NR6jNU4CG7+GsTAsSskg4pT+k7C0bom0cY5Ue/rQ6
         Af+CBwckTOSBN1DtzXczZFvls2irOXMpfqJAh9BATymhW5Xu6MQEwXpBdAwszFu5cQSj
         atysYi0VYWuwvK43hujje3R9C3LXGQJIsLnoIq6ojo6BrB55NAazMMoJQ5q+AfmO+ikB
         hQTTVWvou2ImHIb3fKTpKWM2QSX0qKO/nekHkxPDc2I/i1PBgGYxONOhu4WR87iIvY+k
         WdJoYTGC7nWl+5fYNeuNtzONY0X1wL9GbBDmhQ0DUfhaLXkjPlvZSLExmSlL7EynsvIm
         boTg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492193; x=1798096993; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        b=zP7tx2u8pLJoC0AQMDFPQrI3YI9hEp65vOJRNY5/cgGar9QCP3auQ2U3nmgEZFVVq1
         eify9pTVV5xmF3XuTo9l6lp3YtHARK9jKqDe9Ha38vfPirQn0nmRM1J2vSfOvmXKcUU9
         TVSUwou8+DTayGcstpfkA8iUGpofrkDzTRfwbZJ90eRzZhhJlBYlIDn159J8Jic2C4NC
         3wkvpfa31d+LFHVZak9VPRuOoGjX63Hs6fU+vp9ufSz3sNkj3I3LhgyAUIQr488ycKyl
         zjsCdQ54tdpI842VY0rqefBAlgiEe56Rv2TOKJJv/l6HOiGXawtfhEcaNGYAhiLUHQ8X
         Yqfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492193; x=1798096993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        b=uuy+JQ9l/X1gHHwdjqU9nzkzCafzskaCK9SJSc0YNf//OaI7j59Byb7xBmnqGJOUFR
         Fkg6hXpEOKFPRQJly/L0vCCLavj5zgdrnOO2ECRhZS1/6EAG+2jtxPMIr7tjzPVcSRQO
         y/B+cCO45009ct1h43GlPjIBD6hdd3Pft/sVzkT4SbqcpoQIQJofCdRhxLgJLVjCYjAa
         gdFKMqLn4UMbmQdz2Cgs81lahjg95H2d4WXLUch1nhRHWWyMLEqc9xC/Z2fWOUX8Rpje
         AQmOLRyymkDjVFNW9v1z6qdQP3r3OUow9yoJ9tqdvX/qiegVRWxu0TxItwOCu7D5iLa5
         TJqg==
X-Forwarded-Encrypted: i=1; AL+hErEY/BIsGQAzFNnk01pgg5g02vsqHZI2Hm5vjT5qiT8dtwXYwFXqxd4qzyh7sAp2iHX9DRTFFiI2FA==@kvack.org
X-Gm-Message-State: AB4q+uEw9gK2QiUW4rvT0MYSi5uf3SU8uGD3LixuyqJ6waRydnALvdlC
	NxlvD6OL9FRpHTL7a90CU2FDE7ZL1jUvzivyTKE8UqPJ5ij4a5Uva9m7RGt3ORrPI0JyuEkfiLW
	TQ9NlBMywwAKkkwIDPEDDISF9Uqqj1zg=
X-Gm-Gg: AZFdTZe69C/9UmOFXPm/kuIZ7IAc95Y86jiQq6RLud4ZG0KWIHghZWzf/KEPSTXPEfm
	CiUq8ck8OkoZq6QsdIHG84ufsXBTNzKwKXF0kgAUc6fHFUVZtXSO+8UCclsi+brRNgcooGH/rK4
	iVgbRnNVlwUsET0uWD2ihJwzifoY2IxkhO2rj3j3MuxfexYTzdzlFuxVDzC6GaJ+6otLlVLPpF0
	2b/ENxwFcMvNm6k39ndFrCNbiftTx80r4QTb8Gi9CQobbeNaAQObFOJ5mtniZxerZ5mwa0FSCG0
	LbU9idKBExlmfGkpaMo/OZsz4p/UMm9QvS2NVvOsovIrM9aemPR/2rQ4vWcc+leQoWLflNYkATH
	pwUdJ581qwv6dd1UtLZKa6ATVDD0nBNE2hFWDRQ0PKkbFYjjG+yIeLB1h37GI0IdduadLNrh0GJ
	d3JY9VS1qTUB58
X-Received: by 2002:a05:6402:c4d3:10b0:6c3:7712:af71 with SMTP id
 4fb4d7f45d1cf-6cb33921641mr346332a12.7.1797492192938; Wed, 16 Dec 2026
 23:23:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
 <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Date: Thu, 17 Dec 2026 08:23:01 +0100
X-Gm-Features: Aa3M54qc4MDGutvdpRhXM2B8SuKktNotvJceFaJ_HajP_aQvS7tnxFTv-dngU7g
Message-ID: <CAAFOosbzkvpuaGazJjFWbH7wE5tHtQ2PD4=mEo9A-Sjwj3D3vQ@mail.gmail.com>
Subject: Re: [RFC] seqlz: a compressor for zram, between lz4 and zstd
To: Barry Song <21cnbao@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8C9741A0007
X-Stat-Signature: rmkdzeuawzzmh7w5ck7cya7gpb15idiy
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797492194-122651
X-HE-Meta: U2FsdGVkX195ZP0rRIav/oS0/lTx9QtYO/m+oKlhhRxfSHyA9Gnr9LrkN7JK7uR48IjDgPuAuaMcKhktN3xltt/lilZUiovpneLCnzIU7yJNuiXNQmBBC0L1SBM3cYOPcsJtYANPaAplp/oN7UPy4vFpp+oqZ+elFy97NedDQATiU2CBLp3pc6AKW5c6ro9e55fHbhlNqq6q4wBEpk3oAX40U26cpd5wBJQRIRY9MQEcCLdFGX+X6la667UctAo7MXBCWBM1AywCysnbepaPfor4cTrtybMOZ9Udgt8vB3DxHSRS1AaoECR5I8sFyuaM6SaaLCjvidtdskEtQIxV6sq4vsm08Rx4sZAuooR82isKf1Yg0A5q+jGc/scfEqfSGVUbI00Zl+6UiaO6AxLP1XDmeeWGcD6joS33aT9NkH9B4+AKgHCkTGLWpPVEotBn0nGVqKkS55++64E7Nso5IPhruhop8eFMQBNb9OZeBLC0tNrdhjpl0K4HhOkoK7BPKgl+Lcb2zLyj9iFenj9+uvrftR5/OouEZ0KAG/G6USAK3m/lS8bNRoVhCxTyeRiPHM+1aPAT3QDI65cRXsUq5MulTfNvjuLDiH3UJtq3fTMENjf7X5DEgaSv9o+TAOGk6s6KzwZitAvzikub4bTGjpd2nwyM5ISW1Ma2BkhAj2sHGICLORckERiQLMFotbHX/4ll2WTQsFJtCjY9D2MW6Vg9Z05x+4AfFwGh3TSBs+9CErknhDod4GySFv2V57LhQXsa6pdurIgOOwmMFJ1NggCoViGSIuEaSkQMtve2UhfRJjyq5XyOOi67TOnCwGxkTj/CY4Ficotdthx8djBHyGybbgsUGZffTg2dfuo1Ee5DDI2M5/AzdjjkXKHT+nCQGUx5+4loL/aZFAsQUh4OME4IU+psghIS4RNJkwyG6c7ZNEsw0kRI2zGcBILQtQ85ZHW+gxs1Uj0UHgOsenl
 BOw7HPhH
 j4uODLauiJrX2XGK7xX4swUjzw26dCUyWgpsTTSOhjzDxCzjH+77i5ZvH2QAinKU8wwcoyp/nmSDc7Ov8BpP1NNxq9GYbMihvw7UZ0VK9wiIWT3O16NAHBVnpm1vAtleT5SIVn7DbDp9y0K2HyLh4tTVPvcYNV0rxnkIps+QMOyxGMBjB1GFMq0JpdVh14Z0+tEjM4szlcnoOY9iKBJuGGEoJDC/WNISfhQ9kRApWjWSwlk8mtzLrbQxl5PuvPVkXwwIgQGQETNnAltuW4M4Bv4SRkWGrPdOp+snBDT0F4SnXTfeXOjYCVtgld5Nbz03BTusCfp9M2FWyFF+paTQoqbVhb3r6RujRuzY2abQ/bI+W6zHENfrcwzcA1QDHNpA/N71E9D0+99Rt7AIX1rYZmNC/nIC69ZFdtNyQHt8BDI87S7PLmd6NkYgd1ZNYDnR7maFjUe20xq8lXrjDkuTezF/ZqiV40h3PuqBtJc/EcM4BH/7pfGDdATFeT9zdYPz9NmpSn8kx3rLyjzGH3Xk3YMsnrcU44MmB1ddJvpIjBiWP2MdAs2eTZNVsj+gMqqFTQxX8L+MruQYev6BkVKWvFriQ4oLQMxHMRa6zwc2sbkmj6IfknQv5DARddyealECtN4C2odGD/kM8KXShlnNAtH5Ofd7igorLSMh43e4f67PguUJtwwqu5hXiVywOgFYvRnnxODd8YETFua3CC9aeQSPJJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Nice results! Has this algorithm been evaluated or deployed in any
> commercial products yet?

Thanks! unfortunately not, this is just a personal project of mine and
so far I could only evaluate it on 2 different phones and my PC.

> I'm also curious about how extensively the correctness and robustness
> of the algorithm have been tested. Have you done any fuzz testing
> or long-term stress testing with data integrity checks?

I'm a big fan of fuzzing, so I've invested quite some time in this. I've
mostly used AFL++ and spent in total about 25 billion inputs on these
targets:

* decoding, with exactly allocated data so ASan can see when a byte that
  went too far
* roundtrip for all compression levels, where the exact input has to
  come back after encoding & decoding
* differential fuzzing: I let a clean-room AI agent write a decoder
  based on just the specification document [1] and checked that
  this decoder matches the output of the optimized one
* A generator, written from the spec alone, uses fuzz input to generate
  blocks that are valid according to the spec but would most likely
  never be generated by the compressor alone. The generator knows the
  expected output for that input and checks that the decoder produces
  the same.
* Adversarial search: I tried a fuzz search for inputs that cost the most
  time, by counting instructions and turn that into coverage. I did this
  for encoding, decoding of any input, and decoding of only valid input.
  That didn't find much, it seems the worst case is pretty well bounded.

As for stress testing, I use a script [2] that builds the kernel with
KASAN, lockdep, DEBUG_ATOMIC_SLEEP and UBSan, boots it in a VM and puts
heavy load on the memory with a mix of pages from a real zram dump and
new content. After roundtrip every page is compared. KUnit and the zram
selftests run at the same time.

What I think is missing:
* Stress tests swapped out about 35 million pages, but ran only for
  about one hour. The format changed after the run, so I have not yet
  extensively stress tested the latest changes like e.g. level 3
  compression.
* Nothing ran on a real phone with current kernel, as I only have one
  relatively old Mi 9T phone that I can root.

Martin

[1] https://github.com/martinus/seqlz/blob/main/docs/format.md
[2] https://github.com/martinus/seqlz/blob/main/tools/kernel-port/stress.sh

