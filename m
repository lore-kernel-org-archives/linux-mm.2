Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2543E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGuw8NZh
Received: by kanga.kvack.org (Postfix)
	id 41C3C6B05D6; Mon, 14 Dec 2026 13:29:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F3CE6B05D7; Mon, 14 Dec 2026 13:29:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30A0A6B05D8; Mon, 14 Dec 2026 13:29:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B9D4F6B05D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:29:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 58A0912042D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:29:06 +0000 (UTC)
X-FDA: 85543425492.20.E0C58FA
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7488940006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:29:04 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bGuw8NZh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272944;
	b=I+3Zm1NM5zkjrpabo3dT7K0a4Dgt5QSC7rl7DcDVWoDIaq/RlBhLoGu5IGNceC+FUnFD9l
	hd/9y3oZY+JH+ajVBijhSBzQrZJtK1IylSxzgY6uYhB67yR6b1Cp2kkt90/MDxxvwsZbNT
	sF5bqNjUFbRYofyvjO5MJORd8MA2mb4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
	b=Gu2/MeHdCmrtNACSRQhMrKVDIl6gQy55JslX1bQc2OtD14IzjEhmTPg9k8mVchScfUoM9C
	HJDlgdBUyEyWklmFKXpV0CnP7rJkqbqOZVxoOYNuB+U1Z9OaECcTgfuyHTsrVojccwYuuh
	ATfYF0c6iEPDPIoyStn+k/UXmcxycyc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bGuw8NZh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.136 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so13031855ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272943; x=1797877743; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=bGuw8NZh/TmFM+hCOGBxkJATJU/tgRkd3iz+2hXY3SDXAzkNgjicWFeVWw4ne3/RNH
         fm2HGEKbG4sMcpENEyw3IJMlkyaCG+ZiOTg3m6IGPVHuYBAMG8Wi0mcf+KTpNFEnL/gK
         3vuGdKrArsmO+SmF+o9810YzEeOjl+J48NZWa9Zj6UGU+Bls6wnFkv7dCd1nHx18nw+y
         oExJz9Mk52ZQc2YGTMabrYYdscwUfh1KWEWMhALBscDPeU0chv/sqAnRCuwhkFraCRwU
         8zocVGZG0/MrOqbdza+5tGlShz0BqyVVEMv23x0C6R8xx04KXjA8NPkd8NTspAiI3vuR
         qvyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272943; x=1797877743;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=C/etjrF2cm6c/6sb7w7RxkxluLjBmlHqDN/f2o39gOQGPSUj4Imh1ppbXgs0PeJ//q
         iv5Sd6XRkQDGfFb0NuAxG96iAb2ETsN21gY5hHF08RF/P7c/B2p/WIzZT91vrALvCCuA
         KMgK0vVmedXARfFIYlbLEBcTxutpmg8UkR/N1Hkk/CAmr6lQnHFZJLCebl20jw/pbCZt
         fjkONw2Y7VNQIObvK4tjGxfV3j+sV9CscrPeBzdjyklSFW8voDMjaAw2TQcI1eisGrlJ
         b0+hq5ihhSP9QjU/A54u5VKsCU7fgg6ruOPvUcEp2GLHdOuU8DXdukAQ440YhJp2/MdI
         Ercw==
X-Forwarded-Encrypted: i=1; AL+hErH92Cbjc7qc5FeBmymC1dHCjQaz6lkofWHY1wkVovgm9h+vdvhTLxbTGDTmkIW5JEYghlAKu0/+4A==@kvack.org
X-Gm-Message-State: APuU4Z/hZUbfQJQzn9i1ut7E5zjwoTq3+vZjkiX2IrPyonXWDcKwNR+i
	ExmC7pfs/mdJH0AZeaAsviiQYpEJCKTXIq1kNTqS3QvfMEGsxdZxmQWl
X-Gm-Gg: AZFdTZcCvA5H3HxSwWWVjCs+S2oSOY1ZpNJEHuTOmzCt6L7VaXcTrEO/23IzJl+IJUS
	Aa3dp/7WffirTytYJQP7zvXb3e1NnxB2bWIfmAgifuNyJH+qz8TRT8hMq59TR+PjdxVwZY3a5lV
	C1u+WvHd8N/xk+OaBwi8TgNlds3A1NKvZzlg7+UOLqifUfMVD9kPplqaoUKjzip9nr1SWt6jePU
	pTSTGDvzmTLi+36CaEruUhaPrURlAuhl60sSDiI5YAyJd9Ypcw/jg1WlaU0+N3ePgAbbYB+BoC2
	mkKh8VAIZ7ZrBeOZ3H+1uEL33DAVwGIbzIrCS5fH4MjrbiNzWQcR8ILRY7yL5fIoi49Zqkag2Vw
	8riitRQQCRJ8chy5BGPQZ7ofFd+XDcarF7W8ss7ix9lJaWU31la28A8c1gDHiftCN5tylWD3+tW
	TYduigzrGowfR49gHKAoR1VypPbIEPubCwiZkypqRGkyPZ68KaOP9MPCM08HqbyUC2Y9bkxofC3
	LsRL4MgHFSclgg5CKm1HxHIuTtii1c4PSUMOnBdV/RIjpXxTqyUg5e1GteqWFqcMa2JVI3pEsiP
	O1ybueDEsU52VAULkj3FS6SxN7ukUjcuBfR7qzhksJS6V9lEb35aPigQyEHx0Nu4czDdselyRGU
	Msb7w5pzuAIVBdR3Uzg+QLXUilrwiqOlUYeec0ozcVXwfvvH02tIz6bUSui6fgg==
X-Received: by 2002:a05:6a20:3d0e:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42342219548mr6497547637.60.1797272943142;
        Mon, 14 Dec 2026 10:29:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:29:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157154.129.11956166063088750168.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-5-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 7488940006
X-Stat-Signature: 3w41ns6x17xkguoczenftjdebnrp88a9
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797272944-128420
X-HE-Meta: U2FsdGVkX1/2mKBv02IWLBXCvIL5f2oKhtC/JGq0JRNGS6DeaYbrHdone8+PGBotwnGONZjCfNBiS0n22qX3wf3LsaerDpsv/ybqoTLFoGcOOOA0r+7TmvPVPd2E0s2Ppuh3AzXX6k+L0uf25aBiYtzICCNJIfPwdMClMKVMeKr7a6LEFo8avOnw2b1uuncDloV1Y05hbDQSEF/n3yuedSz0aodCvOwTE2i0ylyWIJJCsSevUfwA3idQ3MGorAnkVakvzjloALpJw8s7ch+tLqeWWeQUsF2admz2LhZYGt/JqkZHPs0Nxo499nw63OhKlpm8NXUSFwp8PMljp2fmS5YEckiAmhz9oTj7AZkZ3y3r8MvQJBO1CA+/b+nG/sClT2p/7h0IO/AGZbcCjEogMjbWJ4mdES78qVPjz/dXNtYo9h9su+Bqi/6x8F/MtsUvDBxpDHIeiocUg+wxA/oc21f/mGXxcWad2Y5NGLwc3WgwNX4zpgnqTjsbr+X5PSMn/k3PdGf8FcPjFzpO0LcXBDNLMxo/n11YERVVovy5DyskZCc0sAorinsu0ZdrXFFm8/yVsUAKLeogYoB4FBM7sDUI8kZGlAxgor7pxcyzY6K31MZzYLLNJJeqWtd5nZ42mhFWmdBcPjDnLl0rQ6FDPqqdXuYgJxyLpVVkh2e6TMff0ITHu/ho29zHlEdDK6I9+Uz9Jded/iISIDkT6OhjX9kJP4oaYb9sbbyK2v48Kp+BITQuShfgws77k6UKNWREKLwRdfo/EEa5tm9DmA8oRQj+q4hxRixZUoUehfE/ZiqGfMMm5yoJHaNicZD3arnpoCWvcgvU221wHlkSeVsHIHYrwsIBCcD7v1RYGXeWummyGM06tsgiZYm8fYiWhq0gXUrhZrNfZOVmqlYSpw+V9L/kfzvPMNWHpjim7ElVUfOcNA6r4Fdpi8lsS1/yG3GGuaxfItUMB6c99BEfuYk
 A2jsNRQu
 ZXLvTfytJ77VM+A/L5qhOcpvF/Q+WX/KTE/Kf+2pmEoRBDe0z7NwoeFhJxYvC+2qnpbNh/FE9aAXU55BPTv6ZgoFcFqdSPhfVlpOY2FjiOyF0+4gwqAs5jqLd4SWcXAO/3a9zvTLSqhNGsqnyiORnSEXzBV76YSDAFE4Y9oOLCQsanSdjTeki33g2OSyz9vEdaiGmYcXB4ak5quGGV7MFUlOaVcENGqiVUIvYVlseVp/KsxXl0ZOCGbfYywTC4aolMDQwzf2s6cohxjKJ6i2Mmc9o411FmeLz2zwPMKe9AHI0x7lOEIYhqz8rXxjMIa5JsOmRCe70/XGx252CdmIkilA/sItl+aCXxxb8rAvBgsZCbqpghe/dbPhm3ew8pBbGRrZEN0x7T3Z3ntHAcU2qCn6HQ88iU+LIGE7lP2vpByaPOn7C8Fj8H7V3+h1HelBrt87sVrMF/Np/yBURuAat6tFl0V/ptyhcgSmCzCYO7PIWlY6T1sj/bBQjyIts9QJ7M1eXtriUJp8THAXtOWIWhnm8Z3ffRK99veYXKrjctN2T2iIyP1gwQ/a4JgvyKaSybn8lYK4HnJz6xaFC58RgnGZg3Tgn7v+BGG9eX/Zh6ajjZcOlU2QaIyzRDmsAhFOrFOvH61oAKzO3yuJ/KMRwvbQ9BkqmgnyS57qHxLi7TNvbd92REdsERy65VGrraCD0CTnWWkxECYZsRSg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:48 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

