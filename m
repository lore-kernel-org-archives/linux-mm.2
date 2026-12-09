Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CE3F606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUVeL1Kg
Received: by kanga.kvack.org (Postfix)
	id 1F6C96B05B0; Wed,  9 Dec 2026 03:17:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A68B6B05B7; Wed,  9 Dec 2026 03:17:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 096466B05B8; Wed,  9 Dec 2026 03:17:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D61376B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:17:55 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 76C9BA6BC0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:17:55 +0000 (UTC)
X-FDA: 85523741310.20.40A1B05
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8EB4880005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:17:53 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RUVeL1Kg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796804273;
	b=D9kvjRv031/4qEgqpVzISU08ginjd5icXeNgkc4+VaEkqQEFExJboQsTjUbx72A1XJj/Bp
	vxYBO/wTCrl8sCGhR302rRb1+pCLyg/kh/xwT7HeHGxJkkh2B50IfJEkxLfwUtbpcwyxo4
	okNzknYSEOKbLvMkCD95o8Yg8sg568w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796804273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
	b=dBT7wqts9OL1grSm44nuTocO0ac90wDSCmvj8I7w4atXPQEJgsAtLbYNlx0UK8fDBYPfyS
	4vI4jGfVNXzPY4jrJlrbly9ti+Fp8Q9oDQRxjMHX2xvb60KnkUr6zOVeIqgVNjamh91Ycg
	0DySbVWWaMExBqVIZsff3Xx0ry8ecdE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RUVeL1Kg;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso416163a91.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 00:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804272; x=1797409072; darn=kvack.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=RUVeL1Kgqs4IBqhH9Bcq/NeSixcmREz3lUh5G8ezcVX2G6OvxbdTeOdpLi9dV8RN85
         zsW7Hx/LdZ4dNC0oZrs9NrZZ7BJ4JVJX2lBemwdmn7b0qasvHDkc3Fx1iN87NIGCz/z4
         kRpjB1yx3kB+Tjo0XwdmUWd4H1nAzvYYbO0D/PglzCZDi49ZO9vJUa97S+WNgeC4UvZh
         PteZig8a9VCfrT+GEq4BoLdlVt+6mrZDy1dccNgDewhFINbcbMmEDT5JdZWcf0zWkgBW
         8/QNcXjBoAdC0iS3Jtv1ogpHQVXR8Ap5CbTkTFp6uL/pyPw8rhYPY6Iz3PkociUkBay6
         6VOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804272; x=1797409072;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=iRseP+yQjLQQFgxztsAk1JPMZjFjKBLeWg/IydHu0A2m0CTQVL4J6LBRhJj3mSTjla
         Iwu2CqAZA19ao6oijBKzuVs1DMoBxrg8K883Z6HNlywv/HU1qe5pzbzk/cDUy/eKIQ6M
         z6+3BwhRjJzaj5E0MQYWwJf0Ye36NyoYVglHVUYwIZ82rVONw7GB+/xRWw4i0nXOeQ82
         Wlgm4e6M9Qw8ep2klrOs+0YYBvBEgEEF1Auf+2fDQRNmgEGIGnXE1++AHXbrDf6y175O
         8U2rEnvYOlauMAdTfyAlcejlB0jzWZLJ/QszYJBlzsfAt0ByMrFfhg+dJ1tMsOt15UkJ
         FVwQ==
X-Forwarded-Encrypted: i=1; AL+hErFkWp65wYXHPhnIslLyuFiKxoXIzp43If/ZrYZLTp336/5ldKmKytSoAc/twI/Rv+24eUTAMCTl7A==@kvack.org
X-Gm-Message-State: AB4q+uG1rR9MXJ+HwCoV0zdruB1y5JB0tpthCOAdcuWaHia38ySvBmvq
	blPGsTtZYDyPg4T/3SUqaTug5o3Ut7bjb4Sgz8864DvKgT2zqTRSEbbt
X-Gm-Gg: AZFdTZfxU/8Luy9hXuuONKrbsNX3BJpltDx66tPZQUSiJiGDSQMm+F5kfpd0gttg12J
	5pf8TIso+hTHdBUAYMrkeNQlFwaPwxonR4Gbma69xkfNUDI0aIhboHnQDZdc/nE8+k/QvLq3Jhx
	KTV7vt6E97cqPT6ecZhQs0V6kzMtgRxILQgQTnCakDjIlEgd7rGcWUCavUoKdjTg32oqricm7vg
	D5k2oS2mfTvaYO+Z5ImchNalgc7o4Z7lbYrby6oUwoQNK11sqKk6PIVLWO4nA4JwVzR1yh/O7qi
	rEqHrwQVRsyc8wveUy3BB3eXOXKWauheOcpphQu+n2btAHXa73LjVByayTQo9yuNUL5LBdPh7IW
	58hlxqMlrTILzKcpelNl/fcJF6/34CJIMpiHX6XDaYtmJXRjnh6baqLFpQYPJpmoUijTg4DylYv
	35gZMnqw5J15LcIlwezJqpazVuNAo6YD1oF30CArsRo5huBUoPxv3k6dG0adihgadgIoZv/fMn0
	cbpMuo/XfICPS/vKuJbdIS5mGypl79hUxJ8gyQ75fZMMNPGF3mgBe2rNZyee3mU7EKya7sIozZy
	Dt4vBYnksW322SpKzV2bM8zttEjaZSO5z9rqObDmYb0BDNLKd9gFdhSwDSWZmaY=
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr2187833a91.61.1796804271710;
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([139.177.225.225])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846509d0sm1070095a91.14.2026.12.09.00.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: SJ Park <sj@kernel.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 16:17:32 +0800
Message-ID: <20261209081732.5855-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8EB4880005
X-Stat-Signature: 8kugho8tjheqhcbi9prw6uxujthu1k4a
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796804273-128103
X-HE-Meta: U2FsdGVkX184+CUnSUSt+V7Ze+W1vEjztXoVGFFoyOmlfMvQ91c7NIj5+SYJAdkLXoU8uROgAvqef44wgjmZEs9N3bC67hsPij3yk7OKzyYmQwi890Kk7sEeBWJfGdgstr7hSNiA5Xq48CswHTJJ/5XczjtwsNzy5pp4nXfi/LrkJM7QZANlTFOw62s7t85Hi4QT8v0dov4s7N6P/yqHvcJm1VRrV+CYzOwifbYe8gPYX0h3mtPmlD3xUAe3Ukql6nHYypThpfZnlrYJZbMq5cNk4DxIFvJuGVyox3yskT7f6pHupqJxVNymQMYCfd9VYC2mjVFU7Rtmg91bQjglEFFxtmHufLkFsN1XfsEDs/KrU+14nHr7NsVmOsnrAiv/dppsKOfN5L2jLfAjt71gua3ID4bt5MWNBSvw+udjz7iwzasXJhv2/RNJYyezQ9ktWUEEHYwmIrp2ovJ+BxY5sbxixFLHIt9HUHQU44RLUFO9b0s+yJkEEXv3efwbtZP9i9l+wBp4VF1Kz+NDMGha5I1qly4rN4s8hJGAFTCSW50a2JKSr5QN9Qm7k/Zu3oFXqudMwzZDAa4S+NFYBl74lwiMhukVKEh2K9Ap2nhGpUZMNih/NtU/b9j2de1Bpkr/niT0TIWbb70Jw+LSO2zDcymYHnaspFVb8m4Lijnb2fpW7qdbugdSA6+VQEa2MDT25P2xLKO/msCzHUX5pzbEmnQYl/8cxJ2nICE0xTGxtZ8Yr7xSje0ckqYusjZUm4n20wviOcARATxNH4lDnb/0V/hOpjiL6BUBKZvSuZ8bvQaqF+DhNEO69RhMvxdpIRQN9xBx+t2IVaCVlhRAMt+Nz94etx6oNGtzf32g+a8z3M5+JwY84E/rktXcEtmrzfBxBFQ4z7LPP5olKC8sUqz0f/eMmDmoULczeuCtcVZ9X7NySSWKPyZ+KyPljneXZfi+4v+TR5AeyOuyU86nQ8t
 rxm9RoB3
 7uQytuLn586b7ZaEGJ/rPOKdi5OMPepzeT1JhY14Kff1e5UC+2MAbpqUsFepMRAebXxFSSBayHT6dGrqcN0qPexb+Y9hnz0Jlc9e1tyYKdorQv78PzFZKjG/eL8whjaVPxKAzM198NnFEF9L9vW8CEmf7suj2Qlqlg6P1KyQQKhozdrJaZLT0AKttRktHZKL3A4VEhoCb1KBgK9ZDHCQlMwlVAh+J63uWeQL0G73RDs03CeG8FyQZHDRMof0WbZTsAoopT1nYTBOpCgjlxExA3/AJY7IbeORJUaR9u5IDSIFW3yTGdp61Ei/5TERfK0Xa+u5OJeDGJcXVGH3cd6IGChRMgorNPj8cfzdazEhZeRDsigaRM79Su1w7YffxjYKuc0OMi0wO8p8KlU97KF/66yL2D1QBfzcdC5+iL+2efVszT23wTSpJXq2gQf6k9ZBEo0CppyUtHFiDaKo6kQqO9/aSYyLq2yEIzaBSdI0H+Pw2B0BCU05ePtGa0HyCzPD1sPlJnQg2xsNxMYXL4W4mfkGWozueq9PxjAXH4pMd3cPKm4HjYWQorYV2PLXif3RCF5xVm3cZB9MOHsXb6wpv4PbHfkCFWHqdbPMaJk7rGrR94FfNDHF+6f8iS58AmrtVAtXXyRImxHpJUv8ChSUlHL3d/cSCN6Qzo9eSMDrWP9FHHJ6mW9GSM8gsxUNZ5vTUZowO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Ravi,

On Tue, Dec 08, 2026 at 10:28:04PM -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.

I'll follow the hardware sampling work and help test the CHMU path into
DAMON as the patches evolve.

Thanks to SJ for clarifying the plan, to Ravi for putting the CHMU
reference tree together, and to everyone working on this.

Lian

