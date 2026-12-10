Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AA2F606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXg/LKv3
Received: by kanga.kvack.org (Postfix)
	id 272BF6B09B3; Thu, 10 Dec 2026 18:03:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 222AE6B09B5; Thu, 10 Dec 2026 18:03:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 114A16B09B6; Thu, 10 Dec 2026 18:03:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A65C6B09B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:03:33 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 235F2140879
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:03:33 +0000 (UTC)
X-FDA: 85529601906.08.0447F04
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 80DEE80019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:03:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SXg/LKv3";
	spf=pass (imf02.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796943811;
	b=7/ktG8ND5y14pn7ncr1BA/cI+wyqbyKL303W++HnfIy/vWhnEJJkkuCn6jI+i8lcJXekZn
	Av6w4zxhVi3uW9XAIDZlldNA15x2pgapKLJbyvhWPvN9E8AyZ/3FXYncc5RtMsoq3Vqb7X
	PX3xANsE1Kafzgbq+KVjSNRZRipmwA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796943811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vo3JZJSvfW5a84jgo20jrtHrDLWkmrdEo9TOP1O7w1A=;
	b=0LErPaYiwazodIBtrE/hKZwFRmThlgooQX0f/qWKkBdDqKS8bet3ryY9HbjQsX1azQpzSV
	mbIpP4G9N/+FiSUSUqsIX2BJts3Cty2wojNnX6jI+ayyRv1XMUApuqg2+wkA/Ss7veLi+M
	YY9+AK4mklqKTH9F0b4dOd8i8mxHLzA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SXg/LKv3";
	spf=pass (imf02.hostedemail.com: domain of dakr@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=dakr@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 486D760CC9;
	Thu, 10 Dec 2026 23:03:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D571F00A04;
	Thu, 10 Dec 2026 23:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943810;
	bh=vo3JZJSvfW5a84jgo20jrtHrDLWkmrdEo9TOP1O7w1A=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=SXg/LKv3AtW5vLwFVfe5fkiH2B3UavLtFhclnVeq4XOOnD3HfRpYf1+ripiQvjGbX
	 oCLb7lbrpVtWdp1aoz0vzpZv6ethFIPcoLIgwxrM8rTVscl75TxZND17TC4rw4lqwa
	 mOrJkB+W+lmY6NDS3uKaJFZdF/lo1Jv9YaXvQy6GFjOX80cN8l5I93z3hwBFiH8810
	 9bGMwm1uL/Wtvny/kqh5XKbOKVJj3bhKncPPwzs09mPgSToV8e4hDkz9Nnn1P90SUi
	 FWBs0ZbBwcoYh8IPsXqHhLjdecTxbq+hVM68fJ7nMCGBMZvGc5g33FMcahFFmsCuCP
	 CG9NBBLvBjJbA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:03:20 +0100
Message-Id: <DNHFEXQRDFEZ.2SSQB383PJ3VY@kernel.org>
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
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v6 5/7] rust: pci: add checks on the driver bound to a
 device
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-6-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-6-xinmengs@nvidia.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 80DEE80019
X-Rspamd-Server: rspam03
X-Stat-Signature: j5sycj6q84g7m8kt5nxge9qtox9kqq1w
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796943811-225624
X-HE-Meta: U2FsdGVkX1+eIDfm6PAW89yZzIimRfOoKLGtqqc3+A7tgIt3k96k9z3Bi4el3lWsn3TN8rin2d4jsxGUYP4CPZlyz1yoNlMcn+PDFBWtFeXLobh5rTw6W2cLPiAGeTj3mKp3g08ERbgfo4hb7nGQUAMi4Bbk76Ojt3Dnr0sEIPMFtEPnhJjDieHoC/w6LhZIjFhhSe+cGJ2vJu6KpE/ZSwZ3ism22TKhWH5OpxcEzQAt0cRO6UD8Cxbxz5b3WgHutlrK7zjVx+E2SI1JNtS72e4/hJznoQSerTT1hLn/x3JUDIsCDXXmeZS/M2/DlV3QacnUJvMI1qfeIxjGQy03lEXXvY2qQAWF+QW1P3kfTa9Ls0LJ8j/+PlUPmNR6GeVVBjx0H2thBK5BpBGlfISwsjrggsMMda6ZJWa5oBVP4RBJnh02s7AzfpTU9imAgFT/WH6UVRgaELNkZ+8omCfzUK8W+Xj3wx1OuiwfuFHsdfAqJlfhlw5YMND5GFKnR7mUTN3sXYrUaSEynHqC/LSFdddc0bzhHyAMRrZxvtBpTjgg2woXqBiHh5wy2nasb3PuxVmw9Oedt4Vd3XUxUtuAIVyFxU8uR7WV0kXFUKjC/wbcIpKwO7o08PJU2cJzWoFnWMHb7KdZa7yd8jiDeJBqYQMvdF2e2csNOSQg7lRTPzcxwjIJu/p386VxzZtnSYpSI+67UCVANGzJ8gsOGD2KDF3KgETpEP4WcnuPFNEtjaEHCQUxERQVKy/eiSi8x1v+ts4AktFm3o2qOwdjDXihzRa1neK8h058z3WcSWsZq8Latety24ghYzVftq0LN0YF6HPcIpG2cvMs02A12YJ4i/BpM8qNv+3y7voFIcIljGHEjHhxl/0I2dAgKEX4aoQ909vXsYam8pC/fEu3TPfXTM8CbQ3XEGbPph2uwrpMakiFLWCQBlSE7diMtqfPt/8fk5fpBPvODQWLZbIg1xD
 Nq0s+7F1
 W+aRszkaCS5Ylb6J4Umgoj7BsoWwnzy7a9X9OkpdfNJGMhNBSj/gq/ROdTL/MpsmLgnaqtN86I9S8p0jJPbgKnN6PMDALyZFjnFgz7TZf15DHkLZErKQRqglrR4qwUnPrn/phBHc2n7MxgDBiT2S6J7hOkgBuVuYvzZSl7HObCM01FvjmgeLKnVbdaAH3aLYTfbSS02NHYf4K5igrWgvGKUB8XQxJZhnOfwDoXzG818icn5iMlyf3878iAT+uZo8ob0UXYs1q+IF02OKWjARqMH4CiX7ya0hhCO31xg5Uw+T3OCagDS7es0jGjJ1VcKdltEducsgnlQNELeES8k4raIw1+E9ZEGtKMxfVVM78qtnAPjVMVwQx816s+zOcvVTDWvJ4YgQCEnC8YSzLho/hQJhNFpHg9Eevq9y1nlP4g445Hapl2l/OVmWt/+uqAlFFHaXLYgEnUng+tCiSxQl548osGNdUSLhOz4nb8129knTDJYXR6HUAsuhugs5noi2vE/cJt6RtmDgXfbTm2mpEwNz3RKxdR9so6zFt7rla4H90iv0tWjB+hGmsdLznPGQp4BjMou9HordIqXFBvhAC2+qYrXQZ6wux7TByGWQbrO0B9mWGKr9JMjSRTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> The Rust VFIO PCI abstraction has to refuse a device whose bound PCI
> driver does not manage DMA ownership by itself, or provides an SR-IOV
> configuration callback, which the abstraction does not support.
>
> Add Device::driver_has_managed_dma() and
> Device::driver_has_sriov_configure() for a bound PCI device.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Acked-by: Danilo Krummrich <dakr@kernel.org>

