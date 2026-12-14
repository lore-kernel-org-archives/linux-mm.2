Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBB89606A322
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG+7ZWu5
Received: by kanga.kvack.org (Postfix)
	id C6B276B05B4; Mon, 14 Dec 2026 14:28:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3ED66B05B5; Mon, 14 Dec 2026 14:28:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B7C976B05B6; Mon, 14 Dec 2026 14:28:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 914FB6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:28:20 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 101EE1204C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:28:20 +0000 (UTC)
X-FDA: 85543574760.25.7ECBDC3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 21938A000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:28:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HG+7ZWu5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797276498;
	b=4MbaNitwpLr2qBzlO5o0fFehewrrFebjELdfFmF1buHvYgWoCNogE4o0PhEwoiXekNtvYt
	8NPLQ0untR9r8tWF/d0CC61SKkYoXLz4cnLNslrc9pGLrLvk3y80Muug896FhEX2sYoNyW
	76yXG2cHyX666ik7TFsj5fftx8c29DA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797276498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V3p1W1Jn+W64uVSwC5v9m+P7DYrWE8EsqivNp20HNWc=;
	b=au2VKQLtzHFYFuYCwuEPikBqsXi/VrhQSRcCMfJryIbu3QXs57TEaInWQ/mfznNRpwpnto
	RjuCCMEn/BXYheug56tjNC4frlLW2e47RgunTqonjX4dX/JBMoiuFhakTDrDAL8upVR0Ev
	IY66P+NIxBc8KOx8qrKJIc65Uv4R3TI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HG+7ZWu5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0005645403
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:28:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D5C1F01565
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276496;
	bh=V3p1W1Jn+W64uVSwC5v9m+P7DYrWE8EsqivNp20HNWc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HG+7ZWu5CyjY+tcr7I0KnKP37h9rcDDQ95vvUawlkwGQDbkp32KnyxHAxZX5QpXVa
	 rKpoNtjPiqjS5Eoq7epzApzDA34Q7Az0Lga4ooKh3n1AzRNfVwF5oGdXvfJB1hAJsK
	 CPvfouff26jSc7dsAEDtjE9BN7WI8Z8Kzq7asDUtLAqjUGmwl6MaDBzUr9i3b5pBln
	 GI+nPHjbBWdbE4c/VstMTAy5MSgGXSv0BfFPQNxKOEczQboirh3ZxF+aA0+xqBHRxe
	 i+mx1DgaJaI8JTrzBZyE+0zUecX673Kr/CyF8z2hgRBtZVlUDiQXQjQkjLZ8f0aGOG
	 Y0Cpby9Az2N5w==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94958650b09so358057885a.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:28:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6/2vriMNGAB5jyqMesbpugg9nF2jxNkkRxaTTg2V0DOveadoZwfG72etLZZkQlivkRc1M+oiDlA==@kvack.org
X-Gm-Message-State: APuU4Z/kLAPWrUPrKdtK9+p+uLuq091kdVmB0V6MfQSXNnd0piPhxkYv
	joTaZ+xkuurrHFHF3PMuH0ZX/oesTTKyi+EJEcE8IGD7UmUljk71UEVQEcsDq/0zeQxcJUB9Mwe
	9lFjoVuFehQtO1/F168x2RbRSD6KlAdQ=
X-Received: by 2002:a05:620a:370a:b0:94a:bafb:feb1 with SMTP id
 af79cd13be357-94afde4e8b2mr1467889685a.33.1797276496207; Mon, 14 Dec 2026
 11:28:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213084417.36803-1-baohua@kernel.org> <ayAJ3e56VoCZgsyY@quatroqueijos.cascardo.eti.br>
In-Reply-To: <ayAJ3e56VoCZgsyY@quatroqueijos.cascardo.eti.br>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 03:28:05 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yiGbVb_bSqkeZO-4ftAKnKw9KKgLCbMLU=hNy17SEf4w@mail.gmail.com>
X-Gm-Features: Aa3M54pm7YzR_yWYWi09jeeevsEePTXQI31URWHCRl2YGBNy2QKxu4BvQZUv0WQ
Message-ID: <CAGsJ_4yiGbVb_bSqkeZO-4ftAKnKw9KKgLCbMLU=hNy17SEf4w@mail.gmail.com>
Subject: Re: [PATCH] tools/mm/thp_swap_allocator_test: Also print swapin counters
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: akpm@linux-foundation.org, alexghiti@meta.com, david@kernel.org, 
	nphamcs@gmail.com, baoquan.he@linux.dev, chrisl@kernel.org, 
	kasong@tencent.com, kernel-dev@igalia.com, liam@infradead.org, 
	linux-mm@kvack.org, mhocko@suse.com, rppt@kernel.org, 
	hanchuanhua802@gmail.com, vbabka@kernel.org, youngjun.park@lge.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wgkwrg5zhricor9zgjn8uetmju3x9dzz
X-Rspamd-Queue-Id: 21938A000C
X-HE-Tag: 1797276498-314469
X-HE-Meta: U2FsdGVkX1/RNVMiXZGMmlSUTOpwt0KfLsEI1jkQqAFQhE5BSr3IQNtGk2U2YFY2e+hYUGfIqVPiAY9MszFSPHvghr1mBHabNMeSOcS7uJRLbmmACoLrW+IzbSJWegoHzTRy3ZSOvzg6Ayv0JX0S1TbQ1leCKmSkAtEjUV13jcmULJEXI+u8/MDR/19jNnFVedeeSaAgAOv48/a9hkySp1BJKUOuxngu74Vk8pVY5QViyRrtA4bc8XK86pJeFuc4DERwihUmMP8gPxnETH3oMc5O7URIGM3sojRv3HnBgH3KdQuhdYnFcCAIuPA6on+z5qSwCEY6Dg+A8W2ld19Cjzr02KIHGTrgZ8GwLzvBJKU1LBl7T8RGE2v74ASdXzNz9iVKkxDnrxbhbkaKmEvMbCw9hz6VxxEjpARjBfgOylwlMZ4fNFPdKWCYZ4BQJljnX69QFdh3X82ZCXwkmhEmaj16f4jzrfiQuLXNfJbxbFK5RE8vvbuvUCJ9klLrggpvHTJkZKzJQk9UTwTknrJQfkNreI5CIZ4lP3XHW7JBZ7ycd18kZgRMq8+jiUocbNTILAKZYZLP+EgYFbACqcK7Yc3BRY4vTNB4uU3tHguylJn6oAMLF1iTgEHUIU/KlT0FunpHVayWrU2M28bIXY04EUidTx7rZvEjGBXCuFB3LOqtWrA0wLLmPBrwrJdYqp+cvkmWaQsqpR3vjCnk7Oi27K2mjxitk9UyDGkk+Nb5ryxIyl0QpGLs/2oMeYBiPf0XmG5CNrNns49FxaDzR81TIxT/UeQa9EEeR0rLGi4H7yXyf5+6BMte7flMlBK5FDFDiUZ/H8CPfqVErLI3pKsTpw5lvXbCag9W3g4zm47L0zzdY67f2HrUJRof8uzA/EC3M2gDVQ303s8jEg23THfSKtTHPQNlZZhASjsDetyJuZtK0Wn+LUUxkkCOCD5lrtx5QsjQXmbP5lw5UsHAhZ0
 vF65Iq3x
 MbNEADqP4tTTfhTF1WUvJs8UwD3zrBnFGAwAY+mLcRnTL/L42QX/CP6FeDSmQuVDSHAYVNh4p0erVsDrNdyOudfpdLJJlO6tjcGFxa7T/h5rW+WBCoKslhMbi5/YOxpLKJQYV6MY7uzqSF2n4GLLj7M4/juNG8SeoIY63/brBWOe9WrItR+m56oDldT9jlhX+QDOJQrgeTtP+Z2cmnP8z7fyGhDJrg4K3ZvrIS+JGElugtxqMcbI+Yt8mqA3Emb3UzW+mTCwyVZAn2zp10W/Q4UuPumQcGA/uRvrs5wamqWBOfdU5iWHTL36PpfDPBptQbhMgNfJclXmHd6mDFtJ5aDKnJc2wKbt6GY8EYFBnXr5qeFwf1jpszQyLrOv/FsE5739FIIBcZiRRC6jf0mtp0efMLV52zn82DZvfr7L1RZaG18fiUN3DU4Tvh2kL2fg7V9ytFAtf5St+/a++qTTy3jxlChph39fSaHs1vTaTj41Phz2zZUobtRIKINEe5XD7c6sUuVQsAG7ibeOKHs/N+sDMioiZYp9BpdMGVG6iN7ytXo3IY6ijBmBBVq5/5lBLtqN5f7NsvUAdHSHZ1IJYyYtL5P8KP8JEkoxtMl+8O6PFxY2uBh3jvdvnfXJhcG7MuwqLxccAdYQCui8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:23=E2=80=AFPM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On Sun, Dec 13, 2026 at 04:44:17PM +0800, Barry Song (Xiaomi) wrote:
> > A major benefit of thp_swap_allocator_test is that it can generate
> > swap fragmentation in a very short time, whereas a real system might
> > take an hour or more to reach a similar state. This makes it useful
> > for quickly investigating swap-related issues.
> >
> > We recently encountered such an issue [1], and I used this tool to
> > quickly verify whether large folio swap-in could still succeed with
> > THP_SWAP disabled.
> >
> > Print swap-in counters as well to help debug such issues. To keep
> > the code compact, also simplify the existing swap-out accounting
> > by removing unnecessary intermediate variables.
> >
> > Also explicitly check that the system page size is 4KB, since the
> > test assumes a 4KB base page size.
> >
> > [1] https://lore.kernel.org/all/20261212035142.88062-1-baohua@kernel.or=
g/
> > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
>
> I have run this on different scenarios (different hugepages-*/enabled
> settings) on a 32-bit X86 kernel with and without different patches to ma=
ke
> the swap out pick up slots in order when splitting large folios.
>
> I also tested it with THP_SWAP enabled.
>
> The code seems to work as expected.
>
> Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
>

Thanks for the extensive testing! Much appreciated.

Best,
Barry

