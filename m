Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48077606A339
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iktVUoY6
Received: by kanga.kvack.org (Postfix)
	id 5982F6B05B2; Tue, 22 Dec 2026 05:25:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 548986B05B3; Tue, 22 Dec 2026 05:25:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 45EC76B05B4; Tue, 22 Dec 2026 05:25:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D22966B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:25:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4DC7480274
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:25:41 +0000 (UTC)
X-FDA: 85571237682.26.27F3ED7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5C0F540009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:25:38 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iktVUoY6;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797935138;
	b=Y8NLNpQ0p6TlVkUD+8VfFbYzaYAXcw7KWWs8kPI6ywZL1K8D+xj5cGA3V4rbv22Dt+m8r1
	dnsK7usy6dd4jOK1aj6Jvy4jv4ltOVPhAJoEwN+NbYFoXaY47X9PocE+uH/VMLpEJnX6lJ
	jviwDiJFXCgqDC914pP/CoVdbNb0nwQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797935138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bcprv9IoiDkVQJVThuXJxN2SgWa/g4y/pllvbWLs7/Y=;
	b=w9kvLsShv8o/bk4ptpWLu1n7oCN8ubqh+eAn77zhmjPINFWFXS10OtzV8hWjDo9u6kWP3N
	T60hpzm1LB37NTOE/7qKeM2NkDCzyIP9Q6+ZLPHTA8QBgD++EDeqF/vcvarLv5bko9rtmX
	N5W4DWfyjtn56kpsI2XMgpbogvzJ5fI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iktVUoY6;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C6D6452C4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845861F008B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935137;
	bh=bcprv9IoiDkVQJVThuXJxN2SgWa/g4y/pllvbWLs7/Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iktVUoY6aJMKD96cy37AGRx4V02a0e8u1s0BbJb2c2GEx+pxdPitiN4qrfdC9ex8B
	 YR92bSc2IRy8/Ac2TD67+7f3QYzDzr6u+YcpqYcpBbQBBmCJYRZ2WGJ431amsayn3w
	 5W1RsEvLp/VASts3q+gRz28PPVCmYpciGH9SuHE/KlqTy1YxH/QH20G8xi7ImbG2sf
	 g/7HyHNa2P5pN56WYbj939x9FCn4MuWItLdKbcxYFf8NLs22R2G8SQA+JWWP2V4Gtc
	 9Nj9bDPsuNfQhNkfdFTTyzkJklXTcc1UMH6rfCT1m4VY0LJc+eOcgEhDtjRrBV2lI5
	 ZPGvqhafKFePA==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952643d2dffso72858285a.3
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:25:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGxW04vhc+rROatqbsNeWt7PoQ3n9Wi0lSOLMwhiP3xxGFFSmzcTTovOEgGhhT7Wa5xl/9vqVYfog==@kvack.org
X-Gm-Message-State: AB4q+uF7Y7O7dgdlT2nVTks2gY2ES6vhVb9OXggCqx/Kcjm1lE1TjdwO
	SmyP+fNPClMfR+9VHvl/JoZmBzkvr1GXUpbTpGpRfHXzyM5Da3jiGqV0gqloyNAr3lsCTs00YnQ
	+iUyjHEhcejrTh10n9Cx+UGVhsBDJ+rg=
X-Received: by 2002:a05:620a:4606:b0:955:7112:729 with SMTP id
 af79cd13be357-9562c1f1af6mr255207785a.58.1797935136802; Tue, 22 Dec 2026
 02:25:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797540904.git.chris@chrisdown.name> <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com> <ayk65K650irphmo8@chrisdown.name>
In-Reply-To: <ayk65K650irphmo8@chrisdown.name>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 18:25:25 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
X-Gm-Features: Aa3M54r4BR3ZPE6BuZvFrCY2FzyV9J3vcOygygSO7XBrzA7yCMPGtsuzCZF4io4
Message-ID: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Stevens <stevensd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Thomas Andersson <thomas.andersson@gmail.com>, Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5C0F540009
X-Rspam-User:
X-Stat-Signature: 65cq3mnbb4tn1g3jwg7eqs48sa6nsx7r
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797935138-13996
X-HE-Meta: U2FsdGVkX19TK/qHZUt1p+HdW//exX+QRBkw87qlBGBG4J/EcGUH/n7h6GuipHSmomkiZeXMPJrTqgXtSMtW6Gj6bhwGHA2DWqp24DqnTWyZwBWnYY/jnbUuZOo1ifwZNGsYFQUIdpE2o2GLtf+4jjxlqV/QyiqqmnuBh4+OFe07LDfU39iIA2aoYUfjlpKnWuAf8xiXjxoDr54L4UzxIyfnMW8/wGSbk9gFEfm+WikHm+RWsXNsONo9kNeMfrJ87iwb8s1RUeFRCOx8XBr5O6Bflq7kYuHDzi+mvGX1z3UEErZg5Kmew0gvaFDMGGFcGBi3ajKa+v1BvbujK1u7iLN7QhSfn1f1/XpboJjE9UQ+RBXmV44lbWpZNKA8aUEzfhBjKHYzEgz8fd8qdGBuI4gY+cp3BpUL5s0StweNJe6if6G0vPLPHmXornoBzus9mqV50VkVvJCXSYcDUAMwCxk+9yNMWQJZAoh2Q1xp0OBJi/eN6aRzvshdXIC8nI5WbeWRiW/km0BsbNUTMMGFdLevcmpUy9owBxO7tG1ObPxLQJu1BLre3sCIkaiQblJIlCQzho7vNKJXcl5v4T16Jey2Y7gSACT0+JnBLci+1sLJOKUAAn06NubSv1iqnYQwuZ2PBOiich+iIeLCVxUjhGg0YATu9iJ3qUkV0oCMObhUBWU5iUAaEQo8ikxQ3u3xK4Hqc3mG6Z/jIdDxni3RNAFxrmzo/W+e7EBjyCsGRB47a19ydfEwWaufuLI5tHuf5oz6/xexiuL5IxzlZurR27AMmMOZapwmzRYc35UORUsaeRm37fhddtSNn4SmdVlj2tRyEHzgEJ/rBGxBBvlEZPFLh21TKWNJe7KmKY8h9mVA7w0lU+25lh1Lzz1wh1RGlLxsKH5b2d2DuxGSk1DvB36dSCbIbFkfeRQq9S5mgcS/OLLlv6yoBgs+B+1RNo/tXaJUaKdCfAyTNSyrovs
 nIPoj5Ne
 LcIvKfVY3uRuvSEd++pTUH8a0d+IWQIbfVR+rXcdZgO8w9yYwWjXF+1/sAUBnCD5rArYyU94sjO1/OFFmMMIPWLct+DuSgZYPf7hFdJKT+dhHo82lyg94r7PzaJqYXIVe2b6KeKZ/yZEcfSBbS/MGC/s6rKb7DlP4oRorUUuMyqVhR+lbdfIg2OQx+hhzINSSeIfyPN9vJiWfz84vd/e7U/rFdKi72oi4ZT8huf/4grMqLlK8HE9xR0KPVeTqJC+++7nKBws1LISLEzX3jDp3zDu/t9BDOvvcZNw9T55EMsRMhxQ0dc4eEweQzOEGsRh9xe1lCtXLkxdxMSXJa1+P82Livf+CA6NDEVbdqiFXeFIDfBHK2zvBsto4JeSq3VS1G38oSijruN2zuGTFrsAmCuYnTlV+j9/J4mso2Hwk/ENYUVKozNhPx9lWE+tYy/d5dQKi/A+66lFdxOw242H7vs/mJ4fx92rEyjAFH6Na/1NpQ2aTEsH+d+vS4X9HXsR6Em7ABZviVqearLUg6EvlKaukmmdLDjWBCqKRxuMNM1auAyCqoWS0opbm1Ktc5fdXbfD4ked0w1MsTy6k/rwAaw9BAH7sKTDf5hbhqR/AB0ei3FREND9G7yNBQAXt45vzZIJY1yTWBbNHrgVp3DGT8UPuAkGHQrrnpdKOpr5Q4A7BXaQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:42=E2=80=AFPM Chris Down <chris@chrisdown.name> =
wrote:
>
> Hi Barry,
>
> Thanks for reviewing!
>
> Barry Song writes:
> >I'd prefer to avoid introducing shrink_all(), as it could hurt the
> >tail latency of direct reclaim. The current memcg LRU is designed to
> >reduce reclaim latency while maintaining fairness across memcgs.
>
> Hmm, shrink_all() only runs once do_try_to_free_pages() has been through
> every priority without reclaiming a page, which is also where the classic
> LRU switches to a full walk. kswapd, and direct reclaim which gets anythi=
ng
> on its first attempt, still only use the memcg LRU. Maybe you could clari=
fy
> your concerns a little?

Hi Chris,

We've seen complaints about classic LRU on Android with the per-PID
memcg model, where a single phone can have around 1,000 memcgs.
To ensure fairness, a full walk continues scanning all memcgs even
after the reclaim target has been met, which has been a significant
source of long reclaim latencies.

We'd therefore prefer not to reintroduce into MGLRU the very latency
issues we've been trying to move away from with classic LRU.

>
> >So I'm not quite sure how reclaim could get stuck with an empty old
> >generation. Could you elaborate on the scenario where this happens?
>
> Sure, it can happen in this case:
>
> 1. shrink_many() only walks the generation it saw on entry. With patch 2,

Regarding patch 2, David's approach [1] makes lruvec_is_sizable()
aware of memory protection, whereas your approach is:
+ if (!sc->memcg_low_reclaim) {
+     sc->memcg_low_skipped =3D 1;
+     return MEMCG_LRU_YOUNG;
+ }

It seems to me that the two approaches address closely related
problems. I wonder if we should consolidate them?

>    other reclaimers move each memcg below low to the young generation as
>    they find it, so the overriding attempt can finish without reaching th=
e
>    memcg which has the memory.
> 2. The walk is lockless, so while lru_gen_rotate_memcg() has the last old
>    memcg off its list and hasn't advanced memcg_lru.seq, it finds nothing=
.
>    Then nothing is skipped and try_to_free_pages() returns 0.
>
> In terms of actual user visible effects, if one only applies patch 2 on a=
n
> 8G/4 core host with a reader per CPU in a cgroup with memory.low=3Dmax, i=
n my
> tests, around 150 of 360000 direct reclaims failed and 4 of 14 boots OOMe=
d.
> With patch 1 applied as well this does not happen.

Was the OOM test with only patch 2 applied based on the latest
MM tree or mainline?

With the latest mm-stable, we can reclaim even from the youngest
folio generation, which should help avoid some premature OOMs.

I'm also wondering whether we could do something similar for the
memcg LRU, allowing reclaim to reach the young memcg generation
when scanning the old generation makes no progress.

>
> >Does the problem still occur with David's series applied?
>
> Yes, albeit less visibly. With that applied we still have shrink_one()'s
> behaviour around skipping a memcg below low once and reclaiming it the ne=
xt
> time.
>
> I did a test with that patch (rebased on mm-new). Even with it, I still s=
ee
> low events in runs when on MGLRU whereas classic LRU has none.

I'd expect lruvec_is_sizable() to return false in this case
with David's patch.

Or is the problem that we've already attempted reclaim in
try_to_shrink_lruvec() before calling lruvec_is_sizable()?

Anyway, with Christmas and New Year approaching, David Hildenbrand
has encouraged everyone to take a break [2]. We can continue the
discussion in more depth after the holidays.

Have a great holiday season!

[1] https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-3-7005cc8d3f9=
f@google.com/
[2] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel=
.org/

Thanks,
Barry

