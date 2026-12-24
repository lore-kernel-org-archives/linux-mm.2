Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0D18606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 18:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkAC6fi5
Received: by kanga.kvack.org (Postfix)
	id EFC676B05B2; Thu, 24 Dec 2026 13:15:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EADB86B05B3; Thu, 24 Dec 2026 13:15:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9BC76B05B4; Thu, 24 Dec 2026 13:15:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B2B216B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:15:10 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C0E7120B52
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 18:15:10 +0000 (UTC)
X-FDA: 85579678380.15.136F752
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3537E180019
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 18:15:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LkAC6fi5;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf16.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.217.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798136108;
	b=EUnaPhfs6Vaotq8XUjxRmGjlM3t1Mr1x5jgDd81Hvor8zxaIBbMf+y3+pik/b98V1hFCaG
	/hpK3mrXwAwyojPc3OB/Df2gpNs+0n9r+VPVrJNYKbMC4O5sU0x9gQzybwj6LpKfZGi/6d
	oCfpnIyDHctdPFzMwAfYN0hW8NGgC3M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798136108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
	b=ZptYU+h7PlAh5f8H32ft/12vnsHoDljunaDJR/4jYhM/7ZJ0HCgefMnBuB9DYGPlRB/1vv
	85dT0vdO7sLl8liXR/rhfQfe3toe7Ak4u+mJLHXZBCZSot4Kz340ffnQ9Jofk+Vuj1kJkp
	ra0DB3KPg3dPA/MojGwUxu3HNRZRPCc=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LkAC6fi5;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf16.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.217.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd8fd40c89so862518137.2
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:15:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798136107; cv=none;
        d=google.com; s=arc-20260327;
        b=YooW09GykpJMMTqteXiwPp6mhl55vfxPcr1v0yIH6zA2+GBqrksmf71M18fxyQ3asF
         PRFZ/eT+e4nM2v4Ymsy830Q88n7LiOOoSjwIeXmrhX5CKrMxvx0DdiDOy0sOk931tVeJ
         W62iAcjkW6xAUrTHLfz72BWlybAScQpIHcbsTn4iOCd3JyvCqzAvHU8aOOFlJaaku3Up
         OxfpcESr9tfuspwzPZPLWczN/sN5rreAVVe0ZrYtePARPKHyBbfcXO/l6RfwzB3fdMJz
         xhcDuYR6lX51onfhbGUttmrN1+JXKI+dwObjWKBCSrU6LCbkf2lMdFIVuQIWbT/rEp2x
         sAaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
        fh=TRXefvzwNJq2xK4dR9vnsMYtwgt+5EpY3MbZb0erH7s=;
        b=ITR79wTf1JOnQmNih6gqKYJ8A7YumGyJov/9CByxEqxejLqa2EFLdD9W6hOclH6PUT
         djefRbSBvNY4HWqwy+2w63CQSgyPbIFizcD9pffsmk2zlrGmwlNOu8YS2tvME0kalvQx
         CkZ692thoy0g1RZ5OxpPoIOC4LgmFSE7RBMsePtazWAcmPiu3rButZHxer49ZLw/AX0u
         anlEO9Sj+nbNTl0D2wJc6CKCHpuwn8fyzdWf5bECkxxvKgUcva+8G3RTB2wG0W5tqPN9
         P5TGOeWTTXgvX9HWZeuOEb0xBEFPEld4B980Aj0NEpRhFSO/I1o2A8Rs79/bBoEqfW7J
         jFTw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798136107; x=1798740907; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
        b=LkAC6fi5voRkpI8+Ha+jfTeBG+FRFtMDgvIX4NeFa01HctyWzJ0tYWlBNuI4SGkkbg
         87tZ8BDi3ziu0UWfrVqbiPS7noB+PPaVx6q+Y7ZtnTz40bBnLrL9k4Z/jDfLdDfBO7m3
         sQvPBuPDdNve4efN8Qayah7v8tjZImdg+EUkVMDHbAtfXn9vZ3+ZpB2lsFL+DeTYM8kM
         y3mAWKq6KJzIOtb9Cc1YcjjfWsFHCx+MSrLEH/xyl3Mac9ZLbojIbyv+fbvLvCIb+2xy
         BLEB0sehqNbaXniC49Dd3M7QtDalePyuj4PobG504HqXAOhl7WXSwodhEQA26XDKIxVW
         ntNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136107; x=1798740907;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CxSy/r+uVMGmASsjKE0PW69zCgr3QLdy1OAM9979zrE=;
        b=KW4pG5agMLCR8IB6JuNYDfvxbQjyseckp3yX+Ukxh1A6XD2hakemNfM0e8Z5oItqb0
         rxC5dgxY18gK7SDtKNZhs9hG+6CjbAHSyUCY3xQ2CGQLJ7VdouYnMoog3s0mVT/HvK9F
         7T7vmhi6wY20k8zBpb81WMNd3x8LvTxqtjeg3ZOJG82m/uOZKlsHkXAaPdQMP6f18e7F
         XaMprU0scOS/7MwIPLggUvk/SKC9li21q49SV/oO8Pyyv4EfOuyaNxoG4JMxFyV7molq
         r8Zqdg1XaSUWW2jzPV8aSShKl34P2Jsr0k29UqQ54z1akiU66Y3IyFqQQKChJifb/oHC
         iqIQ==
X-Forwarded-Encrypted: i=1; AL+hErHKbVWwNNxj1eUL0XRdPhemNYTVt3Wwgo2WRWhRp2FQGyu4ArbDlewVklRPVSsie8jWOTvSyDRjjA==@kvack.org
X-Gm-Message-State: AB4q+uHhY1yL64YZ1Y9A0GuwzDcmr4GDtb6qZrc69NbXHpEn8o6xnuXD
	h783ppr/w0PjcU+PcEIA7iFIBzjgqzNzZFCdK5F+8HaanOWC8IhmAKl25gtruue/3Gd7bFL8pVq
	RT2WSlijmtjOgFpuHHRpBNchgOKfVIfA=
X-Gm-Gg: AZFdTZf+8vCEd8wUeEKaguicSFaoc8mMnd81cgbqtdCoabPz7qwJDjrde1Br0xt5yax
	QIJf8Mxua1uaCwn5I1e9+lQ+btC6qq/Fcg5nKIt2ALiWTyJ9MNt5DvCL0pliNCjtugOUE4hW92D
	lu44WkWw9h08T11D2q7gZwg8ILKmhLNLTpyxOCakkox+Pc2wJeJShCLMSj0H8Gp1COEeoU3s/Rh
	UELF6HdnBsgre96BL+zEFWXJ4m3w7gkFjNXm5hUk0kPIBVyC0f2z9yPVz+wkRwGAVRdXFlbnIfY
	QplWAkdfTsM8P7hTwY6PZuHiWR7p7KLdteXFWkfW2jUd5UlTtA3jZPNIiHHq2+LWzyj8QZdqhJz
	4myDPPL6Tfy3mOHywWA/j2keMEWwfNSAjT+20miPzv99IZ7ighv2apU6P5ZvLy4OPG7iKrCBzcn
	k8vDPN/xwY/yfroycwqMr8ZE7OiFyUdCrMEj1+
X-Received: by 2002:a05:6102:14a8:b0:7db:1584:4987 with SMTP id
 ada2fe7eead31-7ddbffd8a49mr2832091137.8.1798136107187; Thu, 24 Dec 2026
 10:15:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev> <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev> <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
 <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com> <376a6105-9d36-4041-81fb-649b1951e5b0@linux.dev>
In-Reply-To: <376a6105-9d36-4041-81fb-649b1951e5b0@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 25 Dec 2026 02:14:30 +0800
X-Gm-Features: Aa3M54oO3YuF-CYum-KPBzgSqx2kEtCHmOgQoHwPNQYU_kZDc5E-klCQxhos0RM
Message-ID: <CAMgjq7AV3vHhZ=uJU8EVf2839q1KvU41UY71poidm_De=01wWg@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, 
	hannes@cmpxchg.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 3537E180019
X-Rspamd-Server: rspam03
X-Stat-Signature: 66ydeoh56iezodcwqcttutcx83u1zc34
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798136107-491693
X-HE-Meta: U2FsdGVkX19qzKalB3atm3f/OycOXAO7TnA2jAB7am+GGyNWlhTCiaq31vKzkD21nnZ+TP/dECoyoYU8hDb/+5un1ImblUhGeKZHkv4clGCE3DBjt2iGmn5AFiZICxt6D0Ct2/Z74dNOQ/ymebmhGHP3KdRYPfdY+uxAbTQ8OH4oxAxUR8AOidukY0lXxJ46YOzFSkMhKI3UsrY2rrxb/0C0TwX1pSjUTjcv3IqS5e2QCgQchsqNi02PlmW1mFG07vVPDAi6mqhg3yVgrFKj+NUGGYDa5UwunXjCXF7fYFiQoQBB14CUWzdPxfu44cx3/QUcN1JcMEDrDxoJRQIWRdXfgo0i73VEakM1icuB95EG1XHcM+f7ChGZSA1Qq08n/Rl1JJB06RXEZ1TQk4+PxlBfnq0XEvXA/73PxKg1u09k06dv5XBs+pfhgWv0Ho/jfEyMVH+iEqV10l1EeRCUDZC4i83dupdrjbkp6MjXYcINhUDQ02tItAgqZYU7KPqdekWajc2YM+KMQtQGBUPQENBhcHOJof3kPOwkfK3ugYSOJDWg45EBx6RNoD5M+XF9rucI5aWHmvL6zvZS2vasrDSAZVwI8HhBDAu1iJx7S6hpdL9Jugek0PxWxQJAij4VzK+nDMDlA6VKdZgUx+F9chc0c2a9tZ9euwkkjfjuY2bIewU+hxy/YSFgdhSQ4NFHkeZV05ljq5usmzPtHuUFqhGyPjRkLTlr2xHQbUNkC0W7qcno9RvW7D7UN0Io2m/8UXR7NP1ozPAGRFbYcJwoimGE+c5XqkfMXUy5RjJDKb2Zi+HbzszESzOQveph82LPS0fgr1ljuSF5c9iJyzRQQoflMJpg6Otxds9msqiGA21d9v+WYGyGiBA3f9byGBX/3CAP2JcD1H2FplqVcQiNaVRWIjuEkVjU7Qo9QNsXYs6C55BvQGwrA0aaVELZxU/R4+U/6n8T3oSoT0mZqfj
 Eod4D30w
 77WxFHGtnVo5IYywqfnG9y76bv9cPXIvdNyP2nAiWTGrvqmCOg4qrFDSZHB7HJXXsClOQjAwirJrjm35R/u7kJg0Uz+oJgDdErNrD+cAQEAdhSFK0lbDllMpfMgVV7/lMKwJbthQkkI2SVEgKIiOrrPo7vRmbEW+TWcVEPvcuRgK/14hzL+8ACVEzJ+B0G+/+6q1ZSn8TRJjbbC/8RASCh1Nu8JniBUsb4+Fk00L6LGLkCEhy0cauqVOJ8OOwULgT9KFdTg3O8IObp51nYGSIMOF7EnzEzI73TjmY7bgF31AovCsXD9xHJG/SDCTLIvQD4MEk9ctcutPd048S5Hg9AfYcTk/tDbwEgGSY46hx81V0h5O+DBdYLcyGnw/q0u8jRKM16LoGTmpBuGIDC3RKAAb98fUo761RDevfxFuQWfYFbtoAJvPLb41xUp6jMcKRrSUKxuXj/3zMoL8GOy9OODOEBKRtLPA9DAEknEaSHpl430mgcPC8g6n4BPKSVaNVp8tYgLxDnSFR733e0a1sjb8yUmrkz2mHtNFh3BJWVG2ceJM8AqOjlwofn9HHOYlM16SZnJxu6vruhVWIr/d+9nF8NSNX+Z3q0EBThy6CTDNVmKySl5IibXRO8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 8:24=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> On 23/12/2026 00:28, Nhat Pham wrote:
> > Just to be clear, before swap table rework, it's *always bad*, i.e
> > either way we're paying the full metadata cost, which is statically
> > allocated.
> >
> > After the swap table rework, we get to be smart with the allocation str=
ategy :)
> >
>
> yes!
>
> >>
> >> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
> >> also good? I have a series for that (discussed about that many
> >> times... plus the recent objcg_map) but considering the load of
> >> ongoing works in swap I deferred that swap table shrinking series on
> >> propose to avoid more conflict, and pushed on other parts first.
> >
> > Always good to reduce metadata overhead (to save it for something else
> > *hint hint*).
> >
> >>
> >> But anyway, having a smarter swap_prefer_free_cluster looks good to me
> >> at the moment, we can always simplify it later.
> >
> > But yeah I agree. I think this patch is small, works out of the box,
> > and is backportable. This will unblock real deployments.
> >
> > Let's just land this now? :)
>
> Thanks! I will send v4 with Yosrys' guard(rcu) recommendation in the new
> year and hopefully that will be good!

Sounds good to me too :-), I'm trying to lay low on emails a bit while
most folks are in holiday mode. See you on v4, I'll check that out,
and happy holidays!

