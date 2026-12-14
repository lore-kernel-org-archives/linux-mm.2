Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D182606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz1GQ2yn
Received: by kanga.kvack.org (Postfix)
	id E74656B05BA; Mon, 14 Dec 2026 13:25:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4C266B05BB; Mon, 14 Dec 2026 13:25:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3B9D6B05BC; Mon, 14 Dec 2026 13:25:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B4F3A6B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:25:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5630DA04C6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:41 +0000 (UTC)
X-FDA: 85543416882.14.1AEA831
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7238B1A0012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:39 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Iz1GQ2yn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272739;
	b=mQ0JU7wCZXlP3sGL/fg9PN+psGz39os28+71brepJXcvrWyVsfNSWJ7WB/syJmlWI6e7nN
	s/nszRZmmNNpbdb/LcjP0btAXO8aufhtoisiMJLVGfSCvn8KOAXLfyJAumtRb8XLDj0wYP
	G0NHvlNPtVxNba88jTk/eKwXeiDTtcw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
	b=DkECQlN1Anjl9NMQ37ED7kfKAMXvhAQYFk6N0qUxQSU5EXPNnj4tPBL2CLbszyVOeYa11o
	Xixh3P5s5MSQDqIewmEQbv3xyKA7fMRdgR63f+N3RSocjPv5u0PGtHgcNJzbvGQQmaRz5n
	kUKdLy5XGzqrskGzBuJSjOOMvrJY9po=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Iz1GQ2yn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so15122045ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272738; x=1797877538; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
        b=Iz1GQ2ynF/ZCzCmhT5ZhPlFtfzik3qRZWlcJaoZUGaFbPYB9v82Gi/LTkad8FaVyGR
         xpsG0NSnlYkQST+PDuGWmZPjyaw4UPdgxGUVwQjKaCJdUt9Zdxzfi8RoiGLV52fX5hiY
         dhN+oQcCR123jNY/s/2dWbIaex2mkJvaOKEL2OS0HwpRK2/ADEYWwFhzTykTu1wdWqZR
         rGXvTZe2Q+79qoDq8stV/6JWg9A1UzCPJtNX4uT5SMPjBvIPGFp2g4V2hrm06hW+I4/5
         B1WZwLfvzQPEX8CY+0Kcjpe+f//GoIosNSUn7S77FH689OZ1kKd6Y9ygTb44JvXBzYpl
         canQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272738; x=1797877538;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ts44MILiDXc6VjfuYyU64zXDNNcF1qTn3Fr94xAkjMk=;
        b=0eluT9B+e2OSSDZi8navHvMaIEYCNtVO7oepqL6AWvUU5r2o+AJsKOdBJW8f8rVMnG
         1hpWrDjzo9SwKPThmVmgu0efuryt/sOwet1hPzvdnUS19MiL3V1v+AXUm89QKwixCegu
         f2Ihf8nrsn2UMZVydkdTmAYKL5ZGPRMEnfix3PidyRKtbsipLT6i2PWf21bQFco8zfbn
         WPhZjlI9mb7VUbDnPM4O+oRiJ6QEKs6k7CDTmYT9PayWpKexS1Pw+6TaQCD6aCezoeYM
         MPg/UYKwRWpKBPBAcX7gMidB5e4L9fWNi6e8nA5nuEvmb+PW70jWv6VxuR14jT6/zsgm
         up0A==
X-Forwarded-Encrypted: i=1; AL+hErFLFnnFW2pcmeXP0Xn42KEFZOH1wi7g4r1Eo1eTrvCyv5tSJdVXPN9h1nmv7Cj24k/eevqWHGQG0Q==@kvack.org
X-Gm-Message-State: APuU4Z/b413FvNpM0F1Zhon7S1FerP680YHguJ28gFyOqO7nfbmY4y/8
	NrxRgKNIRozMCpETQaJnPakiZXje0xs84F8tGfYzbD/ubMB1uc3gilLL
X-Gm-Gg: AZFdTZeleDKmYohA7UuFQ9pIdODhllQWvkK8jfFXrx1Sv6+8Sdyer0CS08xJI7ORZhd
	nIx+w3FsMII+1X2PjfcNP814UK7f7xa7GL6dQ/RxuwXHKIRm7jFH4Mghgt7D8ehs4CVXXrrWO1v
	M/ku7y8vU1CjEv5VXo/NU/7386vmU8V7d0F5sle9/FmQwyAy7ldq5EQWfxSShvA9KE8Jh7mwl7C
	Weg3PQyGJffwoLX01s//p+KF9MXg/Zef06CiWpopt336RK2SP8AjT4Jr7Ka7U0vbAgNhvuk06zm
	HK1Pg9v65Qe4C/z+pVeNAF2kUi7idUDFGlIOlan9aTtLW+U7Vb47grl37/c0yru+PbPDAQYmLqf
	A2K4uI9Y+KBv1yIa1es2P4ViYfMGuaCdpgLMabpN3mUnOC3C2EFZuWnRBKWp1Iqx0pZatc+vFXt
	y5VFo/tCZSgyOSrE858rxMnCUqhpfv2hZR4Z5ga0bikxRgdrY31TRWKr1v+snj8aP8y9XvAijxK
	F0B11S14MAxwWriGXC6xo0GHrUabyaLoEAwJdaCEJi80VmAW9NolNgiRnh6C2KAzxvao85E7Y0a
	ZGWO50mzWQzuRE2GxFwlCq2gxA8i9XmG5BAZdjSebthixX4NkBb0X2h6K3jbCdVhOPTOFcKFObv
	933hY8XRIvL1mqGx6X1eaUulZjgt1gqtVmjsJguqV8I+S/gpbnOX9vSs/vtR/60AOHEyPgxJIsD
	tvb6U63w8=
X-Received: by 2002:a05:6a20:7f83:b0:3fb:3d85:ef60 with SMTP id adf61e73a8af0-4234201a43bmr6215058637.60.1797272738228;
        Mon, 14 Dec 2026 10:25:38 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/5] mm/damon/core: fix 32-bit overflow in age
 conversion
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156699.69.16769554553317040833.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-2-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-2-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Stat-Signature: 3as7fb76m193hypyh88zy1ojyos9dnbr
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7238B1A0012
X-HE-Tag: 1797272739-469655
X-HE-Meta: U2FsdGVkX19QBGAUxxHX+WJINy+nCyQhUiSjJeadGqH5eFlOa/mtigisn2cOfB2khEgCXoNgxBuEolOZrX6tZsiM0yKyXPhIPdhYJeGrNWmcUuwYwQvYeeGY6f1J4wf1rEEOveLUZ5LtraAJDBOK5vHIbTog/dmu8AS+d55BNmO1LfBIM5ptlT25oL1m4NBijmVNBVV7/E0fiDBYvLgXhD2qXaSUOGix71uVz6Kro/lPMa/M5ximOJKxXONU4u7BfprQSxhVRwFDK5LvGaWct4r5NdzBF2A0c76gWFMuEmzLfBjjwmYzyf8EgygzaE93m3YinwjbBRIizRwgkTh5Resd4iDTLOGzlJp9RHjlLUap3HzsTpp1LZ4w2c9onc62EakC12P9u1wzgbjkJMRda/jAzdtD3XXepWGbu/85clDsWM5xhyizIdoMBU0Ha5IbrPo29NpwsYdlVPB5nw6LMzoO1htvql5PNLZ6LUeV75eMbnCBkiX/BJKj/to6hwsP2nhSci60Cs5J90NtgbvG6n5Ru07Snut5Yn1LC8oS1QRzQvdzlBEWc9ep700Z0joiTQmioM9o/G/YNHqh843ySpxtHlVsRTizasM1konP548W17b23i1NqLAL6UXrcC5WNmT22nsTaSuxlYUE6ugRuv9V3fxxfjz94lwSV53/F7ZB9nQXm1hzm0t8QTEdvldpTUFuaza7FLeKlKBznlPE6FEMFOy2dMqKvcqrOXMgN69qAIWwl0oyz+2pu/F2YeEOnYNoIYCa83ysNVuTRc1J2MDtVLfe40ObNOJ9xq5gGJF6UyI6Wlr+s6bPX/VEbNahQyNp63Ts0/8YtPEWUdE0qXx9Yr21esvLjRzeekZ1c1txDi1DzNjX7A6KewYPaoFml7dFwqbGEy2GKOHiYLg3amDbYCewlFFrZAopeecUkWjUWlx/f7z+L0GdYuIXFCbpD+FrDPVNJ1SI2vkBGyV
 kuupcFdl
 mmrRNRv+XSwXhb01nG8CGCWFim/aTfOHIfCg7MZHBNEBpjBSC1O7/K4KVOpUDXtR9a9YzWPp5fCT2zfxByUkC3hfviKl96T+FeD1ezicV2FCMmzOoY1RnJrY2Tp6gQF4EmcfCBKlOlWvQbOuS6Vo0gNrOjBxe+smrNpIME8cbfgTAq7T8p2IDyW8xAJcGWI24M35WdBXy/s3oXPbcUx2xMGKuubAQaZCT/99Tx5CvdNmSlLvG47Z6M331Ue3E6Vp6Ytc+NR/zyklpVy1qxAugaDc+vm69IcmOPcgKnfDSsUJza4ncwF/OpkIa5Rt8ZkYVeoFfkQOqDcstJtUBJOYBgHwqqNqaZNt+aWK2bX3dxw6Px64o5vOkLPZZuKByWwKgwMaKMyOc+cFJ2ygX2SQEXIHfGjBIUg4R9xOzQj8Nbvz3NZkXjCIGBqXltCYsNNJGqnePSi1fKGupLkB50GuPdnWWfsK5xaxh1GxvgIpPSJoWP1uzYzRK0bmMI7PEfCRAryrh6FotuekpNpCQqE/qYfEsnZUw1/pImk9HNBn+pSYAIkTre9LizggSTMF9WC15KOZHLqWqLvssb19e9OhSyhZLLEvhrvEQuhQ9bbT8tmoj2HVFsMjZBYabapjTY4DN4gaDpCUm1B/2KXXN3wTCDBlpBtiu8JZk+FNr9+h5aipBora0puQRcIswo1Q0XiRBGTGXn3Bv7YI3piKJar1uCUlZleUcAnBH/CNQ1y/+Mccqup8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:39 +0800 liujinlong176@163.com wrote:

> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

