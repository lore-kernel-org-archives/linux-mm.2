Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06E0E606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIhEPkFG
Received: by kanga.kvack.org (Postfix)
	id 237746B05D7; Wed,  2 Dec 2026 14:20:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E5AB6B0639; Wed,  2 Dec 2026 14:20:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D80D6B0610; Wed,  2 Dec 2026 14:20:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DAF816B0639
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:20:39 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7A3FA1C3C22
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:20:39 +0000 (UTC)
X-FDA: 85500009798.30.6FC76F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id C1934100016
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:20:37 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cIhEPkFG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239238;
	b=UVfTRHoNCZl/ZpzN75bGNuDo0CSBiu42upLxVHYZX9P1oPRFHmElIU0B757uaIrUfPEsFT
	iQnToig4GZTEnS8NorhX5kdEye4dEY97HWFUzBxrjI4rb5fB25G3u3C2ZURQaUptZ4LYXI
	mGmO8V/KIG/ZngsZ2sxranjwu/QK420=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fnzPREwRNBLhvQFsjyliBY1NA1xtnpuhUDUPSqm0LCU=;
	b=zWHeJuoklvebexYKJEwq05ELJaRNnD6UUzYHFGnnQBD62WSv5kypekgMhu4xzNFzxtFJak
	Jny4pGLPclkmBp9+ybvEgM5fvPGTOjEKlOuDW13OMgkQLrOcOLehuZTKBPlEOUK+2AR9sb
	b9u3gWSx5wNDeXkog9mmFx1kKdzVrBg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cIhEPkFG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5DB5456F9;
	Wed,  2 Dec 2026 19:20:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81261F00893;
	Wed,  2 Dec 2026 19:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239236;
	bh=fnzPREwRNBLhvQFsjyliBY1NA1xtnpuhUDUPSqm0LCU=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=cIhEPkFGgLgGzhkGpKDRtvpbIAImoFQ0c96F2+j635tutbuFujFcDahH4xX5jD90t
	 IFjFYXhmX+jS0XVJOwnLgQWYx28zBUjcsjxQV66l2RleY/YznDkdPlXeSkWSHpC4ct
	 KhE97xdlkdqjhDR8IXhAaHaAnae3MMF9ovhWK12kYRxfS8zYR4UB9W5zRzyn5QUVEw
	 +OP15nRi73hRraVkiHKiAA/UJbJdK2JMVoo//loN/aw9rK5RUr+F9qNaQ9yQvF/qoH
	 knbk/825sxBvphDxwRVA9BtjLmsYzxPSETA4qyoFdmb9qQnKBl6WIbSw4vavblrqH/
	 VNuRfNf4WGq0A==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 20:20:26 +0100
Message-Id: <DNAHNWO9L664.W4Y7XWZAVPOS@kernel.org>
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
In-Reply-To: <DNADDE14I0HB.3TQR1MAEOW81T@garyguo.net>
X-Stat-Signature: snandxh95o6z9esqszpsrnxndbaoums1
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C1934100016
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796239237-495648
X-HE-Meta: U2FsdGVkX1/fOxisAxvjgB45V1+RFnbMmAdDLj2GxjhGKE3lc4nzU0GtvTqwOAZsa1BygNSCVnwjjeNKgfhELreog41qA3Nwi5mYzazLa3UQzW/Ydtc4xqHuBpUnUlbmjOjFXzGok2TqIDf3vEqaQD08Vgw5ur35+Oc/5F4jB0xlrv+K8wpUI+pmAOMOmUFhqjHAJHzfVW9kQkXN5e9z1W8JhudWmxgOimI3tsJYTb2wM+bUby60tdjD45dqzckLSMFTrs/KnN8uNz6dw7FC1TLeloXTsXQArtha1myONNTd7CiMIBzX9z1iJJCIKrHJb+PmWci1YCAAm66SV1zWTcD5P42BuCgM/5/Xr3uw4tdn+TgB5SKFIz62ko0yS5UpJKtgwqNQS3kyzigZA0uyt6D2ygIuvV55LjB10NonDps5f76Ll1mTfYhPDBliSSsIxeM2Fd6AAgJYpj5qv0rQpSYTj/E0+8HpVSzZuc2VlcYCxOnkSFZVz0BUUKt6O1JGWdM0MdUi5nlOri0Es2zV2GgjOH4TFFpTq2hYjmG8OIFQh25Q3SpAhNSax2sbavKz90SxqR5iSYW4MZHaKKQfRCz5vMF1lHmE0qPP2x2W0mvjs7dMMi2m7rORybrKTX46PFhENgO/2fRGt2E/zh1WugD6yxpnJ5maf9/SbdBhysyH0HyNN9qkwOvjbxtZAJPdi5QFlajd1UZMHfi1/JX02cKG8Y4zD5y9L6LxhK6doP0eV/tHjHg5Za/dAM2giHoro15ywtUAlk5fZDlmNh5fJzyowcNWiocPNX58km2cKtZzM3Yujd2rzECMAZ2iK+JqBn4nodYsn1PX+yZR6gcJMjvkIWjbCqBsYF07DwIZnhE54exq0Vv0+FbyNdcxhOEcqG+cfRJKR+1XVCIGr1Dy2KZGUys3e7yIx4Duen5Mjv90faHaWAEr8R9qbF+LPSSFXHrCIc3IEJJKdvyqAY8
 3naEDLSH
 LIXjoXN5FFfHSE+4uaUL+GnVfmqwG9cxOlQfhLT54p+7GjVNzvNhXilXuL9A3W3golQJXS74/jyFbznxh53QY4qAIymeDotKvlcyIjVtfbNuZ6T3aJxVyLGb1qvRK6l5IRBd5xiUHwnwtNq0luOa0EhcJrzQlkQV8AV6S6udexsg1rU28mLdtkwqqNg2/DgGPAGuqbflJoOwxICx36pfxv0HxJrOpfmeWA71VB2hnJ17/7kiX4by6bedTrPmoLZ+y/Qr/wp66GALCMla8NJyoRLbsWIMxyIfXoADe+SagcGv91U0YWXSzeT9vZq0D0ZWMBUGJpNHMhsCXxdhra6SxLHIFHeE6u+exNERNAcNAlfVrXwBiFTI0jIybSH6PhlaxaQSnwQclOhCLnIallsz72+OkMYx83RASWV7xkHMyXWoDkr7sBjyDExzCORrKuUslx4WdENoLJqkI4qy4KRWk7KGhRn6mHAX++2vr5zkOFXLBpgqp81OElI+pV4/Uze3MiFgwFWxCK4MmPNuEpejGmFCzfKmkhlPah35nH5B2ySmxTkTySUDz8ufyiXjz7dFJNJH+JNI/zhl04FQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 4:58 PM CET, Gary Guo wrote:
>> +/// The context in which a VFIO device reference is valid.
>> +///
>> +/// Callback views can only be borrowed from the corresponding VFIO tra=
mpoline.
>> +/// They cannot be refcounted or shared across threads.
>> +pub trait DeviceContext: private::Sealed {}
>> +
>> +/// A callback context in which VFIO keeps the device open.
>> +///
>> +/// Registration data and open data are available throughout such a cal=
lback.
>> +pub trait IoContext: DeviceContext {}
>> +
>> +/// An ordinary device reference, without callback-specific operations.
>> +pub struct Normal;
>> +
>> +/// The device is undergoing its exclusive first-open callback.
>> +pub struct Open;
>> +
>> +/// The device is borrowed for a VFIO ioctl callback on the current thr=
ead.
>> +pub struct Ioctl;
>> +
>> +/// The device is borrowed for a VFIO read callback on the current thre=
ad.
>> +pub struct Read;
>> +
>> +/// The device is borrowed for a VFIO write callback on the current thr=
ead.
>> +pub struct Write;
>> +
>> +/// The device is borrowed for a VFIO mmap callback on the current thre=
ad.
>> +pub struct Mmap;
>> +
>> +/// The device is borrowed for a VFIO region-info callback on the curre=
nt thread.
>> +pub struct GetRegionInfo;
>
> That's a lot of type states. It looks like all of these are only used to =
ensure
> only corresponding vfio_pci_core callbacks can be delegated to. Are these=
 really
> needed for soundness? I can understand that the `Open` one might be neede=
d, but
> the rest might be mergeable?

I think Read / Write and Ioctl / GetRegionInfo are technically mergeable wi=
thout
introducing soundness holes.

However, core_write() makes no sense as delegation from read() and vice ver=
sa.
It also makes no sense to call core_ioctl() from get_region_info(), so I'd =
keep
them separate.

