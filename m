Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D79A4606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qSMjBV38
Received: by kanga.kvack.org (Postfix)
	id 9B47A6B05B1; Tue, 15 Dec 2026 14:54:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 965F76B05B2; Tue, 15 Dec 2026 14:54:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 853806B05B6; Tue, 15 Dec 2026 14:54:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5DB2C6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:54:36 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E244A1C41CA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:54:35 +0000 (UTC)
X-FDA: 85547269710.12.492C236
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	by imf08.hostedemail.com (Postfix) with ESMTP id E8D4B160013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:54:33 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=qSMjBV38;
	spf=pass (imf08.hostedemail.com: domain of dmatlack@google.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797364474;
	b=w0GR79NVFTmdd9dJCphm4cxtTv0APzcQJpPpPOSKby4TodeHXjqfG38M4bIlt9suOkJBPO
	/lQVqwnh/nMzIuVo2KRKw3zjjD2Ftc1V7zFYQxEDNUbCbhgdwszxIBHjypYYBVjvdpJq85
	24F0b/VZ5ycXMK1VXRscCOdsxTQ2nOw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797364474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
	b=0MHUFmDdDZcUR18Ib9QcygYtJRrwPZAUF9/519UwPMut6mSE9eFLqHdeNzuu2gkwFj+7d7
	l6etGmLdPy8fd/g4BR6XU3ioUKeq7Z+Kho7VP9uGheM6TI5ivpPU5V/7h3kYmymXHt3W2p
	XQbl91nALLyGJDS9TTcDOGpHMpRKLeY=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=qSMjBV38;
	spf=pass (imf08.hostedemail.com: domain of dmatlack@google.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566eb60272so38667666b.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:54:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364472; cv=none;
        d=google.com; s=arc-20260327;
        b=MAmPtzBI62TaJQDGuMZ4wRyeKbqxTjgbOZvCS0rnZJSA6qwCa+JdC39g2mXpCb9Pga
         iIVjO7pMFXB1VriXbq/qFosKQy3SqEjnMp6sST6L4qARpckZuRjuUZMO1nmHa50CK1U0
         3mWn4xRl3+o68i8wDp7H9F0CLx5Lc5/iGhFwIIc9I7JvApaBodiw+P7EjBAWb0/8BdhL
         GiNFWG2NmLWhYvzMF314cZDTnkJa446aLAYLCKkttG5YvcHxQVHpH/ffXpOJmOI/51t9
         u6yMT14UkeakJBDbvj6JaijSUiq63hTV73Og4F97zUkwUHeprT4aIRDX6mNmFQRWkPMn
         VGyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        fh=XFsn7fQMhYCp7/vc8gbZlqNKoIsZvqvCHnQmWoQNOlw=;
        b=f1k1mDcm/TMvhrEgyx7tT8lhueZOJFTnC1LOs4T4lNjU8NHEMPrrDNRGGwBfCrE6NF
         nGf/K2PsijoJL+GYv0hS/rdrMKor7PsXCzgo4CtTU65iHLqdy5vgHo+QdTp+JbyIu8U1
         /htUwacb7+y72lUz9timpuIYIwtrV+qixWqGsEDYVJ+IfKuJtV3NSPJm2XJyxoQDQBN5
         XGuFArSP5yCsBcqelUg0MRp3RLW1pErGQjgL7BjZYzsA3qa33VDsYpBizuPH6EXWzBYp
         zY5Pe8jG3iCjSKg+qiIOie9g96/Y3D72OaACBEbsKpcEtZ27g5liQSwcTvtzSHrSMbzn
         DKhw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364472; x=1797969272; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=qSMjBV38mmFsLalMoZIYrGKZr42Jzb3DLoNKZIxWCMcMsi3FMTvA7TmEqAJXtGS+m5
         z69Aj0aIYg6xOUGM81aNdrWCg4Da2wuhHNu04JOf8SbOTrJ0TZpVHMc9VXxqyasFQZTz
         fEWIkixTkwwjqJOJiH70+o8Lq/zFqfKe05WJFD0N5A1lT+rWA1Yc6EwVr+u8ZEaDM7Dm
         HBa0n4DiBZLlPWvMD2xzfiyDDi2oGSH8SlTO/ZRnPwx3S6O7Hec5QoXkwJ6vf26YNW49
         thiujnLfDIYv4xFEpycMEv4g1tLvxuS2cC3yQpTxURPOBkp8OOY70ExTiWPiqWXqnpQp
         L8gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364472; x=1797969272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wjga3v9Maog/nIf1GKTCDIUZw5s8DyRsnoQPI1UZbkE=;
        b=LVZ8QQnVYw68cFXlCBxZG0OMHQrPYLVOtvjknJjkIjYx/KhIjy3HonvFYiRnXcPt2A
         jd5HLj4JfGEtQw9OyhsSTbC7LWm7af89gugnVHWN6P7B182iacuRn7yQNYEJSatuHreY
         IhAzc94H80PwT4NfA9V7ECYGOcEWaAUTwnUmZrm0ZafvC6VSFkzrtXlso8CJCqYhWdyF
         S8m36PGWPG2fc/YZeaoCgUftw5YTNzgP3BpIGly8BkWrvWPi23/3/tmzqFAGXi9csieP
         o0WT8anFN20OZ6IWjV+o3dfvItcYnz/3g8akVnqyM3kdy8SiEA8qxMfaPaySdXT8ThJh
         j+9w==
X-Forwarded-Encrypted: i=1; AL+hErHqQCmnGz01nJcrEfqXNqlIT7jHe+RWElMEJPipR48n9H58r08J+stZt9wfiigvYOxpp2//WWQHnw==@kvack.org
X-Gm-Message-State: AB4q+uFkIQo720g6fgUox2Y1IRmDwrR4I+NwEQ80yvDQlSjDTaQE9gYv
	3yaQgaCJlzkAlxNLWP3w5VmaKzScOddKwFlDtZlvyK+tjk6fwUNbGHd1hLN30de+s/j45qEfSfD
	mgtWIZw9uepeyV+tjnUi7fD3VjhyYWhmG5w9AiXKW
X-Gm-Gg: AZFdTZe+Lk3raImLgctGw9nRYcxwUmysqbfmSdm6eRwNzJojJJNdbPh2s7BoojiXIib
	knXPtNURrAJLOEUiBiOEEA9kzMv100j1yPBgtqHra5La3ZfXAXogYbxdw887EqgwPKKKImrehVf
	MD4snRoqSQbH3eWZLrf12Lua/eTpn4yawzaXHFrYyt+U+Z15y2pHgAfGrlqYyB22v3BcZN8SyBH
	61er2HLzdjSbEn4QnQn+lmUfHdzTeLkpj0T6uJUQ0rVqkJ5h8AfduLmitSg/WFacEOPzgdK26em
	Es4m8Zg7DgDH0reDiqDmI0PjR8io7IugitWbx+PejJj23k/K8j+1Msvo/jIEGRifW3Et7Mi1PIB
	BM9qIxDOrTIZ9E0JH1MyUaIp6hNQSwph8i+tjpIDiJD8K+yp2RA5i2OCV7KM=
X-Received: by 2002:a17:907:a0c9:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c566e759177mr53142666b.40.1797364471746; Tue, 15 Dec 2026
 11:54:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211042352.276765-1-tatashin@kernel.org>
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Tue, 15 Dec 2026 11:54:04 -0800
X-Gm-Features: Aa3M54qk3GAv70o9ht_6iZdOCJK7P0ANdXfLptIvIXJVK1k48zyN9hcLvDQb_Fg
Message-ID: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E8D4B160013
X-Rspam-User:
X-Stat-Signature: 1fkeoxugbqzkjuytthia36u9jnx7d94o
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797364473-197285
X-HE-Meta: U2FsdGVkX18hHnPAUuGMv1Zxl7MIgjtpt4hlnt8TTVryKGop7pkezpl/pZKBD02XNQBINdoPviPGY8QoiPF3G2AommoifOOa4YJ2w1Mf/EQgjJKt+hebHahDdFzP1grJ+rVGNsXB4QP/NyRnyO01aqOr2xd7crPjpNbq0kTrChfBLDFWEPQsH6JUWoQ93SVcL73a8qahdT51p8CCrTcEzcctHhe4LD+iDyxl639S8jhuFRMWKBRutI9Wp7dkQPLeDGdXi3+MK/R33oNvuZtG252rB32bTzjHUBnRAhRrcn18gMjxj7B6fRRZJzC+mKwaEkY69yX+rFxJxmxbG9cMARpme370ASEKaVJhh47lpHmAxYSlHW1Xx7I4FhdswyJeELo8e4vCBxNR52pH2au51LXJcTXzDrGyWSRvv1jFS0kM5qTlkQ1iH/qPJg/Lw3n5vxaulkCMoGbi2mlJYJcaLyzoH9cd3dVcHxMoNju0z1hmN5LHqL2ExxTOCZF957vUgJGpkzmeOlg3WrW4B3H6E3lz/MOrZcUgRBBUvZa2PjRlF7jyTpQ0Hoqk3kEBS8cGoLVdb2/dhyPVCr0M2CyoKnjzJGrz8wiZy7tYm8ABp8hXnPTgcjpVJ0WiXGj40vsiV3QV4EWUZg7ifhgctXv05TWjYOwGEKkldtiwsWsEyq4s/B/wtxknDpW+o2vzs1MZ0Ke5Ji8Ov9nG8OdZamTaPMfeTAUnAKsK1U2Lxq+EMlFMWVQzwXESMFE549FS3yj/P5sFI0dhn3ZDhhXA6qRKuNjM9HDKUczQ+xIPk/Zb3E+T+dJDVPkuZTW0jF2Hls4kqpiLbvfnQaj/4hIQ2H0fDd9U1G86VSv8rczv+fVo0A8fv4G4WDKUAezsvJgnj+Jh0C8XKGybr5dcmEju6jL2HbmcGM0GEcUYCfwCxIuribtMFodpcGnN/vy6EAoMQ1C8Dlt6nZ69DrKBvsSGYlr
 9ZejgoER
 JV8khVpfkiS1bVon+nXr9GPl6RfpSaQ+Us+DSc28rsUx7r/ph+m8dTP6bsTb9XzD0yhi0G6s9QnPUwUIVINQe/T1Hky3mkZWmbvsB966niefM/KwXMdE8bli6dSxZxFE+jDOS4jVuZ965Dlf7DjGRkbcQqCZcNo7u2Kv1qdHiqiK4kcabWzxIyhV43kN0QuUe6rAhY0zxjVbvff8raSSnMbWzZgtroRll5wA68DrFFlycTn2yEJBYGuOuCXxak1GFAVRGjLlLNPdfizN1vuJB4WGjnG+OiKxcByjaH+u8Y/uLjFAqJ3scU4B9xNm1AQqgq2sjnbMkt7AvSbNoc2VKhfewp4bjNZOyaEJjdGcT4yuCpsbUFbhJQX5Sdf/ydiMwAU6WcbEcAZ5AUZaQhQrFLAdG16sXsCLCuPWhWOvaNu+e3wnbod9SbieDS7/VPaJ9s8BsoMwi/m/6U8OCN8Hri9Udny4fBrSLczVvomCpdJm8mlGJMkDZiGLqHOB9bHkHGnTFw/4/S9aZft/YCQwgS+ShZoZ2GsHJ+7pj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>
> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
> UPDATE.

Will you be enabling Sashiko reviews for the new list?

