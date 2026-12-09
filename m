Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD8D9606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAvQz94F
Received: by kanga.kvack.org (Postfix)
	id B84AF6B05B2; Wed,  9 Dec 2026 09:50:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B34DA6B05B4; Wed,  9 Dec 2026 09:50:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FCC76B05B5; Wed,  9 Dec 2026 09:50:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E4376B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:50:05 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 19FB91A02F2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:50:05 +0000 (UTC)
X-FDA: 85524729570.03.E3A3642
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf21.hostedemail.com (Postfix) with ESMTP id 3A2821C0014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:50:03 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fAvQz94F;
	spf=pass (imf21.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827803;
	b=M67LiXBhVh2BsSuUloYNpmCDbIT3g4ri1Z4VGavBwE6BQ+lkDLN5h68MmDDsr86UkSfvA0
	lGEsDyx9tO+CKrykoKe0LKGx+dTZr+6z/SKzGC4VFcazmrrH2ffWVYFDASYA2TQuRiDvSk
	mv+5flXBSi3OEQtlxNBwzcI7bWSb5yU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
	b=cPRfJ1Gs6rlhoidvedA9W5dYjBbgetQX6d1JSBzZ002k1ZB5X4+nhAUyUHJQchCHpDKTaA
	iEmaULuqdo7SD+cFZGvBwmFZgW9wZoPyeUv6FCdkFmH/+CO1YH5B2xv/ZiSaS4veeXKeFU
	F/DZlcaazne4N45qNuRfm6EQQICgjD0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fAvQz94F;
	spf=pass (imf21.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so213048a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 06:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827802; x=1797432602; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
        b=fAvQz94FTH0MC74+Tf1vOxQnshfI2IT6dpJS+G3XZ7FOpwc3Dvg/AEgneNjwWQtrKZ
         ejMb5ArVgcgv5hCoOw9ihCZ5wyf/w82OcbBUGFUnMPf1Ri+4hCVyN6x+hrZo0zih45XF
         7/BwIJ9XM5lPxJDcW/+5d0WvF7HrsqeUD9NE/w8eomHhUIeMmz9q1p7gijA/gL7b7h/K
         0LP+JMyPGpxXySCne9xNzLu2qHiZ+KPS5Gfv8fCf2215zy3+J5DIHKKF9HpQ71i0sS2J
         fJ+U27Cr+v+vUdpO3oxyJ3GXra7Tot9OTdrzmA/qxegXMH/ywJeyWWqQGKkFVFR6m//2
         RnPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827802; x=1797432602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68yGyJPyhenEaVHM9nn7ZWEuR2B9p+9vsH3WbvI9UAo=;
        b=KgIfedpiowqZCTli4D4X0NiQcBiEWRCnSG1LH2NBxbXDktPPX+D3alIs8Nm1Owcv+Z
         CePZokjOv9+dRbViym8U4NUSIYUxg3dEpsxzmSLgBvDfzRO+TKa7ZNFS/D8lmaAPWzpc
         DUnNze4296eKmkgvv2mb85LhmIqg0qID+m6JREha5coaF32yRYugYBbJoLflCJ7dvpDQ
         E6XUbUIGZJJG1HePI+5brK+x3I46uolq9xf9f0gGDa2Fr+5/8lG1KiszQ9eJotpNBICG
         W8pUHxNQhKi8KXe0yHoH8/fpsBDBvR82fznIRB+tvw86FvLl2pkmcpCTOV3cR6qFT11T
         yR4A==
X-Forwarded-Encrypted: i=1; AL+hErGjqBuKlUYCdR0yDYRCF/WPaBYzs/JDN3sucCnIrdrFgmUComxgL34WQA+9lW7nG0gfcu+E4FtO1Q==@kvack.org
X-Gm-Message-State: AB4q+uEyH5yUsh0ErfuGh4XoTVfId4k5Fm3Dr73qITqDC7xey9+peuba
	wQ43H/kS4P/u8UGTFhP+pnLWbrzP+QaUEX+PK0pUvO0hfqAWj3UFvAQT
X-Gm-Gg: AZFdTZc0n9zYQoA/qeSbdc2EFWmIxzSUgKA63VjEOlblkrL7alYeTBl+exdxa5TTK+W
	FaCjwFpTxNUTIKbDnBuLN5TDTLQu2OZuU0znvx2DTRKdUI+MWkQ3/h/5V6R4BdQi09TJwvShI51
	/tJQE1nFp8sBR/5YsW1HUM5rwfvVcnQWYSo7lkJMbx/6llLAb03bsZRb7vnFAHlmoGBkFe+NBAl
	zCeuDVEXel9QFnTEb7x+ryAh+Xgx2JhS6AyNRntfGh19hugMKoLRh08sZYPnt6/H1QVdH/w+wyL
	0BZa+7pqRZr260l6ikbZVcfPonoCyZ20zjCFre3hPaMUgFDsZF9b7ut9RW5Tr2U640w6NypSKsY
	BnExImLHVRIvRWuwAoQ5dKN8UewDzWXSTRZU5YhTt29UZRiRuuZ86K2q34hhzuc671pA4lhZwxA
	2BvPxooEb95w6GsBJaQ+TaOrH0lUb1B1HRGIcrB6JXDiP45QaI7K20bj1tEICFtzBsTZNkqrUhd
	svs0W9CUOjZ0tMV7VfUDMdJZIeet5YVi8N/PSWgQzL+jkRSCTqLWNSB9W2Zrer0RcnQ9P/mFkf4
	UN6F9qqa1fvpQLXv1EJr+YNwt8JK38ptTnx7LvPaLF5h6ZGL83lbP2/WXRzdUrc38Eom9uAJC04
	JatFwrtExYdcs08KmzUDGKUGYrn7BnCsrR+f/2U1sR4EyEJqvyj5TTkvciWRrTd1eZjYjRyh26M
	sfpSYXCdw=
X-Received: by 2002:a17:90b:3808:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b86f33bba7mr3512209a91.45.1796827801910;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873219314sm1597796a91.4.2026.12.09.06.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/damon/core: fix typo and grammar in
 damos_apply_target() comment
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 01:47:02 +1100
Message-Id: <179682762257.6.12269138391181393074.b4-reply@b4>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 SJ Park <sj@kernel.org>
In-Reply-To: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
References: <20261209-damon-typos-v1-1-af6579947c78@gmail.com>
X-Mailer: b4 0.16.0
X-Stat-Signature: f4j7iyoftamidurnrdrfczqgisshjz19
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 3A2821C0014
X-Rspamd-Server: rspam01
X-HE-Tag: 1796827803-937037
X-HE-Meta: U2FsdGVkX1/rXxjntZGpYSoCPiY6cXN/wW0+rhq4swZrLjq66IQDokuVm1F8tqdA8Kqx+c9HFssL8gqV1TuOc+bWaK3ieF/VKnCjwND0puQxXyn7Q0jbUPgcjBgKqFiVBXTnTiNzKPRQHtyvRnOnWxY5N+80Xad5c/pblOZaf8ocQ+3wjjzTn90qXtsqfpUywnguSN2kyuLJT7OnSPZ8TqUjBVGeYHl6XbQbSWMjt7ukf8QrxnyyZbQWbOXcu2nQKZRAFFkTT3J2mdVrtYpxOhsSLi1pLrexUPWnyk+wHU0RcEcoDYhffm4/lcS4RPmrQUpGenR+HFe1ArHfyG8KzlFL7OqYcGiX/2xpRt8A4H5i005vBemDqexJ4t2Kn8r3lyyqC7XGLpcJHfqQ/tWQw76WNMeE4Fqxpn4LJwAClsuzItsOJJSF3KZD8tfq9a2mu3H7q1cTmnBe+ZTrnJsMPmX5MzsTYwm0a06XVRrEFvTHPXpgY4DtlgKOfAJqacpLlDfMOZqroqk7h3eaFbRbSJz8cLk3sVyfQGAsXN5Z2G/akPgn85FPPjYFvP3HsuzGmpmszmZ9zI8u1tpgkHCWca8BeXvVVqWgskaip4PVQJLWxiFdPYWbB9lmEvQhIjuscdGq1vmVc36W+Z4QxV8KSF3yxCj4sM63s6e2JSnM3+47WH1Ggq0OngXwiIEQUYS1g1QMkFi/aCeCqHBpbU2HTgBaLRrt0bWhcz3/dj4mjGHbb3Kbaootoqf7HZgs2LTRpJbpOzEtO+lZ5KSaCtaM2K3PbJ/zgl043xxb62FBF0I65h5sZIvstApzd4XnuqOgZc29Jc8Y4M9Kgefa8GGfzk3Ru8Qgi3dcTWaVETIdOIcCDwBCCzLXEpBIjAgLwnQ1B0Z3ilibfO9HK0zqD3Wyb0/RxS0FWCnWMNlVGpXsi8DUJVPVSwMf+oII3CNWc28vtx8anz7PAFHgiHnCE16
 5TVTxDUP
 91zshGD0BaZHRhyZ0j1UW+w1s74lJn/6FHHuLEdn2bQAGvMsaAYPNSt9hE1pTwPFEAImKuo8V5ZwJGD8f3nOeZkavCT+ZaT5aIU9Y3xl57raIqQsBRFXv5CZ3RG6JEmyl4v0fgcY44CNoAUUoKKmvRuXfTaP2W0fkpDHxHbSgCe/3WnmRP21jJrja0HO4lW9OwfoVRcFRqi0ptWTTDj7n+xmXNvPZQkUhXV5fhKi3/4vzSf3E/l5xwcvT3gSE3bK1MG9F0+GyROJg4L0inePmlXT3cNYLzvGlu7qyiUHhTyedYDUX+7p9gekpJNJwFHNAOyUYRDkNruTV1WH1wom6rz4Aox3OTZtCcahLppylZ5LpWMuHWU41ptnS5kV2B5RI3uG0Nmm/WwVnd2gfL2642Hxqx2kmjgJwrMYxNOU6zlGLSR4LIw0cogOTcZvXEjwSL9psQhOy27rjsekP7JRpJgVpVsAekZCOel+Q6Uygb2CiGkpVBAC/zIPUtx/keCYjg639Pny5oS6RQEy3X9Z4fQvKpyN6VN5Yt86q/I1mhIa47GdOEQl1Q1stleP1uFZVdwpdjU4t9vsrF0hjdJXshXcUpOV230/YDs5F4vK+f1Cwzb3eJb+6a7NvBPHGDvN0SjOzAbrlcs3+5RlF7hJXdLyS7yAd0phzoAUbo1mL8oWT4vmPXnHM0dM6/KDpWDQr0ApFxGc0DQ+hSKS1GGkcEi8bCE7UIGrWTc+c
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guilherme,

On Wed, 09 Dec 2026 14:37:44 +0000 Guilherme Pinto Barros wrote:

> The comment in damos_apply_target() that follows the
> damon_do_apply_schemes() call misspells the function name as
> "damon_do_apply_scheems()". Fix the spelling.
>
> The same comment also reads "and not violating", which does not match
> the preceding "doesn't lose". Reword it to "and doesn't violate".

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

