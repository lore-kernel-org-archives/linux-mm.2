Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF570606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ULDLoKNU
Received: by kanga.kvack.org (Postfix)
	id BEDFC6B05B0; Wed,  9 Dec 2026 12:38:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9E2A6B05B1; Wed,  9 Dec 2026 12:38:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A65356B05B2; Wed,  9 Dec 2026 12:38:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 84D656B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:38:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 17B241C3788
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:38:41 +0000 (UTC)
X-FDA: 85525154442.14.AB2E0C0
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf09.hostedemail.com (Postfix) with ESMTP id 27A97140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:38:38 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ULDLoKNU;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796837919;
	b=d/eNQEDa0vei2xFWijpfOmzj84Xn8Bz9qQL0260qtjcRBlmGbRsunyZy1xvxZAbn+HrsSs
	lCoDLObsfAKrobuTthRjVRi+D5P7ml5SdaRg8Wht6dCnNH4upIjp1WoIONEVpdK7mrdgNJ
	bGDqemOopE1kTYgscESPcaDqAoWRLFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796837919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
	b=OxdePd7n8VvTlB+zD8MJjkd7QRAQJ7+Wx/4QALbq80b3oYde1xa2XhhJKoYTGnA93AsLQD
	PXi/1pwrFOizkWcqvBriXrn3ctkhxg7n+s2wNyqzuXslx628HA8wA1/OsvnRUX8sxtblbs
	XlFkXm3VSP/xq+Szzhjl2824beh5aFI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ULDLoKNU;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4cd576f2aso8220047b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837918; x=1797442718; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=ULDLoKNUaNt6mQl6WF9tZZY2R9WQ37AAsKebJX06VoIngzNrpRsp9MDZdv7Mzbi4KL
         5MDGo3SZA0/iZt7q2XhJDGXW0jreIYp+LatPhqeKEwPkYbOzw9eafA0smyug3jns0s91
         YaUUWQatnW5ZEcaD34qda5qUUjEujlmQXexSc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837918; x=1797442718;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=a2Ocdz4U4UX6x0J6uR8FNI5Ku69igR6K1Eymy5OO34V2LWuHRhtpKSRlDIAaguFn0T
         rhgNFhRaqxMDkhqGUhMMdfL6DgWO0dCzhjOe0HmtiXMdy145yWYmylzaCbLsG/M8zbBE
         qdhCnzkVDkKGNAKd1s6osnpnhjenPBodCwitXNH6ywgDyK5fuCBfnTV3aQVj2hryF+Ok
         ehBp2fnyU4fX6tKvCiWv93CwG1NEJ8cWJulA5XdILHtoEK9cG6/37TlQbClEh58kM7SR
         mSlTHT+NslRlOozBrtR4cmFrsCXMICmIBO44BoZOsMnOxfDxB1+MFXEUmqlKCcj7EuT/
         zesw==
X-Forwarded-Encrypted: i=1; AL+hErEmAoMKl0ddQuGuocF4rdRR2HVmqvbXEnO3uSDNx4qK4e24lc9leQtvXUYrl/d8x+CSwZWYlk/p1A==@kvack.org
X-Gm-Message-State: APuU4Z+PcJwbEu38PDqbmMz3k8Km8H2VhnZv6LABORCzlfmyqrzcRje/
	ulndIL6bGY5uJVzu/nb7H3BZziP6DnhMFcybE4DQ97ujbm9OHg+DMqP+3bca2jURVbQ=
X-Gm-Gg: AZFdTZcXMG2feIVMJOF2uNqKIKwf9Saxf6mJmwEHNj2dnCZv0zqMP8m2lKkI+80b5AG
	dwyMZ3IWe/wW7X6QpWRgGmGVVhhDe5AKhf7RQP+qSjyYMjCEDpCGqn7G3FpZGvGE4BsGSItKGqn
	QQRlT7t4hvIESY10gNjhe423OhcwlLEDV0pF7DkX/whk4it+gVKZNHpFlieL+4BLyjWedy1kpN3
	Fvwq7oCqx+5G1QKb5mw5gqQG8p1gWS4sKzsLidA3FHp3l6/p5Tx9YrclGuoArZQrr6lqFvxLP7b
	ECohpWmFNOaOAxSR2og37txh5jx7pHgPI+v3dBgCImDIsZOf0zl4suxr9gBZlhhhaZzTwfBYOkA
	cDcizTDUH70QAWwOQ4nlm+Xu/TThq0mRqtQJEXT7upY7zuwbGNvYB99Cu0ilqURla+xT05VL2k9
	bKN1M9CtTk1C9Ces+6gZ4OvtzIOfDw46koCTBM1ZbRyec7teyGBssrzs9eTkk3NpTuqrByJY67Q
	1W3X4zf5XsGh3tYrs7IhIozFAVT2s5DFurDgQR2bIQzNJmMPZTV0tdLNN1t6Ak8fTLjQ8cA+in/
	vXn2MkGjo/jrfqQAcRq5ayVaf1ZHAwfdAxwXKTDCz7YWfr9Vh1M6qn3OXOBOUorRvWEY4iMOx9U
	vqInWeNYiQtV+LD9fEUMLv85HzRJ/Ye2cl9Tz1uLCr8Za8VIfjWI5xgLl128xx/shk531oizbFo
	gXGTaw6F0wJ+0JQiQZBsG4uRsYzbeboke7s5DMCPWL7YIya3oPtpaAbk9ztDNrvSzhIyMeHxA4H
	4GEm2QZ5lJSoA8fQ/Q=
X-Received: by 2002:a05:690e:484d:b0:67c:2350:fa6 with SMTP id 956f58d0204a3-6802db16fd4mr889240d50.47.1796837918098;
        Wed, 09 Dec 2026 09:38:38 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b83sm1581336d50.16.2026.12.09.09.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:38:37 -0800 (PST)
Date: Wed, 09 Dec 2026 12:38:36 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Message-ID: <axmSHD658nhKrC8r@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: nfd7cpofdpb33h5uar5hcn1dqq7hm5ng
X-Rspamd-Queue-Id: 27A97140006
X-HE-Tag: 1796837918-954075
X-HE-Meta: U2FsdGVkX19nGJ/e3DUIRMmEZRUOPfPiQrZEy70i6KC/qofO41eGyUz+7BwGVqzlcZRTzd6RRUzczxZRY5dZmTB2UBLO3xb5YkLLM7QOGvqWRBQxosIo3vt5j6pkdT1h/ceUzaOgTf63vW18y+71wELscZPOTbkxaI6k7NtUdGZi26K0iOBzht39B5AHU8f9iiLL+RTCRjSS3p18woFwCZoHW3KqqKFRYDV1ON7lQXhNftGUNCAAp2i1nyedVKpG3hTvPXUwnhqK/rDRY627SFK8Z4zCKN1vl92e1dmvS6DUUE0HrJKoF2JJG38ArNzLM3uWQ5EAO51KPB21frbj8rSwHsZuVSls7dFtFAtUPEoJLBMMhICkFoHM1HC5U0WPRgJmCZcj2rSL1k5p+AkkSQWvPEVCF4HS4/nQwdyOV8RzdMn66PzhT7ffzYXwpadW9HUSgd2HrS+LsZ5elJPLlmgVLCftdEJpOgsPIksscphnI26sdx9SYC5/CYQCtgBrcNPGRq/vs+YYv9wARzbOam1Z2fV92jvd5pdy3wvGVVfTJDQZaXorbUlSTaQNcxAegongU157wOzH2h/Oic0JoEHiV+cMTV4TYN6mtO3fUWfNg8ut/h499DVb4fSVUPyVp5ZiyQAIJE4P/0eLcGT0288G1ZPOby8Jrf3DquRQCjjzBpedntQexywk7WCSDk0sCnpEzdWn2PAgPJ5l+PU5xRCvXdcVpHXRvxnKidUoTTTo3jjufH6481sxxEoBcNVuHbSYL1wZ3xwZI8fyx3ndJiZAA0n4kNFmV9cZcAYI8fy5BbYD5O0pEAKbzT6bkBpl4H4k2dG4jY0UH6garnnTY07t/xnOxbl3NgEyk09Q2IutuZLi1B6QM8BkAyN+SdzwJWit0O0pE5YB/kc7fygCA3iXcxyk2QLHslel1O/bgHvXc7gm4v2VbIXA0rTPZOiVcjcclCZIYR7fOkLw0qr
 Ugy2WVZD
 izfwJUio03uvGUiyTJbn8PdR1erAQ/kvqM/gdNvpxSLW7B4MfKa/lI9/1nUEewJDRI7CWY5xMvjsbbjbm3Yvsg21VLe38XkewuzsksEawOIyFZZZfdI39lc7sRsRm0FYsIhN2K4oQrCbropFsuqpa792kLDvB9aIlApcVsCdq/PKCY+pcnzH2IuiKTUJTp4OSnvsUZj6h4FdMg7aQnv/ZO6BLhN32eo+2AqypoSCQvRsSrGC6bGEBFuRRW8Mky3I0N/Orct39y9eRwCF+MUBHhQxzYUJg3bpryHjZF3jB8avoph8LMeK6gGhw7MVjbgXITm3pUKL3Z1ecoJOEfueeHUBAnn5B2dFVzsMPWavoRH1r8X25c99fUutnX1txxUne5jVUS7t0cwMmUsrlOleh6MipjGlsEpvTiLHiatja4lTelRxpB6SRM7q/JUH5Q0GboiJJneFAHn9SlgVz3Joaxw7ntMltroQb5IDAqu2KdzwndHqIsAcyLVqZHxjSKdRqrWDSXpOGCJ5qaehtgXSo8zUUa7cHDGtjSpqJ3W+8SBuJ8ZSYFXjU5o28CurtDf/rKAx4VPVKRHxnAQhddsZgQJNUH/o8PkSVR52qPGzXMfKnBrvLXvEikX7wb9xGIyGNJkn+a/x3EPCL8VRN96Hp0HOqYNDQdEOnFKvDxDd3vATLyasRqUAgLjMlxtsf1Mlo/EakLcA9H9KVy6L/Fm/7h18uMg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>The panic quoted in the changelog is a latent NULL deref in KHO's
>error path, not a direct memtest fault. kho_memory_init_early() leaves
>kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>free_area_init() then calls kho_bootmem_overlap(), which dereferences
>kho_bootmem[i].

Yes, you're right that the panic itself comes from the error path. That's
fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
series [0], which sets kho_bootmem before anything in
kho_memory_init_early() can fail.

>So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>NULL check in kho_bootmem_overlap() alone is not enough because it
>leaves a stale count behind.

I still don't think that's enough :-) By the time kho_memory_init_early()
runs, memtest has already overwritten the memory the previous kernel
preserved, including the handover FDT. So we should still make them not
selectable together, especially given that memtest= may be carried over
from the previous cmdline innocently.

So unless you have any objections, I think this should still go out, just
without the NULL dereference in the commit message, if that sounds good?

Thanks!

Chris

[0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name

