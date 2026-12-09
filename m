Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35971606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6XQ9+Ke
Received: by kanga.kvack.org (Postfix)
	id 5A4D86B05B3; Wed,  9 Dec 2026 06:12:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 553F76B05B4; Wed,  9 Dec 2026 06:12:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 491D16B05B5; Wed,  9 Dec 2026 06:12:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26DE86B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:12:48 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C17C9A7A0C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:12:47 +0000 (UTC)
X-FDA: 85524181974.24.ED1845B
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf22.hostedemail.com (Postfix) with ESMTP id D8A7BC000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:12:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=P6XQ9+Ke;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796814766;
	b=suIjQyxhNpX4VmLDBF2JZd+NhqxuipfbABxfbA2BXRtsm9f4oyAxhWL23Be695VPZU/yQQ
	Q1x4Iuc9vxPIZFtNFV82q02HuziRj9bTVMcyWTMDI94xlyT/4nMolLjDu7H13v4ro6Cny9
	ogMR0e7zGfdOgLkvdXGREqnoa59CR3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796814766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LXP9LYmq4hKB5B/brQu6tUzSuAdSxEywWZvUv/Dvpa4=;
	b=tmbDLeITiLHqN2Lo2FBRN8GiqQzR+NsGqGHRodhAGMg2UHPF8yEIj9ZQZeL9/EbxfTx/hs
	no2nK+O9w/ZxxlSVsRosja6b1uaul4rWeM4Put7F0K8WFW9ygcrluNMRZ6kTjERMMvYavA
	vwAHgcS72gJUp7WTgovXfnpyS3oQzLE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=P6XQ9+Ke;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so231240a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814765; x=1797419565; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LXP9LYmq4hKB5B/brQu6tUzSuAdSxEywWZvUv/Dvpa4=;
        b=P6XQ9+KelNxInhCXG2mC0SP7/FUaoz2363nTQd5HUe0jCEhkuGGAbGKgrdBp+UPn/O
         LIm8eMsNaBjAVYRQ0pOF9rvobPrMRd1bD7jaGI7huAYzmU6J2yEnshT+3/Jy/Kv1M96W
         cMpNdRcilRsVtwz3/5T+AIh+uT07BFSbKZcx7zFc3/B+a/WIkD+T7tCH/u1jpXZCWxDW
         Mu0xJ7r7fFCOX/1g8gnDXRqcN0MTeTaVjyDSEZUVa87hWGwbKQLHu8Wr400A28uHS+6x
         wsubVEJqKbxH7vtZgUittk4JHHvRllKs5wcSsAtL34/Z7J0JLU92z/zHT04dgttIjLZh
         jsBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814765; x=1797419565;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXP9LYmq4hKB5B/brQu6tUzSuAdSxEywWZvUv/Dvpa4=;
        b=vbRh2depT2s/My3w9OpxBrUgvsIjjn8Hs0h0OQ+0KPWX9Me0+vg+IjNax239nwYr36
         +yuRfY4xM6IRrxLG1IxIwvzf1Dk/N6Wz6Z7UHouiAQ2r8TDR4o/7HdiSkZnd8eHrFJ6Y
         BpbmfuezC6Exxwux1HIz1xoYAkGn3dok0ZrWlOYUuSuqYCxK84KPC4iF5kSyGyJt2Nm/
         3ZZreZCdirBeD8pdJrg/1R80t3KzgxGBhtlOAmuCIwmrJ3YNh5ymIg1+we5bzeqNxI8d
         JYs8PxA7CSiau+CkDGpn6NeXLg5xKMjaVREY/dBjaQh44MKz04YqFucXu9f8YgjJvZOS
         KkSw==
X-Forwarded-Encrypted: i=1; AL+hErEOZcj9gq70V9yxpRJs2KH+PgIWYANRhqO1SK6y+ujXL/gJilYzASv37uePLcZhkN8h13vqRg7omg==@kvack.org
X-Gm-Message-State: AB4q+uFFjMrqASM5nwOi827Odujv8P/5XB+4P2bKQd+aTOUdCQd3h26c
	YqeCjn7/5RHFEm3jm0dnNaONdeuZpR88n4RiAjOZ6YeaZ4Dy9buRtdkZ
X-Gm-Gg: AZFdTZfv3jNcVV8soF4xhtUr7914i0DcPZhZb7SzZV2Td3oYyARLddK1xkvDHqCuErs
	FVN4sW0l7vt3Dlq2CqiFWIYcU5OYV0VogbmuRblDzwzliFP27GyLQjPhQawaEu4qZ2Lka6BXCkJ
	kB3UK7xz/tFt4ODvytdYdL50v17e07kLHjU02+GPAW4X7/C6clgNfqfcuU4mCXa9Ke/7BOYIXH4
	PJ/cTWp+kIUaxUDg8JO/9x3yJXmNlD2gTIhNIg2Xmc+1cljO9//89+CVAt1DVziVN36dNMRSpRi
	8rldc2L8SIyZC4duxjW4SDFq5ZG9Db9/YU7rTXtQpgb/1pAqHw+/jeCy0+iBL1wGNUArpbPNkyi
	GpM1M+t30RIgyXjWoM75sQDjTYmnOm0zT7VV9EMFzQ5OtqOqt5h23uvgXukbhGTePRQYMU/7jTW
	zi+0pezK7L2XStm0UL89rUprGPKuecIGxE4EPNCCY9vJ/td+QuHAxLPJ+ErBitOJhB2W6bocywC
	zW1vi0Ue9LJbCPi5IbZcfZXxPjS76AgR9YiGN3zTBZNOnaBj9MU5pyXV1/7ff22kJCu/1/SoobB
	4liOsD6RXCHiF8C1vZiMHHs+mMNqu7w5AfbOAXu38jBE6dbFDJ+ltlpwXUGkMOyhMxIGldAc1Gi
	JH77Q2lE0rUzI/YwVqXx5oMPpuuXo/wLtHm5tJrD8hvlBhBduwBwvVWb/Gf2PNg==
X-Received: by 2002:a17:90b:2d48:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b86f6db2e3mr2446232a91.37.1796814764565;
        Wed, 09 Dec 2026 03:12:44 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846927fasm1723306a91.17.2026.12.09.03.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:12:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out
 memory
From: Aveline Noir <jm5905938@gmail.com>
Date: Wed, 09 Dec 2026 22:08:28 +1100
Message-Id: <179681450814.135692.1840946302951004101.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
X-Mailer: b4 0.16.0
X-Stat-Signature: meccmokrk3434q9xbp355pbx5qzek7eh
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D8A7BC000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796814765-89589
X-HE-Meta: U2FsdGVkX19nVCR3NTlFS4yUbS7yv36x4ZC89+hJU8/EgNqcDfyAUwoC5H9YudK8p9MfQ1NWtB1QR0Uh148XefQPo9uVv5G7UprBvAriVukKDzl5vaux6Xd4l8tz04gSSkgjKFmfL10wvKBa8lhiqiS0cWcjwupTWfMfRTD8+HE9ZNA26iFcIqtEdwS5oJOzzhV4Q4hz+3i22yKYNll79iQR0c4BGSXMFZehC78IZUcBiCkYhuD9kPPC3uTZZN/YE+5hk6oWyOwOYA2xtPatOJ3c0zb5Qj3zWIXfhZHPGI43hhWE4BQc0pGewu81UsIqLvLmBpLxMSBqDf6TIHTSiwLiICQHsiKBEFkTteuXNOOGI4J+qaI6twR+cuzgMWelfPzspP7Ik0AhFwjEM6DCw6L67NIef5rLzfIMvWQ2tOKbEDav66ysmV3dKBj69KWqJXNuy3kLn3LiAAtYev92fyc7M3xoZC64U/ETvlXSB3Yk6L2DDp1rwAPMgvLbcbUnWqSaOkHm1Os/DL4eIePCuoC3fzonnIW9qCnj+/4A8S6G/OoBpZAEYzinBAngZY/ho44/llOnvpz38UYUoOrT5VR3vd7MawAw26O8ntT15b8RJKgWF3+bC8tvX5vKQe13ndUX03hNVvJKfYzFVTKlcP6Pr7PDqDyRUbBtQPek04NqyEhmFYRbvz+2USzQU43c/1KJWgrEeHiV2rknh1PHWWAK12/qtbjGHZwjyAjBlAn8olNc0luOwSjK/skJHhMKFC4akp+kE2ozvBfNtJ19PlO8xImR54x8dV/nQzVjrYAiE7tSuaxdp+Mjoko58RLxYcdeXignY8zw/304bPMAxFoSW/2g4zUNbVO74db9nkFMvZj7CD5Z4aBAUGIrPd1Q6bASJJxHBvt1uVyEDw/8unxPu+9obKBsEMJ924uI4FspgsacG0r6ORxF9SR4Z2+QuOi0/OJWq8IzHxI562l
 PV+j8SVS
 7txfDOBcjE+vGoIr5FaVL5VhewkNu+ppaUXUo8hdPJkhNsrTWk2O6XRkobXNpbmWfzGTl7UGvQXvs4l6YDFxOo8WlISho9irHvqmKmLBw1Ai360ye75atcLhAG9Na1QQtOTidBzWpKfhqIGIP7AI9PaREJVzffc1TqwQnj9v4SCo8o9pB89ogPgh41eBrItT/LhEc8xxRk43DsxplNzKs28r8UP7kqQFaqgYKKtfJV3NDs718DBGRF3K/tqT8Rb+OchY2apo0i07SHiKSrB9pq9HsVvoFWUUnk7ofvcALMK7hx7i21WL1jyQBecTevb3OkIcld/EXgr/KESwKngit6OnsOJh3quS/r4c+0VWekGEmmpZH/zIsIBiPMMEjXDxBr4wSbsztjAVcT4k4ekYv8jOZsw5Wk3wle2GHTI7/6Y3O+R82/fQ+PcVeLNJYZodLW+pVtudNrjckIMsigZiScfOS4JbKYDq5HOunyE0AdiORtnN26wjzJdkghAW7sHITAZ5hbanLBfgjQ0NxNGbVqXLJwFjL/zzTLeYXj6//8dBh9jc6+DCnmPxpzU22lkQsk6pO6ft4tNcQVccsMUVQEFeZ6OJ+VZOZMiHTK6g6yyr2frLqDMXqtqsc4eBIRco1jQBWmoq3FXlzPxSUZJxghFpbiNFdPLKxCIL4rIcxo5m9QLq/eWVXyN/3sg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arijit,

The same root cause showed up a few days ago as a broken DAMOS active
filter:
https://lore.kernel.org/all/179649087812.104716.470941636811035781.b4-reply@b4/
https://lore.kernel.org/all/20261206182339.86318-1-sj@kernel.org/

On Tue, 08 Dec 2026 15:16:35 -0800 Arijit Desai wrote:

> From what I can tell, PSI counts a swap-in only if the folio has
> PG_workingset. MADV_PAGEOUT keeps that flag only if
> folio_test_active(), which seems never true on MGLRU. The classic
> LRU activates a folio read back from swap, so the next pageout
> keeps the flag. MGLRU doesn't, so repeated pageout of the same
> memory is never counted.

That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
refs rework; PSI still stays at 0 there.

> Is this known or intended? If not, is there a preferred fix?

I've tried a few approaches, but this seems trickier than it looks...
I'll keep working on it, and any thoughts would be appreciated :)

Thanks,
Aveline Noir

