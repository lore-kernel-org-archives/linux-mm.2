Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2189606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 23:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lr6AuIDc
Received: by kanga.kvack.org (Postfix)
	id 1519C6B05B3; Sun,  6 Dec 2026 18:10:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 102F96B05B4; Sun,  6 Dec 2026 18:10:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 019116B05B5; Sun,  6 Dec 2026 18:10:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D461A6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:10:45 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5664814014A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:10:45 +0000 (UTC)
X-FDA: 85515104850.01.4EA0E34
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	by imf07.hostedemail.com (Postfix) with ESMTP id A1CD64000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:10:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Lr6AuIDc;
	spf=pass (imf07.hostedemail.com: domain of 3cusVawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=3cusVawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796598643;
	b=xCeiLL/9uK/37f0+EAaqohtPNK0gP7iojJOk0hdaswRz6mwl8ECQwlZp7QBhE9EcfPOTr0
	ZVSGKEkvHhjuHRsBhVYyw5bzbr0H9A+Bw8R2nw9hLcxPRSBrnSnw1YEE1bZVNKO0qVlNfz
	lihzLnLHMYe20e8HvKInSbuYU3JBPgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796598643;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
	b=eF4OW1mcjEYwrX6diMZGeOGCyCFok2eXos1qw3hlzXDA1WO7jXEnCBMCkOMPIylJwsBCX0
	2CIUB27c3/nkiGRobyL8oon/9l+gWsUy4Fr8N+2Qt0AmJjomEZ7iwBws+GArVaZBwzL1M5
	qrMJ1Ws4Urqrhjue7OOxE904vMv1V6U=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Lr6AuIDc;
	spf=pass (imf07.hostedemail.com: domain of 3cusVawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com designates 209.85.128.69 as permitted sender) smtp.mailfrom=3cusVawkKCAEubsvotbivhpphmf.dpnmjovy-nnlwbdl.psh@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a20e41008cso19130835e9.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 15:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796598642; x=1797203442; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
        b=Lr6AuIDcNFWHI6kynzkAEI4ZGfbML/OT7vws5tLAkBeELahnFxwIeHZOl4hwoqU0EV
         CEH+n9kIf8XRtOGTvdSaHUy4k/ZbpaqaJlLQUrp0GD5A9PjI3Z4vdJ/F/pi37DnS1p4X
         FpTRR9utoqHuMp5L0paQJq+dRRY0HIC8ClAA+LzC/2J52YVdN6brQmdbcOPqEL1Ji1Cb
         LKn71pWoh/VxNBG36nz3sD94R2qO3M92NpX09CMkumuLoDcQNRC3eRPkJba8zDRwaTgL
         XwB3Qv9dhDjtSUPyODBcO2wzpg8lLuVwvy2z7P5N+89yllEKIKkhBFMeShnwb9sBEzFY
         bu9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598642; x=1797203442;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
        b=nhdr+OdyTfeZGkP8SKOeKpVC0z7ow1EYs7uzgKISOHRuS/Taw4T4L6coJxk9Cn9rPW
         XAs7zDkj0mvqZhW6mQYnOe30P333to77DEovkLVgoAFhflDeFv1d7uKxm5OD2mmFedYf
         3EeuImBb0ZM29Q47JihcIqhBLriEclsv2+Pro+CFSEOxzj5nUOIheVKVGofpkJia1Tz0
         BQA3+4Ed8rSzV/0/YwVN1n26oAYJdapkXNnAKoMStZDesuqs2BhWY6DoARFeVWIHye59
         O38QcPmyKOC8bVP6OdnPAlO8mjlrZaCupJVBd+XaRQlyHPEum6ke6D1WCliQdjyy/jF2
         dVfA==
X-Gm-Message-State: APuU4Z9HATaXxbwLXCcEv6HlK/a74SavT7oUVtbwAColyCH1qrO2oiJZ
	27nOFTi/KQuyiQsM/JQYaH95ULfUH/mKTuofGkLW5IGVDRr7pEKNLg4W+e1Cr2fjAFUOnHQ23NY
	A5Kx+Kjw6XmgBLEuclQ==
X-Received: from wmmi24.prod.google.com ([2002:a05:600c:4018:b0:4a1:f37f:7f0b])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr182105955e9.10.1796598642131;
 Sun, 06 Dec 2026 15:10:42 -0800 (PST)
Date: Sun, 06 Dec 2026 23:10:41 +0000
In-Reply-To: <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
Message-ID: <9huzy0a29f9q.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Frank van der Linden <fvdl@google.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ixwkc9yo7kgu9a155u54jnbjmt4zwsdx
X-Rspam-User:
X-Rspamd-Queue-Id: A1CD64000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796598643-652243
X-HE-Meta: U2FsdGVkX185aqZDyrD6y1j4eVcsc/s5tJG52I+gx2lCof+FRwIhCRzzcuVaVL9dzTthKFgNpJ4PyIBlTSwJftTeTogwwn9IRvQaptqb464mZHNuFWYaIEgm9FXWAw7p4i+kt9YwG+NkfIgSlvTahCEM2/S61zy3Mf8LP3QrGVpGN+ywJ9chC4ZsPmR9fAPtms1Aq99j952ytJYV4NR5Pu01KsVB251KRVnOKKN2xbRwetDiyjM8XCnG9EB8TIeIVwOoOjXRBO3syVQrAgVkPXft10Aa5L/ypeOdYAsngfdaSBfc+qfpvd9ct4mkMxguvxiZvq1EXjdU53TT9CexBNvIwTqViS2Qfq36xVBMzOQfzeod3NqS3fYkO618zzSMzBKcBcbdM7NCROVkw4z44ZISA7f3kK8e+WUkx6a1Sxr2mOX3IxL7fp2WYuo/fgUGaoa8DUJ8zlt8Kh281NnoKAhPk+XnNc4pYfh5YzsL7AkYwtx7REAnfD7FGtO0cbVYi5LuuxbRPVx5INDG7xT1dvOcKmMrpltIjQ3NwjDjdxAKyfi4wi03dXH2kKr3fNXSK2WYGAEGCD8nh4F4mtJ1zlrmfVy6nYJNI8uItDKhrcdI7SCSwBm/i8uE4ktQvuRqxcWPdqvGL7mh5DfNSQmf3N5T/8oWI5eYNNMxdgWYvoo5LnQbwkGI+eMM1tEedUlLWMQb0mHFufMKqv+nlXy1zqHVnwb04DEi3GNytkuCg/xmyd71CwMISgTjFAxuj7GBTGefhcHltSNExQzDwoJ/I3RjMjyV7uU4kFHeIHkyMdAD1yXe4OvqDGWXA32OtYmgGi1SbHUm5FcX4aLxD9jc5KmWlfKvUzDvJRA+sMcthm4aY49U8Oz+lXu1cQ3YWDWmMOBlrVRbOua0Yt03rdOTB2c3NXAwnG8nQchRHikUlCdTIArYlbsMFJNSjdavKn7EgHbAuQeLjHXaQjShfOP
 uE5b8KnD
 KgIshTrOsE8V9vy7eYjp76IS0B7xS9m//9F2FuFng4B+dm4d3a8AmxNC0wMs/J8R1v9LquN/umjrZrg9FF1maw4Qfp5/w2ZXikPsPJiFddvIRdf1ViYwPKi43rz+foa6Yu5uKu67PBuELGQqz8P/N19urMxk8MoxA7WArclokPBFff20C3UIFK2LgXydTd6NJY9XFUEs9CVHnf9xe4diyzkuAGKBRdtKuu2ZfBJC4o8c/LrIhhNfGL1qt3YZVZpzcvYGETNye/oShwlPrCAYyRI6gD1UaEsN8PrnsECWfoFyf1frttGFXCWZe42tsodnAkqDUIuMzGVsIw9zMnnhf7m2b1xLWo6g8WC/hu+qnZRiTQCvCh75x2C/I9VNNNoYA8YP7kwCNShAv8cwVCRHU6SWRLuElMgZcezW0C4MZopYDm4ZGZart4v7fvEbzc9iEQL4wF57q9kfWhmv3NxUQA8pG/KpjOaWNT40P9I1OubEhEh2jooT8/uN8NV7PhQJ0yilwYD4VhRMSTG7NwLrccWoU4OV+ubfqWLKzCifyRqUFhul/ZdvE6gGOyacKCk2S1aFhym7VR/G0Pplus7J32uOQptfQazZQDaByQ6byPrnHS5gUowxwFtHzbH4IjtZEgISYFuG5nO3sqyCGMwBcv57RnLYmhKvoX3DJbTpga2ZVG0n+RK5YxRxzCEEXFLwseo33NQjBd+mQ+ojL0XwVfQOD0Xb/K6+fv7M2V+azplsBgOJUztQK/jIjourwNTMKa97Z1qilMxM/QoEdtrN/Q6B3Y78KaS+XFbuC5vyyjjxowCaLSCNkQnCNmX99k+djvz/vKGR60bYuG4c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Frank van der Linden <fvdl@google.com> writes:

> On Thu, Dec 3, 2026 at 9:58=E2=80=AFAM <tarunsahu@google.com> wrote:
>>
>>
>> Hi all,
>>
>> I would like to start a discussion on whether migration of movable
>> memory to CMA area support is useful for others or not.
>> Under high memory pressure, unmovable kernel allocations can trigger
>> OOMs even though the CMA area has plenty of free memory. A C
>> reproducer and a QEMU runner script are included at the bottom (Credit
>> goes to AI).

...Skipped

>>
>
> This is a known issue - I sent an RFC patch last year that aims to fix
> this: https://lkml.org/lkml/2025/9/15/1735
>
Thanks for sharing, I will go through this and respond in sometime.

> My version was aimed to a specific scenario. Rik played around with it
> a bit, making it more generic, but I think things died down a bit
> after that. Or Rik decided to go a different route, my memory isn't
> quite clear. Maybe Rik can chime in here.
>
> If there's still interest in doing this, happy to help out.
>
Sure, I will come back. Thanks again for sharing.
~Tarun

> - Frank

