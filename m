Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ABC6606A6AF
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1rVo+B4
Received: by kanga.kvack.org (Postfix)
	id 389266B0801; Thu, 10 Dec 2026 08:19:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33A0E6B0839; Thu, 10 Dec 2026 08:19:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2020D6B083B; Thu, 10 Dec 2026 08:19:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F371F6B0801
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:18:59 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 853D7406BD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:18:59 +0000 (UTC)
X-FDA: 85528128798.25.2D94FE9
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	by imf17.hostedemail.com (Postfix) with ESMTP id A7D4940018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:18:57 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y1rVo+B4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.50 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908737;
	b=O+fd4t8XONspnXzd459g+2aHE1ayZ4OGlAAKc8ogfJD1eRWF4EvvbUewcKHmFmbR23UP5m
	iR8rRCn5C6/dcDwJ20bWliG73n7PYr9wRGR+WYAM8PX0FaerJ+Hzr/AYRYr9+RAqU9FgsJ
	J1QUSetPN3DtL9SyX2J2MvOhocGX99I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
	b=aR3fAliSqGt6x/6ClX+awm5nXlz+cOlrUo14RFZc0lBNH7cXMJKBFnTxrelmwSqC+DjWea
	joWG/Pqx9PD3YkvKEJG3d9N+tVEEQOpO6Em0XZWG5XcToTzyl5axN72qqTH6rxYln+hq0y
	It08D6VqoLlYkYKly4MjFMb+6k7d83Y=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y1rVo+B4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.50 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad099391dso904896eaf.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908737; x=1797513537; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
        b=Y1rVo+B4TDxRqEJPOqiKtpvq0+hek2UcLZbQl45kibsJxgEbTv3n1LLKey+3YrT/Bu
         QQQOtBuvdKuotJ+0eM5Zn9KIRABU7TR5EvxcAZJ1k0qYp8QtxbJzD06O92rlqg4TVI//
         AUXEcD18nGCKw4ONAuhkeunCUzBWxnbGli6tJ5Ht3Kvlsf4CC5djnU993ftGvzw58DtU
         hloLaa85CILCk1z7dSpsXPltzcRfH8DALbpUN6oJy8FeFEdPS1D+1ejTn9eBsziURUbN
         bmC2GH3MmsxSXGWvY9EywMLJu6tTv/UVDgVp2IMzF43LqUKVTn9KhVsealiHeditKd0D
         tCVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908737; x=1797513537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
        b=Ud8cxJRjubBl0NU2eHH42nu+5Lxmzn+uVk/dwo6RSOTKJ7Wun0MXl488z0QGdjno38
         hQ/jX6MFFjaopLW1qNI73wIOGH3owTqT2ozL/q6xc1JkLHdEy51FJUfakuddbcqBJT/9
         Ttsw3B2uZV+cIHP5o7aFBUunewMcdtLwxYEvqnnV1y3IFVTMEx7CWVNCTsRoSEJG0qe7
         mpvexYerfo3P/X8WUcaG6iKirpTdbfCbirUp3lVx+hZPWcBiG0VIX2ShJmMlu/1Q7C3Z
         hX6Q9YOK3Qrw08pkW3UhhZ8D+xIwSdzb3Pmiily1nuXttyqILKC4I3w8VKbd2dE3cQrZ
         ACnQ==
X-Forwarded-Encrypted: i=1; AL+hErHxT3wwUrWDFgs9LMwv0A3vKyfDISX7z4woOZrWEYOSj6UW5gZ2ArMyM4xVKoh+0XQjf3vSecpFiQ==@kvack.org
X-Gm-Message-State: APuU4Z8RXvw6d3HwmbXoGfdUD2LdShbm8meelAXvkbMyXkmA+Ejn0FYC
	btUV9a2MOU4HUre25ML4J/TR+QNJF0GIvSPfq2yqQGQuIepaJPda8Fbg
X-Gm-Gg: AZFdTZe7uRxdYumhprJU/wE4AklxLI2JoeWMfBlfHyGbF2D7rAs5C3kOBBrHRIrNsP9
	PicMJe7VAXHkOhiexrv/pjxxnmshs2Bd8EkVH6EqmJrEvPuVUeAoamjb2Dl1gBKYTfupC6o0Rbb
	dWHLAZlcapBMGGmKsIhiGeg5YGy9TiiHnta/Ib6tlmJCQXT5UZvf6NNHPHyoEbz3AEl/f+thSRI
	hokH6s9KKTkPxpgj9WQZDB73KW5h9hMRTXtdqloV1cDx6aOFrgYCL0avZBEdUei7Ppdt/i5U+vj
	WG/v23v40h9tKvinVqPZeoxUqifY4zmwhZJ2E4E1JTgf4VfZHYTqh6KRgoc1Gg3//vIHW5X5EnI
	Ez9C/aJSMgEhF4iz+yt+mWb/2ZN+nAzHIuhBlMC396Ixt2qlvtGWmeXaDzFf4k5W5VygoODdRH+
	GF++4yrXRtrcthMtZ7LcDfe3F6/RtZjJ5FZnBvDa+ee1Tf2MGelp4hQmRPyQRW73WaeZnKVqL9J
	3koMAuDL4Rs32+QQcu4atji4SQERYJ6tDu6hqBgu9d36yrydCq0aifOZCF/030Preb2Y6SEwezY
	k40fgj4EzBR2DSH4TikLuVgEnS4cBjUZ+rdsBSsqeicIMQLGGzXv9KP/Li/8
X-Received: by 2002:a05:6820:2219:b0:71a:f5b7:e0c6 with SMTP id 006d021491bc7-71c29c20861mr4970601eaf.51.1796908736695;
        Thu, 10 Dec 2026 05:18:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:66::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936e8fsm5245827a34.5.2026.12.10.05.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:18:56 -0800 (PST)
Date: Thu, 10 Dec 2026 05:18:55 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Krush Chavan <krushchavan@outlook.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm/selftests: add a test for mempolicy
Message-ID: <20261210131821.3155944-13-joshua.hahnjy@gmail.com>
References: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
 <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A7D4940018
X-Stat-Signature: senuh6wrg19xn5axfbk7aack1eamosoj
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796908737-161062
X-HE-Meta: U2FsdGVkX18UZ9654wWkFsB6OcTUxqF8dxSDaQoCqJ+4FevWp3zYSGNe+0vIr8ZWek0eFx/TdcyvEy0gLF22FFp65gCYO1x9TqDt/P1AoEyH3gM0FWPirEbrEZg2R555fjq3S2z1EJe4p37ksxXYLA7VrlZ8zSaXKeLPz4PVwDpqHSd8bBW69IHb5N6+OwnTgi9zQi26nMhI0YHqOQlxggv4u7BkKF47wTVT36cT0eiTP5FqEDBSkHlmmQgquxLJSejCKfYjS7oQsU8aiPfJm31+hV7ExV0Qq4+z1Li7K3At15tcCfDadGdK62NFGac4P2Cxbv4YEZBXVjQAhab4AHUTzym4C5SfjIHvl4g4GNBrcQG01OICtZ7+3u+96XbRHnqlg71TWV5pzV9E5LFfDGlBMntbR446Frpif9TBeVr5tIaXqqU+YybRSuVqqQf7wRf+17VKwqQujDTToXijlp1Y58QRePZjBMKg/0U8jUvoqDv8i1mCUTyDUe8MfLYYNUGKKixyROl8gnM4n/7a8yYj+ZGPIwiI37gVrSoKy2kQjgP1U0UToVsZSUPfLIqqjXTaPbevsOlCYHcedr4CohUu3vPg+c7kTGoMWrHNV3g3/vjAkrVkxYzjGfK6+vAv0xClHwUt2xGhubcj2GbY2RJ2FKU5GedXnOe0eC1fP9jztn5sUsk3rOd0X6nfyWGPg8FQd5fJdjnaos2HebIqkg9LVe0JC3kxUNaRYobT+OtEpF5XL+AsliW4N68JrkFzIqNbxpkldDuEOemMo2oqiui1s8o21lCnAjLBHPJ9vAEJcFfNrPNYxrSEKfpxKS2OtTxViLUHhwrc3o+jnspjugYdKCRfQHXRxIhFnUoaFJrOMtTgcnd5W1eddzSMW8Tn9DURBZXnAz2IR5goYu0FeigooIRejeTAyDfBu777LqVHlSdmE9Q9Xh3Mia4Wh3g8QH6/s6QCMVyGrvZQ0aq
 N6mXYbXx
 ETRrS4wqgnqd5hlIV7QI77CmG3xqq7ZEH/8+FLM7qgVHOMNxa1+ePHbZsiZQO2DBu5Ka1K+fOF6HW4yVZcjwT/vAaIoDNYRqngAc8rJ/LNeO77ROvBwcAaKO4tHLuiXnq7l4ixUhfB78Dh+Lo15SA+wH+lPc424qQBk+lQXVPnwvWC2cSUjf9rXIUo0ACD1TWFXpxlM5J+8tcxOA2o3+js46nY9bJ5i/58s1NPv5OJbCi4GnW7AhCptEfbVz0KOtlU6yLfA9TLxJc0Q6769PiUynnUAZYmsOMqMpVFEe3gzgcJEz2k98nEgbAp3dmBdYXXe+I1Nm9a/qfd7d7pMBWqQPQFsBebADVzw92zLSPwqqi+YYnzYLV6iB/658464gOR+Uox9utd9ODb1D2fSryCdKQwrEhERQxtTaclmMzaeIrna4+3/LkTWjLAgkJKMDnmNfWRd2pfq2kic3/WpFOWAVt4uLcUjUfbErJfMZ1zRX6XmdOhfwlKpBGuhXUaDLZ2Mq4RwGcJZXKxLs1+4pk1MSOsia5eA3LnYe5AvWOiN++N1EGbgznDvwjLikH8UqisLpQ4KG/Pjh9aYhcKPQKAAbb/OfBe/A8tpWIOi5RJcd42hIQfSJOeUHDihLahAr5UY9ALENlVMxvNY+pKgaRtIuza5gBNvLxR8Mhts6Iy1ZgkUCOl3YheGukAL4wJXQvhYb8THJdlTAI0SAkIXt4KG/zEA/o8wYCQS2ie3CMTDL6FCNgtRirQ+1G6oBuxNtTb0xYgLhv+TIT+/S5JGqgtZq2Ro20jwY6EiHYyvp2+hHsbnio4CMo25D7Yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:11:30PM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 14:00, Joshua Hahn wrote:
> > Krush Chavan recently reported that the mm selftests barely cover
> > mm/mempolicy.c. 
> 
> Yes, I like that.

: -)

> I'll wait for detailed review (and will review myself), but this is stuff for 7.6.

Great, thanks! Sorry, I'll be more clear that things are intended for
7.6. Have a great day David!!
Joshua

