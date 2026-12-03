Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00520606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmOmd9Ql
Received: by kanga.kvack.org (Postfix)
	id A6BEA6B00EF; Wed,  2 Dec 2026 19:47:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1BA76B05B1; Wed,  2 Dec 2026 19:47:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90CDA6B05B2; Wed,  2 Dec 2026 19:47:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 689476B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:47:55 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E4A4480517
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:47:54 +0000 (UTC)
X-FDA: 85500834468.03.5B90176
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id E16B8C0013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:47:52 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nmOmd9Ql;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796258873;
	b=6K5NPKDNcHpcOL+M1Z80x4wr9h8gQ7eBk9JI9NXyI0AZkiBJZ03aZe6fN+YXjSPnjNZCCX
	9faJWYxGUQsKsICozsnlS4ulM7dzb2M6cX+ssouH7ZfEwlrgsyTU/j6s1GcbXngis22vnA
	wSqy5ryPv9VI77u8Txjuc3/+OAqlOUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796258873;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9F0Sq1/XYfmu4cC4/+gUMQoDxsR8o/OquWeTwFxeYoE=;
	b=Idk5ng/HXRM2xzYZu7o3S5lOzNfzPrBr7AJlo82N/0cgsNKz0eHyC3pWR5UFBQFzO6Y4a1
	ovt8K65vOSKg92cL5IkuH1D8aKh6iziG2ufR/FsGQ5lQ6zt2/trwk5LDRY2NqfTQ3gmNOc
	IJ2k9HmXVO3SubnRhSgGfGZ1kc2cZ7g=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nmOmd9Ql;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D962A457DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:47:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8C21F000C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796258871;
	bh=9F0Sq1/XYfmu4cC4/+gUMQoDxsR8o/OquWeTwFxeYoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nmOmd9Ql0GhFuakRiwW/A/95Is8RwMUOasRPWtnP/eBmQupUgbcnJn6q6zPPTsK2o
	 iGJFrPXnSgNCn83e/TwPnXTHM1ZcDwAVHyr+E1Q46U8dvlIykgHZVKRxg0LDQOw2PP
	 3e2Fjje+57/Jed72IkJF8lg2+8ffhkwng6GvMcRqBAyaE3o2sE0aN24efrPSNs+bWX
	 MbLu9HoTC7SvdNz5ZB7xGEwFpU6w7AsxMlAcKyJ3GM7NOM63xdSJeGldzSbR4apPLV
	 C2xs/ymY+y/lJan2eek/oN31OlbGjSHJox7/595KZsVdBGe6STx33Zs4FqjsP9hQig
	 kePphrzaqPmMA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2349551966b.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 16:47:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEn5OliWlsylbQs8ed2DrAM2sW94MunREcXmN+WKZwXZY7b/FA1rurYqeKO13fJcnaqwgddvqtTnA==@kvack.org
X-Gm-Message-State: APuU4Z8zAwfbnNTaXpD/KMXQEptQUP7s+Ez0SHcac6hnOqhLlwg58XnL
	etMuRkX3F7uG5CAPybOc0vBtCGUV9YJwDAV+mrNsbsr4gHzD+LHehMc+pF15iZ39ohuWZw5u3I0
	BDf7jaFzPwbX+mXRIcbAa8liVpmmVXCe/ER6wfSd6Zg==
X-Received: by 2002:a17:907:1b09:b0:c51:e1d8:5748 with SMTP id
 a640c23a62f3a-c51e1d858b0mr1597251366b.3.1796258869991; Wed, 02 Dec 2026
 16:47:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com> <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
In-Reply-To: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 16:47:37 -0800
X-Gmail-Original-Message-ID: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
X-Gm-Features: Aa3M54rR03bTedOCcLj0Q5FAw2hqERLY3HTuFMwvpGFe_ACXt9_yc1FktOVN76s
Message-ID: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Stat-Signature: k71j4b1s4yao1441pieuk8qk8u81c4ui
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E16B8C0013
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796258872-119357
X-HE-Meta: U2FsdGVkX18EIdyIKqm3ObIfBjN0djXKkyafDCjlbJ9rZPLFXYhIeJNtxWDb45sVCHDy5SK+9YjEQwdDLxZ4zP7FI8OkXVcJsHH1ubX4XyiJjSXYpYo/A1rhDJrnNlrFe17kV4iFYQyS/WPJXVlaVs7+wYXOYp+VEQTVBUn2ZTI0hMwul2FSoeMa1u0fNeCZM3hkuS0hCXzRiPXlUq2SW7qDirP4mgRdr/5u3w2lrqbwopTMnWdnOQSVWCqsBynWWeSP20VIGiqSLXOFSLblDVum9m+cokD6i4tKUYLdYvuGbEBL5/I9mg7WCLDpAuZS8DR5+4GwQ+/x+TPrZlDx73QktpmgsU6EaS444F/t/U8gpVkvh7IGRI2ZS4Lx/SdHWPs2Qmy3oFyUNPkz2qUk3QDb5ZuPMD8c05EqbXCySBwTTBkwqpVzmrIYZos2tq3jFkPc2DKVFjrQUeRHOvQtxNCMYILvPKvDO3pay67QT1XxbvufDw1CGZxuzzBCAs6Ac0LsGHVHwb/tjIoeFLD7ICWlk6N2jX4gdFMU6iLqVzJpeUEbQKpEcfv/p8GcYI84MMimR0y99LMNT3SmrryfoPf4vcGaBXdKueSHm1S1NIrAxT/f+7jIluU6564cAjjlpFe/s3FCklmRsLz2Gk0J+41sseZaPVtMyxPAoj6hjDcbos+kfdXdnhB7sT8t5VPgnf50C9rnNIJVzQYAzU0O4WDdpKReMG6E5/VsgMe+6PNjhM/RJ30dFk2rKq4CzpKRPve5gYeN61mjoHb1dsgDnbMfrxsi4Oqhv0WaUDz2ohusA0YL2ix7YBJrGK12yrMytENlVuKjFTeV+J7P8nqcGosc6FmzhoV54hxKFvL1qDwTVv5qcCsn+2NQiR+BcRcFJmINEP9gzPBFED4HxaV5C3HE8iidABzDpmdCf3QsdP24MNGiAmL6sN/f/gS2ZxVYM20n01S2EjCzJY9k8NP
 HvpaaZ1P
 dbY2eJ6bF1G/BhHMlMIxEGFKJPCJWDJEHQEaojSDWrMLWSAh6sYA7nx0OQxcEDF7RpDdePVCwOtHnhdkuqR51yxorTE1cbs/gmrP+6HdjbnRsK5bskcRx+12zd1+Bom4PAOFpsGJLyHDhz+pstSBpg4jZEryz/DkYKFjPDMXMBqRht6kk2mE0lhFJEwODBmHy5+lyDBYrWQMx/jsGhJtyH5VUG+qAHfXwOfDnihDAenkwcDw8+8g/htxIVAJVpC8pL2vDqHxOJxH88eVhAnnALXdKvWmypScuczhv7FkGz2inZOKU5UNqT42/84p+V7RDSJMjoi24NwAkmqhsgl5aKCo+gAYvIhOUtuBKBNqOX0TZa+fe2lSmaFki59HVE+OfAr50hwxL3amNhbm70JnXGsDywpFAzOcR8cup9fBkLou2Zgick0GwtzjUHfQXdp0m5PTI67paLcGx0ZikYxUxLhu+Wb2HtIMYxvYxcDV2mJMTzy6q764gRiZMG0HwlcUMMzzn4Q0qyi8Q0Y4fR2wdL2WGlJbOjLDeSKU0FpZprH1tRzqMOMgeOQ51eTjKSxhT49iXKbQ/CDRozcJz57wNNIzRZ0jYUA9xUsWtnPHgTMiOgVy137+fymOcFamuYEs7/kDU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 2:12=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Sun, Nov 29, 2026 at 9:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wr=
ote:
> >
> > On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> w=
rote:
> > > Hmm maybe I missed that notifications? Apologies if that's the case -
> > > I do remember letting you in but I wasn't sure at which time. But you
> > > were eventually in right? I remember you commenting on some
> > > overcommiting stuff.
>
> He was admitted to the meeting late, and the same thing happened with
> his rejoining attempt from the waiting room.
>
> > TBH It's unfortunate that Baoquan missed about half of the meeting :(
> > , a lot of shared context was lost there. We can have another sync to
> > get everyone back on the same page.
>
> I took the liberty of sending an invite for this coming Thursday
> Pacific time. Let's put some discussion there. I would also like to
> discuss some other swap-related topics there as well. Sorry for the
> repeated event spam. I will set an end date properly next time.

First of all, I want to apologize for the spamming created by the
repeated event invite. Bad idea. Never again.

For tomorrow's discussion agenda:

Chris & Kairui: SEE principle:
1) Simple: Keep things as simple as possible
2) Enablement: Enable and serve more real-world use cases.
3) Efficient: If everything else is equal, faster execution and lower
memory usage are better.

Baoquan: Brief update on XSwap Series

Nhat: VSwap alignment items. (Please fill in the meeting notes, you
have edit access).

Other swap related topics are welcome; please let me know.

If anyone else is interested in joining the Swap Meet meeting, please
let me know off the list. The invite works best with a Google account,
as that enables sharing meeting notes.

Chris

