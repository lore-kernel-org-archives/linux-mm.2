Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1038F606A322
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=FzKEQoJE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SXRrDV2v
Received: by kanga.kvack.org (Postfix)
	id 27BE46B05B3; Mon, 14 Dec 2026 18:52:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 252176B05B5; Mon, 14 Dec 2026 18:52:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 168DC6B05B6; Mon, 14 Dec 2026 18:52:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E8DEA6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:52:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E6AB7160474
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:52:04 +0000 (UTC)
X-FDA: 85544239368.06.5E6CC2F
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9ECDE4000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:52:02 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=shazbot.org header.s=fm3 header.b=FzKEQoJE;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="S XRrDV2";
	spf=pass (imf11.hostedemail.com: domain of alex@shazbot.org designates 202.12.124.141 as permitted sender) smtp.mailfrom=alex@shazbot.org;
	dmarc=pass (policy=none) header.from=shazbot.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797292322;
	b=nMGrEUAfQ9cmhEmvWwUcJ4Bw8F3TEzWdUCObxh44VC8CjkOGfTuNYrRwsnA2v5Nv6RPGm8
	Qvii8HEutAuBqdNs2BbY3LTok+4pq1LOD+Jwu4Ree0YrunJ37wZK+sRO523o3g4kgfqdrm
	uVDuiRub5GJ1AzPiB6K8Tl13CUHvbP4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797292322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ifX9ubVAhvL2qQmPoy77vmTCjqgtKn07igk8exhiAlk=;
	b=k1vmrKTwnWOPGToG9SfvsFihXQiA+//ORpT4O1yFUpE+jNuO+khZFUid+yH3hYKPzUI0a5
	/j4YGojTyVjIXCbHzQM2nuFXwOC+J1OtMNmwZwuL+aC0pzYLE7t8ZorojaqGmB/oGcFaq1
	XOeIJQdDNVRc6n0Ha05pfghJD5Du/yk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=shazbot.org header.s=fm3 header.b=FzKEQoJE;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="S XRrDV2";
	spf=pass (imf11.hostedemail.com: domain of alex@shazbot.org designates 202.12.124.141 as permitted sender) smtp.mailfrom=alex@shazbot.org;
	dmarc=pass (policy=none) header.from=shazbot.org
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 10B6B1303854
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:52:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 18:52:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797292314;
	 x=1797299514; bh=ifX9ubVAhvL2qQmPoy77vmTCjqgtKn07igk8exhiAlk=; b=
	FzKEQoJEynbjlG0bq9otD/MQraeDF4U0ttBJ/1ZEO5o/zrfCKeq4rxXdbCPfZD1V
	loFsTCia7m4XF+uWYh+JW8++M4iCBWlZzOwUAMZuqA8TUNB4yQ/GJ0sr4NObSfn7
	uzTwvNAo1DnNUk9zLHqolDN7wbP0o5gIZbAqeERCWbOBAvNbuXHsSH/s9FJaWYLu
	1gbAFgUZ+033oELnoUlAiS615NRF18nJXO4SG7veQXUFoqqTNf2MPsubqcr2CNch
	gxNnjKw7bhfwL/AA/O2ZL7veiBlDifn4jToCqBcD/oPcXAu388ajyv0wYqKdWB+y
	uGrtbFrKucPsdqjiHfl8DA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797292314; x=
	1797299514; bh=ifX9ubVAhvL2qQmPoy77vmTCjqgtKn07igk8exhiAlk=; b=S
	XRrDV2vz3BR/llFKeIfBnQ23UvaV1F74QBP9Pdxnl1Duqa3WHNHyKUtot01KrYti
	AlCqSRTcsD2kDD9XpDVJ+L7NRKPnUiaehzlAuBhwFd5GybCu8hAAfNApgnlSSPZj
	m6wys8Si/YXlg8u/WMk4BvlK+hMqzbH03K9utcGbnLS7RFxa4hXy8RLoeno2EuZM
	oLU5ZzBgm+3apJMGMtpNCyHsA9vkN7iVIVkTI0QuJegVD3PLHAMGFqGq7i5Rq3mh
	ccyk35+cUKXI+P94Ht+S7d08O2V6k6p8/oD3/wJ2t5uHtNzyG49iW+nI+tVdnffB
	Msjtn9sbUBWaRvMGon5dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797292314; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:ebFk1+tNhnGoHLZuI9gbKv63SnS6lDv71YLc/bS4zMV/SAU
	iJRCAWH0VEVwviU4CUDsjhGLt57FxzzwAQ3sfL5orems96Ipyja1+gxB3Hmqg68Y
	yENO6m8x8XgouKpGOvvwKSgd9EhUmj/df5zK0DqMgWfrhQpzyGeW4T/O/pgBuf+w
	IN0JTFJrPqawsWeQTFksl2JTkpOB9dboV45JDt2ARZXj0MHRg9GF7zUX6C9HT2It
	6Jx5tPiKBZGeJh9RHX5cB4els2zkDizwz8Hq+/jjKi9tqIU9Oro66QtolMi2Bfor
	/d+mQFcHWloiRXPhkJ8EVRcO9iX8TzM5uXwPNfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+zCTrKbbg2CUSy0tg6nAG7L6lSpzBomaPvnQHaqIdDE=:uf+mhBWxWjTCWozdEyKGIzjPTPkVbkGzjSiMorMhPjo=;
X-ME-Sender: <xms:GoEga48EINBuRn2O4PPOCwfw7waFMlwgqINcPD7MUXIpPr9mIC8yQg>
    <xme:GoEga36waVoS4T9svywNv2pLrUx2tcAisRHVFcDfkQxobUZoIgZNKCFtL9HknpAEd
    aUYIo52hKQbTdXzkIdidmoVoWOc0vGr4xRn3HT_FnIRhST7c6kmcg>
X-ME-Received: <xmr:GoEgayZQGBRzoVhv0RevaUIafBcn5jx_NoTBAQgf7QXaKYO7O3QcHzDepTo_WQ>
X-ME-Proxy-Cause: dmFkZTFP4QrNLD89jV+XBh/i6KtufxS4rVABawrmzsp61bgiuTVqXlLwPHISR2X2u0wCbA
    F0v+SvEzHaT1wTYjLOGbijNIwSqlzdP0JDTTPsuvPXx91h/4dx1NNaLXtFIVX+Zo2AI5Ld
    VEpSLzBvnGdFyT5qF0zk7EMLpjdv4Ax55mmTHK2Q2UzTGJpXCKQN+sIrPtQVqmAGl0BXzO
    1L/DMshqm805euBC8aJvA3dDDzoWZ9HupoNZxfpitClimBAlI23WJK5LDSgtgSXyN3dTzY
    ON3tagwoDiamBNkDd3PZBm0gNWmTi8+rmfqsRGRYPIdCNNkbM+bNNWkyVwAsB9yuwaTEoi
    +JGkJnxOCMUglO3tU7q0zsYFhSktImZyP9zSFayw/KXZ7wjj6RddppSoLjNYe8ot0RDIj4
    TLS+qSfPLq4cDp5W3gJjQ67/NAjUjsYr8+LGLS0xQjCY7KLmFgBW14wJo9pQIY+uzr6tSc
    B28RhFDsgIQLhsEILnu/twD20/UkE4lQRIvM/6cUEPPYIZZl5BBNAH54CMg8xKPFb/9y8j
    BMW9DJhv8MGKca4dE5FWQ1KnMbJO16LS6vqCgmpvPrUjyh4uPw/e/d5NLmhKxoFGRfPMZR
    7d0JlXE/b1AhzrkijkLdM41I1l9Qw2lnUFf/iRPpHS5jFA14AlsTnCm5dNRQ
X-ME-Proxy: <xmx:GoEgaxKu5lca48aGqAlt-K8ECRBeqlnA5bizKG5wos9POwVGbqnFNw>
    <xmx:GoEga1jJYsIPKKhTd1--hUbpxiHkeruH7FhXKCMrvgOFlt-864RE2A>
    <xmx:GoEga1wAo27vjrnaJfv3MontH9pGHEpcJ9uDgK9mHyKr1hlK8jmx7g>
    <xmx:GoEga32g90mNLuJLs1X6NBjQtUZkZv9Noaz2FoosAkIgrP4aQTtL2A>
    <xmx:GoEga9DGSFcTZHpKM2iaeT-ZZBCeV8To9tIEPEz2-vvWb-uZ2DGgqQhG>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 18:51:51 -0500 (EST)
Date: Mon, 14 Dec 2026 16:51:38 -0700
From: Alex Williamson <alex@shazbot.org>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v6 6/7] rust: vfio: add PCI variant driver abstractions
Message-ID: <20261214165138.1eea88e0@shazbot.org>
In-Reply-To: <DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
	<20261210154611.2648364-7-xinmengs@nvidia.com>
	<DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: em99h5397cc753ef8s4gx3rsrrq7razz
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 9ECDE4000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797292322-436405
X-HE-Meta: U2FsdGVkX1/hIn94oG1euYh1l+I5dareAphTlggafo3ft4ajB0X6JANoJcibwu7x5EpFg+oaXEqCSWone2SV8FQopR+Xy8Jz4fWz0BiTa/3REVj3rMbWQaXAGm8tEIg/xfBW3Jsph2HLE8OsrQq4U5NgXomkOyoAOeM9rboJf49QN7E7+ap92fvPR7anmuWQZTW/EBtW+0BXNZUO2HAlUv6lhGRj1xxk7EIY96AnxCai7/4Mhq0aX3U/RzElzOKAwMITieR7VzxtRSfdZZWOnpwBVxXMOj9at+LxKWTcHV5utOMQkJEJ3vRph2uewtSfbWuglBnYMGhhfeBs1WXqKfMxyUb1ms3rP8FQowVmAP4xdd+M/rC9rjr13WvwHdoxiAyLJaAbR9zPhYSC1l4jFM7AXxdha8hjMaGro9gxhKwFSJuAFYgQDGzYK3T5l/yxEYjWHCn0nom7ZPIika+acruEZTLKKsXpqAGQaFO6S/9QQSUHmS1fqvIQeMKCbML0rJSFvk5hy0eEr321aYSBuGGtSqGcI5f4Xevj9ntoF09V0Qqc2gwnLbMCTpFSHmm6ue2xnEXkdJXRKQ2GvcTHsTovF6dPMUt3Xm8xqZHpXnlbo7F0i7sA557ykr+CsOmp1iJf6Ai0GeHKLJBVOJN1Pd5c94tZc/5btSmnd3m9F9S4qBbSYCsIaelNOLjbMDR8ftf7mjROhdkm4wFtHGpWXv2sOoxC30t+U0ZbVxU257QhIywpCad8kwLMuHl84XEadW9rLsGrQsVqqPPTtRv/Fkc/Ml/KCqIoSOZTIsA6X9PfBvXcYfAbOoQL7Sgc7WMs+6PCR5+lAZaG3tDAGjxdYGLBtLowW0tnv2ACd8dAnPUHvVRQpyO6vgGdRwHhbgNzDHF+qDUfTuTEi5rLn8zeJ22w5sF3RkCPR0QY7vdEm/dwhDMRF3a6JUKQ/ZZZsupz8qShJSlAD8Ob4Nl2DJR
 FSKqy4s/
 RotFx+a2cxEw8cSOeAYLxtmZbGaups0VOvnPNGRvww4bPmMLIIx9HqMvpB9wtyHO/EfrLoOsZPqvVbcQz8yYa5gK1j+KlOWd8k00Sn/+OTVbNbzLDGr15NJNYM0TakTJaMz/zL+xxllit1NACheFRuGjg4nKWP6xbp8Ch7mWrR3T8GPYqqgD/ByoGB4bhstSi32A2U2sXgNTJtjkbPsmh2waBSPJiaZqie7eL40gIVjd3T/otBa8BQ/QGb7ePZvSlGbglZWPosZzYduzDj7HH/tHG0HejXkAt5iBx/R6cWBbNxFwsjZHZVfhjfshXSvBy632pxWUgXK3RQ5WiiuSfDMdomSRRxi4+MYM1ls6km9c9nVE2mranZc8uKNQ2TN0CkrWryftz49sg0WwFKqVxOSUG0d80vXGvPheqtUjKlxSFZ5vhxmHYwGBHpU47ZfqxmPkyWP0Fk1tMfBIjN/LPCQ5qgAQ9WmHzNmX0to7xjDE1AWBr3zof//Z+Yk3JUakYo50C9wnTUAPnvXkb5daYfOHR8EDFErKZHaVwLsdcsNV28a3RQA8axfe7nqkEpiR5kKWxBo4xCJ5wS7fp0QiX8rxZ6/jXwZ6jwW519EdizPmqLQREfD4Iq1PQR/tXpoJQf3hhtN+DZun6XmQVEmN+C8VjhQJY6YKUMWO3K+JoKO9Uf4ik4RMMw4Wj1UqZk2P5LiGJI49f/4y0xmo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 00:01:22 +0100
"Danilo Krummrich" <dakr@kernel.org> wrote:

> On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> > +impl<'a, T: Operations> Registration<'a, T> {
> > +    /// Allocate a VFIO PCI device for `pdev` and register it with its callback data.
> > +    ///
> > +    /// Initialization fails with [`EINVAL`] if the PCI driver bound to `pdev` does not manage
> > +    /// DMA ownership, or if it provides an SR-IOV configuration callback, which this abstraction
> > +    /// does not support.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The returned initializer must be run with `pdev`'s device lock held on the current  
> 
> We can avoid this safety requirement, see below.
> 
> > +    /// thread. If initialization succeeds, the `Registration` must remain in the bus device
> > +    /// private data of the driver bound to `pdev` and be dropped with that lock held, during
> > +    /// unbind or probe failure. It must not be leaked. Discarding the initializer without
> > +    /// running it is permitted.  
> 
> Please drop " Discarding the initializer without running it is permitted.", it
> is not a safety requirement.
> 
> > +    pub unsafe fn new<E>(
> > +        pdev: &'a pci::Device<device::Core<'_>>,  
> 
> If we name this lifetime we can use it to constrain the initializer.
> 
> > +        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> > +    ) -> impl PinInit<Self, Error>
> > +    where
> > +        Error: From<E>,
> > +    {
> > +        // Capture the bound reference without retaining `Core`'s callback brand. Running the
> > +        // initializer still requires the lock stated in the safety contract.
> > +        let pdev: &'a pci::Device<device::Bound> = pdev;  
> 
> This is not needed, as we can capture the pci::Device<Core<'_>> in the
> initializer.
> 
> With the diff below applied, this looks good to me!
> 
> diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
> index 9da50b191a83..1915a482a3d2 100644
> --- a/rust/kernel/vfio/pci.rs
> +++ b/rust/kernel/vfio/pci.rs
> @@ -853,22 +853,17 @@ impl<'a, T: Operations> Registration<'a, T> {
>      ///
>      /// # Safety
>      ///
> -    /// The returned initializer must be run with `pdev`'s device lock held on the current
> -    /// thread. If initialization succeeds, the `Registration` must remain in the bus device
> -    /// private data of the driver bound to `pdev` and be dropped with that lock held, during
> -    /// unbind or probe failure. It must not be leaked. Discarding the initializer without
> -    /// running it is permitted.
> -    pub unsafe fn new<E>(
> -        pdev: &'a pci::Device<device::Core<'_>>,
> -        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> -    ) -> impl PinInit<Self, Error>
> +    /// If initialization succeeds, the `Registration` must remain in the bus device private data of
> +    /// the driver bound to `pdev` and be dropped with that lock held, during unbind or probe
> +    /// failure. It must not be leaked.
> +    pub unsafe fn new<'core, E, I>(
> +        pdev: &'a pci::Device<device::Core<'core>>,
> +        reg_data: I,
> +    ) -> impl PinInit<Self, Error> + use<'a, 'core, E, I, T>
>      where
> +        I: PinInit<T::RegistrationData<'a>, E>,
>          Error: From<E>,
>      {
> -        // Capture the bound reference without retaining `Core`'s callback brand. Running the
> -        // initializer still requires the lock stated in the safety contract.
> -        let pdev: &'a pci::Device<device::Bound> = pdev;
> -
>          try_pin_init!(Self {
>              dev: {
>                  if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_configure() {

Preemptive for v7 with these changes:

Acked-by: Alex Williamson <alex@shazbot.org>

