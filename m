Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF506606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImeHZOdr
Received: by kanga.kvack.org (Postfix)
	id E9DEB6B05C2; Wed,  2 Dec 2026 14:43:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4DF76B05DD; Wed,  2 Dec 2026 14:43:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CEEB56B062A; Wed,  2 Dec 2026 14:43:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC3DC6B05C2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:43:31 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 39EE8140466
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:43:31 +0000 (UTC)
X-FDA: 85500067422.17.8A80846
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 977E2120014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:43:29 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ImeHZOdr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796240609;
	b=DKdOut7sZ0+t3o2ArBMz4KtiGb/F+M702XEYav1FmBHScRgciu02u8hkI9c09qNTzGqw2T
	qhVn/JGPeh/Ji7JolYUPp/FvK2GSbPg8jCDRGPD6LfkVFu+SOntNipN5tBaLI3cdXwysVF
	RktJ6vE1CIW9ibJALvEuYHUoenw9jrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240609;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8q5ZcRPPxjSQ83dRF/Iwuay7wxqGRGMHIXLzO0vg8e4=;
	b=GixTvdgAENO1/7wYsGzWyiEqlMYgXuQK5LlE9VX/kFNFcEOCoFW2WYog6aT4L8i+v8YgPL
	1mPN97as8i65aXMiaAte2L/CUWsPiSht4w+mvp4lds8MQBurIST3vtBc3PN2O7zSAR8ccp
	//9OVU3dgjceoNXfZy2FMR/2R09MQ30=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ImeHZOdr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF12A4110E;
	Wed,  2 Dec 2026 19:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5251F000C1;
	Wed,  2 Dec 2026 19:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240608;
	bh=8q5ZcRPPxjSQ83dRF/Iwuay7wxqGRGMHIXLzO0vg8e4=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=ImeHZOdrdX4k7K06I1yDu+69aiKEIOtNZVTSxE94upWIrz0dqD9loGMCiAkCfvlc6
	 nz0OplM3z6QO0fLodTgCFFowCMcph4cmiIQF252fGtAXCO40pWyMYWKRDga3YUJ//4
	 TtTD/EMAp3Sbu7jkADDXAXgG/JKhDueuvX3M8PgDc6j0Cg0EdRbwFCbwpts/56lYiU
	 yAcPy6E5X0DVLMl2zVNCWDP69ZgYROatrLwwOjbxQphSArIYIKf+mXioPVOWC3fM2T
	 nYqB4PhMbsr4G+CGlCSoqGCDiJ+5/g074/GBeQD+TB3qr2mc3T53AxGOptD/FVNM4M
	 4ODiUNd7YNLbw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 20:43:18 +0100
Message-Id: <DNAI5F6XWB5A.2O96MY414QORZ@kernel.org>
Subject: Re: [PATCH v4 1/5] rust: vfio: add common VFIO device handling
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, "Zhi Wang"
 <zhiw@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <20261127224928.1511382-2-xinmengs@nvidia.com>
 <DNADDE14I0HB.3TQR1MAEOW81T@garyguo.net>
 <DNAFUIDQJEFT.36BDC1KS4OQZ4@kernel.org>
 <DNAGVAA2FOQ9.2YUR6RCA7UZM5@garyguo.net>
In-Reply-To: <DNAGVAA2FOQ9.2YUR6RCA7UZM5@garyguo.net>
X-Rspam-User:
X-Stat-Signature: o9yuxcc6yhe97uss5ge5naffk4943pb1
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 977E2120014
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796240609-817413
X-HE-Meta: U2FsdGVkX19badibAtGqIbYROhMc/5YMOEGMFgnZMpjERl/A/B2pf96z7DXE1wK3ssICXS0ZFYFFkfKkJLETclx7LZy/3AyKuwm7HJX9fshOMn5D+hd9IZ7tM0S8k3jiZ31odVuqR81Ti0HE2LcIgEwy4sJ4bmYiO1mP3FdWHjCJ6KJNNb7QoDJ2P1bwhk3gr5R+vKd78Mk7qP4CdV0z5XhuZYBAgJnNQNRP/g1iJJLAljIuoDOISUkIUChXBEXL+YoxxAQk8XiAB7YbOwozdwwYYdgtMdEppEMWgsstV6lZhvVqPjXYqCMgKa2fPSuSvBb7aHPhECF+IcFuvXv573RJiarmaivbOGX8hoe16EVdQ0ttZA0qRhDok7BnkLWbpvETJAx9JGJkUr1UwMKh4v27KHLBgjfqw5sV1FhxhUo9UgFhMZYWdzeuuiBPOn+UOzPC3QjJ5laHCfJfKu4cfSe3oXOu9U932sb33W+9sIJw/NGCZXtAMJZvNK9CzQfffwrp1QjSJXI8Yk6IE2tXM/Dry0pED1YGwxq/oUZzylr2vcMdUcJX2HTwluV/W84mD97TwjkzOCFvWphsi0w/wbEuEuCeDG77AC3csWRP0/X5dqd/WR3piH/G9WoPekR+jwx7jJWEjE9x62WitzaEiDZEQsP5dX8lto1wkhKxAvYezNSrelyf1hm/KQmN2AcWxA1eiuAp4WDw7lEgT5axEacgInB+dovljjTanRPtzvYrM7IDuDY+a4HIiIEaVtaJQ7+GXlmsp3iPUkPNpafa+PGKMx/FgIqj4WyzxSbjgPwetoTsG82HhU5YKBQ9Yes96EGt2sWye1BsP29Pqvl4hfl4lDdup0dB3QqmFZeT6RradhW85789GV/y6pF1OTnL1NvQbH3eByAWWPOXJHpZZdvz8qElUCHC1QTnNrMeEeJ/ytdPFhhKhB6pm2KuUMTNhbZSToQ92FGKy5pY9kb
 STHXMLup
 EtMtVP0/vd7dhvE3O86FiUY5Jv8KIblHlTTwohKzcxyNUD8Bpa7enbsXA2TnaqIoSg4z8zQOiico9EKt497TySo69PwAQMq3XogMEfh/6usxnaXXgmtCQInJ4uKfnQEaMssDk6xVafdCLX2woUVCBkQqGrdPBdSC2IDRhYI9WpeQ3F8eHRQouSdaPSs9zqK4fVXHuvm/d4MJcAzcKtAYxM7NvHH6r6chDE7+1oOJPIqRN/7wMRUpjsUosrjH57P+tcRniEVQ2eyUOluIulVE3qn427+8xfzJTzaX4VFKgP6iDkFObh8++DTf2m80/nTJj+oYyD0yqTUT2pgS5D0XpmX3dbbYSJ7L6nnpL6hFzaWg2iaCiU3VbTPz2KkETCLVznJ/lbAXc2IW/ThVQFQrHeH9m2lQizcFf855JsEiX4ALT04WFIuVC1CsA2fWWeqhHkFvtHvec+/Rx82roOLWbw35LmAUVaJzW7Gbs9GfWRYCfgibeamxPKzUvo2dTUyyonbDSS94YzD5EFeQnK1JnWK1bmwCkGVwJeacFZPre5SxDOiRhCsO98o3Z44mE3YTU8dDmvLsXhivr8T9A1DBzqI31/rzrH4S+GOeruvbpqP50bgk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 7:43 PM CET, Gary Guo wrote:
> So there's no need to actually do read/write at arbitrary position? The e=
xisting
> helpers added feel like it's needed.

Access at a specific offset is needed, but forward traversal suffices. We d=
on't
need an arbitrary-position API.

> But if vfio can work with the diff above that you have, I think that's
> reasonable addition to unblock the series (with `#[inline]` added, that i=
s).

I did check nova-vgpu and the existing C drivers and I think this should be
sufficient, yes.

