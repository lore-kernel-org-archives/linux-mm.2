Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0AB1606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ysttqnt6
Received: by kanga.kvack.org (Postfix)
	id D38506B05B4; Mon, 21 Dec 2026 06:49:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0FB56B05B5; Mon, 21 Dec 2026 06:49:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFF226B05B6; Mon, 21 Dec 2026 06:49:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 923486B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:49:22 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F05031A1444
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:49:21 +0000 (UTC)
X-FDA: 85567819722.26.E7A2BB2
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0E5C31C0014
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:49:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ysttqnt6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.218.44 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797853760;
	b=Xs1GbISoMFYPBKDj1UX8lR+3I+qNpLjJAhrBMD24E/tGehXXl1RoL8q7ZYykOKe24/2hLZ
	pO/VJydta4nwdT+nHxR5qdy7FwX5nv6rw42VoYqwgMLq14PL7OtIdnsDFIk/5Y9eYOJeio
	1nZPtWkYkZbGhkznjTNPP7trKlS9AYc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797853760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3gAC7YPr4ebX6rSuqrTGQLzE+1rA5M5NXwT5EWbWSVQ=;
	b=2bQuliR6tR4v3K93DWgqJZYSIpoQ8H3cOGkfhGXDWin4CsoxwF6ASeh8uecuVq/hy7eVzU
	biJzCQx+JolSqp8ZAbCOpK9cOLupktkwrP8LKctUHIJYFYfXStGIl3CtThslmcBlBKJNu4
	smAfabiKVNvV9eJNrexRVHkMaijc3Jo=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ysttqnt6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.218.44 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55e785b41fso587353566b.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:49:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797853758; cv=none;
        d=google.com; s=arc-20260327;
        b=mIoitBO5/DmR4TW1S1RBzUDVQg6QOeC0Hvki4uubuJxiIhr9Axxqkvf0SB57+j6Zxs
         WIr58cTlY8J3qHEd5VGGwX+Cg0pdNocaAA3+1PO2A+AiCGVLxQgn314jdDMq3ttJAVXn
         iDnXrKZiALMHoL/5575W/XUR/uNurf18b9g60n+RpEo6EJyjSzurt9NgbffrNeZUjX0u
         3Z2sxJKJ+5fySsrB07V0eDkQCgsJJ97RJgsNJBOcaecp/4W+cimmNjx0+Stb76CQOPLt
         llnImJn3u+/cAurgx/Oj6NOAL9akYxHTf49ghWaIwKl9avWoyUucFgiPURQsIf8G7/id
         UwlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3gAC7YPr4ebX6rSuqrTGQLzE+1rA5M5NXwT5EWbWSVQ=;
        fh=RF6BMlLLu2v7g5EudnjeM3QjDKeOgqYCozYTXD0nvEU=;
        b=rXgMJk/P31tu8HF2JBGn2CMJ3PMUgo6DDbC4JSUkJT9mMk1EFPMTOoS9XMBG/kdnSn
         4L8E4HympCh5wuq/7Oiunh7KPpMEX4v+Bn71MV8zPgtYYe/N6ZXKx5EKRGVKJm1+16Bj
         LyvihHnO6NsG/IM1rHzC+i0HO9IOBZr0688jgOWg1k/dRYAuuhuNkQW7wh+H5thxjCDI
         6ognyhWhD/xkt/5dj0hfhS13jukiT6TEikQEEnvt7subiCIw6lWGVefcH5LKa4AhVSxz
         y93XQmIsZ27P24Qz5m8eGHvn54haGRCUkwPppz1EVKFUDQSSiMgsr5gqv63/cJx8nmS+
         AADQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853758; x=1798458558; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3gAC7YPr4ebX6rSuqrTGQLzE+1rA5M5NXwT5EWbWSVQ=;
        b=Ysttqnt620L619gqX7sDkR9clasjf0K/9n2vd85l5auolSbXGnucLK+74rp+xdJhwc
         p+1ZRStMbauA84M5qTfMn7FQJYwJMD7zRajodw1JVtlUeCeawyhjkCjqhfwIr/oH0xre
         FNDV+ebIjcOtjs8rtm9NhzM4vxrYuUQO2Ec9e+asxBicEkQxIBW/MGQLC0IXU9zekDsM
         ZE/+gJ5w47S6W0jLHMVK0OZTEv2Q0YFdbJzIdEbxPaic/tqfJ0f17BS1i7vx9xkqyNFn
         G+UeoObgXk4WdxrHETZNglPrhnpmksfN6zuJpEbgkqVAAxZvhOR168mJPwXr6FF9Qzr9
         PiTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853758; x=1798458558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gAC7YPr4ebX6rSuqrTGQLzE+1rA5M5NXwT5EWbWSVQ=;
        b=vuaLpkXhUFWfUtulMJiFsVqFI890ftkyfDaQz1ls/zcTeFxR1WSdrKzPwPAyvjWnIV
         taFEtyIfxp4DeEOefRKtGHfZyYLYVAEM3I7IZJNshpFYn4Ql5JiSrT2e5685MllVDgiS
         I8+6UVgReoAFzdj6sMaN1XmnlFTfpsajPCkHqTMi80WLOLlFdp+x6T+rMC2z3UYQk4jw
         x9081evgbP84IVQmehAravqtk0UasZJQSKYURa5ulNO9GeoZaLU74/rVjTyhIjpw1knO
         qcdUeub3URG/3dpkDv4kpahrkt2T+/txU4UKJU908/9HOdFEpguao3ozpLub1ll7nGWZ
         ZcSg==
X-Forwarded-Encrypted: i=1; AL+hErEJbQWYAUuwJ67OvbvX6Ynlw0anQG3JS2o+Pwm8gHtAk9aRdRuoD0zsFlDDBUcl3myMDJ18pToY+w==@kvack.org
X-Gm-Message-State: AB4q+uFk21976kpfVWOVU9b0oQev6QHU9zJZNwfngsA85zqZ7KkzE1JW
	ESy/Can0iqdjQUEblAz7geTkIxT+u+06Pg5wOUJsUOBBwkDmwbM5W7pUMu5CyiEnOuTz33j9psW
	okBow1dMeATm8JyBK0nj1T72JE9kdTps=
X-Gm-Gg: AZFdTZckOprxCQSMIKRKCbl83albj/sII+yX5mNpnRNx6I+PDLYfWpUYJ9n3GGnSE0/
	6xq/8+3jy4YEJJkvMUYNBav+PBf9Nv+xiR49BDR9fJZkilCTqbRa/fJcX9WnRUuYko2fLUmgMAh
	TGvdea35k0MYqyT8ayrCcy3NQ2B/Y4F5um58S+Jlo/QCOL2kTM14/L2koGSpUCtUegZWhRE/Yt6
	sQA31aKAiGNPtjCIsSjohhxEj/2zwM90k1IA0pPXjUQiBKF0dk1ES7cI1GzwOfdUOrOP3ySZAS0
	owubsozFfYrIQNOtVbgVQv+x9TKsq3oaUI6ZO/3osjHK3qaY6y9lCPZcTcHCozI93nKtXbUCRwO
	BKiLDItqto2nzqZeHSlI0k1YevHhAvWXFerV+btkwHI3f/x8kNZpJhTq2f7HDyg6GiV6fuPGy+g
	WedLE42VJoOfhrs31UhnGxwVu45Lg9T1f/MPo8fs8=
X-Received: by 2002:a17:907:7b91:b0:c50:62ca:6f7 with SMTP id
 a640c23a62f3a-c599c656a40mr406793566b.25.1797853758291; Mon, 21 Dec 2026
 03:49:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215121904.3777003-1-xavier.qyxia@gmail.com>
 <20b823df-7a3e-44a8-b88d-39b67a56a766@arm.com> <CAEmg6AUTyi-K470dNkDp=HUrjOvz+pKXULjPSi6ZyiffJYBUsw@mail.gmail.com>
 <f803f760-03de-4cf3-bef9-f1fc46fdfe4a@arm.com>
In-Reply-To: <f803f760-03de-4cf3-bef9-f1fc46fdfe4a@arm.com>
From: Xavier Xia <xavier.qyxia@gmail.com>
Date: Mon, 21 Dec 2026 19:49:06 +0800
X-Gm-Features: Aa3M54p5vi1_SGRSL8kj7WlZA7usRBXobaI_NwK-sZ8-WFXsonM0X9jxSjQZ5zc
Message-ID: <CAEmg6AVKz9SGW=ToKVBW8ZU_zfJ6u6obyyowCXcN1==utY2PZg@mail.gmail.com>
Subject: Re: [PATCH] mm/page_alloc: make decay_pcp_high() always make progress
To: Dev Jain <dev.jain@arm.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, linux-mm@kvack.org, 
	surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	Andrew Morton <akpm@linux-foundation.org>, huang.ying.caritas@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0E5C31C0014
X-Stat-Signature: cdnr3py4apa9hkepgdc41resm16ybnb7
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797853759-632214
X-HE-Meta: U2FsdGVkX19E1+vksdxVPVxFlPlZ8WCVdcA8tK3MLbXGkx83AfRlUKOElS9E2JHHky2ZtcFrhEeBXDxqVqr1WYtwzD/L7Y3z+xU2Gf1QH19qsIaC8p1JEjfBbVUSEXnsNggPWJFIjdP9jMH3rf1HahhsBHDMmeR5PH4U6bv0L/GliUDNQM3GrtKCsTdSxSGmjtTuMVWA/jdQ4/6zEKA4Kav063fxmPYJLR0teb0tRcHSnHObrBZzAZxS6xkIG4jNRFewDMLiQiexU/kYwqaPvb86kpU1Wr/E+EmgSEudarSv8guB3NEC3Vkmo9JFZ/rwF+kFESt5BjG8TXvrJUaTIMdrLMD5ZcQdMAfjtDijJ3PT1rboP3n098EJNoFUC2ivjWvaiJZ1AEjDVSt9yJ067r3Tebcs8Tib6nGsT9HVP//AulZotKqBPjhdntf5n5UHt4T8JQKLk0EbvZGzcapdU9+mUYoVsiM0mdcna0xv8TfuiIcePg0W2lqzMUqy2t4n/lVgeyofJ1zEs5eTlgZzVZc/45LKNHEEfrJZm4s1IixV1FCSN/C9hAHea5l7ciE4evhuwX96YiZXvIGVbgIJ2ZiMWZC12U0eK1WofjfWfufH6UsQd70RSms+I3xghHn9cTCL+CqjFDSmzR/RlKbrx5cw+Bcypq9UHtObZesJxqImWwMRcS+kVEttl6w3yEkL2LvalSC7Vmj5+a5Oxe2fO2OGKtF5EEWOrk9+dZ3NN3kSWkOD+p9ubnZD/NT0j3twgdruobLMdIgi91/e38f2y0jlwPUgL29Zy6xDm16PxL7d1Y78c9TWybON4rcuF7cssdanFUNR0Qn85K1cS6S0xrpHJXpwcyTSO7Rv5ZHB5ef0VLUTvf3O2MXVqmowAIMVE501kZ3kiL9nFf6b2ts32mo374yFttRDqO1+dvg5kdmEaDY87n1Cd3g1+j6iy1mUDcy1kjRKiqgmRl3yUfT
 PFj2LGKr
 kjzlwm3mdd+bpprJ3z1gDHKCa2JcBKRsaAfAw27iC7UeW8kpCT1xZ35hqufjYOnR/jc+diRxNW1yij0Yc7xCusOWwDH35mxYS7+nndKXT27ut/JkEw+9RLQfBa/E720SMAV85KZM4exShB6FYRHo9B0D1oQhW1fscN1xKP/NnTXk2WL4icAoqQMeLK6apDfyuxTul/T1fMMlw2ZyLG4IX0zSZrI/KZoRhyvtUHNO1VXvaZPvb9jPKe9ISkDyetZAAEmdciwjdHIaZNmY10czf/bo03ckj/8IOHcnyp4sQE58D4gcU6o4ZV1oTtVGC0qAJv0YwFopB/D+2MidlkNGtZ6MVUx9NNKmNvDiNuwX9H3TfeRWyhAJwhYiYIzKovFV0JVVXO7SkRlaOxFTvoID6o3OaZX64PKVxvV56TJRpVtVPjo2v1/D4GxheHPxw8nRyNiUN6nENGQp2lgkzgFgnek4th89N10r4zaCCmQyAuKJ6e3/t/eGFZ1WRTl4Qe2Ogf9tCi+SSvGS2BJkuXQy/waFsOAIFwa5TlsnyhKgUKL7/zPtleCfW2QlWc5WVMSv19wjPLQNE/CRg3Gr0hHZxiGoQiZlu6CyNsvtYt1PxXe00tFAoXVIImLrCud289oWc74nprHPsTNcGwmCcVb6b8TlKeF05E24AWcocxIsh5gxcoRZ+JdHGbsrf68Neie53lJVWt5iNt0xi89DUiZuLJJgpdZ80ggNDm6Hk++1Zkh44qgiu1aeealIskQlHs8whQQY0e2qVE0NmHLNqLo6swBzncsDHdOGYoHvo8XPNrACUR3iGny1rqjkJ0bvfW6zRw3Qz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev,

I see your point. How about decoupling the decay of pcp->high from
the drain limit?

Something like this:

if (pcp->high > high_min) {
    int decay =3D max(pcp->high >> 3, 1);

    pcp->high =3D max(pcp->high - decay, high_min);
    if (pcp->high > high_min)
        todo =3D true;
}

to_drain =3D min(pcp->count - pcp->high,
               batch << CONFIG_PCP_BATCH_SCALE_MAX);

Using the previous example, pcp->high would decrease from 16 to 14,
while the drain target would still be capped at 32 pages, leaving
48 pages on the PCP for subsequent calls to drain.

This way, pcp->high never increases during decay, and we preserve
the per-invocation drain limit. The existing drain loop already sets
todo to true, so the remaining pages can be drained over subsequent
calls, even after high_min is reached.

Does this sound reasonable to you?

On Mon, Dec 21, 2026 at 7:14=E2=80=AFPM Dev Jain <dev.jain@arm.com> wrote:
>
>
>
> On 21/12/26 4:22 pm, Xavier Xia wrote:
> > Hi Dev,
> >
> > Thanks for pointing this out.
> >
> > Indeed, FPI_NOLOCK allows pcp->count to temporarily exceed pcp->high.
> > However, in that case we still make progress by draining pages from
> > the PCP.
> >
> > For example, with batch =3D 1, CONFIG_PCP_BATCH_SCALE_MAX =3D 5,
> > pcp->high =3D 16 and pcp->count =3D 80, the current code sets pcp->high
> > to 48, limiting the drain target to 32 pages. Forcing pcp->high down
> > to 15 would increase the drain target to 65 pages, defeating the
> > existing cap intended to control latency.
>
> The point of decay_pcp_high() is to reduce pcp->high. I don't think
> we should tolerate a case which increases pcp->high. At that point
> you are "reducing latency" beyond what has been set by the heuristics
> elsewhere.
>
>
>
> >
> > In the case addressed by v1, pcp->high can remain at 7 indefinitely
> > even with an empty PCP, so no progress is made at all.
> >
> > I'd therefore prefer to keep the change confined to the second term
> > and preserve the existing drain limit.
> >
> > What do you think?
> >
> > --
> >
> > Thanks,
> > Xavier
> >
> >
> > On Mon, Dec 21, 2026 at 2:58=E2=80=AFPM Dev Jain <dev.jain@arm.com> wro=
te:
> >>
> >>
> >>
> >> On 15/12/26 5:49 pm, Xavier Xia wrote:
> >>> decay_pcp_high() lowers pcp->high towards high_min.  One of the terms
> >>> it takes the maximum of is pcp->high minus an eighth of pcp->high, an=
d
> >>> with integer division that step is zero once pcp->high is below 8.  T=
he
> >>> limit then stays above high_min, for example at 7 with high_min 4, an=
d
> >>> decay_pcp_high() reports work left to do on every call.  The vmstat
> >>> worker keeps re-arming itself once per stat interval instead of
> >>> stopping while the CPU is idle.
> >>>
> >>> Make the step at least one page.
> >>>
> >>> This needs high_min below 7, which requires batch 1, so it is limited
> >>> to zones with less than 48 MiB of managed pages.  In a guest with a
> >>> 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
> >>> vmstat worker kept running once a second for the rest of a 40 s idle
> >>> window on an unmodified kernel.  With this change pcp->high reaches 6
> >>> and the worker stops (6 boots each).  On a zone with batch 63 the
> >>> sequence of pcp->high values is the same with and without the change.
> >>>
> >>> Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
> >>> Assisted-by: Codex:GPT-6.3 Astra
> >>> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
> >>>
> >>> ---
> >>
> >> The idea makes sense to me.
> >>
> >> But you could also have a case in which pcp->count - (batch << ...)
> >> is >=3D pcp->high: pcp->count can be greater pcp->high for
> >> FPI_NOLOCK so maybe this is possible.
> >>
> >> So what we want to check is that after this tuning, did pcp->high
> >> decrease, if not, decrement by 1.
> >>
> >> So something like
> >>
> >> new_high =3D max3(....)
> >> if (new_high >=3D pcp->high)
> >>         pcp->high--;
> >> else
> >>    pcp->high =3D new_high;
> >>
> >>
> >>
> >>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> >>> index 2fef4092c913..06c79da5536c 100644
> >>> --- a/mm/page_alloc.c
> >>> +++ b/mm/page_alloc.c
> >>> @@ -2596,7 +2596,7 @@ bool decay_pcp_high(struct zone *zone, struct p=
er_cpu_pages *pcp)
> >>>        */
> >>>       if (pcp->high > high_min) {
> >>>               pcp->high =3D max3(pcp->count - (batch << CONFIG_PCP_BA=
TCH_SCALE_MAX),
> >>> -                              pcp->high - (pcp->high >> 3), high_min=
);
> >>> +                              pcp->high - max(pcp->high >> 3, 1), hi=
gh_min);
> >>>               if (pcp->high > high_min)
> >>>                       todo =3D true;
> >>>       }
> >>
>

