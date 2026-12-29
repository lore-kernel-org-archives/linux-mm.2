Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53ABD606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 11:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkCag1jR
Received: by kanga.kvack.org (Postfix)
	id 6F3D76B05B3; Tue, 29 Dec 2026 06:57:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67DD06B05B4; Tue, 29 Dec 2026 06:57:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 544996B05B5; Tue, 29 Dec 2026 06:57:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DCDDF6B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:57:14 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 42CF71408EA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:57:14 +0000 (UTC)
X-FDA: 85596869988.28.5EC353E
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6C56CC001B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:57:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zkCag1jR;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798545432;
	b=ewQdTyaJe+AgLCFNKt7fru+714cMTp3kWVKLZrXAjrUiNFIKWAEea1OQipbQnQGEAaeFcq
	1iCBZIvtmVkk2NaTrKqAmDXl3BsGRiuTXKj/yfp90xnVQfdPaiz66oentaYAAjgFjfceBK
	A0j2V+zsI4f83efNtYrzKgq0F6PUkao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798545432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sam7d+k8rpJY2Qm1AhsXSj3kme/a4fRJzQG3GVuKeTs=;
	b=yPXAUrIZBdr5xzRogzmq7UDJsid3ldPsHbdM8MsJCzyTVjK/oRWlErKceXc1QaGEjyDzlC
	y5Y3pfpbxdbaSDj664bRHyUEUk7JCOxpYsQDdyFvUqWGJEXwY8ZIWKiSVDNFVIfca2FV0Y
	IR7q5AIwPOj8KA5nM1DeQrAwPasZnf4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zkCag1jR;
	spf=pass (imf10.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b586179dso3425489a12.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545431; x=1799150231; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sam7d+k8rpJY2Qm1AhsXSj3kme/a4fRJzQG3GVuKeTs=;
        b=zkCag1jRU7E1oMrcpPMIscMR8bRU4+EYq3nKU3OIuWUz2beLneKEScPINLPOoiUqsm
         4eJ9jKuHd6+f5tDVNdI59i2MnDLmDFueD14oAxVnv6Ghv3D4G2jLDzkXbbIQ2jazsGbZ
         Cz0f9jSnkKsQdNWkjzk11Fq2074iBbERqVbXwqxcI2TtAgVLNZ1TXdxTzCOzLMiC30Vx
         qzBkpWRUL78RxeO+Ko+KJQCfHDxQn3oopvwB2tgKUHXZ3sy8lZTgzl0i75mwHqX2qk7x
         HjY62VjOoqLvBpF9I/oHty0KHlSkvyxwJQyBMQEsLgIqwP9HzZSdc7R5lgJ+ndXmM+4m
         URCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545431; x=1799150231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sam7d+k8rpJY2Qm1AhsXSj3kme/a4fRJzQG3GVuKeTs=;
        b=udF2hFIvGkaVncBMZ51fvCZeDCEkrwjCyuCxfVFCQI+l830yRW/ZFJxnnrSeRPIcsP
         50eE+nOCla2+8cfFyiloKmbAU4cHGTcNupxdzUadn2jpVWxap0h1fH/b3Y9qoQ3Z8EYz
         VGIxwkFUElSMfjair9pA999/aSPmc8xZy2HpcDZ/+ocW1td7FlrSIgqvaoelPLpk26p/
         n7Nrd5lYt1tn6GFRGWRDJvRboQunMMx2IUpOMVQLZXUvWZiv+Tkz9VXOHwwJZMGCjxAF
         ie42EOQ0Hmdu5pYHs7fi82ucS2mMdVcEyPXmdBQcewjCwB4XwmxmZunVKA1leK0pb4vQ
         aVNQ==
X-Forwarded-Encrypted: i=1; AL+hErEHuBuLbosA4gc/nsLDM3oRpuebHQDykV+/5qjEmbX4OdhiQ0NEtDpQBrRCA3vmfZi1vZpW6ogbNA==@kvack.org
X-Gm-Message-State: AB4q+uF6n5yWi+zLBcs8RjFAUBySSZiGG02mdMOYmCQnvkSAhvdTVFgH
	uF69CDYIRXKCN6QPpjMg+Ay99MvhzXz+3cQdXQoG/FrHVsOKQ1mjieoZ
X-Gm-Gg: AZFdTZcz2HkP0fMtYLg4O06vIiUbLtUJ/M1B6yfJOfETPfVrp1Kf/iaZ989Atc0URUG
	RvJRzh8ZaS+g147LICyY0S1tfKmu0AJvHKIktM/ovV6KLRg9n+0KGrg3gAF/+Re5Nk8aoS7PWJX
	cVfUOXfx44GRnWmIoDAy9B8QqyxMXXQVcBAe4aXFI+Rqu2eW11N+Kx9SsnMIPjmW0bVK32jTQEv
	Qde8bmZhisyO131Z8TPfObnPUJcDArk7a0n6DdDBRmTsbtNtGiIv+1R45DXQXOFx4BFeuzSuyKt
	Cj4SrO8J4tiVKy0J0LYoibaR9E2X58n6IEjQwSr3R2UiQT031JZ42P/WeNGmEnp06nE2GXZclFL
	Llp3TXWnaDrj9etOZW8XAIuy9Vn2nA6LUpJfx1Qg2LheDpRgYoFGgIE8RWbV6c1pjVesO9zFcTr
	OfRB9FJ5vcRzWnM3TYnOwImbmKJ+qsS2GHNRrJQCcaJZEOc/z5L0vrRXFgdJL4NSpmHMcQurE+F
	PmjU6V6byLxB3J3bdOHfr61kbjHBKixuLj7Bw/f9SmEwJ4vWITC1Ha6PzqJRi1NFvF1AXd71sQd
	jg24NaXLsSwKb2scaMH3NHJu8SUAsiad5+3NCpQQso++ozIkjpbz2aYCcXfGjbfG2c625bZx5xX
	+5/aSqCsFC/ZtVJj+0P7JO2Ec7Pu2y+7B002iMJzJOgYfac0LYBTftV9rgg+LjE2krwVvj6FLzJ
	EkGdETcblCIprMzAyYYkUYtwCp0kPpVbVXADA=
X-Received: by 2002:a17:90b:3b8f:b0:3bb:709e:dced with SMTP id 98e67ed59e1d1-3bbada48f52mr14044947a91.38.1798545430896;
        Tue, 29 Dec 2026 03:57:10 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm21887092a12.30.2026.12.29.03.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:57:10 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	chris@chrisdown.name
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Tue, 29 Dec 2026 19:57:02 +0800
Message-ID: <20261229115703.295309-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com> <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6C56CC001B
X-Rspam-User:
X-Stat-Signature: cizadgkwykz86dj61g4ng7cojm57rjm6
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798545432-708886
X-HE-Meta: U2FsdGVkX1/C1wkuXm+SvWWuAA1izI68WHFiYIyzXlIEX6YqYSZQpDvBVOMUKJHeiIhDdYdyuT5FFCYrq+UJe8kp/z2JeMfcIg6+YpY+H2QkpOamVS9FotAE3zDszRoB1JhWrdclAFqYymPuAPFnQ9AxRBKsxq/N1c2/Q+WzYQZNJDQW5xX1COSj3a3VgHlt8/kjrR5hoPH/F93MESLnNU6tDBTLrMDmlOLF7G3M4MTvkVbDEuzFjHGNEqmTRRL123PFBfnYp5XC8gcElpcu1Pbk1spd5tYISId4G0GAYSWY7ntT5PSaFDzgKqUnlJ+uArWkiI22/ykhs0drwo7Hpvyw0vMkF1/cijbBgCQ8RjLRueyVBRqPIXc2w1A1MCcuExyLhRcA+F7tlV3pp/s29xszDAc3+VDBPzBv+MT5bUidRyh+Cmg6rRGeu/AfhjtAd/5cmAr5bSo3AvFuXTUzOlrxVmrvrwwLVamzq18ERtGolFDBUbo+IaCqLeMLBOk7qZA2ysL+G8RSeCSKYG88klmqJO+MpvG16/rJg0dk31dgvFNGciSp6PYscPXvg/MC26Q0rNoyp+B2NjopfWO4kZVdRwQO9O0s6KgYlXiKJCVzAlk90fNdNsejDGDvhTgxRQZ95itVNH3Fsc4cQcIPUlhxnMG2lpfMzo/xIvCJd2xvKI4M5K/0gaIPQdQ0BL4F7tvfuBZjur7MUExyvfkOmdTEtqRPkpbMFKst9urLl6Ndm1HVhgTUX7rvYZ3B5nfkzUxYe7cn39X3yKPVBNwPy2icq+uRat4vBh4VAwC96nWtHDZAO8nOMLf71mzRs8n2wZUEATBCoMdY8I5sM2tD76Ph9kbVlX9uHvXyo8Bb80gu3v/21t6MrT1qY/L41uZAvrC56up+UMK4JoN1LMfjSDv6qrTztZ52rR0avdGU1OKSSR1RHdhFNAo5An+yyOkhTin8UaISnAJl/mIoe+z
 6RsTCngZ
 WS6WtA5WujPdwDgFbrGh/jPoeJSyuBA+hdzXsa5Q+Iu7OaS+EsFPOjFlk1YBkOd9ZeHYD/pg9wxhF6cahrYAqlnzEGHwK49U4YSzsWpZxCo74y9YfSFDNgu8Pw7h2slrWo4+8zsdMi/0ZdP1jdY44eS3w9Jsyn+WQGAhgxRkHo2SjRzEH2GXC4VKzinGrCoVMqSaQET2QTV/LlZrHo2c3iq3PbNaBmzceUn1Ra3JQUeBEG6+/KwuMD8rvgwk/P22FBQHxLrdxatuVMizRwLS6EKh+yqpknTawRB3YUurMh6uot6Da3wQjlcKkpCursspnzSa15RFKlJK92gIcEizBE/1hPeXIQkRWKNurUpbHbsmH+fNWtDFk5RrysVruoqKeLPtE4dIicvi2JP8msl8/N+nh+MnfuL/bjQa/2LnhZjWDHetCT/CiHDrHVMRaXbwsbjsY48FjJNaOWg2He5QctfI1ZCCX3dhylBIIBygqU4X4k/hz0gEQxgbG22fGNszB41smhmrd3RucF2GwvkZCtXzHyhdR85XvBcZ7GypvPCr4RhBn4oNipFbE1nyVyEo9Rm4ijULUDeAGBDBcSY4ra0xQ77/621EG1MJf43OYWFYmxCByk92tVcp8h4MX72W+XgCYnMDIxQjSTuCz4ASV62dj0YwBafMebckPD9NdJkM7c1g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry, hi Chris,

On Mon, 28 Dec 2026, Barry Song wrote:
> Chris also pointed out this race. I wonder if this addresses the
> remaining issue he reported in [1]. Adding Chris to the discussion.

It stops the OOM he saw, but it leaves a small gap, and Barry's idea from
the other thread does better.

I rebuilt Chris's test: a KVM guest with 8 GB and 4 vCPUs, one reader per
vCPU in a cgroup with memory.low=max, and only his patch 2 applied. 21 boots
of about a minute for each of these:

                                  boots with OOM   reclaims with no progress
  nothing else                      16 of 21       9001 of 5.2 million
  my patch 3                         0 of 21        406 of 5.6 million
  also walk the young generation     0 of 21          0 of 5.2 million
  my patch 3 and the young one       0 of 21          1 of 5.2 million
  Chris's patch 1 (shrink_all())     0 of 21          7 of 6.0 million

"Also walk the young generation" is Barry's suggestion as I understood it:
if walking the old memcg generation reclaims nothing, shrink_many() walks the
young one as well, without taking memcg_lru.lock. Chris, you wrote that you
still saw reclaims that returned 0 with that. I didn't here, so maybe I did
it differently, or my test is too easy.

My patch only waits if the walk found no memcg at all. If it finds some empty
ones and misses the one that is being moved, it doesn't help. I'd rather
change patch 3 to what Barry suggested than keep it as it is. Would that be
OK with both of you? As far as I can tell, shrink_all() isn't needed for this
failure then, but I only looked at the OOM and not at memory.low itself.

Matthias

