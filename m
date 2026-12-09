Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8163606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0BYhUoW
Received: by kanga.kvack.org (Postfix)
	id 8FB156B05B1; Wed,  9 Dec 2026 04:09:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AB4D6B05B3; Wed,  9 Dec 2026 04:09:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79A286B05B4; Wed,  9 Dec 2026 04:09:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 56A5C6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:09:23 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BCB6E160338
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:09:22 +0000 (UTC)
X-FDA: 85523870964.16.EF425E3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id D52BF4000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:09:20 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j0BYhUoW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807361;
	b=lNsr/4/nYc/9F/PPZXwKiNU6Mtsd5nH+IQW8Fj5NI1lER0FXYFQ7RKPLlhHabBM6sOfAzx
	Upzmg0D71J6Ab3aXvTAjfr+gcvUYwJ1ItwyE1MuSMgjLdOUBHaIPdSPcQpKF7NfmXQfXBn
	OEcalplLwkoCCXgMiUIbDLs/DCOuCHg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fmHCX09UghR0FzQvLwyQSU+x8N2bBueq8eyoMreW3Zk=;
	b=dnHo1+1Wh3wQIFJMHK82XaR8HBb4MkDghbru0G7a1mWTuIw4b3RF7AykAKE4Zo5n+6QruJ
	OSUxqQCykLAG3nS9/sooW1XAFgWfeCzarzfXvRHmy2S0HsvObAZJRYDzUvWxrApXUvFzuF
	xSLdbnO3FLSdGBKYSadTu/FN6GkwZaY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j0BYhUoW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 152D245559
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:09:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE22E1F00A17
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807360;
	bh=fmHCX09UghR0FzQvLwyQSU+x8N2bBueq8eyoMreW3Zk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j0BYhUoW8MTJmzlviLvM5f0Ig/s8okmboL9DIWlOFKW8yr/YPKDzaydKvIqetYatD
	 nNfipz28S+YmBTGjRGtmk7SqBZq4oAhwqb10gYZsaQ/X7hxi2qS7Adw5e6m6bLTYI6
	 qYKpMISj1AXihdNJ5No4giMxb1MtT68ut6gxsOL+jCvRxlEtLhkYsePdfxyAaGW3KS
	 L6Gz4iNP5/JCjnyVPfoe6mGrEyQ2rdb9aow691hcu11daMDeLkj/PvQxcp1Sc2jZEV
	 vLVuunfmlNm1sMNRMgWcJ6erlyY5JgS7XQIAEQtOgDe1dyXjifMwdj3/4rcTlV/69D
	 WFeqE000EE3Bg==
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9217fbf97fbso7168956d6.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 01:09:19 -0800 (PST)
X-Gm-Message-State: AB4q+uEVNaKLOZ2JjBBgJl65AuTSTjlXowL8zMK/47kBTvlJ25bm8V98
	EOcbOsWKQO0YAfssOS2H2PwMSnxpqp9nCOjaaneS5cjffBRiypQhgZt9cX61SS3wntV4owHKiIQ
	q9BtavfbecZlfB1bhsteYUgtdQpAR8F4=
X-Received: by 2002:a05:6214:6287:20b0:923:cb42:e547 with SMTP id
 6a1803df08f44-923cb42e5f5mr4062746d6.14.1796807359260; Wed, 09 Dec 2026
 01:09:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
 <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com>
 <CAD56fSYSj6L-hWuDFBP4S7qzUu0W7TBJbZaLYiCpvWRnX+km4g@mail.gmail.com>
 <CAGsJ_4zNrHeAgjMwhNtt9t4J0M8W08CD79ui6AG94-sPq179PA@mail.gmail.com> <CAD56fSYQnoDDnp+8f9mjFGB5hPOh1qHBJ2DZkWJYEbOzR044Fw@mail.gmail.com>
In-Reply-To: <CAD56fSYQnoDDnp+8f9mjFGB5hPOh1qHBJ2DZkWJYEbOzR044Fw@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 17:09:07 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z8YZs_exviDvT05JR8YvKwo-qSo62+n-OVu5BY+TrVpA@mail.gmail.com>
X-Gm-Features: Aa3M54oqvyJIXGJFtD0iBBEqOwryvyIbNwPxzLpT9KIgzlxE9q_Lbn_QTzA3bBc
Message-ID: <CAGsJ_4z8YZs_exviDvT05JR8YvKwo-qSo62+n-OVu5BY+TrVpA@mail.gmail.com>
Subject: Re: [REPORT] 7.3: kswapd marks the node hopeless within ~1 s under
 MGLRU with ~45 GB of inactive file cache; classic LRU does not
To: Thomas Andersson <thomas.andersson@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, David Stevens <stevensd@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 56buu5ygtdrabngch8tbie3shq1o5auk
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D52BF4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796807360-755029
X-HE-Meta: U2FsdGVkX1+bRxLToJiorWaiZ1AJLwyJ/q/K9NH1DVl7jsQc2SX6pB/4DlavMZ+fEPZ3NspSp7y/dnrXXTJdV+3xmNDF3aRDuLY2p5kZvxUUIAksQQ3UoYx1Tfi+5+hW8+KSQy+xdR+G5bvFuDQ7EdSsdV8wtUAxM5Euccv0X1bwSCffDdbg0yl87xVpueJ5EFJnHI0kj11cqd48/o3WtesIfjCIHup8hchMMnQTIed5KTWPd83IhvwxbaGzb5ysdhYHu78Sudh03U9xA9vLDx6l5wi11gumm5WdOd3R1gLQG0EG7GrDOXGCeEvm9T27aexysVvgQtweshFydIf+vAaynilbuEOaUp4fdB5pSFjr/GTA5yWNJ6w8JqsyubuPoK0ronGkRYrjVOC2nTNyMg0rFrbZd8cxGrkKM+onQexX7+XPdzaEhVOBHN9lOSGgv1Owcmi/47VIRlt+MtAIQbr/h8err/G25aes5QGpWmILdmpKOWJVrY0AgY2frDRtJA3Ok3+2oCUkMLIGhfePTJvoY+mM49YA0TgnkM7PV/pOeZ5Chj9FgkUJIPCZKtkbGae6yWLsG0dWAL8jlmnn/xmpwKRxE7wYd0yP1F3Z2FLk49804VWUB2/iCDwOJzl3+ir/SEnbkSaJPyR7lJEOYyvRvJWQ23WEDFZnRYWklBB+5OdouSGRD9Hwa+iV9PNCrcz+DmUiUa7HBsZyjld8XJQd4JroNyblhE7SpdIGEzXvPBtqtCOqrCnG1KGp3p/RURUoiNOQvrezPPEy9EZSxk9acIXmQ/XEEAuDriQPwf1CjQ7pdVYnuQZf0cJfFJvjjAKbgJwOvuEj2Qe7Ax+gxdnAOcRWrOv2Np4UwvgllIk96wKICmYlKWigSTI8i4FZI2rQVPMEEzX3hgXKdrqAHMtRDVU1Hj79737jtHav8s6MAq8vFhvbdZkV63N8hmOfStOxLcbww0vkaLjs+uA
 mXYbrNuM
 9F96IlQpqFpMffEJ6Cx+gz3xo7BgRmEfRyZE5Uui7BSreVk5+JU940GB4vQLPDGHFTZhe7wXfmDYO3up10u7MGnPcoHatt8M2kjDkHHnS3VDr1DzLXQ3LU+cQ0mWcx8RI1HSnXJcOb4t0CLrHcr4dwRO47y73J+HWlFlACzvMawRzTK4pMPkEVrNG4UIGqFK6nnEz2oAo5miXvaFf80IOAF9HjdM6RxBF/m93q3F/BIVRbqfboHH9PoQUDgjnoLb6Cqc1ziW+chmuvkGoS5d3AOvOUBe1V/GW6Zt77V1jfArqvn0s6e+8FlmnV46f4nb583LM78sKe1XFG09HTyYXJXs/sBTqGt1XjxD2juroDNPjFtsky+8/uaanDBHPvxKQ8sBZl3F4EluUIivQ8Co8UkevNEHh+WlBzvw9fB7FYZemSn0dg535LEEnC6ESFW3p/MK/oBkFxNwfd4kjww925nAksx0GKJYY0gzaGtHIeCi6TGucmMojE0aQ4J/1cu4s6YUg54zhJGR8kd6zVsih8CitKSO29dfR9qgjPbJnQHpyzpDXuKNNkHjniD6DgpQGLX6tUd6ATMd/e9z74RzNTeZe28vCFkGcOuUaWKPIkT3qF+luSrTbtqF1mSMZb+ls41ebhJp2nHRU8Z9nAx6rAQIugw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 3:49=E2=80=AFPM Thomas Andersson
<thomas.andersson@gmail.com> wrote:
>
> Hi Barry,
>
> Thanks for the detailed answer, and for the pointers to Harry's and
> T.J.'s patches.
>
> > In any case, you'll need commit 9436a736a148 if a parent memcg
> > goes offline after its child.
>
> Understood. That is our pattern all day, so we will wait until 7.3.y
> carries 9436a736a148, and Harry's fix if it goes to stable. Then we
> will do a single traced run with MGLRU back on. Until then the machine
> stays on classic LRU, which has been stable since we switched.
>
> For that run we will add what you asked for:
> - the tracepoints in scan_folios() and its return value;
> - which memcg shrink_many() is processing when kswapd gives up;
> - nr_pages for each generation per memcg, to catch an accounting
> mismatch that leaves nr_to_scan at 0.

Right. As David(Cc-ed) reported today[1], some "unreclaimable" memcgs can g=
et
stuck in the old generation of the memcg LRU (the LRU of LRUs),
preventing it from advancing.

We may end up repeatedly trying to reclaim from these memcgs without
making sufficient progress, until kswapd eventually gives up.

I guess your trace can get that with memcg and its reclamation number.

David also reported a separate issue with kswapd itself: it tends
to give up too easily [2].

[1] https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-0-7005cc8d3f9=
f@google.com/
[2] https://lore.kernel.org/all/20261208-fix-kswapd-v1-0-21028518d649@googl=
e.com/

>
> On offlined zones: no memory blocks are offline here, and memory
> hotplug is not in use. The last week of kernel logs, with MGLRU
> disabled, shows no lru_gen_exit_memcg warnings.
>
> I'll report back on this thread with the results.

Thanks! I look forward to seeing your results.

>

Thanks,
Barry

