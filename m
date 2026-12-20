Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52816606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OHupHoPq
Received: by kanga.kvack.org (Postfix)
	id 159A46B05BE; Sun, 20 Dec 2026 16:41:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 131116B05BF; Sun, 20 Dec 2026 16:41:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0201A6B05C0; Sun, 20 Dec 2026 16:41:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C83B96B05BE
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:57 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3E4F7A91D1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:52 +0000 (UTC)
X-FDA: 85565684064.10.B071E42
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf30.hostedemail.com (Postfix) with ESMTP id 58CA080004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=OHupHoPq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802910;
	b=jwmaYy7FH7h5HzfomoEmV/WQRsh5AN1wNphCHsZae/CvdRoFfFtIspsJQsbjHIjUdaGRBQ
	PCg+QAjJ8eagYYZ64u2kjos6KUJ6wZjsF7W0T9bWXAMcc3XsUSVOsq+r3S2uxA4BZSwDt+
	tRhZCyFPNoXr1KvJK/EIRv2EqtFj/Ao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
	b=3VGoY7RKs549Rua45YMDRY5yAQb6S3gB5IoobtvXmfiXesxmBJI4qTlm59AJz1a26VWuj0
	xURBkAlb7T6uXOZGXXmQ7F2NFv8DMWdSJmr2jY5EZhqHdNQ33B6PuEMCThZbmhcOT7EE61
	g1k5ub5zG7fshwH3vOVLGcVDrVIqZXc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=OHupHoPq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so31438255e9.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802909; x=1798407709; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=OHupHoPqeBudK5EZ6r/d7xL7weduCUYuQg0oyExjqTSAFEdLI7m6LNdHUlArOQAht3
         r/YQim1WaXHYVhnpz6Z6DAtZCGdUowX+Dte35WVIai/El8AS1gQ3kIEXkAEgxRy0/FMf
         907qq5tQ5LH7jfRMZX3Bun+AbCGSoVGpZxnkg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802909; x=1798407709;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=Ov8NzXu3cPauLf0vsvPWXBlRCLWlFub4u72cutIbfeBGf6vTkZIRRq+/nfxMAdY/yx
         SuMXPg21bNrYHyGQ8PBSxYUdwNhEdeZrqhcjJcSrYwteWq9Ldj0Vd+3l7+h7o2tqefAX
         OVEppcbcifEQrMWTWFdYL1l5V37j9bhwa7hC1D6BkRvA/TokdREWim9stvBs5HCeEn4w
         PZIO13PK7XStejM4ylJ3eEbYowG91KBwCtWa5Sn36zVsDBZsUA4ZcAw1PO/Qsln+kaM8
         oODFz1hKS7iQoYGL7NLd3ZkJSwpTY9ry8wp4m69Y6ljy+1sjMDnlwdDjXGveOBTmBwrZ
         udUA==
X-Forwarded-Encrypted: i=1; AL+hErHwCtf9IYZWPoul53Vos7tZnsGN4ZRRurSX+kaaVZILw5zBW+L3mehcm0LCga4PX7tVqKG5ro/lYg==@kvack.org
X-Gm-Message-State: AB4q+uEwiYaNkYyeeow5vqA3jtcfbqQZkzbIRn206jEuITyaBuMuE2ZJ
	vjfTvOx22NUyjDhFaPwI15hkZcz1gg+ymUR7NH0Vb1wpsc3Qb1b98KWTP5rB5SzY/QM=
X-Gm-Gg: AZFdTZc+99pGY++VAn8qVPmWqn425W3JF+ndJ7HIP24UGtA9zLtfF/cdc08wXoTjjb6
	dkQDl6GwjAKGM5IOREcK685gj16WxEwq2u+ghOiGCjTD0g3QtUB6fbgSjY64i+SkX5QZ+nMtf7F
	fzBz5b6CivDrKbpVn41EhQD9EkwEun+3RQCpmcl91e+N/T42SdccTVN4rro2QEYUN7gvVhsUOAu
	2GTys+nNJx2yEzK/ni2b5njalZ8ku7Otndm4XITLZsTJiJIb/E4P7tlz2zfGt+rAcM6S6AtqCXM
	1+QXma0P16RWLU+RuA/1z2osXbNIR6SviTx1SIgw1+XfsxEN4mfv6ycsBNooht9Y+MWdZ8Bhdtj
	MJmMZ3u7p3URKUigNyRQoLUGI7nwYXFm3MyzEXguRrOK2VkoIOITUJioFXlXiiNTG0CNy1EebjO
	3jLuXDbwFwYvwfAQc/kNDiMIYyXT+7QptWJnD/Lw5mB8kCrDotVjWRkhsxDE4Dkw8l0cfYbTkT/
	bumJ7rBo8KCgnRjXU8xYntiTYsh0zLf9F+knUKc0hAV21pFtHH4cZXSJydpE5Ph83SnpRqcjOs/
	2GKxrgi6pMlI9YgtqoeHqYI3btyOeCTirLMZ7M/crk0N+PQwUKjLM/39pPyjefDTKQeynRU8une
	NlBFgao7SBdzfe5yd3zkFY0bKtFid6VQFeON3uxxwj6ZB223b0i2VTcsHQ29rteZAVHd4ej32x6
	QRBr1LWZgLYL6sN6yn6SlHMbdNIWTcrL/akmyUSsyykzkT428pW7inNP9zi2G2gLH507eNrHFzc
	qsnKzyFQfT6XSiW+a11/vA36hXF0GjgpJRss0QVrSE=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr67571855e9.7.1797802909153;
        Sun, 20 Dec 2026 13:41:49 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm13326307f8f.9.2026.12.20.13.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:47 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:45 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLmfxB3vpBwNEU@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <awyHcLHeKAYz-8-0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awyHcLHeKAYz-8-0@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: uj8bgj5ufefh8s481h84ow69hkyn8gbq
X-Rspamd-Queue-Id: 58CA080004
X-HE-Tag: 1797802910-17486
X-HE-Meta: U2FsdGVkX19uSKWKFm4ZwF94P42luOfQEhPgb6RzJx6UqiUwcUWQ1eqIA9F4+gV2PQ9R9rK4hXyHb9T7lbOKL5fzoTrupdgHqSV5WzHjeyZxB4khv18YkZd1shoXj2bg5VGzs2JAaQNCRU6sEi0WoH7u1/ngtuTBjl45zDWsIttZI/GVsv8H97Z827k9l84RixC9SsyCigzJJYUJyH5N+bWfZNjB5izWrCM+mb01C8PR1LLlY2DJX/glgfceQsCYXbBj1kmzVHa1Aqia+fFBkxZpqdib0RgU/x6QuKs2fYL4goIMSzGiQgrmzhKUFkK0ag3D/gpc1e4O3kFDkKljwwnE8KcFXXBn3Rcx5rVBqH4asei/X/K6KiXGDYck3+oBxwZAOnE06Qeh0ChHXCmSwnfCbImLHKjE5Uqc9R2KycgyAlkTTiAA1we5GfqB5CsRQyiG+4TJyUt8pVWrpMEVXssSfPLhch4IhyTgUEjh7sl9ct4RMu9sBzbl4NMjwtuyjDbQXB/t5PY2JkTbmVN4VA4s3u5tCiqoeXaGQl2Pz3ofux1+l86dQNQ829xagSSLFgOpDWeVs9QWkIqu/fsHVLpyhw64R0K9CuKfy7e/xYbfc9LfauwALsXw8PYYOImssDgId/ct4aZTMiIz4m0uTfdbDjKZAvIqQY2QpzWCOGettSa40CHa/Wkcnev4TtIdJNClvRjqiQtda8w9hIf3HOAjwewPqRwqerfSQSwqn/jU0ZuizDcbeQaLG3FYQuKZaV2TbidiDnSimLj1NdJJ6jTg9UX2xKXAhI0QiCUnrnJ+pnxl1rVsUczdKYj2DaHcnY6+10scuolGs+XVil+EBlrDMTHnVXhb3HAPR61ZYwvwU5XZ7lqd62dzVUDtg6Jwy7tb9WAyA8wIXhpUQA/FbCr+GEAliCvzW0w5oITHon+zKwEc86Q/fNlYmbhas7py57p4Dt5kAxGP/urd20W
 1VReZj+Y
 Hfvw714ly8irYEjsgHyAZkHQgWQLoWCyrtR9rE8i5iOsGSRnyBcE+rmRglv7a7lSIxA/kDEB4wqYcD3/+/Bs2dW44vnLWzexEEzdv1+caq4Enw2EGj6lu3tV59H1fY9vJPwvJWEdwRCODGZS/ZMt4fnAne4M7vsO/zfFsu5R4olstzbgVwC0uaSsvND6WZS+luUxTYZNiEkyWhWBqO6Uu6u9t8Kidm/ZTt2+X888kFtcFmfWVl0l7uHYWM0utdc/2MMB7Z19nRZktcpMI+QByYGeHNMklRbbD1QjM+MJJooQjnaTWlPgdcE9iCUh/+orZigA0TTaNcuXWm+fcuCBVdPZfku9sdfYdUpHK219IKF4xs6JXOXYMK1pY4scmZdXzzcP861nJ9S6V9nvHJcVJH9LlIRpIOoxuu+TGhlV/D79deweRguaoqpSLOk7hp1Fmm+1uLodMG486C26kAKpMrN99+LDYmgipf9f0MJv5YZgZUwqHWQyRgLQ4a4dki1x81nZ4EShTK4aKvmOzkAxSCEoqjO+17Ojs1dlQc71RynrbObHjoR0p8kalsOxMiGt+2zB42444vFTiamL7AeV48mjZsuKepfi4DG+8g2ppBI3WGm5agV3axMwMSOaTUr5XC1S/9GPCJsKOaBM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I wonder if we want to link this from /sys/kernel/liveupdate or that would
>be too much?

Pasha would prefer /sys/kernel/liveupdate/ as well, so I'll put it there.

>> +What:		/sys/class/misc/liveupdate/incoming/sessions
>> +What:		/sys/class/misc/liveupdate/incoming/files
>
>For instance, I suspect that 'sessions' and 'files' would grow new attrs,
>so maybe it's worth giving each a directory?

Sure, v3 will give each a directory inside incoming/.

Thanks!

Chris

