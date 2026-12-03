Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24A10606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1Tz9ak9
Received: by kanga.kvack.org (Postfix)
	id 4AD586B05CC; Wed,  2 Dec 2026 20:30:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45BDC6B05CD; Wed,  2 Dec 2026 20:30:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34C2B6B05CE; Wed,  2 Dec 2026 20:30:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 026E76B05CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:30:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5E422A057A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:30:28 +0000 (UTC)
X-FDA: 85500941736.20.00076C2
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	by imf22.hostedemail.com (Postfix) with ESMTP id 61ED8C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:30:26 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n1Tz9ak9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.171 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796261426;
	b=J5SXqui1I9KHY6QQoVqtmJH3kMS4zOpqpk9gAGwfasJaRHqyxT0Pss8MB3Cbe60g9HSwD0
	1wKnUdjhB4A/L+LliNPaLxwc62M9gZ+OS1DgT2x72metjYJsmYbXUVCI8/xe9bq51xHHs0
	shQemdcdvrGzWO/sfADO6ErlWE/jF7M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dnJuRIu7prcSC5IagpaH9G5eWhdwYyZbF/HdU9Bn7VQ=;
	b=owag4lE3XBU7qOQmU3VOV8+NtccsWvA4c+H8xT1oRO7xIqVsndgWk3PElAsMzRt0aGl2Ev
	ThA4Ibucgxa83WENeBJoAcnNW38B1zlZUf/txaxTq2C2AAz8vbOnTGsKzGL8Yr1dcg/qFQ
	cNFcZq14MkrhB0Y6yHgeVgGYprPNR/8=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=n1Tz9ak9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.171 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so11754281fa.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:30:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796261424; cv=none;
        d=google.com; s=arc-20260327;
        b=VOuyoqSV+Qwdka9o08QHi1qleH5/q0kQ9c2CO2F2QZRmMhhhK9NjJDd3pUKrRYmsA9
         HJtg06tqAfkswAk2v847zwvxWpIhl90lSGv9TKvtnIJqlxWEGbm08kl942rLaZtbEUSL
         c7DTobuihAgRxA1HosSN2eRyLKvg4qiIKduVVRFSPyCrtJI7h5PVJZ6a3a1G/BMtgffW
         hzYC2EWWg9ZLA3GGrSqyLqc1UIZmSnI8Ze328qc2CC0SOFUNBmkTwsFxdq78KPlIThFZ
         qI9YQh9TWofrXOWCghmRxOgrpriwckgi2wRoSwg6ZBX7XSdpfQROSwvzkn+SvqMuyWH8
         G05g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dnJuRIu7prcSC5IagpaH9G5eWhdwYyZbF/HdU9Bn7VQ=;
        fh=PjmtMv8ilf6VHgFcvSs2xh+qxc0Wsi3PsRS0fzSgdxs=;
        b=geQsgWW87BrgFe3PLKvAAkO9T+CD3WmkSl7bX1hOp2KY7dbR8SybAMvceSc+3UztiY
         UF84uSbfeRGieZlkXwoLXwCQkdPLfnSrlXCJzE6sEFnjDWPiqzCOkNI0EEdSdnUw3N2y
         hN3I3CSghvpVDKLL8Ngsj9Dpr9EFmLc/HtxkJiiKb0QURgQIiP2fNHlEoWhEHNk8Vp1f
         l1fdrRMCC3W8vd8lT564JV1TVr9Ajs3337X9vEq5lbumPCps8Fq9I1wtOIgK1Cdvmk/O
         x4O+nUElMlwnQhPf+Layzq6gmIjJKno8y4Zz8prZLZ5dUsjULUUo2qIgdlC30vsxeLon
         MsQw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261424; x=1796866224; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dnJuRIu7prcSC5IagpaH9G5eWhdwYyZbF/HdU9Bn7VQ=;
        b=n1Tz9ak9dDhmwz0kUux6SuzUbJfbhosGiuWiERCjSW9bGWrzOshTXcX6NBmWV1NjKk
         hHfH5ESMcmISy3MDxYAImSu3ws+TeeFKxnWpy5TizCc0it8QWrgTg+9CaPl9dDb7MzFP
         UQQYW0CbIzRdn+WgLg0yw0xdpch4+BvjVzXR4u11akv8E/oDMoNWaosOUUw7BEJcuDBD
         9Tq3TAGIXajaGoeZxue1v2Fg6DLovrv46/hdIPHg9IbUBsYBoc51dWVTpmcMA9hgW49e
         +O7MfA/kVSQ8/P5GsxedLKwZyTNXeSUEHV9Mz9G5aLjgEZYt9HOcwzqbNbb0HW2Dyx67
         dDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261424; x=1796866224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnJuRIu7prcSC5IagpaH9G5eWhdwYyZbF/HdU9Bn7VQ=;
        b=bTMFaxve9FibgObjpQYn3GZiFkHArkXxHtHYaCdg+DFnLA586totFtQKV+hxpuMY69
         mlvSvFK1k3d49YUQb/auPoANSfcjU6E6+rxq9Bf2q5rWyEOH8/ZQq1GAxfo6XzV9Ghw7
         bukXP9augh7SBW0t/LE7srkUYedrQSYH4JIiL4IQJSrZTgzoNpe419SDHALOqmzhnvEj
         deljwjO6FTmF1LBF4UqrM1fmuHFTn8J9dLSkl4BgMlrwt2SPR249CiJeWRfUJO2GqEL8
         uIlmpr1SvV/Nfpl6bPLqsqVuDY2O/k+pPEygaN8THzRT35AvkQBsuWtV/+aXr9Nx/Nl9
         ZcYA==
X-Forwarded-Encrypted: i=1; AL+hErFZimkETLNOtfgV2u8lfsjA7Pvcw+Qh91St2SvbutNlYsCYyQ/LxHzlyKFVpn9LqpafXmfepT+HHw==@kvack.org
X-Gm-Message-State: APuU4Z9VCzk/2GKJCQGxzo2xMhqnFyGVR1dIsyQuvyrQeKxZgWSx3QwO
	NOL7OB2Ao7VKTPWpicsdbH7KTAAIGmkWJmIgKOmdbZh4nFBfxSwyR44K4RFz57UJez3gZ3S9pR7
	OjrAKPlkZzNJ6/QX8vwKHiLeJD7jnpUc=
X-Gm-Gg: AZFdTZcNbcAPM2L5MUzSQVxJg7QIT0SY7fjfpc08ZHEw3nh9QTow8Jr4iusJZ7Gv4z6
	jRVEsoCXoCp4E5byppw8IpQ6um7K+EDrNLiZX6Esa68qObLS4/Hmo1TwbHQ3oDqFUF2bDu/JqIa
	Nd7R1ec32rsofKuNeXMZ7L808V7uzcicLkmrBJRBC5hu9uWcnUQYqk9bJ/ayq7BO3/HsRVNvEwC
	ekHc3KigQjqm4T/k+co8QgKua4G+ONyuo1egb3GEPdX9GUtxqWNGZLrO0MH2YyFF/7hMIHAI+EW
	owdgG+QMlp0Gl9y/2n4Vy1z8S3NTvY4xVIY2g3SSVG87g/HnekXCcMx+07o+1pgUN+nul+B/IV5
	dkPaoUevV7k4GeCKTPU1baOTDz+oZJKHL5UiZ9Js=
X-Received: by 2002:a05:6512:6311:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c37aea5303mr64636e87.0.1796261424222; Wed, 02 Dec 2026
 17:30:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202135055.5703-1-hanchuanhua@xiaomi.com> <CAGsJ_4yXHYijD04b59V-HBMbCbGy+rAXP6sLsnmZfYv6i2mJ5Q@mail.gmail.com>
 <20261202160044.24edcb343f3e84981edaec7a@linux-foundation.org>
In-Reply-To: <20261202160044.24edcb343f3e84981edaec7a@linux-foundation.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Thu, 3 Dec 2026 09:30:11 +0800
X-Gm-Features: Aa3M54pBuCXdAtn9GTBR8d2IND1WmX4Qu8bOSzEaq8mmLJb_yGxFmlPiZEfjpzI
Message-ID: <CAD0eUrbbyv4QvG7tgY=9v=w1kv=tYreKNZQWHqF0+EYvT_aisA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: remove the unused scan_control argument of isolate_folio()
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 61ED8C0009
X-Rspam-User:
X-Stat-Signature: f35xe5p6qp9smcyiykoxqrn38d87c93u
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796261426-384581
X-HE-Meta: U2FsdGVkX18BbLjV7W6NgVPd7EvzWf4uNozYOft1MCH0ZsrS+RTSxolFgers63zjbvcf1Orp9DS4r6IXDwkxacDKNn3YrAUXI+XsO4PbG7cImnIoD3gPaCUXaB84NL4Ng1rkkjU6R41+h5j47i4B50u67+8SQmawPL4UFOvK92vOWvwSIazZljHpI3iIB9xm3Rj+Du6ZRT8Y/9oWQh8BgRTTdgfgD7txWQq3UVsEtEID5AD7jS5LhH0N+7zlAdr1d1sE9Z9m7Jfv/UwgKjHsYhZb9SQfue/0oQUPRBprkYJN0/sk2zxv4i6imIvi3otucKC4mQIAosBKdnw5DrgbnzHtjNAZEokMeYMH3rIZ95mxtkTdgVu98GM4QX3AZefz+/7G6+1aRyL2lzKP+gNJvW886Um9wW7iLqmt6km/wRzgBhQTCvyhIr8XRstoOAtXB2kDUESc3f+s1mPQaGIuyQVsBbohkQRnAS5k47H6QKeQj/jF9IUufyAxT3NI0HDZtqIk7rynoUxbFUVf9W3H4ECUyJImJmaRmSyd3kea9A0J6zb5pyBuGsD2cfmOutJ8GdfZQTIFScJM++8zj40MhsiS51VBO/a2wpJgW6obbv43NUHlCcMN7Yyfchrr1OLFG2ep+9Yd/8/KV5khbr+PySVtInIa3NviYwSHqtpzwJ2JGP4mxoJ5ba3hIWtyxXs86xQ9je8fJccMjCtpfjWA3IY2c7DcK4FTInHplrM4dtbiPutO+f/pSToniCFfg7ZOlF5QM/qvN72+0Gvi6hT1YodyfdKSuk2QaU2johw9nRiFV5r4W1ta8Hr31aUwZeVkrh7MHDsDYV9ei2g99+h0CZnAoMy+mHCAcivjNkG/HiKMXh3L+RsQym0qVysED//njMMr6ouOtf8e01YIu5dAVblgxX0fFTHFrvme7zEZVcgMB6RINZRjSe8iNt+o92IV/l7emIlmZLpbhjTG4Ad
 p/CvQduz
 /QXgvcwvL8yBT36nC4YElnxSj4jBug9FqBkzv87NWKAIG0MKQimGyp9Px/bKrOy+9eNya+qWT7/SWj81Fc3CUR+aSOU7gmb9KYNS+itylQ79ydQXnbBEW7z8zsD6yKmgh4zyXJFw1TDGHKjlkjDbXFyAbByMTh/dDJ4DwLpOsVRy9VRkF6k2C0OCf7KXBZjDH5VdUEQG/j66j76UGHuwb7k2OyfK66V1fYxjN3wWNw0WhZRRwOVSj0KqFYZ4TrKHgID9EfJLyrn11SGmbuqqPLT6uVxX6KmnnqzzFpW/j5du5SZDE9OHqBvEYgwYkp14Brz2ZprmXj/ktg3Jeo94xsizP8tvyrO2wg2MUU4kBg3QWyy5aAqRNx5NgAb0c4SeDbeqS2Yy1+FD/bNKCuekYS68OZtik2XTCOHLbJZcBBbItvLkhQ84DlNLGdfyY7oxv9NoOsJDm80SAnIFWZrj5gJmjyyHtfYYPgvD4yemCddHvBt5wfCyLil4EIRcsERRepqPI2sWbjB09vrbic75L92NhbwG0kYZ04EM5QXZF0xFbvYORPI0DXppSRcubpD6YMCpObYvkdUA6RUcusCxpkVYRE6DgvW48LxXdpCx8ocLeWjS5KaurXHYn/cnh4LiuBePrXhtFAtH5Hq0dOVDi0bAkHefjLMbQGbdAjFHw1kDUUg+trryYDeKBBDBku6T2NiM+ogm7/9DQz8jnNmM3vaMkybUrgNkvY2D5bl4ZLyNp8hAdBgOqtftocEz7vlyjCVY75RbTO29EebqJ2+pro+tLXo1QTYnYyd66c2LEnDss6jCe7AmPyVnZa3EReise1EpB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew, Barry,

Thanks for the review and for queueing it.

On Thu, Dec 3, 2026 at 8:00=E2=80=AFAM Andrew Morton <akpm@linux-foundation=
.org> wrote:
>
> On Thu, 3 Dec 2026 05:15:03 +0800 Barry Song <baohua@kernel.org> wrote:
>
> > On Wed, Dec 2, 2026 at 9:51=E2=80=AFPM Chuanhua Han <hanchuanhua802@gma=
il.com> wrote:
> > >
> > > Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrain=
ed
> > > check upon isolation") removed the sc->gfp_mask check, isolate_folio(=
)
> > > no longer uses its scan_control argument. Remove it.
> > >
> > > No functional change.
> > >
> > > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > > ---
> >
> > The patch looks correct, but your From address doesn't match your
> > Signed-off-by. Please send a v2 to fix this.
>
> Yes please.
>
> I often just fix these things up because they're obvious, but
> git-log|grep "Chuanhua Han" is not obvious!

Sorry about that. Gmail rewrote the From header. I'll send a v2 with
an in-body From line so the author matches the Signed-off-by.

>
> > Feel free to add the following tag in v2:
> >
> > Reviewed-by: Barry Song <baohua@kernel.org>
>
> Cool.  I queued this for testing and added a note that the email
> addresses need work.
>

I'll include Barry's Reviewed-by in v2.

--
Thanks,
Chuanhua

