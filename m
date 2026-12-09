Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C894606A325
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YawH0sZ4
Received: by kanga.kvack.org (Postfix)
	id 48F5B6B05B6; Wed,  9 Dec 2026 18:22:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 466AF6B05B7; Wed,  9 Dec 2026 18:22:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A3C26B05B8; Wed,  9 Dec 2026 18:22:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 050086B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:22:15 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7B0C0140587
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:22:15 +0000 (UTC)
X-FDA: 85526020230.19.A479F6A
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3FAA4140012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:22:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YawH0sZ4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of roman.gushchin@linux.dev designates 95.215.58.1 as permitted sender) smtp.mailfrom=roman.gushchin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796858533;
	b=F36L2oqRTs6B8o5e9jxVxl6Lw5pWis5CG5pwxloMBkeciu00FDyUA4eyYmH0OIUEqnLv9+
	mrfOSefNyu8dnb5JqwGkfa1cYNK2nnfigk6Df/Mtg/vinNBC1FoeI5ITG23djMKrYig57p
	E2uf9uryQNcQjzXFGMwYA0Pwh93ti3k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796858533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uSgzPgfutY7cA1janESMZW82AHKMI+UmnPCzrfbTV+Y=;
	b=E4Zh/SXHF78oJ8Siyi416sPVTKZAkDQidd6hu7QZBMLjgvWbffSWgsqVJcj5vIKBoinbCp
	uYtEdWmwiH6J1LDkY1iLeTG+o0GYrSGChg2wdEElF7rwZw7Tjr4RhSrhp+DK3nu1XR4Cpz
	m8rZvnGMgjKiSlIFDJTIW+z3pGtsG2s=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YawH0sZ4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of roman.gushchin@linux.dev designates 95.215.58.1 as permitted sender) smtp.mailfrom=roman.gushchin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=uSgzPgfutY7cA1janESMZW82AHKMI+UmnPCzrfbTV+Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796858531; v=1; x=1797463331;
 b=YawH0sZ4m8sC6jD05EQ3hnBFZ+ihECDXIyPSKuRHJRO0zLuaawkT/tez7y5dgV8uAjjtbOPg
 0ZjLPm0uqRLnkLBzSj+PA2XZcwe9UuOn5rH3jZqJinXouGwMCzpLVzaVHwsoUjc/fTwD/Gy33WQ
 zvpvZIlxsonO1o2G9vfwPqX0=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 41fc84c14b4054c1;
	Wed, 09 Dec 2026 23:22:11 +0000
X-Mizu-Trace-ID: 41fc84c14b4054c1
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2] mm: page_alloc: support __GFP_ACCOUNT in the bulk allocator
From: Roman Gushchin <roman.gushchin@linux.dev>
In-Reply-To: <axnHNdDwZG6W_dFv@chrisdown.name>
Date: Wed, 9 Dec 2026 15:21:59 -0800
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, axboe@kernel.dk, urezki@gmail.com, willy@infradead.org,
 kernel-team@meta.com, tj@kernel.org, mkoutny@suse.com
Message-Id: <44EA1D73-0B5D-48F9-9E02-9E2A009F60FB@linux.dev>
References: <axnHNdDwZG6W_dFv@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: iPad Mail (24B156)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3FAA4140012
X-Stat-Signature: fb7aimjp7ym38ice8m5ag965b1nxu3o4
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MIME_QP_LONG_LINE,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796858533-206484
X-HE-Meta: U2FsdGVkX1+dx1GU5ualY7yuf+Tq+Bu6tqrMdbg7LzTVgHfbUfh2xLLTkoZE/HCYSzZ3ZMAbYdgHH75oD0F9dN+/QMgEghO4j1HKrOmX16KLVf8KBpQyo/4Sb3DbVQziH+eBEiw0NV1pZZGSChUy/YwyOcQ0hfawQALz+TYkq9xvowsdnPNbXgczFx0GnVYKIutBiK5ABaumcT3lL4Ld19ls54PkV74C+zmOR3oJEdNDXM6VeCMZxzBuJsk7J6vYZla7q01fOaHUzo7O+gL402vWIlAYhwTqPHPl93H8wv08tl++R2l3dB20z7QdwetraXft26DjjWRgz7DuMrGR2xljhurUDkPbrKM0Y01Sd5m6H+Z3tVHAiJDyl8dVUBls4Jdy4+lTB5NswY/lrvWbeUzOQ+1xlTm8iWFtIbey9AyqsRvoDeisieO7fnVlD1Jvao275ElG99gkR3OYpph8XqBLOL4UM2uTSvMg+WoA5B6M6/ThBea1T5GLlhriGSC6IpTS5HbjFWkItF6aPyEL4/a/bAuYD0wU1HtNQ3EQVA/XiAot/kVWt8il+T8fc377nDuLBE8DPgEX8wEfk8QAqHNr98/AZZSYzVEryBoc37+rKCv26VX+UAWFW5I30m2Ucnx14jZwwb4yHfy9tOGCikbOjWVUwBIglrJ3ujPrCIgqmMsACnMbv4vaGZGN2y6rrOKBRSNawZkIu9X+Igj2RVUYqe+Hoj80h20X4or3ukH0+rXO3Fg9WII/UR3fo9ih7a7HOuf8UNFG836era3J6nCcKcTLj1Z7Kc5s5zHHQtXMoklYtVq2c9sQpLdwjfwZMwaJdlLTzAm1gCR3pCMty/6BtANd8q0AMTUCduf2+sOJWEpnVuPD+9ZH3dlZoVDsR4PUFSALRx9DL55DlRIn/ek58ahbhJ99QQ1n7fW9OmrvCuxT3EN7v5PG7NLTMem0YXWu0Ai+loefFgcGWDl
 cDdrQgyd
 kRsWXqUM8PWm3KorGVxkzS5ZQxupTv+2nCr1OT3Fxr84U7xyfS6/r3wrfWKWG3UQ7ail1/D0zchwNO7iljpyiAqN9fbDiOkv94YVt9CbKxw6+JaMfO/iK99uB0fdcKJeKKhu9OvQcIVYQYvtH8+rF6SY8+6JcawJ5250oqTuA+K8jNEFpPnvxjganbrlu0Y3+M14Zouh/8/lnHAv9tP4GxbLRZ/RBrSVbd3XZVZT5D50saclhr0LmuzDHhGwFkg5eLuROmXYc5BYu9djGMhHUkEYyTKK28wZohk4eijDbp+zBFymRIes7zL8PktxUPCCz/uRGSzU8tF8+FBRWEzffUDc7lcSuk8izP5oKvzSjsB01vdPT+YhGtYtwI3/lQ5h/UqG9hZnNz0PQvPX1d4NLATuxUa8KAzw1LVRdoR5Sikdsqn+elkhpWjVS5s9LUY4EcTjasykKxcVe2DElsrm+crQSSU+Rqwoe4yJ1OQiPJ9UDd2srQay1+RMOmqW3e0iP4CyU4PAXYVpl05kb+LgAjzkiS7fW+G3zIspVyGy0Aj+wh0aG7AOu45JHB9Pg771cIrTo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> On Dec 9, 2026, at 1:25=E2=80=AFPM, Chris Down <chris@chrisdown.name> wrot=
e:
>=20
> =EF=BB=BFHi Roman,
>=20
> sashiko-bot@kernel.org writes:
>> - [High] mm: memcg: use-after-free on borrowed objcg in
>> __memcg_kmem_charge_bulk()
>> - [Medium] mm: __memcg_kmem_charge_bulk() bypasses per-CPU stocks for
>> 50+ page batches
>=20
> I wonder if you have some thoughts here on whether it's intended or not to=

> repeat these from last round? These two are nearly word for word the same
> as two findings from the v1 review [0], and I replied to both there in
> detail [1].
>=20
> I don't know whether Sashiko looks at the previous version's thread at all=
,
> but should it? Would it make sense for it to not raise a finding again onc=
e
> the author has replied saying why they don't think it's valid? Or if it
> still thinks it is, it could say briefly that it was pushed back on and wh=
y
> it still stands? As it is, it's hard for anyone reading the v2 review to
> tell what's actually new (including even me as the author!).

Hi Chris!

Sashiko does look into previous versions (started few weeks ago) and takes i=
t into account.
The tricky part is that it can=E2=80=99t blindly trust authors otherwise it=E2=
=80=99s easy to hack. So it tries to verify claims
and rely on maintainers status when it can=E2=80=99t prove or disprove it ba=
sed on the code.

In your particular case it looks like 1 bug was real but deferred to the nex=
t series which sashiko can=E2=80=99t prove or blindly trust.
The other one - somehow it wasn=E2=80=99t convinced by your numbers (it=E2=80=
=99s not reflecting my position, just gemini=E2=80=99s).
And it wasn=E2=80=99t handled correctly (which I gonna fix) so that it looks=
 like new findings instead of re-raised from previous versions.

And based on your v1 answers sashiko did drop 3 findings, so it works overal=
l.

BTW, there is review map for each review which shows all concerns, what was d=
ismissed based on previous feedback etc.

Thanks

>=20
> (The third one about BULK_ACCOUNT_MAX_PAGES is new, and I'll answer that
> separately.)
>=20
> Thanks!
>=20
> Chris
>=20
> [0]: https://lore.kernel.org/r/sashiko-outbox-258040@kernel.org
> [1]: https://lore.kernel.org/r/axmPE0p4ztR4jvFP@chrisdown.name

