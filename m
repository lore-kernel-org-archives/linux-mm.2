Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59DDA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdOKpPbP
Received: by kanga.kvack.org (Postfix)
	id 31C176B05C9; Wed,  9 Dec 2026 19:24:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F40C6B05CB; Wed,  9 Dec 2026 19:24:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 231746B05CC; Wed,  9 Dec 2026 19:24:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 01A4B6B05C9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:24:46 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 86B88405CC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:46 +0000 (UTC)
X-FDA: 85526177772.20.196810C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id A3246C0008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:44 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bdOKpPbP;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862284;
	b=4aCtKZxQqZvfGri9afS8kNzKZsHDAP9PKZFTWedTi5CDiLqr6j9vJTEgX/vCcln0e37qWq
	C0B+iG4uuzKxkBGJx6RF7btbfn1MtXBkJYi52mb6BM0xjf6h9z1jwD2gM3X+Ey1uXXVrsp
	noiBynkb6I8Kss3hcsbHB6OxIe/44dY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VhA4D1AmeiG08H8bwNj3FlZ+GkSi8zG2WLfOJWRsWt8=;
	b=Q/9lwE889snC3U25pm3Hz6OnB6C2uaKcYbXbgS8JOXlHMs4RScskXoAcqb++rMeKaojjzM
	U1b9OposSmsbpfIKKWaqMl23MqPh+t7jtNR2E7Qz5CO5N0f4vfPLYhUMSIqYwkR9OckKXx
	Wu+67hNE0jrYzQ6b89pgHkXtphg6rZo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bdOKpPbP;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0C60621EA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0B71F00A06
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862283;
	bh=VhA4D1AmeiG08H8bwNj3FlZ+GkSi8zG2WLfOJWRsWt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bdOKpPbPOSUv8TNrFmo5Jf1MjKieQVkmioQtkrSYoHqAIsu9wsS5Q2HMGvKFJnKks
	 2G9881nlve1hRWRFgR2qVrN6M5loRBUZy8adQsfWZzeh1vO3YFryeQbR/fTKMf32na
	 WOza8NOnzhuOtLBZDQz3LjPiej5TIFxSMgEVhJk26griWkVu5aERWeyJ7Omtv9DXci
	 1v/QFycCXYQfVJZc7HhkG7N8ZipsLokzliBVSmwGz2zd3I6Y9dfvFoErQCvdBiC+gz
	 t6rH+jVLI0paa9L5O2+RIom2Y0avofG+GFN+WyIPEUvrizHcicqd7kYV6Fu28G+TWh
	 uYcM7epG/UOMA==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949680e6d82so130073385a.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:24:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSKZ33l0QSk9jxZQbayHdbDCXgcCwH4PwJJUCfqRHY1m7YRRLBsSNJWI+oJoChsAOJEzyLTJx4HA==@kvack.org
X-Gm-Message-State: AB4q+uEKr0Hsd5nMe/moBUT0RZGu5RC0kUmLxOlOgyvFquTU/ETgCPtc
	ha8kdkl+jP1pGt2xDwsU9gJjJz4gNfQngITRikc4RtwfGoorIURRTsUt4D3O6akfaEfn0EZ7CYB
	Ue43jffjTew21rxL4wkxdJU+zX69CBT4=
X-Received: by 2002:a05:6214:5541:b0:923:b451:b3f3 with SMTP id
 6a1803df08f44-923c3714360mr72429986d6.42.1796862283088; Wed, 09 Dec 2026
 16:24:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com> <axleDobSF8-UO4Ve@google.com>
In-Reply-To: <axleDobSF8-UO4Ve@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 08:24:31 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wc+kGwqDuQDb7ZcHdCzH0T01PRZiM5pg9XOJsPzkn-8g@mail.gmail.com>
X-Gm-Features: Aa3M54pym-1U278VrGjLUifJi07PEQnnjSvGx6Gi4Ln4yeDRTi5LqkrJUd7eWdE
Message-ID: <CAGsJ_4wc+kGwqDuQDb7ZcHdCzH0T01PRZiM5pg9XOJsPzkn-8g@mail.gmail.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nanzhe Zhao <nzzhao.sigma@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A3246C0008
X-Stat-Signature: wk6n4zyp8rqtr5cmcpcyccfg5yqdyp1h
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796862284-360959
X-HE-Meta: U2FsdGVkX1+STZGEcRlfVroYNXtZlljVe6MFMEAKB7w6ntO8IcPtkOaNGMnMrpIlt3YvWErmSEXQ/A1Mt3+IQAicqmu0hB8Bc/Vf7jC13VE77XgBfy06cHLObODg2OGMU7pkPieJRUPrNsnHK9n9cb88d4e6+LJdklm9JX8ch/ozd6KFR9q1tdHCV3Y4WEeww5qYBlpW2h7/Si1iD5lTJrhn5CnMRf55rtNvoed9nQIXZ/HNntU8fsV+sxAGaz7hO/KZlayFopnFLbzxQQBWu1d12PZj9QC0wLHVSa+dWAsh0eKcjmpsDRQYMaYzVTiE+TDRc4mtiksLFcTT3V2LSxIWMuPR1/tNNEfQylJP/73q23AGRw9ca0n4e9Eqd/R6Mlncgd0MKTCvWceg3CwHkfXvD54suWnBj5X6yFtoX4rYnJc7bohcb099I4ncZjZePMuF0Vt8MrYS5u0rE5dWco4VAC/j7JNXE6b2ruda14OEgJkD1eG1e+Xuami+Yix/JP1DAIZwe8MSQsphJMcvFfObzYn2cKtUA3WjXwSCftP3u0EC4RSjMPgqYM89wbv49LuG+JzusO5KEiJncAQy9jNaPjp4if7oHESO12pEfsXIPLMRw/qf2rGmFpTYSEWdh7eZ4erpX1al7ScZg9KkiHAMk8Kg6S5Vdv2bo+AQIVVembPfDe6ZsAVeIOH6zZB/AITWuLC/BnnnIFa5uGitvwi80kF8dRYTA02rU/+NyBmCq39yB10CipGjWh3NdfACSeRbEatiw7UbHvnxy8dNlCs3IZK3WXDjmG4LGSJ8PJsEfjDFFCMbdXhWRXaLGbNLezwbbWNAJsOzC2EMAZelrHsq34XPYIm7jeexyAnB+r9DRaPvJfTRXTeoIYlyTUBPZWXgcgK7LGPdIRPpCCt4pdFDAF2U/6gzDSxvK9KBTJzusyYP3Z23EqZayri95jr6H03yLvK/h12sWo9h3cG
 76Nj1Yao
 FMcKYBunIFUf054/Wmp1LRigvjGsQJWWfAW6T1Brcu6EPD8MsNilkOZsFg/JGfXPi7i7NeiGyjkZIGAaoIs0/9vDcj7WCJ1pVruJwrFGOFqZrldwzRxFOJ/xg/ebqIr2j0MWTJgR4gTV847gnm8gcne3XZLo8LDctiYFSnPhyZQEIB6MJynsky4FLH4pWuvTE4wgtovCJ8ZLRghCLK5d1wnau7u00kC9LcIzSJZKOmL7j3BaLP3UA7sBwmgw3V8a1WEwQDeA13YClrAonr8RlscYudIlYvHd/pWYRgqT3XY4qONlTKoY845P/1DVNCtEzHmWW42WfX9rmbU1oMe5tqPIbbLaaI6U4aEc1RJ5mQIRJ9T5KYx4/xSxeqzrLjNJvzMX5idtJSX8PcNAAvMBdVVSf8p1LG2nMHHd/rgCGWpFpnBW0SeevRgAt6wEc1Tv02XYBM8UUSSnihn69CnfCrVuam2BTfjOKTqUaxe9fwZaaZDG8OhRN0ZizO8X7eXgQE+t/bSTnQAMCXZ/A14MyJXmdTNXSoRWUZZrWBvhDH7P1vhdyN4LXCuXCHVHk/Tlo+Sld5R4hOBASoQ0sRvkkaiNb3X9o0JYU+uPwYIdayj61CYoZZ2bRxOHvJmyLvhQKSqPwDOqdM8KtWpNd8fUU7hzONw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 9:59=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
[...]
> >
> > [1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@=
xiaomi.com/
>
> I have never received this email and was not aware of it.
>
> In fact, apparently, SPAM has a ton of emails from you.... gmail
> doesn't like your email address, for some reason.  I'm surprised
> this email made it through.

Please note that Nanzhe has switched to Gmail this time. :-)

