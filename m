Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D69E7606A68A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdKvQZqo
Received: by kanga.kvack.org (Postfix)
	id D81306B05C7; Mon,  7 Dec 2026 10:05:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D59186B05C9; Mon,  7 Dec 2026 10:05:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C96876B05CA; Mon,  7 Dec 2026 10:05:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9AB456B05C7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:05:40 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1A84412032A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:05:40 +0000 (UTC)
X-FDA: 85517511240.06.8D212E6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 37D1D20017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:05:38 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BdKvQZqo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796655938;
	b=P+X3OctppSw/6NWsvZEaYazqgccbP9s6ZltGI7j0/e8zh2mkbdDoOu9w+g5Nuozu78Hi7e
	9WHSdWyZ2LgxZNMYptXlBmrXgknQ25la7R6RW0QDzKtxvLnuDE9SuFWPLq8CHj/QmgE6r9
	ii/iF7C7ZcKk3bicLOsUY9gM4uCVce8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796655938;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OHqZhD+curtmSReJGl4HRlBMnMZd9jlIGcMn2Vi8Wug=;
	b=AExNe4v9dyyEKXLDG+8Ya5yQxC+4Fbfx4Stxir5a8wnzzq1dvlTU5sOtYRM+OtsUr2dQrQ
	i76I+9jtTafzX9EZCvnxpliaXH6q80hfva7Fn5ofWe2leBEffdbbZ0Z/rR52hynGNBrQ3x
	ZRKtH+rfLic8tbMOntXCPzFnqX+uBEs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BdKvQZqo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABA2D418A6;
	Mon,  7 Dec 2026 15:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4571F00A11;
	Mon,  7 Dec 2026 15:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655936;
	bh=OHqZhD+curtmSReJGl4HRlBMnMZd9jlIGcMn2Vi8Wug=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=BdKvQZqo6oSWOsXfeNVwI80Z4M77Kh/ym5YnZRcMarnHY7AtgzG9TfhQY9uQYh8vI
	 cAc8HnMSafUa5Fv8P4DFHSY9qJRvlP1PArzv2qICKZ57iUILXY48l1456fuGs88F5i
	 rKr4rYPzDUPeyJvtUM24+Tba9KObR57wlvpIs9NzDC7QE9iIA8igajDgWPyiec9Evb
	 dpInC8aFFkL30tFbsafcoE2kvPGQXtQoJHXLoScygdK962T+5ErbAKdv5zkiRbItQR
	 wStcueaK+nePg8cSmsJ5/JA32ZI6uxZYn6owufYXet2rxzzFIH3th5++yFC4+QcTq7
	 ToMlJncS4qPRg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 16:05:26 +0100
Message-Id: <DNELDEE1SACX.222H35TE8YWEA@kernel.org>
Subject: Re: [PATCH v5 2/4] rust: vfio: add common VFIO device handling
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, "Zhi Wang" <zhiw@nvidia.com>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-3-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-3-xinmengs@nvidia.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 37D1D20017
X-Stat-Signature: 17ra58ria45ikqcuzwogptajsjwhyrfy
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796655938-155575
X-HE-Meta: U2FsdGVkX1/LXW/sw8M4DJH+GtQQsinG8R/65bxi1V3dIbpBy48FY4Y3iaWosdWaVA1NhxQnDMM/uT5P1aFeoLZNAN0NEO6by7VHODoCEz33lhj8SL5BAnT0mBW6s7cXxmVVL2CfKqEG2muj022fDHd25kQdsa5LbJq3TeGxYvUoP6SyZn7z5xHKEHR45PV6eOwVEj1tz96fJg9qsQzyGyiJjzYki9bcROx3FxpNG1URbxluDQf+YUdke7zgENY2k+Z5jUO3iqd/OIF4DRdwtHmnTfggIIGzaikeaYdirewPaYiwxaNyHGZeymdBSJKsTx+P1wvQgEmtZtCrmpcGYnHnipYlLhXCOdtQ4tYkR1eDka3/2S/n+MKmHcW6Oug/YlQ+Dwpeby6xNd/2gU1t+5RXb7KBq+V3BrdzcXrZG6b8Balk98XfkqLfTaCQG+svxmtpdYfrRESWKP6a5ckc73IxwNtTJGbeGc1etDHmfxGNd9Ql7b7glbZyFSUPF6OPK4XEu5XWtuPUnowIyHDvCMGSrv0DYlWEeP4Jk/DZqzg4Lr1NN2Sye1iPHQoLIpauT8KuHgIk37vCB6s7kQGDMYiQXT6zxyfAgL8gjYuF2p1yFnC1Q1lAhuDysw97LPeKXx45mTRonY9/h8o/AMX0VpbUkOiO1DpCUoFcTQKJKKiB3zEyDmoKOsquQTz2598ZcTqnirFvyXZv5Gxwx80VM6wuMoMdYjXkcUY+tUYC1CGKWivBAS4GxrXjGmNIVNuXBwn1cHwnlJV1e5A80aj63DSNjaxElnFjQ0e7z4ly2is6/5Bm0sxa4vYwm5yQmNldgPqKEgW6a+ArrH+yLjkZGxPpFoWE+4LMD1pZNoxqdlh2anNJDX2kw8bzbvUpil94KmnbX2+U6EeCFWt0dwpDZGMSw36dMgqVr1LqOMgaiNRjkYYnd/XG/rJU6HKtj4cpZ5VpYaclbQoapmDazuG
 TCeWWHZi
 InGU3uAza/Kjdlo4B9cKJBc1VM+KQLWJo9T234hQK+27iO3tEzClaqiYTuQEImm7Hh/lPHB9btOU2cCYXnqO1lORZM8+oP1NPlwK95O1UA7zzxHL1w8b3Ft53tUJ5UDjf+6BsBQP8kpuEDTxi8NLxCWcBw1ruoG/smQ2ExH0/p9hXbm7lydSjy5tLLXFZ3li032S/+q/XqJtqu5Ybly+qlSrqEyiSDNAAQX6kgwIzdD83t7vmC8dmT083NimRpI2Cy+Di5/8DW8oW0yBXX7zfWEFyhoqciftybiYM9V/TVhpu4MavG/G2MbasdjiZeQ6nyd5Iwhbp5FMYpzKqhQKUN+jBBKwRvmWKwzQeiNfA2H+D9hx+Ok3YmPfEori9SO09CgSSNUW7qs3qCeTGbByKsAGrolbrvfAiAdviZf3pvspQqdPYChX/Oo/jtDZ4XDS7gzBP+nz/azyH+diu06nqK52ASNq3Y74ya/Wj1/3oTkBoEkTyIWowU5cGb8G7+iWE0+WcA2CbTPzZufU3HD461cRvrppPaLsYLE65yBgld6qdWj61f4X9oegQTktlYoane0K+NPngbrscuydES+QRT80cmUvHKoG0xmTyavDN1dZhJxOeDO0fpnpgBJiVLPPdpBZ8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> A VFIO PCI device contains a VFIO device. Expose that relationship in
> Rust so common device handling is independent of PCI resources.
>
> Add vfio::DeviceBase, a C VFIO device structure followed by pointers to
> callback data, and vfio::Device, its alias for struct vfio_device. The
> data is registration data and data kept from the first successful open
> until the last close, which can borrow the former. Share reference
> counting and callback-data lifetime handling in vfio.
>
> The helpers are unused until the next patch adds the PCI abstraction.
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Danilo Krummrich <dakr@kernel.org>

>  create mode 100644 rust/kernel/vfio.rs

This should come with an entry in MAINTAINERS.

> +        // SAFETY: By the same reasoning above, the open data is valid f=
or this callback.
> +        let open_data =3D unsafe { open_data.as_ref() };

Use ForeignOwnable via Pin<KBox<_>>::borrow()?

