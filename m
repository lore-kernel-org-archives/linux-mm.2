Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1E38606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=k1HSVaGj
Received: by kanga.kvack.org (Postfix)
	id B63116B05C9; Fri, 18 Dec 2026 13:46:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3A786B05D1; Fri, 18 Dec 2026 13:46:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A51336B05D3; Fri, 18 Dec 2026 13:46:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 86AB76B05C9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:46:41 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F37461608C1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:46:40 +0000 (UTC)
X-FDA: 85557984960.17.5D0C1AD
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf28.hostedemail.com (Postfix) with ESMTP id C5AB1C0002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:46:38 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=fail ("body hash did not verify") header.d=alien8.de header.s=alien8 header.b=k1HSVaGj;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf28.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797619599;
	b=o0qaLmlx8EzYNSTi0GN40glM2j+K2VsTLpLX073Gfc0pdqzBFLo83mZTieenWatLO6K0MK
	kw7yXVSt5D9Bzvf1Zlqyq5wM0plDEQQ6A1EFia97w5kRms+gWLwZi6NMOBVsFvfSbgPoS8
	UtG3ZfbbEBIW6dAtHq5QJ2WPs84bLxE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797619599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=on/P2y0P2uSAETY1psYak54A6Sih9jGNhtLy+S9uBaI=;
	b=KkxbX6d7ahwZ93OlgK1YLHEpKj+cjp7zkL1Ls05HwlV1K9otoVUuKE1JJhPUnQDQ1NypzC
	s2F/fhtTCdRxBVqpzYqJv8IsrkZ8VO/bcGvjg2UkGa+ouJZAEI9gANDseXKczNBoZ/vIQ8
	RZba8a9rKZjCUNfzBHmyiUlnHVt6YEM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=fail ("body hash did not verify") header.d=alien8.de header.s=alien8 header.b=k1HSVaGj;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf28.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BB71A40E00C2;
	Fri, 18 Dec 2026 18:46:35 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kz_bqBqb6V_i; Fri, 18 Dec 2026 18:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797619592; bh=YhXQh4C3ups0WAttcX/G1osdpeoHG3FxzNZPQ1tWEng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=k1HSVaGjWBI58CYBpaPs/Y21aX0qEXbBNeoCeHT5F3Lc5GfDL9YE1InTEuLRtj/Lf
	 iuIxcFOvLvAom6HvlUqz0iXMnvp9LbCMaeK5uWxLPMs1jhTwWGpjdMrazPKGNCx2J9
	 YvyY03snNcY9CbF1aFCGspUfqgudGj8ehPtifZkj9rjM/DqGmCBl5jK1M4Lr2AxIDU
	 tgPiyP+Tm061LSHKh3ZToIRAHkQhGwahx4JPGX9lpFT88bO3t1sMM3NRXCX7jGwmN2
	 sTMw6OEFEEhxuLk6eSdhiFFw3Gj5fXPaLTT+jgqOlC1EezrXHw6RodgHLfI7XJ2swW
	 GrlIKKRQKwp6JOoQr4NQE5FhZcDHdd/dAvDm59llCJcQtaIJbfC7xAoLyWjGZUaUXw
	 YV466U7d+EpaPo/gwCr808Fs8G9aJWj+YgArA5yzsdoWhIHOTjCYeVkTGPjb/P0kms
	 16y88yJ1QdDW9WHKIcnHOCC45PckLnThE7wzX1gX7merXqNQndNPgCnI9ynlZ1mx45
	 Ys/lUyoi6DVfveIdIflY7ic/ASIJy4Y/S5OqTCzy9cwv0sjXxAIprSKzg81la/XfQ7
	 gBAsk7mvt79kXKlHPL02WnQ9TnOLWaeJrGwXqHH/rIaolB7VFJ4oEbYh3C6rviLRWk
	 Lth1qBlTa7PUVA6H9pyTrHWs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 9AA2540E01B4;
	Fri, 18 Dec 2026 18:45:48 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:45:45 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5a4iccjt8z.fsf@kernel.org>
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: C5AB1C0002
X-Stat-Signature: c69y9ijk6d81uwwaqfbg5rwragaa3cax
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797619598-610720
X-HE-Meta: U2FsdGVkX18I1O/iq+zXzXeXcAcK3qhFuqmLkHSVKGUiDHVqh+gKNICtY0IohpCjWQ4qrhG8VXHEhsg1NVTVLo7joajHNCSQU+T76jrAQM8q9j4tuRC1ThfxL50okuo5Y5Iv7vjZJoGwud11TAxbW9vwpTGc0z/uOrySstTe7ztpko9pvdX4jS9hMpprIU5o0fYQw3EnwNUmpOOr9iwp+rUxVTg78imQuOzJuEzH2Gc1NAwYgKprmwqvf6E/7iP6o3WnmzNqaPtdZjeiM1qas58+uJ1qxFx8RpOcF19H0/A8w+wJIfVEUv2Y/j7iv8c42x+h+KdsbN9PqjVFEZBDD+wIddjJuGvCppEgXslfNUUVOHgjSURJqz7eQ86PHCzkpEcObhMAJ+Qzw+ukS9cVp34HYj9+ioEZdX73AEhS3B45nRYxAhRPXWtuDNjlvnqbwPZy4B20MWsL87TUHEp6jOXebX6++DdAXKIi6kqvuuhnI8uJg8WDq1xQEAUDv3NnSpp8yNfA/lUEnd/qkOMkG1hVESjfukyHikiiWbkJgqqs88sOw2k7YOpISf2GdJyqSX7jjbQfo7FGSdCbWvbssmI9X3ITMTepTMhOyCrqLA7KzkwbZwJkR+4fGN5DpZA5KNIR7gQnviksDv1IugQuCSNlA+M8AwlLCH6Y1qgacfM/xdN1rPEmvetYo5Bt2K4WE9lSET/c0CzIHGuEhhOZsQD0bZXQYRZQc8eDMA9ai7u+iAdtHo6snAHRxmhmqfSpkUXabch0yY2kXugkKPfiq6VQo52rVXtWpBrHipFGKaf5+G0EuCzzl8nyPY9c3pu3eW3WIOfUFvwMlnRqa7kQqRYyfMOw1dCUb0j/5VDvp6YsD373qmOqx2Oh0G/gbRdpV7llFiCY4GRGaUNKjOVaowahZ/MIYlHlRMHTzM+5aln76DgEwy3xi50Yn5UvqMZyNyx4yrSgj3jFYI4TtcO
 OXiy6cmD
 U8fskQ/jy4q1wA7XVcahYJY+SE23IpRGZ916zA+FVbEilISP3zMaGekT1MuM8g+WJlkpbQxrOEh46vmiSx36Nv1KlrPTwAjiim3pZGq8MK4nIgG6QurLMhiEi+t98MdC0eObD/4yrYNrtp9y+Z0Yu23MjKRCs3GYgH24Xk0u2oRnPJJjsNCNPA2dPJop5JaRG3P9bQGtg8gJm+TIlayPwXHy+QnD8hz6pP0WlmsYL8Ukpu3kGwfu7HbRYQZdaCwO+Ep3ftUnjsXKO9yWdWqdRuUy9oQ5A3P47DVZp9nCA1gbbtZibdSdPcEQ0xHOel+nwTV/aS4/Lf0YxDZdC58OU1aexLpLP+ixZQHFLPaZz3xlCeaFlCjM17R0qDFiT9+maO2Ez9aGmIenZKA81Cltle8NU7bKRh2FnoeOWKPZ4BR6DrDc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assis=
ts with the
> private-to-shared conversion.

No entity like that on SEV. Only for some special handling.

> The connection to zeroing is that the contents seen through the shared
> mapping need not match what the guest wrote through the private mapping=
.

I get the feeling you're making assumptions without looking at everyone e=
lse
and imposing some of your rules on them. Stop it already.

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

