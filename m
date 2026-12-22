Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A334E606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:37:58 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 16F026B05B0; Tue, 22 Dec 2026 03:37:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11F726B05B1; Tue, 22 Dec 2026 03:37:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0063D6B05B2; Tue, 22 Dec 2026 03:37:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D40CD6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:37:56 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5492F1A0246
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:37:56 +0000 (UTC)
X-FDA: 85570966152.14.6331474
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf30.hostedemail.com (Postfix) with ESMTP id A493B80004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:37:54 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797928674;
	b=qLZBcSvAfACNoftzIn/B5lF0RtjcM3iBo2OZWPlNHDec0hw0v3+IRv/Dhn8MZ8SgUn4Kna
	tYGn/pJjO1Q3ojBueEJRhIfax2fzhgfDsDM0ILjmYJer4pBu5DNrh6hefTVM1J4CBan/+z
	JGfpdElXghVJsqe2Pa9Xx/TrESi3FOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797928674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Pitslu6TfdEcaJvzs49qTRCdbrz1B4EFaRLXFEHOnnc=;
	b=LQoyr/vCNA7viW6K/9Ep3KWP0Ukn9X4fLt/T0rx2Oz1GpE7OH1pzFhIyE20nM2KI8VrOAN
	z56kDExsVgLpqL/ghOtaZSmM7WEOTi8vGDCSLjaTDhql0ZbhnkjONVm0Gpnv8n3feygW1E
	LlbzWFUt+y/LMrwESjVcfgKNVkAyq5w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3236868D4E; Tue, 22 Dec 2026 09:37:49 +0100 (CET)
Date: Tue, 22 Dec 2026 09:37:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, willy@infradead.org, jack@suse.cz,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: what is the correct hugepage dependency for large pagecache
 folios
Message-ID: <20261222083748.GA13420@lst.de>
References: <20261125084300.GA23551@lst.de> <2c19a3d5-ffcf-4ee4-bef3-f6a965442286@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2c19a3d5-ffcf-4ee4-bef3-f6a965442286@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Stat-Signature: 6yh8pfqinabsdtieumgiohr53nosqigr
X-Rspam-User:
X-Rspamd-Queue-Id: A493B80004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797928674-435142
X-HE-Meta: U2FsdGVkX188W3Z5dboKW5KF5o97eY22hWYQAeEWzxkI0p13p0PCJJfSrL/5TnP7xuqkQc5nVCotHV8QjKKzCBq/SOZuBNPiO++Ic9RqD2NPJeFxOtQ0dbqT5jGfclUq2Cv2Rv31E+jAO/NtFxL3i8sVZ+t+xMmHhtLT+vexie98mt7EsqJTZdtmYhNBXGWh4EGsHa0pAblBtH8r9I5oBpxKkzHVRfC+sA27KLy78iv3aENAm5I/qZb9KbXNBfsl+cwNlxI/xm4zkgCQfGhb9fRzWkDunslhfyDfil2fkEklM2GIJn8gQY6qGjQtTtfq56XLvFxQwkSLU7XgQI/6Lel7vklIsiBXlMOB58O5JhR/Zy3z6F9NiPM0n2BkyGgepfc0Ktcq1Lcfh2h6fJIEtpKARZr0ooRX1B99nN+b/4e339Vh5V8e4RpkzC8TnJWa0R/JzjhJ42D2ydLwDSBkgLEPKaghljPohE4cr6qW+sUQuio1PXh0pLXVM3yzuD8DU903EsLSsbFJ925xYw32CfdfoAdNQeFzU2JVEG8geSxWniR7ND2f3Zgfe0/6/aLs1ECm4PCelj6YBLBxT2k84CfCepJGpeUuRDFbyHxFgnt/Db1pIjeZnOHDEgUj7cPrgELxszYqVs0qG+H3iJ6B+8uwxZQhzZpkCf3aMkq2h6a6JQMK/fNd0W4zpE6PH7x5TmhbIpgQXbg6T3H7ZaIhoa5mBZmr+JvYWRp3DUYd6/hupJ6rtl34m9k66X/bTrFvHLnPRHq1dD0nMIDGlSGCtV167uBxV7pyNZIdbebIhtFCqizwMEuQFO0SNqh7r8VDSGG4Pmd2eA1HokiiA/OVoeBy7vlpgtp1dJF5FOmDphBr8m/M0oCZt6oCYaex/j/zgQtLvGUKvBbrOnotOSjvVLvFpS9yBOr0Oz8wqLlMedPtQP6kjHbhHq/UNE9EOOrC++/PBEA5gUHzAceOuBU
 Ues3BL8j
 bEPqdihcgaF9CLEGgLiDPlchnvH7OIhfEIFul5ItpJUq3Zxr8ClM/fDscIlTfHgZYToPeuiTI5H/pVxm1Vph12Nf8YSlf7y+OlHx7p3H3DIy+jmPSGnBx/AvyhZopVVAoXNZDR269t8ICoa5SSRhppFqF+J0Kt6Y+2CR7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:54:34AM +0100, David Hildenbrand (Arm) wrote:
> >  1) should mapping_max_folio_size_supported check has_transparent_hugepage
> >     instead of CONFIG_TRANSPARENT_HUGEPAGE, or do all the required bits
> >     for large folios in the page work fine even if there is no hardware
> >     support for PMD-level or other mappings?
> 
> There is ongoing work to decouple "hw can map a PMD" from "supports large
> folios" in a better+cleaner way:
> 
> https://lore.kernel.org/r/cover.1789695931.git.luizcap@redhat.com
> 
> >  2) should huge_zero_init aim to allocate a large zero folio even
> >     when has_transparent_hugepage returns true so that file systems
> >     can assume to have a file system-block sized zero folio?
> 
> We could do that. Does it really help to simplify things?

Yes.  Right now code either has to loop over smaller ones.  The current
intree code can do that, although it adds annoying extra code.  The
xraid code under development can't as it doesn't have extra bio
segements, so for now we had to switch to a separate local zero folio
instead to cater for this case and the above
mapping_max_folio_size_supported one.

> >  3) should we fail to boot if the allocation in huge_zero_init
> >     fails?
> 
> I mean, can we even hit that on any reasonable system? IMHO we can also just
> give up and panic.

I'm all for that.  Only helps once the other issues are sorted.


