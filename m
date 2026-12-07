Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED237606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE8dLH54
Received: by kanga.kvack.org (Postfix)
	id 1769A6B05BB; Mon,  7 Dec 2026 10:06:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 127E56B05CA; Mon,  7 Dec 2026 10:06:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03CF66B05CC; Mon,  7 Dec 2026 10:06:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DFC0C6B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:06:52 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 835ED1A093E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:06:52 +0000 (UTC)
X-FDA: 85517514264.19.8D70C14
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id E1F3540009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:06:50 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kE8dLH54;
	spf=pass (imf11.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656011;
	b=nG/wrjlaMmVD6HzvhUdGDlAQMtP9xNf1FOyWeuctZiynKK23wYuX1I++6uOhYEowYkNeIc
	UBEFwE3hHqxKIdLdB6Fcgm6goYDu50gvjGVpQ7ncipX1bzyxG/IJ5Arc165M6MJuDfkRCu
	FEpNgBHTfCPFneRGaAxQvgIWa5cKluE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sx1pbEZCqAF9l65up0quDyk1kXjZImjx4JSudUuxZ3M=;
	b=8NdLLqaFDbPSpdkLZlaupcG135mJDePmOo6kcup86UHDp0gXLvFpwXXDUHTYDWQ25EkI7C
	ZiTAj3GE4ihRGbUVXLEk4Goqg6W0m5Gujq0kTFDutFnsBwUYME8RssUDjbAufswDco+5xG
	1u3i5pHIHM0OVsBrIqIb6LUeKZhjoxI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kE8dLH54;
	spf=pass (imf11.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 23DE343E86;
	Mon,  7 Dec 2026 15:06:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F951F00936;
	Mon,  7 Dec 2026 15:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656010;
	bh=Sx1pbEZCqAF9l65up0quDyk1kXjZImjx4JSudUuxZ3M=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=kE8dLH54ksJGlOm0gBXx2S2vDX+GZaMv2vD5JZjKzQ6BIYXfRj3KVymBMHG6KzRiU
	 cFmAV5PUMSPOf/d6FyATDHENXXVWV4oxKOwlutWg5w2WK7T97UswUg1J8BwRsER7Jm
	 HXNv0pkxvbHEgsriNioLP6e9zDmHA6hWlhItAJFPTsqwAGip/70+Oxv1Ca49KsWKSJ
	 NKCR3lwOxAPwdSwgy43AIEo7/sAu8zxiVgHSZNKXdLPJpzSzSza6RZgI9kzbSNL8js
	 fBpRblDxNsC+/NDbfrx+oB2sfaFwQmgIFCmgtmHK6yhGzgNt/92DJBBC6bOrAylMTg
	 nyjoNKX8Izwwg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:06:39 +0100
Message-Id: <DNELEBZO8R21.306J0YBXJKI2G@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v5 1/4] rust: uaccess: support bounded forward buffer
 traversal
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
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
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-2-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-2-xinmengs@nvidia.com>
X-Stat-Signature: i7k1xzehxo6ofrq89e4nrgkorqphug9u
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E1F3540009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796656010-201189
X-HE-Meta: U2FsdGVkX18uE6+GQXBiYsPHx0Z2jReX2SHJbN++BrMdZizaH2z5fGLDiy42eHbjFORiSfkrEwvaEsN7ebuUepdUrvlNWbcFLZEtx7xgiGMBIMftbp58h/2+YORHdfifXumvnSaVRgCidof8arx7BZ38QiU7pHGQe+r2Nlu2Sgc6zOvc2u8nNcHnRZMgVu4hVG1C1Qz7Cy9X2xp970y6Qls54rqxhKCzshpHJabVkGOcwBWDKo/EltQVU7XDBVZeVPqawnuu72mwfqhwDSH9LuJLyelU1emH5GSTeQSTGzR7t6gcMwwCEzsOA0WAUIYmH6RG031hZ0nSd6eRMkDj+yiCU7sf5SYORJF+6uycFWVnAdLfF7np5H4itYw+p7+wE2t8A7MaP7NDLVe5usBNGa5i9lmgR2d3WcSu7H95BPjuZ9ekCxsQdrHmuty9N8NLvi/8Sh65Brm2vF/DUf36H1EEo1Z7GOHkZm3yyMR931WuxEXY8i0yXeg9rXzRdFoASPV7I+OG0xlqXnFNo9pkDP47UYlwuP0yfGsAEtL9HjvLOa6Q09fCcoMiPvtbzDi1iAVCkHAgb1lf3LzVTcy19fy/ZJxGhccLLmMTEWTkCYBuHDgM6Z9vGV3bfXfJW5FyXVbepmy6DFIyrQy4fvmZlnbMykdm1LDVmoEU1wnvZkOr5x0K0OC/9IYrVocj9ODgc6PJS5XOghm5fZW18m7L6+cEfAs5ilkPukH0neQ65OYVk+sBa/aYZUnXcTnGy1HfzE5xSrVldF3EKUuq8hKtkHoMSR88xSXvQ/lEDEfzbSIwYUvbQ2D/tVBCJRncWpepUesfkWbMOqhcMz4ToB6a+85lK9mxOpJEEBieVknPXw8mrHaVQeanAdhulhQ+8Vx3dRC9ZtJ/9toQ2MJEaJSJ30Nu2886Aba2/iaa3Ru2/hIX33fn3DhkEhHU9lkghdL4VnmxQqe+Ydeg72oqbpB
 LL6Q++qM
 mbQkFYXqH9WFGMxpvnLDJcKnvn1YVh2l3F2ZmvzXFZ0acWqqD0OsUl6oVIoOxS7DOf83eZYAByanncJoCwtHu24j2qqY1UDOzsFQCBg39XZl098VauMIfbzjAwbhzZIDfKDwvL/PUtx857Pc5tJ5C6rYhk2lE+gI2VDud9PT0CpMn1zC2BU19IdJYrace01yo/Ql7HbBteMYQE4LBybwilT1KxFrmXDHHfs0LgUu8ATeslNN92Pp7uH+xQEwbebUzHDGbK2ccg8LhLepmz+JuiU9NYjZ24JKwIW2sZrRK8IKBWr2b0CkZu7P7h/exp85vrYMTguGzpJd4M8oV+uhf1O3j7TzEcOL3fsIN2V1GG5YAxpB0eY64mSnJcm3c6PLvZR9AD3ZdUNJmcJjF3Nltjge8S59IvPD22qqM6wztBI/4IiNUj8cmHqV5cjkjknObQ03vPTxqQNHXqDkJnWim+8R6OzWH54vW42jXTVipJfpiUd6SGR3A2YxYLBkVxdG+SKrQqtZFzzkD3CeRhWkVhgm2TfnPyXTYpGOE22gAinv1Frzf2+berI7evgivkgmYSHnb1mSLGor6kchXcAM0LLoAltVzhzJwXFMbj4ny5TY0b53TrQGI4njmkBzRHxytgTHQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

