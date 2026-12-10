Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BB28606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z4kx2cOq
Received: by kanga.kvack.org (Postfix)
	id 727B96B08BC; Thu, 10 Dec 2026 11:24:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D8B36B08BD; Thu, 10 Dec 2026 11:24:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A1DA6B08BE; Thu, 10 Dec 2026 11:24:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E05666B08BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:24:03 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6EA3AC0699
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:24:03 +0000 (UTC)
X-FDA: 85528595166.25.857B320
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4E9A1C0019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:24:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Z4kx2cOq;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf10.hostedemail.com: domain of surenb@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796919841;
	b=Wb6wmGOcQQE0t6TmYXiK9CY09s/04N264N117ThLyk7SVZBYjchRqWbJk2w7AjAidctaEP
	MPnLIfSzXbpMwzcUYVYjnbQNKpFPdXUxhjcEf3wnyr/+u4Oc32vpwfse1nw1pybQzPa6k1
	sQtU3mBcG37jc8mJdwkYOlSeBAiTEfY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796919841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
	b=27YIpJAhpGZwtQOz+yRCR2FmQ8YvwZ0BUDVA4V9C9HL2B3j4R2owAyhl65oukP/5iVw6kH
	duOCTyqkeYNRUHAblTD2uhlBljg8havYww1kRKeKdTf+XkS6eMYnCysiZaes362Dao4oZ2
	c+sx/6soijqUnx3v4umUhLbBf2eveRs=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Z4kx2cOq;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf10.hostedemail.com: domain of surenb@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so308871cf.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:24:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919840; cv=none;
        d=google.com; s=arc-20260327;
        b=d8DJh9CeAya052W5YzC6PXeoCveObbXSehvNOpI4X7Hsq7HzO222kHBYcTfW9XIZX6
         103nsGwfRTyI7MfWL54rGF58j0+OYl5kgqVnvke1vMDzBHUePrvON3pcGFVJiu5OBKXH
         jKQ1UqK0e/N18Hbh6BCJGVqnbj9mzxJzlN6QKBJWjZ6T5SgG7v978vBc7SkjqAbFuUuP
         KEDmXtDP7zzpmSydI8vvdvd/3yzHQLKlqc73H4sBXV/osTHZhBurrOKYbL+W/rD57do+
         SDSRA05Kxhyif0kwW3ZGEgnkckhJ+7J0q+fmzvlKkSZwTE+1lF/qc/3j7Fy/Z5xE1rNb
         rwHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        fh=/IAbsI7Vm6qu1tTZArzl116SGAKUOcBfnM0n/uI6cJw=;
        b=FAdK83iB47gphWcex/yR9nZE0WWvMgyKz+KzzcTmYcx0NOPFDef+VB0Jz72cuZokzh
         rFGabYKGCm9NECqWo82YUghrx1uCnIoYev9vg0EoGdGI+uTty7WvpAmtfJroEvtwua8q
         LoENb4iYTxjQLeQwZjv8QD4jzQdLZ3ignIkhrI6pNFfYr5+xLtrHvSlsXm4zuHq2YFY3
         ZZ7rwc/TfR1sdoFHDASEwA8PBuqETsGau4Mqw7uBtAuq9wmbg7jR3p7R14CFf5QXLi5S
         OIekljHNjpSPiomJxn75swuyZYRlXHRIL8jz9ru1qJaj/MamrXXckoRCYMVDCYp3LwWb
         0DOQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796919840; x=1797524640; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        b=Z4kx2cOqaZY5/6G3KZ7eqMCHVVssQDCXY6/SwRxT01BbmxP97CiQ4qCgruVmMhtGjA
         ikGbjnFWJCov/9kPzm1sAFcHHJTwn0v1ExiZfaT/pGuNh5MbRgQUpMZNse2+Rtak3wUs
         6Qylf+tuxJWRK+LkvFs8bff/JUk3PUfaZmrjF8kBxx7XC/JJgKhe59tsOeCvXPNfkJtN
         VDDY00G5U/yW2M1kNbvdUZiu1AIh/PkSI2THzP/HYEeZCVQy8WhZrIf890x7p8wBkRCj
         eoVjeFG+1mH5rSjt0wYkuZ71b9uKA854QCebOZhD8b2O0WnZDUjN2/NgF0iJpdBoJia+
         SNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919840; x=1797524640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDADNp5WrMv5YJ5RBANJunPJN5sCIxp0kXKBSO5l3ls=;
        b=q4I7SbTwDM7djL9DFO/6oM/etaI+3QJhq0jhhUbKPZ/HaNebJ4Z3aDy4qPX3zEhydK
         fjxTdkz83RZHdm0Oj9Ox0lRqqiM4RKiMJiOy89q9X/fkxoUPnah257mBzSuGfoceEWLe
         lbMV6zF0m2AtvAtO003UJD/bY99w/mvzyrPA+0hHIUGD2rE1ZggpGenBWzLusAscbwkc
         Tiin4TWKXrxhnns8LxUD9oT7xUY1TOxm0+slU2xLyhcGUaPzrcicBz6e7s7SajYtMUYu
         QLuIozwqpH7Hc57uZSbDj2dgilGkXsGwuvV5cq11NH844ETToRkIbapLa2X151hTvr54
         EBCg==
X-Forwarded-Encrypted: i=1; AL+hErHfDyqRkCN5LxAiaiZg/4Dpn7+awJ1C3Bv7ia9e37F8QONntmdCSVn3POqHqWJSFp8VIgyW1aAM0Q==@kvack.org
X-Gm-Message-State: APuU4Z/isZKlWBfg7d+ZeDvgZKpHYB9NpdI4xQsC7QKb31Qi3dVQNF30
	CE6qC8KDnReyvbQ35QJ+IV5q4zCKZtHZWMiZ8A69EUyADWrS3uPNPoPV59fY/PfRm2awVGAdd/r
	4gmB5XeZNVRU10xZuCFygyWgG02K+K0OdlNNN5qFG
X-Gm-Gg: AZFdTZdEllzfzOdTXVX6KhDtcxFMp9c8GZ06PwPCcHs6n+zBZXQKhGAeV15IIgnVetf
	9C4kVDsZRHechFvXgTLsbUxIIA4P3Q2r1d3ZJoCBoQL+dGbik2zEk2IHzWCMVrwRj4OEiKOjw4P
	Hukr6pTcJJRpBIMgLYYQWfDQFgzYxECdNN0Bf7qg6cKnAephby48HRzIC0dF9xu64nwhnbd+Ke0
	UreYugOgKqWhSVPC29s/yTrKVMXct7EHb/xYU7v2i+E6VH0kehsPbPWXPPTlOLByYdjTKqlcTb3
	9nAzPRxpEGiAlLyYBsDMRGcgEreHCLHD+RP0xJnRsVrDOVoWBjkXWYUdN8P0P9JbHgVewH+WBK1
	dT8wIHkV3s6gQxGZNmtmvpi4gJ5lvr6oOUSRvpkXBXDa3lNJ/kFconmUqC9vmsomP/HiU1c2hsE
	3Hhqwq30cNaFgigJD2JiRuP6rPQ7Zsbqf6Nsee4CGp6oHR7SGIPOLSCQ+foobEJuAfdXTD4Q==
X-Received: by 2002:a05:622a:4813:b0:55e:36a1:3b1 with SMTP id
 d75a77b69052e-55e8c145018mr10863211cf.17.1796919839662; Thu, 10 Dec 2026
 08:23:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com> <axq9PthA3hlN6G3V@tiehlicka>
 <axrLO5LMv8ayfgR5@kernel.org> <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
In-Reply-To: <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:23:48 -0800
X-Gm-Features: Aa3M54rG5kUOTe-ra8VxIsWCc6xQVgXMZYP-F7ggOKbmhZuy6tWOcPd03Lg7tTo
Message-ID: <CAJuCfpHHkf5qHkgvfFnYnYOz_xzGRFVXWe5Y1p8gapcHNzBCeA@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: Zi Yan <ziy@nvidia.com>
Cc: Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, tarunsahu@google.com, 
	linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 4E9A1C0019
X-Rspamd-Server: rspam03
X-Stat-Signature: 98r6cgfds9oghsdmz7e1dd1i8bb66zgq
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796919841-815651
X-HE-Meta: U2FsdGVkX1/+wn6kKuiqHbWYp/4FIDQuQC+FDygxjNJmeT9t+kSMT34MotLFHVOlJAlpsOB3dMAqwOVHV5ZqaVWIxzObwTNDG48GL21sy9edg9+TQsFliQXc5e2L4EyK6y88phcqHCHgVCEXBGcBS+Hd1IEOqpg02FdEnAB85RENTMT6QBfgkrQn5gEC1puzFo9+dWEL8MyVd19zO1UwFRlgXQXmK83/sVQ6bf+li05J4eypW5gQ9NyMP0QLNZv9b85pMyE3CGC/qjdJ4C7h3OvrzgKV++waHHOY1+v9hdwpmHHtxeHV94iCMKDc6ab2brmPyWLv8CTphkD7Hmcs1Hl8wgFXwqQnbWQX6NIeN16DYO9pSLo93Qn1awp8wX5LCHylyqfqlZDugRnlzcW4lJrBV3wcZxEbsQeCUNYAosOJjrSzQAgMMqWBM2OTqZrjgqWrKRegIYZ1Eay7mm9YKW7/ViSMRVAGwWl4+aT9q0FmF89svSqpNLVfiBddwiVyX4WaKZoFlHUUm8OXLyEFDG00udBmvYk9KXoWj8/NBUTFdjlMnmPtYHrRE1ixLIeyNyRmCVUvrp+SjTLBJda57Y+cHKCISgsEc3H9AAzTj5OF3utJY1iTuy5N8s3OozmAlYKU4U1o5ZL4HD+SGfbbdXDdQJSCSLugWXH4VDVC5pHpSqBigvbJzzrTRqhzyY3yf4pKEecWcXoz/p44EWQzqs/NyZrBStzf5eEVNd2PGm+Gs524gTb2Vc2MAbmPnBvby3UbvFPg6Ruqwi3qvzKsZkbA0kJMo0v4JxSikGTJ/fWdK9AqFk6qI+qJ/HMHFfrXJ77JK7nGrAoy3d4lhIaAiow+1FXhGTTMJa7/wUiYCK+Adjc03pbYYOuYLSC/iivoSJiRxoaR4v7INtzPAe6r2tNw+sez1z14/FQnOePtBixSfw/s+R4gzVYiawI+vpvId7U3sV5gNbK7WLIyjJi
 FbW4Z1eF
 3EUOdJCGtMJte2WDLvsVGjsWogYoYp4g0AEwAYpTM1gmi1kkPo1t+ZEVVD/9n10iVQfLNouBcqSo0mZs4fPStkvtxeOtsZDnQn0KyaPlkRhK0INLC0a3mZZVGRfbaUVlAdFH62bthuoEW/187kkgHzYfJCVZEf4EZRN8YMDi58AxWtk7oVZP+kYTGLyovpy/8Q4j+vK4XIETXVTTlob5ckFGiQOvCMesrt3v/AHxg+FlH72EH7ixswEGuZM4w9Ul3zcjFPFggBkQzfXvrg3oym6fT8GGCZIOQqMWA6MrrJIYZvKp9ZLXU+uxoaZ+9yNS5mxcwEKNXv9jznAmebPBJpcf/32kB3T048gfAwpiG6zw0lTNVpUz78bZMigYAUrwHK8SJoRE/P7obrsW6PfVPVPYH7aqNN8k9zqbqtQZwdAop4YK9BDZ9zTKq4/j6cLrtCYCkW/c3NNOfrMU0JYW72DsDAOt4iv7Q5s5TUkss+7RRQVDFlUFn6Oqp9VR6PXSke2ZliclXz757xYL/F05TykDOK3HQ5rEIIBwgEaNNJAH45lb8F9410RycAxVzp7KSD6vAxU5c5XfDRPfbCmC0ilg7D+9LCBLS6HI+NKTkWMP+xveKhAhqEEQexdiGUwOIjGHm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:01=E2=80=AFAM Zi Yan <ziy@nvidia.com> wrote:
>
> On 10 Dec 2026, at 10:54, Mike Rapoport wrote:
>
> > On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
> >> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> >>> Michal Hocko <mhocko@suse.com> writes:
> >>>
> >>> Hi Michal,
> >>>
> >>> I have tried responding to your both comments in one big comment belo=
w.
> >>> Please take a look.
> >>>
> >>>> Sorry for cutting your message somehow aggressively but I suspect th=
at
> >>>> with the current CMA semantics there is not really much you can do a=
bout
> >>>> your problem. You have reservations and expect you size them to your
> >>>> known users. From that POV you are effectively creating a restricted
> >>>> resource (similar to 32b low/high mem situation). You can (ab)use CM=
A
> >>>> ranges for movable allocations as an optimization but at the end of =
the
> >>>> day those need to be migrateable away to preserve the original inten=
tion
> >>>> for the CMA.
> >>>>
> >>>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> >>>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no p=
ath
> >>>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into =
free
> >>>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or befor=
e
> >>>>>    swap-out makes progress), the zone is declared all_unreclaimable=
 and
> >>>>>    the OOM killer fires despite large free_cma.
> >>>>
> >>>> So what happens when you have your real CMA user to request the rese=
rved
> >>>> CMA and it is occupied by movable allocation that simply cannot be m=
oved
> >>>> because there is no target to move it.
> >>>>
> >>>> In other words isn't this just moving the problem around?
> >>>
> >>> Not necessarily.
> >>>
> >>> Ther is a CMA user that does not need CMA till the end of kernel
> >>> life. They use it only just before kernel performs kexec. This is KHO=
.
> >>> and KHO reserve CMA at the beginning of the boot and this CMA memory
> >>> remains till the end of the kernel life.
> >>
> >> OK, this is similar to crashdump kernel cma reservation.
> >>
> >>> CMA area currently anyway are used for movable pages. It is just
> >>> allocated based on some conditional rules. What I am proposing is to
> >>> conditionally enable (which will also be configurable) [0] the migrat=
ion of
> >>> movable pages to CMA area. This will utilize the memory properly and
> >>> avoid unnecessary OOM caused by non-movable pages when certain CMA ar=
ea
> >>> never going to be used till the end of the kernel lifetime.
> >>
> >> So essentially you would like to consider (some) CMAs as a memory tier
> >> and allow demotion to them, right?
> >>
> >> Whether that is a viable plan I cannot tell. It seems that kho and kdu=
mp
> >> are mostly piggy backing on CMA just because it is an existing mechani=
ms
> >> to have a reusable memory with some constrains.
> >
> > Well, yeah :)
> >
> > In older kernels kdump just reserved a chunk of memory at boot and that=
 was
> > completely unusable in runtime.
> >
> > With CMA, the memory that kdump/kho will use during kexec has usage
> > constraints but it's still available during runtime.
>
> Time to consider guaranteed CMA[1] again?

Yah, I kinda fropped the ball on this one with all the other
AI-related craze going on. Happy to pick it up once I have some
breathing room again.

>
> [1] https://lwn.net/Articles/1016844/
>
> >
> >> Anyway I would look into
> >> how/whether memory tiering approach could be leveraged for this purpos=
e
> >> first rather than inventing a copletely new approach.
> >> --
> >> Michal Hocko
> >> SUSE Labs
> >
> > --
> > Sincerely yours,
> > Mike.
>
>
> Best Regards,
> Yan, Zi

