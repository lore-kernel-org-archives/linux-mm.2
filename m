Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B923606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbJZJuqV
Received: by kanga.kvack.org (Postfix)
	id 8939A6B0733; Thu, 10 Dec 2026 02:47:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86BB26B0735; Thu, 10 Dec 2026 02:47:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A8336B0736; Thu, 10 Dec 2026 02:47:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 55C486B0733
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:47:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D21CE1C3F7A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:47:38 +0000 (UTC)
X-FDA: 85527293796.18.D0EF1C4
Received: from mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	by imf04.hostedemail.com (Postfix) with ESMTP id C4E6C40008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:47:36 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YbJZJuqV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.214 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796888857;
	b=ruAw0m4avEq1r+SIGAo+lEQZiDUW62W7G3vkCMcK90o4S6Baq3Ejoo5qVGvYCJq2jCwXHb
	oA0nyQ5fpw/YM0JR9zQc+ewG9jLUVJs0KuFNzXCpScELJ2q0+P4PB+cwQu4pCKtNl9XYzK
	KQuIdnCUjoKAtFv2v483PM+FHwGn7Sk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796888857;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o+45KVjGYiQbJC+xckun7k1hJvVOKbSU1ieSGg1rRgs=;
	b=i7ZaRrF1WYVLdE+VvxMct6YomXSlDLb9pF1iJfP5Z2USicXQUKnuzQZO2Sr/PZ2oYG/DhL
	Tj0FxJPdpK+3nF1Vcv2U4rZOyTd94h/X5UvfuI0GUYlN8tz1huX1AMUw/6UFxHcF5NhfKQ
	WFDnRNK0bK4ZhHCTPOUA2fiOk8njgf4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YbJZJuqV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.214 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=h70q/nkKVldd16I+owgYV8RgnG1QfiuR4E1BmGzvVuc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888855; v=1; x=1797493655;
 b=YbJZJuqVEyLA1PEw2eQwEeC0dtILN6f+7TGz5W0UDwy7KyEFFU+LZqOtvJz4sTJ1ZQo/7aMA
 Dkm4N2StzhKIsqP7JhqBQIHNsQ2Vhx13I0Aw9yppFKR40cA+El5W2nbyGhmEOxafEWYMtdDQe0c
 Vj/mIWruhnFQXept1/MajrhY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 18548cb6874a091a;
	Thu, 10 Dec 2026 07:47:35 +0000
X-Mizu-Trace-ID: 18548cb6874a091a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210074221.8558A66-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 15:47:15 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B09E8492-158C-4252-B3C0-6AD079E272C8@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
 <20261210074221.8558A66-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: eoyas6ye1ik97efzyubqrueira8bcayy
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C4E6C40008
X-HE-Tag: 1796888856-856731
X-HE-Meta: U2FsdGVkX18bmS/+mIkwLty0ENcXsqINXGGVvjkAdJTdz80cFCYMiJ4nmE3WeXOd+7DoKExQZYzbB/LE88EZzdPE0PJkyZgN3XOJQwrvEBzwS0wntZHVCe2gLWi6N49ah/gT6a1JKARTDpD7Vj0U6TK6CFs9XcGD/MF7gZmDpRTsTSgcsjHRb2xLq60EbIWblX/Foq69FoSj5ObrOmxzU39PtyD2sabzpaLaN+l21A22aIvB1oi+3ta7EWKG9gzUYDKST4/3PZFPAsprCFDk8U6uhdTqEJZwyi305JgH9QM02jk+Gmft8H2QJsbC9/YV6W19rcbOLiYurubtZn1idxvMvvk9bYJpKDdypBDOYnoR/AqV20RZmGi4ZrUGbIfb4fpRZ6H0msinsMndvFHUUojbc30oisgFojZ5yUltzpcP30m0xYejmM0tAQvCgWUnXAALucJMGtUUw7HfC2JcXR0laP6yNqgCL2NAheilri8+8a1qq1mPkIXDjor1SYQgnGYS/AD1OV1ssL2/cRvcwEFLb0yC1brwW5OQvqPl/NzEZF654U5lHKwN62S7X2wIyDhAxXT2FOo/wNoLCrh/LPJmn3317cx2c1D7Um4HX3TNOkUeRaAoQautdkUJTbmYZ90rb5gm5CX4gayfxTxJ/9eyNn1/Q8QZM+T3jqNB4Bz6fdiD6LtoT7MSZn/TtTf4ahbWZr3ndRyr2Wwb8jam2NEch5FYLVatx2LOGeshXmsy1ZtFHUQkMHo73MDV2obIt7s1N7b6pKmQ/k8LK1pDBL5Pm0Ms6AUdt25jux17BTOFrSqb2hGbgTRQNqeI0KWljuI+ntCvWsHByK/068p5ZcmdH4Hw5H5wpthkkPKsG76GxzwKIwKVeBMb6C3/jXnXxpQsBOEPbMv5Pt+ipXXts0MQgPX6uEAfXMuS1oeEASipix4CGXSriTd7zyK9LhdZGmJs20hxo8iJqvIySO4
 9XgtA3QC
 rZ/vSAbm2QiGtxSvhye1oasgEXiw4lkK8obtPTO4QXFWzOur1NKP9czYozxGCa8oJBEw2LwQmQ1pLoaHiZIUC0475C/tB3gGO/wXUInQ3L4f3Xns1002xiR7/SlZWom7LJfuxzxfCYZzYFOYmkl57E1Lfu5DeEoL9SeRYiZ6FhRFtITGJ5Mu++WooZUSfouvzrHBPyLuJWbQaPwoKB2vPPDG8FRM1mgJMMFE+u1uVjIQVU6vMc6cwXbZhLkFRJBVUHHI+eC3BGdeYSaT8mL1MuV5ZfjhbEr92r2zhOYpvO+UYQ/YT8S/DMKA9YOxjQitjtgoC8MJCR2T5uwiipT0tYzmgf5uc7XomhkeCVmHpcAkumF3AuGkduyY3oXQwUJ0aAvYVhQcbjn3bs4oRZHM/OgR9aWxn06mcnNFwSdMaFHE+CYb9ETPryQrKzrfT8lcTILC6LAwPjhrmX1uYXFRAl6296fx7wT/Z6Y5WUn19JX5ciYsqyB70YePZ4obby1yGxsa3C+nJndcjxjWItnKEf5KoUFbudxsxqTes8yiRR09GO/U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 15:42, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Thu, Dec 10, 2026 at 01:54:05PM +0800, Muchun Song wrote:
>> Hi,
>>=20
>> Patches 1-3 make the generic early page-table paths honor
>> architecture-specific allocation orders and initialization. Patch 4
>> then converts s390 to the generic vmemmap population path.
>>=20
>> This series is based on mm/mm-new at 74c1390e0574, which includes its
>> prerequisite, "mm: Generalize HVO vmemmap population" [1].
>>=20
>> Heiko's HVO series needs to be rebased onto this series before =
testing.
>> Luiz, could you then retest the boot-time case with:
>>=20
>> 	hugetlb_free_vmemmap=3Don hugepagesz=3D2G hugepages=3D1
>>=20
>> [1] =
https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com=
/
>=20
> I'll send the rebased series later, and test that as well, of course.

Please fold this series into yours, thanks.

>=20
> Thanks for providing this series!


