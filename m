Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA528606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NIzat7Us
Received: by kanga.kvack.org (Postfix)
	id C4D246B05B2; Wed,  9 Dec 2026 18:17:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFCD76B05B3; Wed,  9 Dec 2026 18:17:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEBC16B05B4; Wed,  9 Dec 2026 18:17:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 851636B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:17:03 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F33DEC05FA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:17:02 +0000 (UTC)
X-FDA: 85526007084.10.DF0CC31
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf26.hostedemail.com (Postfix) with ESMTP id 08E05140003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:17:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NIzat7Us;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796858221;
	b=5ePaGMD68NZ7LPMNDBKbbDCaQsxUNYwDrD13NoRWFr3n1SjsA4NxiSvT3aDgw9aTnnpe4/
	ovUo0g5kZmG5N88jrHaBOrriVtFvPuN86+OF3MUNFHBu27N3zR6WJCBAKIsp6RO+TbUgPt
	IEWygs4mq0U7sA3b4krOiRld63QNvq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796858221;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gxJUHwZ3nNoAlFzSPTbw4Jg3mqyesRfxdkZXsYsVQfc=;
	b=lIz2D5xWA3SFOJDBn0XIIcq8TDLNkaJEJaCTAaNdKO/4OsjXiK5PP0Sx6C0zIqgu59JOZB
	bloZr6CxngP/l2s7eU4VFxZKWXAJG97+YIlFy+eKbXnIAWa85H34BNO/sszf3rZk/pkjxT
	VZrAmhDvnnW58z1NTWqMNCyDhNlVgnw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NIzat7Us;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.177 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d03bfd477so579901cf.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796858220; x=1797463020; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxJUHwZ3nNoAlFzSPTbw4Jg3mqyesRfxdkZXsYsVQfc=;
        b=NIzat7UsLSuaUSnMwMBPywvQgKFozeaygC9lHLLQXZfkHImOltR5bn8F3/vzVvIQuI
         ZgHH7WkQ8b4Nf3CM9wRDTSefELMD6YLNJaPoUuPVcbR0/eZUKm8b6rXHitNHINJQL/ME
         u2+fCj2SHiu0bdm86kkyDlJ4TXhtCzFPBa/x7kg94EevmVM8+H7q36XqSxbPjNK1ex1h
         TZUDg4nsTG+L/+ObXL40FqaukIYrbrpcomrGPmFjQ/TwQQ5KW1lftHKP5wNGswnzGlXl
         FXOC8XWmnLp6rfYxS8U6aIoDLk7QuD96K5AiXJ/1Zl3Lal5QYKNvjANNZuXk1f1eMIO5
         Q1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858220; x=1797463020;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxJUHwZ3nNoAlFzSPTbw4Jg3mqyesRfxdkZXsYsVQfc=;
        b=aJrDeuCp/C5XjVoXH00+XTHbSNHJkt7TojekSOXMmIqi8JpJmUwigZ9mAqLKB0xY5q
         YmRCf7eYa9CQ1N/EvBIzKUnyg4FPSHKeO8SB978Xq5VA8/pHnt7cVCFE7NTiweQgZzC0
         r9mdV8BXgAUnQ9qXJn6SLyBqBPQWpIwUSqA5N24K/xNS3iE9+laFJqpxExgS19VPbMJU
         T6Hn+fLFRcfno/PRmc+I+Xd2Sqx2og7rc18gv/adIgfJaiER1jxLeTdz3I5BjG9PYjIN
         pCa1m0SU6oqTiKe2UcyX0m5MysFOzYbdhAhKiPgTD0uY/x2Z9QskMDqFcDZw+x0XAuSP
         JL+Q==
X-Forwarded-Encrypted: i=1; AL+hErGx2WQjGaTsuoRj3dbV77KC3hkdiE9SPz6XnuGdrsZHP791jVp2mt587oCjkYa3iw0wGxcsjlSLBA==@kvack.org
X-Gm-Message-State: APuU4Z9pid7fv3Ka5fJt2LEUvcQG5aSDG0Sj+e58D0L+1T0XI24tv6GG
	gesom9Ys+XBAVJz6nKqP/CD9mJ5ucBmb6oKdorj0/f7CtcSb5Exr/Itx99JEH7Y2Gj4=
X-Gm-Gg: AZFdTZdXMIfRxut9KCJc6T4ARBUmGpSFZWy/PXpWjOmg2w4/TypwBOi9QT6A7XQBEMt
	VGplFTDf94091YasLBPZZgThLcXLQkn4K41ViPLrQm3GdnTXt7JZnOeVOTbxtqeoyvbTBfZkjRW
	qgld+hCMoSJwH7NqIAp+oYHqcyhpYDe0YmVOSrR4fOB0V2/qhemaWHj6oqdm2vea2aYVSde3ZRH
	HqtU46ja+GRFImCzRUrQKaM7ismxY90ywsh6U8xASGOGQcuvt24DFkmtcYwD2YlH+w7aUkTxzqJ
	DwsIRyjd0X0NsHGDab/XMn7a8msiZjd3Zm8LblSOkxwIYZACVNdIBGz5Cj+6IijlOtCOtQm3fME
	6dLQb4QpccEG8C57N/TH6w3YH1/8FFshZCfgVk575SfJRElclXLO5vHK3Pkmtl8nuUvlScOhho1
	gLLxsKT7DQwU+qZBn6PWf2qiIhmXLWfpLUZF+XySfqMdJ6i0Cpcr73ELO1U/VHk9hMENV761TZx
	6nYyWpYoJkweh0iIlT2/oD/fPp6sS9VjSVPIHkILtS9o2FmmMNk9LKlqa2KuSVSceaDgFFxiy+x
	fOeNNfJjfU9HzWP9ZYKLD+qYCuW0aBYYM3LZHlhqOzCsFOhlEnXA4ZO//YJXN67ETNo7gCXoB2X
	nLuSHHgki3gR8Ss1swGnO09K8XMbs
X-Received: by 2002:a05:622a:4894:b0:55d:9d68:b25b with SMTP id d75a77b69052e-55e7da30d1amr57968341cf.32.1796858220035;
        Wed, 09 Dec 2026 15:17:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923d4b24d3esm1601456d6.17.2026.12.09.15.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:16:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 hao.li@linux.dev, cl@gentwo.org, rientjes@google.com, 
 roman.gushchin@linux.dev, david@kernel.org, akpm@linux-foundation.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209050705.18210-1-mason@kernel.org>
References: <20261209050705.18210-1-mason@kernel.org>
Date: Wed, 09 Dec 2026 18:16:57 -0500
Message-Id: <179685821784.3270528.5416667889813399379.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 7rrmf9yfj9g57ot4779a68csfdn8h4fs
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 08E05140003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796858220-796932
X-HE-Meta: U2FsdGVkX1//VoeBdqRM2uLzoAWTONc7wNxogHb3/j9cLcKXnoIiAetcPlW/JbHV8CIx3eDNRAJWcp1oTtq/rhfB1BynXP/VrqjVBoc40R/SEHUiEkcGf7aK302Ko7kaFnt606sAZKUJlbT/OurMxBmFpsmBS2upSvPsSrcLJks0X7NCDwEwuUnlS3hGm90zeRW0Q5hmLyV6g/Yl2f8EQjXMb/j4CMeo6E5zw0LmF8uZNaCQRfNayteC5vc2X2wpx3M2uZDBW4jpkCVeewea6wdnfh3hD4eR4xa8lxTZDpkX+DEzFiRWaBuIQvArJucRg+GL1HE11GZfvHcv9vUYqcJKRFYzTlAiPDiMkjFuMSmnE6SMsRTlAlwFJl46OW2uA6wuemMaFycxL+BeUkBEGADHi0j0kQ6GNFR/ie3KaTl3GQq0B5j2fYkNsOBOzkk45Y+tv03Xd0P3iRwQZShEcMOPLguH1Zqb+cEs8pcCNaljgoit1zfhJA4UwQ5viIQonXpRBXDpQW7KOT1iJbwJirTyQnDHwylm15cb7PhqasfYgqsU9LJuzx/z4naS1aRwv13hL20VwEEAtaGDfJPUZ+Cwny/z+AKQP9ivcgqhtXr5UBUjNiIgipl2ImzbeO95mMWga6huA5g43uB5aXAzVWbkcW80W5qPdf58BpIYXkx5wpTueN5l12L3O2sDAvCqOlAkJYW7o01Zskk3xnvMmQazESf9dqB5ZudiG2R/FKUo6bqiCMIwheWHLSRJIXIEwysqckjFcZtLepswz6/yZ/3FS7m5IkLyqF77CLX2NGK3KcU5dq2Cojs34uYQZCJnLeyn09SZLjX4XTG7YQb4L51olUcLFUb09LMiCR5l8yV5GBOka5G0ZXFcfakdS0Do+LEFx4c5wLOzLdsDgC0Rdj0VODcKoGJzrItc47wEH4jXbEvjw0LLS60HNjH+hZEqUb5y0FH4GIrQ5MuUos5
 efd5X8G3
 jLcCMDgSh87j90Zbb6gfKbzxDL+YYiZ7/ZW20PQi6AmJ/AXKXxuxEM4kQxBa9X6QoV8v8uL2a6D+imt3N3Rrbh89h0Qckv/LitvM7WS935L0V16TQbjDys5dj9hXZ9eyafciw/xYW5KCFU/8lsNr0QFWeh6nqCDyOOY/QDKfw+IAs5D+oWVAW9rxzQxSwYTRe1ToG0syEdu71km7Q82OmuDWJRFfJ+voMY5QIyCe0rfWZ3Ys+il6h95ORgMvhCT+KKTW8Q4mRqyHNfOy2EzXofxGzJURL4KXyW4M+k+zmOfdCpLLPp0jznSgFT030G4lLbZmICX13mYKVrCFbB8xfxG4Noaswj524qWTpP90FcBQ0puILjByE3QPd7aq5HRxVN7gOVc41/dsolhlj7nJdIfrBswGCSUUt3KSl483vHAUbq8IFMzlw2aiyw6rMNSNKdbB6Ve0IF1gUetu70jk70ALAK/kgd73nhIUIY1cmCmhzqHV4rNh7tafTr5tKQtRYIU9e8XVsjSaVTqNyz55qx7VmFRppcQ0fbC0p0f1aTkYsB3nTUN47PGcGlMkZaiGtj88K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 14:44 -0500, Chris Mason wrote:
> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> another task frees memory, instead of using the reserves.
> 
> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> short. Then the fallback can use the reserves. But the page allocator
> keeps retrying small allocations even without __GFP_NOFAIL. So the
> refill doesn't fail, and the fallback isn't reached.
> 
> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> For an OOM victim, it can even fail, because the page allocator stops
> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> that, and frees VMAs that are still in the maple tree.
> 
> The fix used here is to let the refill fail early with __GFP_NORETRY,
> and to keep __GFP_NOFAIL where there is no fallback.
> 
> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reproduced w/ out-of-tree module:

 1. Create a private, unmergeable, sheaf-enabled slab cache.
 2. Hold real order-0 pages until ordinary allocation is under sustained pressure.
 3. Leave substantial emergency reserve w/ min_free_kbytes
 4. Make the target allocation with GFP_NOIO | __GFP_NOFAIL.
 5. Use a watchdog to dump the hung task after 15 seconds

used kretprobes to observe the state at various points to validate the
changes.

tl;dr: before the patch things can just hang, and after the sheaf refill
fails consistently and the allocation hits reserve fallbacks, so:

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


