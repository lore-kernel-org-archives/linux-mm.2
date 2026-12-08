Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3390606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 07:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=JHNjzgDk
Received: by kanga.kvack.org (Postfix)
	id 96D046B00EF; Tue,  8 Dec 2026 02:03:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9449C6B05B0; Tue,  8 Dec 2026 02:03:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85A1F6B05B1; Tue,  8 Dec 2026 02:03:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 639146B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:03:59 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E652640C01
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:03:58 +0000 (UTC)
X-FDA: 85519926156.15.4AF720A
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	by imf02.hostedemail.com (Postfix) with ESMTP id B6AEB80007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:03:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=codeconstruct.com.au header.s=2022a header.b=JHNjzgDk;
	dmarc=pass (policy=none) header.from=codeconstruct.com.au;
	spf=pass (imf02.hostedemail.com: domain of andrew@codeconstruct.com.au designates 203.29.241.158 as permitted sender) smtp.mailfrom=andrew@codeconstruct.com.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796713437;
	b=1akUaHGi6h2TEoM3zpB6zOCFGbBTpP4A3J2mttPkQLLLjje7gj9rR+v0ElWqGQnZpVyQpm
	y2HmOI5+WPlj4hlUpA8EL6yDVadtWBeM8Ab4zrP0DihZP1fyLnNLXsc5BYl/NnHNzCi0NE
	PXkXkfVcc+kyFjRkRvE8riIpHCkGSr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796713437;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iaduYdrun/EGm+MBy8fSy+mF6pzVI+MbFL/p6ha8098=;
	b=WU2Il8eodOpGHgM/i6M0AHC420pmgSzp4WlruuPC6OTWggSB+Dm7FwgGcRsJA89mshaQkF
	aBBWiYriYjFHq5DzbSuDke+4wfH0IjOLrMjDNPgHit/gZ4e76tg/7Ewwu3F/Y1tBUA8LD4
	drVF55PvTP6W+V4xu+rTnVz2NPQYm+8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=codeconstruct.com.au header.s=2022a header.b=JHNjzgDk;
	dmarc=pass (policy=none) header.from=codeconstruct.com.au;
	spf=pass (imf02.hostedemail.com: domain of andrew@codeconstruct.com.au designates 203.29.241.158 as permitted sender) smtp.mailfrom=andrew@codeconstruct.com.au
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796713433;
	bh=iaduYdrun/EGm+MBy8fSy+mF6pzVI+MbFL/p6ha8098=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JHNjzgDkIJax1YThjDoIkw5hdxxuMO05GlNBxAa3rRpEfpEVZxYAkgjA4oJRNLz2c
	 sqGSqnQGiApv1h9LLsmwAjTomor4RxThfYZwJhi3zOTS4lMXmEHU5uG3U/lQUUFEK3
	 EehwnTKhpEr6w1Rm1Ntd3osU/mfnnvoY+HW90tKOaGgB3onZN9SFOYqyYt//ZjDTSi
	 +R8MHNKpiDwoFqGIKIqLDCbhL5qeWe/IiV2mnViUUqVBclwapmwsN1rU0itX08bsQB
	 aV2FVw9K4qtn7ochBkhkBYQ77jAbQeToT/BVxEH1p63MigAPx3B82Xu6vG4kkpioQ/
	 1A9CUw4/7Yp8Q==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 56F056062B;
	Tue,  8 Dec 2026 15:03:48 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dmitry Ilvokhin <d@ilvokhin.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
 linux-leds@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-hardening@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>
In-Reply-To: <cover.1793027261.git.d@ilvokhin.com>
References: <cover.1793027261.git.d@ilvokhin.com>
Subject: Re: (subset) [PATCH 00/10] treewide: switch to __nonnull_args()
 macro
Message-Id: <179671342830.3873934.8249177906384712025.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:33:48 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: beyf9nq7ni8d4dyk65y1kgtf3qiqyrht
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B6AEB80007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796713436-661887
X-HE-Meta: U2FsdGVkX1953TAnUnCUykh3txGYzNtOa5mCTGV+3O3amJ81eLrxqoKV4EqwqioOE21xDZs4qcFaW7cqZBrRJ1Y8k6C8RDtRlTgNOeDoH8IKwLKjuECV6VhhG9ftGuDGN9nEVVjcUAB/Jy5jXIIYWPL6iGu6jzaDng8C/BJnSi16xamRUc7X/Ksxdaspdal+1gKuCfDGgccmr58uGViKysaM67JPEVaEx1qcSFeYL+lo4OwMiXVQT6eb/7G2ziG3vLINHitB2i6ZwIT/Bojhl+ikcbhE2zbGKIF/bFps93n6qVhvURNV66uNQbH0N02gsSxlavbjainF/3riz9iuViXZXPm8SdOgCRQavcGL5FpM3EWQvSEsoivQn8+tpr17HJPzoJPXBaGDJ/BR/cQn67RO8K5FEE8dhP83tF9Q9Uo83YWFI5VqRiFmth2Mn2vPq9QPEmDf8CymS+p2myhHVwTreqL1nr/nLNVk+0NY8OFnXB0dpznZtp/Crf+I05u2x+A79PXtE5hInN6JU7ux5uDdllh9FZwaK93wzEhk+a8xaAeyy0yLEF76aA6rr/vCQ19F7B5TrWjUlqO4cGUI6I5GqStxREViLqs6m24+MdPStbHNys1bA/lO/F63gmDvKs1PjaBX/zkHPIVoRalt8GVUtrPIJnGpUSMAvNNjpOl24VWiF19vaC4MNC647V7LSra7Yxb5ep8RPh5Zm1Hp+/MMHprGMaocZFNSyjZzEZEjho3JOT8/piufSXCBjVUpikTFEo8/vRUvFCHCd1xUuv1ZBQ0GzKMCYPs6YtJOkbo1rYnIczVurKzpH9MEA2btUDqyOmEVE3+KMPYCjUs+STsFnqixdwFbDwE2fkPYvoh/PBDiG20FrZS8lKeKDKvycjjgeKd7+DyiZ6+TGAowLlwbK6OI4REOEPwj08H42w80uQnhF+WNE+PQEVM40XMx//YTJtav6TM3kw7iDIj
 hPZxxk7G
 4973y9jOLDq/9dpRI0QzGQWDGNH6ELb0ANDBKaZ4tcdnaY98rV/KvZP1Y8BB6RFdEoTqKDxfcLPNG4yhlZEbpvtUjONX8M5XgA2//11MNdTDZ4fC8mjaX6VGwo7ei4JQF5x3z4vutMNZ/B+7ZlrkilwOrLWvaSnAj1wFMt94LWAbncs1WXiKYYXUTNHg5CvnubYG+T6KBvMihGmGHf+0Df3p5ursPbMO18cwlj2zuOBY4JVZUTdOin+M8DPrnefQMr4nx8tqdTwBF0t98xvACmo3w/IePhg1qiEvudIyAmIV+sm4cpsW2nM/Y3lZuw+KFwnPHEEiBbxMIrZ5+pszBPgx1bsa5M6P5wiT384Z/p6GsReZ8P73385bbiYQIXgSXjzxwFwUPazcrSN3n3rX/GwsbzdLXgHb3HPItsy3LbAgICMS74qesssKzt/m1H9EaY1i8fIE5wJ3OGT+UCfPhMZn45CVyi53phWYrDEBk2WkhXXY5abNqYqD3n4tRlaJLJ3+sOkTkBK2lSJQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 28 Oct 2026 08:19:39 +0000, Dmitry Ilvokhin wrote:
> Commit 22302af28d3f ("cleanup: Annotate guard constructors with
> nonnull") added the __nonnull_args() macro to wrap the raw compiler
> attribute, keeping the attribute's quirks in one place rather than
> open-coded at every call site.
> 
> This series replaces the remaining open-coded __attribute__((nonnull))
> users with __nonnull_args() to standardize nonnull attribute usage
> across the tree.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


