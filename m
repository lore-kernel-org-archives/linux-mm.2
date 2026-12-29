Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5FF6606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzIMNqSF
Received: by kanga.kvack.org (Postfix)
	id 58C566B05B6; Tue, 29 Dec 2026 10:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53DA46B05B7; Tue, 29 Dec 2026 10:59:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 404FF6B05B8; Tue, 29 Dec 2026 10:59:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 185D26B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:59:17 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 966981C4246
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:59:16 +0000 (UTC)
X-FDA: 85597479912.24.FF37370
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id E6A7820006
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:59:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kzIMNqSF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798559955;
	b=IaT+KCAkWj9j0RXOJot1Q8YoaHpJ7lAahMjok7OG42kRgaYgpEy05Pss0zdTygKQkLmpMJ
	RNB13XeaLwiK3NmA7MoGa2QeUvtflrdu786rU5f7q4uSxei7sXWwXyudWjKfvCiPdv9hL+
	urbB9vKK7H8xxItEvadraOLmEJR2Wpg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798559955;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K+gkVikgk+NjAqrDN8R2Lem2gbjD3znSqCp4XTBi8k4=;
	b=FzYuBPxh3Yii0UfHSilfRpFetJ6PFNoQ+16sixMNwPnFiV/R3p1cMzjOkxIDRQNJXEzpwm
	GUlhir495jQ/XCfInp5TwEmREF/kNgmdpneAxWxYWufonMZuRuouTwUeNHMahpDP3OntZ2
	kgrJRmSnISz0j3xZJqQ42ymEGvp7H9U=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kzIMNqSF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEBD044297;
	Tue, 29 Dec 2026 15:59:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2461F000D9;
	Tue, 29 Dec 2026 15:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559953;
	bh=K+gkVikgk+NjAqrDN8R2Lem2gbjD3znSqCp4XTBi8k4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kzIMNqSFBTcoMWDkbCbTSdE9c2vqTJw2+Sxdgf2Z+lY+JRVL33slMfstSyH34xLrF
	 D489pXsTXO0TFUADsoZ3zQ0eykcJcnZvsntYziLg9je0WvkjRVCgFosTZ2w/15YsGF
	 EZCyO8ZsQxJfilw5nF5sbcQIhWVBT9OrFS2LCHFRg1964lxL4pOaaFcaRcUG5b95/N
	 E3x/VUVmCd0KSAXGUnW/DvjewSGNiEleCDCIZ9yapclnYjw79qGA0JUWUNZVL7afbh
	 j/RIwAgFUqpL8cPynsWZu031Hir41clVqtL+/T2WN055D0gx93w4PyPoZ3t6NAao+t
	 nG3aTD+wGOUuQ==
Date: Tue, 29 Dec 2026 15:59:11 +0000
From: Harry Yoo <harry@kernel.org>
To: Kalesh Singh <kaleshsingh@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, 
	Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, 
	android-kernel-team@google.com, Willy Huang <willyhuang@google.com>, 
	Martin Liu <liumartin@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <azPFlPIhgugZa8jH@kernel.org>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
 <2026122213-energy-unlovable-adf6@gregkh>
 <CAC_TJve+KiWeu7XeXM95ww9f-vnXeyeCJPU7E0EmD0o7JCckHQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAC_TJve+KiWeu7XeXM95ww9f-vnXeyeCJPU7E0EmD0o7JCckHQ@mail.gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E6A7820006
X-Stat-Signature: xsfqymcb1pcmgagneuqk3fwhkd97uuyc
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798559954-933832
X-HE-Meta: U2FsdGVkX1+qdmn/lbbmf5GuYqWYP7IjX7l2s3Y0p611RfhD9fxYAjIZOeVaUiw6SKAnck7X/C5FNFLR4Gk/6GwBMeM2b5zVyNx9jxSfsPNXP/6sjnBDBp9HbIURrPoXWGoXJgTJzI2AgNCk3mOX9fHJULuvaLjFbmw1ANyqlU45AAoJc+rVF5urKWJhjrUEkS6Fk5GUxnET+87yZE6i9b+w4BAYdGhSyq6Kg1D5rkwaavYuZmWvzCqNKL9HOKkgEIHXN1zImU5Y28mD6OdQW2BRCmtnI9sYU4KFmEX/t9171NDFGEe6uQevYnUuhc4ASxHVhdff2sQ/iyUffhLZgc8H2DbgdPjaaq+ozLhNRU+TMvvre4A5Sq2+2ahqf01+GxcdnCEAHnMh8MPV18WGlkXgOdryjIfauC8+eEf1hYk1vEFtZzL6sOA8xlNEE8owpaHOCiI99C4FqB0cXIY3ScQPkVCTLssPvsLEuisvyDX8hzZ2Vv/0Csm/W0/qf9FLMlIiywzzHASrhUiOoozwUzhUQpbriXpTHmIGIrruikect0f5xE8M8CPY/GfCxVZTWJ2Tr0+RhlcQ/Fjw9PuDneik84wfTpeV6sgLuGyJ9Mzrw8Q++CsP9YNViyS87R9EKnISbcDIxcXND4+Z6ujLrgvsBDO4ueVmgUxUZKZ/DBl1MqaTAf42hgEzxFFrv872r7bAzaDaOhqp57p+IdAjmGRBikSz6bIb8RCbEewzfA6DTIhpNBukztVI5omDNJgMB2IX42zOEDGH45h4J5kYovQgQKq7eW8QTJHGsM4G2umwqLluIhjO8zOL4E/YsEUlirc4zPkawD5oPFvA5u2zoI1pFjbmOFdoPmc67ijU/nEE7Fek6+bA6xprPsMAD12sOeHyoSUet5cOB2xV2ESMM8BBo5aaQUpjvN63Et7tMBZowGmtBjBdEKFhw0nro1lnqaZpLqJxJW3t9bvDLEu
 az3mNzxa
 xnLAIBMnCIjgcPNNycW21KQRaPnUDSY0P8JzjNQtSEjS4WIJtOnEom6VqTUr3y4/JG3Wao84RCCoOyHsHOVyMC/+1UM0Y6Ufs+6rYJF5ZNR+HINPR6s0sNyAp5DqJ38Jyo/po2tJkiDohVC9yludLV/bjcK8L5CBDBCif/2BYyr+LzuV1/6AFMJVRX2+rZvrGWbT/NRHIAlCz3Wrl55Ycqv29iH3Ly99RPzqf0e3j130Syoy49+D8RGe8FHRKt27WJnuZqz+fYsznEKiUsYvX+aKo2wqxw5kvJUKvSied2ByC+fS904hhNfF8xQnonJJ24zYu5frXneHy3W0hhT+o/cn7eojHE+6S+YdyOtd9kCKVpjRwbTOa9wUso2LWUfG5hez+oBv+JIiXNVljCOyDB/GQ6+imUpwu/fLnz+vtbs2Gor/dJAEEWdPHFHnyk734ZdImhfjUSvcgJw9nlOJTTpVhNiLhPL1Jk2XrcDObXZnTdERwUcHB6k3zfJoIgFa7vHUqqk5t+v7DzD3jckWmdZ6IoEDwxY83xc1mMb4yLtcAD/3q8EtHoMBwBwMOHnCxX1/B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 07:21:13PM +0000, Kalesh Singh wrote:
> On Tue, Dec 22, 2026 at 6:13 PM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> > > [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
> > >   usage from allocation paths") removed this code in v7.0 and cannot be
> > >   backported on its own. ]
> >
> > Why can't the whole series be backported?  Why this one-off?  It will
> > cause problems in the future for other fixes and backports as well, so
> > we almost never want to do this.
> 
> Hi Greg,
> 
> Thanks for the quick look.
> 
> 17c38c88294d is part of a 19-patch series [1] that replaces SLUB's
> per-cpu slabs with sheaves, and it depends on sheaves support added in
> v6.18. Backporting the entire series to the LTS trees seems riskier
> than this small fix.

Agreed. Sheaves fixed it accidentally by replacing the existing
implementation but it is too intrusive to backport and would cause more
headache.

> The fix stays inside get_freepointer_safe(). Mainline no longer has
> that function or the cpu slab code around it, so backports into this
> area already need manual work, and I don't think this change makes
> that any harder.

Uh, unmapping the linear map appears to be way more common than enabling
debug_pagealloc.

I hope we don't have to introduce additional overhead in the SLUB
fastpath tho... Hmm.

-- 
Cheers,
Harry / Hyeonggon

