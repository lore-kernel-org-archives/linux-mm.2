Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B17F606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lePA09VE
Received: by kanga.kvack.org (Postfix)
	id 9BF9C6B05C5; Wed,  9 Dec 2026 22:43:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 996866B05C8; Wed,  9 Dec 2026 22:43:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 886BE6B05CC; Wed,  9 Dec 2026 22:43:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6919A6B05C5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:43:25 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 00F2F12062C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:43:24 +0000 (UTC)
X-FDA: 85526678370.30.4BA9CE5
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0527B12000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:43:22 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lePA09VE;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796874203;
	b=XyoyM4QfhETlE08wfdFc3/LpwASFPOruHSKdStEqPpt61Nbe9eCuK08sIhLT6mfVQsjxNL
	Wk/dhvXiXDGSkUycg8x5T4cHHPtdqnu7lFl020HBf2y4i2aLcEPL5J35dvycy6GW94LfuV
	UNyjUAeNSBQ2NjJ0pagXV2E1Yd14qvo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796874203;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
	b=gc9MsX1e1y1ORvgU3O/G7OLhB4Tkuyf5RLjQL3Gk4480/LYdXdigT9me+m39U1q4WRagb+
	T1TG7q2Q8tUkUBbhTDVDLzomnSh7++Bq4N2MtKoMR92l+CtIjdH8I8wDrQtIj2Gn4lClzi
	vLtlZYDV7sc51jR+J91NxdDiXheXc1A=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lePA09VE;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b6fc6923f7so22454557b3.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874202; x=1797479002; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=lePA09VEHUMH/9CplNpBLIyrL32DQo6r/sYEm9Ogd0EJH3tg96BaVr2Z+KsOXnv+qe
         QfhuzFAw5bJj7Q01ta0AC2sZWUQG0Gc3tBMcF+5D4LPfbcNTfM0WONI6PCDwRuHZsPT6
         2lZi6CaNez0rrcUNylN+yf07WJyv9jB6sXzlQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874202; x=1797479002;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=xRvUFTvxnLSwYyeV2WKiPT0rQwqdwmtQNHao02qBRSaGtZmVUi90ngytHMgHnI7xQZ
         Q153PXh+JoapUjeSbgruXNf/4aksov77O046k1fhJFGKyUE+JBYymLKET/IguciUAGkB
         jPNiVjvUbtXCqcs5jW/IYn3qtUuWyVLsIsjSjlHmihBF9dGK+1i2R3tiaNtN7ptCe1mf
         jP0/WNLTOsJytTDd7+rjNzkMGFRDX0WUXHNS8yWoQXFMm1QeKEQ26SAAGqOdp02Y0X9Z
         TpIMTgZrCT92LDqvN+E1Grq3m5W6sF4Fh0lE7++09BkLi7b9xbhOSEH1GovhqMEm8c2b
         5g3Q==
X-Forwarded-Encrypted: i=1; AL+hErG1xvp4mqilqQLKmQwy0jBLJOft6FIexLTwp/TA+D4ty0vJXi9JSMgjCfwW4Y4vMXNWXh5A3RF+OQ==@kvack.org
X-Gm-Message-State: APuU4Z/IDdA2qMSYn8jEOzORCE38DDDys9XBC09Zgn8DYXJQMyLHwEC4
	bLjTrqyYKLZXuc4nRdVBMMwzIoqOL2FGiVoGDaqBHNQhyQNzRPZg2LyZrxyQnB1rEYU=
X-Gm-Gg: AZFdTZed+zM44VfNKZ5HVcZw4+LDGNPD1xaMSjM+ToVNdz3B0irPU9D58exslIBfpkA
	mTlPx2ZJrtYQxQdb38lUKqtU+Vdt2RFSob896+e2gXv0jE8G+UpxQZkljVxtGfYnKnKe5ZVMXuN
	5Qp8HIyNIKwohPL3VeZ8T/cDx9xEYl1lqeFWugWXMQu7Jx96fSXodG6Y1fuBqlhd87n9yNOpaTT
	clTfJeeS5saM/Kdlv4ufHADIwXWQTVg7OtA+Oa34Xlf22QadcySEoD4rg9lCMKlQWNPiQoJA0Br
	hdlON9LlFaFAoxZffDr6lO/AdJ1p7c7MPcznABetQ82uMmgD5pe25ebdB2PQG8cwUGiJP1kD7Bn
	VBa8VeE29j9yNblzd0aq1W+0Gple/NeD+uqV4GYe29BMX1Mj2quREB5V7rXIoR/RNDOZLfg7ijF
	u+yZ2Acggug46hRZmJxlPy7vROrTo/L2mr5pyXR8Nlb3gpJx8Ju7DqEYq/RYY9g7I9+5JM8kggD
	K6Put4iRbqXoP2itr8rOtVsgdN4jHWHSREDmAi2rBMrS36sZ6Y0VipPWpdrUBzWw81xJRp4jxfl
	lmwykgcrXqlSaFCXWL/ygpV9BN4HZ7oFxDHzgh8tv29irr17YKscLdiABD1RpT/tnEv46gQrDZU
	OiW4LkHLO4edNTA8B3ie/GXe9FRiwbZYr9QqG+3GSqc/DkPMDEKnb1rW0JzzdPiQeOv1sPytrxE
	+39wVv9B19piikkxA94tWNz32vkLEVZzuy1L36PkSm0441t7VrouCLBA6IzQMSHEr7ZWNkGHfv6
	TDj4qn1do6pHky1lRo=
X-Received: by 2002:a05:690c:c623:b0:8b4:c615:62fa with SMTP id 00721157ae682-8b735b8dbcdmr17000527b3.61.1796874200973;
        Wed, 09 Dec 2026 19:43:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm18831007b3.17.2026.12.09.19.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:43:19 -0800 (PST)
Date: Wed, 09 Dec 2026 22:43:16 -0500
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexei Starovoitov <ast@kernel.org>, kernel-team@meta.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Message-ID: <axof1Lx_GvDBM5IK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: onbjd8e743pi4p94m43jsi6ggftr8iw1
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0527B12000E
X-HE-Tag: 1796874202-644483
X-HE-Meta: U2FsdGVkX1/QhTFW9+nZ6N8Yc4vhvin33mtpEfli496u9SSioJCFTPEsAZ63iOnFk8ccOd01GlSVjjGgxw0gQpa7HJj+9fhx8QUtGV6T6KOjpdnXKPVeayWoD+uecKqr5f8ARri9lKti8/iKl7YffSF93ZHbz2sc3qsqCXpyOsu0nyG1uo2cXBFXNNROtxKf4Rwn5mbHyArJIeqbBeAs5ZXqw6aG6kW34fFk5MEpBn18C8Us2vWf8KNtPhm7dNuOM447IaJB0076HyCTRu1i6WzdKm40rfs1Oocb7Pmjjnf25r05NesZ9EK2Fxyc4xHrdKfW+H4nohaaxUmW2d+5xPfmBZWNBQ+/8lKJ59tVhqO4alUH8KKrDP3w+zlMnQ8yRvxpRv19a6V4zL+dbYaEl0iyRrvvVVbHB/xHOMeHA43xaU1FTJ+sGNm8YcxMCRSn8etZxY09eoXm+Z11nQkU8k/3RUeP5Qh7CJm2Cq+x3I05vax+lNFtrPuO6f6hNus/XspHRq0SnIEnCmlv8f7oPm/qRkhKg9+VB+1+hXvLMcILS5c8AEJcbcZCv6aasjJjuy4/iVMo60BOTzJ05T5Gv418R9WrjcLVgqhGw4C/u4Dcyz6A73O3xng6re7iI+kgerAkUCBNpNoycQ+JzI7zMoCmA61e1D3AzAF8yNYzEXDwaaDbuojOzyQeGoWP7laaWZCj6NCRPUqmRSYxTL3uqN5c5JH4xsBwffuY1r6XAc8ELTdHxOALAMpYeQ+xdyFBiD1SdrksRaKQGvq0jw23ddf0rXAv8ZHuapwhzvnMX69huMuAxo5zBg6oIln7YC+oi9DPH9WrjJ5F5cgdr/vhpyynq909Y/EC54kAlcXr/oP2eL+NH0z0hqF6PCBnhXN7FZ2k/1iI7WfnLZUKei159kzmFOi4dDOvKCEEnfQdyYca+9loKaVfeBAGMIyfJlBbrtYg8sxxOyZJKUTs7qz
 Odvnj5vm
 0QVVVtGFrvss6G3XkcSMV+xR/9H289TNVgwsbVg5oifUNVkS1g2/Oo+NnQ3pos3dmb6fYO5/HcQiQRsKtKcybynS6SbbrriPsbif20/xV6nVMeY7DhsILk5Zo0gv0cXcHTlBjLJhcjHxcSmDqFP184iUlmtrnQ9dQOygUmu77xT4rIbdqP1tYhIWATMtz30KHNLOXRLSLESdOO92FbKNR/8AmXVDjv4SbnMFDFr9wYokYedDYxDqXQdFHCIe1eY+NlA4SNjKpjAsxGV/dMEys+Deh3gN3Ig6O2AHI4u2lh5Io4jcmBaGePbXE/QeW4hqF8QPDPIFXZ01mXz1PptonATnv5KgBkLcbowtShH1YmZTCVqh2l1ycVAk4bOGrncwtVEQlzPGUByggjzVTvVDBFbxGk4MS8C5nQFcNx9/RJTqRXA26ci8GejlVXNY4PWyVk8p++bAYgGBhS0csAT2SBnw37L4N5yEBdaI3nh/NsNbhDLwj8qABwQEaiITdsEFdtu1nqwvPtwTQwS540Ip3kMWXCT1CIB8EkZAhTNij0KP6VV6+PAdRumZ5fVSnlLpjKDlv0QXtuq84qC/IGf/VKWnbvSIhxPx+GUB8ZMTCeFSJOhudFSyX8wwCSWEaK4Iyr/mH0kblDILDKgowzCQbiSzWK3t6opgIOl5yLeyP2y2W9CqASl8nbxFnyuVjLOwH32kMbnA0LKBxjsKPllMhT3h2ee+BUOGA//4po5iUEduXyPRvy8g5BaUydj4feAbu5Tzm+8Bc4cZkg4N08WNiFjY6S8Z/Tq1OdiVqnGGlGMyKMlrQ9TZFVnVA6ZV1OKHyKnM3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, this looks good.

Reviewed-by: Chris Down <chris@chrisdown.name>

