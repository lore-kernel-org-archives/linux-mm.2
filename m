Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19C7C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X3o8VjIf
Received: by kanga.kvack.org (Postfix)
	id 3F2056B081E; Thu, 10 Dec 2026 07:56:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37B6E6B081F; Thu, 10 Dec 2026 07:56:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 243F86B0820; Thu, 10 Dec 2026 07:56:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F391C6B081E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:56:08 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0C8051206E5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:56:08 +0000 (UTC)
X-FDA: 85528071216.27.ACD93CD
Received: from mta1.migadu.com (out-164.mta1.migadu.com [95.215.58.164])
	by imf09.hostedemail.com (Postfix) with ESMTP id E21B214000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:56:05 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X3o8VjIf;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.164 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907366;
	b=r3lcNg8CZgtiDFExzz4biFAh5tBMwcGMvV4lcrfpIMhtCrRdxjFvUe4gnXyh2WTtP3iPeh
	ViwIhsJoXTmr0C/Fl6GM6AGgvlfXJaX/in/XngypKbcdWk232Iwb0TqsHqP2DsoBYJH+tp
	vlr/UUFffW6LkdO6Apv0bYl5duGDHrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xhKpp5VmstqPF+ui4IP6+NJabKXlBlPlHhHcLHw9xlo=;
	b=zXPehYZ3KEkyLD5ez1hduIKWoFq7gkSeGtcPDdG29IjNnKeEouB/CJ7sxMLWqGr0oVzoYU
	DrkIgX78lK3sUoMCBX8wDjhG5usZBwlwEeqaHEeRcvMcgmP/QhAM5JHptOTX0Z8RQIibiA
	dQ4ODOPMz6S68y5xNMA09RBXs7RI0UE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X3o8VjIf;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.164 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xhKpp5VmstqPF+ui4IP6+NJabKXlBlPlHhHcLHw9xlo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907364; v=1; x=1797512164;
 b=X3o8VjIf4Q2t84ezdNackVhOy5QaijbiFaq+WiNd3PaTcpjyXS5yDn6KI9pUPjJOdhTfyGpM
 WhQY/XGFClj4epIRHOJFlagmM7FjGa06q4pTFOl+KVZ+L+nmxp2YDyXV3paoOUcBrgYiOXp640z
 NwBmCRpNUUYWMgINUlRI5q9s=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 373cd1eceb29a845;
	Thu, 10 Dec 2026 12:56:04 +0000
X-Mizu-Trace-ID: 373cd1eceb29a845
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Muchun Song <muchun.song@linux.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Date: Thu, 10 Dec 2026 20:55:38 +0800
Message-Id: <6DC78405-5D2C-46F4-881C-A0F5090FF784@linux.dev>
References: <20261210115613.2684136-8-hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210115613.2684136-8-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: iPad Mail (24B156)
X-Rspamd-Queue-Id: E21B214000A
X-Stat-Signature: oh3mm7z9fi4anc3bkpwg55sg3b5d8f7w
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796907365-966884
X-HE-Meta: U2FsdGVkX1+mkV2KJPn7skaMU49v2Bzplm7GLl4UJen/euUoA3LLaQ9i4vOupXhHMEti1qO+ehNQutVRjCMPbMpqKYIr32mK+41Ur62+A6cUqOGWRdDRTvSgKYnZMzBpfUjSrh6Gma+0xjwF+wXtbKLgOyYOaw7bLSgdYfveXq150pwMDFfXz3/JClCSOvSjPxgjhqSGCYK41N9vqaN79tDVkqCX3AOUOgHJyZ9t6BOOXg+Jj+Fc39GbnFLPJwh0l9cSkAEzGILt1Q5Nl9IuMD/jpNGFelzgIMaRi1WATOXhaD2XHZSdY9nSpbizzLMjHxoJI87bsrDpdSpcqLpXl6+vxkpIG/5BnV3yvwUd8Mh/+LXTWZubXv7g4FTKdxzZ7dlXYe7qWHBWsJvFFGE1Y8gGeOZOvTQy0NlCGFTk4LRrN1/5xDo8OOzMFR6jAl+0nZRBl0j490KZqkkLMFL3Ne+eBL/nyCG3kyIkgGPWFTx9s1YgbHyEpp3IlxJJnkaBfwT9TkLgrxkfoy7UCpB2FE6gB+5EYk8OXCO6bPHSb9qbpXpZfIY6xgwr1R7UjCXxCuw6t/9gGIr73J9sbitinXEGFmOjkC2rSVdjUkbe8UoGY4wlr66Gc+J5HnSYrkQgtdXXTxlDgmuucG3r6kja1lyxedcGeOwho4wSJt2uarDwXfzxLK4FO0xeV4+Nihe6DHYbmVd9HehLJxsBkDWHXixVjdGty6Adl0KQf/FBpH8tlHPVrOryYQZZaGok+KYn1QCyC2P2n6dmTZ7nES25nK9e6KPMLldHddaZCpbgPPIvuoblph/v+QZhiLOImN6GfDECHPjU5CVv7syJnVMXdo7yLSNCvMP0Azw5DNHvFuUja2+z7sNlHClpRlzLdfwsseYzkyH1lCN/lQHsiacRKy6Ri5QoeFM/LW9hIjJRpymIgRWFSrBiCPgb561HRtZQY5cBXIXnzHrSv6ft2UN
 A7SD5bzP
 uCYYbwHVFR2S1rnWvWgeXzDye+Rd6aojB3kmTUjPOjMOhRL9jT8JkFFITwkh3edFlPtrFijqItw0klOpJhAIVD1h7JTehSlxwnOjy/3HEfzK7Vq9aRJdKpY7+Klu48Puravs1Mdi+DVdfZyA5wHqv4avA8KPQr+WqPPvwLiSzrzn0gH0LInpZQ16dRTCSdNYjc0fKIgpAOD/zJ20b17p3C+SJmQt9kYPdr0knTPyFVW4ktS4F7ej6i9JQHXl6MA95tM61BBcAd289FrN1MS8HsbOrCAuFEfE1Uiy+iuOvwQk/edFXzYvfZ06s6PO2P/Ky+WdIVA7ltuAReEMvCYp1XRvWM2NBzFPJ5uaBOrI48QADr/eLsAPpJmgoTdaAEO8FsN+t7WbqUuiZsUs1AIz9s4YTMJwN9p7YZLMOhRWUAGMYCw7D2ymr5hgYLyJHr8OwFsQOn9wspSbBohOKOPkgKQcFJb979+ef7xKWpZ7SfKEBt7JRD+RMio4deR+2Tq8lGo0RDF0/Xdzitop48HQmWio9/gENl64SBDXrW7WMlm2ptMYfQagglS8nedfJ3axWO7Qv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 19:57, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> =EF=BB=BFCommit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VM=
EMMAP")
> disabled HVO on s390 because the HVO code performed direct valid-to-valid
> kernel page table updates via plain stores, violating s390 architecture
> rules.
>=20
> Now that generic HVO provides vmemmap_update_pte() and
> vmemmap_update_pmd(), implement them using the existing
> ptep_replace_kernel() and pmdp_replace_kernel() helpers.
>=20
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks=

