Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47154606A684
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LPzLQSw8
Received: by kanga.kvack.org (Postfix)
	id 455736B05B3; Wed,  2 Dec 2026 17:48:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406656B05B4; Wed,  2 Dec 2026 17:48:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CE796B05B5; Wed,  2 Dec 2026 17:48:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 09A806B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:48:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8CEDA404DA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:48:28 +0000 (UTC)
X-FDA: 85500533496.11.6E0AFAD
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id A777B20007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:48:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LPzLQSw8;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796251706;
	b=otRrnDy1uREYLiUijjoN3hOOlIU5w8GRNSus4wManO36UWMlyYW7NdT4Ppkz5uROWCzAch
	yHGX0yaaAblWhIySXj2pjBa+JQ8sqcLkjYRcKqzCfomK+If0N37YmoCJR4ji/hBsmDeF/U
	PkFT0VTfnPg39fLIvH7BrXTI4X7XfB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796251706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
	b=SEmuItRY38G6VXg3/Qm+JjzuU8gm2yUpHcaVXgq2olws2eWzga2z1xQ8ziS+y2ltpT2L8V
	aU3jGCNvObwCsamOn4YgTZKah4X3DzAoBJHjJExVjLyqPuT5s82UGuh0+gAkfgsZ0IBpZc
	VDtYyhdWEn/MAQ6Ywoh4yJ3hr/SmxaM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LPzLQSw8;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5c0d8a835so47125867b3.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251706; x=1796856506; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
        b=LPzLQSw8wLEjQIhxTCi8j4c+uuvuYsz5B+ONDySapkmpE0LL0yIcCtPhpy1LsDVNQj
         CDn4UMt0jmiYAwrrOEgEyovkncksD3z21hMDQuloTQ8gU4tnJZVNqilZ5Y4rsPjwOzpw
         UE7bDR76HrKOC2MVM9PX3nZOJtRexwhSfKqMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251706; x=1796856506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
        b=vQAPC//X6qlXPNBTaAh42naDqkqQ2KoUQsmMwsCHV+oE5/BHXO2ozTjl3eG7Y6NrLv
         O1epik7DMWxqa6ImMrWfCgnTOTWSIjOiYP/nebwTuD20Zma+IEKXPnzFk7J0lacY8OEo
         WSGI3+VxjHqxlqDlqz5STTy1eLplGvPoyYG9SZyasd6hfJM9RzYqkcp6H+3C4xBo3rqD
         oJ6EwrHc3f0/xDByUE4rDeYdplZhbGiNW5VMQ0dknyI99pLXiQc3pIrXM6M6tP7uxpOh
         YR0rOUUpryNycL08oXpqlTQXR7TxYeYXkgLEGaS4ZbZVSeGcEeTSbhY/qNZyTjXm3jpv
         RgVQ==
X-Forwarded-Encrypted: i=1; AL+hErFiWhas/+W8LoO2pU/93PA/4d/TKLKHif5OjadbD1i7B7akc3fyK55Xvcop6YLOe14kiQSJaHyqSQ==@kvack.org
X-Gm-Message-State: APuU4Z89lQIz1Wkved4Zz6RvC+vn46JZWtWaUtNyvAsZTluHUR5gJ0JR
	QnOC4yvIjhgABc70f2ZFPDXNoPkCCt+wY0+qbBdv/GwX97laRgd1wt9gnhpTfXXzWM4=
X-Gm-Gg: AZFdTZfCNWvBcb8Jm3S0SZkHRMJDNv4HFDo57KtrD1rugJ1oPKIFJb0zwckjMAggRre
	mg0l8HFalXrFCWMgYJBWxnJW44zN6iAv5XFMibfJpHvZf7wdFge3N1VFjs3yPZKZAJwcJytxzOe
	G4ZHlFLw02FjA3Ya30B+YO4GhTnfHAfYhLL90wQjAlwYU7FvyxvMf/j/Vp1E+AJMwGpflYcvq+g
	AvihmetYnVYJZN8XH3WFD2qHoSiQDf4iq+xzjhaipmhH9TVK4QMo4Sp/0Ds3pbFU44HDcUdIPRm
	vAtK9GmRRNoY5rv7RDvmO7S/VRJBBxWm4+yznbu4Ydn63kMuPFMK+oh017bezIrH9RKi3gTYhJl
	Z6Fx0P10LcXYkoPIZABkEqrL3k+PS3vdsrDboEAhEp6ovnKCRaM38SUswOJOEt+qHOkcNLKm8rI
	qotkap2Bn72tvVTl6iHkxXsa+FOn+JKC9RvJPcc0Uk1in2P6E3SKJuPvHfZ+KFIL1YF0yro9lrc
	lk0HkOV8BZQyHVh2N4Jzq0tB5MSZLFikMuRgcCbHrBAJCxJKxZdgdyCvWYKSbcX/bIteHZ3zBez
	22slUi/9Euier6x6Vm8bnknHFffRygGgpigNngDQT8Hvw6uhZuy8A/ysEySn1ALy/BVvaLbb29v
	/Nido3Fl1eduyThTnJFxo2KN1iRzyUXnR2zJzRo4jdSMAS4omxlpw3/R+pbu2sVwvm0RT4C1y7y
	fx3dm09i7jTPLcC772oaTYrc4XGwMjfEnVHN8noCDqJELiz/rsG36kWdCUFN76OAca06kHTy6pw
	wCj415Pq80HErnYsf8K9M8=
X-Received: by 2002:a05:690c:6806:b0:8b0:e479:6872 with SMTP id 00721157ae682-8b52043a564mr203332587b3.17.1796251704944;
        Wed, 02 Dec 2026 14:48:24 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm165550707b3.37.2026.12.02.14.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:48:23 -0800 (PST)
Date: Wed, 02 Dec 2026 14:48:21 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com,
	the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
In-Reply-To: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
	<CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
Message-ID: <axCgNQE5y6jFX8JT@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: A777B20007
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: nbaemgruokt8jhikdub1bq8yg9gkqewh
X-Rspam-User:
X-HE-Tag: 1796251706-254701
X-HE-Meta: U2FsdGVkX1+SNgJvVmCrjiJWZk8+WcKRfigN0SiuP5hVjfbMvDOclNY/7w8Y1cEe2PN61fUAhxesHETm2Z//PBZJCsdqkgPiWFC6WNBzBE2MJ0rwytPbrNm6Fm2FUrMwJS/qWMgLJXX3pkxcQgYq3VNmL5VdiO9KQO1NlYReblv+5m5f8Wm8wk5DM0m3N2EHXwcxW4d2NbUgddcvd1a0jUoXhGp+H7rVuXNfmUbexlDUraVcmGZ9QhMIhK31tvx2TQgNbBamBr2fAat1AnbSzqr28dHG11nfiez0HufGhFqSRM8ZObazkZILT5ZxihUDAzNwcgNrproOvq1Q+eQSD/izRb9UumMRb+z+8/hXNHt0nfxeutEECxsMOpQNEZsLqdDkRMDLqVT4QUCX/vPnzSqV8WvEffbF1Yn53lEYLlVStbpZgI9kL2T8A7Nc/mN3VqlIDN6W1yIPgvxyrdd82MZa+OZLM1BJWeehBMUl5xw+SsXPipqr9acVDZ1f06fe+YCn0OpjMEawKO/Tfn31YpBViwVSSfeS/MQpeBmvwz1diSZ0s220fifkbya/+yLb82UGebKuR6fy0ygylKcu35+wRdMTux64UxgL0bWf5Hv0QwvQW4ZL1cwsxoyK3UTkLMphd+auZaeL6HJvMgY9rMq0MVkwMmJgvxJJ97pSrm9sqCPHKijrOb6kSbFKhNtJJEYy7sj/SAmPhCoAD8IPcV1MHgfxyvgjsb/aCNmpAx9fETH4N97SDsIvW12W8xqE72Tam+oHd8ypUh/vA6dtGFAL7QAV6uynNMTdbN4QzUeohag6Oimu/gGLJaIPzfvyoOg9Ga9PRlzfPT8McnV+oxIU1lPDsBLb8CEp7VPamlAr27d9DlvoojODaDK8Ap4c5pbhr7vdBVky0dhJFD25aFINASFT1TKGsdX2mhmAqAe99BuoM2P1iGdTVBYhnijS/VIe5A/tl26Hu8hNzqs
 p1h5PeEx
 CAzYdhSBiP83RT1saDHk1A3Htn6cldWq/pASlLg8eNyFDHZoWtvhEdR2hfMU/bOWEnHfhCSeAWmZouCcedmvEQ5CLa4Qu/aKpvpRqF7TUyl0GZSJCE8Q2WtdOu3CYiPYrQ/jhj5TrjejsvlKzbncV3lR/04+UvmceDbTts/HK6XklkLvUbkVePtlSUvin66SPKligWSqDs+TRpQg7tojJ/VtOk3KTgc+4JGzROF9B7g0W9npTpVUBdBMQyN/Dfg2hAFg4guxoWW4Xmnh/Nh8MvDPKzxmVodVsR8YxnmNE/Fkr0D3U+A3EF7N6luYnum9oGZrdLPlp0yWq+2hyIl/dHVcDgOYjfCibX4yl5SBdUe1+iRhhsn1QeC07VcX7GFTOicWokAWBnHIk+e9joeNV0pZKfSeWND61lHgjM1sqk1HXJOgad5JNxAX8mgkwix9q+jjmMrYxB6MH8nH/WQ4Phns2gqMOZ2gI8grsJUshXd/WPjULNpPT721xA5uzXFItujBs/YElfIdpgqMZ3wb+RajfZK+BEqhGeHo9D3/OpYcMZlUrEwJdfoC96FbXfUS48xbF0W2UOZ67lEkBa84Xx31ygf+ztsUvpQK9wCGXVxsgiq13VMXbT7gDaBHuakJirj02stfA1c8gXa4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marco,

Marco Elver writes:
>Having pondered this a bit longer, I'm quite split on what to do. One
>option is to leave as-is, but does knowing it's constrained by EXPERT
>cover the case you were worried about?

Hmm, let me think a bit more about this. I agree with you and Peter that
losing x86 build and test coverage of those paths is a real cost for the
architectures that keep the option.

Thanks for reviewing all the versions. Let me get back on this once I
understand a bit more about under what conditions this was set, and why
some tiers are using this. But for now feel free to consider this not
needed to worry about :-)

Thanks!

Chris

