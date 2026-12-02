Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 705D2606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXdzYGWT
Received: by kanga.kvack.org (Postfix)
	id 4D0816B05DA; Wed,  2 Dec 2026 00:27:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 481C06B05DB; Wed,  2 Dec 2026 00:27:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3703F6B05DD; Wed,  2 Dec 2026 00:27:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C23AF6B05DA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:27:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 29DC040190
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:27:47 +0000 (UTC)
X-FDA: 85497910974.25.E56DEFE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3483E180006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:27:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VXdzYGWT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189265;
	b=euEazmEH1NbNU/PG4CpCbqYpa95wMpuPhB9r8pFGopnI+P+pSww03cClyT3zqEWnwmFuuw
	Av2CTDHj3XvEjgEyVamlIK8rhJ1esVME6PrZUrqyk9mRMv6JvOM7JjHwa6M64D2EFjlowp
	XjdK2XzuMp0Qv+DDHVCMrVt8JI8s2RE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KutT4P++Ujhqx1TsgA+ryZwLNEEaS7L0C4P4yI5VcOA=;
	b=Jn/pBu7fGaQgxAjGD4X9TSuXGu5jRpwHnG8PgBZJcMzwU8oe+i+e7a3zoFnI/VeGZLth2r
	ksoiCEwlQnFIdTL7hluBREHKZ6l0LomoJSDDTLhL8ck293Ubjn5JX/E8DLZ2/3clIPMd1I
	yXU5chA3N24sLp0Sv1mRn7v24Cnc5hs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VXdzYGWT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FA9045436
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:27:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3BC1F00A1C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189264;
	bh=KutT4P++Ujhqx1TsgA+ryZwLNEEaS7L0C4P4yI5VcOA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VXdzYGWTCCCvtk3kX0ewmKhLYEsJYR9SmV1PRbCa4R/XAZ6S5VAnUxh1excOZwLhE
	 Rph6B6QS0uHgL6LtDFKNcz6otEA80TQ3N8mtWodccg70xyY4MgKp6OjanYFf9ULNaD
	 ri7AoptnTkpFWmumsGDFZhAJgc+/ExcZM88n3ivvJ79SWfsb8ya/Q1gM7zzvlp77Xm
	 /Lsha+bbtwXgEm8tK17y1bf7o0phHHYrWT1qtuUrsoFbQ4alTlbnhpISqi4QbdLruP
	 QX9IFu4vdWlot27I4ztZhgM4vRFn4PZUDmyo9+EhsNkJDPn+uue+/CdVCUE7J8gvAK
	 S6EoBIgn/iCeA==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso82739966b.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 21:27:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHIP2Xss1b3qkUXcRAOEM2BlyOWPog1LKJrLFvV+QDj9ppn8kPqDBNrq803sfAFyvJpsEILXkeE9A==@kvack.org
X-Gm-Message-State: APuU4Z/x4sZw7E9YRO2uaLvpxYCPjDb4+NRG6jlxRzpCDaOlBPs7U3Oi
	T+N7wF9jQJpR4F82+dmbRBbUA0J+QJeDiWxLTnE72cufTqMZFSJ/dGU3SAPtcYZybXTtTuVpE17
	O0n0dRyRI4AQioOnrwEbZooth/umfWwjTu3VZyzFIVQ==
X-Received: by 2002:a17:906:390c:b0:c51:214f:760 with SMTP id
 a640c23a62f3a-c513a9aa575mr2192932566b.33.1796189262759; Tue, 01 Dec 2026
 21:27:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com> <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
In-Reply-To: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 21:27:31 -0800
X-Gmail-Original-Message-ID: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
X-Gm-Features: Aa3M54o1PHtnuMKGJI7okXFTLLSmQg702DnRd1Lz7o22_B6QmZyb7hf_33_8htg
Message-ID: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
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
X-Rspamd-Queue-Id: 3483E180006
X-Stat-Signature: unqrzxrj9to8sejr74skhyoyakkonyds
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796189265-712357
X-HE-Meta: U2FsdGVkX196hIdRWf5yRpffGNJJFeQXpOm6pm0wZIlpak4hsEWuSfJAxdFCvoJnsjPCtWqJ51DKCjnIRphdPYmFhDkcE/HuNRI61UyvLMLvImFiQ4PUWcGjuc09pj+yqvEfiyLk0MDIuIObsDgcXqZT4TMU8V4HMGWUJELStvWf72t0kIi2goi8XjSD1zLIb9AhPcyjkuGIeMtG0nol1h86tFDspiYBJh6xQ6lwCL1MinVML/TkTq/qE2aQyh35c09kyf3qz4elZ0LyBOYmbHgYv0elc3R3qFEdA8PAifcYhVsJuIaRlaTLnPx8J7vCVZnMe6w3ahflHihCBTGA/SlGRLKa2P31STBTU9oLfG8opnwtiVu6eiS9KPviXnccyIPMsJZXAj73o3VHdpTdWyaXCDTr3SeR+1/v6TaktDSpqcDAm2FNJj6n1hPjaxGdh5VYdPOpSX5NpBvH2kzYDqPs5/4jqJRBgDhsa/5XYHhx3XCaROQQrjfGbPgYi2ncfe5nJzVu/Z/T67evApigkSvfqeof7Z2dVoK2+5S56XdUPNymY0thZ0f0blulTw52OVUmK/WQRhiS55uueH1oLkwlkpbWHtYBuX24wU652+oJ523dPfANeIc5yQ01nXU6yCBIBfKfujzIvjKgp+GEq4xE9s71ayHLFUXP0X+9YncyFqPKTPRQOlI2xK7NX3xeg3wX9XutEC1WHyQVKjdlcFEkbywN7+T9bayRj47gVyPdsaWRpytE9z23SAs6rsr7AuWlbf4tLDUmaRKM3heW1m0+kNFWph9dzCa0BKenSucpZ7LBeNRQ31toY99RotJNNS2wKkLHzAZ6vftxp2Pp8OS8LYrb8kgRZ3aM9RjtjCljLqsIqhBgkLMmly6FOJRPR3HyJ6aiVyZWdoK+rQHqXF697rclNZBoQKhT0iJbIlzRW4wNeurBG57qFiInTIaq13YPxDz9ZQfsTChn7L2
 oAsDPg1D
 gygiha+avLONP1amjFLargHE+S2XmXTMUqcycPJ530W0jcIIdTAZr8HyOvw/iVx3n8nA3We011BACAbLS0wERFp4uV2bDhWg+S2vfUG+jNG9euoMSArJ4XZspMRkcMucBXKiYb+AkDWu9HJ0mX8wBh2zXp/8G1n74/Ph/zVAD+THX5xo5G9IsoYFVwqRKPBXA/bx79aycIcvz5lvyzJHbm19eZfhJZjhvdt4mq07SecWJGtBNwDYb2P1FwbHk1a/L8ScrHHG2AHGWz7Gz9Em4E7Hi5D8yOh32blTz66pnAeIxe40jZGzAECCXqkdWT//dGm7+YGpc7Z4k1XQp1SS5JmCYmJGOISTD6FpWVyl/VOowzqlOV7URcOkgXwI+BK1kahx5NhKJOMG37iodizn8qbXmgUM1/3NON64voiW2gDeMNGsMijGWnuSFxU2+b7kdty9M8rvP8YCuZPZrSe6dM09Wbkoi+z0jh4QBRhf8rnygb+TOTZQ6bj1gbySntOzrweQj5fWlGRn2Uq+MnYYuRLnpugpdnazDTjrIJaTqpPLikng4qF5CjrLm3pkEZWPyByGYLmbTSE5BsIvFvT1nm8e7Ra9hMJuW1IsQbDChyFokk3HNwh3T+Ny4V4Tcg5wTKj2ob3KvLUWhjTE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
> Ah I see. It's logical footprint, but enforced on an allocation/used
> basis rather than mapping (i.e address space reservation, which
> existing vm.overcommit modes regulate).
>
> I think swap sizing is still the wrong interface for this. IMHO, it's
> a crude emulation, with some downsides:
>
> Say the desired logical memory limit is 4GB. We have 2GB of physical
> memory limit, so we emulate that by setting swap size to 2GB. Now say
> I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> allowed, but you'd thrash prematurely or OOM because you can only

I think you and Kairui have different requirement and assumption in mind.
You seem to want the maximum compression. (Max memory savings).
Kairui's usage case cares about the consistency serving quality by
limiting the total amount of swap (a bounded performance penalty
caused by swap). My read is that, page faults have a much higher
access latency than RAM. He is trading less memory saving for more
consistent run time behavior. The compression ratio is determined by
the workload, which lacks consistency from a job scheduling
perspective; he does not want a high compression ratio if it causes
too many page faults in the worst-case scenario, which would impact
serving performance. It is OK to OOM there, because if you have too
much swap, your worst-case performance is trashed anyway. In this case
the solution is to increase RAM not increase the swap limit.

Both requirements can be valid use cases.

> offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> 1GB of file cache does not fit in that 2GB limit. If we can just
> compressed a bit more all would be good, but this requires knowing
> apriori compression ratio to properly set this limit right.
>
> It also limits the offloading potential of the system. On a system

Yes, that is the desired behavior for him because you two have
different constraints.

> that relies on proactive guest-side reclaim to overcommit VMs, we
> could have offloaded 3GB, but instead had to stop at 2. This adds up.
>
> Unironically host-wide memsw is correct semantics here: physical
> memory usage + anon offloaded ("swap"), but irregardless of split. I
> think this calls for a new interface. If we're going to design
> interfaces, why not go for the right one?

I see different usage requirements; there is no right or wrong there.

> >
> > I really want to know more about the Android case here too, does
> > Android set a limited zram size for a similar reason?
>
> Zram just presents itself like a physical swapfile, so I don't think
> there's even an option to make it unlimited?

It is just an example, the goal is to discuss the desired behavior he
wants from the swap system. He does not want it unlimited. You do,
that is a different requirement.

Chris

