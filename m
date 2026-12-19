Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84C0A606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 04:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=LOjvYbgD
Received: by kanga.kvack.org (Postfix)
	id 033386B00EF; Fri, 18 Dec 2026 23:25:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F26896B05B0; Fri, 18 Dec 2026 23:24:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3B8A6B05B1; Fri, 18 Dec 2026 23:24:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ACFE86B00EF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:24:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 017D540B3C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:24:58 +0000 (UTC)
X-FDA: 85559442318.05.C21D9DD
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf03.hostedemail.com (Postfix) with ESMTP id DBDC520005
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:24:56 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=LOjvYbgD;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	spf=pass (imf03.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.208.178 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797654297;
	b=UFrsl01ccaUjanxFMOy0hu6HK97+DvehFnXpj7sjoNt51AoK9xGWVz8eRU0R4qkuO2PRTB
	9w2vDSiMHjwqti2EKxLNQlffqFItzep3EA+dao8J/5bqUKnq9P0rcA9oaQM4+uoF+bS1SA
	ENKH6YWg4ooujvHNw4WIRlj5uW2giAc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797654297;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
	b=5f95cTo/JF1t+SLIF1cKBXTyUfOMUDVMv/XW/CtFfe+uy107sdai8zoNHlJMAu4CVUFAtX
	CKyvDGXBr6/jfwsx5FV8qXQMqCdgLgB6B7E/Q/E+SumzKGeBpEFqK3T2FY7//mk4b7qz/y
	kbEQSP1DzNMPPOzwXWxiIXAIsotiWho=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=LOjvYbgD;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	spf=pass (imf03.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.208.178 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3be8dc1fb92so432601fa.2
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:24:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654295; cv=none;
        d=google.com; s=arc-20260327;
        b=q1iZvfT+h0eYixD1kt8QZDoMcVqC38sHwXbGH0wttsQMmPv8dZhNmgtTqSoEVQAPuI
         h2kJE81+roulIwhhARvIUGHOIdixr1dJm+MPI7Eq6obVASmUyubPNh+gg9rtw8Hjh1h1
         ZjnN9mbIyMNJ3rI3r5IXpCsmNU3fjMIJPRcx+feRFRBbstt7uoh0rWV2DQI+AZ5N4hrB
         LQtBpNZIlXVB456ahktuweK1YFXTcgwUQQwa6ut5pXOqj/yNLr+fGTcYLTs3yaYOdNrK
         E3fOPh+FtpN3zf8RNQrjSvQ0wTgllNAcY8KNqMstALEZHBB6GNklACasIO7W8Zo7KPk4
         tEkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
        fh=7BEDdpMUfayAPl+Nw9A/7dwxyJ0p/Hdrm+mrjiIrC9A=;
        b=owK6GLFU63QR4ZVwcAtEZgvYtcJDFPzGfQoqX4XN02Z+MIk6UGSFruHGJhUcBaB2ST
         1+p7kWsTOxsfnP50G3H45tOXYH70aUBLFVWuGUx+612RJJKZIEl34AvFw1jL4rjbgrdS
         KhAX6V9Y4IkFvTeiygnYrKRrQ0dkhcyqZDvwooz6R+17e7eZgMAXPf6F2BZVZZaOtkIy
         QP6t2qQCIjZ/mvuoN4uQ6fSqcIi4Jg+XXVPAZw5ciRQHOP8Nn8sLHcYyer0SzUTkenD9
         4A5Jwwtn3F9R1ANjUHRc19Q/Ybq2YWJ3L3FOL9IQBAbT415fytlzvpzJszv5h0JlcaDi
         P0Pw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1797654295; x=1798259095; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
        b=LOjvYbgDek47G6KlgyS1xfsutBAUJnTKwqZve0g5epIbE2yDicWK/7QVCthDocSu7N
         yaRRK2sgV2O/18Rq8FBrd61lceA8/hM5bv4T1i+qQYNXBpbJhct6vmR4fIcDxEQRPwGC
         KThIgCWftxDt1OjsR7RzNkRl8AG2AeZzwyoDylVDuCqiel+yqNWYFswjQu0MAtwnbZLP
         BJ8pkTRHlUf3rW0f5rQNzNQGoispSEqQ2jN1O0HSVdjbXMPAGU356XABRkDSNlNsmUcH
         wIv9mL72UZTCdToU1hehN09woTzt8sC/0Nh/DQyme2hUAuysMwRHsTENNgVL5DAbi9b4
         RwTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654295; x=1798259095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJMjMOT2SJeCnbUwEjg1mpJPmx5LVxvoMDjf+auyiSw=;
        b=0HjamCfhzWGzprklArNKI8al/8as1BIJTREfK2kbkcNwlgO1VuABIcPRTTO3YEGPND
         OCiilYvNgGPKOWiFQf7Rbd2Gf5y5h+vKLISPFxba9v2ZV73lzHw90ddX7AfRfuquDXAr
         +zfq2ZznTYyIdHEU6Ll5Q1gfJARPAcWQgIPyTfI6MMOlTKsdqPis475ADwCURokUG3NS
         gEmpsDE5BCoSGFg8LxyeZ7PJySYu0Mjv534HSjR1aIbGcg8j7usFTn7Ccy7e22uybqvz
         ApsWRZyK+2199NXF9YzQISPTmM0VG6zSWrt3Igqyir59RvYXstZsc1HvXyKj9xdjU54g
         4Uxw==
X-Forwarded-Encrypted: i=1; AL+hErEp2GA58f2XTPr1tMandGTrgA2+QnGF60kUoUEKi9GgRIqVu3xVEUWTVucrgerKw51k8R9dlO/khA==@kvack.org
X-Gm-Message-State: AB4q+uHo6/CX5XyencUjFfpRTX0Oj8RJB/n1fqxpCmhk5HCamdxk05+J
	v4axvdOeEcyXdWkQhw/8Ai4VHFSvBI2ldcutCJMv/blsaMkOfOkm8+eIPaQIu858r7IR2IsM8Iw
	+LF1MsiU9D+njyNz8MfYczJkYLKYxS6MpfL1LlkAMVw==
X-Gm-Gg: AZFdTZea1VbErKTx712hESSrfvw4g07BDiBH7ntsG+gB0Sdqef2OezQWlQeMkPoOx/3
	Ua2wDPDwacdtlNs38rD6ZGCYfttwwEBTSArOLNFyVGT1M9NcoohiRfJlXN7i6uZ9pk1I7oEGINP
	5FAe8LpQkxq3nRR9V/XTQiOlhvT1gu3lfmps92S+Z+dJCy4ghcR6L8iesaOL86UV1WNOdkuDLdO
	6ZdKrV1Ce7T1OyyNCVSwYWWhqZLrQNvuXvqNDj9sV2G0Fnys7V3l7eBOm5WN0oh9wwHErIqjhK3
	QWYayf2waY+fmElHLS0BSO9a/Y8y/97ij9cA03PhZKjE+PMd79y6AYUJPHzBIHJLvjTIrjJ0miT
	tpTbZXMyk5RoiTna4/qqai+5aIJtPfijov2K8KjIYFb5uoVK257UZr1kYm1I=
X-Received: by 2002:ac2:4e05:0:b0:5c3:a802:4056 with SMTP id
 2adb3069b0e04-5c580a38a0cmr80144e87.35.1797654295055; Fri, 18 Dec 2026
 20:24:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4> <179683307705.459353.15076767731974111661.b4-reply@b4>
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com> <179683654190.630058.17035695178112558014.b4-reply@b4>
In-Reply-To: <179683654190.630058.17035695178112558014.b4-reply@b4>
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Fri, 18 Dec 2026 20:24:44 -0800
X-Gm-Features: Aa3M54oWJEgZahhpT7rsYERuK2EV9Ad9o17YjAPbJu4T0FV4s2woZBPNmDo6E3Q
Message-ID: <CAFb32_Ax-zueaN69FuMF26KUnw2sJePDzXaCm1T2LgMP0SoOaA@mail.gmail.com>
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
	Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, sj@kernel.org, 
	yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: DBDC520005
X-Stat-Signature: f61e6pf63uqek6yuazibh3bsqs59x5cn
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797654296-777226
X-HE-Meta: U2FsdGVkX19D9ya/avXB5ZPeP+NkucY+bp7W20iMugq/rIb5PLpWFrajsdEt+agqGCv36Ag01VZvG+0Z5d7YcFgi7v0twdkztPGbaJzq6mg8kYtJCJwdtD7tEE4GcUcKTVYrrxym/lIWU7dtKXcEDYQw2WzJItKNMs34hUVYAVPLQw2wDev4lMSf3KlOtsQoGhye38CqwUp+m0ojq9Xvr9+/RMFX/iL5iG2D1sa0J0fUJxyzi9S993LkgVnnsBYHCXvor3fosJ3kDr3nmu4a3iZOQFlndQ/0HQvYBME2l2NxuMIO6norJyDWswLotEt1s4WDTlrhcLFMxD1NAA087BCQJfphSjvyDa+K5pfurHDbuGdumv3wNYaYXZSE2Tse7jcXfwI8/6JWuh8/5vnYaz/pg+57sIvtfpKyn6Yw7PeOWcZuw+xS59V8rSKuXahLUMdazqvYKHrGVIS5+FCzmD1WiVbQhlOqP0ZoHgxvjyL4986PcgUpq6pxcdm6UwqDGhKbZg4zEviU40xD2PM1YpVxNDPbxRuI3WYiA8YPyFbC/zKUYNfp0iaBKxCCWwMb9rCoPxEokF+1wSjbHQt3ZbOBdi5Di6pOaidiQcKntlqUFFG0/cqfDWuzHlen76KdF8SsFxkg9er+vsWB0cOmjf5k6cjApgACTGp7kU2S3j0VR2yDLapSE8ex6wyz4o8nKXAUc5vfSuFYWPqJ2sLczKEVEMpMIAlJrpnRKx4y+afG5D8CALremgA508wTUWGG95Zv8HAzp2ZKODPJzB9V+PZ7QIHenG4wAvUSB2fwa+TQGPVzuOoR/fXj7uV7PGn49/lmptO4vvlG1IpkQa7z8lPF8fObn18v1c59wJXQ6a5XCeOB6EqI7r9JAltF1+XoNBpVrEfxEIl72QmpzaRIer21YRxp51wjXTf7+QpNtmgGz+vahe9I250j4LjTLqx/ByKqBNnfa5QRV2esWHJ
 X+Tf6v8c
 4jG9cZOC3xA3IdYhLdm4w++ktL2NPN74qCqPz7y7z6pIlaMpVZs09H4Axs8T7MDvLWHiWSmllIV8avTQWKAr6xhCS9hMFo50RYsfix+EFXio++Ihu/bAR4o74oT4Xfd0UKXjh24bAMsiYToiGAz0vygN/9zVwAR1xXoawDEOn4nikRFGCHXnad5wGf2BjbyHln3qUXBNOvkL3KaiLV4BT1TRoIzrnjidtS+pqoY+FUENe+HOt9hB4nDovHRf614JV50WhD2vSf0eE5d7ZDXk+1P30aQzGOTo6FXoYq2BN/CdKD0oRwWGvSkVNLs+J8QAYHwb/G0fL3wsxkBc5uOzY7D7yYd+XFzRzxe4iZCnkZwkx0xsLe5WFDYxwEVXJToJDBjk/bXvsh8pIp1B0e2UoAgNz2HKr3KtYYxj0ZwVo7m/0iGK2LixS9xvPNu/pn5Y3s+zt77jPCqFGPixruniRoZKdAjj+2Ji5U7MxT+0MVTWSF+LQyBfb3fD1HyDKZ3YjLDjz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aveline,

I sent the patch you asked for as an RFC on mm-unstable with FG v9:

https://lore.kernel.org/all/20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai/

If you have time, could you try it on your setup?  It applies with:

  b4 am 20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai

In my tests, MGLRU now counts the second and later swap-ins of
repeatedly paged-out memory in PSI, as the classic LRU does, and a
DAMOS PSI quota goal works on Redis. I would be glad to hear if it
behaves differently for you.

Thanks,
Arijit

On Wed, Dec 9, 2026 at 9:18=E2=80=AFAM Aveline Noir <jm5905938@gmail.com> w=
rote:
>
> Hi Arijit,
>
> On Wed, 09 Dec 2026 08:32:39 -0800 Arijit Desai wrote:
>
> > Happy to turn it into a patch, and to share the diff and test.
>
> Sounds good, go for it :) One thing: FG v9 is in mm-unstable now and
> it drops lru_gen_is_active() (active is refs-based there), so you may
> want to base it on that.
>
> I'll do the DAMON active filter part, and happy to test your patch
> when it's ready.
>
> Thanks,
> Aveline Noir

