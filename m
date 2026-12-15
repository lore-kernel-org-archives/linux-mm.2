Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A257B606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KVtNAhlb
Received: by kanga.kvack.org (Postfix)
	id 9624A6B00EF; Tue, 15 Dec 2026 16:04:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 939936B05B1; Tue, 15 Dec 2026 16:04:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84FD86B05B2; Tue, 15 Dec 2026 16:04:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EE2676B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:04:24 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7EEEBA84BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:04:24 +0000 (UTC)
X-FDA: 85547445648.26.B30B2B7
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	by imf06.hostedemail.com (Postfix) with ESMTP id 3E8C2180009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:04:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=KVtNAhlb;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.48 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368662;
	b=j+CMiLFLfVJLCoxqGSeQjEIDbNm47yXRaPtEBDG/JcDBMy2EKNCfBXEF0ZejrV8vELBNtL
	J2mV9Q0YNwbVK0m2IaPqNvDvDAczntiuE9niJHT66APTlMcK1wHXoeufV6LHqjOhCqCo9r
	P1s8kfmshmeBScfOCWZORuybBEVRJjc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368662;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zdA36mdFlmU4aVjbbvlWPsH8lU9TKivmvH4n2YefqJw=;
	b=Bz5Yhz/6RulFgwbUod4NCYdk5sOB4su4eKneqN3U6xFNJZDa5jZOIhDjKjLdRl8uxtoVIv
	X78Cv6StbfDS9ydRZrs8A7f+Yqs8pPP14PXNDN4s05swoDvBlHasje5qfY16ByJKRcarwA
	2fLwm3dMI77kQuKQc04ATIpzRi/l3aQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=KVtNAhlb;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.48 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so204907166b.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797368661; x=1797973461; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdA36mdFlmU4aVjbbvlWPsH8lU9TKivmvH4n2YefqJw=;
        b=KVtNAhlbCknIlI50GEQrYQR63j5n+CRCRclyOpnOhDq5anDLyYfw/Ik4YIW3ROXsdg
         AlUesfNuJKP01pyNslBCtFkvWl0zlSZrC32/IeOHh10JDB2YKw9hvyy+cFhgxeQDTwcG
         c0caWooOyTaTjvBpDu5srxmt606HVputKMKbo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368661; x=1797973461;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zdA36mdFlmU4aVjbbvlWPsH8lU9TKivmvH4n2YefqJw=;
        b=vLGvl+Wh4vm92Jm8EVSgg+FZfuIuzuXf68too9YKfnWXk7ejoAJhEmdHyZ+nH/eFjR
         8hnPB/AotJdtFe74oSKh6uesbe0XAionJFblYD+OGi/6ur4eNQ/0qoWCrQLWj9aKBSfV
         Xn6j6J8q7QtHA97HLNRn+4sxC2Qm/Q7Mw8Hdnlm3KgJeNuY+oFeo3SxfmHxxCVIFchmr
         FBUk833mJfwyE+MXSPK3wSyndkf7b0x1CMmFuJ77KE1gL5pA1+g4LOcWa2WuqLdDhI/u
         fzEjZoKC9y9mzTQuTTvqXkd4UhvzDjxxqKI6+S4TB3WNuQ630GwwHXhrNma6Wbgo+eAa
         pqqg==
X-Forwarded-Encrypted: i=1; AL+hErHSP2+puLuHmkinTro/wDY1BwgBPUF0Agpw8UXjOpBkZL4JT/tMauGawd8Q8MGdIdwT0wwuLsboDA==@kvack.org
X-Gm-Message-State: AB4q+uEGhtAqe3BaazIiQU9GnV1gjQ0eJMSEmIQdFuySKY3jDTX0AqCg
	cJ0j+f3pdqsl0zJCJmrtp4qFVMrDp6MEgx0AztVvZgJCzXg7b1btZj47+ymznglMviBlwJUQ6sK
	HzmNB4DjWVA==
X-Gm-Gg: AZFdTZdMsqNW26UfviDMljUz3HoKcJEUqAt95YeW4Oe3VwIFs6LS5V8Xy298ZVrskUj
	8zq4jA7ruEJ/Vqw7J3GfnFHbAfrE/q9RL8lV/5cm1AugJksDIeH+7bcXaAo+71cz01neJjX3Vdc
	iuYbhUH4K2p8sdZi9X5tAiqGUQWflyyIw5xrWDxrgmjrdlbUdu4cCd8fMrvUfgMTG1XcB8h2yY6
	TUuTNKqv64k1tQwMAt4ciYM5mG3iRHmHwmCmjtAlcb7r8ljlisvRwPu8qv84kwnTU1/9TL0j+8R
	FkgTcqy5f07DGGqb0n9oFSBEFvxB+Zb9qg6cKjeyBJeBdWstpQ61YaQIo25QPbSzaCOGlCGki2T
	51UyPR+FWqXL8MIgahOV4hsDuYoxPOPgjSeLuOfIPgiG/vGsLzCUth1/Gwu+XSkshxOHWouiQ7e
	eJ9AGCcxERTWBPXGelYIIcnVABX29BU7JqdIMjFZ1p9XZfO4ZwBEQ4x9ZYijnVAu1707ZhU5ZqL
	bPmCQbD0X62kAPEd66g4kTd+jQPVVS7+wNjCoDudUdyckKRZi0cfsaLZDAxL7B3mDjibIv3wruQ
	Otwa5vAtlCCT7oRpRYXoqI4KXRd9owoJVx+TzlBa+judN/CMRogBf11GtVuZi6f8A5gGm9Yq0I2
	dYnE=
X-Received: by 2002:a17:907:3e8d:b0:c55:8c17:379c with SMTP id a640c23a62f3a-c566e22e9cemr79640866b.2.1797368660375;
        Tue, 15 Dec 2026 13:04:20 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb165bsm14202466b.33.2026.12.15.13.04.19
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:04:19 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so226727266b.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:04:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF95BQgM9Vy4Y7ym3S9egv73FYrU4Bu6AUxCRj4ZCpbz6swp/MrFSwRgB2xj5xWmGdU2nOeJTdJdg==@kvack.org
X-Received: by 2002:a17:907:7908:b0:c51:df9b:8836 with SMTP id
 a640c23a62f3a-c566e3f2238mr72602566b.8.1797368659121; Tue, 15 Dec 2026
 13:04:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215141331.35341-1-mason@kernel.org> <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com> <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
In-Reply-To: <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 15 Dec 2026 13:04:02 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
X-Gm-Features: Aa3M54rmvDcecUJxwPqi_lT_j5aeVQpCvtCqXI5oMofiEUZyKk-tdNJoxBQ5bVI
Message-ID: <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 3E8C2180009
X-Stat-Signature: qn8sbzesgor1xcaim5tamcziysrdgje6
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797368662-458338
X-HE-Meta: U2FsdGVkX181WExJzYE5EVHsQzLyKuNXZfWQlP2pYGjY0CSZnF4rIgsLmdIsfTilv+ed2u6gTnRyU8uXvgw3EtsBfVp5dyENfs5B3bW5xyma3ZZGAGhq9JxrgQDr/S8JPCfaqJa8YFbow7Hwjt8J5JtYHyVCmXJmO3TIANBveiEUcWxvtx5qviGv3YRWuALo8S4sprECSozturm2LhggfBfVk1Q9QAtFXkuJGhsO1VlZRWiG2pgYEoqZYUIxpacV7tS6NUEfuNjsJUHVDRubiuGfjhyi6lggMuAtD+nXqBtwoQAF0z2fnBRkHC9m3esf94EsJ+NK8m42NG/CJkkbZ6DDUuOKDvhlcpobBrr4QtcSbTLzknW5dalhQ0wfgBRM4qV0qm7pVygrxmszOrAy2G1NLx6T2jlpuMmAbqV8VHWNLJLLdD0FTaB+iDRCi9yoUgM/uBiU4nCzv5YespzOpHKxQ3/X04oCRhuh5Djlb7ltcBMEWFyTOAS5ehM+rMQMAWhJUoJ0AQnkHy+94evIScO+lqYEZwGLNenfcbUUUjyZV4tpChyttHTjfh/vjXkl6le21u/mvqLyvqxFlJk/Zkcccg33XGBvIBuWeh8TNIFqJtyHYxG7aoWX0t56kydZMYz/SQ3glODlhxk8WEu/QXoO9tF02kuf8m+ZDCMZNB4mPMQQWI5mBySmskvCsznRAQgy6r13WtLGMsQlE2Zpy476i48dIA6HlxuziV9G7EPEB3aTzYwcKPQsiRGOuFMlygyi2BbForJI7t169uhMQqYWkzC91NDcihgt4IwMt46Fby03+kdzt9+5AvkUAbtDz9ADS8Dw+eUrBCeT5V4ufm+hQQ2SWzeGe/TQzNrKCwKDWIxObm3hL8fylObc+P7H+dL5OcigqTKWGx5S1zsiQ7AM9G6Z95x0sEEEH5g9XZ53XQCSLBRscSSoFqNJYUrpyLFmpBGMSTN1hjQsJl9
 l1ZEJPWy
 1AmSNjuw3265RWmpdADTI6/HaA20//n0T32jIkqtb31+GdxGMyPN/0rCf0B6I/nZAeHrIdV6E9ueitVkum0fJI4op6k8KKwnS/B9BBGlgkIiDpvDezOx7z65UaMDOa6ea7M9rv+VZxrOup84K4gbAxBi4DyldviWsy5nuBJ4f7xOfPvHervUognSsyHTxY2zXZhH2PUoe04diwDONULInZHaotGgG+5yNvxHtQpXv/yP2a0d/WEKcmx7pQ8IlVgShqCRJq+7qQny8RnlxEEr+lXxv2qoREuxctbD8Z6TTV/4ungnARVmuE+eEeW1OZIPGwiUPIh1hpI9qVVhrkQfuT/g/xl/mzV+41rg37g3/AxE2QWVi9LA4YRal6oAggsFVm4pNCdo0F4Wq82Y2Nq4yNoSrlSQdWs7x5LgD8NhxscL5D++MqtB8mV7XpYTvU8P4DY4nEcVzaw8qTymWy7tbEy/IARBlRwPyfuiURQpDTMmOSFKQKjWxtmvusgwuObG23uzVUgo5bMrkzunlIqqs6w5Ryo7JkXbGpguxDfbdrwTdm4Jeedhjkfx9h7o22vBqREmKWJtMGVni7n+f8QBWJhprbVCwrhzOunK1CKtR3InNfGuGNKpWiDuq6yR9eQamScNHMT19NXPCKlZy/MJVjRLz85h/UvMlyWNb4+gjPQ4ibRKcJSBcf/KU/Hfu7lAC/dcCUs51d1iLTIepakJfPqJtFWC128Jki/tdXSE07DUfYXOB7FIT6MUbXwvyl3xvVgFh3sEl37Aclx/vHrLUwPGKnaaGxG2k5qIUgozEOuF8cw4M0ojAIg4ZgT2y3g2aeG2MkIYzEzREcKumoEUopmjEmL8AJ3/jXNU/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 12:34, David Hildenbrand (Arm) <david@kernel.org> wrote:
>
> I tend to prefer my simpler fix (don't split something that is getting freed
> already, doesn't make any sense to split in that case):
>
> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org

Well, that certainly looks smaller and simpler.

> As an alternative, the reworked original fix by Zi:
>
> https://lore.kernel.org/r/DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com

Well, I like your simpler one, but have no huge preferences. Please do
send it over...

             Linus

