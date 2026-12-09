Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A5F3606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C60CXqeU
Received: by kanga.kvack.org (Postfix)
	id 549336B05B4; Wed,  9 Dec 2026 18:17:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F8C46B05B5; Wed,  9 Dec 2026 18:17:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E7516B05B6; Wed,  9 Dec 2026 18:17:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BEDDE6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:17:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 448CFA0607
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:17:36 +0000 (UTC)
X-FDA: 85526008512.21.F8390E7
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5BA951A0012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:17:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C60CXqeU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.133 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796858254;
	b=Vh5ze7g4yGd+Ww0FtoZHiuql65u8kVmnlYaNPfSePC+DBkU+gzNqLY47+WaNymQiYyx0lF
	wiFLLfi5AKzAjS3DyFoaejR1GchcIPQk1pybtHL/HaCqrezMAHSBBeHPuBIJv4uAlzlJJB
	anmCDBql6GSLXW4O+FGjO5hE7Z4cMss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796858254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
	b=TmV5Wz7T3/ED8qiXEJCa0am23+Yh2OTqJyq/M7/Q4FW9iQ7IcgFNBnUPLXyo33794oerKp
	kwChr5gvdbAd/8wp2iR0qicvNR5zXEQ/SZsVpV/DEWwVJd32iz63Rw7ygLpFsS6aqnexaf
	fuBHtu6i3L6mJNqoVDbZsSiv3q9OkVY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C60CXqeU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.133 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b4c97d6130so4105157b3.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858253; x=1797463053; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=C60CXqeUxI8J0RvvjEAzUcLpwp0c1SCEyvnML/BaJ9WhqeDEit9TO5NosknV6Kpy9P
         +/TOKK2iaaA5/gPuBaBPLFKumfCVJUGKy9Rrf1QaimLbvJe8+FEy3JNbQF51l1ziUeFS
         +skO2Q2QC6jeuuAWQApWvvEJfhCr8OsMNuK6/rNaNoesZc32OqRV/uEJFTL0vk7FKjkp
         t9YDHowzQ+YlvUOHFxfQlIy63unIiksPEQVAnqA9C3b3N3p7Jy5+JRPVRbPfp3piQENY
         RZiSeayewwdxSsjz4kjqbuNqFdbhUp0JIBtSlGlMofZP+Mp4qWTz+sL3STe24Olks8Hv
         eEKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858253; x=1797463053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=aTO/6twwUH5ZPhDb9jFNKsaOirZkLGMxVjSF0XD6Jmiox97SgFbRUdFX/CDKnWJDG0
         NPnBFzzB9X0yC/9HOMIsEo2XmbrUDAKqs+KkCnoBLLoB+ZumOBiFJ9ki5H5T3WcdVAYL
         yc/heS/DCAStKqVUTVfo3gmO6VqcWSaENseDR5OB4Ht4J8MLP83Ny8iHJ8UKXyfpgnQ7
         kYPsAA0THsHxMVmdoCCyuMK1nhmc0OIStGXsTwNL5F/EiOSnxKcSzkQTCLx8dVNZXlC6
         w7soLKPkULPoaXCYMnUZOk2zPUrUk9Nh9JQiwLqnHTz0gZc9f8u5vWK2dqh7NMTGnel/
         o4iA==
X-Forwarded-Encrypted: i=1; AL+hErGLnNwGdOmuyBf+ct94SvotlyY49brcybOs/VG39vS5lb5q5UC0Z8iTOAk33ogknEqahcVhgZFfBg==@kvack.org
X-Gm-Message-State: APuU4Z9d5sDIqozYWO5YFqMhjFNO/toXuuoGBxNdrzpZ9yTM9vtilrB1
	/6ngH8DBrIjYaFdUsFD12fFzhhnZ+2Zkao9C+Fj/sktJp1cqjhHNrBg=
X-Gm-Gg: AZFdTZeQa/Fa0+XF1Q/TweTOEaB03kjgu3H/F3k8DfdzkRfIi5Oxk4dUTSAKC1/Uoxi
	afBqIdi6RHu/MyXrTvdk3B0ZLsf8I+zgtuH190W3m0+/wuJcZ6dclt2Xa0ZZsAn2EUmupR9s9HE
	5rIsARlir1G8uNlGK14smoQQpbWNzS6PzaHTEg+UwfQi24X8Wp39+WBsPvoDw3YRC53TZe+EkxR
	Ypb5becTjOjFq8vAN9GCWYSunh3DMWWJQc0uWttpE96GW7DthZTgeaf3Usv72C0+yzprgZHRqMj
	cC905wgeKEte2vMkcWWlLHX660kj0vmUpd83MKbk6/KUkDDu+daEIePlVCsa/jHe00jX8/YpEiP
	y6Hnm2MIljqA0zaywlmIXVuUj5e3PaGf6XLINmWCGhQWvOM1s0u5ybYNCqxRodi1yf+cGzGrmMm
	KYFNg4uCJ7y5A4bKNLQNaCN0UK12uVO3pST8HsaqKyuWS760Dyo2q99M00y2zsQhAYHvt1rp2TW
	3usWWWEQY11FLLi7mLIF/WE4qN43Jo+JrwUP355i6y/HqoQVwNahVSb7yoSZWTawyoZtNuTsRb4
	JvV/esIg8wF+MxrOmPpm3L7riQWOXpQir52Ms1Gtxpa65uX3WmkUl0RKP2E1S6j4wnGB1jg=
X-Received: by 2002:a05:690c:e3ef:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b735a49126mr16599697b3.18.1796858253191;
        Wed, 09 Dec 2026 15:17:33 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm16157477b3.7.2026.12.09.15.17.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:17:32 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Andrew Paniakin <apanyaki@amazon.com>,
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
Date: Wed,  9 Dec 2026 15:17:29 -0800
Message-ID: <20261209231729.96509-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: a4ozaspibhg6o75s6hf7ztemea9mtugi
X-Rspamd-Queue-Id: 5BA951A0012
X-HE-Tag: 1796858254-272833
X-HE-Meta: U2FsdGVkX19H9yWTbOGq98VYIkwGy1iHyMZtT1B2ogUkrDNm5fxBEpCLDskwz6cjZb/c+ny9FDcaTDmR9AZT+C9RcMzRhVcVFS66bfXtVru28fMgAoH8RcYiKdKDMIQrnfJ1EdzCSvifvmCBiX/HaeO5uQtSHUoKN/MpkQn5SFuwQui5XVr9F74ppRv2l5zRgfiJb0OkGERKenSS7TQc7TwPNMEbr5/QR/DkBNw5UMywAvEB/79wmTtwBDRh+RNDBzzrGr7eMGLvHTbwxcmD84YKoRC6zyaqdBB3fQcULQ6kDdY9ryv3SBzxcPa/4Y05nioeDyrvAqWSgt3+CrLeN+oicmV2/ehoPOyMCzSz26xCvShHNhUxqzm8JPKeu0iXe2nq/lfTLwiUIMRtjKnG/UM43sXff3oPV3YqWyZGquao286ajz+RotScY/L/1pGeIinKN2hsKmj8QYwYf+9VRFktNkT1ZbfVE9woZ+TFYbZLn8ZbOqVu80Pfr39NMIVbXR1QuVFyd+0Fg+kQBWITJFHgqofIEccZMxm0DFuHqgmpCSe8cXLr0SZ/eJdPWy1u3cSvCL74iI/ZbvtYJR0dKI2FNLcZW/IHkxsqJPGteGkzNh/A6SqI8BjUDIce3tFMVVOkNayau8yeLr5LBQt6BS4I80HnCYvF/9sGsdFbAX2dxF14Tdwfl0fkwUa90PIYWUW5cAk9P94JSroKULELpUrbKtM0BTy0li+6JepOg1whmKLzOUq4K7PABHXwCMfjTBTNVCqRQdYWIGCXmQUoNssKEDDUsX6S7h97OR/Mb0Lo3wvo40BPEw/GSBv374A4ZQn8ygQq03I8nx/eW3N3JRyJyWEJ9oj5hLegR2Y1z+NAtb0af9zPBbMHx5Hf86o+huP9EDg8X2sMca0jyJYok2uV31CqUmXRipZEGH814kHNmwc6zGhMXUY3pJlu3GFaLcloHwWwIb+R2D4AHou
 lkv41rcB
 n40ZC1GxVtM43qwSGYTehnEDPMdkebFvIRRSWmb9vN/I6Kc4Y5m1U+he7k2JPKrGfX6rw1OJ4C720avK6pR0CIpRR5cNOu8KLmb44fLJJ8b51PijeQd9sGX846Z3JLNBT1xqp8WfTQHvkj4JtjcgOG5tHEbs9SQSpQy16zOZpHkEM8hJWhSy9/NCHhtrFtDFIMSaYvLdRrtpIXiBtCsPWOcPnSUFgLIprUjq7iK/bP+LvmVBaIbo0X81ezSyUlKnfM3hP9FTZQoHFM77jfPesil+JG5oqD9cfDgSE5iPG+aB7Se76uXh4lo5+nRE9pmkN6CWeOjyiPWTxbeJZemrFQ/lOW93vaENisNkHjYhIA695oO1UkgzLBZv0QHV1XcngHgzPwcfReZpXekpOko3obN+zToXoZAFAZxD1Gs11FM5rjby3+lgJlGPbWrsfYiy5AGpzvoDtNKlwT847V5EUvnTRFgkJn/hVO1TNdx/iGPYVkkyuJNY4rasHg663bBdnWgyf36BV6xnLeQaAUBLPUrH7pcLeudIMKscYloTsRKClrt+rJt72PyV7uQSB29XFJZ7a9ISNrTjOoiV1ZEDZNA2XNnI6e0bDR2DqCyoMfAuJ0QLYqIXJtoZTxY/V63AGW88THaEUG9X/0si88IX1FFsgJ3DMjJzX9WnNNaEBv9e4dOLHZqxbfKnTdvEbhGVBtyNhjdtS+f6ekocg47Ml89qY6ioOPT4WkZCkaON5q7w3fUDIFKkvKaXsew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 22:28:04 -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations
> of the extensions for you, without waiting for milestone 2, as
> needed.  Nonetheless I'd suggest to develope non-RFC versions
> after milestone 2, on top of the infrastructure that will be
> delivered by the milestone 2.

Hi SJ,

Thanks for the clear sequencing. I will follow and review the
remaining milestone-2 patches as they land, and plan the non-RFC
hardware-sampler versions on top of that infrastructure once it is
in, with the open points from [1] in mind.

Thanks,
Ravi

[1] https://lore.kernel.org/20261126020416.87656-1-sj@kernel.org/

