Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8D64606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hy2Jq3kZ
Received: by kanga.kvack.org (Postfix)
	id A05A96B06C0; Wed,  9 Dec 2026 23:31:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98FE66B06C1; Wed,  9 Dec 2026 23:31:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 830966B06C2; Wed,  9 Dec 2026 23:31:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F0A0A6B06C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:31:42 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 71E591201F2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:31:42 +0000 (UTC)
X-FDA: 85526800044.30.E298552
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9E463180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:31:40 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hy2Jq3kZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796877100;
	b=zSLI0To5H/bU5mPKvkLXFrrFxTMLd4ah9RubGXK3guKGn4O2R4Tnc9Hjfq0O7r2NedUwCh
	Vn5EoRd2uZGKpj7r8R5vuuPsCRrKZ2SDw3mn8SYTrV128cVW2zJ2O4XeRT0/+uIQRlXFUC
	dUrAoCD7+TVhGWPwZEm/7IzKE/Wzkh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877100;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
	b=MNJqNDNLKPaAyACIcCNYN+E2lC67zy9L4Hq1TeGedNnCgfdE9NGHktinjrkxy2h2K/q79m
	fiTYC/BZmHWric1HtkjjpqaUrH6ttBbEr1ZC3iM6EJHTxyjKViR+sM+4zT7WAPZztl3hdF
	cjLm5cmQvTChDFdMKxbgc9c0Ccn8TlQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hy2Jq3kZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so9199035ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877099; x=1797481899; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=hy2Jq3kZnVzHqJ2l9APRVQkvPzB7tcAwb1tkurhy8FTj0LpVrH8/bGwUp+GGM7YDVm
         WONTuZQeVmoqWu9SntaRoR4buQPX8tVSQn0XvHnc5VNmoTJSAW5v1V/RMqDTa7ku4KV1
         LjBNe3/dxWxtiSiex5tZjff8lu3I19lEejbK01Rfa8bTRVNDNwzmUp1WYnJClGkgQE9h
         BjtLP/Es9mDuFq3Rt5WGhKTNYaaeiTXmCU6cQtzinwqeUcWZSfgAFlO99GMyK30wE9Ix
         kS5vDOWXF8ojjHCEQ1LdFS4UdhS2F6MgH9Yi1QC15Thzm5GLSFckDp6tcUuBRCJ87PSf
         9VwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877099; x=1797481899;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=SMvzG3tH9u4/jzwX3z8nG+UYFkKWKvgHgMLmVXEIJk/jtL94u/Y90YvnOO4VAmLFyD
         6GM8/wSCA2UhxcHRZOIyOLHyU3RcZRA3/LHBoodXdg+HbMm6U7DxO8I1x0S2mGhxn26w
         Ll8uHdHr2Koh/K21u4SqBtqr2by8M5W0J3lVEO8kf22oodMn3sYaqOPHKF/NHQpDW34E
         ELb7iyNqAjSxHAYS5CeKLqIIoQLzPQgZbnfie6rKAtBsyEnynpkwE2E9b0us8ZzdAkE3
         COsJOvObhDDhRppkqH0rm6MLtY0VU16SiH2a0t9fM6dMdVvDeRbOeXMlOIWU+coG4+NI
         uvAA==
X-Forwarded-Encrypted: i=1; AL+hErHouOhi/qSD7PzT+3d6ZbwZxAmqGBCeTAVX9oK7CvrhGv2OdX+EmxgFc3KLuXyJ+QFbXeMJVWQV2Q==@kvack.org
X-Gm-Message-State: APuU4Z9MTZhh5CrT5vljJrtEgYYpwQWfl+osZvKt4FsV/ZagZVihZYxK
	AFBxJp50jYSTRUc/i36ELHNVIkmdPA2qTXvOuT4n0E4M6ntahdMMyvXZ
X-Gm-Gg: AZFdTZcxIwy3uxBsxCi18PW02ugPhYLWIG3KkCt/Soo7KP3TXvUs0epjRT3jCPfxBrs
	fo2+PSeY6cNI5sd7pJOS7K1h/EB0cxdAU3POnN+9hpDXrzMHMkhUahBmbwRguyugbYQw9G6wzjE
	nmCvN44KtYPuMREkx0Uo97YCme2VcbT/wFZr7u6zwzo59RDC50e24O69WOIc5BFlYJNw9UYBoGu
	WU0AbPElFXGOuV1SJX/z1K8+igVqFrtKhoBv1RTZ20cqVcCgYiVxr/of3bpQUnoz6ER8w6EroQ0
	aY3fpiRk0fsF9o9KrSvae3vdOvVJG8Fi0BPJYP2f9XLYwOOEXeYUtqAFsFJKQHmzrLtaiMWit2T
	KOuys0P21zCl4h8pNzJ7xQr6hTAmiswMawgx8tD94xx/EphoLQC3sYDvYwain+mlCsLV7ib5nO8
	Rk+JEwBqNjvSyDasx2RikgMergDihlGYy5v+tQJ0Rf2DAuBJysbDbdIOxmf1pw5NK2oUbhb17JU
	JA0TtKihINJZ7kSCn2k3TvEgJES3Ul5TXAT56vbAcQo62UC7ZjoWUsWbAqi/uCvdS8VNfxMSY3a
	vupUxKPevRmFZB3Y18Z8q2PxARyEVPQf3TnLMP1Ce4lp3E03HseysbiLlqOEBNLCx6zWDu5ze/a
	5fv6ckvcGdoI0u+mcE3XdC71wislstAxpiHA+8OhxQYFO+9+vW4nWOjKicpU5sN0=
X-Received: by 2002:a05:6a21:3511:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-41c5bfcd6c6mr5855674637.52.1796877099321;
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2614645a12.13.2026.12.09.20.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:18:18 +1100
Message-Id: <179687629864.60754.6217964265399275104.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Kairui Song <kasong@tencent.com>, Enze Li <lienze@kylinos.cn>, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <skhan@linuxfoundation.org>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261210023410.94530-1-sj@kernel.org>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
 <20261210023410.94530-1-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: f981kp8rwtztgge8r3cxw6sbjr3i1iyd
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9E463180005
X-HE-Tag: 1796877100-671510
X-HE-Meta: U2FsdGVkX1/Wob9hWDc135oCI2MEO5lS2REd5hpR0im+/SrgrvEGeRm3xo2OfiWa2sgc8Bt5dZiegHBxDgjT4OYWL3eAda2yiopr4kZfsLl28u9ENzEmvzSPlvPKuvxRVnInNkLvi3CkXymcDkJDRrODEU7Z/zWG1bBZ4UBF4tARf4vXuOsZsLPY8XvPOcjm0GUJjdWKnOSx5sH2nlPrRn4+Rl2Ts8+2aJezOQXjd3sfK10YlW7YOuA3x6Zv3yipgwiFT3gCLKDbZsE4omC50Z3KKhctU9FPsuLE9r1eBviKrssjaYtalXSJryUocSeMaYlfxlUAFYMGSji3h/1Yrxx87rfLg/1ImARBrgbqFL7Df6QSlaJIOglkBVS5htDmnF6OkHP1IcZ3hZQxEueg/LfmuW52D3bENpWypWypB916RF2L2aF6BhGlN2kDLvxgw6VUpWAYhl4j/fwfJ6Bb7tJuwume4lCw5/gE+rEyEv50G6pHopxRPhIVeTndZecDchtLPoCkKHGyTBlo3pcRXK9RtPlhsZHzLcsMEINGPqGCohk3nIZtRBLPS9jm7v/EUxc3TvlYAKuIhxbARcP7JAO7OL9CDF26CWTD8RmTRX50Vv1QNBOWpPjaYI5kvCIydPi66MefFKt02MjTAciY6Qd3eHWncgW4KaZ4Qhtoe3dV3rvbTBlIY0B79+Q/Q96y3iSs7YREsLjMWU3Vxh0WIC1cX/C97xVD/eEfI4nt0W/TX+WpxOU8F9qMWQMqqw2DyoJXhSXgZ6fIokR2Dl2PLu5EM88Ewvukma9ryNRewU8GtvgenL6h7PXSBMjGnUr9K8M+9ZkWruJ5uNpDejArNZUcMMeaEt8mBjK0UvI3JqamR4S7H1/JjKtguP6c/nzmtAANh3MpihaXm38gaBo5PAOvVhMzZXiDB09a+unN7ByMVZnCKYjS3XD+BIgFomwlKGFuPjCPanF3TdfCvby
 wkmd5gO0
 4upCEZwkQZS9UhZdbFgmK1coHQh2s6FoOT2DjmfHQgFuMmU+pNntxWjRTEEcKSiUiLRy/sMH2i3smgSHI86sN7S1DGJzs/gkT0GMCqrrK+5uzVWV+H6QmtbfoTOnnrrEP1QL5iZ5y49mGvULIcbF+rvyqUFggNAP2y9JX+o3VtRB9OdwufHpcEOoDdWGoMKSLG7R84PbaGaxOesiZPT2HbxoiTSzf5q5cplvQYuVb3A9JrVddCAY4lw4C9bhsj4NRM2EYoY8G24nhEZF+7Mle1wFsKJlEtwJ29QgUsn8fd24L2yHjEJMYFpVOngwn46T5NAdvX9PU4noMD6OdUNoPdfg8oBayHWhNQTB6Chca5VUIh2X1GqhajkGEWsyikEsDK+KyrW3oC0ziw/O6nwPuFVKXG2998VRb4Oo+yHGj1dAHRFKwhJkxK7Cm9TLD1WnHXRSQGIBiCQqg6etpBycTtmejUinlwTUzLIvISlUbuG2Q2hc7qazRzgbym0XJ9KGC49+tLpQM1ElsSHoGO13pGfBguuUTOXYAsNMw6Fvt4FZpQpATW10x+zym2CyPo0GwpjA2Jy2rs7L2oXfHmz5zFJnzG6sCJM0BG1+RoFr/65Cepo2jcIsXxWIKxQSAxbqGcyzfZerqWw4YsaDzMvI8hYNFDBMxtc5UfOhz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Wed, 09 Dec 2026 18:34:09 -0800 SJ Park wrote:

> I feel like this is bit too much open-code of MGLRU internal.  I'm not
> sure if this is the best and recommended way, because I'm not familiar
> to MGLRU.  I'd like to hear what MGLRU maintainers think.

Makes sense. Sashiko also suggested moving the check into mm_inline.h
as a common helper, so I'll wait for Kairui and Yu before sending v2.

> Any reason to not using the simple and useful folio_test_active()
> helper for non-MGLRU case?  If there is no reason, can we check if
> MGLRU is not being used first, and just return folio_test_anon()
> output in the case?

Not a strong one. Reading flags once keeps LRU membership, generation
and refs in one snapshot, so a runtime LRU switch can't mix the two
representations (and isolated folios get skipped). Probably overkill
for a filter though, so happy to just return folio_test_active() when
MGLRU isn't in use :)

Thanks,
Aveline Noir

