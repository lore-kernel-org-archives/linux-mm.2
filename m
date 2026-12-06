Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A65D606A324
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZyKVL6Zc
Received: by kanga.kvack.org (Postfix)
	id 3760F6B00EF; Sun,  6 Dec 2026 03:40:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 326646B05B3; Sun,  6 Dec 2026 03:40:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 215C46B05B4; Sun,  6 Dec 2026 03:40:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F37A96B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:40:42 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7C599C03AF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:40:42 +0000 (UTC)
X-FDA: 85512912324.19.87D89E1
Received: from mta1.migadu.com (out-78.mta1.migadu.com [95.215.58.78])
	by imf03.hostedemail.com (Postfix) with ESMTP id 12CDF20005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:40:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZyKVL6Zc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.78 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546440;
	b=e09H+i11gRdz6bme2RhXYq2uh5Tvol6r505olehTDoie2VUKih9J9IE9WXVsPzR88Dn+Qh
	lRepuyaSbrqcS7quRzEZ0JDI4fSX0/0oAO9LvU91h+uAtKRjleONM/y2ZXznz1L5pYmUPr
	DGUzrSO4WVHnrCauA1Vax4LXeOv5onk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546440;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3lt+Y+W8Gb1dPog58iAzaCDtUf5mRna2hEIMoUoar/I=;
	b=4IknUrw+IkK2Ob8AtxHEAeLUouSLJ33pv2R4mvTKtAJZlfYRUYQkxAF4ZHCVsC02GsuFVa
	7knm2bV8fxEQegdypApkZevmfBWkyPKWrvoAlp+41JzQqcRQPTGEGR16kA1snzXmPfKunr
	wPPh1ZLtMm/0CwsRgKj7hsWhqxxwZQQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZyKVL6Zc;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.78 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ANrvGFc7/JN0funvvUptvVZvpwmxLaqqF7Pv77ObalA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796546438; v=1; x=1797151238;
 b=ZyKVL6ZcI14XKU+AmiSusM76E9FdbTp/LU00ti+CxWib49o6IiivJTGvKhNWEIc4eB21R3eh
 hxJ2Ud75r5Y4Zr0+lLiQO7m3oasV99WI3byRgLSOAyrBo0KJ1dRjShD/IAlbnIeOX8ZANK2tMGc
 G5Rdn5pqfpFJHzysRsFok0vc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 769781890889987f;
	Sun, 06 Dec 2026 08:40:24 +0000
X-Mizu-Trace-ID: 769781890889987f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 1/3] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-252286@kernel.org>
Date: Sun, 6 Dec 2026 16:40:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 Huacai Chen <chenhuacai@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <34A42828-2AB7-4843-8487-17214BF1D6F1@linux.dev>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
 <20261206081324.8274-2-songmuchun@bytedance.com>
 <sashiko-outbox-252286@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: iuiaiqay8carowcsomc57435tgy7cr8n
X-Rspamd-Queue-Id: 12CDF20005
X-HE-Tag: 1796546439-932584
X-HE-Meta: U2FsdGVkX1/fJnRC5GsF1OMVwoqtVxtvlCu7AD/12tGH4AxmpsUT8lXnkgue6F+ZXPMtWU9/jtfVtY/OJTa2JBdumGfQxefBiqyeOnJCpOVdWxXJBsyqiT1/y0KVfTUX89kJuvjXk0zLvRWPYw+B9jr2ehU670kiJcbEoLmJe9DxNN4gTT82RU5V5raFlidaZ+gMUTKAgKKd3wEEjg7mARHoXSRm0h0Nyc9dD4RwQXYgd/Egdr5yWswclfm3n0w1Ho/cfAFu/AM93ky6whrNBNzSpqw+E4BFI3IFONquyvqZevtePlRJwe3piO7+gym5mJJFIktB7t3hzDl2hDo6q0Jei73OWumRcgfZP4IZvTLpnLzTHzSp+yU4g9HjH0QhmZN6GqWrr6YxeIfcvZqtf3RSOyDxO97eAjy9PViSyDKorcl6C0PJFtsZBstYe+vQ0AAh6osiIGMtJXydhj+mBphjc1dPJWkb5D0M3s19gabQiK7zSJbFQUuyFRWIIloGhNq+Pc19WDww1P+UpFMfiAS85O9MiIOApVET7TuyIGWIGZkLpEvRdqDUr0AroQekFuFMZdGhbaJxOo+vIjbjqfLNR8tLcZ6QOCsPWJglielCiHWud8Z5se1Nf3mz5veBdO6oQPDxX2SMkrmXc5E72b418CqNRgkjTKtUGD2QyGFEgZtOELwJGVzWgj+MQiGaK0WW0bFpmTfG6LT6lI8jweNcka77quqlBy09Uu9XXjWfzR+Pct4BNpKq6+GnanJVFgUrbV5fvvIFyH/12Ae8HaThBbH+V2ie3Sbap5LKknU6TZsVJEOJx8HwqhJNi1B8uHX26/92IUPcXK6nNa/onV0KajctnfpL6QZAq+vK84V0fPdBSnuF0STS8mKbu6HD2ejoC4Dyn0Sy9Cm0foVT1a5sRZ5p4SQLs4nBP6hUF1sNeYGvLpiV4lcKPjuQBhdo3x/H/JkX78qa1/qFHwS
 TWL/EiMi
 3OOJ5Z8njPq0D6TiymGhRBA1aXuV3+4SDnZUIqb3FwsGMCJMZls1vykJAsd3VoAb8Os16f48PZHSoePEep9dUbR94JcekxzCsf1bwZBZWgwS9+bi7RiOi1neyETYqTNgrX4rNzN321vg3T3Cor7gcqRguZmAb1dXoxZWvquQTffIlb5qE/+/k38pMYbnVF1BKbOmceFIKHgLBdvAN3DC+SPlW4rACYzA6a/QyUTRcvcMc6iAxyUb/AQuV6OUZhpqOH0oPrJBw3qYwFMUDnv6RCTGI8B5UKmMpMNrYPoPmKb236JAwFExFct4L3sPyQtCaspo1nUdhh0PuDuxaIAC1BwQE7LyZ+i4JMbPn4h7zFClL1RV8xti2dPP6dRRC6Ly1aNEU83drbry5FYCIK7FfslCmADZEVjidvHZW+yA5qhgQE5xT+Vm91igBRB4hES5xdTGKjVPpjEMxX6CgJRRqkGNYb6wXI34FBqPuyUVOrt4uM8bTp6YetIqPJgqoFTz+4giVFG3qPRl4Sb4/9q91DiB20KQt1PgdYY4P654NZwsmeqDl1R9i7Wd3yT0QZUhkFlin/YYwewpa9j4+Zafq2b+GLz6E543UU7ZGQyQPmqRrcumNiQXiwU+84kYBg3ftB0cNaqZhdnS+wK5V1n4EqbCAWqFQGg7SZlXleDsAFl7yqYtVeOLQnvxQGpTYuVv/rg6dpOJ4AsJ+V2k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 6, 2026, at 16:35, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: unused vmemmap-optimization.h include remains in
>  arch/riscv/mm/init.c
> --
>=20
> commit 777766be15729c82e8bc1a4cd01cf53ddb061517
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
>=20
> This commit moves MAX_FOLIO_VMEMMAP_ALIGN from vmemmap-optimization.h =
to
> mmzone.h, gates it on compound_info_has_mask(), and drops the
> vmemmap-optimization.h include from =
arch/loongarch/include/asm/pgtable.h.
>=20
>> diff --git a/arch/loongarch/include/asm/pgtable.h =
b/arch/loongarch/include/asm/pgtable.h
>> index f876031351319..cf29a4c8ac593 100644
>> --- a/arch/loongarch/include/asm/pgtable.h
>> +++ b/arch/loongarch/include/asm/pgtable.h
>> @@ -72,7 +72,6 @@
>>=20
>> #include <linux/mm_types.h>
>> #include <linux/mmzone.h>
>> -#include <linux/vmemmap-optimization.h>
>> #include <asm/fixmap.h>
>> #include <asm/sparsemem.h>
>=20
> [Severity: Low]
> Should #include <linux/vmemmap-optimization.h> also be dropped from
> arch/riscv/mm/init.c?

Yep, a good point of cleanup.

>=20
> Commit d3a699634c2a ("mm/sparse-vmemmap: move vmemmap optimization =
helpers
> to a public header") added it solely for MAX_FOLIO_VMEMMAP_ALIGN in
> VMEMMAP_ADDR_ALIGN.  No other symbol from vmemmap-optimization.h is =
used
> there, and linux/mmzone.h is already included via linux/mm.h.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261206081324.8274-1-songmuchun@bytedance.=
com?part=3D1


