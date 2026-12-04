Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7AD1606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+/vrMqy
Received: by kanga.kvack.org (Postfix)
	id AED5D6B05B2; Fri,  4 Dec 2026 17:39:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9DD86B05B3; Fri,  4 Dec 2026 17:39:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98C2F6B05B4; Fri,  4 Dec 2026 17:39:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D03A6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:39:40 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A8823140547
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:39:39 +0000 (UTC)
X-FDA: 85507768878.28.77B49DB
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf30.hostedemail.com (Postfix) with ESMTP id B523080005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:39:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="G+/vrMqy";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796423977;
	b=R7L9ulUTsDLCPFuID8ll7UJfhToKCl1E3Af8n2Jj57LEsUpI1ih1wsqgm2N6ZlYz+XdAOT
	NKr17Us57AmOPZp/FTou5S/8FrLCg8PGtbDDYGZ44tCs1Tpx6KxEBgC9aXL/AqKLNilw//
	cMt7N+1LT5JIjM3cNrGtdn7raIxMCMY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796423977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
	b=3jj68JEvivSCn1kCTKqAIJSE9NJhjVESLGsl0ZbGrsww9tafk7ddb2ygpgitx01mLFq45Y
	YJ/rCr3gFVt9F2c0G/4Kvh+5UKzIJyMR+QJTLRH0EfjlvqhEy6t7Ngn3kt0Lel6WZz4JSz
	i0sOCvoVsxcKshxWmoDQNg1t8Nc/+I0=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="G+/vrMqy";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso1077985f8f.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 14:39:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423976; cv=none;
        d=google.com; s=arc-20260327;
        b=W3fJriKOzaHpQyLC6IJHq4VllOwd1E6ECpJ3b3VhQWQY8Pnj4G0AXStVfLdzlOFaIE
         eoMpmcy1OTiDhw42Tiihzo6J3gMRgOf5BA0YQ/cqOTPx41T3Tf3/AfY8JRjzcLrr/N97
         5NTbBhD06lf+BKqCr/iHORqYT1QXLoGOFOVVRuyU7lb682a0Algz/aJrWpIS1+NYfb/v
         VBNJ23F5KXvdOMOXNCBIKXM/HiOdjIdXSGnIIvQSx7SGvSW/McD6mTmLoPhkpTOX0Bd6
         7aI7Ig0QiofTDB4DR6S+OWRLlXfZTA3J+GQOuxiy0kjbt0Y36e2XFxhA1PkGVqoqWjTp
         4Mjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
        fh=W7w0drWwIvgPrWCpg8O+ggMaEAVs2MXPq++BfFieLwQ=;
        b=Np9CwGBJn1G9kpm7q/onDurakZ9udopN5813JpP7+gRjvgTESNRKxv+7M38/4RLl43
         msrDyQBgbUOQUL0nUVvzNcNmTcUOa8r5oLSbk/+fBT8lyG56x/VYqJPL/zbmxz5F+Z36
         KVU9aP/53Zu58g9uNmUB4EfYqA1yBYwgDSNLPbLcgxzqLOEzREB0RfHIFXVpUR+FBWyD
         3ET6VS91zSaNnBfplOgJFuWhdQEB+7BsGVUoV/ZNw+GSO7jm7fwxO8leb5y3Q9s5RiyA
         p7B/MkPZCQDsvhux47s+YurHsgkTlIfSwjtRA4glxaI2p9OmJmi6ir6OxSlDy6B8gOdf
         CnEw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423976; x=1797028776; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
        b=G+/vrMqyhrH5OCMfcbntfdFHtqd9mTntDVkYcwR2AwlfzCWNukguUoHbVty6tzj4P+
         5DZT7MoNLs6hEUY3+mPy6yJubHou5SZb4jxZjlxdvVswgYl6685ste3w6qbcBUvD5mvg
         nseyp+eemTQziP7A21PGx63MYax+pRCysl7bHG7TbjOMht9IB/UYIQWehfA+ilgFL0YX
         D9NFYjPXw8T0rp5PWH7cai83cZg5NXboKkS3XpzyXY0aBqM1GXlrtKZ5/HTzTAKfygdO
         3/8m9lSVFlxnbgryC9GuwHH7hB2uQpfmDdkXD+Dz26iKm7KcTjp1ovA4GyymrTyYtw/8
         XxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423976; x=1797028776;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
        b=bG1uLV6QoTg2Zq23RSsJEaf8O/5SNy7Xmd4uwYvfSCqhoFkLrGaawZUzC7ZkhZJ6LX
         U4xNLpDO4QXydxf7oVMyL9z2y93/VcFzVkGDJ14//9eQsF9LpDdq/zvKXEg+6aYm3lVl
         isiAF/E6iUX0c+KVS4BE6qnYc1N6TQVdgT7kGKwLhF5bWxR6tD5nVdlotJjDaT60Qkbh
         2Gm3Fk3QPyYLm7SYCojscKD7uNvJ+gMmtwmIdKp8QaI/lrCT/N2l4lD01yN8eBwDnED6
         ZM6mYcjjGiEE3mFsy3glqAjQ09NyanmKphFIgjNWde/f2hHFwcfWWazctxoGsiJ1MKUO
         uM1g==
X-Forwarded-Encrypted: i=1; AL+hErGHovBmX7hHoidJmxUVV9nkUjCBgOo9jgZe9ofWGNn+EnWr7SwXHRvCzyVD1ezlpiicrrgorv6p0g==@kvack.org
X-Gm-Message-State: AB4q+uHt0LaDpPbT7BGpw+THjz8ciX1e8C0icBj94J0CqSH3YAW+jz2d
	VjN9T45aSwOOUM8Qc/dL/2mAesFKQPZwUW8BBQQhp9pszUJwW0XkxDhXl5vJNslzjZgCxfRp9rj
	6sPwtoNg6jLRjA68OkppRJw/EmBP59Mc=
X-Gm-Gg: AZFdTZdY/1cy5847rBUdI5CIk8zPEeU/qxJD6V2/10OY3nCOtZWVm1jU2w4h2XSryKM
	3Xi6iWkpTo4544t+xxirMANM31VXUyuwA3cJiXdxDMxNUW1DjArwKC0GYiRHr/OEO4zvIo9jQMO
	RUI63Z+VOizh1+si9KviQr4H4rM2v+IuITv4xV8KdR8l3/G4qo7+3lMWeW/A+7tS5LHuO9LfaxV
	ACDULN5xHPEFIi9RUKjbFEuQrwe+BdaPykXCtvqPXASAiT8ZnLNopdI8+m+LtfYMDJ7jSZq9MHW
	wccJJAW9HthvRBTCaP3iztO/dvs2fAAiveBCE5E2yPmWAVLHBgdD/t/gQvc6EhOeilAR2vv1ZF4
	NsExKFKV7PTTN6baiZe+wWx+KK496DX3HxExOhrrO9rqLphDhMThieJLyfzm+kAMtl6B2VoeOIp
	FsrbdeO50cEylDUuHF6eaZ+hnatGspIdLKyzxQ5LdL+wDGKsZmJ2r9ixKj2X9OEPRqWwlxww==
X-Received: by 2002:a05:6000:1865:b0:4b7:66fb:b098 with SMTP id
 ffacd0b85a97d-4d1e909a641mr7242514f8f.20.1796423975972; Fri, 04 Dec 2026
 14:39:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204222623.50735-1-daspreetam4@gmail.com>
In-Reply-To: <20261204222623.50735-1-daspreetam4@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 15:39:24 -0700
X-Gm-Features: Aa3M54rOuzx3PCNLEyvbePOjRlzzROeTac-zbdG9mKOE5Jp6kEUavxkONCXjbDQ
Message-ID: <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: j7zezhkgtkiofa6qk8oueci38o79qz9k
X-Rspamd-Queue-Id: B523080005
X-HE-Tag: 1796423977-420322
X-HE-Meta: U2FsdGVkX1/gov60V+YxOcwgNGsEjgryrlRtyFxF/iB4n0my5sUgr9nZ5TSrebs7pmfMGmxQxyGOCa/gOlTb0w9Uyk0f23OWiD4Lq7xeF1luqOyLD2Ef5vorwPUJfskYWgFe32vW+8iNTdv30KNucC9qD2/tRz6qr/ooqr7skMMAUVlwe8dawnpTjzKh3LFqgGg4F1srSEvWtgm1ZQEcEXcHq/D5Q3BYnpQOjTVmAE5lcMKrjQgNK7RTMeUJ303cNrD6uahZNDcA7qyAj6H2zTSyl/aVC36YNtOHN0UlooU+/NLMV2wNPcUbkNEKM6xPYhEP60qPpoc/SaC8hxZdI2SUVxkaZ08imzwkmJa1Y3sMCvMaJveXmc6hlQramyAP9h/KfidVAkOConnmZ+kJ99YXl2a9+Wp1r88gwjH8pY/Laxdae9Xzlt1YARqFiJu8D2qUQWMrIdRQ24If97I6NAzTfYRKrNI8Jw2sBQTRD3aOPuxdt+fXurxjjSF6slOH/Qw0YuFLpWocgAYcHQGLKbSuTvSzVwmEFBnjLlvTuMFxAeHJxQ6EE4bM6pqqt2BlXa9r+3UhzrBYQKumbpFgWCzqaOaG7tt/2ThnoMYIsRCCBziynd7TGHmKST4rcsEUohXW3cpBupwFGVxpAvP1K08cYuAC4N+bhkTHaGTX4Vid26MVlLzmSu9Q3clkNdbUV73dTn8ggSzqo54BYmAXs7Nx2Ts+c0c7eFuRsO5N/y1RAQaJbYe9d/GSpCjWYcCKsDLqUQHKTDBfcRYV9ypAkhqngifBpQatizcHKtdPjhgg9p4RVOM2ecou+y2MtqAolWoPDyerjo9NASHXZj0gyiYVyrKoLv3ytIW8uwXcMT6E2hkmSI9YAkxMfD2eQmiYX7Art4g5kOgithYr7eBryVmiSfHRG7tftL0LbreOmwVajKdnZfg4fn89nKVvhvK4A6mqoS4QM9CGbLtbMAk
 Kcv11cCP
 2oUpPY4efJpEQc9x+aMPIs2qutVjoJ35hPFLz90B6cxz6B17H9DCcEyUW/udL9JFuj97OkhwZzATfiU2gKcI6XjRvoh4a/U27n7BoozVZeE/YE1DR/UiM4eats/Hl4Ul0fFawcqAlViIWIlWKHNjw5APkXHtBG1jZ/BuAGf69fZKCXvg+Y3C9Ui82x3xeTd+PJkhGeiWZlSc7xbPx33dXMW1935sCZ2wLGSHyB2SRS99Jt/P7XCBsH1ks60J2AKMvLce3xeXZU8MUcT1+3qTEuSLh36XcwAI6NZ1GaACeWyEAfDhvOq1d1thn+BvbvpPhCtAyiAewQQzFNKmJFVPojmBeRhNIqmhcIjv3ONnmDTPZKOx6Dugmv5PGYMm9JqDOK2L03KdqJSLnTTQsXAfPVY8buSVKtA37zrr2FIw+rT9/BMdxug8jQqzF1uDVn+2m3nyfsnNddwufp++zGkg6KL8ANOrWMizHJBwy+ekDdHWWSzHBawfVSd7dTDsjunSnIj/+JAKsfksALnMHYCJrZ3KdaBd6BoALq/rCIFw1NXicll/WJj3dZGTca2YrBctZCGbtJpsGhX7540ndWWfKOffcxetpw91aiWgoePo/6HVkDHNqgBRnoWMdVmq9SYA7ddJvmQoj0sjAYFwZYZITWrnWUVloQzALwQof
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 3:26=E2=80=AFPM Preetam Sundar Das <daspreetam4@gmai=
l.com> wrote:
>

Seems a bit terse? Why is this test case interesting? What's the
intended effect/output?

