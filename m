Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8A44606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Rs1/+f
Received: by kanga.kvack.org (Postfix)
	id 045BF6B05B3; Tue,  8 Dec 2026 11:38:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F39416B05B4; Tue,  8 Dec 2026 11:38:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4F866B05B5; Tue,  8 Dec 2026 11:38:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C1F516B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:38:48 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 43731140157
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:38:48 +0000 (UTC)
X-FDA: 85521374736.30.1ADF498
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 93EC014000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:38:46 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="D7Rs1/+f";
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796747926;
	b=2eTMZ1H1NxzS44LjRtQ8f3QHedZ8dreoIUwa5cJGfI5la6jG+ozAci+GUM2Rmh+13tS1wX
	/6fxqzGoN5ch+eZtcIA4eRlpazq08U4cyBjf8Ts0gZCh6nehrUKBj8fX3sjqXUrX+J5ysD
	bmbz+TwqMWaFyHEMzfOgn94Fr/sMJXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796747926;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	b=iS6XAlKRqbgu/QLQZ1MPsm84CyKsxNYXHnCBBFMutv8NBnsPSJx6f5Cs5qVT/3UCEehDCu
	zKhhJApq1a2NAaLba/mtUcgs+4w81t1dbQR1Iak0N/jYltDyH6qfBAHyO8PE1pZ7FmLqf3
	P02qXoEctwWrjIv1trjYEcetbeadL9Q=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="D7Rs1/+f";
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B978340C40;
	Tue,  8 Dec 2026 16:38:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327301F00A10;
	Tue,  8 Dec 2026 16:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747925;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7Rs1/+f670T5v1mDUJ1DibkJXj8lk3AdYOjeMd00TrHF/q1c89W4CiLv559srAPi
	 RjbQXZE1bqbpa5F1DJx+orCIEpDVgBiJN07JL+R8AfS33wzdkimb9bbXc1YvPmI7cp
	 KaqlbsVkK1A5pP+JZuh0Urqq748qlNuGS9ajJFx1dCvT86r+1Jj5OSqlQGu0CShsyv
	 Ihyt04a81A7BA+wvQ+F5fhw41jtLNdTkRQ/J/cfHKKlm7NM4QVxiCVOzXg3LjRXZMF
	 AY8J6xvf7jQyoz/uG2eDzJO/7VCwOInZnakJPEbkx8SWZ96/WVsaFkuHpF6ejVV5uW
	 3t2LmEf1jMgIg==
Date: Tue, 8 Dec 2026 18:38:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Rik van Riel <riel@surriel.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 09/54] x86/mm/pat: separate CPA request flags from
 internal state
Message-ID: <axgyiR2L3NJMBd_K@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-9-723f1e33c3d8@kernel.org>
 <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
X-Stat-Signature: rgj8qxnd9qtqu9pmrgu5de9rninboqsi
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 93EC014000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796747926-577350
X-HE-Meta: U2FsdGVkX19XwZVnfhtlrdZQ6CRWbMue1Zw2iYvz+HD+SqyeZmW8nLgXGz6zwIX56DoCAjkD6lT9UAz+wnm4PMtU0+mgZrLkHSrDsv5cXG3P+dORyR9q1zgCLWrC+eY3F7YZpsZ5Mpc0bSJxwwvKAmybkK9Rl3Ko3pf2qHaCHXkyp+ZUfA/bsRg9CekrDTyyW6zH/GwXtSpZ8OOru2pFSVxho27UHaRvyXhLGZ8F7rl4D1PCDrmpoc8pBFrPppa3+Ak7Ebl1B+8Zg6Bvfm+PZ1GMW4loREcTg3Eb2bo8UN9bIKGkSGcEkf+iihU+5nkKlwfhf0H3sDgLlrRoAjnO202aTvivOLfGVi5G8gHcqNa9Ld7TQqWo0mL+0zaROszCRplknM9tob8iNY0hqYCVNLCcqABDDQ0Lmy1M8ryVXVR4vLyu2jpp/hO509DMpK4JfSyabAPNXzpvlzO5KS8SF/P7guHiT/oSk6qdZcVuRc+IXXvcl6a7Nv0sGC9a5NVV3hvxYUb9GM/GnDDKnygO6q3Gyy86KXeiLEoGw/y4DRHeNTekLE2o2ZwnzZrVxcPdXv/qy+wiX9QF69prx51kpfdZFEnjaMdbR6xOb6WFTTSiWhY6dGGC6OrTLnk9Hm1nClnOTVridr+h48oBEH5e+DWG0enNvMWWuo7rfJOD5O6+e0clXSTILxvCNp/IH6jA2VeK3SjdnJrpEJZXozO68LPd1672kqGFqbaHHaxhqJQoRD7fgQPWIDauyOc+F/v/99EUrfdvNrLNSyyMOTRjqK/6AOC1XIyVTaqfMCjGA+nvpkCTE18ZrQayeqaS3e7/PFNGlQ3UCRfFkCW0N8yeKvznXdP49ylVbTx3Yhth3XmOFkTBfSrnEjwymheMdBlzDfMq+/POKiOqRkP4LaYJsg2vKlkGiJu92biUaWQ14KpjMhv8RQT12EoqSWHXVeCT2BOEVTnFpU9Ttd073Ar
 fYS0Mvbq
 F0uRJEMrzDm7IiVw9lQgCdoAprEcG5HR1YMFPFgKrkstpQ6tPAXgmDtLy35SxqHvY7BxbpCIy82EP/coI100KfgdcGRq91yvG4Pgvx2I+XHcW9q8AVkUv7YrlCLpxZShpvacakDo+CSooOrfJYMaNQ6lUG+XFeEr2/KGtJH1ZCiUMiGZ/4U0gI/OXQPzMiObi40DbprWbAaH7/5myCIC1TDez4gLgB8Wczybx2G/k6QFhRDNrj8x9k8EldZshB5HRKPKq/1oqRuTnCKZFlXL7NCFMpR4byW1ennnkcHebz6T0PrmHTOq6sM/wanlErnQI+t5L/O0B7hUsYu8sP0RIqbjARr6zL/IvsQIUCoyIk4lbtbtjjcPGDdUyLQdcfmRteGwZfxkYydmYwH8x2ABoPU0BB5prVWaXIZm+18/IsgLO0PJpruopcCaG4h5VnjA9Mt/rlTqWlePb7Hl8Cxh+XWSmKV6Gw97AS/DPjKor9AsnFlNa6H8bGNPc14YmoI/nBgP+YrsRr0msoKhztKm5temTpSUYE8p8zqexQ6/TXsF2y0FWi8rwcSmK1oCHp1xHU5nV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:21:53PM -0500, Rik van Riel wrote:
> On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> > struct cpa_data has a mixture of flags stored in the flags field and
> > in
> > several bitfields, such as .force_split and .force_flush_all.
> > 
> > The use of plain flags and bitfields for caller-requested behaviour
> > and
> > internal state management is inconsistent: .force_split is a caller
> > request, while the other bitfields are managed internally by CPA
> > functions.
> > 
> > The same is true for CPA_ flags: CPA_FLUSHTLB is set internally when
> > a TLB
> > flush is required, while the other flags express the desired
> > behaviour.
> > 
> > Keep caller requests in cpa_data.flags and move internal bookkeeping
> > to
> > cpa_data.state. Replace the bitfields with CPA_ flags.
> > 
> They could probably be a smaller data type and get

I keep the two unsigned ints :)

> packed into the same unsigned long, but for cpa_data

I kept two members so that request and state bits would be separate without
the need for accessors.

> it really doesn't matter, so ...
> 
> > No functional change intended.
> > 
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > 
> Reviewed-by: Rik van Riel <riel@surriel.com>

Thanks!

-- 
Sincerely yours,
Mike.

