Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46812606A336
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ANy7yXiQ
Received: by kanga.kvack.org (Postfix)
	id 7ADFD6B05B3; Tue, 22 Dec 2026 14:02:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 737CC6B05B4; Tue, 22 Dec 2026 14:02:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FFA46B05B5; Tue, 22 Dec 2026 14:02:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 34D8A6B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:02:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 966C5140417
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
X-FDA: 85572539682.23.2818D6B
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf28.hostedemail.com (Postfix) with ESMTP id 9503FC0025
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ANy7yXiQ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797966139;
	b=5eJGECu/jUDZrxgeZ2OG9g78Q5mwbFd5YKsqP37E1JStIQvub9WhW4SEmyXWUKbt6iYlQ7
	iym3fKSUdaDt/eTZ4vhWyIQqoxo9wXlyY0kCFHhOXb4tOHVrEeH51vpWn19sQjOLh0C/Fj
	IylsBDUwR42VWiPtIrqDoB8mioPm/+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797966139;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
	b=qVH4EsvpZuizMjScnFR8wyWfowvnodgyh7cyvF0WB9itNZQHa5QwacdbHh4e/pzX9Ofmuv
	jS3ZVR4AC/LX8Y+HYa1puysL2bPkdGRTDyvCpqjemZR8QWQuSkGPbDjZ6Yj61v5RCSw2bX
	wu/UBewZgYkbad8Y7+f6xR3L/eygRsQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ANy7yXiQ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f13c94e364so263029f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966138; x=1798570938; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=ANy7yXiQfr2dus99KCZPiPVTE2whUbch1jT96INAtrCNGOt2Z107CLG3gt+rSwjJiF
         SLk8IbyQqKm886RXZpN5HllohCCh4yj4/ojMEHapcxOTaiWZilFO9v4SAoGK0jrwFo19
         k/eIZjQGUcDDZ5ID/u7w9aT5KpGyAB50JpKE8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966138; x=1798570938;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=gwywiRzPOMLwhvFHTOESIoZBDGt9eaT6d7ptM2DyUarXgtTVH8Q28lAKDKoYT155OW
         Yjo4bx6Vdpy5009JKgYueBp5un0d24tD+SnL8FpIDkVim5O4mqKvTiphBbp0Q3PfpsEU
         EIrp7hwgG0y4VDiNWP1OOQlsXSdgCDTIV0IHE1DGr0poS2savglapcK92zDOA6k3u0p9
         tR87kb23IDGRhPMOaKaA+mSpYLfX+1SaHN4qla5xJDtG0gvmkSdgRC0GGwTibczLvmmA
         +XjuboefD02w33AZqnWXxtbJ8vLti/e1FekvR1br7Sf+cH/sPd3MKAMyllsUAOe4XmxQ
         xr0A==
X-Forwarded-Encrypted: i=1; AL+hErFRdhOAnN+OpC/k6aLD/J1F4gk+w9eSbx8jzLy+8VxmJwGqqC2S83xXvnLo/SfyC0AwBRcxJTDkXw==@kvack.org
X-Gm-Message-State: AB4q+uFk3uy/u5sBtsawNqYQzPbV6Qs0wvlLCmLSsVs+nGCDWLqPqxNH
	QhOLfFWT2VKkxx/g/Qnb+wKkj88Ne2jJCnfAvvmE7YxEv2bH0N29afP52vY5ZSFNi/Y=
X-Gm-Gg: AZFdTZf7NpOA9FNTWelaValKPg64r5F1pi2BdkTgtKJvXar6mBpBEC/v9Wgk2qrhm6t
	4+ulLKkZhoJlBuXIStsyfEbY8/eHj91yIwCHjvi3pxoj7lIN+1GwPBQzRAfLlrahscNQIhtkwEM
	iAmW7Gnt+dV+/pSpuTKS1VSIER47OBz5ie307j2Mi/B1t4Mg04v7OQDsnuNZhHORZvlxFoGTxzU
	mSg0JhF4E0r6r05hVRK4kvkjjusONCHztyWABjCYsTX0ia8o5Txk9rr4F5Ag6sBb4TqOaOYMzzD
	hPFrqsQwrTnLvFsVcrSFyl5e7GENP4yNw8ZhQgHVf/qKdwPBLkTMzHBho56flCtVwzMUlT4fDOV
	aftL6BxdD7o1zwZ1vW7x2jRq/1mCHHiBnbXKn4dHXrwk7ZzwWNlw2OlZq9arvBTKoZfPowJWh2z
	CeEvx9x05nTqVHoCsc+pPZzz63ATtbiUq7JPO/P0B9Q9WUh1whaqvJhFbJUy+UljHnG6+rBdR7y
	9WzcIbcxtShTEGxcIIhYy/QTRsaU6w9yCuK4k7U1IT17HkKsjIM927VEsM1dYQr8gIc6EX2/oVL
	IDYhIgHo+Y5yAWuWxMiGApu7jHD/6Wh6segi6qFkY36Jrg/7lWjEJXJvw4IH8Sr5tYMLEdZF98E
	kI4XVJKLnzgBk2e7F5/LdHPkkfGF6Rb6pvpw+rBhZw2jtfK7oviZWxW/JkVEUc3+SEQ5TJ8XasU
	jHhgriZOuyAiCtZpV1sj37zzvgdPh/NioKJSl2gCkGMujdrktJi2EjrarM1ZDmEoaNmoiEMA3lD
	2yIjmAzsF2Y
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr3961361f8f.33.1797966138309;
        Tue, 22 Dec 2026 11:02:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm26453607f8f.40.2026.12.22.11.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:17 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
Message-ID: <ayrJNwdvEp2YwKsM@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.3863805247396681837.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894483.2551658.3863805247396681837.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: amc6dbn5x4j1z9rwhnd16pde51prpwnw
X-Rspamd-Queue-Id: 9503FC0025
X-HE-Tag: 1797966139-842119
X-HE-Meta: U2FsdGVkX1/yd0fpa38k4TdRGi9ZEaMJYpzFf2A9fl4rYDAkHi9eWRMGPgCtA0dP+4nRKeFUHLu90y5MCkKcEVRvX3xIqp+7rZ2mRDJmqslKtB1lcygjoA7xYI3CwezybhcgZMEP9eNgYPqjdJqATrDH/dzyEgrnrIdBL2NT3VIPPQMwXD0rexFBOfdrJHrFaR7m3nTvkrqtj8+pmke2ySykQarSvhgFKWyIwhgYIogzOiGMuLk/DLzPl1dkyz7GljybjgQRTBd65SJLcUDDbdnLdylmr+2BK0uJal+PzZNnuqUdg7j2WdlSQOumFlGaj1n++OHSWMvvm2ROHf5H9BGiUBUQl3D8Tr/JfBiufEu8/JC4qJmt9xfxjWoYJbw3CaIRko0g8x3WkVde2yl8NmJqubtKrKZUu6khi/prY6Ub6HPeEY52zug3FVr1jhFUIU5DTtYAv5KaBD+JjcjAs19t//71tfgtAxhZTvXgVKGEJu/4WHDNXRwBjIOXg/cKSOsVtjG23rz+zCkR7JWKxs28Ov/u+ubpwrymjDyBR2Gzneu3I6cB5rSORys6cU2AbijcaCganHwaOj075BCgbvZ3GYXnuSuLomQJatTDRFOaVKHvY1p7pGbILCHaxfgv1zriteE/XX0fB/zbecNOGv+yWC1cqRDZSa4mMxzqGgD70NxPnHkYIfUl+3Oa97DIL5WhfRipGR6koiHzah/3AK5NX6uFzC/8GSR5uUVQmvs55t60PEUQRDRDMVOhCsJOcAzZBZw6OBN01wIxN3c7iETxGD7UPenKWKJLS+5OXoAWjLtkP2izm7RvrRMohJMzAumqFWt/sKwjOyRZRneF07PfCTFkbt7kUjYEvfpDGBPdyK2Rch4CVYaHDtzbEOKDQ8sqVyxMtrzaOF1SC5rrnVzFzcUf/9pcpAc5KwNud/1+DD+RoKZnUGu+1UUFiBL5RH4l+D8qB44wUqlPW7Q
 8yMobLli
 pW4O7+bQfNfGd9p++dHLDxzX9/wn44Dl0cOnN7SuPPEy1uf+P5Susl7Do8VzPvPOMuFtf9VZFcx3Qed94Z2/Kt5/Wy9bKfv+Lx5Q4rvv0R6fhdPoAoJyGP5AgarCvEr/HeJfpvgiLkpMxRGVAdORk3mJQvOeUSpbKSKTsXNJ04bC9O0smz2xqgChvIDWPHXa+Z/1rSbRs9f9GBUiVpzjtKDfzzPM3o4przh+ATUCmkLhsTX70DP5Koxq1lN+G2HjnfJSfJGCzTckpGyLNP+qHLPbuyF9rlM7yrCH/i0aPTf4iR3cY2d9KzYTCuHeIjOAmSk6OAOsOqM5/5+G1rbpmE4asmXUJFowIyICk4qL66sW+FwG1tnT0iMOylBH2+L9TIbubakfajBWCcfZqnhOIcw2n9eHulwPxckkfQ5cGZEwvduG1176xst7idJEOYrwAPe4YZOf+0mfRVSh67wkT/tUh2HGaOoG3zI8kKR4fucIWChQwB8IxXXoKRMXr1lRMp9vGolTGPoEjAsND+JC8crLP+NINAAmR35vK64d19NDdhaF3Qou9zHyzsuHTz1hxbK7CQQkTmC19+bfFlLqzx4PNt4Ni2DQXadOoLxe2/aL/IfZ3U1HBX63hky6fGs1D2ULAcXeNROpGdzyDqYSaMSkr6mbkn4jqZgTjhuBZDPRTIhtuhQY8yu2kcGIE41bV2mcS5VpW0pwoSkvCbSmSNfg2Bw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>Worth also retrieving MFD_RETRIEVED_TOKEN a second time (checking
>files/retrieved stays 2) and calling luo_session_retrieve_fd() with an
>unknown token (expecting -ENOENT and files/failed staying 0), to cover
>both cases documented in patch 3.

Good idea, I'll add both.

>Calling read_luo() before luo_test() fails instead of skipping when LUO
>is disabled (or /sys is unavailable). Save any open error here and check
>it in stage 1/2 (skip if /sys/kernel is missing, fail otherwise).

Whoops, yes. I'll fix that in v4.

>With the patch 3 change, please also snapshot sessions/count and
>files/count here and check they are 0/0 in stage 1 and 3/4 before open
>in stage 2.

Will do.

Thanks!

Chris

