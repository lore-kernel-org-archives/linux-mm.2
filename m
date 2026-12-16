Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA030606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 01:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqIY0HFG
Received: by kanga.kvack.org (Postfix)
	id 87ED06B05B1; Tue, 15 Dec 2026 20:26:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85B926B05B2; Tue, 15 Dec 2026 20:26:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A9736B05B3; Tue, 15 Dec 2026 20:26:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 400406B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:26:49 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9AAFE120859
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:26:48 +0000 (UTC)
X-FDA: 85548106896.11.AF2FDDA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 021934000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:26:46 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RqIY0HFG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797384407;
	b=vvgEHZg0ky83G31TBK9xA3iNs6KKryYfR72y6XJBjZt0GVish469kXSAtmwcmYmduyiUGk
	HgF/JRbmGE/SWrcTxX0710an2FQszXwuE5lA0sOZSRpdlQZ3Wq1hdvdelX/+NorSfCDGp7
	QqGhUIOOAU1SVR6zN5N2IDf1uqEUT7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797384407;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FvINUSIbOe0yKrAjGo21lEOpd3DfzTvHS6FLpFiOWcw=;
	b=4v3ktXTl1w4gWYNNIO2jDDU8eWHYwa2ixnuhQ2So2aKnYUponZipxQrNMvYEkPhsKIRjW6
	RRHOE1RWrFidRMlr9BVGZyEypNCGwc8hl1VJZwLoQd8IIpfC+7rd10hg6xyzCx81LDvWHO
	jeD5C75jLmwaPE/C7RvLpy3TVaPCZek=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RqIY0HFG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EFAD760DF7;
	Wed, 16 Dec 2026 01:26:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16061F01562;
	Wed, 16 Dec 2026 01:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384405;
	bh=FvINUSIbOe0yKrAjGo21lEOpd3DfzTvHS6FLpFiOWcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RqIY0HFGSHoKpwqc6HSTMEKJYBxvXPwivGdN9pBsSNydNFbWhwCAQEecbeu44+0Im
	 51ZUolix2du8uFFQdcSmUQsdGJ6PksQBypZrenS1yt/2e6r37wU2u0RP85Fs4knHaM
	 yO715Bz5+UQRe3AoBgMNnD+PJfE7IJMMAHjf9aFHniL/gg+oQrVocut3N5sDUeIykh
	 UsMZ1etszhlhno+oBZdM6nqYAN5nItB+P24aZuitpKQ3Di+IhjMzg/AdAxVr4bKgVK
	 6ScUB0SaJF5DgNTjmGcDjGmHAv7B5ohC2RfUmqmBOQGfKf0FUOxfbkHpt3S8r+UrU2
	 eFrP79CG+UiqA==
Message-ID: <sashiko-outbox-271782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/8] rust: vfio: add PCI variant driver abstractions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Song" <xinmengs@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>
In-Reply-To: <20261215012447.2730289-7-xinmengs@nvidia.com>
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-7-xinmengs@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:26:43 +0000
X-Rspamd-Queue-Id: 021934000B
X-Stat-Signature: odsemupe5ukcursfpyk84x34xigrptnp
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797384406-514543
X-HE-Meta: U2FsdGVkX1+e7/ximcO/x+TQLdnGTfkHyBAV+WEjlOGlULq0qCpviyv/EnVyonNSb17iIjpiHvOV94NkeFHxC0HGi2WZ7yVZlcXK9Sczrzhf41LBXiDm/sWMd1Uh4eaJCbh37vHuANUFk9Wg5Djhgx9cv49TK9H/dN98q07Eb8ZwjWnauk33cYDGOH3RRrbppW1a/a5RmRVZBiHjDQ7iurzNVXdBzLKUfSke3BOOs2+9y2aLRcYCXm7N9uUbl55RQXDDHETUfb/qmQ9qV20blASs3L+yjuSeWAXk64uryc3Ua9CtbesXBctfaTMXX/h9l8feBVw3SCmAz0chYpjC00PWMnIGoNovUygmAypglSWmyLDpO1FIiD5kX3ooskbmPd5Y1Lin6+kx3qj4iKGZkRXrXzWeoveylMO7euRZhb26AwZMyC8TO/49f3Agql3jOn3Nubmj2+3iriPn60od6vVA7Mk1bXh7EneuCBu22RAsKoOuje3O0GaoAyXzcXeLEuAJxdrdIQq/S0INzU2dfUS2qLyFvbT1vXt/UuPPu7B+XlygaOMJ6pzM8WdeYIXa0zwRkonQtw+NSImpGHdmnffkC1fz2uigDzJLmISm426CrlRez9ASyoPv5s7MRv/YIJerW3ct2ChjLtV18JFuEeIXrLxNuEQHxYNP+OIi93/SB7rlvd+n9uX88XivqPsbByHMBcCOeZI3eLIRdGIlmzBbDuG1TfNShyFSipEVgmHjdggcZ//hn4dY0jRbaW57LuFbq0QI6nYwzfXEAGvxW4/GgmbUKPegxSQGGZcGNCiA+mw9acQmJYY4O9eCDngEmt/mlaU/WkQ3SACx8B8kdQfUaeGAyn/07Sr95Pk8PWrFuKS38AKm9ZJt91TQE2bStz0EKKCTSFkee19YZCPBem/xgxDZXP/wG/ScBgg19JS/2LORipQnsDMsbsu0odBNatxEeUrcg2wDSpAGWnu
 GNtl/hMp
 9kDrFR9v6B4X44WLm95rb9QlLn4Sx25CZitvf6vcDp0FWVvwXpUuJqoRqb0jwKHq3ajrA5buc+xP2ZDbazu6JFSyZpB1uuJ3c0sW+BiyjpzLzbWucpvLndbiPnZn4GkLaI+BYGnJB9QtPJnEFj4FDJJvgShU6MhKtBnteMUSGx5BSxXbMLUfAgEKlzbIR799c3lFXBhHr78B4SBIsfDjDDVAGCjxZVle/RgQFJ4lzOOCGZHN89myMo+O8K8NKgu/nPTWPwWj0UkoYORUukaiOmdIFpSLkF8QgPPpDrkgo1XiTngZgTO+rLoK+AiuaYOwbrNReTtL3v7FQjExUPD/o3axoH4QOA3MOUahp+cfR49FI8c3O96lBqlJe7Bc4Cst9QYeRzaqFQ+AEN1R1ZFYZQDcySJoxFId6LaAobj3sHkvhCW47v766+eAl9YoGjM1V6tEd1J+EsFrR030W1ifFOW55vtqRocZH5YPPX5uE9EKQGni9epYGgceRQEHL05gxY3YJYq3Az8m7E0n5KG0TfFgkBd2VzmEx3t1HhFJObdGGTYRbl/5GEqfL05061d2P/EMTNwleqq3CPGzuqPAZnMf2AS9uoMYtKbeL8rZoxiVqG9hRvBMaLwXdYU2v0fsGvdlkWp4NtSl4Z0BkgzN7M7dWRvbDdy6VrnesxmrvEzVpZo9rG9PVNPJHTSt1iJdT0YiERkxUD8hg0s1yVzfDsPAyRuIvi2zCRgwAf/kgZgfIPYqoO895+fiHUoHgTb/ikqITrTmWe4HVXDse/JshYnn6a5ZvzfY/gt6XKxc/dbHS9hvIBdj/ggmKXCdz/1bnoDB1T4JdosCh1ZYgpeu7bGQd71onBtvdWDaw+srfmfnrldMTwLz1rHev0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio/pci: RUST_VFIO_PCI_ABSTRACTIONS depends on promptless
  VFIO_PCI_CORE=3Dy
--

commit e8742d918f6a6b0e712a7a1c324dbafe348972ac
Author: Danilo Krummrich <dakr@kernel.org>

rust: vfio: add PCI variant driver abstractions

This commit adds Rust abstractions for writing VFIO PCI variant drivers
using vfio-pci-core, including Operations, Device, Registration, I/O
callback helpers, and DMA buffer export support.

> diff --git a/drivers/vfio/pci/Kconfig b/drivers/vfio/pci/Kconfig
> index 296bf01e185ec..e108804524e32 100644
> --- a/drivers/vfio/pci/Kconfig
> +++ b/drivers/vfio/pci/Kconfig
> @@ -7,6 +7,16 @@ config VFIO_PCI_CORE
>  	select VFIO_VIRQFD
>  	select IRQ_BYPASS_MANAGER
> =20
> +config RUST_VFIO_PCI_ABSTRACTIONS
> +	bool "Rust VFIO PCI abstractions"
> +	depends on RUST_VFIO_ABSTRACTIONS && VFIO_PCI_CORE=3Dy
> +	help
> +	  This enables the Rust abstractions for writing VFIO PCI variant
> +	  drivers using the VFIO PCI core API. Say Y here if you want to
> +	  build such a driver, even as a module.
> +
> +	  If you don't know what to do here, say N.

[Severity: Medium]
Does depending on VFIO_PCI_CORE=3Dy leave RUST_VFIO_PCI_ABSTRACTIONS hidden
and unselectable?

VFIO_PCI_CORE has no prompt and is only enabled when selected by a driver.
When VFIO_PCI=3Dm or VFIO_PCI=3Dn with no built-in C variant driver,
VFIO_PCI_CORE cannot be set to y, leaving RUST_VFIO_PCI_ABSTRACTIONS
unselectable even for modular Rust variant drivers.

Should this depend on RUST_VFIO_ABSTRACTIONS and select VFIO_PCI_CORE
instead, so enabling this bool forces VFIO_PCI_CORE=3Dy?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012447.2730=
289-1-xinmengs@nvidia.com?part=3D6

