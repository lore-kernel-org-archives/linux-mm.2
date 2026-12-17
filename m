Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCBB5606A322
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EmFgJHG7
Received: by kanga.kvack.org (Postfix)
	id B5A826B00EF; Thu, 17 Dec 2026 01:11:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0D286B05B1; Thu, 17 Dec 2026 01:11:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F8D86B05B2; Thu, 17 Dec 2026 01:11:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 712996B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:11:59 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E7D851401FA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:11:58 +0000 (UTC)
X-FDA: 85552454316.28.528C259
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	by imf07.hostedemail.com (Postfix) with ESMTP id 4C0B040007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:11:56 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=EmFgJHG7;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf07.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.224 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797487917;
	b=bt0Y1UtlHpCECXVwTcvQiSaa9YTEbZbgHjI2Xng4wkv44qnSXufUM1sYxzjbdZHiS4nEd+
	TgT7yxjQ8rsxgssxjnMDLgi4PHt4MlUTewNi9ULR2/piAoUAztWNdHWxrUCxFNc0Xq/3Q6
	qEjGHSuIxIot9v6onG4quQ2AHFuiow8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797487917;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cVYIyI9hXI7iI4oMvdMGgEnlGS5YNE3RxLc6vi2Uue8=;
	b=rc3rKirp0bX6uEbWMNvNCcfnF++MC6ozflNwkmi0jU/dSL7ffnqsW+ukjh/NxLhQk+6o3P
	F3UYAJSgeVYKSUcc5tldXvQFvxS7ZXDCZF0glmFYW0hbvTRyutdtxmcPzz9XJvM6Jlbv7R
	D0nKqqRgvVzz1bfY5QXgnutmj2kpKo0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=EmFgJHG7;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf07.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.224 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cVYIyI9hXI7iI4oMvdMGgEnlGS5YNE3RxLc6vi2Uue8=;
	b=EmFgJHG7d+f4tTQpkiy6EPh4Z6IbBSTcNkKZxHeP8mOy8JwGfTG4+UTuNUlJfqPb2KpJsjlv9
	OJu9SM5IolkzbHMSvFLxJDg5YAQBWWS0/OAwWnhPn+x5lg0kBI5ZQFRPTaYRlNoknkpmoyzX3FV
	j9nMC28IEFGJWuTMSMoMWXk=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jqgPF4hsvz1cySj;
	Thu, 17 Dec 2026 14:10:09 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id EB2774057C;
	Thu, 17 Dec 2026 14:11:48 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 14:11:48 +0800
Message-ID: <1bf02c0c-f60f-4610-aa08-94cda08b8bb9@huawei.com>
Date: Thu, 17 Dec 2026 14:11:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Pasha Tatashin <tatashin@kernel.org>
CC: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
 <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
 <179746008421.365485.9323261742568399381.b4-reply@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179746008421.365485.9323261742568399381.b4-reply@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rb94fxfrqjcn9ggwy36635mcxdd6hjgo
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4C0B040007
X-HE-Tag: 1797487916-314443
X-HE-Meta: U2FsdGVkX1+XOscOTCsZ2wXBgc6BlJNv6s14K6nOr/FXBahp4rxfdkLYasmcOM2QXB9bmF70PPT7/HGkkIMOxW9PapVQNCqGFDu5ofTyDQnr8gUXLwleeLFrNzHizT/RLMN4aQgpxuR8FoTlpFBWkGYJOaHxrNeCjxBtwFEkjayPXA5koT5gR0Q18XSLjPDsVtnchfk0bWtqauCSvqbqNANYSVy1d7xgkhL/TrIsZ+aVepu9/m3IwH033vnZsz5KEJF9vyUQko2FXN+MXKSVtKlM+zZQameBPreQ6FUXFuoMM7r/1R5hospLORm+O28ufwr6s4+Cd1uTq8XCi5cAbg4gKUsyLGgxMEio3HSJ0VacvYv+dnylJJBp7T5OxJV46ZLmICRO4h+3qPH+CUm+FhuygpTz78L0uJ5mWjbfi0CM1Xc54wQt4EO19WWRCAEOBTh+oWa6VVEcF4U1qj279+XkbLf7YpnlGISGX+VtDlcI71OGwH1Fc0LcEk78t6QJJiSTJObeRYeL/CEXZPjuM+L4T/WwEwpAvfuA+93KQSzinouNCiTTGFKjZbkUCChg7PM8Z8Vo5cLNdW0TDL2tzcLL44xD1dnWSw88F/P/4YV8uX5Me7T9FY0/jRju1r4vLCyVvO4bMiZpDoh9BFSmgQEXvr08giPp6+rfl4m6GALlyJoEjsvERx+ejaP3ZEnlVwDecTLXs5OfQm7e8zhD76LdDfl90UFg2te1CVAi83VszrkDSMyGvdSrmeasoAOvp3LuQOYJBdc/uWyndIiq11JKyVCMQ8ww6Sp0UVuaRblhD7exrJlKEgONovdIRoxZmZwryoXpTRDEH1tYDm/fV3GfUqJRcxzqggA+Eb13eWkBKkR728lynqrzhp4T630tqrlKlGxfXK9WiTs/1XzIre6CST5BSxkZ2wCGWxTWOgSKQ7e4Cqa/Smy44BF6I0AJ0WmApG4FC8JsUORV/qX
 4IU59jqP
 bKo8DvX/FRppbnOxOgD9QGX1lA9F4uwkUzzpPXpQUd1qdWWG7ADZok0UrLrw9e2mu/Beb+0KOHdO2ICeIVeJDoOsaL4fEkww7MkGFv4BFi+b0kaW39wETWtbm7Hbnkc7yQ1DL3sW7A035XZ4LQYobSwOGQ1zEYShf9qra4NpMrpGAhoIXmi2JhFxBgJMlThHFYDjgINCa2U43pUvBYNAYSshrWvGeBkHkl3kYz2xfV8mDIJvF6UnNd+99FRWouQ29DbZJv6dMrto6OCta86Opu5geohEM0GKZ3SPCZKe687p6GCD4h51cILRoIWYO1tjC5QaiQzuUcPeElN/pQzPfq4LoUwtDgQfhkMzJPlDrik1WkqoM2G7TQA0Ex0mNhxruFU7KGLVhWhhIY+rzswrNNffGEkGCXyU8JmmNk1cjdBATTuFBFSdyzJhQ5DluGTyLszpOgAeF484bKZAI8QtkAExT0b3gIjn42iRecxsshdCi+vNYxbdtJ7LWEtvZRkV7AykhxNYzTWfBzQR4651BO5BaTrMXFOw6LB4w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks for the detailed answers.

We'll go with your suggestions and send a v3 shortly: reject
seal additions with -EBUSY while the mapping is frozen, keep
in-range content writes as they are, and replace the kexec
round-trip selftest with a non-kexec case.

Thanks again for the review,
Long Wei

=E5=9C=A8 2026/12/17 6:28, Pasha Tatashin =E5=86=99=E9=81=93:
> On 2026-12-14 14:37:14+08:00, longwei (I) wrote:
>> Hi Pasha,
>>
>> Thanks for the suggestion. I agree with the general direction: consist=
ently restricting what can be done to a preserved memfd would remove this=
 class of corner cases altogether, instead of chasing each of them indivi=
dually.
>>
>> Looking at the current tree, much of this is already in place: SHMEM_F=
_MAPPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec,=
 at finish) already makes ftruncate, fallocate and writes past EOF fail w=
ith -EPERM while a memfd is preserved. So the remaining gaps are seals ad=
ded after preserve, and in-range writes / writable mappings.
>>
>> Before I start on an implementation, a few points to confirm:
>>
>> Should in-range writes and writable mappings also be blocked while pre=
served, or stay allowed? The folios are already captured at preserve, so =
later in-range writes would be carried over naturally; I want to know whe=
ther the intended invariant covers content as well, or only properties li=
ke size and seals.
>=20
> The invariant is about keeping the index-to-folio mapping and serialize=
d=20
> properties (size, seals) immutable while preserved, not freezing the=20
> contents. Workloads (e.g., VMs backed by memfd) preserve their memory=20
> while still running and need to keep reading and writing the existing=20
> folios right up until kexec (and after retrieve before finish). Since=20
> the folios are already preserved in place and marked dirty, content=20
> writes carry over naturally.
>=20
>>
>> Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? N=
ote that adding F_SEAL_WRITE already fails today with -EBUSY because pres=
erve holds references on the folios; if the frozen check comes first, tha=
t errno becomes -EPERM. I'd lean toward -EPERM for consistency with the o=
ther frozen-path failures, unless you prefer otherwise.
>=20
> Actually, -EBUSY is better than -EPERM for F_ADD_SEALS. On F_ADD_SEALS,=
=20
> -EPERM would signal a permanent condition.
>=20
>=20
>>
>> Since the restriction rides on the same frozen flag, it would also app=
ly after retrieve() until finish(), like the existing restrictions. I ass=
ume that interval is intended for seals too, and will make the selftest c=
over it; please confirm.
>=20
> Yes, that interval is intended too.
>=20
>>
>> For implementation I would put the check in memfd_add_seals() itself, =
keyed on the shmem frozen flag (generic shmem state, so no LUO internals =
leak into mm/memfd.c). Any preference against that?
>=20
> I would say, that's the right place.
>=20
> A small memfd_file_is_frozen() helper in mm/memfd.c (mirroring
> memfd_file_seals_ptr() and calling a shmem helper in
> include/linux/shmem_fs.h) keeps LUO internals out of mm/memfd.c.
>=20
>> Once the scope is clear, I'll replace the freeze-time re-sampling patc=
h with one that rejects these operations while preserved, and convert the=
 selftest to a non-kexec case in liveupdate.c as you suggested.
>>
>> I've also replied to Mike's review of the current patches separately a=
nd mentioned this direction.
>=20
> Sounds good, thanks!
>=20


