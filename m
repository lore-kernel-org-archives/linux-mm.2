Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EED88606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTRc/5eL
Received: by kanga.kvack.org (Postfix)
	id 2300F6B063B; Wed,  2 Dec 2026 09:22:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E0166B063C; Wed,  2 Dec 2026 09:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F65A6B063D; Wed,  2 Dec 2026 09:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EA8F86B063B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:02 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 039F31201AF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:22:01 +0000 (UTC)
X-FDA: 85499257284.06.1D6B94F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6174440003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:22:00 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TTRc/5eL";
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221320;
	b=46uYBYgss+Czr0KFSnwcCNdkz+IqXAcl921czaDcj1KROjUOArKCkOZ29h9LfKW13cO66p
	hcAHmI4qf1RcSQ82zafsBK1UN2zgYUZHFsjpYH6LQtPLx/5X6fVM2xKjiDt2EHhkSjmOre
	ENqni0qnRrRNw3cGwY5Bo/zcGGTgnkQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221320;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E7bfMJLwUfptwnwhSHEOREfRGkG/qNFj7O4w93dv5Vg=;
	b=n0p53U+6WQvODwJVe3wqfd1bchj8atRWhZr+6GqNO/dkE6nS8fZXYZEDz5clIkebzcusW8
	DzMxDXGaevzcE0IZSFY5SCoM0acqZuRlMYXRrlEwm3P/Uu93spJ3V9JOXQR40KQ6pwUpSc
	VgJX9ewLzCafCtEaRckvQeLZM6usFUw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TTRc/5eL";
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79DCF40BBF;
	Wed,  2 Dec 2026 14:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7EF1F00896;
	Wed,  2 Dec 2026 14:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221319;
	bh=E7bfMJLwUfptwnwhSHEOREfRGkG/qNFj7O4w93dv5Vg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TTRc/5eLom2Y/7EGjDJvY+ypnoWSEa3pz83WJkIrnbnxE1DYV90+p77LfIYEbM5mo
	 wMaIjiMxkfcLfqhswUJO4LRpMRev0Tl/sw4TmsJVY7sqcOjYlQKJZJuMHaelVagSSy
	 gPpyYmmQ6Ka0RJKZmO6ObdhL3LCH0OSWIJJFRTWtU3jY3fiA/tK5TtP+N9h5w9TIAt
	 kEIDfVDvN0t1LIIdElfj16TcyJTJNiSbu7L8vPEjcnebK6AstDELPOmPBDqHsSzNuB
	 MKzQvSRwbHYwrT6GtNuf9yxMWnuWz7f/0jEwxIVgMcapfv0sG6yi333DoiX2mMI+uz
	 oVLA9C68/PSSQ==
Date: Wed, 2 Dec 2026 14:21:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Eric Curtin <eric.curtin@docker.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Greg Marsden <greg.marsden@oracle.com>, 
	Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Brugger <mbrugger@suse.com>, Miroslav Benes <mbenes@suse.cz>, Will Deacon <will@kernel.org>, 
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Guo Ren <guoren@kernel.org>, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/43] Boot-time page size selection for arm64
 (core)
Message-ID: <axApRCAN3QUHmEUA@gremlin>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <aw6dC1gQL9qK9LDK@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw6dC1gQL9qK9LDK@gremlin>
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6174440003
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6thcyem9m4ei7hbtd4wynu9sg7yjafau
X-HE-Tag: 1796221320-659609
X-HE-Meta: U2FsdGVkX18cJ5lFbIKs/haZn0dl4rrlnzILVjTh9Ma0KWBzGfmcE+q8xOAvLcp3lWOD7fTmAJUDHrWVudzFnzNJrjx+SlS0Aw0llkn0KR89NrCRlMxatCHmdHKufWP7HRpDGuN/nI50bSdPJ4YGXo+dIFk4X4gAsYBT340aOqWG1KhBxQnqGGzFHpEuhErzOC+LJDa8UmjooxJ4WZjJF508xs4bAJ2B7Blllf2GBzfPznr+6tB2lTendYV/92QTYw5TPlPBcQRkWyBr8jh8FHlDeJtUKiOlhSKckoowiMtwDgUjaD8xqxAJc4aLHk9QMe3JziVuFBBMRSWf9HoXRAJ0WtU3EwymuvxFKchrXdZKDQ1VwR2dRvE3cWJzN0U5CWLFxFFEsgAJsJo07/HF6UWZzvf3eMDVrKvXxPHm3GErxJNJN+pqows3Y9wgWSD69xH653VOVxeSHmUTUGQ0SSeKna9sdUBl1QSTJ06nTlTKH1xWGWOvjg+OpQbhbRErWFujUF4fI0/Tp8hV+q0Rkkl6z4c5Qa6Qi3/nt763F253nXPwypQwdqqvw/qCBfqXZ8TwvII0W0Q7Dkrb3m7yPCFBp/ME0DC9ayuE6EEIvi1xgANmOjEra/jSypEXE/6MRXNZFD9A0CAiD9WrVUj6p9J6Dmp5/joSlK5ARZoxZ8YzGdSH/y/T+NzzB+/0teFLOKCiZkcdQuDLwhFI1Wi1IyVgURhkANSuf6a/jk/YsrxOCPDHM1sqWtfaHLp8AmFb0CNc1h4aLhctnDyLoqQwa7tWDNHa6CG9ZF1ADOgJK4OwU5P2AHktnMKNhd7NfQCp/ic2zOyjmojFw2Bj++G7gOS0QSyFNVvd4x562Q4sGy4MCA1uUHPzAE+teZzCHOlX5iJpNI0Wgn244P8urRgQZFrdwfHLIr4ZjsdOBDTycKS8qR9o/XMyXhcmlzF8/l608z3HPYQb0WZohYDsNBw
 SaAUUXgq
 towdtJr3lrb7H4Sjat1Q/TovFTVA/aQtRn50USt3imaFXnSshFy577VHyB2W6OJJZKJ1ycNRMwbHfWquXCZthTR1Kz66Ap8A8lT17QkVhczeTH0d8HWzNoqvJbzI9JAju+g65YQ6/bR57UIFJESm7v0gvuaZCBgGQpuEOC563jPKnZZKQyagFXR3lfQuhhfsGD0uVbgoJUwLaCQUJn74PCBmJ5cp7wBz5rwIIdz3IDpD7VRU52CZ4m7lmPEYopz4mdBcv5r71Op4mfEX9STeo6V3bY9/tewR4Ebp/EILIG5oiopQnl6QrvGYirCv8x/ls2IMtpQbCbas8w1kQuwJkaQmwJfYeEtpUHlDoC2GMKd/DttGlz3MPTU+70hcUAnbjW4IBdQCdOYxGMXkqyFbHjbW+P57M8DT+8NREBPyjqsi13QZisc95BTmeAQ9FPX35+WCE7wez+RtU5pfVoMdMse+xrtRSJ3T+MTmt+Et6jVK8SPqEVa2c/MlrBXUQLcZ5j+mgdBcBedbCF2AULAdbABFUPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FYI Andrew, David:

For the whole series, or any resends of the same stuff from this person:

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo

