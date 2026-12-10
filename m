Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FDC4606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PMH/KrPO
Received: by kanga.kvack.org (Postfix)
	id B73966B0792; Thu, 10 Dec 2026 06:33:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4AEF6B0793; Thu, 10 Dec 2026 06:33:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A880F6B0794; Thu, 10 Dec 2026 06:33:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 86D316B0792
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:33:39 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0975C14067C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:33:39 +0000 (UTC)
X-FDA: 85527863358.13.4C2AEE6
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	by imf27.hostedemail.com (Postfix) with ESMTP id BD1A240006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:33:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="PMH/KrPO";
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.124 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902417;
	b=PyTAqysCyQ8lR3XkQS1wF5m9AQF7E5qL0NsAKoKXTew/qU49N3ddtKI9K1lj2ddMzRIhE3
	Y7SGm99mWcINtWdaY5HU3ZTs9z2e93gY06EbwhYnNAAJBJzbksjJnqVxlIEobAiVK3f4pM
	4O1BgVS4SGwnMgePFLaXBlZI4B6xzys=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=10yjlOeQKYb2T/88GmJ0Qr7pAtMOFSrGiWUgI5A2Ufg=;
	b=HGdHMobEgSnhadXcTwbr7N2gx9UIrVDKm2B/hLeNITvHneB/s7mjHimuuJO8PpkIUHyh+9
	HDckAHoPomlXn2eywIJi77DuotIRr33R+zf1jmXZwgCFUzUceDbbMrbu3Ztgc4SVadYETA
	f+vS7fCamiCqoni6sRA4PQyDZLoUeCg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="PMH/KrPO";
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.124 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ofKi4DqORpGZ5R5mxWUqBOvWj6P+gkLAuBpO9T2UTqM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796902415; v=1; x=1797507215;
 b=PMH/KrPO993fCc2fQbdiSY3VH2DbH2DC5fqVGyMsMnMYkgThNta0ypoDD5RN1phcnoGFd39o
 Pl2n3RwJEnsmRKUpFHG+GaKlVxevWPjKw6evXtWC+w0ZmRaCaMOw+CgxoGO2DZJsJBitFuZ49qo
 H+i+AIRTxEr+ZH6pfWl+lhBg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b9b9f884ad27ffb6;
	Thu, 10 Dec 2026 11:33:34 +0000
X-Mizu-Trace-ID: b9b9f884ad27ffb6
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <5wx1v9aj.ritesh.list@gmail.com>
Date: Thu, 10 Dec 2026 19:33:18 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>,
 Alison Schofield <alison.schofield@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
 <5wx1v9aj.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BD1A240006
X-Rspam-User:
X-Stat-Signature: 13m354awqi1by3mff81oa537jj86rugi
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796902416-709886
X-HE-Meta: U2FsdGVkX1+oZ9QeGxG/Ya21lkc6fI9FWaUlVD4ZxYxUeRodoIgntYwdoaARbgJ2o5XxGllVAeidGuKh5B89ndndJ26umPoN+CcIc4c8YZoqxbnTsnzukrqhXzbP/S8tg841p+es/loip7vDJ5Wv0AB1n88K664X98bUNO1wPZxDtMYKEZGTR4g2zLd2CT37JlbsWB3Ur/NbwdGTw21DQ3Bs16fpFiWUl4UaxbCn5CfnIUEzU8cj5LJwuvE9Q14QqS5Kv5UQz2Fnk4ozYlu6Kyv5L7wg0xDUjL/5dRovuXWfmPGTRcrb5myzzHnVcLraVhvJRXwLFIeU0Sg9XxINf/OlurtJal8fwujQrcqXhD1WP3VdB66OkPsS2o1u3WYTgwIzhGW+dIVYxYAhQmlTfviVUAycfyJpdLRvjiW7etjxnYuTga7WNZClQTIUI3ugILHC9wKClo3v9EwMPHAlhjU57Id5fCbdOuDXdR6oEAN8d9SzoZcDTfY0nycKxgI+BHQsV8VZFmmB4Tg2N3tyySf/VRjm1zOLmdE2d3oUy4tSorXpjgrAcjRXoOpfL+Uhuev+1zLi3R9hCnWYiyiy7iccO8N3AZ+vbcHSdrUfVUNQcbUmPDNFsADzwmEfKlY9d0GrUbR5v1YQFk67MVUbc0fevv60BeEEvYWwlFcHR08QUDy73jmqe4/yUzzRpMZH9j6zwTnhoAWbYIQfD12EIKr6MMCL/5LK5eZKDDm8T9YvPJlfB7sSLAL23ugeVDORZr1hQpG70TR1GCq5siaZHyI4ZM2cIfS271RG+hcbagaD1Jdemf+DrFWDCwx6xXG4+TsfkFmHJ5qJpBiTeVTcH2l9iO2FZmKymDthfm9JD29mPx4shNDYlvp7Y5idFN0YHktQvJlWCWR2JrjkCJmkWogI5Ihhqn6A8mU6iUzRDRddZyakUqmTnQktkH1QU/ZCOXfrkWpqz8GELSzwEUi
 mi2lqdRm
 I5swSQZoIe6avxvAROAIYkJj0k8AiBcvqPAR6TU4RXkkqwUr4cTFsrmSuw3oxcVOWl/6JAOkhtBcPjK29P6fgFkP+1DfWwXtLBJdmYvqQRisMQGAry7XxjCNLYWGnnh7/XJSdp03OAYMp6SRQf2YEtN7QWJlreWBofxzL9N7F2wOo2g0MzsHFSSe5K7L3UEw4ZfaL+HSuJYrSSlZOYZfAgvSOqPnc5gls6vW6ZjbMyknctqCxwvIEE50xEwszaDtJzArdODk38xHzkpPuwKQkHuHRa6VxxN55NwwP4VUoAi8gLoF+a4BmTurTGfV0y+yjNcR0FTZxo3iweVS8ARX6xLosq2bgDV3ZRa5rhncNWqHO8aoXavyZMtU1O0E1cdKPdu1k4VsYyV5CUE/3aCK4J3NVSaVoxDIzzWlJvMNa55Z6KkKBYkrAo97nZJ8BJ+QF0MmLhXSKJeWzZnhNcFdAkqwApJ4CAUO/GqVMr9ZYn5QXuaNN7vKUSqZHPPX53/bog+ryuDodWFolIYIdkdeRKwIPB4RopGSwiLK4m3vUt0cl5MJ8Twy7BMQOQ4L+w1ptCgKTi+o6EXZpubEQAiTFVXGs6RjQBlUKBGBeaQEEGYeXnRT5XEK0LTpuBeXU6msME6oZWOwi7UWNE8BE3o7sqVuUpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 16:17, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Andrew Morton <akpm@linux-foundation.org> writes:
>=20
>> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>>=20
>>> PowerPC radix currently uses a private HVO vmemmap population path =
because
>>> the generic path lacks several properties it requires. This =
duplicates the
>>> generic sparse-vmemmap page-table walk even though the HVO layout =
itself
>>> does not require architecture-specific handling.
>>>=20
>>> First, PowerPC uses the regular page-table allocators for runtime =
vmemmap
>>> tables, while the generic path uses vmemmap_alloc_block() for =
intermediate
>>> tables, bypassing the normal page-table constructor and destructor
>>> lifecycle.
>>>=20
>>> Second, with 64 KiB base pages, multiple sparsemem sections can =
share one
>>> vmemmap PTE. The generic HVO path rejects an existing PTE even when =
it maps
>>> the expected shared tail page.
>>>=20
>>> Third, a PMD-sized vmemmap mapping can also span multiple sections. =
An
>>> HVO-capable section can therefore encounter an ordinary mapping =
created
>>> for a neighboring section. The generic path rejects it instead of =
reusing
>>> it and disabling HVO for the current section.
>>>=20
>>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued =
one
>>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>>> generic path now calls flush_cache_vmap() after population, which is =
a
>>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>>>=20
>>> This series removes these restrictions. Patches 1 and 2 address the =
first
>>> issue, patch 3 the second, patch 4 the third, and patch 5 the =
fourth.
>>=20
>> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>>=20
>=20
> Hi Andrew,
>=20
> Last week I was on a week-long work trip and and have only now caught =
up
> on my review backlog. As you may know - I have worked with Muchun in =
the
> past on reviewing & testing the powerpc MM side of these changes.

Yeah, your reviewing & testing is really helpful.

>=20
> Please note that I do intend to go through this series to review and
> test it on our internal PowerPC systems.
> I hope we still have time for this?

Merging into the MM branch doesn't mean this is the final version; it's =
just
for testing. Feel free to run your tests, and if you run into any =
issues, I'll
push a new version to fix them.

Thanks,
Muchun

>=20
> Just a small request - for such large changes affecting powerpc MM,
> please feel free to nudge us (/me), in case if I have missed it. =
Although
> IIUC, a series landing in mm-unstable itself is a signal. But feel =
free
> to correct me about how the patches move through various MM trees, if =
I
> am mistaken here.
>=20
> Thanks a lot for your help!
>=20
> -ritesh



