Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 226BA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtZDJxTU
Received: by kanga.kvack.org (Postfix)
	id 0378B6B07EB; Thu, 10 Dec 2026 07:16:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00E506B07ED; Thu, 10 Dec 2026 07:16:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E66FA6B07EE; Thu, 10 Dec 2026 07:16:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BA09F6B07EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:16:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 583891C3D19
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:16:19 +0000 (UTC)
X-FDA: 85527970878.07.77327A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7EE1A140009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:16:17 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RtZDJxTU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904977;
	b=hNKW7j7tWKBoWkHK7G2WdoUt0B+K6Yb/oEuunDOAc+gfygvd150DiKMZnshXxd978M9Byw
	tomFyFHyR6ts9eXXVnaidyGjLtugWzjVWTNHyWMroa1AXAGHhEBlm1h+em+1w20x0v9Qa+
	YbHTAiciRfdabnpVlqBQWxwmgvvxPE0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j3yCll8H/SUphetHASM6qjMqNat/qD5suyCxT9GWOmw=;
	b=uhDoptp0OJchwswppS/teS/1mmrj03F3Q8g881ax4WjRjWBisgDl0NcBGEUbUmQiaTaNSz
	NWjoKBqXgBaZyZBo0gttgra074WbOWs0rHfd79vFZiDfsXFwVWXRCQn54o2HEE8gRX7yiK
	ltAFCEFpg5Vk5fUc31UPHw2jNx9/sDE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RtZDJxTU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E419414B4;
	Thu, 10 Dec 2026 12:16:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296C01F0092B;
	Thu, 10 Dec 2026 12:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904976;
	bh=j3yCll8H/SUphetHASM6qjMqNat/qD5suyCxT9GWOmw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RtZDJxTUzApJF+HLvUWbj+WZ7lk6bIKOqTjJQq8sCGbSXjk1OgOgEIlvvDqvaCorO
	 4rS/nfF7Z1l8lgV3ZgrysU+UKu4SUbV7okWDPcltKuYeP84bJYgSmWuJ22TnMMgspo
	 qRP/8i0xku6KT5Dg/hJtP9xTcdcA60U9ahzUaq85eZ4Nn8WVv1WApyf0AJGammk6E+
	 qU4Bu2JGHq3iLA4KtjSOq0Mztm1r624oCZBB0sfbFBu9z8b3uaf6yBsSEvU3ej94hg
	 eHE0khBcwKlGumE2lqOAtPjhALhKBfwDxsjLQpAqy8ns8rcEUKTP79IRyBWkM+wMPf
	 C7V4U+0LYBxsg==
Message-ID: <1240f0cd-26f8-4547-8e9d-b8f960d616a1@kernel.org>
Date: Thu, 10 Dec 2026 13:15:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/10] Re-enable discarding lazyfree PMD THPs and
 transient none PMD fixes
To: Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Balbir Singh <balbirs@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Andrew Donnellan <andrew+kernel@donnellan.id.au>,
 Rohan McLure <rmclure@linux.ibm.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, Jisheng Zhang <jszhang@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Zong Li <zong.li@sifive.com>, Deepak Gupta <debug@rivosinc.com>,
 Palmer Dabbelt <palmer@rivosinc.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, linux-riscv@lists.infradead.org,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 loongarch@lists.linux.dev, Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, sparclinux@vger.kernel.org,
 Andrea Arcangeli <aarcange@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, Jason Gunthorpe <jgg@ziepe.ca>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: phpzs6euzd5aibep917rur7e8cy4ofbf
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7EE1A140009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796904977-681907
X-HE-Meta: U2FsdGVkX18WMyP/om4yQoBXKoHfugzhouGdkmbQdJxkGrQtviwmDDQ7Ekf6K60Mz4r9yo1I322krV5kytHWpbRT1nRFW9d+1Yxu1yu2/GqvQzETORTy6VQkopD06sgip6MJlNzz0xBCCcj/SIv2taCzLYXlo9ZehDWgaaZ/sahfqWYVxLrI08lLGicYUF4vMktqByz7aYSJh73aTo3vmTGhtop4mv6vRnRt3oiM4RmL326ZDMmQtWWLF3FYqIDHa9zb2Q3xWcj6W8PunMFR+2LGOKX9ABGcDlvBiXbTjAt7Wf0SlhtpsGcjpTd8u/xGSomaxmjMKGtTZKa0D4pi8dRyG1WnF0RP4TrWP+bY24ChC1v6RzeND2qpk/Ycr5l9pPjWJbKW1zourbS5XS7B3dBaCtMLPzJzhEvvoEJr3j7g32yaRaMnPJqsqnVMw2l2bQDctBTvXYI9Jc3ghwAU3Vzycy2CKMRH+Qwtf10QIt7MohHgfFswvoutcQc4pabXYospotq1SBBEtNkXRUykGGgSpbWXOoeciRAGMcyn7UU6qgSnCMwrVzuwdmrTnZ94UZH3xU9mzbJTM1chnsvuxiLRTtJMa2EqU90s1DAbaZd/Ijk9S3XV4k9fwOh0HmgNpkpdZyd03c1z6DzCNjKtkFqMHaqCIFKW2FgrpWR201xJerUypEqaWKzSE4WiNYxynLFoBTK7v6hvI78g0kkscN4MwDqfKMsPEGQ6zMPEGdd7VIqdk1wtxvt06OucUgnte6ibls2k9Q3ePt/4kI+JsAsUYvdUNxEqD+McT2E6Zq9plWY5uyIAibG1/iUjWuabmVBVwFvO2uZkJZVDemUwUdpsMLfPGnJ8jJeUT46wk06H4lNVtc4sEQR6uFOcblzQtFOAounIgVQUkHqPb8qLQ7HsCQ7Sx7s8B800q2ETKWw+jmIkBKt4xMOY93RoYYvEBJa1F0dRBTmaOGu4ksL
 r9fnz9ia
 FJlASO5/68zFKYhztpLCH+j2Hk/C85pgm8vZc6izKlzodNXwRLwFhylYUIhSS5u561aScBvwg/wSazyslpayhgbEdnzNO7zheUbNC7dNijo6pNHctSv8swul5Y8wJsc9GOPtowSyljL8i9ZylGYscsM2PPtavu/ayW3TTATTQuYcpvVsjUnWYce2slC34a4QvlbSIi+e4hs8QvVMw4xzn/AbLLnlyXeFZf29RZqsRlpMdN8XnHNghUA8J/5vSsHiSSi/9NJu5TIBKfHnGMKYrcJFSdNMLt7UyUE1FwLUBEkXFO86G6tOO/ky/9jq0qGir8nPuRRPd59Bca+OwBlr55CaYb322aHuI1P//jSJIhA96QOmXFZEl/6lLDmQuYGDKnRESBRrM8wJ/cXLuvEXKiWZKrUqkLLUQtwxmuj7FlAWTaHjBmJgKSGe653QkleJqylxYcKGm+IhH5abxTsKpoQ1jH3SxapSXYg74qmyvO/bwEnus7rfQlgAyxfQgh3makjdmag/DYKcAkQFI2Jgoyuxf02vTu0n+2YWEGeI1rLlLno6euhG/RDVd3gSosuM5aS96CDeofgHjM3XdeYiLNO6e2/yl+PpNHYyn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 22:38, Zi Yan wrote:
> Patch 1 can be picked up separately if more work is needed for the rest of
> the patches.

This is likely something for 7.6. Hopefully we get sufficient acks by then from
ach maintainers (looks promising).

-- 
Cheers,

David

